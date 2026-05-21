import SwiftUI

struct AppScreen<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            RainBackground()
            ScrollView(showsIndicators: false) {
                content
                    .padding(.horizontal, 18)
                    .padding(.top, 14)
                    .padding(.bottom, 28)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

struct RainBackground: View {
    var body: some View {
        ZStack {
            BrandPalette.ink.ignoresSafeArea()

            RadialGradient(
                colors: [BrandPalette.rainBlue.opacity(0.42), .clear],
                center: .topTrailing,
                startRadius: 10,
                endRadius: 390
            )
            .ignoresSafeArea()

            LinearGradient(
                colors: [.clear, BrandPalette.midnight.opacity(0.8), BrandPalette.ink],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        }
    }
}

struct RainCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(LinearGradient.rainSurface)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(BrandPalette.glowBlue.opacity(0.22), lineWidth: 1)
                    )
            )
            .shadow(color: BrandPalette.rainBlue.opacity(0.18), radius: 16, x: 0, y: 8)
    }
}

struct BrandLockup: View {
    var compact = false

    var body: some View {
        HStack(spacing: 10) {
            Image("RainBLogo")
                .resizable()
                .scaledToFill()
                .frame(width: compact ? 42 : 58, height: compact ? 42 : 58)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .stroke(BrandPalette.glowBlue.opacity(0.28), lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 0) {
                Text("RainB")
                    .font(.system(size: compact ? 24 : 34, weight: .black, design: .rounded))
                    .foregroundStyle(BrandPalette.white)
                Text("VARPA")
                    .font(.system(size: compact ? 10 : 12, weight: .heavy))
                    .tracking(5)
                    .foregroundStyle(BrandPalette.textSoft)
            }
        }
    }
}

struct SectionKick: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.title3.weight(.heavy))
                .foregroundStyle(BrandPalette.text)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(BrandPalette.textSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

struct LanguageToggle: View {
    @EnvironmentObject private var session: VarpaSession
    @AppStorage("rainbvarpa.language") private var languageRaw = AppLanguage.english.rawValue

    var body: some View {
        HStack(spacing: 6) {
            ForEach(AppLanguage.allCases) { language in
                Button {
                    languageRaw = language.rawValue
                    session.language = language
                } label: {
                    Text(language.shortTitle)
                        .font(.caption.weight(.black))
                        .foregroundStyle(session.language == language ? BrandPalette.ink : BrandPalette.textSoft)
                        .frame(width: 38, height: 30)
                        .background(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(session.language == language ? BrandPalette.glowBlue : BrandPalette.white.opacity(0.1))
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .accessibilityLabel("Language")
    }
}

struct StatPill: View {
    let value: String
    let label: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value)
                .font(.headline.weight(.black))
                .foregroundStyle(BrandPalette.white)
            Text(label)
                .font(.caption.weight(.bold))
                .foregroundStyle(BrandPalette.textSoft)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(color.opacity(0.16))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(color.opacity(0.35), lineWidth: 1))
        )
    }
}

struct MiniFieldView: View {
    let score: Int
    let accent: Color

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let target = CGPoint(x: size.width * 0.72, y: size.height * 0.44)
            let stone = CGPoint(
                x: size.width * (0.22 + CGFloat(score) / 150),
                y: size.height * (0.72 - CGFloat(score) / 360)
            )

            ZStack {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(BrandPalette.ink.opacity(0.64))

                ForEach(0..<4) { index in
                    Circle()
                        .stroke(accent.opacity(Double(4 - index) * 0.12), lineWidth: 2)
                        .frame(width: CGFloat(130 - index * 28), height: CGFloat(130 - index * 28))
                        .position(target)
                }

                Path { path in
                    path.move(to: CGPoint(x: size.width * 0.12, y: size.height * 0.78))
                    path.addQuadCurve(to: stone, control: CGPoint(x: size.width * 0.46, y: size.height * 0.22))
                }
                .stroke(accent.opacity(0.65), style: StrokeStyle(lineWidth: 3, dash: [7, 8]))

                VarpaStone(color: BrandPalette.gold)
                    .frame(width: 32, height: 22)
                    .position(stone)

                Circle()
                    .fill(accent)
                    .frame(width: 10, height: 10)
                    .position(target)
            }
        }
        .frame(height: 168)
    }
}

struct RainLaneView: View {
    let bias: Double
    let rainIndex: Int
    let accent: Color

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let midY = size.height * 0.5
            let endY = midY + CGFloat(bias) * size.height * 0.32

            ZStack {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(BrandPalette.ink.opacity(0.72))

                ForEach(0..<7) { index in
                    Path { path in
                        let x = size.width * CGFloat(index + 1) / 8
                        path.move(to: CGPoint(x: x, y: 14))
                        path.addLine(to: CGPoint(x: x + CGFloat(bias) * 36, y: size.height - 14))
                    }
                    .stroke(BrandPalette.white.opacity(0.06), lineWidth: 1)
                }

                Path { path in
                    path.move(to: CGPoint(x: 22, y: midY))
                    path.addCurve(
                        to: CGPoint(x: size.width - 26, y: endY),
                        control1: CGPoint(x: size.width * 0.32, y: midY - 58),
                        control2: CGPoint(x: size.width * 0.62, y: endY + 54)
                    )
                }
                .stroke(accent, style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [10, 8]))

                ForEach(0..<14) { index in
                    Capsule()
                        .fill(accent.opacity(0.28))
                        .frame(width: 3, height: CGFloat(10 + (index % 3) * 8))
                        .position(
                            x: size.width * CGFloat((index * 37) % 100) / 100,
                            y: size.height * CGFloat((index * 61) % 100) / 100
                        )
                }

                VStack {
                    HStack {
                        Text("RAIN \(rainIndex)")
                            .font(.caption.weight(.black))
                            .foregroundStyle(accent)
                        Spacer()
                    }
                    Spacer()
                }
                .padding(12)
            }
        }
        .frame(height: 132)
    }
}

struct StoneBadge: View {
    let stone: StoneProfile
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(stone.color.opacity(0.18))
            VarpaStone(color: stone.color)
                .frame(width: size * 0.68, height: size * 0.42)
        }
        .frame(width: size, height: size)
        .overlay(Circle().stroke(stone.color.opacity(0.34), lineWidth: 1))
    }
}

struct VarpaStone: View {
    let color: Color

    var body: some View {
        Capsule()
            .fill(
                LinearGradient(
                    colors: [color.opacity(0.95), BrandPalette.white.opacity(0.72), color.opacity(0.68)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(Capsule().stroke(BrandPalette.white.opacity(0.32), lineWidth: 1))
            .rotationEffect(.degrees(-10))
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.bold))
            .foregroundStyle(BrandPalette.white)
            .padding(.vertical, 13)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(LinearGradient.rainAction)
                    .opacity(configuration.isPressed ? 0.75 : 1)
            )
    }
}

struct QuietButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.bold))
            .foregroundStyle(BrandPalette.text)
            .padding(.vertical, 11)
            .padding(.horizontal, 12)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(BrandPalette.white.opacity(configuration.isPressed ? 0.08 : 0.12))
            )
    }
}
