//
//  ResponseCustomToolCallOutputItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/23/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseCustomToolCallOutputItem {
    public static let type: String = "custom_tool_call_output"
    public var id: String?
    public var call_id: String
    public var output: ResponseStringOrItemContent
    public var created_at: String?
    public var caller: ResponseCustomCaller?
    public var status: ResponseItemStatusLiteral?
}
