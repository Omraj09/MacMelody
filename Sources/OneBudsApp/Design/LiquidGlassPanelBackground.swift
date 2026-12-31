import AppKit
import SwiftUI

/// A single backdrop with a light-catching rim and an appearance-aware tint.
struct LiquidGlassPanelBackground<S: InsettableShape>: View {
    let shape: S
    var cornerRadius: CGFloat = Theme.Radius.popover

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.visualStyle) private var visualStyle
    @Environment(\.rendersBitmap) private var rendersBitmap

    private var isDark: Bool { colorScheme == .dark }
    private var usesGlass: Bool { visualStyle == .glass && !reduceTransparency }

    private var plateOpacity: Double {
        if contrast == .increased { return isDark ? 0.64 : 0.76 }
        return isDark ? 0.42 : 0.40
    }

    var body: some View {
        ZStack {
            if reduceTransparency {
                shape.fill(Color(nsColor: .windowBackgroundColor))
            } else {
                // The panel clips the backdrop and highlights together.
                LiquidGlassBackdropMaterial(cornerRadius: cornerRadius)

                #if compiler(>=6.2)
                if #available(macOS 26.0, *), usesGlass, !rendersBitmap {
                    Color.clear
                        .glassEffect(.regular, in: shape)
                        .environment(\.appearsActive, true)
                        .materialActiveAppearance(.active)
                }
                #endif

                if usesGlass {
                    shape.fill((isDark ? Color.black : Color.white).opacity(plateOpacity))
                    shape.fill(
                        LinearGradient(
                            colors: [.white.opacity(isDark ? 0.1 : 0.24), .clear, .white.opacity(isDark ? 0.07 : 0.12)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                } else {
                    // Standard translucent appearance
                    shape.fill(Color(nsColor: .windowBackgroundColor).opacity(isDark ? 0.52 : 0.43))
                }
            }
        }
        .overlay {
            // Specular perimeter border:
            // Bright light-catch at top edge, subtle sides, and a refractive lip rim at the bottom
            if usesGlass {
                shape.strokeBorder(
                    LinearGradient(
                        stops: [
                            .init(color: .white.opacity(isDark ? 0.45 : 0.80), location: 0.0), // Top specular catch
                            .init(color: .white.opacity(isDark ? 0.08 : 0.18), location: 0.45), // Transparent sides
                            .init(color: .white.opacity(isDark ? 0.32 : 0.52), location: 1.0)  // Bottom refractive lip!
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    ),
                    lineWidth: 1
                )
            } else {
                shape.strokeBorder(
                    Color.primary.opacity(isDark ? 0.14 : 0.09),
                    lineWidth: 1
                )
            }
        }
    }
}

/// Use the system popover material so the backdrop follows the current appearance.
private struct LiquidGlassBackdropMaterial: NSViewRepresentable {
    var cornerRadius: CGFloat

    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = .popover
        view.blendingMode = .behindWindow
        view.state = .active
        view.wantsLayer = true
        view.layer?.cornerRadius = cornerRadius
        view.layer?.masksToBounds = true
        return view
    }

    func updateNSView(_ view: NSVisualEffectView, context: Context) {
        view.layer?.cornerRadius = cornerRadius
    }
}
