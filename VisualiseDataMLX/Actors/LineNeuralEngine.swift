//
//  NeuralEngine.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
import MLX
import MLXNN
import MLXOptimizers

actor LineNeuralEngine: RegressionTrainable {
    
   
    internal func train(points: [DataPoint] = [], onLossUpdate: @Sendable (Float) async -> Void) async -> TrainResult {
        
        let model = LinearModel()
        
        let w: Float = 1.1
        let b: Float = 6
        
        
        let xs: MLXArray = MLXArray([0, 1, 2, 3, 4] as [Float], [5, 1])
        
        let ys = (w * xs) + b
        
        eval(model)
        
        func loss(model: LinearModel, x: MLXArray, y: MLXArray) -> MLXArray {
            let predicitions = model(x)
            return mseLoss(predictions: predicitions, targets: y, reduction: .mean)
        }
        
        let lossAndGrad = valueAndGrad(model: model, loss)
        
        let optimizer = SGD(learningRate: 0.05)
        
        // when
        
        for e in 0..<500 {
            let (error, grads) = lossAndGrad(model, xs, ys)
            optimizer.update(model: model, gradients: grads)
            
            eval(model, optimizer)
            
            if e % 10 == 0 || e == 499 {
                let currentLoss = error.asArray(Float.self).first ?? 0
               await onLossUpdate(currentLoss)
            }
           
        }
        
        let testXs = MLXArray((0...10).map { Float($0) }, [11, 1])
        let predications = model(testXs)
        eval(predications)
        
        let testValues: [Float] = testXs.asArray(Float.self)
        let predictedValues: [Float] = predications.asArray(Float.self)
      
        
        var result: [ChartDataModel] = []
        for (x, y) in zip(testValues, predictedValues) {
            result.append(ChartDataModel(x: x, y: y))
        }
        return TrainResult(regressionLine: result)
    }
 
 
}
