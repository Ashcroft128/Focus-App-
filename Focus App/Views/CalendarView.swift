//
//  CalendarView.swift
//  Focus App
//
//  Created by user on 15.04.2026.
//

import SwiftUI
import SwiftData

struct CalendarView: View {
    @State private var currentDate = Date()
    //@EnvironmentObject var store: CyclesStore
    @Query private var cycles: [FullCycle]
    
    
    @AppStorage("WorkCycle") var workCycle: TimeInterval = 1500
    @AppStorage("BreakCycle") var breakCycle: TimeInterval = 300
    
    
    
    var currentDateSessions: [FullCycle] {
        cycles.filter {
            Calendar.current.isDate($0.date, inSameDayAs: currentDate)
        }
    }
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.08, blue: 0.08)
                .ignoresSafeArea()
            VStack {
                DatePicker(
                    "",
                    selection: $currentDate,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)
                    .labelsHidden()
                    .colorScheme(.dark)
                    .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                    .tint(Color(red: 0.2, green: 0.2, blue: 0.2))
                
                List {
                    ForEach(Array(currentDateSessions.enumerated()), id: \.element.id) { index, session in
                        VStack(alignment: .leading) {
                            Text("Session " + "\(index + 1)")
                                .font(.system(size: 35))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                            Text("Time started: " + session.date.formatted(date: .omitted, time: .shortened))
                                .font(.system(size: 25))
                                .foregroundStyle(Color.white)
                            Text("Work time: " + timeInterpretation2(time: session.currentWorkTime, cycles: session.workQuantity, whooleCycle: workCycle))
                                .font(.system(size: 25))
                                .foregroundStyle(Color.white)
                            Text("Break time: " + timeInterpretation2(time: session.currentBreakTime, cycles: session.breakQuantity, whooleCycle: breakCycle))
                                .font(.system(size: 25))
                                .foregroundStyle(Color.white)
                        }
                        .background(Color(red: 0.12, green: 0.12, blue: 0.12))
                        .listRowBackground(Color(red: 0.12, green: 0.12, blue: 0.12))
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color(red: 0.08, green: 0.08, blue: 0.08))
            }
        }
    }
}

#Preview {
    CalendarView()
        .modelContainer(for: FullCycle.self)
}
