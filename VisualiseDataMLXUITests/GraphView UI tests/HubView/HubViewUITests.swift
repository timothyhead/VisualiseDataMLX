//
//  HubViewUITests.swift
//  VisualiseDataMLXUITests
//
//  Created by Timothy Head on 03/12/2026.
//

import XCTest

@MainActor
final class HubViewUITests: XCTestCase {
    
    let app = XCUIApplication()
    
    var hubView: HubViewPageObject {
        return HubViewPageObject(app: app)
    }

    override func setUpWithError() throws {

        continueAfterFailure = false
        
        app.launch()


    }

    override func tearDownWithError() throws {
    }

    func testLineViewExists() throws {

        let hubPage = hubView
        
        let exists = hubPage.lineViewExists(timeout: 3)
        
        XCTAssertTrue(exists, "The lineView should exists")
        
    }
    func testSidebarButtonExists() {
        
        let hubPage = hubView
        
        let exists = hubPage.ssidebarButtonExists(timeout: 3)
        
        XCTAssertTrue(exists, "The side bar button exists")
        
    }
    
    
     func testCarDataViewExists() async throws {
       
        let hubPage = hubView
         
         hubPage.pressSidebarButton()
        
        let exists = hubPage.carDataViewExists(timeout: 3)
        
        XCTAssertTrue(exists, "The carDataView should exist")
    }

}
