//
//  DomainModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

struct DomainModel: Identifiable {
    
    let id: UUID = UUID()
  
    var rawData: [CarData]
    var chartCarLine: [ChartDataModel]
    var chartTrainData: [ChartDataModel]
    var lossError: [LossErrorModel]
    var step: Int
    var currentView: ModelViews
    
    var mlxError: Float {
        didSet {
            step += 1
            lossError.append(LossErrorModel(step: step, error: mlxError))
        }
    }
    
    var dataPoints: [DataPoint] {
        
        rawData.compactMap { carData in
            guard let mpg = carData.milesperGallon, let hp = carData.horsepower else { return nil }
            return DataPoint(x: mpg, y: hp)
        }
        
    }
    var chartCarData: [ChartDataModel] {
       return dataPoints.map( { ChartDataModel(x: $0.x, y: $0.y) })
    }
    // step starts at one to refect the first epoch
    init(rawData: [CarData] = [], chartTestData: [ChartDataModel] = [], chartTrainData: [ChartDataModel] = [], mlxError: Float = 1, lossError: [LossErrorModel] = [], step: Int = 0, currentView: ModelViews = .lineView) {
        self.rawData = rawData
        self.chartCarLine = chartTestData
        self.chartTrainData = chartTrainData
        self.mlxError = mlxError
        self.lossError = lossError
        self.step = step
        self.currentView = currentView
    }
    
    
}
