//
//  DomainModelResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum DomainModelModifier {
    case results([String])
}
@resultBuilder
struct DomainModelDataBuilder {
    
    static func buildBlock(_ components: DomainModelModifier...) -> [DomainModelModifier] {
        return components
    }
}

extension DomainModel {
    
    @MainActor static func make(@DomainModelDataBuilder _ configuration: () -> [DomainModelModifier]) -> DomainModel {
        
        var results: [String] = ["A result"]
        
        for modifier in configuration() {
            switch modifier {
            case .results(let newValue):
                results = newValue
                
            }
        }
        return DomainModel(results: results)
    }
}
/// in unit test
//let expected = 45
//let sut = ModelMLX.make {
// ModelMLXModifier.firstValue(expected)
//}
