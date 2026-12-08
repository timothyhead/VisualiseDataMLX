//
//  GraphView.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import SwiftUI
import Charts

struct GraphView: View {
    
    var chartData: [ChartDataModel]
    var lossError: [LossErrorModel]
    var lineData: [ChartDataModel]
  
    
    var body: some View {
        VStack {
            HStack {
                Chart(chartData) { data in
                    
                    ForEach(chartData) { data in
                        PointMark(
                            x: .value("miles per gallon", data.x),
                            y: .value("horsepower", data.y)
                        )
                        .foregroundStyle(.red)
                        .accessibilityLabel(Constants.UITests.point(x: data.x, y: data.y))
                    }
                    ForEach(lineData) { data in
                        LineMark(
                            x: .value("x", data.x),
                            y: .value("y", data.y)
                            )
                    }
                    .foregroundStyle(.blue)
                 
                }
                .frame(width: 500, height: 500)
                .accessibilityIdentifier(AccessIDs.UI.GraphView.scatterGraph.id)
                Chart(lossError) { loss in
                    LineMark(
                        x: .value("Step", loss.step),
                        y: .value("Loss", loss.error)
                    )
                    .foregroundStyle(.cyan)
                    .accessibilityLabel(Constants.UITests.lossPoint(step: loss.step, error: loss.error))
                    
                }
                .frame(width: 500, height: 500)
                .accessibilityIdentifier(AccessIDs.UI.GraphView.errorGraph.id)
                
            }
            
            .padding(.horizontal, 50)
            
        }

        
    }
}

#Preview {
    GraphView(chartData: [], lossError: [], lineData: [])
}
