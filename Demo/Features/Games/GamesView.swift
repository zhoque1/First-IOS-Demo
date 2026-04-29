import SwiftUI

struct GamesView: View {
    var body: some View {
        NavigationView {
            List {
                NavigationLink(destination: MemoryView()) {
                    HStack {
                        Image(systemName: "brain.head.profile")
                            .foregroundColor(.blue)
                        Text("Memory Challenge")
                            .font(.headline)
                        Spacer()
                        Text("Card Matching")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 8)
                }
                // Add more games here in the future
                Text("More games coming soon...")
                    .foregroundColor(.secondary)
                    .italic()
            }
            .navigationTitle("Games")
        }
    }
}

struct GamesView_Previews: PreviewProvider {
    static var previews: some View {
        GamesView()
    }
}