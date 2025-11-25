//
//  Untitled.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//

import UIKit

final class ColorBoxView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()   
    }

    private func setupView() {
        layer.cornerRadius = 12
        layer.borderWidth = 1
        layer.borderColor = UIColor.lightGray.cgColor
        backgroundColor = .clear
    }

    func updateColor(_ color: UIColor) {
        backgroundColor = color
    }
}
