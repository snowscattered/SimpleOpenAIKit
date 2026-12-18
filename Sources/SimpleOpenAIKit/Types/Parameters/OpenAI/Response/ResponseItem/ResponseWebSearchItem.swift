//
//  ResponseWebSearchItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/13/26.
//

import Foundation
import SimpleCodableMacro

// MARK: - ActionSearchSource
@BaseModelNoWithExtra
@PublicInit
public struct ResponseWebSearchActionSearchSource {
    public static let type: String = "url"
    public var url: String
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseWebSearchActionSearch {
    public static let type: String = "search"
    public var query: String?
    public var queries: [String]?
    public var sources: [ResponseWebSearchActionSearchSource]?
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseWebSearchActionOpenPage {
    public static let type: String = "open_page"
    public var url: String?
}
@BaseModelNoWithExtra
@PublicInit
public struct ResponseWebSearchActionFind {
    public static let type: String = "find_in_page"
    public var pattern: String
    public var url: String
}
@CodableByConstant
public enum ResponseWebSearchAction {
    case search(ResponseWebSearchActionSearch)
    case open_page(ResponseWebSearchActionOpenPage)
    case find(ResponseWebSearchActionFind)
}
@CodableLiteral
public enum ResponseWebSearchStatus: String {
    case in_progress
    case searching
    case completed
    case failed
}

// MARK: - ResponseFunctionWebSearchParam
@BaseModelNoWithExtra
@PublicInit
public struct ResponseWebSearchItem {
    public static let type: String = "web_search_call"
    public var id: String
    public var action: ResponseWebSearchAction
    public var status: ResponseWebSearchStatus
    
    // Extension By Deepseek
    public var kind: String?
    public var signature: String?
}
