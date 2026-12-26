//
//  ChatCompletionUserMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionUserMessage {
    public static let role: String = "user"
    public var content: ChatCompletionStringOrContent
    public var name: String?
}
