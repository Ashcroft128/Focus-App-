//
//  File.swift
//  Focus App
//
//  Created by user on 13.04.2026.
//

import Foundation
import SwiftData
internal import Combine

@Model
class FullCycle {
    var id: UUID
    var date: Date
    var currentWorkTime: TimeInterval
    var currentBreakTime: TimeInterval
    var workQuantity: Int
    var breakQuantity: Int
    var isWorkNow: Bool
    var isBreakNow: Bool
    init(
        id: UUID = UUID(),
        date: Date = Date(),
        currentWorkTime: TimeInterval = 0,
        currentBreakTime: TimeInterval = 0,
        workQuantity: Int = 0,
        breakQuantity: Int = 0,
        isWorkNow: Bool = true,
        isBreakNow: Bool = false
    ) {
        self.id = id
        self.date = date
        self.currentWorkTime = currentWorkTime
        self.currentBreakTime = currentBreakTime
        self.workQuantity = workQuantity
        self.breakQuantity = breakQuantity
        self.isWorkNow = isWorkNow
        self.isBreakNow = isBreakNow
    }
}

