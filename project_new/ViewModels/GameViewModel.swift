//
//  GameViewModel.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-17.
//
import Foundation
import Observation

@Observable
final class GameViewModel {

    // MARK: - Game State
    var cells: [Cell] = []
    var selectedCells: [Int] = []

    var remainingTime: Int
    var hasWon = false
    var hasLost = false

    private var timer: Timer?
    private let difficulty: Difficulty

    // MARK: - Init
    init(difficulty: Difficulty) {
        self.difficulty = difficulty
        self.remainingTime = difficulty.timeLimit
        startGame()
        startTimer()
    }

    // MARK: - Game Setup
    private func startGame() {
        let pairCount = difficulty.cellCount / 2
        let colors = Array(GameColor.allCases.prefix(pairCount))
        let shuffled = (colors + colors).shuffled()

        cells = shuffled.enumerated().map { index, color in
            Cell(id: index, color: color)
        }
    }

    // MARK: - Timer
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            self.remainingTime -= 1

            if self.remainingTime <= 0 {
                self.hasLost = true
                self.timer?.invalidate()
            }
        }
    }

    // MARK: - User Interaction
    func tapCell(_ id: Int) {

        if hasWon || hasLost { return }
        if cells[id].isMatched || cells[id].isRevealed { return }

        cells[id].isRevealed = true
        selectedCells.append(id)

        if selectedCells.count == 2 {
            checkMatch()
        }
    }

    // MARK: - Match Logic
    private func checkMatch() {
        let a = selectedCells[0]
        let b = selectedCells[1]

        if cells[a].color == cells[b].color {
            cells[a].isMatched = true
            cells[b].isMatched = true
            selectedCells.removeAll()
            checkWin()
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.cells[a].isRevealed = false
                self.cells[b].isRevealed = false
                self.selectedCells.removeAll()
            }
        }
    }

    // MARK: - Win Condition
    private func checkWin() {
        if cells.allSatisfy({ $0.isMatched }) {
            hasWon = true
            timer?.invalidate()
        }
    }
}

