//
//  DomainModel.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation

struct DomainModel: Identifiable {
    
    let id: UUID = UUID()
  
    var chartData: [ChartDateModel]
    
    init( chartData: [ChartDateModel] = []) {
        self.chartData = chartData
    }
    
    
}
