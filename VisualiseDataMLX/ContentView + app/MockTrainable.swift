//
//  MockTrainable.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 27/11/2026.
//

import Foundation


class MockTrainable: RegressionTrainable {
    
    func train(points: [DataPoint], onLossUpdate: nonisolated(nonsending) (Float) async -> Void) async -> TrainResult {
        await onLossUpdate(Constants.UITests.errorResult)
        return TrainResult(scatterPoints:  [ChartDataModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)]
                           , regressionLine:  [ChartDataModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)])
    }
}
   
