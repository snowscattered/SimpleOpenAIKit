//
//  ChatParameteresShared.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

// MARK: Message Content
@BaseModelNoWithExtra
@PublicInit
public struct PromptCacheBreakpoint {
    public static let mode: String = "explicit"
}

// MARK: - Stream Options

@BaseModelNoWithExtra
@PublicInit
public struct ChatStreamOptions {
    public var include_obfuscation: Bool?
    public var include_usage: Bool?
}

// MARK: - Audio

@CodableLiteral
public enum ChatAudioFormat: String {
    case wav, aac, mp3, flac, opus, pcm16
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAudio {
    public var voice: String
    public var format: ChatAudioFormat
}

// MARK: - FuncionCall
@BaseModelNoWithExtra
@PublicInit
public struct ChatFunctionCallOption {
    public var name: String
}
@CodableLiteral
public enum ChatFunctionCallLiteral: String {
    case auto, none
}
@CodableTraversal
public enum ChatFunctionCall {
    case literal(ChatFunctionCallLiteral)
    case option(ChatFunctionCallOption)
}

// MARK: - Tool
/// MARK: FunctionTool
@BaseModelNoWithExtra
@PublicInit
public struct ChatFunction {
    public var name: String
    public var description: String?
    public var parameters: [String: BaseType]?
    public var strict: Bool?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatFunctionTool {
    public static let type: String = "function"
    public var function: ChatFunction
}
/// MARK: CustomTool
@BaseModelNoWithExtra
@PublicInit
public struct ChatCustomTextFormat {
    public static let type: String = "text"
}
@CodableLiteral
public enum ChatCustomGrammarFormatSyntax: String {
    case lark
    case regex
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCustomGrammarFormatGrammar {
    public var definition: String
    public var syntax: ChatCustomGrammarFormatSyntax
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCustomGrammarFormat {
    public static let type: String = "grammar"
    public var grammar: ChatCustomGrammarFormatGrammar
}
@CodableByConstant
public enum ChatCustomFormat {
    case text(ChatCustomTextFormat)
    case grammar(ChatCustomGrammarFormat)
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCustom {
    public var name: String
    public var description: String?
    public var format: ChatCustomFormat
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCustomTool {
    public static let type: String = "custom"
    public var custom: ChatCustom
}

public typealias ChatServeTool = ExtensionTypeParameters
@CodableByConstant(defaultCase: "unkowned")
public enum ChatTool {
    case function(ChatFunctionTool)
    case custom(ChatCustomTool)
    // Extension OpenAI
    case unkowned(ChatServeTool)
}

// MARK: - Tool Choice

@CodableLiteral
public enum ChatToolChoiceLiteral: String {
    case none, auto, required
}
@CodableLiteral
public enum ChatAllowedToolsMode: String {
    case all, required
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatAllowedTools {
    public var mode: ChatAllowedToolsMode
    public var tools: [String: BaseType]
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatAllowedToolChoiceType {
    public static let type: String = "allowed_tools"
    public var allowed_tools: ChatAllowedTools
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatNamedToolChoiceFunction {
    public var name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatNamedToolChoiceCustom {
    public var name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatNamedToolChoiceType {
    public static let type: String = "function"
    public var function: ChatNamedToolChoiceFunction
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatNamedToolChoiceCustomType {
    public static let type: String = "custom"
    public var custom: ChatNamedToolChoiceCustom
}
//@CodableTraversal
@CodableByConstantAndSingle(singleCase: "literal")
public enum ChatToolChoice {
    case literal(ChatToolChoiceLiteral)
    case allowed_tools(ChatAllowedToolChoiceType)
    case function(ChatNamedToolChoiceType)
    case custom(ChatNamedToolChoiceCustomType)
}

// MARK: - Response Format

@BaseModelNoWithExtra
@PublicInit
public struct ChatJSONSchema {
    public var name: String
    public var description: String?
    public var schema: [String: BaseType]
    public var strict: Bool?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatResponseFormatText {
    public static let type: String = "text"
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatResponseFormatJSONSchema {
    public static let type: String = "json_schema"
    public var json_schema: ChatJSONSchema
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatResponseFormatJSONObject {
    public static let type: String = "json_object"
}

@CodableByConstant
public enum ChatResponseFormat {
    case text(ChatResponseFormatText)
    case json_schema(ChatResponseFormatJSONSchema)
    case json_object(ChatResponseFormatJSONObject)
}

// MARK: - Prediction Content

@BaseModelNoWithExtra
@PublicInit
public struct ChatPredictionContent {
    public static let type: String = "content"
    public var content: ChatStringOrTextContent
}

// MARK: - Web Search Option

@BaseModelNoWithExtra
@PublicInit
public struct ChatWebSearchUserLocationApproximate {
    public var city: String
    public var country: String
    public var region: String
    public var timezone: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatWebSearchUserLocation {
    public static let type: String = "approximate"
    public var approximate: ChatWebSearchUserLocationApproximate
}

@CodableLiteral
public enum ChatSearchContextSize: String {
    case low, medium, high
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatWebSearchOption {
    public var search_context_size: ChatSearchContextSize?
    public var user_location: ChatWebSearchUserLocation?
}

// MARK: - Chat Parameters

public typealias ChatReasoningEffort = OpenAIReasoningEffort

@CodableLiteral
public enum ChatModality: String {
    case text, audio
}

@CodableLiteral
public enum ChatPromptCacheRetention: String {
    case `in-memory`, `24h`
}

@CodableLiteral
public enum ChatServiceTier: String {
    case auto, `default`, flex, scale, priority, fast
}

@CodableLiteral
public enum ChatVerbosity: String {
    case low, medium, high
}

public typealias ChatMetaData = OpenAIMetaData
