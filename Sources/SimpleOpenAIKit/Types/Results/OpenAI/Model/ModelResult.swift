//
//  ModelResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/12/26.
//
import Foundation
import SimpleCodableMacro

@BaseModelNoWithExtra
@PublicInit
public struct ModelResult {
//    public static let object: String = "model"
    public let object: String
    public let id: String
    public let created: Int?
    public let owned_by: String?
    public let shutdown_date: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct ModelDeletedResult {
    public let id: String
    public let deleted: Bool
    public let object: String
}

// MARK: - List
@BaseModelNoWithExtra
@PublicInit
public struct ModelListPage: PageProtocol {
    public let data: [ModelResult]
    public let has_more: Bool?
    public func next_page_param(param: ModelListParameters) -> ModelListParameters? {
        return nil
    }
}
