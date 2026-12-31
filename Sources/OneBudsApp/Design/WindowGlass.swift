import SwiftUI

/// The window owns the background once. Forms share it without stacking materials.
struct WindowGlass: ViewModifier {
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    func body(content: Content) -> some View {
        content.background {
            if visualStyle.usesLiquidGlass && !reduceTransparency {
                Color.clear.panelMaterial(Rectangle()).ignoresSafeArea()
            } else if visualStyle == .frosted && !reduceTransparency {
                VisualEffectBackground(material: .underWindowBackground)
                    .ignoresSafeArea()
            } else {
                Color(nsColor: .windowBackgroundColor).ignoresSafeArea()
            }
        }
    }
}

extension View {
    func screenFormStyle() -> some View {
        formStyle(.grouped).scrollContentBackground(.hidden)
    }

    func windowGlass() -> some View {
        modifier(WindowGlass())
    }
}
