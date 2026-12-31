import OneBudsCore
import SwiftUI

/// Control Center-style customization pane: configure which modules appear in the menu bar panel,
/// and reorder their orientation/sequence.
struct PanelCustomizationPane: View {
    @Environment(AppModel.self) private var model
    @Environment(DeviceManager.self) private var manager

    var body: some View {
        @Bindable var settings = model.settings
        let modules = settings.panelModuleOrder.filter(manager.supports)
        Form {
            Section {
                Picker("Layout", selection: $settings.panelOrientation) {
                    ForEach(PanelOrientation.allCases) { orientation in
                        Text(orientation.title).tag(orientation)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()

            } header: {
                Text("Layout")
            }

            Section {
                if modules.isEmpty {
                    Text("Connect earbuds with supported controls to customize the panel.")
                        .foregroundStyle(.secondary)
                }
                ForEach(Array(modules.enumerated()), id: \.element.id) { index, module in
                    let isEnabled = settings.isModuleEnabled(module)
                    HStack(spacing: Theme.Spacing.m) {
                        Toggle("", isOn: Binding(
                            get: { isEnabled },
                            set: { _ in settings.toggleModule(module) }
                        ))
                        .labelsHidden()
                        .accessibilityLabel(module.title)

                        Image(systemName: module.symbol)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(isEnabled ? Color.accentColor : Theme.panelCaption)
                            .frame(width: 26, height: 26)
                            .background(
                                RoundedRectangle(cornerRadius: 6, style: .continuous)
                                    .fill(isEnabled ? Color.accentColor.opacity(0.15) : Color.secondary.opacity(0.10))
                            )

                        VStack(alignment: .leading, spacing: 2) {
                            Text(module.title)
                                .font(Theme.panelTitle)
                                .foregroundStyle(Color.primary)
                            Text(module.subtitle)
                                .font(.callout)
                                .foregroundStyle(Theme.panelCaption)
                        }

                        Spacer()

                        // Reorder buttons (Move Up / Move Down)
                        HStack(spacing: 4) {
                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    settings.swapModules(module, modules[index - 1])
                                }
                            } label: {
                                Image(systemName: "chevron.up")
                                    .font(.caption.bold())
                                    .frame(width: 24, height: 24)
                            }
                            .buttonStyle(.borderless)
                            .disabled(index == 0)
                            .help("Move \(module.title) up")
                            .accessibilityLabel("Move \(module.title) up")

                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    settings.swapModules(module, modules[index + 1])
                                }
                            } label: {
                                Image(systemName: "chevron.down")
                                    .font(.caption.bold())
                                    .frame(width: 24, height: 24)
                            }
                            .buttonStyle(.borderless)
                            .disabled(index == modules.count - 1)
                            .help("Move \(module.title) down")
                            .accessibilityLabel("Move \(module.title) down")
                        }
                    }
                    .padding(.vertical, 2)
                }
            } header: {
                HStack {
                    Text("Modules & Order")
                    Spacer()
                    Button("Restore Defaults", action: settings.resetPanelCustomization)
                        .buttonStyle(.borderless)
                        .font(.callout.weight(.medium))
                }
            }
        }
        .settingsPaneStyle()
    }
}
