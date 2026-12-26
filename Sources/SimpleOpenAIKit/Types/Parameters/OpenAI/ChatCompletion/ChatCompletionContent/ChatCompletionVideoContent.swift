//
//  ChatCompletionVideoContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Video Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionVideoURL {
    public var url: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionVideoContent {
    public static let type: String = "video_url"
    public var video_url: ChatCompletionVideoURL
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
