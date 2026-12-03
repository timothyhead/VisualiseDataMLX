//
//  HubView.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 03/12/2026.
//

import SwiftUI

struct HubView: View {
    
    @State private var modelView: ModelViews = .lineView
    
    var body: some View {
        VStack {
            NavigationSplitView {
                List(ModelViews.allCases, id: \.id) { view in
                    Button(view.rawValue) {
                        modelView = view
                    }
                    .accessibilityIdentifier(AccessIDs.UI.HubView.sidebarButton.id)
                }
            } content: {
                switch modelView {
                case .lineView:
                    LineView()
                        .accessibilityIdentifier(AccessIDs.UI.HubView.lineView.id)
                case .carDataView:
                    CarDataView()
                        .accessibilityIdentifier(AccessIDs.UI.HubView.carDataView.id)
                case .thirdView:
                    Text("Third View")
                }
            } detail: {
                Text("Rabbits")
            }
            .navigationTitle(modelView.rawValue)
        }

        
    }
}

#Preview {
    HubView()
}
