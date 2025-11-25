//
//  ColorType.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import Foundation
import UIKit

public enum ColorType: String {
    case pink = "Pink"
    case blue = "Blue"

    var uiColor: UIColor {
        switch self {
        case .pink: return .systemPink
        case .blue: return .systemBlue
        }
    }

    func toggled() -> ColorType {
        return self == .pink ? .blue : .pink
    }
}

