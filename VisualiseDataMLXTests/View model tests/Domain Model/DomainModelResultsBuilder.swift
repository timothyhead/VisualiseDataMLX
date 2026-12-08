//
//  DomainModelResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum DomainModelModifier {
    case rawDate([CarData])
    case chartTestData([ChartDataModel])
    case chartTrainData([ChartDataModel])
    case mlxError(Float)
    case lossError([LossErrorModel])
    case step(Int)
    case currentView(ModelViews)
}
@resultBuilder
struct DomainModelDataBuilder {
    
    static func buildBlock(_ components: DomainModelModifier...) -> [DomainModelModifier] {
        return components
    }
}

extension DomainModel {
    
    @MainActor static func make(@DomainModelDataBuilder _ configuration: () -> [DomainModelModifier]) -> DomainModel {
        
        var rawDate: [CarData] = [CarData(milesperGallon: 5, horsepower: 7)]
        var chartTestData: [ChartDataModel] = [ChartDataModel(x: 6, y: 2)]
        var chartTrainData: [ChartDataModel] = [ChartDataModel(x: 6, y: 2)]
        var mlxError: Float = 0.4
        var lossError: [LossErrorModel] = [LossErrorModel(step: 1, error: 24.5)]
        var step = 5
        var currentView: ModelViews = .lineView
        
        
        for modifier in configuration() {
            switch modifier {
            case .rawDate(let newValue):
                rawDate = newValue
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
            case .currentView(let newValue):
                currentView = newValue
            }
        }
        return DomainModel(rawData: rawDate, chartTestData: chartTestData, chartTrainData: chartTrainData, mlxError: mlxError, lossError: lossError, step: step, currentView: currentView)
    }
}

