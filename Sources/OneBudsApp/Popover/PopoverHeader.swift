import OneBudsCore
import SwiftUI

struct PopoverHeader: View {
    @Environment(DeviceManager.self) private var manager

    private var refreshing: Bool { manager.status(of: .refresh) == .pending }

    private var refreshHelp: String {
        if refreshing { return "Refreshing earbuds…" }
        if let date = manager.lastUpdated {
            return "Refresh earbuds · Last updated \(date.formatted(date: .omitted, time: .standard))"
        }
        return "Refresh earbuds"
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            switch manager.status(of: .refresh) {
            case .failed, .timedOut:
                Label("Refresh failed. Try again.", systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(.orange)
                    .padding(.top, Theme.Spacing.s)
            default:
                EmptyView()
            }
        }
    }

    private var header: some View {
        HStack(spacing: Theme.Spacing.m - 2) {
            DeviceIcon(isConnected: manager.connection.isConnected, diameter: Theme.Size.popoverDeviceIcon)
            VStack(alignment: .leading, spacing: Theme.Spacing.xxs) {
                Text(manager.earbuds?.name ?? "MacMelody")
                    .font(.system(size: 15, weight: .semibold))
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .minimumScaleFactor(0.87)
                    .help(manager.earbuds?.name ?? "MacMelody")
                ConnectionStatusLabel()
            }
            Spacer(minLength: 0)
            if manager.isDemo { Badge.demo }
            if manager.connection.isConnected {
                Button {
                    Task { await manager.refresh() }
                } label: {
                    ZStack {
                        if refreshing {
                            ProgressView().controlSize(.small)
                        } else {
                            Image(systemName: "arrow.clockwise")
                        }
                    }
                    .frame(width: 28, height: 28)
                    .surface(Circle(), interactive: true)
                }
                .buttonStyle(.pressable)
                .disabled(refreshing)
                .help(refreshHelp)
                .accessibilityLabel(refreshHelp)
            }
        }
        .accessibilityElement(children: .contain)
    }
}
