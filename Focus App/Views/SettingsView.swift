//
//  SettingsView.swift
//  Focus App
//
//  Created by user on 15.04.2026.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    @AppStorage("WorkCycle") var workCycle: TimeInterval = 1500
    @AppStorage("WreakCycle") var breakCycle: TimeInterval = 300
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.08, blue: 0.08)
                .ignoresSafeArea()
            VStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 50)
                        .foregroundStyle(Color(red: 0.2, green: 0.2, blue: 0.2))
                        .frame(width: 420, height: 100)
                    HStack {
                        Text("Work cylcle: \(Int(workCycle / 60))min")
                            .foregroundStyle(Color.white)
                            .font(.system(size: 30))
                            .padding(.leading, 23)
                        Spacer()
                        Button(action: {
                            workCycle += 60
                        }) {
                            ZStack {
                                Circle()
                                    .frame(width: 60)
                                    .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                                Text("+")
                                    .font(.system(size: 50))
                                    .foregroundStyle(Color.white)
                            }
                        }
                        Button(action: {
                            workCycle = max(workCycle - 60, 60)
                        }) {
                            ZStack{
                                Circle()
                                    .frame(width: 60)
                                    .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                                Text("-")
                                    .font(.system(size: 50))
                                    .foregroundStyle(Color.white)
                            }
                        }
                        .padding(.trailing, 30)
                    }
                }
                ZStack {
                    RoundedRectangle(cornerRadius: 50)
                        .foregroundStyle(Color(red: 0.2, green: 0.2, blue: 0.2))
                        .frame(width: 420, height: 100)
                    HStack {
                        Text("Break cylcle: \(Int(breakCycle / 60))min")
                            .foregroundStyle(Color.white)
                            .font(.system(size: 30))
                            .padding(.leading, 23)
                        Spacer()
                        Button(action: {
                            breakCycle += 60
                        }) {
                            ZStack {
                                Circle()
                                    .frame(width: 60)
                                    .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                                Text("+")
                                    .font(.system(size: 50))
                                    .foregroundStyle(Color.white)
                            }
                        }
                        Button(action: {
                            breakCycle = max(breakCycle - 60, 60)
                        }) {
                            ZStack{
                                Circle()
                                    .frame(width: 60)
                                    .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                                Text("-")
                                    .font(.system(size: 50))
                                    .foregroundStyle(Color.white)
                            }
                        }
                        .padding(.trailing, 30)
                    }
                }
                Spacer()
            }
            .padding(.top, 50)
        }
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: FullCycle.self)
}
