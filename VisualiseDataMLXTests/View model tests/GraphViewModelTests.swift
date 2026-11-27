//
//  GraphViewModelTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Testing
@testable import VisualiseDataMLX

@MainActor
struct GraphViewModelTests {
    
    @Test func trainUpdatesModel() async throws {
        
        // given
        
        let expected: [ChartDateModel] = [ChartDateModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)]
        let engine: Trainable = MockEngine(stubResult: expected)
        let sut = GraphView.ViewModel(engine: engine)
        
        // when
        
        await sut.train()
        
        // then
        
        #expect(sut.model.chartData == expected, "The results in the domain model should be \(expected)")
        
    }
    
    class MockEngine: Trainable {
        
        let stubResult: [ChartDateModel]
        
        init(stubResult: [ChartDateModel]) {
            self.stubResult = stubResult
        }
        
        func getResults() async -> [ChartDateModel] {
            return stubResult
        }
        
        
        
    }

}
