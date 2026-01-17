//
//  ContentView.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-10.
//

import SwiftUI

// MARK: - Model
enum DieColor: CaseIterable, Equatable {
    case red, green, blue

    var color: Color {
        switch self {
        case .red: return .red
        case .green: return .green
        case .blue: return .blue
        }
    }
}

struct Cell: Identifiable, Equatable {
    let id: Int // 0..8
    var color: DieColor

    var row: Int { id / 3 }
    var col: Int { id % 3 }
}

// MARK: - ViewModel
@Observable
final class GameState {
    var grid: [Cell]
    var score: Int = 0
    var selected: [Int] = [] // store selected cell ids (max 2)

    init() {
        // Initialize a 3x3 grid with random colors
        self.grid = (0..<9).map { idx in
            Cell(id: idx, color: DieColor.allCases.randomElement()!)
        }
    }

    func isAdjacent(_ a: Int, _ b: Int) -> Bool {
        let r1 = a / 3, c1 = a % 3
        let r2 = b / 3, c2 = b % 3
        // 4-neighborhood adjacency (up, down, left, right)
        return (abs(r1 - r2) + abs(c1 - c2)) == 1
    }

    func tap(cell id: Int) {
        // If already selected, deselect it
        if let idx = selected.firstIndex(of: id) {
            selected.remove(at: idx)
            return
        }

        // Add selection up to 2
        if selected.count < 2 {
            selected.append(id)
        }

        // If two selected, evaluate
        if selected.count == 2 {
            evaluateSelection()
        }
    }

    private func evaluateSelection() {
        guard selected.count == 2 else { return }
        let a = selected[0]
        let b = selected[1]

        // Must be adjacent
        guard isAdjacent(a, b) else {
            // Not adjacent: clear without scoring
            selected.removeAll()
            return
        }

        let colorA = grid[a].color
        let colorB = grid[b].color

        if colorA == colorB {
            // Correct match: +1 and randomize both dice colors
            score += 1
            grid[a].color = DieColor.allCases.randomElement()!
            grid[b].color = DieColor.allCases.randomElement()!
        } else {
            // Wrong match: -1
            score -= 1
        }

        // Clear selection after evaluation
        selected.removeAll()
    }

    func isSelected(_ id: Int) -> Bool {
        selected.contains(id)
    }
}

// MARK: - View
struct ContentView: View {
    @State private var game = GameState()

    var body: some View {
        VStack(spacing: 16) {
            Text("Dice Match")
                .font(.largeTitle).bold()

            Text("Score: \(game.score)")
                .font(.title2)

            gridView

            Button("Reset Game") {
                game = GameState()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
        }
        .padding()
    }

    private var gridView: some View {
        VStack(spacing: 8) {
            ForEach(0..<3, id: \.self) { r in
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { c in
                        let id = r * 3 + c
                        dieView(for: id)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func dieView(for id: Int) -> some View {
        let cell = game.grid[id]
        let isSel = game.isSelected(id)
        RoundedRectangle(cornerRadius: 8)
            .fill(cell.color.color.gradient)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSel ? Color.yellow : Color.black.opacity(0.2), lineWidth: isSel ? 4 : 1)
            )
            .aspectRatio(1, contentMode: .fit)
            .onTapGesture {
                game.tap(cell: id)
            }
            .overlay(
                Text("\(cell.row+1),\(cell.col+1)")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(4), alignment: .bottomTrailing
            )
            .accessibilityLabel("Die at row \(cell.row+1) column \(cell.col+1)")
            .accessibilityValue(isSel ? "Selected" : "Not selected")
    }
}

#Preview {
    ContentView()
}
