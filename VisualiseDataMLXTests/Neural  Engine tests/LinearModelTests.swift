//
//  LinearModel.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Testing
import MLX
import MLXNN
import MLXOptimizers
@testable import VisualiseDataMLX

struct LinearModelTests {
    
    let sut = LinearModel()
    
    @Test func forwardPassShape() async throws {
        
        // given
        
        MLXRandom.seed(63)
        
        let sut = LinearModel()
        
        let input: MLXArray = MLXArray([3, 6, 2, 7, 9] as [Float], [5, 1])
        eval(sut)
        
        // when
        
        let output: MLXArray = sut(input)
        eval(output)
        
        // then
        
        #expect(output.shape == [5, 1] , "The output shape should be \(input.shape)")
        
    }
    @Test("Forward pass calculates exact linear maths with known weights")
    func fowardPassMaths() async throws {
        
        // given
        
        let inputs: MLXArray = MLXArray([3, 6, 4, 8, 7] as [Float], [5, 1])
        
        sut.update(parameters: ModuleParameters.unflattened(["dense.weight" : MLXArray([2] as [Float], [1, 1]), "dense.bias" : MLXArray([8] as [Float], [1])]))
        
        eval(sut)
        
        let expected: MLXArray = MLXArray([14, 20, 16, 24, 22] as [Float], [5, 1])
        
        // when
        
        let output: MLXArray = sut(inputs)
        eval(output)
        
        // then
        print("output", output)
        
        let isClose: Bool = allClose(output, expected).item(Bool.self)
        
        
        #expect(isClose, "The output should be \(expected), but you got \(output)")
        
    }
    @Test func modelConvergesOnLinearDate() async throws {
        
        // given
        
        MLXRandom.seed(73)
        
        let w: Float = 1.1
        let b: Float = 6
        
        let testX = MLXArray([3.5] as [Float], [1, 1])
        let y: Float = (w * 3.5) + b //     (9*3.5) + 5 /// 37.5
        let expectedY: MLXArray = MLXArray([y] as [Float], [1, 1])
        
        let xs: MLXArray = MLXArray([0, 1, 2, 3, 4] as [Float], [5, 1])
        
        let ys = (w * xs) + b
        
        eval(sut)
        
        func loss(model: LinearModel, x: MLXArray, y: MLXArray) -> MLXArray {
            let predicitions = model(x)
            return mseLoss(predictions: predicitions, targets: y, reduction: .mean)
        }
        
        let lossAndGrad = valueAndGrad(model: sut, loss)
        
        let optimizer = SGD(learningRate: 0.05)
        
        // when
        
        for _ in 0..<500 {
            let (_, grads) = lossAndGrad(sut, xs, ys)
            optimizer.update(model: sut, gradients: grads)
            
            eval(sut, optimizer)
        }
        
        // then
        
        let prediction = sut(testX)
        
        let isCloseTo: Bool = isClose(prediction, expectedY, rtol: 1e-2, atol: 1e-2).item(Bool.self)
        
        #expect(isCloseTo, "The prediction should be \(expectedY) and you got  \(prediction)")
        
    }
    
}
