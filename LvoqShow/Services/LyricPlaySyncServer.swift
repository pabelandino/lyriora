//
//  LyricPlaySyncServer.swift
//  Lyriora
//

import Foundation
import Network
import OSLog

private let airLog = Logger(subsystem: "com.lyriora", category: "air")

@MainActor
final class LyricPlaySyncServer {
    enum State: Equatable {
        case stopped
        case starting
        case ready
        case failed(String)
    }

    private(set) var state: State = .stopped
    private(set) var lastClientActivityAt: Date?

    private var listener: NWListener?
    private var airSubscribers: [NWConnection] = []
    private var latestAir = LyricPlaySyncMessage(kind: .airFrame)
    private let queue = DispatchQueue(label: "com.lyriora.sync.server", qos: .userInitiated)
    /// A leftover Lvoq Show can keep 47621. One retry on a dynamic port still advertises Bonjour.
    private var fellBackFromFixedPort = false

    typealias MessageHandler = @MainActor (LyricPlaySyncMessage) -> LyricPlaySyncMessage

    private var messageHandler: MessageHandler?

    func start(handler: @escaping MessageHandler) {
        guard listener == nil else { return }
        messageHandler = handler
        state = .starting

        fellBackFromFixedPort = false
        let port = NWEndpoint.Port(rawValue: LyricPlaySync.loopbackPort) ?? .any
        do {
            let listener = try makeListener(on: port)
            listener.start(queue: queue)
            self.listener = listener
        } catch {
            airLog.error("Loopback port \(LyricPlaySync.loopbackPort) is busy; advertising a dynamic port")
            startDynamicListener()
        }
    }

    private func makeListener(on port: NWEndpoint.Port) throws -> NWListener {
        let parameters = NWParameters.tcp
        parameters.allowLocalEndpointReuse = true
        parameters.includePeerToPeer = true
        let listener = try NWListener(using: parameters, on: port)
        listener.service = NWListener.Service(
            name: LyricPlaySync.serviceName,
            type: LyricPlaySync.bonjourType
        )
        listener.stateUpdateHandler = { [weak self] update in
            Task { @MainActor in
                self?.handleListenerState(update)
            }
        }
        listener.newConnectionHandler = { [weak self] connection in
            Task { @MainActor in
                self?.handleIncomingConnection(connection)
            }
        }
        return listener
    }

    /// `NWListener` accepts a busy port and fails later. Keep this instance on the network anyway.
    private func startDynamicListener() {
        fellBackFromFixedPort = true
        detachListener()
        do {
            let listener = try makeListener(on: .any)
            listener.start(queue: queue)
            self.listener = listener
            state = .starting
        } catch {
            state = .failed(error.localizedDescription)
            airLog.error("Sync listener failed to start: \(error.localizedDescription, privacy: .public)")
        }
    }

    private func detachListener() {
        let previous = listener
        listener = nil
        previous?.stateUpdateHandler = nil
        previous?.newConnectionHandler = nil
        previous?.cancel()
    }

    func stop() {
        listener?.cancel()
        listener = nil
        messageHandler = nil
        airSubscribers.forEach { $0.cancel() }
        airSubscribers.removeAll()
        lastClientActivityAt = nil
        state = .stopped
    }

    /// Pushes the current lyric or verse to EasyStream subscribers. SimplePlay stays request/response.
    func publishAir(_ snapshot: LyricAirSnapshot) {
        let message = LyricPlaySyncMessage(kind: .airFrame, air: snapshot)
        latestAir = message
        airLog.info("Publish \(snapshot.content, privacy: .public) revision \(snapshot.revision) chars \(snapshot.body.count) subscribers \(self.airSubscribers.count)")
        guard let payload = try? LyricPlaySyncCodec.encode(message) else {
            airLog.error("Failed to encode air frame")
            return
        }
        for connection in airSubscribers {
            connection.send(content: payload, completion: .contentProcessed { _ in })
        }
    }

    func noteClientActivity() {
        lastClientActivityAt = .now
    }

