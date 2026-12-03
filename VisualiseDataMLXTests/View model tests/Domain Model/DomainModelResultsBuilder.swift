//
//  DomainModelResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum DomainModelModifier {
    case chartTestData([ChartDataModel])
    case chartTrainData([ChartDataModel])
    case mlxError(Float)
    case lossError([LossErrorModel])
    case step(Int)
}
@resultBuilder
struct DomainModelDataBuilder {
    
    static func buildBlock(_ components: DomainModelModifier...) -> [DomainModelModifier] {
        return components
    }
}

extension DomainModel {
    
    @MainActor static func make(@DomainModelDataBuilder _ configuration: () -> [DomainModelModifier]) -> DomainModel {
        
        var chartTestData: [ChartDataModel] = [ChartDataModel(x: 6, y: 2)]
        var chartTrainData: [ChartDataModel] = [ChartDataModel(x: 6, y: 2)]
        var mlxError: Float = 0.4
        var lossError: [LossErrorModel] = [LossErrorModel(step: 1, error: 24.5)]
        var step = 5
        
        
        for modifier in configuration() {
            switch modifier {
            case .chartTestData(let newValue):
                chartTestData = newValue
            case .chartTrainData(let newValue):
                chartTrainData = newValue
            case .mlxError(let newValue):
                mlxError = newValue
            case .lossError(let newValue):
                lossError = newValue
            case .step(let newValue):
                step = newValue
            }
        }
        return DomainModel(chartTestData: chartTestData, chartTrainData: chartTrainData, mlxError: mlxError, lossError: lossError, step: step)
    }
}

