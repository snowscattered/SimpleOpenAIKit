//
//  ChatCompletionsAsyncResource.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/8/26.
//

import Foundation

public extension OpenAIAsyncAPIResource.ChatCompletionsAsyncResource {
    /// Send a chat request and wait for the whole answer.
    func create(parameters: ChatCompletionParameters, requestOptions: RequestOptions? = nil) async throws -> ChatCompletionCreateResult {
        let url = try clientOption.getServerUrl(path: "/chat/completions")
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
    /// Send a chat request with `stream` enabled and iterate `ChatCompletionStreamResult` chunks.
    func stream(parameters: ChatCompletionParameters, requestOptions: RequestOptions? = nil) async throws -> AsyncThrowingStream<ChatCompletionStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/chat/completions")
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
    /// Send a chat request whose answer has to fit `parameters.response_format`, and decode it into
    /// that schema. `message.parsed` is `nil` when the answer carries no string content.
    func parse<T: SchemaProtocol>(
        parameters: ChatCompletionParseParameters<T>,
        requestOptions: RequestOptions? = nil
    ) async throws -> ChatCompletionParseResult<T> {
        let result: ChatCompletionCreateResult = try await self.create(
            parameters: parameters.createParameters,
            requestOptions: requestOptions
        )
        return try ChatCompletionParseResult(result)
    }
}
