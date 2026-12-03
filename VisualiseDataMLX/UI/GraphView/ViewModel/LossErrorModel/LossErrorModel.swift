//
//  LossErrorModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 30/11/2026.
//

import Foundation


struct LossErrorModel: Identifiable, Equatable {
    let id: UUID
    
    var step: Int
    var error: Float
    
    init(id: UUID = UUID(), step: Int, error: Float) {
        self.id = id
        self.step = step
        self.error = error
    }
}
