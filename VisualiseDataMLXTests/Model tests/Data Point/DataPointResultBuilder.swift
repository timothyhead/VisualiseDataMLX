//
//  DataPointResultBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 02/12/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum DataPointModifier {
    case x(Float)
    case y(Float)
}
@resultBuilder
struct DataPointDataBuilder {
    
    static func buildBlock(_ components: DataPointModifier...) -> [DataPointModifier] {
        return components
    }
}

extension DataPoint {
    
    @MainActor static func make(@DataPointDataBuilder _ configuration: () -> [DataPointModifier]) -> DataPoint {
        
        var x: Float = 4.4
        var y: Float = 3.6
        
        for modifier in configuration() {
            switch modifier {
            case .x(let newValue):
                x = newValue
            case .y(let newValue):
                y = newValue
                
            }
        }
        return DataPoint(x: x, y: y)
    }
}
/// in unit test
//let expected = 45
//let sut = DataPointMLX.make {
// DataPointMLXModifier.firstValue(expected)
//}
