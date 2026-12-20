//
//  ResponseInputItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

public typealias ResponseBaseItem = ExtensionTypeParameters
@CodableByConstant(nilCase: "message", still: true, defaultCase: "unkowned")
@nonexhaustive
public enum ResponseInputItem {
    case message(ResponseMessageItem)
    case reasoning(ResponseReasoningItem)
    
    case additional_tools(ResponseAdditionalToolsItem)
    case function_call(ResponseFunctionToolCallItem)
    case function_call_output(ResponseFunctionToolCallOutputItem)
    case custom_tool_call(ResponseCustomToolCallItem)
    case custom_tool_call_output(ResponseCustomToolCallOutputItem)
    case web_search(ResponseWebSearchItem)
    case image_generarion_call(ResponseImageGenerationCallItem)
    case tool_search_call(ResponseToolSearchCall)
    case tool_search_call_output(ResponseToolSearchOutputItem)
    
    case video_metadata_call(ResponseVideoMetadataCallItem)
    case video_metadata_call_ouput(ResponseVideoMetadataCallOutputItem)
    case video_read_call(ResponseVideoReadCallItem)
    case video_read_call_output(ResponseVideoReadCallOutputItem)
    // Codex Agent Message
    case agent_message(ResponseAgentMessageItem)
    
    case unkowned(ResponseBaseItem)
}

public extension ResponseInputItem {
    static func developer(_ content: ResponseStringOrContent) -> Self {
        return .message(.EasyInputMessage(.init(role: .developer, content: content)))
    }
    static func system(_ content: ResponseStringOrContent) -> Self {
        return .message(.EasyInputMessage(.init(role: .system, content: content)))
    }
    static func user(_ content: ResponseStringOrContent) -> Self {
        return .message(.EasyInputMessage(.init(role: .user, content: content)))
    }
    static func assistant(_ content: ResponseStringOrContent) -> Self {
        return .message(.EasyInputMessage(.init(role: .assistant, content: content)))
    }
}

@SingleOrArray
public enum ResponseInput {
    case string(String)
    case array([ResponseInputItem])
}
