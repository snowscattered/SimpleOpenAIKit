//
//  ChatAudioContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Audio Content
@CodableLiteral
public enum ChatInputAudioFormat: String {
    case wav, mp3
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatInputAudio {
    public var data: String
    public var format: ChatInputAudioFormat?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatAudioContent {
    public static let type: String = "input_audio"
    public var input_audio: ChatInputAudio
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
