//
//  ChatCompletionContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

@CodableByConstant(defaultCase: "custom")
@nonexhaustive
public enum ChatCompletionContent {
    case text(ChatCompletionTextContent)
    case image(ChatCompletionImageContent)
    case audio(ChatCompletionAudioContent)
    case file(ChatCompletionFileContent)
    // Extension OpenAI
    case video(ChatCompletionVideoContent)
    case custom(ChatCompletionCustomContent)
}

public extension ChatCompletionContent {
    static func text(_ text: String) -> Self {
        .text(.init(text: text))
    }
    static func image(_ url: String, detail: ChatCompletionImageDetail? = nil) -> Self {
        .image(.init(image_url: .init(url: url, detail: detail)))
    }
    static func video(_ url: String) -> Self {
        .video(.init(video_url: .init(url: url)))
    }
    static func audio(_ data: String, format: ChatCompletionInputAudioFormat? = nil) -> Self {
        .audio(.init(input_audio: .init(data: data, format: format)))
    }
    static func file(_ file_id: String) -> Self {
        .file(.init(file: .init(file_id: file_id)))
    }
}

@SingleOrArray
public enum ChatCompletionStringOrContent {
    case string(String)
    case array([ChatCompletionContent])
}
