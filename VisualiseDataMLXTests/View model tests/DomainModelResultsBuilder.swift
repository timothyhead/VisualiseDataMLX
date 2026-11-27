//
//  DomainModelResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum DomainModelModifier {
    case chartData([ChartDateModel])
}
@resultBuilder
struct DomainModelDataBuilder {
    
    static func buildBlock(_ components: DomainModelModifier...) -> [DomainModelModifier] {
        return components
    }
}

extension DomainModel {
    
    @MainActor static func make(@DomainModelDataBuilder _ configuration: () -> [DomainModelModifier]) -> DomainModel {
        
        var chartData: [ChartDateModel] = [ChartDateModel(x: 6, y: 2)]
        
        for modifier in configuration() {
            switch modifier {
            case .chartData(let newValue):
                chartData = newValue
            }
        }
        return DomainModel(chartData: chartData)
    }
}

