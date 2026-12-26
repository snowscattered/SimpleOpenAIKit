//
//  ChatCompletionAudioContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Audio Content
@CodableLiteral
public enum ChatCompletionInputAudioFormat: String {
    case wav, mp3
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionInputAudio {
    public var data: String
    public var format: ChatCompletionInputAudioFormat?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionAudioContent {
    public static let type: String = "input_audio"
    public var input_audio: ChatCompletionInputAudio
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
