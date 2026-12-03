//
//  LossErrorResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 30/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum LossErrorModelModifier {
    case step(Int)
    case error(Float)
}
@resultBuilder
struct LossErrorModelDataBuilder {
    
    static func buildBlock(_ components: LossErrorModelModifier...) -> [LossErrorModelModifier] {
        return components
    }
}

extension LossErrorModel {
    
    @MainActor static func make(@LossErrorModelDataBuilder _ configuration: () -> [LossErrorModelModifier]) -> LossErrorModel {
        
        var step: Int = 7
        var error: Float = 3.7
        
        for modifier in configuration() {
            switch modifier {
            case .step(let newValue):
                step = newValue
            case .error(let newValue):
                error = newValue
                
            }
        }
        return LossErrorModel(step: step, error: error)
    }
}
/// in unit test
//let expected = 45
//let sut = ModelMLX.make {
// ModelMLXModifier.firstValue(expected)
//}
