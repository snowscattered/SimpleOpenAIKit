//
//  ChatMessage.swift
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
public enum ChatMessage {
    case developer(ChatDeveloperMessage)
    case system(ChatSystemMessage)
    case user(ChatUserMessage)
    case assistant(ChatAssistantMessage)
    case tool(ChatToolMessage)
    case function(ChatFunctionMessage)
    // Extension OpenAI
    case custom(CustomMessage)
}

public extension ChatMessage {
    static func developer(_ content: ChatStringOrTextContent) -> Self {
        .developer(.init(content: content))
    }
    static func system(_ content: ChatStringOrTextContent) -> Self {
        .system(.init(content: content))
    }
    static func user(_ content: ChatStringOrContent) -> Self {
        .user(.init(content: content))
    }
    static func assistant(_ content: ChatStringOrAssistantContent, reason: String?) -> Self {
        .assistant(.init(content: content, reasoning_content: reason))
    }
}
