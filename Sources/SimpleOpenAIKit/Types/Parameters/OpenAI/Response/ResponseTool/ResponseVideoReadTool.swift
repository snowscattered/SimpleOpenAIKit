//
//  ResponseVideoReadTool.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/20/26.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadTool {
    public static let type: String = "video_read"
    public var execution: ResponseToolExecution
}
