//
//  ResponseCreateResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/11/26.
//
import Foundation
import SimpleCodableMacro

// ResponseCreateResult.IncompleteDetails
@CodableLiteral
public enum ResponseIncompleteReason: String {
    case max_output_tokens
    case content_filter
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseIncompleteDetails {
    public let reason: ResponseIncompleteReason?
}

// ResponseCreateResult.Error
@CodableLiteral
public enum ResponseErrorCode: String {
    case server_error
    case rate_limit_exceeded
    case invalid_prompt
    case data_residency_mismatch
    case bio_policy
    case vector_store_timeout
    case invalid_image
    case invalid_image_format
    case invalid_base64_image
    case invalid_image_url
    case image_too_large
    case image_too_small
    case image_parse_error
    case image_content_policy_violation
    case invalid_image_mode
    case image_file_too_large
    case unsupported_image_media_type
    case empty_image_file
    case failed_to_download_image
    case image_file_not_found
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseError {
    public let code: ResponseErrorCode
    public let message: String
}

// ResponseCreateResult.Conversation
@BaseModelNoWithExtra
@PublicInit
public struct ResponseResultConversation {
    public let id: String
}
// ResponseCreateResult.Status
@CodableLiteral
public enum ResponseStatus: String {
    case completed
    case failed
    case in_progress
    case cancelled
    case queued
    case incomplete
}
// ResponseCreateResult.Usage
@BaseModelWithExtra
@PublicInit
public struct ResponseInputTokensDetails {
    public let cached_tokens: Int
    public var cache_write_tokens: Int = 0  // In OpenAI, is must
    public let cache_write_tokens_details: [String: Int]?
}
@BaseModelWithExtra
@PublicInit
public struct ResponseOutputTokensDetails {
    public let reasoning_tokens: Int
}
@BaseModelWithExtra
@PublicInit
public struct ResponseUsage {
    public let input_tokens: Int
    public let output_tokens: Int
    public let total_tokens: Int
    public let input_tokens_details: ResponseInputTokensDetails
    public let output_tokens_details: ResponseOutputTokensDetails
}

//public typealias ResponseOutputItem = ResponseInputItem
@CodableByConstant(defaultCase: "unkowned")
@nonexhaustive
public enum ResponseOutputItem {
    case message(ResponseOutputMessage)  // Not Bind with ResponseInputItem
    case reasoning(ResponseReasoningItem)
    
    case video_metadata_call(ResponseVideoMetadataCallItem)
    case video_metadata_call_ouput(ResponseVideoMetadataCallOutputItem)
    case video_read_call(ResponseVideoReadCallItem)
    case video_read_call_output(ResponseVideoReadCallOutputItem)
    
    case function_call(ResponseFunctionToolCallItem)
    case function_call_output(ResponseFunctionToolCallOutputItem)
    case custom_tool_call(ResponseCustomToolCallItem)
    case custom_tool_call_output(ResponseCustomToolCallOutputItem)
    case web_search(ResponseWebSearchItem)
    
    case unkowned(ResponseBaseItem)
}
extension ResponseOutputItem {
    public func toInputItem() -> ResponseInputItem {
        switch self {
        case .message(let item):                   return .message(.OutputMessage(item))
        case .reasoning(let item):                 return .reasoning(item)
        
        case .video_metadata_call(let item):       return .video_metadata_call(item)
        case .video_metadata_call_ouput(let item): return .video_metadata_call_ouput(item)
        case .video_read_call(let item):           return .video_read_call(item)
        case .video_read_call_output(let item):    return .video_read_call_output(item)
            
        case .function_call(let item):             return .function_call(item)
        case .function_call_output(let item):      return .function_call_output(item)
        case .custom_tool_call(let item):          return .custom_tool_call(item)
        case .custom_tool_call_output(let item):   return .custom_tool_call_output(item)
        case .web_search(let item):                return .web_search(item)
            
        case .unkowned(let item):                  return .unkowned(item)
        }
    }
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseCreateResult {
    public static let object: String = "response"
    public let id: String
    public let created_at: Double
    public let error: ResponseError?
    public let incomplete_details: ResponseIncompleteDetails?
    public let instructions: String?
    public let metadata: OpenAIMetaData?
    public let model: String
    public let output: [ResponseOutputItem]
    public let parallel_tool_calls: Bool?
    public let temperature: Double?
    public let tool_choice: ResponseToolChoice?
    public let tools: [ResponseTool]?
    public let top_p: Double?
    public let background: Bool?
    public let completed_at: Double?
    public let conversation: ResponseResultConversation?
    public let max_output_tokens: Int?
    public let max_tool_calls: Int?
    public let previous_response_id: String?
    public let prompt: ResponsePrompt?
    public let prompt_cache_key: String?
    public let prompt_cache_retention: ResponsePromptCacheRetention?
    public let reasoning: ResponseReasoning?
    public let safety_identifier: String?
    public let service_tier: ResponseServiceTier?
    public let status: ResponseStatus?
    public let text: ResponseTextConfig?
    public let top_logprobs: Int?
    public let truncation: ResponseTruncation?
    public let usage: ResponseUsage?
    public let user: String?
}
extension ResponseCreateResult {
    public var output_text: String {
        var texts: [String] = []
        for output in self.output {
            if case .message(let message) = output {
                for content in message.content {
                    if case .output_text(let text) = content {
                        texts.append(text.text)
                    }
                }
            }
        }
        return texts.joined(separator: "")
    }
}
extension Array where Element == ResponseInputItem {
    public static func +=(lhs: inout [ResponseInputItem], rhs: [ResponseOutputItem]) {
        lhs.append(contentsOf: rhs.map { $0.toInputItem() })
    }
}
