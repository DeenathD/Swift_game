//
//  LandingView.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-17.
//
import SwiftUI

struct LandingView: View {

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Text("Memory Match")
                    .font(.largeTitle)
                    .bold()

                ForEach(Difficulty.allCases) { difficulty in
                    NavigationLink(difficulty.rawValue.capitalized) {
                        GameView(difficulty: difficulty)
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .padding()
        }
    }
}

