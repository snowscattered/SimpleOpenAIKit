//
//  ChatCompletionFileContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

/// File Content
@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFileFile {
    public var file_id: String?
    public var file_data: String?
    public var filename: String?
}

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionFileContent {
    public static let type: String = "file"
    public var file: ChatCompletionFileFile
    public var prompt_cache_breakpoint: PromptCacheBreakpoint?
}
