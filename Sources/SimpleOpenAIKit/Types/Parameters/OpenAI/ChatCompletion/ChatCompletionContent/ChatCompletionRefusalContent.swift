//
//  ChatCompletionRefusalContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Refusal Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionRefusalContent: Codable {
    public static let type: String = "refusal"
    public var refusal: String
}
