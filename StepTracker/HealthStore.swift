//
//  HealthStore.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import Foundation
import HealthKit
import Observation

enum HealthError : Error {
    case healthDataNotAvailable
}

@Observable
class HealthStore {
    
    var steps :[Step] = []
    var healthStore: HKHealthStore?
    var lastError: Error?
    
    init() {
        if HKHealthStore.isHealthDataAvailable() {
            healthStore = HKHealthStore()
        } else
        {
            lastError = HealthError.healthDataNotAvailable
        }
    }
    
    func calculateSteps () async throws {
        guard  let healthStore = self.healthStore else {
            return
        }
        
        let calendar = Calendar(identifier: .gregorian)
        let startDate = calendar.date(byAdding: .day, value: -7, to:Date() )
        let endDate = Date()
        
        let stepType = HKQuantityType(.stepCount)
        let everyDay = DateComponents(day: 1)
        let thisWeek = HKQuery.predicateForSamples(withStart: startDate, end: endDate )
        let stepThisWeek = HKSamplePredicate.quantitySample(type: stepType,predicate: thisWeek)
        
        let sumOfStepsQuery = HKStatisticsCollectionQueryDescriptor(predicate: stepThisWeek, options: .cumulativeSum, anchorDate: endDate, intervalComponents: everyDay)
        
        let stepCount = try await sumOfStepsQuery.result(for: healthStore)
        guard let startDate = startDate else {
            return
        }
        stepCount.enumerateStatistics(from: startDate, to: endDate)
        {
            statistics, stop in
            let count = statistics.sumQuantity()?.doubleValue(for: .count())
            let step = Step(count: Int(count ?? 0), date: statistics.startDate)
            if step.count > 0 {
//                add the steps into the collection
                self.steps.append(step)
            }
            
            
        }
        
        
    }
    
    func requestAuthorisation () async {
        guard let stepType = HKQuantityType.quantityType(forIdentifier: HKQuantityTypeIdentifier.stepCount)
        else {
            return
        }
        do {
            try await healthStore?.requestAuthorization(toShare: [] , read: [stepType] )}
        catch {
            lastError = error }
    }
}
