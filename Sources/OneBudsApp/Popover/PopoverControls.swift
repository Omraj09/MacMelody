import OneBudsCore
import SwiftUI

/// Connected content of the menu bar panel, dynamically rendered according to the user's
/// customized module order, enabled modules, and orientation layout (stacked vs modern tiles).
struct PopoverControls: View {
    @Environment(AppModel.self) private var model
    @Environment(DeviceManager.self) private var manager

    private var activeModules: [PanelModule] {
        model.settings.panelModuleOrder.filter {
            model.settings.isModuleEnabled($0) && isSupported($0)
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

    // MARK: - Battery Card

    @ViewBuilder
    private func batteryCard() -> some View {
        if let battery = manager.battery, !battery.isEmpty {
            Card {
                SectionHeader(title: "Battery", presentation: manager.presentation(.battery))
                    .font(.subheadline.bold())
                BatteryRow(battery: battery)
            }
        }
    }

    // MARK: - Noise Control Card

    @ViewBuilder
    private func noiseControlCard() -> some View {
        Card {
            SectionHeader(title: "Noise Control", presentation: manager.presentation(.noiseControl))
                .font(.subheadline.bold())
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
                            Text("Game Mode").font(.subheadline.bold())
                            Text("Ultra-low latency").font(.caption2).foregroundStyle(.secondary)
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
        if let presets = manager.profile?.opo?.equalizerPresets, !presets.isEmpty {
            Card {
                HStack {
                    Label {
                        Text("Equalizer")
                            .font(.subheadline.bold())
                    } icon: {
                        Image(systemName: "slider.vertical.3")
                            .font(.subheadline)
                            .foregroundStyle(Color.accentColor)
                    }
                    Spacer()
                    if manager.status(of: .equalizer) == .pending {
                        ProgressView().controlSize(.small)
                    }
                    if let currentID = manager.equalizerPreset,
                       let currentName = presets.first(where: { $0.id == currentID })?.name {
                        Text(currentName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 6) {
                    ForEach(presets) { preset in
                        let isSelected = manager.equalizerPreset == preset.id
                        Button {
                            guard !isSelected else { return }
                            Task { await manager.setEqualizer(presetID: preset.id) }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "waveform")
                                    .font(.caption2)
                                    .foregroundStyle(isSelected ? Color.white : .secondary)
                                Text(preset.name)
                                    .font(.caption)
                                    .fontWeight(isSelected ? .semibold : .regular)
                                    .lineLimit(1)
                                Spacer(minLength: 0)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 7)
                            .surface(
                                RoundedRectangle(cornerRadius: 10, style: .continuous),
                                standardFill: Color.secondary.opacity(0.08),
                                tint: isSelected ? .accentColor : nil,
                                interactive: true
                            )
                            .foregroundStyle(isSelected ? Color.white : Color.primary)
                        }
                        .buttonStyle(.pressable)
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
                                .font(.subheadline.bold())
                            Text("Auto pause/resume")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    } icon: {
                        Image(systemName: "ear")
                            .font(.title3)
                            .foregroundStyle(isEnabled ? Color.accentColor : Color.secondary)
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

    private func isSupported(_ module: PanelModule) -> Bool {
        guard let profile = manager.profile else { return true }
        switch module {
        case .battery:
            return manager.presentation(.battery) != .hidden && !(manager.battery?.isEmpty ?? true)
        case .noiseControl:
            return manager.presentation(.noiseControl) != .hidden && !(profile.opo?.noiseModes.isEmpty ?? true)
        case .gameMode:
            return profile.opo?.gameModeFeatureID != nil && manager.presentation(.gameMode) != .hidden
        case .equalizer:
            return manager.presentation(.equalizer) != .hidden && !(profile.opo?.equalizerPresets.isEmpty ?? true)
        case .inEarDetection:
            return profile.opo?.wearDetectionFeatureID != nil && manager.presentation(.wearDetection) != .hidden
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
                    .foregroundStyle(isOn ? Color.accentColor : Color.secondary)
                    .frame(width: 28, height: 28)
                    .background(
                        Circle()
                            .fill(isOn ? Color.accentColor.opacity(colorScheme == .dark ? 0.28 : 0.16) : Color.secondary.opacity(0.10))
                    )

                VStack(alignment: .leading, spacing: 1) {
                    Text(title)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.primary)
                        .lineLimit(1)
                    Text(subtitle)
                        .font(.system(size: 10))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .surface(
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous),
                standardFill: Color.secondary.opacity(0.06),
                tint: isOn ? Color.accentColor.opacity(0.18) : nil,
                interactive: true
            )
        }
        .buttonStyle(.pressable)
    }
}
