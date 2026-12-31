import SwiftUI

/// A grouped container for the popover, matching grouped-form section styling.
struct Card<Content: View>: View {
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @ViewBuilder let content: () -> Content

    private var isDark: Bool { colorScheme == .dark }
    private var outline: Color {
        if contrast == .increased { return Color.primary.opacity(0.42) }
        return isDark ? Color.white.opacity(0.23) : Color.black.opacity(0.13)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.m - 2, content: content)
            .padding(Theme.Spacing.m)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                if visualStyle == .glass && !reduceTransparency {
                    shape.fill(
                        LinearGradient(
                            colors: [
                                .white.opacity(isDark ? 0.11 : 0.65),
                                .white.opacity(isDark ? 0.055 : 0.38),
                                .white.opacity(isDark ? 0.08 : 0.48)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                } else {
                    shape.fill(isDark ? Color.white.opacity(0.075) : Color.white.opacity(0.58))
                }
            }
            .overlay {
                shape.strokeBorder(outline, lineWidth: 1)
            }
    }
}
