//
//  NoStreamUtils.swift
//  SimpleOpenAIKit
//
//  Created by snow on 5/22/26.
//

import Foundation

/// Send `request` once and decode the whole body.
///
/// When `T` is `Data` the response is returned untouched, so binary payloads skip decoding.
func syncResponse(
    _ type: Data.Type = Data.self,
    request: URLRequest
) throws -> Data {
    try URLSession.shared.syncData(request)
}

func syncResponse<T: Decodable & Sendable>(
    _ type: T.Type = T.self,
    request: URLRequest
) throws -> T {
    try decodeNetworkData(from: URLSession.shared.syncData(request))
}

/// Awaitable counterpart of `syncResponse`.
func asyncResponse(
    _ type: Data.Type = Data.self,
    request: URLRequest
) async throws -> Data {
    try await URLSession.shared.asyncData(request)
}

func asyncResponse<T: Decodable & Sendable>(
    _ type: T.Type = T.self,
    request: URLRequest
) async throws -> T {
    try decodeNetworkData(from: await URLSession.shared.asyncData(request))
}
