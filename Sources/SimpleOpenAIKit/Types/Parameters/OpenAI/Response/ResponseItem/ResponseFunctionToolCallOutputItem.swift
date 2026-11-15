//
//  ResponseFunctionToolCallOutputItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseFunctionToolCallOutputItem {
    public static let type: String = "function_call_output"
    public var id: String?
    public var call_id: String?
    public var namespace: String?
    public var name: String?
    public var output: ResponseStringOrItemContent
    public var caller: ResponseFunctionToolCaller?
    public var status: ResponseItemStatusLiteral?
}
