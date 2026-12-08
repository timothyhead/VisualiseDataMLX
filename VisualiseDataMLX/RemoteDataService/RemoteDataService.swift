//
//  RemoteDataService.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 01/12/2026.
//

import Foundation


struct RemoteDataService: DataFetching {
    
    private let session: URLSession
    private let endpoint: URL
    
    init(session: URLSession = .shared, endpoint: URL) {
        self.session = session
        self.endpoint = endpoint
    }
    
    func fetchChartData() async throws -> [CarData] {
        
        
        let (data, response) = try await session.data(from: endpoint)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        // data transfer object
        let dtos = try JSONDecoder().decode([CarData].self, from: data)
        return dtos.map { CarData(milesperGallon: $0.milesperGallon, horsepower: $0.horsepower) }
    }
}
