import SwiftUI

struct LevelSelectView: View {
    @ObservedObject var gameManager: GameManager
    
    var body: some View {
        NavigationView {
            List {
                ForEach(gameManager.levels, id: \.name) { level in
                    Button(action: {
                        gameManager.startGame(level: level)
                    }) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(level.name)
                                .font(.headline)
                            Text(difficultyDescription(level.difficulty))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Select Level")
        }
    }
    
    private func difficultyDescription(_ difficulty: Int) -> String {
        switch difficulty {
        case 1: return "8 pairs (Easy)"
        case 2: return "12 pairs (Medium)"
        case 3: return "16 pairs (Hard)"
        default: return "Unknown"
        }
    }
}

struct LevelSelectView_Previews: PreviewProvider {
    static var previews: some View {
        LevelSelectView(gameManager: GameManager())
    }
}