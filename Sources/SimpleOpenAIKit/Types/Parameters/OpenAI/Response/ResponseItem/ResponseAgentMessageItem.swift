//
//  ResponseAgentMessageItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 8/6/26.
//

import Foundation
import SimpleCodableMacro

// Codex Agent
@BaseModelNoWithExtra
@PublicInit
public struct ResponseAgentMessageItem {
    public static let type: String = "agent_message"
    public var id: String?
    public var author: String?
    public var recipient: String?
    public var content: [ResponseContent]
    public var status: ResponseItemStatusLiteral?
}
extension ResponseAgentMessageItem {
    public func toInputMessage() -> ResponseMessage {
        var content = [] as [ResponseContent]
        for i in self.content {
            switch i {
            case .encrypted_content(let c):
                content.append(.input_text(.init(text: c.encrypted_content)))
            default: continue
            }
        }
        return .init(role: .user, content: content, status: self.status)
    }
}
