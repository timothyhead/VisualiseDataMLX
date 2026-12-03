//
//  CarsNeuralEngine.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 02/12/2026.
//

import Foundation
import MLX
import MLXRandom
import MLXNN
import MLXOptimizers

actor CarsNeuralEngine: RegressionTrainable {
  
    func train(points: [DataPoint], onLossUpdate: nonisolated(nonsending) (Float) async -> Void) async -> TrainResult {
        
        let model = LinearModel()
        model.dense.weight = MLXRandom.uniform(low: -1, high: 1, [1])
        model.dense.bias = MLXRandom.uniform(low: 1, high: 6)
        
        let sampleCount: Int = points.count
        let dataXs: [Float] = points.map { $0.x }
        let dataYs: [Float] = points.map { $0.y }
        
        guard dataXs.count == dataYs.count else { return TrainResult() }
        
        let xs: MLXArray = MLXArray(dataXs, [sampleCount, 1])
        let ys: MLXArray = MLXArray(dataYs, [sampleCount, 1])
        
        func loss(model: LinearModel, x: MLXArray, y: MLXArray) -> MLXArray {
            let predictions = model(x)
            return mseLoss(predictions: predictions, targets: y, reduction: .mean)
        }
        
        let lossGrad = valueAndGrad(model: model, loss)
        let optimizer = Adamax(learningRate: 0.05)
        
        for e in 0..<500 {
            
            let (error, grad) = lossGrad(model, xs, ys)
            optimizer.update(model: model, gradients: grad)
            
        }
        
        let testXs: Array<Float> = [2,6,8,5,7]
        let mlxTestXs: MLXArray = MLXArray(testXs, [testXs.count])
        let testYs: Array<Float> = testXs.map { ($0 + 4) * 0.3 }
        let predictions = model(mlxTestXs)
        
        let scatterPoints: [ChartDataModel] = zip(testXs, testYs).map { (x, y) in
            ChartDataModel(x: x, y: y)
        }
        
        let mlxLineXs: MLXArray = (predictions - (model.dense.bias ?? MLXArray.zeros([1]))) / model.dense.weight
        let lineXs: [Float] = mlxLineXs.asArray(Float.self)
        let lineYs: [Float] = predictions.asArray(Float.self)
        
        let line: [ChartDataModel] = zip(lineXs, lineYs).map { (x, y) in
            ChartDataModel(x: x, y: y)
        }
        
        return TrainResult(scatterPoints: scatterPoints, regressionLine: line)
        
    }
    
}
