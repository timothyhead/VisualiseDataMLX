//
//  LossErrorTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 30/11/2026.
//

import Testing
@testable import VisualiseDataMLX

@MainActor
struct LossErrorTests {

   
    @Test func stepExistsEqual() async throws {
        
        // given
        
        let expected: Int = 5
        let sut = LossErrorModel.make {
            LossErrorModelModifier.step(5)
        }
        
        // when
        
        // then
        
        #expect(sut.step == expected, "The step should be \(expected)")
        
    }
    @Test func errorExistsEqual() async throws {
        
        // given
        
        let expected: Float = 0.2
        let sut = LossErrorModel.make {
            LossErrorModelModifier.error(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.error == expected, "The error should be \(expected)")
        
    }

}
