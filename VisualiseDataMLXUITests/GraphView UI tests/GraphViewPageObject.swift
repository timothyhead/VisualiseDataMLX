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
    
    
    // MARK: - Exists
    
    func trainButtonElementExists(timeout: TimeInterval) -> Bool {
        return trainButtonElement.waitForExistence(timeout: timeout)
    }
    
}


