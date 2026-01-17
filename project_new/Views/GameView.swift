
import SwiftUI

struct GameView: View {

    @State private var game: GameViewModel
    let difficulty: Difficulty

    init(difficulty: Difficulty) {
        self.difficulty = difficulty
        _game = State(initialValue: GameViewModel(difficulty: difficulty))
    }

    var columns: [GridItem] {
        Array(repeating: GridItem(.fixed(70)), count: difficulty.columns)
    }

    var body: some View {
        VStack(spacing: 16) {

            Text("Time Left: \(game.remainingTime)s")
                .font(.title2)

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(game.cells) { cell in
                    CellView(cell: cell)
                        .onTapGesture {
                            game.tapCell(cell.id)
                        }
                }
            }

            if game.hasWon {
                Text("🎉 You Win!")
                    .font(.title)
                    .foregroundColor(.green)
            }

            if game.hasLost {
                Text("⏰ Time's Up!")
                    .font(.title)
                    .foregroundColor(.red)
            }
        }
        .padding()
    }
}
