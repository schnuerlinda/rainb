import Foundation
import SwiftUI

enum AppLanguage: String, CaseIterable, Identifiable {
    case english
    case swedish

    var id: String { rawValue }
    var shortTitle: String { self == .english ? "EN" : "SV" }
    var title: String { self == .english ? "English" : "Svenska" }
}

enum AppSection: String, CaseIterable, Identifiable {
    case clubhouse
    case arcade
    case stoneforge
    case rainMap
    case almanac
    case profile

    var id: String { rawValue }

    func title(_ language: AppLanguage) -> String {
        switch self {
        case .clubhouse: language == .english ? "Clubhouse" : "Klubbhus"
        case .arcade: language == .english ? "Arcade" : "Arkad"
        case .stoneforge: language == .english ? "Forge" : "Smedja"
        case .rainMap: language == .english ? "Rain Map" : "Regnkarta"
        case .almanac: language == .english ? "Almanac" : "Almanacka"
        case .profile: language == .english ? "Profile" : "Profil"
        }
    }

    var symbol: String {
        switch self {
        case .clubhouse: "house.and.flag.fill"
        case .arcade: "gamecontroller.fill"
        case .stoneforge: "seal.fill"
        case .rainMap: "cloud.sun.rain.fill"
        case .almanac: "book.closed.fill"
        case .profile: "person.crop.circle.fill"
        }
    }
}

struct MiniGame: Identifiable {
    let id: String
    let title: String
    let titleSV: String
    let subtitle: String
    let subtitleSV: String
    let symbol: String
    let accent: Color
    let difficulty: String
    let difficultySV: String
    let bestScore: Int
    let weatherRule: String
    let weatherRuleSV: String
    let castPattern: String
    let castPatternSV: String

    func title(_ language: AppLanguage) -> String { language == .english ? title : titleSV }
    func subtitle(_ language: AppLanguage) -> String { language == .english ? subtitle : subtitleSV }
    func difficulty(_ language: AppLanguage) -> String { language == .english ? difficulty : difficultySV }
    func weatherRule(_ language: AppLanguage) -> String { language == .english ? weatherRule : weatherRuleSV }
    func castPattern(_ language: AppLanguage) -> String { language == .english ? castPattern : castPatternSV }
}

struct Drill: Identifiable {
    let id: String
    let title: String
    let titleSV: String
    let focus: String
    let focusSV: String
    let duration: String
    let completion: Double
    let accent: Color

    func title(_ language: AppLanguage) -> String { language == .english ? title : titleSV }
    func focus(_ language: AppLanguage) -> String { language == .english ? focus : focusSV }
}

struct LeagueRound: Identifiable {
    let id: String
    let venue: String
    let condition: String
    let conditionSV: String
    let target: String
    let reward: String
    let rewardSV: String
    let locked: Bool
    let rainIndex: Int
    let laneBias: Double

    func condition(_ language: AppLanguage) -> String { language == .english ? condition : conditionSV }
    func reward(_ language: AppLanguage) -> String { language == .english ? reward : rewardSV }
}

struct CultureNote: Identifiable {
    let id: String
    let title: String
    let titleSV: String
    let body: String
    let bodySV: String
    let symbol: String

    func title(_ language: AppLanguage) -> String { language == .english ? title : titleSV }
    func body(_ language: AppLanguage) -> String { language == .english ? body : bodySV }
}

struct StoneProfile: Identifiable {
    let id: String
    let name: String
    let origin: String
    let originSV: String
    let edge: String
    let edgeSV: String
    let trait: String
    let traitSV: String
    let color: Color
    let mass: Double
    let slide: Double

    func origin(_ language: AppLanguage) -> String { language == .english ? origin : originSV }
    func edge(_ language: AppLanguage) -> String { language == .english ? edge : edgeSV }
    func trait(_ language: AppLanguage) -> String { language == .english ? trait : traitSV }
}

struct WeatherBand: Identifiable {
    let id: String
    let name: String
    let nameSV: String
    let symbol: String
    let description: String
    let descriptionSV: String
    let traction: Double
    let drift: Double
    let color: Color

    func name(_ language: AppLanguage) -> String { language == .english ? name : nameSV }
    func description(_ language: AppLanguage) -> String { language == .english ? description : descriptionSV }
}

