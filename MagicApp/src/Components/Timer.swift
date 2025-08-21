//
//  Timer.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 10/06/25.
//

import SwiftUI

struct TimerView: View {
    
    let totalSeconds: Int
    
    @State private var isRunning = false
    @State private var secondsRemaining = 0
    @State private var startDate: Date?
    
    private let timer = Timer
        .publish(every: 1, on: .main, in: .common)
        .autoconnect()
    
    var body: some View {
        
        VStack {
            Text("⏳ \(formatTime(secondsRemaining)) ⏳")
                .font(.title)
                .foregroundStyle(.white)
                .onReceive(timer) { time in
                    guard isRunning, let startDate = startDate else { return }
                    let elapsed = Int(Date().timeIntervalSince(startDate))
                    let remaining = max(totalSeconds - elapsed, 0)
                    secondsRemaining = remaining
                    
                    if remaining == 0 {
                        isRunning = false
                        self.startDate = nil
                    }
                    
                }
            
            HStack {
                
                Button( "Start" ) {
                    startTime()
                }
                .font(.title2)
                .padding()
                .disabled(isRunning)
                .background(isRunning ? Color.red : Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)

            }
        }
        .onAppear {
            startTime()
        }
    }
    
    private func formatTime(_ totalSeconds: Int) -> String {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private func startTime () {
        startDate = Date()
        secondsRemaining = totalSeconds
        isRunning = true
    }
}

#Preview {
    TimerView(totalSeconds: 59)
}
