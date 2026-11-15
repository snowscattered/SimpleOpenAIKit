//
//  ChatTextContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// Text Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatTextContent {
    public static let type: String = "text"
    public var text: String
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}

@SingleOrArray
public enum ChatStringOrTextContent {
    case string(String)
    case array([ChatTextContent])
}
