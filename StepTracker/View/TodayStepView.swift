//
//  TodayStepView.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import SwiftUI

struct TodayStepView: View {
   let step: Step
    
//    let step: [Step] = [
//        Step(count: 8200, date: Date()),                            // Today
//        Step(count: 9000, date: Date().addingTimeInterval(-86400)), // Yesterday
//        Step(count: 8500, date: Date().addingTimeInterval(-86400 * 2)),
//        Step(count: 4690, date: Date().addingTimeInterval(-86400 * 3)),
//        Step(count: 5500, date: Date().addingTimeInterval(-86400 * 4)),
//        Step(count: 6700, date: Date().addingTimeInterval(-86400 * 5))
//    ]
    
    var body: some View {
        VStack {
            Text("\(step.count)")
                .font(.system(size: 15, weight: .bold))
        }.frame(maxWidth: .infinity,maxHeight: 150)
            .background(.orange)
            .clipShape(RoundedRectangle(cornerRadius: 16,style: .continuous))
            .overlay(alignment: .topLeading)
         {
            HStack{
                Image(systemName: "Flame")
                    .foregroundStyle(.red)
                Text("Steps")
                    .foregroundColor(.white)
            }.padding()
         }.overlay(alignment: .bottomTrailing)
        {
            Text(step.date.formatted(date: .abbreviated, time: .omitted))
                .font(.caption)
                .padding()
        }
    }
}


