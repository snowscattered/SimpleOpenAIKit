//
//  ResponseAdditionalToolsItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/20/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseAdditionalToolsItem {
    public static let type: String = "additional_tools"
    public static let role: String = "developer"
    public var id: String?
    public var tools: [ResponseTool]
}
