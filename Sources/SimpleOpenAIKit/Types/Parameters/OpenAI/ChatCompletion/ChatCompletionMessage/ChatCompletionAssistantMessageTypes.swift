//
//  ChatCompletionAssistantMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAssistantAudio {
    public var id: String
    /// Result Field
    public let data: String?
    public let expires_at: String?
    public let transcript: String?
}

@CodableByConstant
public enum ChatCompletionAssistantContent {
    case text(ChatCompletionTextContent)
    case refusal(ChatCompletionRefusalContent)
}
@SingleOrArray
public enum ChatCompletionStringOrAssistantContent {
    case string(String)
    case array([ChatCompletionAssistantContent])
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAssistantFunctionCall {
    public var name: String
    public var arguments: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAssistantFunction {
    public var name: String
    public var arguments: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFunctionToolCall {
    public static let type: String = "function"
    public var id: String
    public var function: ChatCompletionAssistantFunction
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAssistantCustom {
    public var input: String
    public var name: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustomToolCall {
    public static let type: String = "custom"
    public var id: String
    public var custom: ChatCompletionAssistantCustom
}

@CodableByConstant
public enum ChatCompletionToolCall {
    case function(ChatCompletionFunctionToolCall)
    case custom(ChatCompletionCustomToolCall)
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAnnotationURLCitation {
    public var end_index: Int
    public var start_index: Int
    public var title: String
    public var url: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAnnotation {
    public static let type: String = "url_citation"
    public var url_citation: ChatCompletionAnnotationURLCitation
}

// This is special because its results cannot be exhaustively enumerated outside the OpenAI library.
@BaseModelWithExtra
@PublicInit
public struct ChatCompletionAssistantMessage {
    public static let role: String = "assistant"
    public var audio: ChatCompletionAssistantAudio?
    public var content: ChatCompletionStringOrAssistantContent?
    public var function_call: ChatCompletionAssistantFunctionCall?
    public var tool_calls: [ChatCompletionToolCall]?
    public var refusal: String?
    public var name: String?
    public var reasoning_content: String?
    /// Result Field
    public let annotation: [ChatCompletionAnnotation]?
}
