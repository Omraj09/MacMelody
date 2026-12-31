import Foundation
import SwiftUI
import OneBudsCore

/// Modules available to display in the menu bar popover control panel.
enum PanelModule: String, CaseIterable, Identifiable, Codable {
    case battery = "battery"
    case noiseControl = "noiseControl"
    case gameMode = "gameMode"
    case equalizer = "equalizer"
    case inEarDetection = "inEarDetection"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .battery: "Battery Levels"
        case .noiseControl: "Noise Control"
        case .gameMode: "Game Mode"
        case .equalizer: "Equalizer Presets"
        case .inEarDetection: "In-Ear Detection"
        }
    }

    var subtitle: String {
        switch self {
        case .battery: "Live battery rings for left, right, and case"
        case .noiseControl: "Modes supported by your earbuds"
        case .gameMode: "Ultra-low latency audio toggle"
        case .equalizer: "Hardware DSP audio tuning profiles"
        case .inEarDetection: "Auto-pause when removing earbuds"
        }
    }

    var symbol: String {
        switch self {
        case .battery: "battery.100.bolt"
        case .noiseControl: "waveform"
        case .gameMode: "gamecontroller"
        case .equalizer: "slider.vertical.3"
        case .inEarDetection: "ear"
        }
    }

    var isCompactTile: Bool {
        switch self {
        case .gameMode, .inEarDetection: true
        case .battery, .noiseControl, .equalizer: false
        }
    }
}

/// Arrangement and orientation style for modules in the popover panel.
enum PanelOrientation: String, CaseIterable, Identifiable, Codable {
    case stacked = "stacked"
    case modernGrid = "modernGrid"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .stacked: "Full Cards (Stacked)"
        case .modernGrid: "Control Center Tiles"
        }
    }

    var subtitle: String {
        switch self {
        case .stacked: "Full-width cards stacked vertically in order."
        case .modernGrid: "Compact 2-column tiles for quick toggles, matching macOS Control Center."
        }
    }
}

extension DeviceManager {
    var availableNoiseModes: [NoiseModeOption] {
        guard presentation(.noiseControl) != .hidden else { return [] }
        return profile?.opo?.noiseModes ?? []
    }

    var availablePresets: [EQPresetOption] {
        guard presentation(.equalizer) != .hidden else { return [] }
        let firmware = deviceInfo?.firmwareSummary.flatMap { Int($0.split(separator: ".").first ?? "") }
        return (profile?.opo?.equalizerPresets ?? []).filter { preset in
            guard let minimum = preset.minimumFirmware else { return true }
            return firmware.map { $0 >= minimum } ?? false
        }
    }

    func supports(_ module: PanelModule) -> Bool {
        switch module {
        case .battery: presentation(.battery) != .hidden
        case .noiseControl: !availableNoiseModes.isEmpty
        case .equalizer: !availablePresets.isEmpty
        case .gameMode: profile?.opo?.gameModeFeatureID != nil && presentation(.gameMode) != .hidden
        case .inEarDetection: profile?.opo?.wearDetectionFeatureID != nil && presentation(.wearDetection) != .hidden
        }
    }

    func shows(_ item: SidebarItem) -> Bool {
        switch item {
        case .noiseControl: supports(.noiseControl)
        case .equalizer: supports(.equalizer)
        case .gestures: presentation(.gestures) != .hidden
        default: true
        }
    }
}
