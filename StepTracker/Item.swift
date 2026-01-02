//
//  Item.swift
//  StepTracker
//
//  Created by Yogita on 03.12.25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
