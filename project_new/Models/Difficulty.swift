//
//  Difficulty.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-17.
//

import Foundation

enum Difficulty: String, CaseIterable, Identifiable {
    case easy, medium, hard

    var id: String { rawValue }

    // Number of columns
    var columns: Int {
        switch self {
        case .easy: return 3
        case .medium: return 4
        case .hard: return 5
        }
    }

    // Total number of cells
    var cellCount: Int {
        switch self {
        case .easy: return 6
        case .medium: return 16
        case .hard: return 20
        }
    }

    // Time limit in seconds
    var timeLimit: Int {
        switch self {
        case .easy: return 60
        case .medium: return 45
        case .hard: return 30
        }
    }
}
