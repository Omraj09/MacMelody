/// The saved material choice. Frosted Glass temporarily overrides the selected variant.
enum VisualStyle: String {
    case glass, clear, frosted
    // The former "standard" preference was frosted and now defaults to native glass.
    case standard = "solid"

    var usesLiquidGlass: Bool { self == .glass || self == .clear }

    static var supportsLiquidGlass: Bool {
        #if compiler(>=6.2)
        if #available(macOS 26, *) { return true }
        #endif
        return false
    }
}
