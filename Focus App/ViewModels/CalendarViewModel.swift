//
//  File.swift
//  Focus App
//
//  Created by user on 13.04.2026.
//

import Foundation





func timeInterpretation(time: TimeInterval) -> String {
    let minutes = Int(time) / 60
    let seconds = Int(time) % 60
    return String(format: "%02d.%02d", minutes, seconds)
}

func timeInterpretation2(time: TimeInterval, cycles: Int, whooleCycle: TimeInterval) -> String {
    let whooleTimeSeconds = Int(time) + Int(whooleCycle) * cycles
    if whooleTimeSeconds < 60 {
        return("\(String(whooleTimeSeconds))s")
    }
    else if whooleTimeSeconds >= 60, whooleTimeSeconds < 3600 {
        return("\(String(whooleTimeSeconds / 60))min")
    }
    else {
        let hours = whooleTimeSeconds / 3600
        let mins = (whooleTimeSeconds % 3600) / 60
        return("\(hours)h \(mins)min")
    }
}


