//
//  StepListView.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import SwiftUI

struct StepListView: View {
    let steps : [Step]
//    let steps: [Step] = [
//        Step(count: 8200, date: Date()),                            // Today
//        Step(count: 9000, date: Date().addingTimeInterval(-86400)), // Yesterday
//        Step(count: 8500, date: Date().addingTimeInterval(-86400 * 2)),
//        Step(count: 4690, date: Date().addingTimeInterval(-86400 * 3)),
//        Step(count: 5500, date: Date().addingTimeInterval(-86400 * 4)),
//        Step(count: 6700, date: Date().addingTimeInterval(-86400 * 5))
//    ]
    
    var body: some View {
        List(steps) {
            step in
            HStack {
                Circle()
                    .frame(width: 10, height: 10)
                    .foregroundStyle(isUnder8000(steps.count) ? .red : .green)
                Text("\(step.count)")
                Spacer()
                Text(step.date.formatted(date: .abbreviated, time: .omitted))
            }
        }.listStyle(.plain)
    }
}

