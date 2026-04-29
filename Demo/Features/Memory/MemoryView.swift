import SwiftUI

struct Card: Identifiable {
    let id = UUID()
    let content: String
    var isFlipped = false
    var isMatched = false
}

struct MemoryView: View {
    @State private var cards: [Card] = []
    @State private var flippedCards: [Int] = []
    @State private var matchedPairs = 0
    @State private var isGameCompleted = false

    let cardContents = ["A", "B", "C", "D", "E", "F", "G", "H"]

    var body: some View {
        VStack {
            Text("Memory Challenge")
                .font(.largeTitle)
                .padding()

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                ForEach(cards.indices, id: \.self) { index in
                    CardView(card: $cards[index], index: index, onTap: flipCard)
                }
            }
            .padding()

            if isGameCompleted {
                Text("Completed! Great job busting your memory.")
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding()
                Button("New Game") {
                    startNewGame()
                }
                .buttonStyle(.borderedProminent)
            }

            Spacer()
        }
        .onAppear {
            startNewGame()
        }
    }

    private func startNewGame() {
        let shuffledContents = (cardContents + cardContents).shuffled()
        cards = shuffledContents.map { Card(content: $0) }
        flippedCards = []
        matchedPairs = 0
        isGameCompleted = false
    }

    private func flipCard(at index: Int) {
        guard !cards[index].isFlipped, !cards[index].isMatched, flippedCards.count < 2 else { return }

        cards[index].isFlipped = true
        flippedCards.append(index)

        if flippedCards.count == 2 {
            let first = flippedCards[0]
            let second = flippedCards[1]

            if cards[first].content == cards[second].content {
                cards[first].isMatched = true
                cards[second].isMatched = true
                matchedPairs += 1
                if matchedPairs == cardContents.count {
                    isGameCompleted = true
                }
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    cards[first].isFlipped = false
                    cards[second].isFlipped = false
                }
            }
            flippedCards = []
        }
    }
}

struct CardView: View {
    @Binding var card: Card
    let index: Int
    let onTap: (Int) -> Void

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(card.isMatched ? Color.green.opacity(0.5) : Color.blue.opacity(0.5))
                .frame(height: 80)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white, lineWidth: 2)
                )

            if card.isFlipped || card.isMatched {
                Text(card.content)
                    .font(.largeTitle)
                    .foregroundColor(.white)
            } else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.gray)
            }
        }
        .onTapGesture {
            onTap(index)
        }
    }
}

struct MemoryView_Previews: PreviewProvider {
    static var previews: some View {
        MemoryView()
    }
}