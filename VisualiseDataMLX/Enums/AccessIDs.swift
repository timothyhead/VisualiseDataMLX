//
//  AccessIDs.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation




enum AccessIDs {
    
    enum UI {
        
        enum GraphView: String {
            case trainButton
            case scatterGraph
            case point
            
            var id: String {
                let parent = String(describing: AccessIDs.self)
                let child = self.rawValue
                return "\(parent)_\(child)"
            }
        }
        
    }
    
    
    
    
}
