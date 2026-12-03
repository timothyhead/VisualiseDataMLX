//
//  ChartDataModelResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 27/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum ChartDateModelModifier {
    case x(Float)
    case y(Float)
}
@resultBuilder
struct ChartDateModelDataBuilder {
    
    static func buildBlock(_ components: ChartDateModelModifier...) -> [ChartDateModelModifier] {
        return components
    }
}

extension ChartDataModel {
    
    @MainActor static func make(@ChartDateModelDataBuilder _ configuration: () -> [ChartDateModelModifier]) -> ChartDataModel {
        
        var x: Float = 4
        var y: Float = 3
        
        for modifier in configuration() {
            switch modifier {
            case .x(let newValue):
                x = newValue
            case .y(let newValue):
                y = newValue
                
            }
        }
        return ChartDataModel(x: x, y: y)
    }
}
/// in unit test
//let expected = 45
//let sut = ChartDateModelMLX.make {
// ChartDateModelMLXModifier.firstValue(expected)
//}
