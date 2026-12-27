//
//  ResponsesAsyncResource.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/12/26.
//

import Foundation

public extension OpenAIAsyncAPIResource.ResponsesAsyncResource {
    /// Send a Responses request and wait for the finished response.
    func create(
        parameters: ResponseCreateParameters,
        requestOptions: RequestOptions? = nil
    ) async throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses")
        var nostreamingParameters = parameters
        nostreamingParameters.stream = false
        return try await OpenAISession.shared.AsyncResponse(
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
    ) async throws -> AsyncThrowingStream<ResponseStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/responses")
        var streamingParameters = parameters
        streamingParameters.stream = true
        return try await OpenAISession.shared.AsyncStreamResponse(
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
    ) async throws -> ResponseParseResult<T> {
        let result: ResponseCreateResult = try await self.create(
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
    ) async throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(parameters.response_id)")
        return try await OpenAISession.shared.AsyncResponse(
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
    ) async throws -> AsyncThrowingStream<ResponseStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/responses/\(parameters.response_id)")
        var streamingParameters = parameters
        streamingParameters.stream = true
        return try await OpenAISession.shared.AsyncStreamResponse(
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
    ) async throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(response_id)/cancel")
        return try await OpenAISession.shared.AsyncResponse(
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
    ) async throws -> ResponseCreateResult {
        let url = try clientOption.getServerUrl(path: "/responses/\(response_id)/delete")
        return try await OpenAISession.shared.AsyncResponse(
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
        parameters: ResponseCompactParameters?,
        requestOptions: RequestOptions? = nil
    ) async throws -> ResponseCompactResult {
        let url = try clientOption.getServerUrl(path: "/responses/compact")
        return try await OpenAISession.shared.AsyncResponse(
            url,
            payload: parameters,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .post
        )
    }
    // MARK: WS-Connection
    /// Open a websocket session against the Responses API and hand the connection to `completion`.
    func conntent(
        requestOptions: RequestOptions? = nil,
        completion: @escaping @Sendable (AsyncResponseConnection) async throws -> Void
    ) async throws -> Void {
        let url = try clientOption.getWSServerUrl(path: "/responses")
        let ws = try OpenAISession.shared.WebSocket(
            url,
            payload: nil as String?,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .get
        )
        let (stream, continuation) = AsyncStream<ResponseStreamResult>.makeStream()
        
        ResponseEventAsyncReceiver(socket: ws, continuation: continuation)
        ws.resume()
        defer {
            ws.cancel(with: .normalClosure, reason: nil)
            continuation.finish()
        }
        try await completion(AsyncResponseConnection(ws: ws, stream: stream))
    }
}

/// Pushes websocket frames into the connection's stream until the socket closes.
private final class ResponseEventAsyncReceiver: @unchecked Sendable {
    private let ws: URLSessionWebSocketTask
    private let continuation: AsyncStream<ResponseStreamResult>.Continuation
    
    @discardableResult
    init(socket: URLSessionWebSocketTask, continuation: AsyncStream<ResponseStreamResult>.Continuation) {
        self.ws = socket
        self.continuation = continuation
        receiveNext()
    }
    /// Keep the stream supplied by asking the socket for the next message.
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
                self.continuation.yield(event ?? ResponseStreamResult.unkowned(.init(type: "unknown")))
                self.receiveNext()
            case .failure(_): break
            }
        }
    }
}
/// One live Responses websocket: send client events, iterate the server's events.
public class AsyncResponseConnection: AsyncSequence, @unchecked Sendable {
    private let encoder: JSONEncoder
    private let ws: URLSessionWebSocketTask
    private let stream: AsyncStream<ResponseStreamResult>
    private var iterator: AsyncStream<ResponseStreamResult>.AsyncIterator
    
    fileprivate init(ws: URLSessionWebSocketTask, stream: AsyncStream<ResponseStreamResult>) {
        self.ws = ws
        self.stream = stream
        self.iterator = stream.makeAsyncIterator()
        self.encoder = JSONEncoder()
        self.encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
    }
    /// Iterate server events until the socket closes.
    public func makeAsyncIterator() -> AsyncStream<ResponseStreamResult>.AsyncIterator {
        return stream.makeAsyncIterator()
    }
    /// Encode `event` as JSON text and queue it on the socket.
    public func send(event: ResponseClientEventParameters) async throws {
        try await ws.send(.string(String(decoding: encoder.encode(event), as: UTF8.self)))
    }
    /// Await the next server event, or `nil` once the stream has ended.
    public func revc() async -> ResponseStreamResult? {
        return await self.iterator.next()
    }
}