final class VarpaSession: ObservableObject {
    private enum Keys {
        static let power = "rainbvarpa.session.power"
        static let angle = "rainbvarpa.session.angle"
        static let spin = "rainbvarpa.session.spin"
        static let wind = "rainbvarpa.session.wind"
        static let lastScore = "rainbvarpa.session.lastScore"
        static let streak = "rainbvarpa.session.streak"
        static let stone = "rainbvarpa.session.stone"
        static let weather = "rainbvarpa.session.weather"
        static let stoneMass = "rainbvarpa.session.stoneMass"
        static let edge = "rainbvarpa.session.edge"
        static let wax = "rainbvarpa.session.wax"
        static let round = "rainbvarpa.session.round"
        static let points = "rainbvarpa.session.points"
        static let runs = "rainbvarpa.session.runs"
        static let best = "rainbvarpa.session.best"
    }

    @Published var language: AppLanguage = .english
    @Published var power = 0.62
    @Published var angle = 0.48
    @Published var spin = 0.28
    @Published var wind = 0.18
    @Published var lastScore = 74
    @Published var streak = 6
    @Published var selectedStoneID = "limestone"
    @Published var weatherBandID = "blue-hour"
    @Published var stoneMass = 0.52
    @Published var edgeSharpness = 0.46
    @Published var wax = 0.35
    @Published var selectedRoundID = "visby"
    @Published var playerPoints = 0
    @Published var arcadeRuns = 0
    @Published var arcadeBest = 0
    @Published var arcadeMessage = "Pick a game and start a round."
    @Published var arcadeMessageSV = "Valj ett spel och starta en runda."

    init() {
        restore()
    }

    var selectedStone: StoneProfile {
        AppData.stones.first(where: { $0.id == selectedStoneID }) ?? AppData.stones[0]
    }

    var selectedWeather: WeatherBand {
        AppData.weatherBands.first(where: { $0.id == weatherBandID }) ?? AppData.weatherBands[0]
    }

    var selectedRound: LeagueRound {
        AppData.rounds.first(where: { $0.id == selectedRoundID }) ?? AppData.rounds[0]
    }

    var projectedDistance: Double {
        let base = power * (15.5 + selectedStone.slide * 5.5)
        let lift = angle * 4.5
        let rainGrip = selectedWeather.traction * 2.4
        let tunedMass = 1.0 + (stoneMass - 0.5) * 0.3
        let drag = abs(spin - wind - selectedWeather.drift * 0.12) * 3.2 + rainGrip
        return max(0, (base + lift - drag) * tunedMass)
    }

    var accuracy: Int {
        let idealPower = 0.6 + selectedWeather.traction * 0.16
        let idealAngle = 0.4 + selectedStone.mass * 0.08
        let idealSpin = max(0.1, 0.32 - wind * 0.25 + edgeSharpness * 0.08 - wax * 0.04)
        let stonePenalty = abs(stoneMass - selectedStone.mass) * 0.28 + abs(wax - selectedStone.slide) * 0.18
        let miss = abs(power - idealPower) + abs(angle - idealAngle) + abs(spin - idealSpin) + stonePenalty
        return max(0, min(100, Int((1.0 - miss) * 100)))
    }

    var forgeBalance: Int {
        let stability = 1.0 - abs(stoneMass - selectedStone.mass)
        let bite = 1.0 - abs(edgeSharpness - selectedWeather.traction)
        let glide = 1.0 - abs(wax - selectedStone.slide)
        return max(0, min(100, Int((stability * 0.38 + bite * 0.28 + glide * 0.34) * 100)))
    }

    func cast() {
        lastScore = accuracy
        streak = accuracy > 82 ? streak + 1 : max(0, streak - 1)
        playerPoints += max(2, accuracy / 12)
        wind = Double.random(in: 0.05...0.38)
        persist()
    }

    func randomizeWeather() {
        weatherBandID = AppData.weatherBands.randomElement()?.id ?? weatherBandID
        wind = Double.random(in: 0.04...0.42)
        persist()
    }

