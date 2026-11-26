//
//  LinearModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
import MLX
import MLXNN
import MLXOptimizers

nonisolated
class LinearModel: Module, UnaryLayer {
   
    @ModuleInfo var dense: Linear
    
    override init() {
        self.dense = Linear(1, 1)
        super.init()
    }
    
    func callAsFunction(_ x: MLX.MLXArray) -> MLX.MLXArray {
        return dense(x)
    }
}
