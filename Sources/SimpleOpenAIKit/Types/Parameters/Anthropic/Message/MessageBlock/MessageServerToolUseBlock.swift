//
//  MessageServerToolUseBlock.swift
//  SimpleOpenAIKit
//
//  Created by snow on 7/1/26.
//

import Foundation
import SimpleCodableMacro

// 定义 name 枚举
@CodableLiteral
public enum MessageServerToolUseName: String {
    case web_search
    case web_fetch
//    case code_execution
//    case bash_code_execution
//    case text_editor_code_execution
//    case tool_search_tool_regex
//    case tool_search_tool_bm25
}

@BaseModelNoWithExtra
@PublicInit
public struct MessageServerToolUseBlock {
    public static let type: String = "server_tool_use"
    public var id: String
    public var name: MessageServerToolUseName
    public var input: [String: BaseType]
    public var caller: MessageCaller?
    public var cache_control: MessageCacheCreation?
    
    // Extension By Deepseek
    public var kind: String?
}
