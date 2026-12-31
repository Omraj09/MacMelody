import AppKit
import SwiftUI

/// Pure Liquid Glass background modeled directly after Vorssaint's Liquid Glass architecture:
/// 100% translucent behind-window material, delicate plate tinting, specular light-catching borders,
/// and a luminous refractive glass lip at the bottom.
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

    /// Subtle plate opacity matching Vorssaint's HUDBackdrop (0.12 in dark, 0.18 in light)
    private var plateOpacity: Double {
        if contrast == .increased {
            return isDark ? 0.28 : 0.38
        }
        return isDark ? 0.12 : 0.18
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
                    // 2. Translucent plate fill: allows complete background clarity to shine through
                    shape.fill(isDark ? Color.black.opacity(plateOpacity) : Color.white.opacity(plateOpacity))

                    // 3. Dynamic Island Bottom Refractive Glass Lip:
                    // Soft upward glow reflecting through the curved bottom edge
                    LinearGradient(
                        stops: [
                            .init(color: .clear, location: 0.0),
                            .init(color: .white.opacity(isDark ? 0.02 : 0.05), location: 0.5),
                            .init(color: .white.opacity(isDark ? 0.14 : 0.22), location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 90)
                    .frame(maxHeight: .infinity, alignment: .bottom)

                    // 4. Subtle top light catch (downward specular)
                    LinearGradient(
                        colors: [
                            .white.opacity(isDark ? 0.18 : 0.35),
                            .clear
                        ],
                        startPoint: .top,
                        endPoint: .center
                    )
                    .frame(height: 70)
                    .frame(maxHeight: .infinity, alignment: .top)

                    // 5. Bottom Rim Refractive Line (hairline specular inside the bottom lip)
                    LinearGradient(
                        stops: [
                            .init(color: .clear, location: 0.0),
                            .init(color: .white.opacity(isDark ? 0.06 : 0.12), location: 0.65),
                            .init(color: .white.opacity(isDark ? 0.28 : 0.45), location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .mask(
                        shape.strokeBorder(lineWidth: 1.2)
                    )
                } else {
                    // Standard translucent appearance
                    shape.fill(Color(nsColor: .windowBackgroundColor).opacity(isDark ? 0.18 : 0.28))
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

/// NSVisualEffectView that strictly rounds its CALayer, matching Vorssaint's HUDBackdropMaterial.
private struct LiquidGlassBackdropMaterial: NSViewRepresentable {
    var cornerRadius: CGFloat

    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = .hudWindow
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
