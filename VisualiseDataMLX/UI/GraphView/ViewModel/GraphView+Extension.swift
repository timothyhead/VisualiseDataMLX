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
        var isLoading: Bool = false
        var errorMessage: String?
        let engine: RegressionTrainable
        let dataService: DataFetching
        
        init(engine: RegressionTrainable = LineNeuralEngine(), dataService: DataFetching = RemoteDataService(endpoint: Constants.dataService.apiURL)) {
            self.engine = engine
            self.dataService = dataService
        }
        @MainActor
        func train() async {
            
            // reset data
            model.lossError.removeAll()
            model.step = 0
           
          let data = await engine.train(points: [], onLossUpdate: { currentLoss in
               self.model.mlxError = currentLoss
            })
            model.chartTrainData = data.regressionLine
          
        }
    }
    
}
