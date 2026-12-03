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
                    print("Model loss point \(viewModel.model.lossError)")
                }
            }
            .accessibilityIdentifier(AccessIDs.UI.GraphView.trainButton.id)
            HStack {
                Chart(viewModel.model.chartTrainData) { data in
                    PointMark(
                        x: .value("x", data.x),
                        y: .value("y", data.y)
                    )
                    .foregroundStyle(.red)
                    .accessibilityLabel(Constants.UITests.point(x: data.x, y: data.y))
                }
                .frame(width: 250, height: 250)
                .accessibilityIdentifier(AccessIDs.UI.GraphView.scatterGraph.id)
                Chart(viewModel.model.lossError) { loss in
                    LineMark(
                        x: .value("Step", loss.step),
                        y: .value("Loss", loss.error)
                    )
                    .foregroundStyle(.cyan)
                    .accessibilityLabel(Constants.UITests.lossPoint(step: loss.step, error: loss.error))
                    
                }
                .frame(width: 250, height: 250)
                .accessibilityIdentifier(AccessIDs.UI.GraphView.errorGraph.id)
                
            }
            .padding()
            
        }
    }
}

#Preview {
    GraphView()
}
