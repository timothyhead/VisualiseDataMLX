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
        static func point(x: Float, y: Float) -> String {
            "Point \(x) \(y)"
        }
        static var expectedPoint: String {
            point(x: result.x, y: result.y)
        }
        static let launchArs: String = "launch_args"
        
        
    }
    
    
}
