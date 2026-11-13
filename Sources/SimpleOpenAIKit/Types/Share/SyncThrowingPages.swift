//
//  SyncThrowingPages.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/17/26.
//

import Foundation
import SimpleCodableMacro

/// Blocking page iterator: calls `fetch` again for every element until a page reports `has_more` false
/// or arrives empty.
@dynamicMemberLookup
public struct SyncThrowingPages<Page: PageProtocol>: SyncSequence {
    public let page: Page
    // MARK: DynamicMemberLookup
    public subscript<T>(dynamicMember keyPath: KeyPath<Page, T>) -> T {
        page[keyPath: keyPath]
    }
    // MARK: Function
    public func has_next_page() -> Bool {
        return page.has_more ?? false
    }
    public func get_next_page() throws -> Self? {
        guard has_next_page(), let next = page.next_page_param(param: parameter) else { return nil }
        return try .init(parameters: next, fetch: fetch)
    }

    // MARK: SyncSequence
    private let parameter: Page.Parameters
    private let fetch: @Sendable (Page.Parameters) throws -> Page
    init(
        parameters: Page.Parameters,
        fetch: @escaping @Sendable (Page.Parameters) throws -> Page
    ) throws {
        self.parameter = parameters
        self.page = try fetch(parameters)
        self.fetch = fetch
    }
    public func makeIterator() -> Iterator {
        Iterator(pages: self)
    }
    public struct Iterator: SyncIteratorProtocol {
        private var remaining: ArraySlice<Page.T>
        private var pages: SyncThrowingPages<Page>
        init(pages: SyncThrowingPages<Page>) {
            self.pages = pages
            self.remaining = ArraySlice(pages.data)
        }
        public mutating func next() throws -> Page.T? {
            while remaining.isEmpty {
                guard let next = try pages.get_next_page() else { return nil }
                pages = next
                remaining = ArraySlice(pages.data)
            }
            return remaining.popFirst()
        }
    }
}
extension SyncThrowingPages: CustomStringConvertible {
    public var description: String {
        String(describing: page)
    }
}
