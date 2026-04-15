import SwiftUI

/// Feature wrapper for the Habits list (ContentView)
struct HabitsListView: View {
    var body: some View { ContentView() }
}

struct HabitsListView_Previews: PreviewProvider {
    static var previews: some View { HabitsListView().environmentObject(Habits()) }
}
