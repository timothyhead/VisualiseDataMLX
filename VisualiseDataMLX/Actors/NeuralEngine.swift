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

actor NeuralEngine: Trainable {
    
    
    var result: [ChartDateModel] = []
    
    
    private func train() {
        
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
        
        for _ in 0..<500 {
            let (_, grads) = lossAndGrad(model, xs, ys)
            optimizer.update(model: model, gradients: grads)
            
            eval(model, optimizer)
        }
        
        let testXs = MLXArray((0...10).map { Float($0) }, [11, 1])
        let predications = model(testXs)
        eval(predications)
        
        let testValues: [Float] = testXs.asArray(Float.self)
        let predictedValues: [Float] = predications.asArray(Float.self)
        
        
        //        for (x,y) in zip(0...10, predictedValues) {
        //            result.append("x: \(x) -> predicted y: \(String(format: "%.2f", y)) (expected: \(1.1 * Float(x) + 6.0))")
        //        }
        for (x, y) in zip(testValues, predictedValues) {
            result.append(ChartDateModel(x: x, y: y))
        }
    }
    
    func getResults() async -> [ChartDateModel] {
        train()
        return result
    }
    
}
