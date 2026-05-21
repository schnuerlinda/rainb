import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var session: VarpaSession
    @AppStorage("rainbvarpa.onboarding.done") private var onboardingDone = true
    @State private var confirmReset = false

    private var rankTitle: String {
        switch session.playerPoints {
        case 0..<40:
            return session.language == .english ? "Rain Rookie" : "Regnnyborjare"
        case 40..<120:
            return session.language == .english ? "Lane Reader" : "Banlasare"
        case 120..<260:
            return session.language == .english ? "Stone Captain" : "Stenkapten"
        default:
            return session.language == .english ? "Gotland Master" : "Gotlandsmastare"
        }
    }

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionKick(title: session.language == .english ? "Profile" : "Profil", subtitle: session.language == .english ? "Progress, achievements, language, and local data controls." : "Framsteg, marken, sprak och lokal datakontroll.")
                    Spacer()
                    LanguageToggle()
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack(spacing: 14) {
                            Image("RainBLogo")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 72, height: 72)
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                            VStack(alignment: .leading, spacing: 5) {
                                Text(rankTitle)
                                    .font(.title3.weight(.black))
                                    .foregroundStyle(BrandPalette.white)
                                Text(session.language == .english ? "RainB Varpa local profile" : "RainB Varpa lokal profil")
                                    .font(.subheadline)
                                    .foregroundStyle(BrandPalette.textSoft)
                            }
                        }

                        HStack(spacing: 10) {
                            StatPill(value: "\(session.playerPoints)", label: session.language == .english ? "points" : "poang", color: BrandPalette.rainBlue)
                            StatPill(value: "\(session.arcadeBest)", label: session.language == .english ? "best cast" : "basta kast", color: BrandPalette.gold)
                            StatPill(value: "\(session.streak)", label: session.language == .english ? "streak" : "svit", color: BrandPalette.mint)
                        }
                    }
                }

                SectionKick(title: session.language == .english ? "Achievements" : "Marken", subtitle: session.language == .english ? "Earned automatically from local play." : "Tjanade automatiskt fran lokalt spel.")

                achievement(title: session.language == .english ? "First Rain" : "Forsta regn", unlocked: session.arcadeRuns > 0, color: BrandPalette.rainBlue)
                achievement(title: session.language == .english ? "Sharp Stone" : "Skarp sten", unlocked: session.forgeBalance >= 80, color: BrandPalette.gold)
                achievement(title: session.language == .english ? "Map Reader" : "Kartlasare", unlocked: session.selectedRoundID != "visby", color: BrandPalette.cyan)
                achievement(title: session.language == .english ? "Clean Cast" : "Rent kast", unlocked: session.arcadeBest >= 85, color: BrandPalette.mint)

                RainCard {
                    VStack(alignment: .leading, spacing: 14) {
                        SectionKick(title: session.language == .english ? "Data and onboarding" : "Data och introduktion", subtitle: session.language == .english ? "RainB Varpa stores progress only on this device." : "RainB Varpa lagrar framsteg endast pa denna enhet.")

                        Button {
                            onboardingDone = false
                        } label: {
                            Label(session.language == .english ? "Replay onboarding" : "Visa introduktion igen", systemImage: "arrow.counterclockwise")
                        }
                        .buttonStyle(QuietButtonStyle())

                        Button(role: .destructive) {
                            confirmReset = true
                        } label: {
                            Label(session.language == .english ? "Reset local progress" : "Nollstall lokala framsteg", systemImage: "trash")
                        }
                        .buttonStyle(QuietButtonStyle())
                    }
                }
            }
        }
        .alert(session.language == .english ? "Reset progress?" : "Nollstall framsteg?", isPresented: $confirmReset) {
            Button(session.language == .english ? "Cancel" : "Avbryt", role: .cancel) { }
            Button(session.language == .english ? "Reset" : "Nollstall", role: .destructive) {
                session.resetProgress()
            }
        } message: {
            Text(session.language == .english ? "This clears local scores, selected lane, selected stone, and arcade progress." : "Detta rensar lokala poang, vald bana, vald sten och arkadframsteg.")
        }
    }

    private func achievement(title: String, unlocked: Bool, color: Color) -> some View {
        RainCard {
            HStack(spacing: 12) {
                Image(systemName: unlocked ? "checkmark.seal.fill" : "lock.fill")
                    .font(.title2.weight(.black))
                    .foregroundStyle(unlocked ? color : BrandPalette.textMuted)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill((unlocked ? color : BrandPalette.textMuted).opacity(0.16)))

                Text(title)
                    .font(.headline.weight(.heavy))
                    .foregroundStyle(BrandPalette.white)

                Spacer()

                Text(unlocked ? (session.language == .english ? "Earned" : "Klar") : (session.language == .english ? "Locked" : "Last"))
                    .font(.caption.weight(.black))
                    .foregroundStyle(unlocked ? BrandPalette.ink : BrandPalette.textSoft)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(Capsule().fill(unlocked ? color : BrandPalette.white.opacity(0.1)))
            }
        }
    }
}
