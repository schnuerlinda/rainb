import SwiftUI

struct MatchCenterView: View {
    @EnvironmentObject private var session: VarpaSession
    @State private var selectedGame = AppData.miniGames[0]
    @State private var roundActive = false
    @State private var aim = 0.5
    @State private var power = 0.62
    @State private var lastRoundScore = 0
    @State private var opponentScore = 72

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionKick(title: session.language == .english ? "Cast Arcade" : "Kastarkad", subtitle: session.language == .english ? "Pick a mode, start a round, tune aim and power, then cast." : "Valj lage, starta runda, justera sikte och kraft, kasta sedan.")
                    Spacer()
                    LanguageToggle()
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Image(systemName: selectedGame.symbol)
                                .font(.system(size: 34, weight: .black))
                                .foregroundStyle(selectedGame.accent)
                            Spacer()
                            Text(selectedGame.difficulty(session.language))
                                .font(.caption.weight(.black))
                                .foregroundStyle(BrandPalette.ink)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 7)
                                .background(Capsule().fill(selectedGame.accent))
                        }

                        Text(selectedGame.title(session.language))
                            .font(.system(size: 34, weight: .black, design: .rounded))
                            .foregroundStyle(BrandPalette.white)
                        Text(selectedGame.subtitle(session.language))
                            .font(.subheadline)
                            .foregroundStyle(BrandPalette.textSoft)
                            .fixedSize(horizontal: false, vertical: true)

                        MiniFieldView(score: roundActive ? max(lastRoundScore, session.accuracy) : min(98, selectedGame.bestScore / 10), accent: selectedGame.accent)

                        HStack(spacing: 10) {
                            StatPill(value: "\(lastRoundScore)", label: session.language == .english ? "round score" : "rundpoang", color: selectedGame.accent)
                            StatPill(value: "\(session.arcadeBest)", label: session.language == .english ? "best" : "bast", color: BrandPalette.rainBlue)
                            StatPill(value: "\(session.arcadeRuns)", label: session.language == .english ? "runs" : "rundor", color: BrandPalette.gold)
                        }

                        Text(selectedGame.weatherRule(session.language))
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(BrandPalette.textSoft)
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(selectedGame.accent.opacity(0.12))
                            )

                        if roundActive {
                            ArcadeControl(title: session.language == .english ? "Aim" : "Sikte", value: $aim, tint: selectedGame.accent)
                            ArcadeControl(title: session.language == .english ? "Power" : "Kraft", value: $power, tint: BrandPalette.gold)

                            HStack(spacing: 10) {
                                Button {
                                    castRound()
                                } label: {
                                    Label(session.language == .english ? "Cast" : "Kasta", systemImage: "paperplane.fill")
                                }
                                .buttonStyle(PrimaryButtonStyle())

                                Button {
                                    roundActive = false
                                } label: {
                                    Image(systemName: "xmark")
                                        .frame(width: 44, height: 44)
                                }
                                .buttonStyle(QuietButtonStyle())
                            }
                        } else {
                            Button {
                                startRound()
                            } label: {
                                Label(session.language == .english ? "Start \(selectedGame.title(session.language))" : "Starta \(selectedGame.title(session.language))", systemImage: "play.fill")
                            }
                            .buttonStyle(PrimaryButtonStyle())
                        }

                        Text(session.localizedArcadeMessage())
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(BrandPalette.textSoft)

                        if selectedGame.id == "stone-duel" {
                            HStack(spacing: 10) {
                                StatPill(value: "\(opponentScore)", label: session.language == .english ? "opponent" : "motstandare", color: BrandPalette.coral)
                                StatPill(value: lastRoundScore > opponentScore ? (session.language == .english ? "Win" : "Vinst") : (session.language == .english ? "Chase" : "Jaga"), label: session.language == .english ? "duel state" : "duellage", color: BrandPalette.mint)
                            }
                        }
                    }
                }

                ForEach(AppData.miniGames) { game in
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                            selectedGame = game
                            roundActive = false
                        }
                    } label: {
                        RainCard {
                            HStack(spacing: 14) {
                                Image(systemName: game.symbol)
                                    .font(.title2.weight(.black))
                                    .foregroundStyle(game.accent)
                                    .frame(width: 42, height: 42)
                                    .background(Circle().fill(game.accent.opacity(0.16)))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(game.title(session.language))
                                        .font(.headline.weight(.heavy))
                                        .foregroundStyle(BrandPalette.white)
                                    Text(game.subtitle(session.language))
                                        .font(.caption)
                                        .foregroundStyle(BrandPalette.textSoft)
                                        .lineLimit(2)
                                }

                                Spacer()

                                VStack(alignment: .trailing, spacing: 2) {
                                    Text("\(game.bestScore)")
                                        .font(.headline.weight(.black))
                                        .foregroundStyle(game.accent)
                                    Text(session.language == .english ? "best" : "bast")
                                        .font(.caption2.weight(.bold))
                                        .foregroundStyle(BrandPalette.textMuted)
                                }
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func startRound() {
        roundActive = true
        aim = selectedGame.id == "stone-duel" ? 0.56 : 0.5
        power = session.power
        opponentScore = Int.random(in: 58...88)
        lastRoundScore = 0
    }

    private func castRound() {
        session.power = power
        let targetAim = 0.5 + session.selectedRound.laneBias * 0.35 + session.selectedWeather.drift * 0.08
        let aimScore = max(0, 1.0 - abs(aim - targetAim) * 2.2)
        let powerTarget = min(0.86, max(0.32, 0.58 + session.selectedWeather.traction * 0.2 - session.selectedStone.slide * 0.08))
        let powerScore = max(0, 1.0 - abs(power - powerTarget) * 2.0)
        let forgeScore = Double(session.forgeBalance) / 100
        var raw = aimScore * 42 + powerScore * 28 + forgeScore * 30

        if selectedGame.id == "wind-read" {
            raw -= session.wind * 18
        } else if selectedGame.id == "line-keeper" {
            raw += max(0, 1 - abs(power - 0.55) * 2) * 10
        } else if selectedGame.id == "black-marker" {
            raw -= abs(aim - 0.5) * 16
        } else if selectedGame.id == "stone-duel" {
            raw += lastRoundScore > opponentScore ? 4 : 0
        }

        let score = max(0, min(100, Int(raw.rounded())))
        lastRoundScore = score
        session.lastScore = score
        session.recordArcade(score: score, game: selectedGame)
        roundActive = false
    }
}

private struct ArcadeControl: View {
    let title: String
    @Binding var value: Double
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack {
                Text(title)
                    .font(.subheadline.weight(.heavy))
                    .foregroundStyle(BrandPalette.white)
                Spacer()
                Text("\(Int(value * 100))")
                    .font(.caption.weight(.black))
                    .foregroundStyle(tint)
            }
            Slider(value: $value, in: 0...1)
                .tint(tint)
        }
    }
}
