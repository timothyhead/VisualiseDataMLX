//
//  GraphViewPageObject.swift
//  VisualiseDataMLXUITests
//
//  Created by Timothy Head on 26/11/2026.
//

import Foundation
import XCTest

struct GraphViewPageObject {
    
    let app: XCUIApplication
    
    init(app: XCUIApplication) {
        self.app = app
    }
    
    // MARK: - Elements
    
    var trainButtonElement: XCUIElement {
        return app.buttons[AccessIDs.UI.GraphView.trainButton.id]
    }
    var scatterGraphElement: XCUIElement {
        return app.descendants(matching: .any)[AccessIDs.UI.GraphView.scatterGraph.id]
    }
    var pointElement: XCUIElement {
        return app.descendants(matching: .any)[Constants.UITests.expectedPoint].firstMatch
    }
    
    // MARK: - Exists
    
    func trainButtonElementExists(timeout: TimeInterval) -> Bool {
        return trainButtonElement.waitForExistence(timeout: timeout)
    }
    func scatterGraphExists(timeout: TimeInterval) -> Bool {
        return scatterGraphElement.waitForExistence(timeout: timeout)
    }
    func pointExists(timeout: TimeInterval) -> Bool {
        return pointElement.waitForExistence(timeout: timeout)
    }

    
    // MARK: - User interaction
    
    func pressTrainButton() {
        trainButtonElement.click()
    }
    
}


