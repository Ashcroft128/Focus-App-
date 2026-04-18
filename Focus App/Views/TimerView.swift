//
//  ContentView.swift
//  Focus App
//
//  Created by user on 13.04.2026.
//

import SwiftUI
internal import Combine
import SwiftData

struct TimerView: View {
    @AppStorage("WorkCycle") var workCycle: TimeInterval = 1500
    @AppStorage("BreakCycle") var breakCycle: TimeInterval = 300
    
    
    
    @Environment(\.modelContext) private var context
    @Query private var cycles: [FullCycle]
    
    
    
    @State private var cycle = FullCycle()
    
    
    
    
    @State var timer1IsActive = false
    @State var timer2IsActive = false
    var time1: String {
        timeInterpretation(time: cycle.currentWorkTime)
    }
    var time2: String {
        timeInterpretation(time: cycle.currentBreakTime)
    }
    var progressWork: Double {
        Double(cycle.currentWorkTime) / Double(workCycle)
    }
    var progressBreak: Double {
        Double(cycle.currentBreakTime) / Double(breakCycle)
    }
    let timer1 = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var body: some View {
        ZStack{
            Color(red: 0.08, green: 0.08, blue: 0.08)
                .ignoresSafeArea()
            VStack{
                ZStack {
                    Circle()
                        .trim(from: 0, to: 1)
                        .stroke(Color.gray, lineWidth: 5)
                        .frame(width: 400)
                    Circle()
                        .trim(from: 0, to: progressWork)
                        .stroke(Color.blue, lineWidth: 5)
                        .frame(width: 400)
                        .rotationEffect(.degrees(-90))
                    Circle()
                        .trim(from: 0, to: progressBreak)
                        .stroke(Color.green, lineWidth: 5)
                        .frame(width: 400)
                        .rotationEffect(.degrees(-90))
                    if cycle.isWorkNow {
                        Text(time1.description)
                            .font(.system(size: 80))
                            .foregroundStyle(Color.white)
                    }
                    else if !cycle.isWorkNow {
                        Text(time2.description)
                            .font(.system(size: 80))
                            .foregroundStyle(Color.white)
                    }
                }
                HStack {
                    Button(action:{
                        if cycle.isWorkNow {
                            timer1IsActive.toggle()
                        }
                        else if !cycle.isWorkNow {
                            timer2IsActive.toggle()
                        }
                    }) {
                        ZStack {
                            if !timer1IsActive, !timer2IsActive  {
                                Circle()
                                    .frame(width: 115)
                                    .foregroundStyle(Color(red: 0.2, green: 0.2, blue: 0.2))
                                Text("Go")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 30))
                            }
                            else if timer1IsActive || timer2IsActive {
                                Circle()
                                    .frame(width: 115)
                                    .foregroundStyle(Color.gray)
                                Text("Stop")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 30))
                            }
                        }
                    }
                    Button(action: {
                        print(cycle.currentWorkTime)
                        if cycle.isWorkNow {
                            timer1IsActive = false
                            }
                        else if !cycle.isWorkNow {
                            timer2IsActive = false
                            }
                        if cycle.currentWorkTime > 0 || cycle.workQuantity > 0 {
                            let saved = FullCycle(
                                id: UUID(),
                                date: Date(),
                                currentWorkTime: cycle.currentWorkTime,
                                currentBreakTime: cycle.currentBreakTime,
                                workQuantity: cycle.workQuantity,
                                breakQuantity: cycle.breakQuantity,
                                isWorkNow: cycle.isWorkNow,
                                isBreakNow: cycle.isBreakNow
                            )

                            context.insert(saved)
                            }
                            cycle = FullCycle()
                    }) {
                        ZStack {
                            Circle()
                                .frame(width: 115)
                                .foregroundStyle(Color.gray)
                            Text("End")
                                .foregroundStyle(Color.white)
                                .font(.system(size: 30))
                        }
                    }
                }
                Divider()
                    .frame(width: 400, height: 1)
                    .background(Color.gray)
                if cycle.workQuantity == 0, cycle.currentWorkTime == 0, cycles.isEmpty {
                    Text("Ready?")
                        .font(.system(size: 60))
                        .transition(.opacity)
                        .foregroundStyle(Color.white)
                }
                else if cycle.isWorkNow, timer1IsActive {
                    Text("Work time")
                        .font(.system(size: 60))
                        .transition(.opacity)
                        .foregroundStyle(Color.white)
                }
                else if !cycle.isWorkNow, timer2IsActive  {
                    Text("Break time")
                        .font(.system(size: 60))
                        .transition(.opacity)
                        .foregroundStyle(Color.white)
                }
                else if !timer1IsActive, !timer2IsActive, !cycles.isEmpty {
                    Text("Time for chill")
                        .font(.system(size: 60))
                        .transition(.opacity)
                        .foregroundStyle(Color.white)
                }
                Spacer()
            }
            .padding(.top, 40)
            .onReceive(timer1) { _ in
                if timer1IsActive {
                    cycle.currentWorkTime += 1
                }
                if cycle.isWorkNow, progressWork == 1 {
                    withAnimation{
                        timer1IsActive.toggle()
                        cycle.currentWorkTime = 0
                        cycle.isWorkNow.toggle()
                        cycle.workQuantity += 1
                        timer2IsActive.toggle()
                    }
                }
            }
            .onReceive(timer2){_ in
                if timer2IsActive {
                    cycle.currentBreakTime += 1
                }
                if !cycle.isWorkNow, progressBreak == 1 {
                    withAnimation{
                        timer1IsActive.toggle()
                        cycle.currentBreakTime = 0
                        cycle.isWorkNow.toggle()
                        cycle.breakQuantity += 1
                        timer2IsActive.toggle()
                    }
                }
            }
        }
    }
}

#Preview {
    TimerView()
        .modelContainer(for: FullCycle.self)
}
