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
    public var created_by: String?
    public var id: String?
    public var call_id: String
    public var output: ResponseStringOrContent
    public var caller: ResponseCustomCaller?
    public var status: ResponseItemStatusLiteral?
}
