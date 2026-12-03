//
//  ChartDateModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 27/11/2026.
//

import Foundation

nonisolated
struct ChartDataModel: Identifiable, Equatable, Sendable {
    let id: UUID
    var x: Float
    var y: Float
    
    init(id: UUID = UUID(), x: Float, y: Float) {
        self.id = id
        self.x = x
        self.y = y
    }
}
