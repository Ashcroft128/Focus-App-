//
//  Focus_AppApp.swift
//  Focus App
//
//  Created by user on 13.04.2026.
//

import SwiftUI
import SwiftData

@main
struct Focus_AppApp: App {
    
    var body: some Scene {
        WindowGroup {
            FirstView()
        }
        .modelContainer(for: FullCycle.self)
    }
}
