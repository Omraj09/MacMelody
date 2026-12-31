import OneBudsCore
import SwiftUI

/// Battery level as a ring. Level changes animate (state indication); nothing animates on appear,
/// because the popover opens many times a day.
struct BatteryRing: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let title: String
    let battery: BudBattery
    var large = false

    private var diameter: CGFloat { large ? Theme.Size.batteryRingLarge : Theme.Size.batteryRing }
    private var lineWidth: CGFloat { large ? 6 : 5 }

    private var tint: Color {
        switch battery.percent {
        case ..<15: .red
        case ..<30: colorScheme == .dark ? .orange : Color(red: 0.82, green: 0.42, blue: 0.04)
        default: colorScheme == .dark ? .green : Color(red: 0.04, green: 0.60, blue: 0.31)
        }
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.s - 2) {
            ZStack {
                Circle()
                    .stroke(tint.opacity(0.18), lineWidth: lineWidth)
                Circle()
                    .trim(from: 0, to: CGFloat(battery.percent) / 100)
                    .stroke(tint, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text(battery.percent, format: .number)
                    .font(.system(large ? .title2 : .headline, design: .rounded).bold())
                    .monospacedDigit()
                    .contentTransition(reduceMotion ? .opacity : .numericText(value: Double(battery.percent)))
            }
            .frame(width: diameter, height: diameter)
            .animateState(value: battery.percent)

            Label {
                Text(title)
            } icon: {
                if battery.isCharging {
                    Image(systemName: "bolt.fill").foregroundStyle(tint)
                }
            }
            .labelStyle(.titleAndIcon)
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(Theme.panelCaption)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title) battery")
        .accessibilityValue("\(battery.percent) percent\(battery.isCharging ? ", charging" : "")")
    }
}
