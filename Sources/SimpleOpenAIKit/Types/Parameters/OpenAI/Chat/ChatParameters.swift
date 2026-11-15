//
//  ChatParameters.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelWithExtra(encodeExtra: false)
@PublicInit
public struct ChatParameters {
    public var model: String
    public var messages: [ChatMessage]
    public var stream: Bool?
    public var functions: [ChatFunction]?
    public var function_call: ChatFunctionCall?
    public var tools: [ChatTool]?
    public var tool_choice: ChatToolChoice?
    public var audio: ChatAudio?
    public var temperature: Double?
    public var top_p: Double?
    public var frequency_penalty: Double?
    public var presence_penalty: Double?
    public var max_tokens: Int?
    public var parallel_tool_calls: Bool?
    public var reasoning_effort: ChatReasoningEffort?
    public var stream_options: ChatStreamOptions?
    public var stop: [String]?
    public var response_format: ChatResponseFormat?
    public var modalities: [ChatModality]?
    public var seed: Int?
    public var web_search_options: ChatWebSearchOption?
    public var metadata: ChatMetaData?
    public var max_completion_tokens: Int?
    public var logit_bias: [String: Int]?
    public var logprobs: Bool?
    public var n: Int?
    public var prediction: ChatPredictionContent?
    public var prompt_cache_key: String?
    public var prompt_cache_retention: ChatPromptCacheRetention?
    public var safety_identifier: String?
    public var service_tier: ChatServiceTier?
    public var store: Bool?
    public var top_logprobs: Int?
    public var verbosity: ChatVerbosity?
    public var user: String?
}
