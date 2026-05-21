import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var session: VarpaSession
    let onStart: () -> Void

    var body: some View {
        ZStack {
            RainBackground()

            VStack(spacing: 22) {
                Spacer(minLength: 18)

                BrandLockup()
                LanguageToggle()

                RainCard {
                    VStack(alignment: .leading, spacing: 18) {
                        Text(session.language == .english ? "A Swedish precision sport reimagined as rain physics, stone tuning, and short tactical casts." : "En svensk precisionssport omtolkad som regnfysik, stenjustering och korta taktiska kast.")
                            .font(.system(size: 31, weight: .black, design: .rounded))
                            .foregroundStyle(BrandPalette.white)
                            .fixedSize(horizontal: false, vertical: true)

                        MiniFieldView(score: 82, accent: BrandPalette.glowBlue)

                        HStack(spacing: 10) {
                            StatPill(value: "5", label: session.language == .english ? "arcade rules" : "arkadregler", color: BrandPalette.rainBlue)
                            StatPill(value: "4", label: session.language == .english ? "stone builds" : "stenbyggen", color: BrandPalette.gold)
                            StatPill(value: "Rain", label: session.language == .english ? "weather bands" : "regnband", color: BrandPalette.cyan)
                        }
                    }
                }

                Button {
                    onStart()
                } label: {
                    Label(session.language == .english ? "Enter RainB Club" : "Ga in i RainB-klubben", systemImage: "arrow.right.circle.fill")
                }
                .buttonStyle(PrimaryButtonStyle())

                Spacer(minLength: 18)
            }
            .padding(18)
        }
    }
}
