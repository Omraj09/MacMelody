import OneBudsCore
import SwiftUI

/// The primary interface: battery, noise control and quick toggles, one click from the menu bar.
struct PopoverView: View {
    @Environment(DeviceManager.self) private var manager
    private var outerShape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Theme.Radius.popover, style: .continuous)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.m) {
            PopoverHeader()
            Rectangle().fill(Theme.panelDivider).frame(height: 1)

            if manager.connection.isConnected {
                PopoverControls()
                    .transition(.opacity)
            } else {
                CompactConnectionStateView()
                    .transition(.opacity)
            }

            if let error = manager.lastError, manager.connection.isConnected {
                Label(error, systemImage: "exclamationmark.triangle.fill")
                    .font(.caption)
                    .foregroundStyle(.red)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity)
            }

            Rectangle().fill(Theme.panelDivider).frame(height: 1)
            PopoverFooter()
        }
        .padding(Theme.Spacing.l)
        .frame(width: Theme.Size.popoverWidth)
        .background {
            LiquidGlassPanelBackground(shape: outerShape, cornerRadius: Theme.Radius.popover)
        }
        .clipShape(outerShape)
        .animateState(value: manager.connection.isConnected)
        .animateState(value: manager.lastError)
    }
}
