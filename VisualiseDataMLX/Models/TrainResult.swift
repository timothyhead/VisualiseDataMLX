//
//  TrainResult.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 02/12/2026.
//

import Foundation

nonisolated
struct TrainResult: Equatable, Sendable {
    var scatterPoints: [ChartDataModel]
    var regressionLine: [ChartDataModel]
    
    init(scatterPoints: [ChartDataModel] = [], regressionLine: [ChartDataModel] = []) {
        self.scatterPoints = scatterPoints
        self.regressionLine = regressionLine
    }
}
