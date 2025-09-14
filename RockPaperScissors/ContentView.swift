//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Lokesh Pudari on 13/09/25.
//

import SwiftUI

struct ContentView: View {
    var moves = ["Rock", "Paper", "Scissors"]
    @State private var userChoice = ""
    @State private var appMove = ""
    @State private var resultString = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack(spacing: 30){
                Text("App move: \(appMove)")
                    .font(.title.bold())
                    .padding()
                ForEach(moves, id: \.self) { move in
                    Button(move) {
                        print("\(move) tapped")
                        btnTapped(move)
                    }
                    .frame(width: 300, height: 50)
                    .font(.largeTitle)
                    .foregroundStyle(.black)
                    .background(.regularMaterial)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                }
                Text(resultString)
                    .font(.title.bold())
                    .padding()
            }
        }
    }
    func appChoice() -> String {
        return moves[Int.random(in: 0..<moves.count)]
    }
    
    func btnTapped(_ move: String) {
        userChoice = move
        appMove = appChoice()
        print(appMove)
        switch (userChoice, appMove) {
        case ("Rock", "Paper"):
            resultString = "You lost!"
        case ("Paper", "Rock"):
            resultString = "You WON!"
        case ("Rock", "Scissors"):
            resultString = "You WON!"
        case ("Scissors", "Rock"):
            resultString = "You lost!"
        case ("Paper", "Scissors"):
            resultString = "You lost!"
        case ("Scissors", "Paper"):
            resultString = "You WON!"
        case ("Scissors", "Scissors"):
            resultString = "it's a tie, try again"
        case ("Paper", "Paper"):
            resultString = "it's a tie, try again"
        case ("Rock", "Rock"):
            resultString = "it's a tie, try again"
        default:
            resultString = "try again"
        }
    }
}

#Preview {
    ContentView()
}
