import SwiftUI

struct AppearanceSettingsPane: View {
    @Environment(AppModel.self) private var model
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        @Bindable var settings = model.settings
        Form {
            Section {
                Picker("Theme", selection: $settings.appearance) {
                    ForEach(AppAppearance.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
            } footer: {
                FormFooter("System follows your Mac's Light or Dark setting. The menu-bar icon always matches the menu bar.")
            }

            Section {
                if VisualStyle.supportsLiquidGlass {
                    Picker("Liquid Glass", selection: $settings.visualStyle) {
                        Text("Regular").tag(VisualStyle.glass)
                        Text("Clear").tag(VisualStyle.clear)
                        Text("Off").tag(VisualStyle.standard)
                    }
                    .pickerStyle(.segmented)
                    .disabled(settings.frostedGlass || reduceTransparency)
                }
                Toggle("Frosted Glass", isOn: $settings.frostedGlass)
                    .toggleStyle(.switch)
                    .disabled(reduceTransparency)
            } footer: {
                if reduceTransparency {
                    FormFooter("Reduce Transparency is on. MacMelody uses solid backgrounds.")
                } else if !VisualStyle.supportsLiquidGlass {
                    FormFooter("Liquid Glass requires macOS 26 or later. Turn on Frosted Glass for a blurred background.")
                } else if settings.frostedGlass {
                    FormFooter("Turn off Frosted Glass to restore your previous selection.")
                } else {
                    FormFooter("Regular and Clear use Apple’s Liquid Glass. Off uses solid backgrounds.")
                }
            }
        }
        .settingsPaneStyle()
    }
}
