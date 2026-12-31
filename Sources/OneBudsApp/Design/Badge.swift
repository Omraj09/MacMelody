import OneBudsCore
import SwiftUI

/// A small capsule label for status such as Demo, Experimental or Verified.
struct Badge: View {
    @Environment(\.colorScheme) private var colorScheme
    let text: String
    let color: Color
    var help: String?

    static let experimental = Badge(text: "Not Verified", color: .orange,
                                    help: "Built from documented protocol research but not yet verified on hardware.")
    static let demo = Badge(text: "Demo", color: .purple,
                            help: "Demo mode: simulated earbuds, no Bluetooth. Turn it off in Settings.")

    static func status(_ status: SupportStatus) -> Badge {
        switch status {
        case .verified: Badge(text: "Verified", color: .green, help: "Tested on hardware.")
        case .experimental: Badge(text: "Not Verified", color: .orange, help: "Not yet hardware-verified.")
        case .unsupported: Badge(text: "Unsupported", color: .secondary)
        case .unknown: Badge(text: "Unknown", color: .secondary, help: "Diagnostics only.")
        }
    }

    private var labelColor: Color {
        guard colorScheme == .light else { return color }
        switch color {
        case .orange: return Color(red: 0.56, green: 0.29, blue: 0.02)
        case .purple: return Color(red: 0.44, green: 0.18, blue: 0.62)
        case .green: return Color(red: 0.08, green: 0.42, blue: 0.22)
        default: return color
        }
    }

    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.semibold))
            .tracking(0.4)
            .padding(.horizontal, Theme.Spacing.xs + 1)
            .padding(.vertical, Theme.Spacing.xxs)
            .foregroundStyle(labelColor)
            .background(color.opacity(0.14), in: Capsule())
            .help(help ?? text)
            .accessibilityLabel(text)
    }
}
