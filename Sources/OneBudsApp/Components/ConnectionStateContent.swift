import OneBudsBluetooth
import SwiftUI
import OneBudsCore

/// Copy, symbol and action for every non-connected state, shared by the popover and the window.
struct ConnectionStateContent {
    enum Action {
        case retry, openPrivacySettings, helpAddModel
    }

    let state: DeviceManager.ConnectionState

    var batteryTarget: String? {
        guard case .unrecognised(let name) = state else { return nil }
        return name
    }

    var title: String { batteryTarget.map { "\($0) · Read-only" } ?? state.displayText }

    var symbol: String {
        switch state {
        case .bluetoothOff, .bluetoothUnsupported: "antenna.radiowaves.left.and.right.slash"
        case .unauthorized: "lock.shield"
        case .unrecognised: "questionmark.circle"
        case .failed: "exclamationmark.triangle"
        default: "earbuds.case"
        }
    }

    var detail: String? {
        switch state {
        case .noDevice, .idle: "Take your earbuds out of the case and connect them to this Mac in System Settings → Bluetooth."
        case .unauthorized: "MacMelody needs Bluetooth access to talk to your earbuds. Allow it in System Settings → Privacy & Security → Bluetooth."
        case .bluetoothOff: "Turn Bluetooth on to use MacMelody."
        case .bluetoothUnsupported: "This Mac does not offer the Bluetooth features MacMelody needs."
        case .unrecognised: "Check the battery if your earbuds share it over Bluetooth. For model-specific controls, export a diagnostics report."
        case .failed: "MacMelody will try again automatically."
        case .searching, .connecting, .handshaking: "This usually takes a second or two."
        case .connected: nil
        }
    }

    var action: Action? {
        switch state {
        case .unauthorized: .openPrivacySettings
        case .unrecognised: .helpAddModel
        case .noDevice, .failed, .idle, .bluetoothOff: .retry
        default: nil
        }
    }

    var actionTitle: String {
        switch action {
        case .openPrivacySettings: "Open Bluetooth Privacy Settings"
        case .helpAddModel: "Help Add My Model…"
        case .retry, nil: "Try Again"
        }
    }
}

/// A standard Bluetooth reading has no reliable left/right ordering.
struct BatteryCheckButton: View {
    let name: String
    @State private var checking = false
    @State private var levels: [Int]?

    var body: some View {
        VStack(spacing: Theme.Spacing.s) {
            Button {
                checking = true
                Task {
                    levels = await BLEInspector.batteryLevels(for: name)
                    checking = false
                }
            } label: {
                if checking {
                    ProgressView().controlSize(.small)
                } else {
                    Label("Check Battery", systemImage: "battery.75percent")
                }
            }
            .disabled(checking)
            if let levels, !checking {
                Text(levels.isEmpty ? "No standard battery reading available." :
                    levels.map { "\($0)%" }.joined(separator: " · "))
                    .font(.callout.monospacedDigit())
                    .accessibilityLabel("Battery levels")
                    .accessibilityValue(levels.isEmpty ? "Unavailable" : levels.map { "\($0)%" }.joined(separator: ", "))
            }
        }
    }
}
