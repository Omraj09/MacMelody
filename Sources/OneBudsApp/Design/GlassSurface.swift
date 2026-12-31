import SwiftUI

/// Background for a card or control. Standard: a quiet system fill. Glass: real Liquid Glass when
/// available (macOS 26 SDK + runtime), otherwise a translucent fill with a light top edge and soft
/// shadow. No blur is stacked on blur. Reduce Transparency always gets the standard fill.
struct GlassSurface<S: InsettableShape>: ViewModifier {
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.rendersBitmap) private var rendersBitmap
    let shape: S
    let standardFill: AnyShapeStyle
    /// A solid tint (e.g. the accent for a selected control) drawn under the glass highlights.
    var tint: Color?
    var interactive: Bool

    private var usesGlass: Bool { visualStyle == .glass && !reduceTransparency }
    private var isDark: Bool { colorScheme == .dark }

    func body(content: Content) -> some View {
        if usesGlass {
            glass(content)
        } else {
            content.background(shape.fill(tint.map { AnyShapeStyle($0) } ?? standardFill))
        }
    }

    @ViewBuilder
    private func glass(_ content: Content) -> some View {
        #if compiler(>=6.2)
        if #available(macOS 26.0, *), !rendersBitmap {
            let glass = tint.map { Glass.regular.tint($0) } ?? .regular
            content
                .glassEffect(glass.interactive(interactive), in: shape)
                .overlay {
                    shape.strokeBorder(
                        LinearGradient(
                            colors: [
                                .white.opacity(isDark ? 0.35 : 0.70),
                                .white.opacity(isDark ? 0.06 : 0.18)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 1
                    )
                }
        } else {
            approximatedGlass(content)
        }
        #else
        approximatedGlass(content)
        #endif
    }

    private func approximatedGlass(_ content: Content) -> some View {
        content
            .background {
                ZStack {
                    shape.fill(tint.map { AnyShapeStyle($0) } ?? AnyShapeStyle(Color.white.opacity(isDark ? 0.09 : 0.68)))
                    // Light catching the top of the material.
                    shape.fill(LinearGradient(colors: [.white.opacity(isDark ? 0.10 : 0.18), .clear],
                                              startPoint: .top, endPoint: .center))
                }
            }
            .overlay {
                shape.strokeBorder(LinearGradient(colors: [.white.opacity(isDark ? 0.32 : 0.9), .white.opacity(isDark ? 0.04 : 0.25)],
                                                  startPoint: .top, endPoint: .bottom),
                                   lineWidth: 1)
            }
            .shadow(color: .black.opacity(isDark ? 0.20 : 0.09), radius: 3, y: 1)
    }
}

extension View {
    func surface<S: InsettableShape>(_ shape: S, standardFill: some ShapeStyle = .quinary, tint: Color? = nil, interactive: Bool = false) -> some View {
        modifier(GlassSurface(shape: shape, standardFill: AnyShapeStyle(standardFill), tint: tint, interactive: interactive))
    }
}

/// Choices use their own opaque selection rather than relying on a backdrop tint.
struct PanelChoiceStyle: ButtonStyle {
    let selected: Bool
    var height: CGFloat = 30
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.colorSchemeContrast) private var contrast

    func makeBody(configuration: Configuration) -> some View {
        let shape = RoundedRectangle(cornerRadius: Theme.Radius.control, style: .continuous)
        configuration.label
            .font(.system(size: 12, weight: selected ? .semibold : .medium))
            .foregroundStyle(selected ? Color.white : Color.primary)
            .padding(.horizontal, 4)
            .frame(maxWidth: .infinity, minHeight: height)
            .background {
                shape.fill(selected ? Theme.panelSelection : Color.primary.opacity(colorScheme == .dark ? 0.08 : 0.045))
            }
            .overlay {
                shape.strokeBorder(selected ? Color.white.opacity(0.22) : Color.primary.opacity(contrast == .increased ? 0.4 : 0.13))
            }
            .contentShape(shape)
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
