//
//  ChatCompletionMessage.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelWithExtra
public struct CustomMessage {
    public var role: String
    public init(role: String, extra: [String: BaseType] = [:]) {
        self.role = role
        self.extra = extra
    }
}

@CodableByConstant(field: "role", defaultCase: "custom")
@nonexhaustive
public enum ChatCompletionMessage {
    case developer(ChatCompletionDeveloperMessage)
    case system(ChatCompletionSystemMessage)
    case user(ChatCompletionUserMessage)
    case assistant(ChatCompletionAssistantMessage)
    case tool(ChatCompletionToolMessage)
    case function(ChatCompletionFunctionMessage)
    // Extension OpenAI
    case custom(CustomMessage)
}

public extension ChatCompletionMessage {
    static func developer(_ content: ChatCompletionStringOrTextContent) -> Self {
        .developer(.init(content: content))
    }
    static func system(_ content: ChatCompletionStringOrTextContent) -> Self {
        .system(.init(content: content))
    }
    static func user(_ content: ChatCompletionStringOrContent) -> Self {
        .user(.init(content: content))
    }
    static func assistant(_ content: ChatCompletionStringOrAssistantContent, reason: String?) -> Self {
        .assistant(.init(content: content, reasoning_content: reason))
    }
}
