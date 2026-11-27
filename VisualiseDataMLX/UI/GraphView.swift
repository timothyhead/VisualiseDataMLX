//
//  GraphView.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import SwiftUI
import Charts

struct GraphView: View {
    
    @State private var viewModel = GraphView.ViewModel()
    
    init(viewModel: GraphView.ViewModel = GraphView.ViewModel()) {
       _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        VStack {
            Button("Train") {
                Task {
                   await viewModel.train()
                }
            }
            .accessibilityIdentifier(AccessIDs.UI.GraphView.trainButton.id)
            Chart(viewModel.model.chartData) { data in
                PointMark(
                    x: .value("x", data.x),
                    y: .value("y", data.y)
                )
                .foregroundStyle(.red)
                .accessibilityLabel(Constants.UITests.point(x: data.x, y: data.y))
            }
            .frame(width: 250, height: 250)
            .accessibilityIdentifier(AccessIDs.UI.GraphView.scatterGraph.id)
            
        }
    }
}

#Preview {
    GraphView()
}
