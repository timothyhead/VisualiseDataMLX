//
//  DomainModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

struct DomainModel: Identifiable {
    
    let id: UUID = UUID()
  
    var chartTestData: [ChartDataModel]
    var chartTrainData: [ChartDataModel]

    
    var lossError: [LossErrorModel]
    var step: Int
    
    var mlxError: Float {
        didSet {
            step += 1
            lossError.append(LossErrorModel(step: step, error: mlxError))
        }
    }
    // step starts at one to refect the first epoch
    init(chartTestData: [ChartDataModel] = [], chartTrainData: [ChartDataModel] = [], mlxError: Float = 0, lossError: [LossErrorModel] = [], step: Int = 0) {
        self.chartTestData = chartTestData
        self.chartTrainData = chartTrainData
        self.mlxError = mlxError
        self.lossError = lossError
        self.step = step
       
    }
    
    
}
