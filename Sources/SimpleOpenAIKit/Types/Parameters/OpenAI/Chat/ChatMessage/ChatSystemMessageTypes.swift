//
//  ChatSystemMessageTypes.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ChatSystemMessage {
    public static let role: String = "system"
    public var content: ChatStringOrTextContent
    public var name: String?
}
