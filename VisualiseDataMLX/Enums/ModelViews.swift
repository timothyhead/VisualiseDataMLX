//
//  ModelViews.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 03/12/2026.
//

import Foundation

enum ModelViews: String, CaseIterable, Identifiable {
    case lineView = "Line View"
    case carDataView = "Car data View"
    case thirdView
    
    var id: Self {
        return self
    }
}
