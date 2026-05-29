import SwiftUI

/// Animated chromatic aurora — six blurred ellipses in a pink/red/crimson
/// palette that drift and breathe using Core Animation (zero per-frame CPU cost).
///
/// Drop it anywhere you need a lively gradient backdrop:
/// ```swift
/// ChromaticAurora()
///     .frame(height: 320)
///     .mask(LinearGradient(colors: [.white, .clear], startPoint: .top, endPoint: .bottom))
/// ```
public struct ChromaticAurora: View {

    public init() {}

    @State private var p1 = false
    @State private var p2 = false
    @State private var p3 = false
    @State private var p4 = false
    @State private var p5 = false
    @State private var p6 = false

    public var body: some View {
        ZStack {
            // Deep magenta base — slow, wide drift, big scale breathe
            Ellipse()
                .fill(Color(red: 0.58, green: 0.00, blue: 0.20).opacity(0.90))
                .frame(width: 240, height: 158)
                .scaleEffect(p1 ? 1.28 : 0.70)
                .offset(x: p1 ? -48 : 44, y: p1 ? 12 : -18)
                .blur(radius: 50)
                .animation(
                    .easeInOut(duration: 8.5).repeatForever(autoreverses: true),
                    value: p1
                )

            // Hot pink #ff006d — medium speed
            Ellipse()
                .fill(Color(red: 1.00, green: 0.00, blue: 0.427).opacity(0.80))
                .frame(width: 200, height: 130)
                .scaleEffect(p2 ? 1.20 : 0.76)
                .offset(x: p2 ? 76 : -52, y: p2 ? -14 : 16)
                .blur(radius: 45)
                .animation(
                    .easeInOut(duration: 4.8).repeatForever(autoreverses: true).delay(0.6),
                    value: p2
                )

            // Bright hot red — counter-drift
            Ellipse()
                .fill(Color(red: 1.00, green: 0.06, blue: 0.12).opacity(0.70))
                .frame(width: 178, height: 116)
                .scaleEffect(p3 ? 0.65 : 1.24)
                .offset(x: p3 ? -70 : 50, y: p3 ? 22 : -10)
                .blur(radius: 42)
                .animation(
                    .easeInOut(duration: 5.6).repeatForever(autoreverses: true).delay(1.0),
                    value: p3
                )

            // Crimson-pink — slow, medium size
            Ellipse()
                .fill(Color(red: 0.86, green: 0.00, blue: 0.22).opacity(0.76))
                .frame(width: 218, height: 142)
                .scaleEffect(p4 ? 1.14 : 0.82)
                .offset(x: p4 ? 54 : -44, y: p4 ? -20 : 12)
                .blur(radius: 47)
                .animation(
                    .easeInOut(duration: 6.8).repeatForever(autoreverses: true).delay(1.6),
                    value: p4
                )

            // Vivid red-pink — fastest, most pronounced scale pop
            Ellipse()
                .fill(Color(red: 1.00, green: 0.00, blue: 0.30).opacity(0.65))
                .frame(width: 162, height: 106)
                .scaleEffect(p5 ? 1.35 : 0.60)
                .offset(x: p5 ? -56 : 64, y: p5 ? 8 : -22)
                .blur(radius: 40)
                .animation(
                    .easeInOut(duration: 3.8).repeatForever(autoreverses: true).delay(2.2),
                    value: p5
                )

            // Deep red — slowest, subtle anchor
            Ellipse()
                .fill(Color(red: 0.78, green: 0.00, blue: 0.10).opacity(0.82))
                .frame(width: 190, height: 124)
                .scaleEffect(p6 ? 1.10 : 0.90)
                .offset(x: p6 ? 40 : -64, y: p6 ? -8 : 20)
                .blur(radius: 44)
                .animation(
                    .easeInOut(duration: 7.2).repeatForever(autoreverses: true).delay(0.3),
                    value: p6
                )
        }
        .onAppear {
            p1 = true
            p2 = true
            p3 = true
            p4 = true
            p5 = true
            p6 = true
        }
    }
}

#Preview {
    ChromaticAurora()
        .frame(height: 320)
        .background(Color(red: 0.07, green: 0.07, blue: 0.09))
}
