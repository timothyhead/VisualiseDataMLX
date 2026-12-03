//
//  TrainResulltTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 02/12/2026.
//

import Testing
@testable import VisualiseDataMLX

struct TrainResulltTests {

    @Test func scatterPointsExist() async throws {
        
        // given
        
        let expected: [ChartDataModel] = [ChartDataModel(x: 54, y: 74)]
        let sut = await TrainResult.make {
            TrainResultModifier.scatterPoints(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.scatterPoints == expected, "The scatterPoints should be \(expected)")
        
    }
    @Test func regressionLineExists() async throws {
        
        // given
        
        let expected: [ChartDataModel] = [ChartDataModel(x: 48, y: 35.9)]
        let sut = await TrainResult.make {
            TrainResultModifier.regressionLine(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.regressionLine == expected, "The regression line should be \(expected)")
        
    }

}
