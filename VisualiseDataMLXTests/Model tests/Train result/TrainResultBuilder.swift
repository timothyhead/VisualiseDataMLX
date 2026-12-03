//
//  TrainResultBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 02/12/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum TrainResultModifier {
    case scatterPoints([ChartDataModel])
    case regressionLine([ChartDataModel])
}
@resultBuilder
struct TrainResultDataBuilder {
    
    static func buildBlock(_ components: TrainResultModifier...) -> [TrainResultModifier] {
        return components
    }
}

extension TrainResult {
    
    @MainActor static func make(@TrainResultDataBuilder _ configuration: () -> [TrainResultModifier]) -> TrainResult {
        
        var scatterPoints: [ChartDataModel] = [ChartDataModel(x: 6, y: 7)]
        var regressionLine: [ChartDataModel] = [ChartDataModel(x: 2, y: 9)]
        
        for modifier in configuration() {
            switch modifier {
            case .scatterPoints(let newValue):
                scatterPoints = newValue
            case .regressionLine(let newValue):
                regressionLine = newValue
                
            }
        }
        return TrainResult(scatterPoints: scatterPoints, regressionLine: regressionLine)
    }
}
/// in unit test
//let expected = 45
//let sut = TrainResultMLX.make {
// TrainResultMLXModifier.firstValue(expected)
//}
