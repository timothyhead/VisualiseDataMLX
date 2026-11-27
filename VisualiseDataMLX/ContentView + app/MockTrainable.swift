//
//  MockTrainable.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 27/11/2026.
//

import Foundation


class MockTrainable: Trainable {
    
    func getResults() async -> [ChartDateModel] {
        return [ChartDateModel(x: Constants.UITests.result.x, y: Constants.UITests.result.y)]
    }
}
