//
//  RegressionTrainable.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 02/12/2026.
//

import Foundation

protocol RegressionTrainable {
    
    
    func train(points: [DataPoint],  onLossUpdate: @Sendable (Float) async -> Void) async -> [ChartDataModel]
}
