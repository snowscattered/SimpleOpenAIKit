//
//  ChatCompletionParameters.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelWithExtra(encodeExtra: false)
@PublicInit
public struct ChatCompletionParameters {
    public var model: String
    public var messages: [ChatCompletionMessage]
    public var stream: Bool?
    public var functions: [ChatCompletionFunction]?
    public var function_call: ChatCompletionFunctionCall?
    public var tools: [ChatCompletionTool]?
    public var tool_choice: ChatCompletionToolChoice?
    public var audio: ChatCompletionAudio?
    public var temperature: Double?
    public var top_p: Double?
    public var frequency_penalty: Double?
    public var presence_penalty: Double?
    public var max_tokens: Int?
    public var parallel_tool_calls: Bool?
    public var reasoning_effort: ChatCompletionReasoningEffort?
    public var stream_options: ChatCompletionStreamOptions?
    public var stop: [String]?
    public var response_format: ChatCompletionResponseFormat?
    public var modalities: [ChatCompletionModality]?
    public var seed: Int?
    public var web_search_options: ChatCompletionWebSearchOption?
    public var metadata: ChatCompletionMetaData?
    public var max_completion_tokens: Int?
    public var logit_bias: [String: Int]?
    public var logprobs: Bool?
    public var n: Int?
    public var prediction: ChatCompletionPredictionContent?
    public var prompt_cache_key: String?
    public var prompt_cache_retention: ChatCompletionPromptCacheRetention?
    public var safety_identifier: String?
    public var service_tier: ChatCompletionServiceTier?
    public var store: Bool?
    public var top_logprobs: Int?
    public var verbosity: ChatCompletionVerbosity?
    public var user: String?
}
