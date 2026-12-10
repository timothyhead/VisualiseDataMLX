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
        
        let expected: [ChartDataModel] = [ChartDataModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)]
        
        let engine: RegressionTrainable = MockEngine(stubResult: expected)
        let sut = HubView.ViewModel(engine: engine)
        
        // when
        
        await sut.train()
        
        // then
        
        #expect(sut.model.chartTrainData == expected, "The results in the domain model should be \(expected)")
        
    }

    
    class MockEngine: RegressionTrainable {
       
        var lossError: Float = 0
       
        let stubResult: [ChartDataModel]
        
        init(stubResult: [ChartDataModel]) {
            self.stubResult = stubResult
        }
        
        func train(points: [DataPoint], onLossUpdate: nonisolated(nonsending) (Float) async -> Void) async -> [ChartDataModel] {
            return stubResult
        }
        
        
        
    }

}
