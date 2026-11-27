//
//  DomainModelTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Testing
@testable import VisualiseDataMLX
import Foundation


@MainActor
struct DomainModelTests {

    @Test func chartDateExists() async throws {
        
        // given
        
        let expected: [ChartDateModel] = [ChartDateModel(id: UUID(), x: 7.8, y: 4.3)]
        let sut = DomainModel.make {
            DomainModelModifier.chartData(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.chartData == expected, "The chartData property should be \(expected)")
        
    }

}
