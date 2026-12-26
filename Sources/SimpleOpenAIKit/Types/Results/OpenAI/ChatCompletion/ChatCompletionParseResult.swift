//
//  ChatCompletionParseResult.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/10/6.
//

import Foundation
import SimpleCodableMacro

public struct ChatCompletionParseFunction {
    public let name: String
    public let arguments: String
    public let parsed_arguments: [String: BaseType]?
}

public struct ChatCompletionParseFunctionToolCall {
    public static let type: String = "function"
    public let id: String
    public let function: ChatCompletionParseFunction
}

public struct ChatCompletionParseMessage<T> {
    public static var role: String { "assistant" }
    public let audio: ChatCompletionAssistantAudio?
    public let content: ChatCompletionStringOrAssistantContent?
    public let function_call: ChatCompletionAssistantFunctionCall?
    public let tool_calls: [ChatCompletionParseFunctionToolCall]?
    public let refusal: String?
    public let name: String?
    public let reasoning_content: String?
    /// Result Field
    public let annotation: [ChatCompletionAnnotation]?
    public let parsed: T?
}


public struct ChatCompletionParseChoice<T> {
    public let index: Int
    public let message: ChatCompletionParseMessage<T>
    public let finish_reason: ChatCompletionChoiceFinshReason
    public let logprobs: ChatCompletionLogprobs?
}

public struct ChatCompletionParseResult<T> {
    public static var object: String { "chat.completion" }
    public let id: String
    public let choices: [ChatCompletionParseChoice<T>]
    public let created: Int
    public let model: String
    public let service_tier: ChatCompletionServiceTier?
    public let system_fingerprint: String?
    public let usage: ChatCompletionUsage?
}
// MARK: - To ChatCompletionCreateResult
extension ChatCompletionParseFunction {
    var chatFunction: ChatCompletionAssistantFunction {
        .init(name: self.name, arguments: self.arguments)
    }
}
extension ChatCompletionParseFunctionToolCall {
    var chatAssistantFunctionCall: ChatCompletionToolCall {
        .function(.init(id: self.id, function: self.function.chatFunction))
    }
}
extension ChatCompletionParseMessage {
    var chatAssistantMessage: ChatCompletionAssistantMessage {
        .init(
            audio: self.audio,
            content: self.content,
            function_call: self.function_call,
            tool_calls: self.tool_calls?.map { $0.chatAssistantFunctionCall },
            refusal: self.refusal,
            name: self.name,
            reasoning_content: self.reasoning_content,
            annotation: self.annotation
        )
    }
}
public extension Array where Element == ChatCompletionMessage {
    static func + <T>(lhs: [ChatCompletionMessage], rhs: ChatCompletionParseMessage<T>) -> [ChatCompletionMessage] {
        lhs + [.assistant(rhs.chatAssistantMessage)]
    }
}

// MARK: - From ChatCompletionCreateResult
extension ChatCompletionParseFunctionToolCall {
    init(_ tool_call: ChatCompletionFunctionToolCall) throws {
        self.init(id: tool_call.id, function: try ChatCompletionParseFunction(tool_call.function))
    }
}
extension ChatCompletionParseFunction {
    init(_ function: ChatCompletionAssistantFunction) throws {
        let data = Data(function.arguments.utf8)
        self.init(
            name: function.name,
            arguments: function.arguments,
            parsed_arguments: data.isEmpty ? nil : try JSONDecoder().decode([String: BaseType].self, from: data)
        )
    }
}
extension ChatCompletionParseMessage where T: Decodable {
    init(_ message: ChatCompletionAssistantMessage) throws {
        var parsed: T? = nil
        if case .string(let content)? = message.content {
            parsed = try JSONDecoder().decode(T.self, from: Data(content.utf8))
        }
        var tool_calls: [ChatCompletionParseFunctionToolCall]? = nil
        if let calls = message.tool_calls {
            tool_calls = try calls.compactMap { call in
                guard case .function(let function_call) = call else { return nil }
                return try ChatCompletionParseFunctionToolCall(function_call)
            }
        }
        self.init(
            audio: message.audio,
            content: message.content,
            function_call: message.function_call,
            tool_calls: tool_calls,
            refusal: message.refusal,
            name: message.name,
            reasoning_content: message.reasoning_content,
            annotation: message.annotation,
            parsed: parsed
        )
    }
}
extension ChatCompletionParseChoice where T: Decodable {
    init(_ choice: ChatCompletionCreateChoice) throws {
        self.init(
            index: choice.index,
            message: try ChatCompletionParseMessage(choice.message),
            finish_reason: choice.finish_reason,
            logprobs: choice.logprobs
        )
    }
}
extension ChatCompletionParseResult where T: Decodable {
    init(_ result: ChatCompletionCreateResult) throws {
        self.init(
            id: result.id,
            choices: try result.choices.map { try ChatCompletionParseChoice($0) },
            created: result.created,
            model: result.model,
            service_tier: result.service_tier,
            system_fingerprint: result.system_fingerprint,
            usage: result.usage
        )
    }
}
