//
//  AnthropicModelsAsyncResource.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/12/26.
//

import Foundation

public extension AnthropicAsyncAPIResource.ModelsAsyncResource {
    /// Iterate the available models, requesting the next page with the `after_id` cursor.
    func list(
        after_id: String? = nil,
        before_id: String? = nil,
        limit: Int? = nil,
        requestOptions: RequestOptions? = nil
    ) async throws -> AsyncThrowingPages<AnthropicModelsListPage> {
        let url = try clientOption.getServerUrl(path: "/models")
        let parameters: AnthropicModelsListParameters = .init(
            after_id: after_id,
            before_id: before_id,
            limit: limit
        )
        return try await AsyncThrowingPages(parameters: parameters) { [clientOption] parameters in
            let result: AnthropicModelsListPage = try await AnthropicSession.shared.AsyncResponse(
                url,
                payload: parameters,
                requestOptions: requestOptions,
                clientOption: clientOption,
                method: .get
            )
            return result
        }
    }
    /// Fetch one model's metadata.
    func retrieve(
        model: String,
        requestOptions: RequestOptions? = nil
    ) async throws -> ModelResult {
        let url = try clientOption.getServerUrl(path: "/models/\(model)")
        return try await AnthropicSession.shared.AsyncResponse(
            url,
            payload: nil as String?,
            requestOptions: requestOptions,
            clientOption: self.clientOption,
            method: .get
        )
    }
}
