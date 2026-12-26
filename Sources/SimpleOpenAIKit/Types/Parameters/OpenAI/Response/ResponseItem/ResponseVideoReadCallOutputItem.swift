//
//  ResponseVideoReadCallOutputItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/12/14.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadCallOutputItem {
    public static let type: String = "video_read_call_output"
    public var id: String?
    public var call_id: String
    public var output: ResponseVideoMetadata?
    public var execution: ResponseVideoMetadataCallExecution
    public var status: ResponseStatus
}
