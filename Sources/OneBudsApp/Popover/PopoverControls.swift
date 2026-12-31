import OneBudsCore
import SwiftUI

/// Connected content of the menu bar panel, dynamically rendered according to the user's
/// customized module order, enabled modules, and orientation layout (stacked vs modern tiles).
struct PopoverControls: View {
    @Environment(AppModel.self) private var model
    @Environment(DeviceManager.self) private var manager

    private var activeModules: [PanelModule] {
        model.settings.panelModuleOrder.filter {
            model.settings.isModuleEnabled($0) && manager.supports($0)
                && ($0 != .battery || !(manager.battery?.isEmpty ?? true))
        }
    }

    var body: some View {
        let modules = activeModules
        VStack(spacing: Theme.Spacing.m - 2) {
            if model.settings.panelOrientation == .modernGrid {
                renderModernGridLayout(modules)
            } else {
                ForEach(modules) { renderModule($0) }
            }
        }
    }

    // MARK: - Modern Grid Layout (Control Center Style)

    @ViewBuilder
    private func renderModernGridLayout(_ modules: [PanelModule]) -> some View {
        let compacts = modules.filter(\.isCompactTile)

        // Render full width cards in their order, but group compact tiles together as modern tiles
        ForEach(modules) { module in
            if !module.isCompactTile {
                renderModule(module)
            } else if module == compacts.first {
                // Render all active compact modules together in a 2-column Control Center tile grid
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                    ForEach(compacts) { compactModule in
                        renderCompactTile(compactModule)
                    }
                }
            }
        }
    }

    // MARK: - Module Renderers

    @ViewBuilder
    private func renderModule(_ module: PanelModule) -> some View {
        switch module {
        case .battery:
            batteryCard()
        case .noiseControl:
            noiseControlCard()
        case .gameMode:
            gameModeCard()
        case .equalizer:
            equalizerCard()
        case .inEarDetection:
            inEarDetectionCard()
        }
    }

    private func sectionTitle(_ title: String, symbol: String, capability: Capability) -> some View {
        HStack(spacing: Theme.Spacing.s) {
            Image(systemName: symbol)
                .frame(width: 18)
                .foregroundStyle(Theme.panelCaption)
            SectionHeader(title: title, presentation: manager.presentation(capability))
            Spacer(minLength: 0)
        }
        .font(Theme.panelTitle)
    }

    // MARK: - Battery Card

    @ViewBuilder
    private func batteryCard() -> some View {
        if let battery = manager.battery, !battery.isEmpty {
            Card {
                sectionTitle("Battery", symbol: "battery.100", capability: .battery)
                BatteryRow(battery: battery)
            }
        }
    }

    // MARK: - Noise Control Card

    @ViewBuilder
    private func noiseControlCard() -> some View {
        Card {
            sectionTitle("Noise Control", symbol: "waveform", capability: .noiseControl)
            NoiseModeSelector()
        }
    }

    @ViewBuilder
    private func gameModeCard() -> some View {
        if let id = manager.profile?.opo?.gameModeFeatureID {
            Card {
                Toggle(isOn: Binding(
                    get: { manager.features[id] ?? false },
                    set: { enabled in Task { await manager.setFeature(id, enabled: enabled) } }
                )) {
                    Label {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Game Mode").font(Theme.panelTitle)
                            Text("Ultra-low latency").font(.caption).foregroundStyle(Theme.panelCaption)
                        }
                    } icon: {
                        Image(systemName: "gamecontroller")
                            .font(.title3)
                            .foregroundStyle(manager.features[id] == true ? Color.accentColor : .secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .toggleStyle(.switch)
                .disabled(manager.status(of: .feature(id)) == .pending)
            }
        }
    }

    // MARK: - Equalizer Presets Card

    @ViewBuilder
    private func equalizerCard() -> some View {
        let presets = manager.availablePresets
        if !presets.isEmpty {
            Card {
                HStack {
                    sectionTitle("Equalizer", symbol: "slider.vertical.3", capability: .equalizer)
                    if manager.status(of: .equalizer) == .pending {
                        ProgressView().controlSize(.small)
                    }
                }

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 6) {
                    ForEach(presets) { preset in
                        let isSelected = manager.equalizerPreset == preset.id
                        Button {
                            guard !isSelected else { return }
                            Task { await manager.setEqualizer(presetID: preset.id) }
                        } label: {
                            Text(preset.name)
                                .lineLimit(2)
                                .multilineTextAlignment(.center)
                        }
                        .buttonStyle(PanelChoiceStyle(selected: isSelected, height: 34))
                        .accessibilityAddTraits(isSelected ? .isSelected : [])
                        .disabled(manager.status(of: .equalizer) == .pending)
                    }
                }
            }
        }
    }

    // MARK: - In-Ear Detection Card

    @ViewBuilder
    private func inEarDetectionCard() -> some View {
        if let id = manager.profile?.opo?.wearDetectionFeatureID,
           let isEnabled = manager.features[id] {
            Card {
                HStack {
                    Label {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("In-Ear Detection")
                                .font(Theme.panelTitle)
                            Text("Auto pause/resume")
                                .font(.caption)
                                .foregroundStyle(Theme.panelCaption)
                        }
                    } icon: {
                        Image(systemName: "ear")
                            .font(.title3)
                            .foregroundStyle(isEnabled ? Color.accentColor : Theme.panelCaption)
                    }

                    Spacer()

                    Toggle("", isOn: Binding(
                        get: { manager.features[id] ?? false },
                        set: { val in Task { await manager.setFeature(id, enabled: val) } }
                    ))
                    .toggleStyle(.switch)
                    .disabled(manager.status(of: .feature(id)) == .pending)
                    .labelsHidden()
                }
            }
        }
    }

    // MARK: - Compact Tile (Control Center Grid)

    @ViewBuilder
    private func renderCompactTile(_ module: PanelModule) -> some View {
        switch module {
        case .gameMode:
            if let id = manager.profile?.opo?.gameModeFeatureID {
                let isEnabled = manager.features[id] ?? false
                ControlCenterTile(
                    symbol: "gamecontroller",
                    title: "Game Mode",
                    subtitle: isEnabled ? "Low Latency" : "Normal",
                    isOn: isEnabled
                ) {
                    Task { await manager.setFeature(id, enabled: !isEnabled) }
                }
                .disabled(manager.status(of: .feature(id)) == .pending)
            }
        case .inEarDetection:
            if let id = manager.profile?.opo?.wearDetectionFeatureID,
               let isEnabled = manager.features[id] {
                ControlCenterTile(
                    symbol: "ear",
                    title: "In-Ear",
                    subtitle: isEnabled ? "Auto-Pause" : "Off",
                    isOn: isEnabled
                ) {
                    Task { await manager.setFeature(id, enabled: !isEnabled) }
                }
                .disabled(manager.status(of: .feature(id)) == .pending)
            }
        default:
            EmptyView()
        }
    }

}

/// A compact Control Center-style tile with icon, title, and active glow border.
private struct ControlCenterTile: View {
    let symbol: String
    let title: String
    let subtitle: String
    let isOn: Bool
    let action: () -> Void
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: symbol)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(isOn ? Color.white : Theme.panelCaption)
                    .frame(width: 28, height: 28)
                    .background(
                        Circle()
                            .fill(isOn ? Theme.panelSelection : Color.primary.opacity(0.08))
                    )

                VStack(alignment: .leading, spacing: 1) {
                    Text(title)
                        .font(.callout.weight(.semibold))
                        .foregroundStyle(Color.primary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.9)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Theme.panelCaption)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background {
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .fill(isOn ? Theme.panelSelection.opacity(colorScheme == .dark ? 0.25 : 0.10) :
                        Color.white.opacity(colorScheme == .dark ? 0.08 : 0.55))
            }
            .overlay {
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .strokeBorder(isOn ? Theme.panelSelection.opacity(0.75) : Theme.panelDivider, lineWidth: 1)
            }
        }
        .buttonStyle(.pressable)
        .accessibilityValue(isOn ? "On" : "Off")
    }
}
