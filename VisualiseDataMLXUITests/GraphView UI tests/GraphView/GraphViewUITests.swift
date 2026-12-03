//
//  GraphViewUITests.swift
//  VisualiseDataMLXUITests
//
//  Created by Timothy Head on 26/11/2026.
//

import XCTest

final class GraphViewUITests : XCTestCase {

    let app = XCUIApplication()
    
    var graphView: GraphViewPageObject {
        return GraphViewPageObject(app: app)
    }
    
    override func setUpWithError() throws {
    
continueAfterFailure = false

        app.launchArguments.append(Constants.UITests.launchArs)
        app.launch()

    }

    override func tearDownWithError() throws {
        
    }
     

    func testTrainButtonExistsTrue() throws {
   
        let graphPage = graphView
        
        let exists = graphPage.trainButtonElementExists(timeout: 3)
        
        XCTAssertTrue(exists, "The train button should exist")
        
    }
    func testScatterGraphExists() {
        
        let graphPage = graphView
        
        let exists = graphPage.scatterGraphExists(timeout: 3)
        
        XCTAssertTrue(exists, "The scatter graph should exist")
        
        
    }
    func testTrainButtonUpdatesChart() {
    
        
        let graphPage = graphView
        
       var exists =  graphPage.pointExists(timeout: 3)
        
        XCTAssertFalse(exists, "The point should not exist")
        
        graphPage.pressTrainButton()
        
        exists = graphPage.pointExists(timeout: 3)
        
        XCTAssertTrue(exists, "The point should exist")
  
    }
    func testErrorGraphExists() {
        
        let graphPage = graphView
        
        let exists = graphPage.errorGraphElementExists(timeout: 3)
        
        XCTAssertTrue(exists, "The error graph should exist")
        
    }
    
    func testTrainButtonUpdatesErrorChart() {
        
        let graphPage = graphView
        
        var exists = graphPage.lossPointExists(timeout: 3)
        
        XCTAssertFalse(exists, "The loss point should not exist")
        
        graphPage.pressTrainButton()
        
        exists = graphPage.lossPointExists(timeout: 3)
        
        XCTAssertTrue(exists, "The loss point should exist")
        
        
        
        
    }
}
