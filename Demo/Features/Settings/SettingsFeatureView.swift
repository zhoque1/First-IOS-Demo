import SwiftUI

/// Feature wrapper for Settings
struct SettingsFeatureView: View {
    var body: some View { SettingsView() }
}

struct SettingsFeatureView_Previews: PreviewProvider {
    static var previews: some View { SettingsFeatureView().environmentObject(Habits()) }
}
