//
//  Constants.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

enum Constants {
    
    enum UITests {
    
        static let result: (x: Float, y: Float) = (x: 5.5, y: 3.4)
        static let errorResult: Float = 0.9
        static func point(x: Float, y: Float) -> String {
            "Point \(x) \(y)"
        }
        static func lossPoint(step: Int, error: Float)  -> String {
            "Loss point \(step) \(error)"
        }
        static var expectedPoint: String {
            point(x: result.x, y: result.y)
        }
        static var expectedLossPoint: String {
            lossPoint(step: 1, error: errorResult)
        }
        static let launchArs: String = "launch_args"
        
        
    }
    enum dataService {
        static let apiURL = URL(string: "https://cdn.jsdelivr.net/npm/@tensorflow/tfjs@2.8.4/dist/tf.min.js")!
    }
    
    
}
