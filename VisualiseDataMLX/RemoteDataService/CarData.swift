//
//  CarData.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 01/12/2026.
//

import Foundation

nonisolated
struct CarData: Decodable {
    var milesperGallon: Int
    var horsepower: Int
    
    enum CodingKeys: String, CodingKey {
        case milesperGallon = "Miles_per_Gallon"
        case horsepower = "Horsepower"
    }
    
}
