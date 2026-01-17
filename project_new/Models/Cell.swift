//
//  Cell.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-17.
//
import Foundation

struct Cell: Identifiable {

    let id: Int
    let color: GameColor

    var isRevealed = false
    var isMatched = false
}