    private func handleListenerState(_ update: NWListener.State) {
        switch update {
        case .ready:
            state = .ready
            let port = listener?.port?.rawValue ?? 0
            airLog.info("Sync listener ready on port \(port) type \(LyricPlaySync.bonjourType, privacy: .public) loopback \(LyricPlaySync.loopbackPort)")
        case .failed(let error):
            // The port is often nil until `.ready`, so a busy 47621 must retry once anyway.
            if !fellBackFromFixedPort {
                airLog.error("Port \(LyricPlaySync.loopbackPort) unavailable (\(error.localizedDescription, privacy: .public)); advertising a dynamic port")
                startDynamicListener()
                return
            }
            state = .failed(error.localizedDescription)
            airLog.error("Sync listener failed: \(error.localizedDescription, privacy: .public)")
            stop()
        case .cancelled:
            state = .stopped
        default:
            break
        }
    }

    private func handleIncomingConnection(_ connection: NWConnection) {
        connection.start(queue: queue)
        receiveMessage(on: connection) { [weak self] result in
            guard let self else {
                connection.cancel()
                return
            }

            Task { @MainActor in
                self.noteClientActivity()
                if case .success(let message) = result, message.kind == .subscribeAir {
                    airLog.info("EasyStream subscribed")
                    self.keepAirSubscriber(connection)
                    return
                }
                if case .failure(let error) = result {
                    airLog.error("Sync read failed: \(error.localizedDescription, privacy: .public)")
                }

                let response: LyricPlaySyncMessage
                switch result {
                case .success(let message):
                    if let handler = self.messageHandler {
                        response = handler(message)
                    } else {
                        response = LyricPlaySyncMessage(
                            kind: .error,
                            errorMessage: "Lyriora sync handler unavailable."
                        )
                    }
                case .failure(let error):
                    response = LyricPlaySyncMessage(
                        kind: .error,
                        errorMessage: error.localizedDescription
                    )
                }

                self.send(response, on: connection) {
                    connection.cancel()
                }
            }
        }
    }

    private func receiveMessage(
        on connection: NWConnection,
        completion: @escaping (Result<LyricPlaySyncMessage, Error>) -> Void
    ) {
        var buffer = Data()

        func readMore() {
            connection.receive(minimumIncompleteLength: 1, maximumLength: 65_536) { data, _, isComplete, error in
                if let error {
                    completion(.failure(error))
                    return
                }

                if let data {
                    buffer.append(data)
                }

                if let newlineIndex = buffer.firstIndex(of: 0x0A) {
                    let line = buffer[..<newlineIndex]
                    do {
                        completion(.success(try LyricPlaySyncCodec.decode(line)))
                    } catch {
                        completion(.failure(error))
                    }
                    return
                }

                if isComplete {
                    if buffer.isEmpty {
                        completion(.failure(LyricPlaySyncTransportError.emptyResponse))
                    } else {
                        do {
                            completion(.success(try LyricPlaySyncCodec.decode(buffer)))
                        } catch {
                            completion(.failure(error))
                        }
                    }
                    return
                }

                readMore()
            }
        }

        readMore()
    }

    private func keepAirSubscriber(_ connection: NWConnection) {
        airSubscribers.append(connection)
        airLog.info("Air subscriber kept, count \(self.airSubscribers.count)")
        send(latestAir, on: connection) { }
        watchAirSubscriber(connection)
    }

    private func watchAirSubscriber(_ connection: NWConnection) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 65_536) { [weak self] _, _, isComplete, error in
            if error != nil || isComplete {
                Task { @MainActor in
                    connection.cancel()
                    self?.airSubscribers.removeAll { $0 === connection }
                    airLog.info("Air subscriber dropped, count \(self?.airSubscribers.count ?? 0)")
                }
                return
            }
            Task { @MainActor in
                self?.watchAirSubscriber(connection)
            }
        }
    }

    private func send(
        _ message: LyricPlaySyncMessage,
        on connection: NWConnection,
        completion: @escaping () -> Void
    ) {
        do {
            let payload = try LyricPlaySyncCodec.encode(message)
            connection.send(content: payload, completion: .contentProcessed { _ in
                completion()
            })
        } catch {
            completion()
        }
    }
}

enum LyricPlaySyncTransportError: LocalizedError {
    case emptyResponse
    case noLyrioraHost
    case unexpectedResponse

    var errorDescription: String? {
        switch self {
        case .emptyResponse:
            return "Lyriora returned an empty response."
        case .noLyrioraHost:
            return "No Lyriora host found on the local network."
        case .unexpectedResponse:
            return "Unexpected response from Lyriora."
        }
    }
}
