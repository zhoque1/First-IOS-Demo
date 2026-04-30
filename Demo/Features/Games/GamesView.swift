import SwiftUI

struct GamesView: View {
    @StateObject private var gameManager = GameManager()
    
    var body: some View {
        ZStack {
            if gameManager.isGameActive, let level = gameManager.selectedLevel {
                MemoryView(gameLevel: level, gameManager: gameManager)
            } else {
                LevelSelectView(gameManager: gameManager)
            }
        }
    }
}

struct GamesView_Previews: PreviewProvider {
    static var previews: some View {
        GamesView()
    }
}
