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
        
        let expectedPoint: [ChartDataModel] = [ChartDataModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)]
        let expected: TrainResult = TrainResult(regressionLine: expectedPoint)
        let engine: RegressionTrainable = MockEngine(stubResult: expected)
        let sut = GraphView.ViewModel(engine: engine)
        
        // when
        
        await sut.train()
        
        // then
        
        #expect(sut.model.chartTrainData == expected.regressionLine, "The results in the domain model should be \(expected)")
        
    }

    
    class MockEngine: RegressionTrainable {
        
        var lossError: Float = 0
       
        let stubResult: TrainResult
        
        init(stubResult: TrainResult) {
            self.stubResult = stubResult
        }
        
        func train(points: [DataPoint], onLossUpdate: nonisolated(nonsending) (Float) async -> Void) async -> TrainResult {
            return stubResult
        }
        
        
        
    }

}
