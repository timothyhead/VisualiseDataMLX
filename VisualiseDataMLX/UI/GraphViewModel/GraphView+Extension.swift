//
//  GraphView+Extension.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

extension GraphView {
    
    class ViewModel {
        
        var model: DomainModel = DomainModel()
        let engine: Trainable
        
        init(engine: Trainable = NeuralEngine()) {
            self.engine = engine
        }
        
        func train() async {
            let results: [String] = await engine.getResults()
            model.results = results
        }
    }
    
}
