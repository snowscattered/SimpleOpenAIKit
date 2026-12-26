//
//  ChatResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/8/26.
//
import Foundation
import SimpleCodableMacro

public typealias ChatCompletionCreateMessage = ChatCompletionAssistantMessage

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCreateChoice {
    public let index: Int
    public let message: ChatCompletionCreateMessage
    public let finish_reason: ChatCompletionChoiceFinshReason
    public let logprobs: ChatCompletionLogprobs?
}
// ChatResult
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCreateResult {
    public static let object: String = "chat.completion"
    public let id: String
    public let created: Int
    public let model: String
    public let choices: [ChatCompletionCreateChoice]
    public let service_tier: ChatCompletionServiceTier?
    public let system_fingerprint: String?
    public let usage: ChatCompletionUsage?
}
