import SwiftUI

struct MenuBarSettingsPane: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var settings = model.settings
        Form {
            Section {
                Toggle(isOn: $settings.showBatteryInMenuBar) {
                    Text("Show battery percentage")
                }
                .toggleStyle(.switch)
                Picker("Battery display", selection: $settings.showSeparateBatteryLevels) {
                    Text("Lowest level").tag(false)
                    Text("Left and right").tag(true)
                }
                .disabled(!settings.showBatteryInMenuBar)
            }
        }
        .settingsPaneStyle()
    }
}
