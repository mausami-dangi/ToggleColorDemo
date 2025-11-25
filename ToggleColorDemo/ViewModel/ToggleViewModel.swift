//
//  ToggleViewModel.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import Foundation

// MARK: - ViewModel Layer
// Handles presentation logic, binds domain layer (use case) to the View

public final class ToggleViewModel {

    // Observables (simple bindings using closures)
    var onFirstBoxColorChanged: ((ColorType) -> Void)?
    var onSecondBoxColorChanged: ((ColorType) -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?
    var onAPIResponse: ((String) -> Void)?

    private var firstBoxColor: ColorType = .pink
    private var secondBoxColor: ColorType = .blue

    private let toggleUseCase: ToggleColorUseCase

    public init(toggleUseCase: ToggleColorUseCase) {
        self.toggleUseCase = toggleUseCase
    }

    // Called by View when screen loads
    func viewDidLoad() {
        onFirstBoxColorChanged?(firstBoxColor)
        onSecondBoxColorChanged?(secondBoxColor)
    }

    // Called when user taps the toggle button
    func toggleButtonTapped() {
        let newColor = firstBoxColor.toggled()

        onLoadingChanged?(true) // Show shimmer animation

        // Call domain layer (use case) to execute business logic
        toggleUseCase.execute(newColor: newColor) { [weak self] result in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.onLoadingChanged?(false)

                switch result {
                case .success(let response):
                    // Update local state
                    self.firstBoxColor = newColor
                    self.secondBoxColor = self.secondBoxColor.toggled()

                    // Notify UI
                    self.onFirstBoxColorChanged?(self.firstBoxColor)
                    self.onSecondBoxColorChanged?(self.secondBoxColor)
                    self.onAPIResponse?(response.message)

                case .failure(let error):
                    self.onAPIResponse?("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}
