//
//  DomainModelTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Testing
@testable import VisualiseDataMLX


@MainActor
struct DomainModelTests {

    @Test func resultsExistsEqual() async throws {
        
        // given
        
        let expected: [String] = [Constants.UITests.results]
        let sut = DomainModel.make {
            DomainModelModifier.results(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.results == expected, "The results propery should be \(expected)")
        
    }

}
