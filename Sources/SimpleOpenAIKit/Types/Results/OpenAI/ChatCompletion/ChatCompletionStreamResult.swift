//
//  ChatCompletionStreamResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/8/26.
//

import Foundation
import SimpleCodableMacro

// Choice
@CodableLiteral
public enum ChatCompletionStreamChoiceRole: String {
    case developer
    case system
    case user
    case assistant
    case tool
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFunctionCallDelta {
    public let name: String?
    public let arguments: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionToolCallFunctionDelta {
    public let name: String?
    public let arguments: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionToolCallDelta {
    public var type: String? = "function"
    public let index: Int
    public let id: String?
    public let function: ChatCompletionFunctionCallDelta?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionDelta{
    public let content: String?
    public let function_call: ChatCompletionToolCallFunctionDelta?
    public let refusal: String?
    public let role: ChatCompletionStreamChoiceRole?
    public let tool_calls: [ChatCompletionToolCallDelta]?
    /// Extension OpenAI API
    public let reasoning_content: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionStreamChoice{
    public let delta: ChatCompletionDelta
    public let finish_reason: ChatCompletionChoiceFinshReason?
    public let index: Int
    public let logprobs: ChatCompletionLogprobs?
}

// StreamResult
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionStreamResult {
    public static let object: String = "chat.completion"
    public let id: String
    public let choices: [ChatCompletionStreamChoice]
    public let created: Int
    public let model: String
    public let service_tier: ChatCompletionServiceTier?
    public let system_fingerprint: String?
    public let usage: ChatCompletionUsage?
}
