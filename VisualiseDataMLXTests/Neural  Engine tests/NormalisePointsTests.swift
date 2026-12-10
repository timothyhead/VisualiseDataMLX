//
//  NormalisePointsTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 10/12/2026.
//

import Testing
import MLX
@testable import VisualiseDataMLX

struct NormalisePointsTests {
    
    var sut = PointsNormalisation()

    @Test mutating func normalsePointsCorrect() async throws {
        
        // given
        
        let points: MLXArray = MLXArray([10, 30, 50] as [Float], [3, 1])
        let expected: [Float] = [0, 0.5, 1]
        
        // when
        
        let normPoints = await sut.normalisePoint(points: points)
        
        // then
        
        #expect(normPoints.asArray(Float.self) == expected, "The normilised points should be \(expected)")
        
    }
    @Test func unNormalisePoints() async throws {
        
        // given
        
        
        let normPoints: MLXArray = MLXArray([0, 0.5, 1] as [Float], [3, 1])
        let expected: [Float] = [10, 30 ,50]
        let points: MLXArray = MLXArray(expected, [3, 1])
        
        // when
        
        let realPoints: MLXArray = await sut.unnormalisePoints(normPoints: normPoints, points: points)
        
        // then
        
        #expect(realPoints.asArray(Float.self) == expected, "The real points should be \(expected)")
        
    }
    

}
