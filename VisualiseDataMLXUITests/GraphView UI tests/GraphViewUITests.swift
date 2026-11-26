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

        app.launch()

    }

    override func tearDownWithError() throws {
        
    }
     

    func testTrainButtonExistsTrue() throws {
   
        let graphPage = graphView
        
        let exists = graphPage.trainButtonElementExists(timeout: 3)
        
        XCTAssertTrue(exists, "The train button should exist")
        
    }

    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
