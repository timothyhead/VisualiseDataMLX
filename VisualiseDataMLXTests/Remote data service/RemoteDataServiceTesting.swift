//
//  RemoteDataService.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 01/12/2026.
//

import Testing
import Foundation
@testable import VisualiseDataMLX

struct RemoteDataServiceTesting {
    
    @Suite("RomoteDateService Tests", .serialized)
    struct  RemoteDataServiceTests {
        
        private let testURL = URL(string: "https://example.com")!
        
        // Helper to build an ephemeral URLSession wired to MockURLProtocol
        private func makeMockSession() -> URLSession {
            let config = URLSessionConfiguration.ephemeral
            config.protocolClasses =  [MockURLProtocol.self]
            return URLSession(configuration: config)
        }
        
        @Test("Successfully decodes valid JSON into CarData array")
        func fetchSuccess() async throws {
            
            // given
            
            let expectedMilesPerGallon: Float = 45
            
            let json = """
[
            { "Miles_per_Gallon" : \(expectedMilesPerGallon), "Horsepower" : 53 },
             { "Miles_per_Gallon" : 125, "Horsepower" : 21 }

]
""".data(using: .utf8)!
            
            MockURLProtocol.requestHandler = { request in
                let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
                return (response, json)
                
            }
            
            // when
            
            let service = await RemoteDataService(session: makeMockSession(), endpoint: testURL)
            let models = try await service.fetchChartData()
            
            // then
            
            #expect(models.count == 2, "There should be 2 models")
            #expect(models[0].milesperGallon == expectedMilesPerGallon, "The miles per gallon should be \(expectedMilesPerGallon)")
            
            
        }
        @Test("Throws badServerResponse on HTTP 500 error")
        func fetchServerError() async throws {
            
            // given
            
            MockURLProtocol.requestHandler =  { request in
                
                let response = HTTPURLResponse(url: request.url!, statusCode: 500, httpVersion: nil, headerFields: nil)!
                return (response, Data())
            }
            
            let service = await RemoteDataService(session: makeMockSession(), endpoint: testURL)
            
            // when
            
            // then
            
            await #expect(throws: URLError.self) {
                try await service.fetchChartData()
            }
        }
        
        @Test("Throws decoding error on malformed JSON")
        func fetchMalformedJson() async throws {
            
            // given
            
            let badJson = "{ invalid json }".data(using: .utf8)!
            
            MockURLProtocol.requestHandler = { request in
                let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
                return (response, badJson)
            }
            
            let service = await RemoteDataService(session: makeMockSession(), endpoint: testURL)
            
            // when
            
            // then
            
            await #expect(throws: DecodingError.self) {
                try await service.fetchChartData()
            }
            
        }
    }
        
        
        
        final class MockURLProtocol: URLProtocol {
            
            nonisolated(unsafe) static var requestHandler: ((URLRequest) throws -> (HTTPURLResponse, Data))?
            
            override class func canInit(with request: URLRequest) -> Bool {
                true
            }
            
            override class func canonicalRequest(for request: URLRequest) -> URLRequest {
                request
            }
            
            override func startLoading() {
                guard let handler = MockURLProtocol.requestHandler else {
                    fatalError("The request handler was not set before running the test")
                }
                
                do {
                    let (response, data) = try handler(request)
                    client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
                    client?.urlProtocol(self, didLoad: data)
                    client?.urlProtocolDidFinishLoading(self)
                }
                catch {
                    client?.urlProtocol(self, didFailWithError: error)
                }
            }
            
            override func stopLoading() {}
            
        }
    

}

