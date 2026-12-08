//
//  HubView.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 03/12/2026.
//

import SwiftUI

struct HubView: View {
    
    @State private var viewModel = HubView.ViewModel()
    
    var body: some View {
       
            NavigationSplitView {
                List(ModelViews.allCases, selection: $viewModel.model.currentView) { view in
                    Text(view.rawValue)
                        .tag(view)
                    .accessibilityIdentifier(AccessIDs.UI.HubView.sidebarButton.id)
                }
            } detail: {
                Text("Cost \(viewModel.model.lossError.last?.error ?? 0)")
                    .padding()
                GraphView(chartData: viewModel.model.currentView == .lineView ? viewModel.model.chartTrainData : viewModel.model.chartCarData, lossError: viewModel.model.lossError, lineData: viewModel.model.chartCarLIne)
                    .accessibilityIdentifier(AccessIDs.UI.HubView.graphView.id)
                    .navigationTitle(viewModel.model.currentView.rawValue)
                    .toolbar {
                        ToolbarItem(placement: .primaryAction) {
                            Button("Train") {
                                Task {
                                    await viewModel.train()
                              
                                }
                            }
                            .buttonStyle(.borderedProminent)
                           // .accessibilityIdentifier(AccessIDs.UI.HubView.trainButton.id)
                        }
                    }
            
            }
            .task(id: viewModel.model.currentView) {
                if viewModel.model.currentView == .carDataView {
                    await viewModel.loadData()
                }
            }

        
    }
}

#Preview {
    HubView()
}
