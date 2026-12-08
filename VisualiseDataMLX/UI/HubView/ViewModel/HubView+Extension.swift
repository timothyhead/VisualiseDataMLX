//
//  GraphView+Extension.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

extension HubView {
    
   
    @Observable
    class ViewModel {
        
        var model: DomainModel = DomainModel()
        var isLoading: Bool = false
        var errorMessage: String?
        var engine: RegressionTrainable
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
         
            if model.currentView == .carDataView {
                engine = CarsNeuralEngine()
            }

            let data = await engine.train(points: model.dataPoints, onLossUpdate: { currentLoss in
               self.model.mlxError = currentLoss
            })
            
            if model.currentView == .lineView {
                model.chartTrainData = data
            } else if model.currentView == .carDataView {
                model.chartCarLIne = data

            }
          
        }
        @MainActor
        func loadData() async {
            isLoading = true
            errorMessage = nil
            
            defer { isLoading = false }
            
            do {
                model.rawData = try await dataService.fetchChartData()
            }
            catch {
                errorMessage = error.localizedDescription
              //  print("The download error message is \(errorMessage)")
            }
            
        }
    }
    
}
