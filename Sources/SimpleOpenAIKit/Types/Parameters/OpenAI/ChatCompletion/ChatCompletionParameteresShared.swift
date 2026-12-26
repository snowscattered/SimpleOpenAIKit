//
//  ChatCompletionParameteresShared.swift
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
public struct ChatCompletionStreamOptions {
    public var include_obfuscation: Bool?
    public var include_usage: Bool?
}

// MARK: - Audio

@CodableLiteral
public enum ChatCompletionAudioFormat: String {
    case wav, aac, mp3, flac, opus, pcm16
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAudio {
    public var voice: String
    public var format: ChatCompletionAudioFormat
}

// MARK: - FuncionCall
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFunctionCallOption {
    public var name: String
}
@CodableLiteral
public enum ChatCompletionFunctionCallLiteral: String {
    case auto, none
}
@CodableTraversal
public enum ChatCompletionFunctionCall {
    case literal(ChatCompletionFunctionCallLiteral)
    case option(ChatCompletionFunctionCallOption)
}

// MARK: - Tool
/// MARK: FunctionTool
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFunction {
    public var name: String
    public var description: String?
    public var parameters: [String: BaseType]?
    public var strict: Bool?
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFunctionTool {
    public static let type: String = "function"
    public var function: ChatCompletionFunction
}
/// MARK: CustomTool
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustomTextFormat {
    public static let type: String = "text"
}
@CodableLiteral
public enum ChatCompletionCustomGrammarFormatSyntax: String {
    case lark
    case regex
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustomGrammarFormatGrammar {
    public var definition: String
    public var syntax: ChatCompletionCustomGrammarFormatSyntax
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustomGrammarFormat {
    public static let type: String = "grammar"
    public var grammar: ChatCompletionCustomGrammarFormatGrammar
}
@CodableByConstant
public enum ChatCompletionCustomFormat {
    case text(ChatCompletionCustomTextFormat)
    case grammar(ChatCompletionCustomGrammarFormat)
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustom {
    public var name: String
    public var description: String?
    public var format: ChatCompletionCustomFormat
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionCustomTool {
    public static let type: String = "custom"
    public var custom: ChatCompletionCustom
}

public typealias ChatCompletionServeTool = ExtensionTypeParameters
@CodableByConstant(defaultCase: "unkowned")
public enum ChatCompletionTool {
    case function(ChatCompletionFunctionTool)
    case custom(ChatCompletionCustomTool)
    // Extension OpenAI
    case unkowned(ChatCompletionServeTool)
}

// MARK: - Tool Choice

@CodableLiteral
public enum ChatCompletionToolChoiceLiteral: String {
    case none, auto, required
}
@CodableLiteral
public enum ChatCompletionAllowedToolsMode: String {
    case all, required
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAllowedTools {
    public var mode: ChatCompletionAllowedToolsMode
    public var tools: [String: BaseType]
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAllowedToolChoiceType {
    public static let type: String = "allowed_tools"
    public var allowed_tools: ChatCompletionAllowedTools
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionNamedToolChoiceFunction {
    public var name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionNamedToolChoiceCustom {
    public var name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionNamedToolChoiceType {
    public static let type: String = "function"
    public var function: ChatCompletionNamedToolChoiceFunction
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionNamedToolChoiceCustomType {
    public static let type: String = "custom"
    public var custom: ChatCompletionNamedToolChoiceCustom
}
//@CodableTraversal
@CodableByConstantAndSingle(singleCase: "literal")
public enum ChatCompletionToolChoice {
    case literal(ChatCompletionToolChoiceLiteral)
    case allowed_tools(ChatCompletionAllowedToolChoiceType)
    case function(ChatCompletionNamedToolChoiceType)
    case custom(ChatCompletionNamedToolChoiceCustomType)
}

// MARK: - Response Format

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionJSONSchema {
    public var name: String
    public var description: String?
    public var schema: [String: BaseType]
    public var strict: Bool?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionResponseFormatText {
    public static let type: String = "text"
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionResponseFormatJSONSchema {
    public static let type: String = "json_schema"
    public var json_schema: ChatCompletionJSONSchema
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionResponseFormatJSONObject {
    public static let type: String = "json_object"
}

@CodableByConstant
public enum ChatCompletionResponseFormat {
    case text(ChatCompletionResponseFormatText)
    case json_schema(ChatCompletionResponseFormatJSONSchema)
    case json_object(ChatCompletionResponseFormatJSONObject)
}

// MARK: - Prediction Content

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionPredictionContent {
    public static let type: String = "content"
    public var content: ChatCompletionStringOrTextContent
}

// MARK: - Web Search Option

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionWebSearchUserLocationApproximate {
    public var city: String
    public var country: String
    public var region: String
    public var timezone: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionWebSearchUserLocation {
    public static let type: String = "approximate"
    public var approximate: ChatCompletionWebSearchUserLocationApproximate
}

@CodableLiteral
public enum ChatCompletionSearchContextSize: String {
    case low, medium, high
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionWebSearchOption {
    public var search_context_size: ChatCompletionSearchContextSize?
    public var user_location: ChatCompletionWebSearchUserLocation?
}

// MARK: - Chat Parameters

public typealias ChatCompletionReasoningEffort = OpenAIReasoningEffort

@CodableLiteral
public enum ChatCompletionModality: String {
    case text, audio
}

@CodableLiteral
public enum ChatCompletionPromptCacheRetention: String {
    case `in-memory`, `24h`
}

@CodableLiteral
public enum ChatCompletionServiceTier: String {
    case auto, `default`, flex, scale, priority, fast
}

@CodableLiteral
public enum ChatCompletionVerbosity: String {
    case low, medium, high
}

public typealias ChatCompletionMetaData = OpenAIMetaData
