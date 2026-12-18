//
//  ChatContent.swift
//  SimpleOpenAIKit
//
//  Created by snow on 11/16/26.
//

import Foundation
import SimpleCodableMacro

@CodableByConstant(defaultCase: "custom")
@nonexhaustive
public enum ChatContent {
    case text(ChatTextContent)
    case image(ChatImageContent)
    case audio(ChatAudioContent)
    case file(ChatFileContent)
    // Extension OpenAI
    case video(ChatVideoContent)
    case custom(ChatCustomContent)
}

public extension ChatContent {
    static func text(_ text: String) -> Self {
        .text(.init(text: text))
    }
    static func image(_ url: String, detail: ChatImageDetail? = nil) -> Self {
        .image(.init(image_url: .init(url: url, detail: detail)))
    }
    static func video(_ url: String) -> Self {
        .video(.init(video_url: .init(url: url)))
    }
    static func audio(_ data: String, format: ChatInputAudioFormat? = nil) -> Self {
        .audio(.init(input_audio: .init(data: data, format: format)))
    }
    static func file(_ file_id: String) -> Self {
        .file(.init(file: .init(file_id: file_id)))
    }
}

@SingleOrArray
public enum ChatStringOrContent {
    case string(String)
    case array([ChatContent])
}
