import SwiftUI

enum AppData {
    static let miniGames = [
        MiniGame(
            id: "raincast",
            title: "Raincast",
            titleSV: "Regnkast",
            subtitle: "Read wet ground and land the varpa inside a shrinking ring.",
            subtitleSV: "Las den vata banan och landa varpan i en krympande ring.",
            symbol: "cloud.rain.fill",
            accent: BrandPalette.rainBlue,
            difficulty: "Tactical",
            difficultySV: "Taktik",
            bestScore: 920,
            weatherRule: "Wet lanes add bite after landing.",
            weatherRuleSV: "Vata banor ger mer grepp efter landning.",
            castPattern: "Low arc",
            castPatternSV: "Lag bana"
        ),
        MiniGame(
            id: "stone-duel",
            title: "Stone Duel",
            titleSV: "Stenduell",
            subtitle: "Three casts against an AI rival. Closest stone owns the frame.",
            subtitleSV: "Tre kast mot en AI-rival. Narmaste sten vinner omgangen.",
            symbol: "scope",
            accent: BrandPalette.gold,
            difficulty: "Match",
            difficultySV: "Match",
            bestScore: 760,
            weatherRule: "Opponent copies your stone profile.",
            weatherRuleSV: "Motstandaren kopierar din stenprofil.",
            castPattern: "Measured",
            castPatternSV: "Mattat"
        ),
        MiniGame(
            id: "wind-read",
            title: "Wind Read",
            titleSV: "Vindlasning",
            subtitle: "Swipe the correction before the gust marker disappears.",
            subtitleSV: "Svep korrigeringen innan vindmarkoren forsvinner.",
            symbol: "wind",
            accent: BrandPalette.cyan,
            difficulty: "Reflex",
            difficultySV: "Reflex",
            bestScore: 845,
            weatherRule: "Wind shifts every three casts.",
            weatherRuleSV: "Vinden skiftar vart tredje kast.",
            castPattern: "Quick release",
            castPatternSV: "Snabbt slapp"
        ),
        MiniGame(
            id: "line-keeper",
            title: "Line Keeper",
            titleSV: "Linjevakt",
            subtitle: "Hold the throwing line, release clean, and avoid foot faults.",
            subtitleSV: "Hall kastlinjen, slapp rent och undvik fotfel.",
            symbol: "figure.strengthtraining.traditional",
            accent: BrandPalette.mint,
            difficulty: "Control",
            difficultySV: "Kontroll",
            bestScore: 690,
            weatherRule: "Rain reduces foot grip.",
            weatherRuleSV: "Regn minskar fotfastet.",
            castPattern: "Still stance",
            castPatternSV: "Still position"
        ),
        MiniGame(
            id: "black-marker",
            title: "Black Marker",
            titleSV: "Svart marke",
            subtitle: "A night-mode memory game where the target flashes once before the cast.",
            subtitleSV: "Ett nattlage dar malet blinkar en gang fore kastet.",
            symbol: "moon.stars.fill",
            accent: BrandPalette.coral,
            difficulty: "Memory",
            difficultySV: "Minne",
            bestScore: 810,
            weatherRule: "Only the landing sound reveals distance.",
            weatherRuleSV: "Bara landningsljudet avslöjar avstandet.",
            castPattern: "Blind cast",
            castPatternSV: "Blint kast"
        )
    ]

    static let drills = [
        Drill(id: "grip", title: "Grip lock", titleSV: "Grepp-las", focus: "Release timing", focusSV: "Slapptajming", duration: "6 min", completion: 0.72, accent: BrandPalette.cyan),
        Drill(id: "arc", title: "Low arc", titleSV: "Lag bana", focus: "Flat travel", focusSV: "Platt fart", duration: "8 min", completion: 0.54, accent: BrandPalette.rainBlue),
        Drill(id: "rain", title: "Wet roll", titleSV: "Vat rull", focus: "Surface read", focusSV: "Las underlag", duration: "5 min", completion: 0.38, accent: BrandPalette.gold)
    ]

    static let rounds = [
        LeagueRound(id: "visby", venue: "Visby Ring Field", condition: "Light rain", conditionSV: "Latt regn", target: "11.8 m", reward: "Blue crest", rewardSV: "Bla marke", locked: false, rainIndex: 42, laneBias: 0.18),
        LeagueRound(id: "faro", venue: "Faro Coast Lane", condition: "Crosswind", conditionSV: "Sidvind", target: "13.2 m", reward: "Stone skin", rewardSV: "Stenskal", locked: false, rainIndex: 64, laneBias: -0.26),
        LeagueRound(id: "slite", venue: "Slite Night Court", condition: "Wet gravel", conditionSV: "Vat grus", target: "10.4 m", reward: "Neon kit", rewardSV: "Neonstall", locked: false, rainIndex: 78, laneBias: 0.34),
        LeagueRound(id: "hemse", venue: "Hemse Final", condition: "Gust ladder", conditionSV: "Vindstege", target: "14.0 m", reward: "RainB cup", rewardSV: "RainB-pokal", locked: true, rainIndex: 91, laneBias: -0.12)
    ]

