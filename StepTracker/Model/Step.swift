//
//  step.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//
import Foundation

struct Step : Identifiable {
    var id: UUID = UUID()
    let count: Int
    let date : Date
    
    // Static sample data
        static let sampleData: [Step] = [
            Step(count: 1200, date: Date()),
            Step(count: 800,  date: Date().addingTimeInterval(-86400)),
            Step(count: 1500, date: Date().addingTimeInterval(-86400 * 2))
        ]
}

