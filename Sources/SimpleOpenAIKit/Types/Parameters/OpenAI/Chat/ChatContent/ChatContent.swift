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

@SingleOrArray
public enum ChatStringOrContent {
    case string(String)
    case array([ChatContent])
}
