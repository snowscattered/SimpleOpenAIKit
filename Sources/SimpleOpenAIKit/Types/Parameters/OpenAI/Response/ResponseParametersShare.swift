//
//  ResponseSupport.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/25/26.
//

import Foundation
import SimpleCodableMacro

// MARK: - Item
@CodableLiteral
public enum ResponsePromptCacheBreakpointModel: String {
    case explicit
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponsePromptCacheBreakpoint {
    public var model: ResponsePromptCacheBreakpointModel
}

@CodableLiteral
public enum ResponseItemStatusLiteral: String {
    case in_progress, completed, incomplete
}

// MARK: - Conversation
@BaseModelNoWithExtra
@PublicInit
public struct ResponseConversationStruct {
    public var id: String
}

@CodableTraversal
public enum ResponseConversation {
    case string(String)
    case object(ResponseConversationStruct)
}

// MARK: - ResponseToolChoice
@CodableLiteral
public enum ResponseToolChoiceOptions: String {
    case none, auto, required
}
@CodableLiteral
public enum ResponseToolChoiceAllowedModel: String {
    case auto, required
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceAllowed {
    public static let type: String = "allowed_tools"
    public var mode: ResponseToolChoiceAllowedModel
    public var tools: [[String: BaseType]]
}
@CodableLiteral
public enum ResponseToolChoiceTypesType: String {
    case file_search
    case web_search_preview
    case computer_use_preview
    case image_generation
    case code_interpreter
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceTypes {
    public var type: ResponseToolChoiceTypesType
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceFunction {
    public static let type: String = "function"
    public let name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceMcp {
    public static let type: String = "mcp"
    public let server_label: String
    public let name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceCustom {
    public static let type: String = "custom"
    public var name: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceApplyPatch {
    public static let type: String = "apply_patch"
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolChoiceShell {
    public static let type: String = "shell"
}

@CodableByConstantAndSingle(singleCase: "option", defaultCase: "types")
public enum ResponseToolChoice {
    case option(ResponseToolChoiceOptions)
    case allowed(ResponseToolChoiceAllowed)
    case types(ResponseToolChoiceTypes)
    case function(ResponseToolChoiceFunction)
    case mcp(ResponseToolChoiceMcp)
    case custom(ResponseToolChoiceCustom)
    case apply_patch(ResponseToolChoiceApplyPatch)
    case shell(ResponseToolChoiceShell)
}

public typealias ResponseReasoningEffort = OpenAIReasoningEffort

@CodableLiteral
public enum ResponseReasoningContext: String {
    case auto, current_turn, all_turns
}

@CodableLiteral
public enum ResponseReasoningSummaryLiteral: String {
    case auto, concise, detailed
}

public typealias ResponseReasoningGenerateSummary = ResponseReasoningSummaryLiteral

@BaseModelNoWithExtra
@PublicInit
public struct ResponseReasoning {
    public var effort: ResponseReasoningEffort? = ResponseReasoningEffort.none
    public var context: ResponseReasoningContext?
    public var mode: String?
    public var summary: ResponseReasoningSummaryLiteral?
    public var generate_summary: ResponseReasoningGenerateSummary?
}

// MARK: - Include
@CodableLiteral
public enum ResponseInclude: String {
    case file_search_call_results = "file_search_call.results"
    case web_search_call_results = "web_search_call.results"
    case web_search_call_action_sources = "web_search_call.action.sources"
    case message_input_image_image_url = "message.input_image.image_url"
    case computer_call_output_output_image_url = "computer_call_output.output.image_url"
    case code_interpreter_call_outputs = "code_interpreter_call.outputs"
    case reasoning_encrypted_content = "reasoning.encrypted_content"
    case message_output_text_logprobs = "message.output_text.logprobs"
}

// MARK: - Image
@CodableLiteral
public enum ResponseImageContextCompression: String {
    case auto, enabled, disabled
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseImage {
    public var context_compression: ResponseImageContextCompression
}

// MARK: - Context Management

@BaseModelNoWithExtra
@PublicInit
public struct ResponseContextManagement {
    public var type: String
    public var compact_threshold: Int?
}

// MARK: - Stream Options

@BaseModelNoWithExtra
@PublicInit
public struct ResponseStreamOptions {
    public var include_obfuscation: Bool?
    public var include_usage: Bool?
}

// MARK: - Response Format & Text Config

@BaseModelNoWithExtra
@PublicInit
public struct ResponseFormatText {
    public static let type: String = "text"
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseFormatJSONSchema {
    public static let type: String = "json_schema"
    public var name: String
    public var description: String?
    @BaseModelFieldAlias("schema_")
    public var schema: [String: BaseType]
    public var strict: Bool?
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseFormatJSONObject {
    public static let type: String = "json_object"
}


@CodableByConstant
public enum ResponseFormatTextConfig {
    case text(ResponseFormatText)
    case json_schema(ResponseFormatJSONSchema)
    case json_object(ResponseFormatJSONObject)
}

@CodableLiteral
public enum ResponseVerbosity: String {
    case low, medium, high
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseTextConfig {
    public var format: ResponseFormatTextConfig?
    public var verbosity: ResponseVerbosity?
}

// MARK:
@CodableLiteral
public enum ResponseAccessPrograms: String {
    case standard, daybreak_blue, daybreak_red
}

// MARK: - Moderation
@CodableLiteral
public enum ResponseModerationMode: String {
    case score
    case block
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseModerationPolicyInput {
    public var mode: ResponseModerationMode
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseModerationPolicyOutput {
    public var mode: ResponseModerationMode
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseModerationPolicy {
    public var input: ResponseModerationPolicyInput?
    public var output: ResponseModerationPolicyOutput?
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseModeration {
    public var model: String
    public var policy: ResponseModerationPolicy?
}

// MARK: - Prompt

@BaseModelNoWithExtra
@PublicInit
public struct ResponsePrompt {
    public var id: String
    public var variables: [String: ResponseContent]?
    public var version: String?
}

// MARK: - Prompt Cache
@CodableLiteral
public enum ResponsePromptCacheMode: String {
    case implicit
    case explicit
}

@CodableLiteral
public enum ResponsePromptCacheTTL: String {
    case `30m`
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponsePromptCacheOption {
    public var comparison_response_id: String?
    public var mode: ResponsePromptCacheMode?
    public var prewarm: Bool?
    public var ttl: ResponsePromptCacheTTL?
}

@CodableLiteral
public enum ResponsePromptCacheRetention: String {
    case `in-memory`, `24h`
}

// MARK: - Servive Tier
@CodableLiteral
public enum ResponseServiceTier: String {
    case auto, `default`, flex, scale, priority, fast, ultrafast
}

// MARK: - Truncation
@CodableLiteral
public enum ResponseTruncation: String {
    case auto, disabled
}

public typealias ResponseMetaData = OpenAIMetaData
