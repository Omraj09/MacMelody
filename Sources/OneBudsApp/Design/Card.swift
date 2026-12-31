import SwiftUI

/// A grouped container for the popover, matching grouped-form section styling.
struct Card<Content: View>: View {
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @ViewBuilder let content: () -> Content

    private var isDark: Bool { colorScheme == .dark }
    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.m - 2, content: content)
            .padding(Theme.Spacing.m)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                if visualStyle == .glass && !reduceTransparency {
                    ZStack {
                        shape.fill(Color.white.opacity(isDark ? 0.06 : 0.45))
                        shape.fill(
                            LinearGradient(
                                colors: [.white.opacity(isDark ? 0.12 : 0.35), .clear],
                                startPoint: .top,
                                endPoint: .center
                            )
                        )
                        // Refractive bottom lip glow on cards
                        LinearGradient(
                            stops: [
                                .init(color: .clear, location: 0.0),
                                .init(color: .white.opacity(isDark ? 0.05 : 0.12), location: 1.0)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 24)
                        .frame(maxHeight: .infinity, alignment: .bottom)
                    }
                } else {
                    // Standard: completely translucent card surface
                    shape.fill(Color.primary.opacity(isDark ? 0.06 : 0.04))
                }
            }
            .overlay {
                if visualStyle == .glass && !reduceTransparency {
                    shape.strokeBorder(
                        LinearGradient(
                            stops: [
                                .init(color: .white.opacity(isDark ? 0.35 : 0.85), location: 0.0),
                                .init(color: .white.opacity(isDark ? 0.05 : 0.16), location: 0.5),
                                .init(color: .white.opacity(isDark ? 0.22 : 0.40), location: 1.0)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 1
                    )
                } else {
                    shape.strokeBorder(
                        Color.primary.opacity(isDark ? 0.09 : 0.06),
                        lineWidth: 0.5
                    )
                }
            }
            .clipShape(shape)
    }
}
