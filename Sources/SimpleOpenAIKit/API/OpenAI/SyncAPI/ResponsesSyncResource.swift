//
//  ResponsesSyncResource.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/12/26.
//

import Foundation

public extension OpenAISyncAPIResource.ResponsesSyncResource {
    /// Send a Responses request and wait for the finished response.
    func create(
        parameters: ResponseCreateParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses")
        var nostreamingParameters = parameters
        nostreamingParameters.stream = false
        return try OpenAISession.shared.SyncResponse(
            url,
            payload: nostreamingParameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    
    /// Send a Responses request with `stream` enabled and iterate the events.
    func stream(
        parameters: ResponseCreateParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> SyncThrowingStream<ResponseStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/responses")
        var streamingParameters = parameters
        streamingParameters.stream = true
        return try OpenAISession.shared.SyncStreamResponse(
            url,
            payload: streamingParameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    
    // MARK: Structured Outputs
    /// Send a Responses request whose answer has to fit `parameters.text_format`, and decode it into
    /// that schema. `message.parsed` is `nil` when the answer carries no output text.
    func parse<T: SchemaProtocol>(
        parameters: ResponseParseParameters<T>,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseParseResult<T> {
        let result: ResponseCreateResult = try self.create(
            parameters: parameters.createParameters,
            requestOptions: requestOptions
        )
        return try ResponseParseResult(result)
    }

    // MARK: Retrieve
    /// Fetch a stored response.
    func retrieve(
        parameters: ResponseRetrieveParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(parameters.response_id)")
        return try OpenAISession.shared.SyncResponse(
            url,
            payload: parameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    /// Re-iterate the events of a stored response.
    func retrieveStream(
        parameters: ResponseRetrieveParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> SyncThrowingStream<ResponseStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/responses/\(parameters.response_id)")
        var streamingParameters = parameters
        streamingParameters.stream = true
        return try OpenAISession.shared.SyncStreamResponse(
            url,
            payload: streamingParameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    // MARK: Cancel
    /// Stop a response that is still generating.
    func cancel(
        response_id: String,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(response_id)/cancel")
        return try OpenAISession.shared.SyncResponse(
            url,
            payload: nil as String?,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    // MARK: Delete
    /// Delete a stored response.
    func delete(
        response_id: String,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(response_id)/delete")
        return try OpenAISession.shared.SyncResponse(
            url,
            payload: nil as String?,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    // MARK: compact
    /// Compact a conversation's context into a smaller item set.
    func compact(
        parameters: ResponseCompactParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> ResponseCompactResult {
        let url = try clientOption.getServerUrl(path: "/responses/compact")
        return try OpenAISession.shared.SyncResponse(
            url,
            payload: parameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    // MARK: WS-Connection
    /// Open a websocket session against the Responses API and hand the connection to `completion`.
    func connect(
        requestOptions: RequestOptions? = nil,
        completion: @escaping (SyncResponseConnection) throws -> Void
    ) throws {
        let url = try clientOption.getWSServerUrl(path: "/responses")
        let ws = try OpenAISession.shared.WebSocket(
            url,
            payload: nil as String?,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .get
        )
        let (stream, continuation) = SyncStream<ResponseStreamResult>.makeStream()

        ResponseEventSyncReceiver(socket: ws, continuation: continuation)
        ws.resume()
        defer {
            ws.cancel(with: .normalClosure, reason: nil)
            continuation.finish()
        }
        try completion(SyncResponseConnection(ws: ws, stream: stream))
    }
}

/// Pushes websocket frames into the connection's stream until the socket closes.
private final class ResponseEventSyncReceiver: @unchecked Sendable {
    private let ws: URLSessionWebSocketTask
    private let continuation: SyncStream<ResponseStreamResult>.Continuation

    @discardableResult
    init(socket: URLSessionWebSocketTask, continuation: SyncStream<ResponseStreamResult>.Continuation) {
        self.ws = socket
        self.continuation = continuation
        receiveNext()
    }
    private func receiveNext() {
        ws.receive { [self] result in
            switch result {
            case .success(let message):
                let data: Data
                switch message {
                case .string(let text): data = Data(text.utf8)
                case .data(let receivedData): data = receivedData
                @unknown default: return
                }
                let event = try? decodeNetworkData(ResponseStreamResult.self, from: data)
                continuation.yield(event ?? ResponseStreamResult.unkowned(.init(type: "unknown")))
                self.receiveNext()
            case .failure(_): break
            }
        }
    }
}

/// One live Responses websocket: send client events, iterate the server's events.
public class SyncResponseConnection: Sequence, @unchecked Sendable {
    private let encoder: JSONEncoder
    private let ws: URLSessionWebSocketTask
    private let stream: SyncStream<ResponseStreamResult>
    private var iterator: SyncStream<ResponseStreamResult>.Iterator

    fileprivate init(ws: URLSessionWebSocketTask, stream: SyncStream<ResponseStreamResult>) {
        self.ws = ws
        self.stream = stream
        self.iterator = stream.makeIterator()
        self.encoder = JSONEncoder()
        self.encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
    }
    public func makeIterator() -> SyncStream<ResponseStreamResult>.Iterator {
        return stream.makeIterator()
    }
    public func send(event: ResponseClientEventParameters) throws {
        try ws.send(.string(String(decoding: encoder.encode(event), as: UTF8.self))) { _ in }
    }
    public func recv() -> ResponseStreamResult? {
        return self.iterator.next()
    }
}
