import SwiftUI

struct CultureView: View {
    @EnvironmentObject private var session: VarpaSession
    @State private var topic = 0

    var body: some View {
        AppScreen {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionKick(title: session.language == .english ? "Almanac" : "Almanacka", subtitle: session.language == .english ? "Sport notes, RainB rules, glossary, and how each screen affects play." : "Sportnoter, RainB-regler, ordlista och hur varje vy paverkar spelet.")
                    Spacer()
                    LanguageToggle()
                }

                RainCard {
                    VStack(alignment: .leading, spacing: 15) {
                        BrandLockup(compact: true)
                        Text(session.language == .english ? "Varpa is not just a target game here. RainB turns it into a ritual of stone choice, weather reading, and controlled restraint." : "Varpa ar inte bara ett malspel har. RainB gor det till en ritual av stenval, vaderlasning och kontrollerad aterhallning.")
                            .font(.system(size: 27, weight: .black, design: .rounded))
                            .foregroundStyle(BrandPalette.white)
                            .fixedSize(horizontal: false, vertical: true)

                        Picker("Topic", selection: $topic) {
                            Text(session.language == .english ? "Guide" : "Guide").tag(0)
                            Text(session.language == .english ? "Rules" : "Regler").tag(1)
                            Text(session.language == .english ? "Glossary" : "Ordlista").tag(2)
                        }
                        .pickerStyle(.segmented)
                    }
                }

                if topic == 1 {
                    rulesBlock
                } else if topic == 2 {
                    glossaryBlock
                }

                ForEach(AppData.culture) { note in
                    RainCard {
                        HStack(alignment: .top, spacing: 14) {
                            Image(systemName: note.symbol)
                                .font(.title2.weight(.black))
                                .foregroundStyle(BrandPalette.cyan)
                                .frame(width: 42, height: 42)
                                .background(Circle().fill(BrandPalette.cyan.opacity(0.15)))

                            VStack(alignment: .leading, spacing: 6) {
                                Text(note.title(session.language))
                                    .font(.headline.weight(.heavy))
                                    .foregroundStyle(BrandPalette.white)
                                Text(note.body(session.language))
                                    .font(.subheadline)
                                    .foregroundStyle(BrandPalette.textSoft)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
            }
        }
    }

    private var rulesBlock: some View {
        RainCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionKick(title: session.language == .english ? "RainB loop" : "RainB-loop", subtitle: session.language == .english ? "1. Pick a lane in Rain Map. 2. Tune a stone in Forge. 3. Play Arcade. 4. Spend the result improving your next cast." : "1. Valj bana i Regnkarta. 2. Justera sten i Smedja. 3. Spela Arkad. 4. Anvand resultatet for nasta kast.")
                HStack(spacing: 10) {
                    StatPill(value: "Aim", label: session.language == .english ? "lane bias" : "banlutning", color: BrandPalette.cyan)
                    StatPill(value: "Power", label: session.language == .english ? "target length" : "mallangd", color: BrandPalette.gold)
                    StatPill(value: "Forge", label: session.language == .english ? "stone physics" : "stenfysik", color: BrandPalette.mint)
                }
            }
        }
    }

    private var glossaryBlock: some View {
        VStack(spacing: 16) {
            glossaryCard(term: "Varpa", body: session.language == .english ? "The flat stone or metal object thrown toward a marker." : "Den platta sten eller metall som kastas mot ett marke.", color: BrandPalette.rainBlue)
            glossaryCard(term: session.language == .english ? "Bite" : "Grepp", body: session.language == .english ? "How hard the stone catches the wet surface after landing." : "Hur starkt stenen tar i det vata underlaget efter landning.", color: BrandPalette.mint)
            glossaryCard(term: session.language == .english ? "Lane bias" : "Banlutning", body: session.language == .english ? "The side drift shown on Rain Map. Aim against it in Arcade." : "Sidodriften som visas pa Regnkartan. Sikta emot den i Arkad.", color: BrandPalette.gold)
        }
    }

    private func glossaryCard(term: String, body: String, color: Color) -> some View {
        RainCard {
            HStack(alignment: .top, spacing: 12) {
                Circle()
                    .fill(color)
                    .frame(width: 12, height: 12)
                    .padding(.top, 6)
                VStack(alignment: .leading, spacing: 5) {
                    Text(term)
                        .font(.headline.weight(.black))
                        .foregroundStyle(BrandPalette.white)
                    Text(body)
                        .font(.subheadline)
                        .foregroundStyle(BrandPalette.textSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }
}
