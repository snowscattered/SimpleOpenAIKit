//
//  ResponseVideoMetaData.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/18/26.
//

import SimpleCodableMacro
import Foundation

@BaseModelNoWithExtra
@PublicInit
public struct ResponseVideoMetadata {
    public var duration_seconds: Double
    public var has_audio: Bool
    public var height: Int
    public var width: Int
    public var source_fps: Double?
}
