//
//  ViewController.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import UIKit

// MARK: - View Layer
/// Responsible only for UI updates and user interactions
/// Does NOT contain business logic

class ViewController: UIViewController {
    
    @IBOutlet weak var box1: ColorBoxView!
    @IBOutlet weak var box2: ColorBoxView!
    @IBOutlet weak var toggleButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    private let viewModel: ToggleViewModel
    
    init(viewModel: ToggleViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    /// Storyboard initializer
    required init?(coder: NSCoder) {
        let remote = RemoteDataSourceMock()     /// Remote Data Source
        let repository = ColorRepository(remote: remote)    /// Data Layer
        let useCase = ToggleColorUseCase(repository: repository)    /// Domain Layer
        self.viewModel = ToggleViewModel(toggleUseCase: useCase)    /// ViewModel Layer
        super.init(coder: coder)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bindViewModel()
        
        DispatchQueue.main.async {
            self.viewModel.viewDidLoad()
        }
    }
    
    private func bindViewModel() {
        viewModel.onFirstBoxColorChanged = { [weak self] color in
            guard let self = self, self.box1 != nil else { return }
            self.box1.updateColor(color.uiColor)
        }
        
        viewModel.onSecondBoxColorChanged = { [weak self] color in
            guard let self = self, self.box2 != nil else { return }
            self.box2.updateColor(color.uiColor)
        }
        
        viewModel.onAPIResponse = { [weak self] message in
            guard let self = self else { return }

            // Detect color word from message
            let attributed = NSMutableAttributedString(string: message)

            if message.contains("Blue") {
                let range = (message as NSString).range(of: "Blue")
                attributed.addAttribute(.foregroundColor, value: UIColor.blue, range: range)
            } else if message.contains("Pink") {
                let range = (message as NSString).range(of: "Pink")
                attributed.addAttribute(.foregroundColor, value: UIColor.systemPink, range: range)
            }

            self.messageLabel.attributedText = attributed
        }
        
        
        viewModel.onLoadingChanged = { [weak self] isLoading in
            
            /// Skeleton / shimmer effect during API delay
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                if isLoading {
                    /// Start shimmer animation on boxes
                    self.box1.startShimmer()
                    self.box2.startShimmer()
                    
                    /// Disable toggle button and make it look disabled
                    self.toggleButton.isEnabled = false
                    self.toggleButton.alpha = 0.5
                } else {
                    /// Stop shimmer animation
                    self.box1.stopShimmer()
                    self.box2.stopShimmer()
                    
                    /// Enable toggle button and restore alpha
                    self.toggleButton.isEnabled = true
                    self.toggleButton.alpha = 1.0
                }
            }
        }
        
    }
    
    /// Forward user action to ViewModel (MVVM)
    @IBAction func didTapToggle(_ sender: Any) {
        viewModel.toggleButtonTapped()
    }
}

