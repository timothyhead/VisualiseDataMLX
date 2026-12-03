//
//  DataPointsTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 02/12/2026.
//

import Testing
@testable import VisualiseDataMLX

struct DataPointsTests {

    @Test func xExists() async throws {
        
        // given
        
        let expected: Float = 23.5
        let sut = await DataPoint.make {
            DataPointModifier.x(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.x == expected, "The x value should be \(expected)")
        
    }
    @Test func yExists() async throws {
        
        // given
        
        let expected: Float = 54.2
        let sut = await DataPoint.make {
            DataPointModifier.y(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.y == expected, "The y vaule should be \(expected)")
        
    }

}
