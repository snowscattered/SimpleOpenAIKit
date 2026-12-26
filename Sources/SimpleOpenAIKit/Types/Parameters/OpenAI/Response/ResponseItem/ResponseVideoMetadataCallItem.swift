//
//  ResponseVideoMetadataCall.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/12/14.
//

import Foundation
import SimpleCodableMacro

@CodableLiteral
public enum ResponseVideoMetadataCallExecution: String {
    case client, server
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoMetadataCallItem {
    public static let type: String = "video_metadata_call"
    public var id: String
    public var call_id: String
    public var file_id: String?
    public var video_id: String?
    public var execution: ResponseVideoMetadataCallExecution
}
