//
//  ChartDataModelTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 27/11/2026.
//

import Testing
@testable import VisualiseDataMLX

@MainActor
struct ChartDataModelTests {
    
    @Test func xsExist() async throws {
        
        // given
        
        let expected: Float = 5.9
        let sut = ChartDateModel.make {
            ChartDateModelModifier.x(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.x == expected, "The x propery should be \(expected)")
        
    }
    @Test func ysExist() async throws {
        
        // given
        
        let expected: Float = 5.7
        let sut = ChartDateModel.make {
            ChartDateModelModifier.y(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.y == expected, "The y property should be \(expected)")
        
    }

}
