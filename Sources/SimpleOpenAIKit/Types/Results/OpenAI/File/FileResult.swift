//
//  FileResult.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/11/26.
//
import Foundation
import SimpleCodableMacro


@CodableLiteral
public enum FileStatusLiteral: String {
    case uploaded, processed, error
}
@BaseModelNoWithExtra
@PublicInit
public struct FileResult {
    public static let object: String = "file"
    public let id: String
    public let filename: String
    public let purpose: String // FilePurposeLiteral
    public let bytes: Int?
    public let created_at: Int?
    public let status: FileStatusLiteral?
    public let expires_at: Int?
    public let status_details: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct FileDeleted {
    public static let object: String = "file"
    public let id: String
    public let deleted: Bool
}

// MARK: - List
@BaseModelNoWithExtra
@PublicInit
public struct FilesListPage: PageProtocol {
    public let data: [FileResult]
    public let has_more: Bool?
    public func next_page_param(param: FilesListParameters) -> FilesListParameters? {
        var param = param
        param.after = self.data.last?.id
        return param
    }
}
