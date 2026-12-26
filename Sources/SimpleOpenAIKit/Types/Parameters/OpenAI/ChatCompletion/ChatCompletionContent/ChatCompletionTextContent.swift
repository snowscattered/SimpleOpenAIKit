//
//  ChatCompletionTextContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Text Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionTextContent {
    public static let type: String = "text"
    public var text: String
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}

@SingleOrArray
public enum ChatCompletionStringOrTextContent {
    case string(String)
    case array([ChatCompletionTextContent])
}
