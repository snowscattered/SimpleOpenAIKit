//
//  ChatCompletionParseParameters.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/10/5.
//

import Foundation
import SimpleCodableMacro

@PublicInit
public struct ChatCompletionParseParameters<T: SchemaProtocol> {
    public var model: String
    public var messages: [ChatCompletionMessage]
    public var response_format: T.Type?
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

extension ChatCompletionParseParameters {
    var createParameters: ChatCompletionParameters {
        .init(
            model: self.model,
            messages: self.messages,
            functions: self.functions,
            function_call: self.function_call,
            tools: self.tools,
            tool_choice: self.tool_choice,
            audio: self.audio,
            temperature: self.temperature,
            top_p: self.top_p,
            frequency_penalty: self.frequency_penalty,
            presence_penalty: self.presence_penalty,
            max_tokens: self.max_tokens,
            parallel_tool_calls: self.parallel_tool_calls,
            reasoning_effort: self.reasoning_effort,
            stream_options: self.stream_options,
            stop: self.stop,
            response_format: self.response_format.map { .init($0) },
            modalities: self.modalities,
            seed: self.seed,
            web_search_options: self.web_search_options,
            metadata: self.metadata,
            max_completion_tokens: self.max_completion_tokens,
            logit_bias: self.logit_bias,
            logprobs: self.logprobs,
            n: self.n,
            prediction: self.prediction,
            prompt_cache_key: self.prompt_cache_key,
            prompt_cache_retention: self.prompt_cache_retention,
            safety_identifier: self.safety_identifier,
            service_tier: self.service_tier,
            store: self.store,
            top_logprobs: self.top_logprobs,
            verbosity: self.verbosity,
            user: self.user
        )
    }
}
