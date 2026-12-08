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
  
    func train(points: [DataPoint], onLossUpdate: nonisolated(nonsending) (Float) async -> Void) async -> [ChartDataModel] {
        
        let model = LinearModel()

        
        let shuffledPoints: [DataPoint] = points.shuffled()
        guard shuffledPoints.count >= 2 else { return [] }
        let splitIndex: Int = Int(Double(shuffledPoints.count) * 0.8)
        let trainPoints: [DataPoint] = Array(shuffledPoints[..<splitIndex])
        let testPoints: [DataPoint] = Array(shuffledPoints[splitIndex...])
        let dataXs: [Float] = trainPoints.map { $0.x }
        let dataYs: [Float] = trainPoints.map { $0.y }
        let sampleCount: Int = dataXs.count
        
        guard dataXs.count == dataYs.count else { return [] }
        
        let xs: MLXArray = MLXArray(dataXs, [sampleCount, 1])
        let ys: MLXArray = MLXArray(dataYs, [sampleCount, 1])
        
        let minX = xs.min()
        let maxX = xs.max()
        let minY = ys.min()
        let maxY = ys.max()
        
        let normXs = (xs - minX) / ((maxX - minX) + 1e-8)
        let normYs = (ys - maxY) / ((maxY - minY) + 1e-8)
  
        eval(model)
        
        func loss(model: LinearModel, x: MLXArray, y: MLXArray) -> MLXArray {
            let predictions = model(x)
            return mseLoss(predictions: predictions, targets: y, reduction: .mean)
        }
        
        let lossGrad = valueAndGrad(model: model, loss)
        let optimizer = Adamax(learningRate: 0.05)
        
        for e in 0..<500 {
            
            let (error, grad) = lossGrad(model, normXs, normYs)
            optimizer.update(model: model, gradients: grad)
            
            if e % 10 == 0 || e == 499 {
                let currentLoss = error.asArray(Float.self).first ?? 0
               await onLossUpdate(currentLoss)
            }
            eval(model, optimizer)
            
        }
        
//        // Example using Min-Max scaling to plot your regression line endpoints
//        let lineXs = MLXArray([minX, maxX], [2, 1])
//        let normLineXs = (lineXs - minX) / (maxX - minX + 1e-8)
//
//        // Predict in normalized space, then scale back to real Horsepower
//        let normPredYs = model(normLineXs)
//        let realPredYs = normPredYs * (yMax - yMin + 1e-8) + yMin

        eval(realPredYs)
        let predictedYValues = realPredYs.asArray(Float.self)

        
        let testXs: [Float] = testPoints.map { $0.x }
        let mLXTestXs = MLXArray(testXs, [testXs.count, 1])
        let predictions = model(mLXTestXs)
        
        eval(predictions)

let predictedValues: [Float] = predictions.asArray(Float.self)
        
        
        var result: [ChartDataModel] = []
        for (x, y) in zip(testXs, predictedValues) {
            result.append(ChartDataModel(x: x, y: y))
        }
        
        return result
        
    }
    
}
