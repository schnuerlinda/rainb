import SwiftUI

struct StoneforgeView: View {
    @EnvironmentObject private var session: VarpaSession

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionKick(title: session.language == .english ? "Stoneforge" : "Stensmedja", subtitle: session.language == .english ? "This affects Arcade scores: mass changes distance, edge changes rain grip, wax changes glide." : "Detta paverkar Arkadpoang: massa andrar langd, kant andrar regngrepp, vax andrar glid.")
                    Spacer()
                    LanguageToggle()
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 18) {
                        HStack(alignment: .top, spacing: 14) {
                            StoneBadge(stone: session.selectedStone, size: 88)
                            VStack(alignment: .leading, spacing: 5) {
                                Text(session.selectedStone.name)
                                    .font(.title2.weight(.black))
                                    .foregroundStyle(BrandPalette.white)
                                Text(session.selectedStone.origin(session.language))
                                    .font(.caption.weight(.heavy))
                                    .foregroundStyle(session.selectedStone.color)
                                Text(session.selectedStone.trait(session.language))
                                    .font(.subheadline)
                                    .foregroundStyle(BrandPalette.textSoft)
                            }
                            Spacer()
                        }

                        HStack(spacing: 10) {
                            StatPill(value: "\(session.forgeBalance)", label: session.language == .english ? "forge balance" : "smedbalans", color: session.selectedStone.color)
                            StatPill(value: "\(session.accuracy)", label: session.language == .english ? "cast promise" : "kastlofte", color: BrandPalette.rainBlue)
                        }

                        StoneControl(title: session.language == .english ? "Mass" : "Massa", value: $session.stoneMass, tint: BrandPalette.gold)
                        StoneControl(title: session.language == .english ? "Edge bite" : "Kantgrepp", value: $session.edgeSharpness, tint: BrandPalette.mint)
                        StoneControl(title: session.language == .english ? "Rain wax" : "Regnvax", value: $session.wax, tint: BrandPalette.cyan)

                        Button {
                            withAnimation(.spring(response: 0.34, dampingFraction: 0.78)) {
                                session.cast()
                                session.persistForge()
                            }
                        } label: {
                            Label(session.language == .english ? "Test Cast" : "Testkasta", systemImage: "paperplane.fill")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                }

                SectionKick(title: session.language == .english ? "Stone rack" : "Stenstall", subtitle: session.language == .english ? "Tap a stone to load its default mass and wax into the Forge." : "Tryck pa en sten for att ladda dess massa och vax i smedjan.")

                ForEach(AppData.stones) { stone in
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                            session.selectedStoneID = stone.id
                            session.stoneMass = stone.mass
                            session.wax = stone.slide
                            session.persistForge()
                        }
                    } label: {
                        RainCard {
                            HStack(spacing: 14) {
                                StoneBadge(stone: stone, size: 54)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(stone.name)
                                        .font(.headline.weight(.heavy))
                                        .foregroundStyle(BrandPalette.white)
                                    Text("\(stone.edge(session.language)) . \(stone.trait(session.language))")
                                        .font(.caption)
                                        .foregroundStyle(BrandPalette.textSoft)
                                        .lineLimit(2)
                                }
                                Spacer()
                                Image(systemName: session.selectedStoneID == stone.id ? "checkmark.seal.fill" : "circle")
                                    .foregroundStyle(session.selectedStoneID == stone.id ? stone.color : BrandPalette.textMuted)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }

                SectionKick(title: session.language == .english ? "Weather bands" : "Regnband", subtitle: session.language == .english ? "Tap a band to test the stone against different lane physics." : "Tryck pa ett band for att testa stenen mot olika banfysik.")

                ForEach(AppData.weatherBands) { band in
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                            session.weatherBandID = band.id
                            session.persistForge()
                        }
                    } label: {
                        RainCard {
                            HStack(spacing: 14) {
                                Image(systemName: band.symbol)
                                    .font(.title2.weight(.black))
                                    .foregroundStyle(band.color)
                                    .frame(width: 46, height: 46)
                                    .background(Circle().fill(band.color.opacity(0.16)))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(band.name(session.language))
                                        .font(.headline.weight(.heavy))
                                        .foregroundStyle(BrandPalette.white)
                                    Text(band.description(session.language))
                                        .font(.caption)
                                        .foregroundStyle(BrandPalette.textSoft)
                                        .lineLimit(2)
                                }

                                Spacer()
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct StoneControl: View {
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
