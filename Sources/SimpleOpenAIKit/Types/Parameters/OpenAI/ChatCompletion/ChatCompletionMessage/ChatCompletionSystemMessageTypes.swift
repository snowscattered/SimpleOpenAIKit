//
//  ChatCompletionSystemMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionSystemMessage {
    public static let role: String = "system"
    public var content: ChatCompletionStringOrTextContent
    public var name: String?
}
