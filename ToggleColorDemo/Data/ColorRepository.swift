//
//  ColorRepository.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import Foundation

public final class ColorRepository: ColorRepositoryProtocol {

    private let remote: RemoteDataSourceMock

    public init(remote: RemoteDataSourceMock) {
        self.remote = remote
    }

    public func toggleFirstBoxColor(to color: ColorType, completion: @escaping (Result<APIResponse, Error>) -> Void) {
        remote.sendToggleRequest(newColor: color, completion: completion)
    }
}
