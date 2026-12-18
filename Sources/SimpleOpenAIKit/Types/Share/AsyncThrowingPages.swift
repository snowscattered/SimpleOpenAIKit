//
//  AsyncThrowingPages.swift
//  SimpleOpenAIKit
//
//  Created by snow on 6/17/26.
//

import Foundation
import SimpleCodableMacro

/// Awaitable page iterator: calls `fetch` again for every element until a page reports `has_more` false
/// or arrives empty.
@dynamicMemberLookup
public struct AsyncThrowingPages<Page: PageProtocol>: AsyncSequence {
    public let page: Page
    // MARK: DynamicMemberLookup
    public subscript<T>(dynamicMember keyPath: KeyPath<Page, T>) -> T {
        page[keyPath: keyPath]
    }
    // MARK: Function
    public func has_next_page() -> Bool {
        return page.has_more ?? false
    }
    public func get_next_page() async throws -> Self? {
        guard has_next_page(), let next = page.next_page_param(param: parameter) else { return nil }
        return try await .init(parameters: next, fetch: fetch)
    }

    // MARK: AsyncSequence
    private let parameter: Page.Parameters
    private let fetch: @Sendable (Page.Parameters) async throws -> Page
    init(
        parameters: Page.Parameters,
        fetch: @escaping @Sendable (Page.Parameters) async throws -> Page
    ) async throws {
        self.parameter = parameters
        self.page = try await fetch(parameters)
        self.fetch = fetch
    }
    public func makeAsyncIterator() -> AsyncIterator {
        AsyncIterator(pages: self)
    }
    public struct AsyncIterator: AsyncIteratorProtocol {
        private var remaining: ArraySlice<Page.T>
        private var pages: AsyncThrowingPages<Page>
        init(pages: AsyncThrowingPages<Page>) {
            self.pages = pages
            self.remaining = ArraySlice(pages.data)
        }
        public mutating func next() async throws -> Page.T? {
            while remaining.isEmpty {
                guard let next = try await pages.get_next_page() else { return nil }
                pages = next
                remaining = ArraySlice(pages.data)
            }
            return remaining.popFirst()
        }
    }
}
extension AsyncThrowingPages: CustomStringConvertible {
    public var description: String {
        String(describing: page)
    }
}
