//
//  CarDataTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 01/12/2026.
//

import Testing
@testable import VisualiseDataMLX

struct CarDataTests {

    @Test func horsePowerExists() async throws {
        
        // given
        
        let expected: Float = 4
        let sut = await CarData.make {
            CarDataModifier.horsepower(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.horsepower == expected, "The horsepower should be \(expected)")
        
    }
    @Test func milesPerGallon() async throws {
        
        // given
        
        let expected: Float = 7
        let sut = await CarData.make {
            CarDataModifier.milesperGallon(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.milesperGallon == expected, "The milesPerGallon should be \(expected)")
        
    }

}
