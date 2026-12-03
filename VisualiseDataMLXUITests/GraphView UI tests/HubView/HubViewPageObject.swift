//
//  HubViewPageObject.swift
//  VisualiseDataMLXUITests
//
//  Created by Timothy Head on 03/12/2026.
//

import Foundation
import XCTest

struct HubViewPageObject {
    
    
    let app: XCUIApplication
    
    // MARK: - Elements
    
   private var lineViewElement: XCUIElement {
       return app.descendants(matching: .any)[AccessIDs.UI.HubView.lineView.id].firstMatch
    }
   private var carDataViewElement: XCUIElement {
       return app.descendants(matching: .any)[AccessIDs.UI.HubView.carDataView.id].firstMatch
    }
    private var sidebarButtonElement: XCUIElement {
        return app.descendants(matching: .any)[ModelViews.carDataView.rawValue].firstMatch
    }
    
    // MARK: - Exists
    
    func lineViewExists(timeout: TimeInterval) -> Bool {
        return lineViewElement.waitForExistence(timeout: timeout)
    }
    func carDataViewExists(timeout: TimeInterval) -> Bool {
        return carDataViewElement.waitForExistence(timeout: timeout)
    }
    func ssidebarButtonExists(timeout: TimeInterval) -> Bool {
        return sidebarButtonElement.waitForExistence(timeout: timeout)
    }
    
    // MARK: - User Interaction
    
    func pressSidebarButton() {
        sidebarButtonElement.click()
    }
}
