//
//  ChatCompletionsSyncResource.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/8/26.
//

import Foundation

public extension OpenAISyncAPIResource.ChatCompletionsSyncResource {
    /// Send a chat request and wait for the whole answer.
    func create(
        parameters: ChatCompletionParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> ChatCompletionCreateResult {
        let url = try clientOption.getServerUrl(path: "/chat/completions")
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
    
    /// Send a chat request with `stream` enabled and iterate `ChatCompletionStreamResult` chunks.
    func stream(
        parameters: ChatCompletionParameters,
        requestOptions: RequestOptions? = nil
    ) throws -> SyncThrowingStream<ChatCompletionStreamResult, any Error> {
        let url = try clientOption.getServerUrl(path: "/chat/completions")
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
    /// Send a chat request whose answer has to fit `parameters.response_format`, and decode it into
    /// that schema. `message.parsed` is `nil` when the answer carries no string content.
    func parse<T: SchemaProtocol>(
        parameters: ChatCompletionParseParameters<T>,
        requestOptions: RequestOptions? = nil
    ) throws -> ChatCompletionParseResult<T> {
        let result = try self.create(
            parameters: parameters.createParameters,
            requestOptions: requestOptions
        )
        return try ChatCompletionParseResult(result)
    }
}
