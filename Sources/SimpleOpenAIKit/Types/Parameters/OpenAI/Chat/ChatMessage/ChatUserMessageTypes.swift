//
//  ChatUserMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatUserMessage {
    public static let role: String = "user"
    public var content: ChatStringOrContent
    public var name: String?
}
