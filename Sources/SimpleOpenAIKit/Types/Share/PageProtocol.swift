//
//  PageProtocol.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/13/26.
//

import Foundation
import SimpleCodableMacro

public protocol PageProtocol: BaseModel {
    associatedtype Parameters: Sendable
    associatedtype T: BaseModel
    var data: [T] { get }
    var has_more: Bool? { get }
    func next_page_param(param: Parameters) -> Parameters?
}
