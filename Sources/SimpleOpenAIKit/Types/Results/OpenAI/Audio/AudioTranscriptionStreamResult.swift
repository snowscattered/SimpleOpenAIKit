//
//  AudioTranscriptionStreamResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/11/26.
//
import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct AudioTranscriptionTextSegmentEvent {
    public static let type: String = "transcript.text.segment"
    public let id: String
    public let end: Double
    public let speaker: String
    public let start: Double
    public let text: String
}
@BaseModelNoWithExtra
@PublicInit
public struct AudioTranscriptionTextDeltaEvent {
    public static let type: String = "transcript.text.delta"
    public let delta: String
    public let logprobs: [AudioTranscriptionLogprob]?
    public let segment_id: String?
}

@BaseModelNoWithExtra
@PublicInit
public struct AudioTranscriptionTextDoneEvent {
    public static let type: String = "transcript.text.done"
    public let text: String
    public let logprobs: [AudioTranscriptionLogprob]?
    public let usage: AudioTranscriptionUsageTokens?
}

@CodableByConstant
@nonexhaustive
public enum AudioTranscriptionStreamResult {
    case segment(AudioTranscriptionTextSegmentEvent)
    case delta(AudioTranscriptionTextDeltaEvent)
    case done(AudioTranscriptionTextDoneEvent)
}
