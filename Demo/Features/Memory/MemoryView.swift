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
    @State private var startTime: Date?
    @State private var score: Int = 0
    let gameLevel: GameLevel
    @ObservedObject var gameManager: GameManager

    let cardContentsLetters = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]
    let cardContentsEmojis = ["😀", "😂", "😍", "🤔", "😎", "🎉", "🚀", "⭐", "🎮", "🍕", "🎵", "🌈", "🏆", "🎨", "🔥", "💡"]

    var body: some View {
        VStack {
            HStack {
                Button(action: {
                    gameManager.endGame()
                }) {
                    Text("Back")
                }
                Spacer()
                Text(gameLevel.name)
                    .font(.headline)
                Spacer()
                Text("Pairs: \(matchedPairs)")
                    .font(.caption)
            }
            .padding()

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                ForEach(cards.indices, id: \.self) { index in
                    CardView(card: $cards[index], index: index, onTap: flipCard)
                }
            }
            .padding()

            if isGameCompleted {
                VStack(spacing: 12) {
                    Text("Completed!")
                        .font(.headline)
                        .foregroundColor(.green)
                    Text("Great job busting your memory.")
                        .font(.body)
                    Text("Score: \(score)")
                        .font(.title2)
                    Button("Play Again") {
                        startNewGame()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }

            Spacer()
        }
        .onAppear {
            startNewGame()
        }
    }

    private func startNewGame() {
        let pairCount = gameLevel.difficulty
        let cardContents = gameLevel.cardType == .letters
            ? cardContentsLetters.shuffled().prefix(pairCount).map { String($0) }
            : cardContentsEmojis.shuffled().prefix(pairCount).map { String($0) }
        
        let shuffledContents = (Array(cardContents) + Array(cardContents)).shuffled()
        cards = shuffledContents.map { Card(content: $0) }
        flippedCards = []
        matchedPairs = 0
        isGameCompleted = false
        startTime = Date()
        score = 0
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
                if matchedPairs == (gameLevel.difficulty) {
                    isGameCompleted = true
                    score = calculateTotalScore()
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

    private func calculateTotalScore() -> Int {
        guard let startTime = startTime else { return 0 }
        let elapsedTime = Date().timeIntervalSince(startTime)
        let baseScore = gameLevel.difficulty * 100  // 100 points per pair
        return max(0, baseScore - Int(elapsedTime))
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
