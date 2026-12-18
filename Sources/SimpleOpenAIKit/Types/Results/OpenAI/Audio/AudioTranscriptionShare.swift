//
//  AudioTranscriptionShare.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/11/26.
//
import Foundation
import SimpleCodableMacro

// AudioTranscriptionCreateResult.AudioTranscription.Logprob
@BaseModelNoWithExtra
@PublicInit
public struct AudioTranscriptionLogprob {
    public let token: String?
    public let bytes: [Int]?
    public let logprob: Double?
}

// AudioTranscriptionCreateResult.Usage
@BaseModelWithExtra
@PublicInit
public struct AudioTranscriptionUsageInputTokenDetails {
    public let audio_tokens: Int?
    public let text_tokens: Int?
}
@BaseModelWithExtra
@PublicInit
public struct AudioTranscriptionUsageTokens {
    public static let type: String = "tokens"
    public let input_tokens: Int?
    public let output_tokens: Int?
    public let total_tokens: Int?
    public let input_token_details: AudioTranscriptionUsageInputTokenDetails?
}
@BaseModelNoWithExtra
@PublicInit
public struct AudioTranscriptionUsageDuration {
    public static let type: String = "duration"
    public let seconds: Double
}
@CodableByConstant(nilCase: "tokens", still: true)
public enum AudioTranscriptionUsage {
    case tokens(AudioTranscriptionUsageTokens)
    case duration(AudioTranscriptionUsageDuration)
}
