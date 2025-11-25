//
//  ColorRepositoryProtocol.swift
//  ToggleColorDemo
//
//  Created by Apple on 25/11/25.
//


import Foundation

public protocol ColorRepositoryProtocol {
    
    func toggleFirstBoxColor(
        to color: ColorType,
        completion: @escaping (Result<APIResponse, Error>) -> Void
    )
}
