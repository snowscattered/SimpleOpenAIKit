//
//  ResponseVideoReadCallItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/12/14.
//

import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadCallFramesCrop {
    public var height: Int
    public var width: Int
    public var x: Int
    public var y: Int
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadCallFramesSize {
    public var height: Int
    public var width: Int
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadCallFrames {
    public var fps: Double
    public var crop: ResponseVideoReadCallFramesCrop?
    public var size: ResponseVideoReadCallFramesSize?
}

@CodableLiteral
public enum ResponseVideoReadCallModalities: String {
    case frames, audio
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoReadCallItem {
    public static let type: String = "video_read_call"
    public var id: String
    public var call_id: String
    public var file_id: String?
    public var video_id: String?
    public var start_seconds: Double?
    public var end_seconds: Double?
    public var modalities: ResponseVideoReadCallModalities?
    public var frames: ResponseVideoReadCallFrames?
    public var compression: Double?
    public var execution: ResponseVideoMetadataCallExecution
    public var status: ResponseStatus
}
