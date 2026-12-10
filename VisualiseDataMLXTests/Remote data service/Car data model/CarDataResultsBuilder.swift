//
//  CarDataResultsBuilder.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 01/12/2026.
//

import Foundation
@testable import VisualiseDataMLX

enum CarDataModifier {
    case horsepower(Float?)
    case milesperGallon(Float?)
}
@resultBuilder
struct CarDataDataBuilder {
    
    static func buildBlock(_ components: CarDataModifier...) -> [CarDataModifier] {
        return components
    }
}

extension CarData {
    
    @MainActor static func make(@CarDataDataBuilder _ configuration: () -> [CarDataModifier]) -> CarData {
        
        var horsepower: Float? = 4
        var milesperGallon: Float? = 3
        
        for modifier in configuration() {
            switch modifier {
            case .horsepower(let newValue):
                horsepower = newValue
            case .milesperGallon(let newValue):
                milesperGallon = newValue
                
            }
        }
        return CarData(milesperGallon: milesperGallon, horsepower: horsepower)
    }
}
/// in unit test
//let expected = 45
//let sut = CarDataMLX.make {
// CarDataMLXModifier.firstValue(expected)
//}