    func selectRound(_ round: LeagueRound) {
        selectedRoundID = round.id
        wind = min(0.42, max(0.04, Double(round.rainIndex) / 240 + abs(round.laneBias) * 0.18))
        if round.rainIndex > 75 {
            weatherBandID = "needle-rain"
        } else if abs(round.laneBias) > 0.22 {
            weatherBandID = "sea-gust"
        } else {
            weatherBandID = "blue-hour"
        }
        persist()
    }

    func recordArcade(score: Int, game: MiniGame) {
        arcadeRuns += 1
        arcadeBest = max(arcadeBest, score)
        playerPoints += max(1, score / 18)
        if score >= 85 {
            streak += 1
            arcadeMessage = "Clean win in \(game.title). Forge and weather matched."
            arcadeMessageSV = "Ren vinst i \(game.titleSV). Sten och vader passade."
        } else if score >= 62 {
            arcadeMessage = "Playable cast. Tune one control and try again."
            arcadeMessageSV = "Spelbart kast. Justera en kontroll och forsok igen."
        } else {
            streak = max(0, streak - 1)
            arcadeMessage = "Missed the lane. Check Rain Map before the next cast."
            arcadeMessageSV = "Du missade banan. Kolla regnkartan fore nasta kast."
        }
        persist()
    }

    func localizedArcadeMessage() -> String {
        language == .english ? arcadeMessage : arcadeMessageSV
    }

    func persistForge() {
        persist()
    }

    func resetProgress() {
        power = 0.62
        angle = 0.48
        spin = 0.28
        wind = 0.18
        lastScore = 74
        streak = 6
        selectedStoneID = "limestone"
        weatherBandID = "blue-hour"
        stoneMass = 0.52
        edgeSharpness = 0.46
        wax = 0.35
        selectedRoundID = "visby"
        playerPoints = 0
        arcadeRuns = 0
        arcadeBest = 0
        arcadeMessage = "Pick a game and start a round."
        arcadeMessageSV = "Valj ett spel och starta en runda."
        persist()
    }

    private func restore() {
        let defaults = UserDefaults.standard
        power = defaults.object(forKey: Keys.power) as? Double ?? power
        angle = defaults.object(forKey: Keys.angle) as? Double ?? angle
        spin = defaults.object(forKey: Keys.spin) as? Double ?? spin
        wind = defaults.object(forKey: Keys.wind) as? Double ?? wind
        lastScore = defaults.object(forKey: Keys.lastScore) as? Int ?? lastScore
        streak = defaults.object(forKey: Keys.streak) as? Int ?? streak
        selectedStoneID = defaults.string(forKey: Keys.stone) ?? selectedStoneID
        weatherBandID = defaults.string(forKey: Keys.weather) ?? weatherBandID
        stoneMass = defaults.object(forKey: Keys.stoneMass) as? Double ?? stoneMass
        edgeSharpness = defaults.object(forKey: Keys.edge) as? Double ?? edgeSharpness
        wax = defaults.object(forKey: Keys.wax) as? Double ?? wax
        selectedRoundID = defaults.string(forKey: Keys.round) ?? selectedRoundID
        playerPoints = defaults.object(forKey: Keys.points) as? Int ?? playerPoints
        arcadeRuns = defaults.object(forKey: Keys.runs) as? Int ?? arcadeRuns
        arcadeBest = defaults.object(forKey: Keys.best) as? Int ?? arcadeBest
    }

    private func persist() {
        let defaults = UserDefaults.standard
        defaults.set(power, forKey: Keys.power)
        defaults.set(angle, forKey: Keys.angle)
        defaults.set(spin, forKey: Keys.spin)
        defaults.set(wind, forKey: Keys.wind)
        defaults.set(lastScore, forKey: Keys.lastScore)
        defaults.set(streak, forKey: Keys.streak)
        defaults.set(selectedStoneID, forKey: Keys.stone)
        defaults.set(weatherBandID, forKey: Keys.weather)
        defaults.set(stoneMass, forKey: Keys.stoneMass)
        defaults.set(edgeSharpness, forKey: Keys.edge)
        defaults.set(wax, forKey: Keys.wax)
        defaults.set(selectedRoundID, forKey: Keys.round)
        defaults.set(playerPoints, forKey: Keys.points)
        defaults.set(arcadeRuns, forKey: Keys.runs)
        defaults.set(arcadeBest, forKey: Keys.best)
    }
}
