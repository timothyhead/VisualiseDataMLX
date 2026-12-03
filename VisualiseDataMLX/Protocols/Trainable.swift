//
//  Trainable.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

protocol Trainable {
    
    func train(onLossUpdate: @Sendable (Float) async -> Void) async -> [ChartDataModel]
    
}
