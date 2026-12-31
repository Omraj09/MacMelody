import SwiftUI

/// A grouped container for the popover, matching grouped-form section styling.
struct Card<Content: View>: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.colorSchemeContrast) private var contrast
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
                shape.fill(Color.primary.opacity(isDark ? 0.07 : 0.035))
            }
            .overlay {
                shape.strokeBorder(outline, lineWidth: 1)
            }
    }
}
