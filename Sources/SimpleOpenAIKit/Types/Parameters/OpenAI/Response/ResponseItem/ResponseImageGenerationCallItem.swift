//
//  ResponseImageGenerationCallItem.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 12/20/26.
//

import Foundation
import SimpleCodableMacro

@CodableLiteral
public enum ResponseImageGenerationCallErrorModerationDetailsModerationStage: String {
    case input, output, unknown
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseImageGenerationCallErrorModerationDetails {
    public var categories: [String]
    public var moderation_stage: ResponseImageGenerationCallErrorModerationDetailsModerationStage
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseImageGenerationCallError {
    public var code: String?
    public var message: String
    public var param: String?
    public var type: String
    public var moderation_details: ResponseImageGenerationCallErrorModerationDetails?
}

@BaseModelNoWithExtra
@PublicInit
public struct ResponseImageGenerationCallSvgUsage {
    public var input_tokens: Int
    public var model: String
    public var output_tokens: Int
    public var reasoning_tokens: Int
    public var total_tokens: Int
}


@BaseModelNoWithExtra
@PublicInit
public struct ResponseImageGenerationCallItem {
    public static let type: String = "image_generation_call"
    public var id: String
    public var result: String?
    public var status: ResponseStatus
    public var action: ResponseImageGenerationToolAction?
    public var background: ImageBackground?
    public var error: ResponseImageGenerationCallError?
    public var output_format: ImageOutputFormat?
    public var quality: ImageGenerateQuality?
    public var revised_prompt: String?
    public var size: String?
    public var svg_usage: ResponseImageGenerationCallSvgUsage?
}

