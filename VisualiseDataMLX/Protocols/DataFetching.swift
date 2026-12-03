//
//  DataFetching.swift
//  VisualiseDataMLX
//
//  Created by Timothy Head on 01/12/2026.
//

import Foundation

protocol DataFetching: Sendable {
    func fetchChartData() async throws -> [CarData]
}
