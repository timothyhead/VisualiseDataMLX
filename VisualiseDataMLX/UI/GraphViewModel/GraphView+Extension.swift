//
//  GraphView+Extension.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

extension GraphView {
    
    @Observable
    class ViewModel {
        
        var model: DomainModel = DomainModel()
        let engine: Trainable
        
        init(engine: Trainable = NeuralEngine()) {
            self.engine = engine
        }
        
        func train() async {
            let results: [ChartDateModel] = await engine.getResults()
            model.chartData = results
        }
    }
    
}
