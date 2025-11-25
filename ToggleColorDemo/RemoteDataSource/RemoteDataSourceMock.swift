//
//  RemoteDataSourceMock.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import Foundation

public final class RemoteDataSourceMock {

    public init() {}

    public func sendToggleRequest(newColor: ColorType, completion: @escaping (Result<APIResponse, Error>) -> Void) {

        /// Simulate 2-second delay
        DispatchQueue.global().asyncAfter(deadline: .now() + 2.0) {
            let msg = "first box \(newColor.rawValue) color toggle acknowledged"
            completion(.success(APIResponse(message: msg)))
        }
    }
}
