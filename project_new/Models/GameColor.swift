//
//  GameColor.swift
//  project_new
//
//  Created by cobsccomp242p-025 on 2026-01-17.
//
import SwiftUI
import SwiftUI

enum GameColor: CaseIterable, Equatable {
    case red, green, blue, yellow, purple, black, pink, cyan

    var uiColor: Color {
        switch self {
        case .red: return .red
        case .green: return .green
        case .blue: return .blue
        case .yellow: return .yellow
        case .purple: return .purple
        case .black: return .black
        case .pink: return .pink
        case .cyan: return .cyan
        }
    }
}



