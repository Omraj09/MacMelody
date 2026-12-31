import SwiftUI

/// Native Liquid Glass for custom controls and floating panels.
struct GlassSurface<S: InsettableShape>: ViewModifier {
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.rendersBitmap) private var rendersBitmap
    let shape: S
    let standardFill: AnyShapeStyle
    var tint: Color?
    var interactive: Bool
    var isPanel = false

    @ViewBuilder
    func body(content: Content) -> some View {
        if isPanel && visualStyle == .frosted && !reduceTransparency {
            content.background {
                VisualEffectBackground(material: .popover)
                    .clipShape(shape)
            }
        } else {
            #if compiler(>=6.2)
            if #available(macOS 26, *), visualStyle.usesLiquidGlass, !reduceTransparency, !rendersBitmap {
                let variant: Glass = visualStyle == .clear ? .clear : .regular
                content.glassEffect(variant.tint(tint).interactive(interactive), in: shape)
            } else {
                solid(content)
            }
            #else
            solid(content)
            #endif
        }
    }

    private func solid(_ content: Content) -> some View {
        content.background(shape.fill(tint.map { AnyShapeStyle($0) } ?? standardFill))
    }
}

extension View {
    func panelMaterial<S: InsettableShape>(_ shape: S) -> some View {
        modifier(GlassSurface(shape: shape, standardFill: AnyShapeStyle(Color(nsColor: .windowBackgroundColor)),
                              interactive: false, isPanel: true))
    }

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
