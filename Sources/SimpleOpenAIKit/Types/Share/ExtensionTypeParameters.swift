//
//  ExtensionTypeParameters.swift
//  SimpleOpenAIKit
//
//  Created by snowscattered on 2026/11/14.
//

import SimpleCodableMacro

@BaseModelWithExtra
public struct ExtensionTypeParameters {
    public var type: String
    init(type: String, extra: [String: BaseType] = [:]) {
        self.type = type
        self.extra = extra
    }
}
