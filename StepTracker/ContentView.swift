//
//  ContentView.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import SwiftUI
import SwiftData

enum DisplayType: Int, Identifiable,CaseIterable {
    case list
    case chart
    
    var id: Int {
        rawValue
    }
}
extension DisplayType {
    var icon : String {
        switch self {
            case .list:
            return "list.bullet"
            case .chart:
            return "chart.bar"
        }
    }
}

struct ContentView: View {
    @State private var healthStore = HealthStore()
    @State private var displayType : DisplayType = .list
    
    private var steps : [Step]
    {
        healthStore.steps.sorted {
            lhs, rhs in lhs.date > rhs.date
          }
    }
    
    var body: some View {
        VStack {
            if let step = steps.first {
                TodayStepView(step: step)
//                TodayStepView()
            }
            
            Picker ("Selection", selection: $displayType)
            {
                ForEach(DisplayType.allCases) {
                    displayType in Image (systemName: displayType.icon).tag(displayType)
                  }
            }.pickerStyle(.segmented)
            
            switch displayType {
            case .list:
//                StepListView()
                StepListView(steps: Array(steps.dropFirst()))
            case .chart:
//                StepsChartView()
                StepsChartView(steps: steps)
            }
        }
           .task {
                await healthStore.requestAuthorisation()
                do
                {
                  try  await healthStore.calculateSteps()
                } catch {
                    print(error)
                }
            }
        .padding()
            .navigationTitle("Step Tracker")
       
    }
}

#Preview {
    ContentView()
       
}
