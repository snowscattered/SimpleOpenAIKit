//
//  ChatCommon.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/10/26.
//
import Foundation
import SimpleCodableMacro

// ChatResult.Choice.Logprobs
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionTopLogprob {
    public let token: String
    public let bytes: [Int]?
    public let logprob: Double
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionTokenLogprob {
    public let token: String
    public let bytes: [Int]?
    public let logprob: Double
    public let top_logprobs: [ChatCompletionTopLogprob]
}
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionLogprobs {
    public let content: [ChatCompletionTokenLogprob]?
    public let refusal: [ChatCompletionTokenLogprob]?
}

// ChatResult.Choice.FinshReason
@CodableLiteral
public enum ChatCompletionChoiceFinshReason: String {
    case stop
    case length
    case tool_calls
    case content_filter
    case function_call
}

// ChatResult.Usage
@BaseModelWithExtra
@PublicInit
public struct ChatCompletionCompletionTokensDetails {
    public let accepted_prediction_tokens: Int?
    public let audio_tokens: Int?
    public let reasoning_tokens: Int?
    public let rejected_prediction_tokens: Int?
    public let text_tokens: Int?
}
@BaseModelWithExtra
@PublicInit
public struct ChatCompletionPromptTokensDetails {
    public let audio_tokens: Int?
    public let cached_tokens: Int?
    public let cache_write_tokens: Int?
    public let image_tokens: Int?
    public let text_tokens: Int?
}
@BaseModelWithExtra
@PublicInit
public struct ChatCompletionUsage {
    public let prompt_tokens: Int
    public let completion_tokens: Int
    public let total_tokens: Int
    public let prompt_tokens_details: ChatCompletionPromptTokensDetails?
    public let completion_tokens_details: ChatCompletionCompletionTokensDetails?
}
