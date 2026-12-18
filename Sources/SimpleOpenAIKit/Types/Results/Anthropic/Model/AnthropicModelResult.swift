//
//  AnthropicModelResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/14/26.
//

import Foundation
import SimpleCodableMacro

// MARK: - List
@BaseModelWithExtra
@PublicInit
public struct AnthropicModelsListPage: PageProtocol {
    public let data: [ModelResult]
    public let has_more: Bool?
    public let before_id: String?
    public let after_id: String?
    public func next_page_param(param: AnthropicModelsListParameters) -> AnthropicModelsListParameters? {
        var next = param
        if param.before_id != nil {
            guard let before_id = before_id else { return nil }
            next.before_id = before_id
            next.after_id = nil
        } else {
            guard let after_id = after_id else { return nil }
            next.after_id = after_id
            next.before_id = nil
        }
        return next
    }
}
