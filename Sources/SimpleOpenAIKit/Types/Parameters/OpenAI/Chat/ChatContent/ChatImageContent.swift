//
//  ChatImageContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Image Content
@CodableLiteral
public enum ChatImageDetail: String {
    case auto, low, high
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatImageURL {
    public var url: String
    public var detail: ChatImageDetail?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatImageContent {
    public static let type: String = "image_url"
    public var image_url: ChatImageURL
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
