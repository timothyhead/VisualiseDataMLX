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
        var pn =  PointsNormalisation()

        
        let shuffledPoints: [DataPoint] = points.shuffled()
        guard shuffledPoints.count >= 2 else { return [] }
        let splitIndex: Int = Int(Double(shuffledPoints.count) * 0.8)
        let trainPoints: [DataPoint] = Array(shuffledPoints[..<splitIndex])
        let testPoints: [DataPoint] = Array(shuffledPoints[splitIndex...])
        let dataXs: [Float] = trainPoints.map { $0.x }
        let dataYs: [Float] = trainPoints.map { $0.y }
        let trainSampleCount: Int = trainPoints.count
        
        guard dataXs.count == dataYs.count else { return [] }
        
        let xs: MLXArray = MLXArray(dataXs, [trainSampleCount, 1])
        let ys: MLXArray = MLXArray(dataYs, [trainSampleCount, 1])
        
        
        let normXs = pn.normalisePoint(points: xs)
        let normYs = pn.normalisePoint(points: ys)
        eval(model)
        
        func loss(model: LinearModel, x: MLXArray, y: MLXArray) -> MLXArray {
            let predictions = model(x)
            return mseLoss(predictions: predictions, targets: y, reduction: .mean)
        }
        
        let lossGrad = valueAndGrad(model: model, loss)
        let optimizer = Adamax(learningRate: 0.05)
        
        for e in 0..<50 {
            
            let (error, grad) = lossGrad(model, normXs, normYs)
            optimizer.update(model: model, gradients: grad)
            
            if e % 10 == 0 || e == 49 {
                let currentLoss = error.asArray(Float.self).first ?? 0
               await onLossUpdate(currentLoss)
            }
            eval(model, optimizer)
            
        }
        
        let testDataXs: [Float] = testPoints.map { $0.x }
        let testDataYs: [Float] = testPoints.map { $0.y }
        let testSampleCount: Int = testDataXs.count
        let testXs = MLXArray(testDataXs, [testSampleCount, 1])
        let testYs = MLXArray(testDataYs, [testSampleCount, 1])

        let normTestXs = pn.normalisePoint(points: testXs)
        let normTestYs = pn.normalisePoint(points: testYs)
        
        let (error, grad) = lossGrad(model, normTestXs, normTestYs)
        
        print(error)
        
        
// Start and end points of line
        /// Start:  x = 0
        
        let minxPoints: Float = points.min { a, b in
            a.x > b.x
        }?.x ?? 0
        let tensminX: MLXArray = MLXArray([minxPoints] as [Float], [1])
        let normTenseMinX = pn.normalisePoint(points: tensminX)
        let normYsStart =  (model.dense.weight * normTenseMinX) +  (model.dense.bias ?? MLXArray.zeros([1]))
      
        
        // Get largest X in passed in [DataPoint] array so the line fits the points.
        let maxRealX: Float = points.max { a, b in
            a.x < b.x
        }?.x ?? 0
        let tensRealX: MLXArray = MLXArray([maxRealX] as [Float], [1])
        let normMaxX = pn.normalisePoint(points: tensRealX)
        
        /// End: x = largest x Value in passed in [DataPoint] array
        
        // revert to real points
        let normYsEnd = model.dense.weight * normMaxX + (model.dense.bias ?? [0])
        let realYStart = pn.unnormalisePoints(normPoints: normYsStart, points: ys)
        let realYsEnd  = pn.unnormalisePoints(normPoints: normYsEnd, points: ys)

        eval(realYStart, realYsEnd)
        
        let lineYStart: Float = realYStart.asArray(Float.self).first ?? 0
        let lineYEnd: Float = realYsEnd.asArray(Float.self).first ?? 0
        let line: [ChartDataModel]  = [ChartDataModel(x: 0.0, y: lineYStart), ChartDataModel(x: maxRealX, y: lineYEnd)]
        
        return line
        
    }
    
   
    
}
