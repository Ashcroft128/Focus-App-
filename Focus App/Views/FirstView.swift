//
//  FirstView.swift
//  Focus App
//
//  Created by user on 15.04.2026.
//

import SwiftUI
import SwiftData

struct FirstView: View {
    var body: some View {
        TabView {
            TimerView()
                .tabItem {
                    Image(systemName: "timer")
                }
            CalendarView()
                .tabItem {
                    Image(systemName: "calendar")
                }
            SettingsView()
                .tabItem {
                    Image(systemName: "gear")
                }
        }
    }
}

#Preview {
    FirstView()
        .modelContainer(for: FullCycle.self)
}
