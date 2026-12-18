//
//  AnthropicModelParameters.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/13/26.
//

import Foundation
import SimpleCodableMacro

// MARK: - List
@BaseModelWithExtra(encodeExtra: false)
@PublicInit
public struct AnthropicModelsListParameters {
    public var after_id: String?
    public var before_id: String?
    public var limit: Int?
}
