import SwiftUI

struct CellView: View {

    let cell: Cell

    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(
                cell.isRevealed || cell.isMatched
                ? cell.color.uiColor
                : Color.gray
            )
            .frame(width: 70, height: 70)
    }
}

