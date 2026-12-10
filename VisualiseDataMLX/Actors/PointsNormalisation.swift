//
//  PointsNormalisation.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 10/12/2026.
//

import Foundation
import MLX

nonisolated
struct PointsNormalisation {

    
    mutating func normalisePoint(points: MLXArray) -> MLXArray {
       let min = min(points: points)
       let max = max(points: points)
        
        return (points - min) / (max - min  + 1e-8)
    }
    func unnormalisePoints(normPoints: MLXArray, points: MLXArray) -> MLXArray {
        let min = min(points: points)
        let max = max(points: points)
        
        return (normPoints * (max - min  + 1e-8)) + min
    }
   private func min(points:  MLXArray) -> MLXArray {
       return points.min(keepDims: true)
        
    }
   private func max(points: MLXArray) -> MLXArray {
        return points.max(keepDims: true)
    }
    
    
}
