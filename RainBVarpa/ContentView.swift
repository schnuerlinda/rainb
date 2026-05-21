import SwiftUI
import UIKit

struct ContentView: View {
    @StateObject private var session = VarpaSession()
    @State private var section: AppSection = .clubhouse
    @AppStorage("rainbvarpa.onboarding.done") private var onboardingDone = false
    @AppStorage("rainbvarpa.language") private var languageRaw = AppLanguage.english.rawValue

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(BrandPalette.ink)
        appearance.shadowColor = UIColor(BrandPalette.glowBlue.opacity(0.12))
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor(BrandPalette.glowBlue)
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(BrandPalette.glowBlue)]
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor(BrandPalette.textMuted)
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor(BrandPalette.textMuted)]
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        Group {
            if onboardingDone {
                TabView(selection: $section) {
                    ForEach(AppSection.allCases) { item in
                        NavigationStack {
                            screen(for: item)
                        }
                        .tag(item)
                        .tabItem { Label(item.title(session.language), systemImage: item.symbol) }
                    }
                }
                .environmentObject(session)
                .tint(BrandPalette.glowBlue)
                .onAppear {
                    session.language = AppLanguage(rawValue: languageRaw) ?? .english
                }
                .onChange(of: languageRaw) { newValue in
                    session.language = AppLanguage(rawValue: newValue) ?? .english
                }
            } else {
                OnboardingView {
                    onboardingDone = true
                }
                .environmentObject(session)
                .onAppear {
                    session.language = AppLanguage(rawValue: languageRaw) ?? .english
                }
            }
        }
    }

    @ViewBuilder
    private func screen(for item: AppSection) -> some View {
        switch item {
        case .clubhouse:
            HomeView(selectedSection: $section)
        case .arcade:
            MatchCenterView()
        case .stoneforge:
            StoneforgeView()
        case .rainMap:
            LeagueView()
        case .almanac:
            CultureView()
        case .profile:
            ProfileView()
        }
    }
}
