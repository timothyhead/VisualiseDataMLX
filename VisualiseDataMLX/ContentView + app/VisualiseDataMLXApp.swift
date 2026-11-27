//
//  VisualiseDataMLXApp.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 26/11/2026.
//

import SwiftUI

@main
struct VisualiseDataMLXApp: App {
    var body: some Scene {
        WindowGroup {
            if CommandLine.arguments.contains(Constants.UITests.launchArs) {
                GraphView(viewModel: GraphView.ViewModel(engine: MockTrainable()))
            } else {
                ContentView()
            }
        }
    }
}
