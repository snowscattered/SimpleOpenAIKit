//
//  ChatCompletionImageContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Image Content
@CodableLiteral
public enum ChatCompletionImageDetail: String {
    case auto, low, high
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionImageURL {
    public var url: String
    public var detail: ChatCompletionImageDetail?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionImageContent {
    public static let type: String = "image_url"
    public var image_url: ChatCompletionImageURL
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
