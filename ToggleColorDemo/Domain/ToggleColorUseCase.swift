//
//  ToggleColorUseCase.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import Foundation

// MARK: - Domain Layer
/// Encapsulates business logic and rules

public final class ToggleColorUseCase {

    private let repository: ColorRepositoryProtocol

    public init(repository: ColorRepositoryProtocol) {
        self.repository = repository
    }

    /// Executes the business logic of toggling color
    public func execute(newColor: ColorType,completion: @escaping (Result<APIResponse, Error>) -> Void) {
        repository.toggleFirstBoxColor(to: newColor, completion: completion)
    }
}
