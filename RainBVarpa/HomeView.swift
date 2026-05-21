import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var session: VarpaSession
    @Binding var selectedSection: AppSection

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    BrandLockup(compact: true)
                    Spacer()
                    LanguageToggle()
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("Gotland")
                            .font(.caption.weight(.heavy))
                            .foregroundStyle(BrandPalette.textSoft)
                        Text("Rain division")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(BrandPalette.textMuted)
                    }
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(session.language == .english ? "Your next cast is ready." : "Ditt nasta kast ar redo.")
                            .font(.system(size: 27, weight: .black, design: .rounded))
                            .foregroundStyle(BrandPalette.white)
                            .fixedSize(horizontal: false, vertical: true)

                        Text(session.language == .english ? "Current plan: play \(session.selectedRound.venue), use \(session.selectedStone.name), then cast in Arcade. Rain Map sets the lane. Forge tunes the stone." : "Plan: spela \(session.selectedRound.venue), anvand \(session.selectedStone.name), kasta sedan i Arkad. Regnkartan valjer bana. Smedjan justerar stenen.")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(BrandPalette.textSoft)
                            .fixedSize(horizontal: false, vertical: true)

                        MiniFieldView(score: session.lastScore, accent: BrandPalette.glowBlue)

                        HStack(spacing: 10) {
                            StatPill(value: "\(session.lastScore)", label: session.language == .english ? "last cast" : "senast", color: BrandPalette.rainBlue)
                            StatPill(value: "\(session.playerPoints)", label: session.language == .english ? "club points" : "klubbpoang", color: BrandPalette.mint)
                            StatPill(value: String(format: "%.1f m", session.projectedDistance), label: session.language == .english ? "projected" : "prognos", color: BrandPalette.gold)
                        }

                        HStack(spacing: 10) {
                            Button {
                                selectedSection = .arcade
                            } label: {
                                Label(session.language == .english ? "Play Arcade" : "Spela arkad", systemImage: "play.fill")
                            }
                            .buttonStyle(PrimaryButtonStyle())

                            Button {
                                withAnimation(.spring(response: 0.32, dampingFraction: 0.8)) {
                                    session.cast()
                                }
                            } label: {
                                Image(systemName: "paperplane.fill")
                                    .frame(width: 44, height: 44)
                            }
                            .buttonStyle(QuietButtonStyle())
                        }
                    }
                }

                RainCard {
                    HStack(alignment: .top, spacing: 14) {
                        StoneBadge(stone: session.selectedStone, size: 64)
                        VStack(alignment: .leading, spacing: 5) {
                            Text(session.language == .english ? "Loaded stone" : "Laddad sten")
                                .font(.caption.weight(.heavy))
                                .foregroundStyle(BrandPalette.textMuted)
                            Text(session.selectedStone.name)
                                .font(.headline.weight(.black))
                                .foregroundStyle(BrandPalette.white)
                            Text("\(session.selectedWeather.name(session.language)) . \(session.selectedStone.trait(session.language))")
                                .font(.subheadline)
                                .foregroundStyle(BrandPalette.textSoft)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }

                SectionKick(title: session.language == .english ? "Quick actions" : "Snabba val", subtitle: session.language == .english ? "Use these before playing a round." : "Anvand dessa fore en runda.")

                HStack(spacing: 10) {
                    quickAction(title: session.language == .english ? "Tune stone" : "Justera sten", icon: "seal.fill", color: session.selectedStone.color, target: .stoneforge)
                    quickAction(title: session.language == .english ? "Pick lane" : "Valj bana", icon: "cloud.sun.rain.fill", color: session.selectedWeather.color, target: .rainMap)
                }

                SectionKick(title: session.language == .english ? "Active drills" : "Aktiva ovningar", subtitle: session.language == .english ? "Short sessions built around touch, release, and surface reading." : "Korta pass for kansla, slapp och underlagslasning.")

                ForEach(AppData.drills) { drill in
                    RainCard {
                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .stroke(drill.accent.opacity(0.22), lineWidth: 7)
                                Circle()
                                    .trim(from: 0, to: drill.completion)
                                    .stroke(drill.accent, style: StrokeStyle(lineWidth: 7, lineCap: .round))
                                    .rotationEffect(.degrees(-90))
                                Image(systemName: "circle.grid.cross.fill")
                                    .foregroundStyle(drill.accent)
                            }
                            .frame(width: 58, height: 58)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(drill.title(session.language))
                                    .font(.headline.weight(.heavy))
                                    .foregroundStyle(BrandPalette.white)
                                Text(drill.focus(session.language))
                                    .font(.subheadline)
                                    .foregroundStyle(BrandPalette.textSoft)
                            }

                            Spacer()

                            Text(drill.duration)
                                .font(.caption.weight(.black))
                                .foregroundStyle(BrandPalette.ink)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 7)
                                .background(Capsule().fill(drill.accent))
                        }
                    }
                }
            }
        }
    }

    private func quickAction(title: String, icon: String, color: Color, target: AppSection) -> some View {
        Button {
            selectedSection = target
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.title2.weight(.black))
                    .foregroundStyle(color)
                Text(title)
                    .font(.headline.weight(.heavy))
                    .foregroundStyle(BrandPalette.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(color.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(color.opacity(0.28), lineWidth: 1))
            )
        }
        .buttonStyle(.plain)
    }
}
