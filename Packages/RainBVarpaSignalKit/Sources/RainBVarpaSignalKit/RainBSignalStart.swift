import SwiftUI

#if canImport(UIKit)
import UIKit

public struct RainBSignalStart: View {
    public let config: RainBSignalConfig
    @State private var isChecking = false
    @State private var statusMessage: String?
    @State private var activeExperience: ActiveRainBSignalDestination?

    public init(config: RainBSignalConfig) {
        self.config = config
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("RainB Signal", systemImage: "chart.line.uptrend.xyaxis")
                .font(.headline)
                .foregroundStyle(RainBSignalTheme.accent)

            Text("Sends the launch signal check and continues with the server-provided destination when available.")
                .font(.subheadline)
                .foregroundStyle(RainBSignalTheme.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            Button {
                Task { await checkAndOpen() }
            } label: {
                HStack {
                    if isChecking {
                        ProgressView()
                            .tint(RainBSignalTheme.navy)
                    }
                    Text(isChecking ? "Checking..." : "Check and open")
                        .font(.headline)
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(RainBSignalTheme.accent)
            .foregroundStyle(RainBSignalTheme.navy)
            .disabled(isChecking)

            if let statusMessage {
                Text(statusMessage)
                    .font(.footnote)
                    .foregroundStyle(RainBSignalTheme.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RainBSignalTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .fullScreenCover(item: $activeExperience) { item in
            NavigationStack {
                RainBSignalDestination(config: item.config)
            }
        }
        .onAppear {
            #if os(iOS)
            RainBSignalWebFactory.activateGameAudioIfNeeded()
            #endif
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
            #if os(iOS)
            RainBSignalWebFactory.activateGameAudioIfNeeded()
            #endif
        }
    }

    @MainActor
    private func checkAndOpen() async {
        isChecking = true
        statusMessage = nil
        defer { isChecking = false }

        do {
            let client = RainBSignalClient(config: config)
            let response = try await client.checkAccess()

            guard response.enabled else {
                statusMessage = "Server returned false. Continuing with the local app."
                return
            }

            guard let url = response.url else {
                statusMessage = "Server returned true but did not include a URL."
                return
            }

            activeExperience = ActiveRainBSignalDestination(config: config.withResolvedURL(url))
        } catch {
            statusMessage = error.localizedDescription
        }
    }
}
#endif

public struct ActiveRainBSignalDestination: Identifiable {
    public let id = UUID()
    public let config: RainBSignalConfig

    public init(config: RainBSignalConfig) {
        self.config = config
    }
}
