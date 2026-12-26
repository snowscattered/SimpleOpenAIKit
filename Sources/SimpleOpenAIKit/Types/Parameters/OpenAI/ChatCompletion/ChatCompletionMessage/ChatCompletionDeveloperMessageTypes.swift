//
//  ChatCompletionDeveloperMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatCompletionDeveloperMessage {
    public static let role: String = "developer"
    public var content: ChatCompletionStringOrTextContent
    public var name: String?
}
