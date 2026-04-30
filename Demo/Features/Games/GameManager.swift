import SwiftUI

struct GameLevel {
    let name: String
    let difficulty: Int  // 1 = 8 pairs, 2 = 12 pairs, 3 = 16 pairs
    let cardType: CardType
    
    enum CardType {
        case letters
        case emojis
    }
}

class GameManager: ObservableObject {
    @Published var selectedLevel: GameLevel? = nil
    @Published var isGameActive = false
    
    let levels: [GameLevel] = [
        GameLevel(name: "Level 1: Easy Letters", difficulty: 4, cardType: .letters),
        GameLevel(name: "Level 2: Medium Emojis", difficulty: 8, cardType: .emojis),
        GameLevel(name: "Level 3: Hard Mixed", difficulty: 12, cardType: .emojis)
    ]
    
    func startGame(level: GameLevel) {
        selectedLevel = level
        isGameActive = true
    }
    
    func endGame() {
        isGameActive = false
        selectedLevel = nil
    }
}
