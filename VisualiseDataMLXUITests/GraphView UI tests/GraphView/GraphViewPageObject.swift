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
        return app.buttons[AccessIDs.UI.GraphView.trainButton.id].firstMatch
    }
    var scatterGraphElement: XCUIElement {
        return app.descendants(matching: .any)[AccessIDs.UI.GraphView.scatterGraph.id].firstMatch
    }
    var pointElement: XCUIElement {
        return app.descendants(matching: .any)[Constants.UITests.expectedPoint].firstMatch
    }
    var errorGraphElement: XCUIElement {
        return app.descendants(matching: .any)[AccessIDs.UI.GraphView.errorGraph.id].firstMatch
    }
    var lossPointsElement: XCUIElement {
        return app.descendants(matching: .any)[Constants.UITests.expectedLossPoint].firstMatch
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
    func errorGraphElementExists(timeout: TimeInterval) -> Bool {
        return errorGraphElement.waitForExistence(timeout: timeout)
    }
    func lossPointExists(timeout: TimeInterval) -> Bool {
        return lossPointsElement.waitForExistence(timeout: timeout)
    }

    
    // MARK: - User interaction
    
    func pressTrainButton() {
        trainButtonElement.click()
    }
    
}


