//
//  ResponseToolSearchCallItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/20/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolSearchCall {
    public static let type: String = "tool_search_call"
    public var arguments: BaseType
    public var id: String?
    public var call_id: String?
    public var execution: ResponseToolExecution?
    public var status: ResponseStatus?
}
