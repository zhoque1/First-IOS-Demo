import SwiftUI

struct DemoView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "sparkles")
                .font(.largeTitle)
                .foregroundColor(.accentColor)
            Text("Demo Screen")
                .font(.title)
            Text("This is a placeholder demo view.")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct DemoView_Previews: PreviewProvider {
    static var previews: some View {
        DemoView()
    }
}