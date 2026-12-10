//
//  DomainModelTests.swift
//  VisualiseDataMLXTests
//
//  Created by Timothy Head on 26/11/2026.
//

import Testing
@testable import VisualiseDataMLX
import Foundation


@MainActor
struct DomainModelTests {
    
    @Test func rawDataExists() async throws {
        
        // given
        
        let expected = [CarData(milesperGallon: 68, horsepower: 31)]
        let sut = DomainModel.make {
            DomainModelModifier.rawDate(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.rawData == expected, "The rawData property should be \(expected)")
        
    }

    @Test func chartTestDateExists() async throws {
        
        // given
        
        let expected: [ChartDataModel] = [ChartDataModel(x: 7.8, y: 4.3)]
        let sut = DomainModel.make {
            DomainModelModifier.chartTestData(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.chartCarLine == expected, "The chartData property should be \(expected)")
        
    }
    @Test func chartTrainDateExists() async throws {
        
        // given
        
        let expected: [ChartDataModel] = [ChartDataModel(x: 7.8, y: 4.3)]
        let sut = DomainModel.make {
            DomainModelModifier.chartTrainData(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.chartTrainData == expected, "The chartData property should be \(expected)")
        
    }
    @Test func lossErrorExists() async throws {
        
        // given
        
        let expected: [LossErrorModel] = [LossErrorModel(step: 5, error: 12.4)]
        let sut = DomainModel.make {
            DomainModelModifier.lossError(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.lossError == expected, "The lossError array should be \(expected)")
        
    }
    @Test func stepExists() async throws {
        
        // given
        
        let expected: Int = 67
        let sut = DomainModel.make {
            DomainModelModifier.step(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.step == expected, "The step should be \(expected)")
        
    }
    
    @Test("The error propery is updated with the right value when mlxError property observer is updated")
    func lossErrorUpdatesErrorPropertyCorrectlyWithMLXError() async throws {
        
        // given
        
        var sut = DomainModel()
        let error: Float = 9.1
        let step: Int = 56
        let expected: LossErrorModel = LossErrorModel(step: step, error: error)
        
        // when
        
        sut.mlxError = error
        
        // then
        
        let lossError: LossErrorModel = try #require(sut.lossError.first)
        
        #expect(lossError.error == expected.error, "The error should be \(expected.error)")
        
    }
    @Test("The step propery is updated with the right value when mlxError property observer is updated")
    func lossErrorUpdatesStepPropertyCorrectlyWithMLXError() async throws {
        
        // given
        
        var sut = DomainModel()
        let error: Float = 10.3
        // The step is initialised with one. The step is incremented by one in the
        // mlx property observer. ∴ the first update vaule of the step is two
        let step: Int = 1
        let expected: LossErrorModel = LossErrorModel(step: step, error: error)
        
        // when
        
        sut.mlxError = error
        
        // then
        
        let lossError: LossErrorModel = try #require(sut.lossError.first)
        
        #expect(lossError.step == expected.step, "The step should be \(expected.step)")
        
    }
    @Test func currentViewExists() async throws {
        
        // given
        
        let expected: ModelViews = .carDataView
        let sut = DomainModel.make {
            DomainModelModifier.currentView(expected)
        }
        
        // when
        
        // then
        
        #expect(sut.currentView == expected, "The currentView property should be \(expected)")
        
    }

}
