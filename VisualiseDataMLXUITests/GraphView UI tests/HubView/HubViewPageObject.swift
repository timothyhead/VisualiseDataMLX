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

    private var sidebarButtonElement: XCUIElement {
        return app.descendants(matching: .any)[ModelViews.carDataView.rawValue].firstMatch
    }
    
    // MARK: - Exists
    
  
    func ssidebarButtonExists(timeout: TimeInterval) -> Bool {
        return sidebarButtonElement.waitForExistence(timeout: timeout)
    }
    
    // MARK: - User Interaction
    
    func pressSidebarButton() {
        sidebarButtonElement.click()
    }
}
