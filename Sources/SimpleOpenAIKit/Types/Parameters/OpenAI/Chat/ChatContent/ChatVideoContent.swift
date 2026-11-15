//
//  ChatVideoContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Video Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatVideoURL {
    public var url: String
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatVideoContent {
    public static let type: String = "video_url"
    public var video_url: ChatVideoURL
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