    static let culture = [
        CultureNote(id: "origin", title: "Gotland roots", titleSV: "Gotlandska rotter", body: "Varpa is a Swedish precision throwing sport strongly tied to Gotland. Players cast a flat stone or metal varpa toward a marker.", bodySV: "Varpa ar en svensk precisionssport starkt kopplad till Gotland. Spelare kastar en platt sten eller metallvarpa mot ett marke.", symbol: "mappin.and.ellipse"),
        CultureNote(id: "scoring", title: "Closest wins", titleSV: "Narmast vinner", body: "The sport rewards distance control more than power. A clean cast that stops near the target beats a dramatic overshoot.", bodySV: "Sporten premierar avstandskontroll mer an kraft. Ett rent kast nara malet slar ett kraftigt overslag.", symbol: "smallcircle.filled.circle"),
        CultureNote(id: "surface", title: "Surface matters", titleSV: "Underlaget styr", body: "Grass, gravel, damp sand, and rain change the final slide. RainB Varpa turns that into short tactical game moments.", bodySV: "Gras, grus, fuktig sand och regn andrar slutglidet. RainB Varpa gor detta till korta taktiska spelmoment.", symbol: "water.waves"),
        CultureNote(id: "forge", title: "Why Forge matters", titleSV: "Varfor smedjan spelar roll", body: "Forge settings are not cosmetic. Mass changes travel, edge changes wet bite, and wax changes final glide. Arcade scores use those values.", bodySV: "Smedjans installningar ar inte kosmetiska. Massa andrar langd, kant andrar grepp i vata, och vax andrar slutglid. Arkadpoang anvander dessa varden.", symbol: "seal.fill"),
        CultureNote(id: "map", title: "How Rain Map works", titleSV: "Sa fungerar regnkartan", body: "Selecting a lane sets wind, rain band, and target behavior. Use it before Arcade if a game feels too slippery or too short.", bodySV: "Nar du valjer en bana satts vind, regnband och malbeteende. Anvand kartan fore Arkad om spelet kanns for halt eller for kort.", symbol: "cloud.sun.rain.fill")
    ]

    static let stones = [
        StoneProfile(id: "limestone", name: "Limestone Halo", origin: "Gotland shore", originSV: "Gotlands strand", edge: "Soft oval", edgeSV: "Mjuk oval", trait: "Stable on wet gravel", traitSV: "Stabil pa vatt grus", color: BrandPalette.cyan, mass: 0.48, slide: 0.42),
        StoneProfile(id: "iron", name: "Iron Moon", origin: "Club forge", originSV: "Klubbsmedja", edge: "Hard rim", edgeSV: "Hard kant", trait: "Cuts through crosswind", traitSV: "Skär genom sidvind", color: BrandPalette.gold, mass: 0.68, slide: 0.31),
        StoneProfile(id: "basalt", name: "Basalt Signal", origin: "Night lane", originSV: "Nattbana", edge: "Sharp flat", edgeSV: "Skarp flat", trait: "Fast first bounce", traitSV: "Snabb forsta studs", color: BrandPalette.coral, mass: 0.56, slide: 0.72),
        StoneProfile(id: "glass", name: "Blue Glass", origin: "RainB lab", originSV: "RainB-labb", edge: "Polished", edgeSV: "Polerad", trait: "Long controlled slide", traitSV: "Langt kontrollerat glid", color: BrandPalette.rainBlue, mass: 0.38, slide: 0.82)
    ]

    static let weatherBands = [
        WeatherBand(id: "blue-hour", name: "Blue Hour Rain", nameSV: "Blatimmens regn", symbol: "cloud.rain.fill", description: "Even rainfall, predictable grip, clean scoring lane.", descriptionSV: "Jamnt regn, forutsagbart grepp och ren poangbana.", traction: 0.34, drift: 0.12, color: BrandPalette.rainBlue),
        WeatherBand(id: "sea-gust", name: "Sea Gust", nameSV: "Havsby", symbol: "wind", description: "Side drift near the last third of the lane.", descriptionSV: "Sidodrift vid banans sista tredjedel.", traction: 0.22, drift: 0.46, color: BrandPalette.cyan),
        WeatherBand(id: "needle-rain", name: "Needle Rain", nameSV: "Nalregn", symbol: "cloud.heavyrain.fill", description: "High bite after landing. Power needs restraint.", descriptionSV: "Hogt grepp efter landning. Kraften maste hallas nere.", traction: 0.62, drift: 0.18, color: BrandPalette.mint),
        WeatherBand(id: "black-lane", name: "Black Lane", nameSV: "Svart bana", symbol: "moon.fill", description: "Low visibility, loud landing, slippery opening meters.", descriptionSV: "Lag sikt, tydlig landning och hala forsta meter.", traction: 0.18, drift: 0.32, color: BrandPalette.coral)
    ]
}
