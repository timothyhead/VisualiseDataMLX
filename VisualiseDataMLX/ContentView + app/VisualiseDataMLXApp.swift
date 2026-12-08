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
              //  GraphView(chartData: GraphView.ViewModel(engine: MockTrainable()), lossError: .constant(.lineView))
            } else {
                ContentView()
            }
        }
    }
}
