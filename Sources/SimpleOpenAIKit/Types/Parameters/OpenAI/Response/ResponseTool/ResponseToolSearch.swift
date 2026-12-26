//
//  ResponseToolSearch.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/20/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseToolSearch {
    public static let type: String = "tool_search"
    public var description: String
    public var execution: ResponseToolExecution
    public var parameters: BaseType
}
