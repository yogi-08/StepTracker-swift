//
//  StepsChartView.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import SwiftUI
import Charts

struct StepsChartView: View {
     let steps : [Step]
//    let steps : [Step] = [
//        Step(count: 8200, date: Date()),                            // Today
//        Step(count: 9000, date: Date().addingTimeInterval(-86400)), // Yesterday
//        Step(count: 8500, date: Date().addingTimeInterval(-86400 * 2)),
//        Step(count: 4690, date: Date().addingTimeInterval(-86400 * 3)),
//        Step(count: 5500, date: Date().addingTimeInterval(-86400 * 4)),
//        Step(count: 6700, date: Date().addingTimeInterval(-86400 * 5))
//    ]
//    
    
    var body: some View {
      Chart {
            ForEach(steps) { step in
                BarMark(x : .value("Date", step.date), y : .value("Count",step.count))
                    .foregroundStyle(isUnder8000(step.count) ? .red: .green )
          }
        }
    }
}
