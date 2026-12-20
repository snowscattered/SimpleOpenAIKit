//
//  ResponseVideoMetadataCallOutputItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/12/14.
//

import SimpleCodableMacro
import Foundation

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoMetadataCallOutputItem {
    public static let type: String = "video_metadata_call_output"
    public var id: String?
    public var call_id: String
    public var output: ResponseVideoMetadata
    public var execution: ResponseVideoMetadataCallExecution
}
