import SwiftUI

struct LeagueView: View {
    @EnvironmentObject private var session: VarpaSession

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionKick(title: session.language == .english ? "Rain Map" : "Regnkarta", subtitle: session.language == .english ? "Tap a lane to make it active. It sets wind, rain band, target distance, and Arcade difficulty." : "Tryck pa en bana for att aktivera den. Den satter vind, regnband, malavstand och Arkad-svarighet.")
                    Spacer()
                    LanguageToggle()
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Image(systemName: session.selectedWeather.symbol)
                                .font(.title.weight(.black))
                                .foregroundStyle(session.selectedWeather.color)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(session.selectedWeather.name(session.language))
                                    .font(.headline.weight(.black))
                                    .foregroundStyle(BrandPalette.white)
                                Text(session.selectedWeather.description(session.language))
                                    .font(.caption)
                                    .foregroundStyle(BrandPalette.textSoft)
                            }
                        }

                        HStack(spacing: 10) {
                            StatPill(value: session.selectedRound.venue, label: session.language == .english ? "active lane" : "aktiv bana", color: BrandPalette.rainBlue)
                            StatPill(value: session.selectedRound.target, label: session.language == .english ? "target" : "mal", color: BrandPalette.gold)
                        }

                        Button {
                            withAnimation(.spring(response: 0.32, dampingFraction: 0.8)) {
                                session.randomizeWeather()
                            }
                        } label: {
                            Label(session.language == .english ? "Roll Weather" : "Slumpa vader", systemImage: "arrow.triangle.2.circlepath")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                }

                ForEach(Array(AppData.rounds.enumerated()), id: \.element.id) { index, round in
                    Button {
                        guard !round.locked else { return }
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                            session.selectRound(round)
                        }
                    } label: {
                        RainCard {
                            HStack(alignment: .top, spacing: 14) {
                                ZStack {
                                    Circle()
                                        .fill(round.locked ? BrandPalette.textMuted.opacity(0.18) : BrandPalette.rainBlue.opacity(0.2))
                                        .frame(width: 48, height: 48)
                                    Text("\(index + 1)")
                                        .font(.headline.weight(.black))
                                        .foregroundStyle(round.locked ? BrandPalette.textMuted : BrandPalette.glowBlue)
                                }

                                VStack(alignment: .leading, spacing: 7) {
                                    HStack {
                                        Text(round.venue)
                                            .font(.headline.weight(.heavy))
                                            .foregroundStyle(BrandPalette.white)
                                        Spacer()
                                        Image(systemName: round.locked ? "lock.fill" : (session.selectedRoundID == round.id ? "location.fill" : "circle"))
                                            .foregroundStyle(round.locked ? BrandPalette.textMuted : (session.selectedRoundID == round.id ? BrandPalette.mint : BrandPalette.textMuted))
                                    }

                                    Text(round.condition(session.language))
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundStyle(BrandPalette.textSoft)

                                    HStack(spacing: 10) {
                                        StatPill(value: round.target, label: session.language == .english ? "target" : "mal", color: BrandPalette.gold)
                                        StatPill(value: "\(round.rainIndex)", label: session.language == .english ? "rain index" : "regnindex", color: BrandPalette.cyan)
                                    }

                                    RainLaneView(bias: round.laneBias, rainIndex: round.rainIndex, accent: round.locked ? BrandPalette.textMuted : (session.selectedRoundID == round.id ? BrandPalette.mint : session.selectedWeather.color))
                                }
                            }
                            .opacity(round.locked ? 0.58 : 1)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
