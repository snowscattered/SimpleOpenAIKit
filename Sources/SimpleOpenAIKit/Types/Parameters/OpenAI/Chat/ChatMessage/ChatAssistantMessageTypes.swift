//
//  ChatAssistantMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatAssistantAudio {
    public var id: String
    /// Result Field
    public let data: String?
    public let expires_at: String?
    public let transcript: String?
}

@CodableByConstant
public enum ChatAssistantContent {
    case text(ChatTextContent)
    case refusal(ChatRefusalContent)
}
@SingleOrArray
public enum ChatStringOrAssistantContent {
    case string(String)
    case array([ChatAssistantContent])
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAssistantFunctionCall {
    public var name: String
    public var arguments: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAssistantFunction {
    public var name: String
    public var arguments: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatFunctionToolCall {
    public static let type: String = "function"
    public var id: String
    public var function: ChatAssistantFunction
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAssistantCustom {
    public var input: String
    public var name: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCustomToolCall {
    public static let type: String = "custom"
    public var id: String
    public var custom: ChatAssistantCustom
}

@CodableByConstant
public enum ChatToolCall {
    case function(ChatFunctionToolCall)
    case custom(ChatCustomToolCall)
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAnnotationURLCitation {
    public var end_index: Int
    public var start_index: Int
    public var title: String
    public var url: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatAnnotation {
    public static let type: String = "url_citation"
    public var url_citation: ChatAnnotationURLCitation
}

// This is special because its results cannot be exhaustively enumerated outside the OpenAI library.
@BaseModelWithExtra
@PublicInit
public struct ChatAssistantMessage {
    public static let role: String = "assistant"
    public var audio: ChatAssistantAudio?
    public var content: ChatStringOrAssistantContent?
    public var function_call: ChatAssistantFunctionCall?
    public var tool_calls: [ChatToolCall]?
    public var refusal: String?
    public var name: String?
    public var reasoning_content: String?
    /// Result Field
    public let annotation: [ChatAnnotation]?
}
