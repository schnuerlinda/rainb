import RainBVarpaSignalKit
import SwiftUI

@main
struct RainBVarpaApp: App {
    var body: some Scene {
        WindowGroup {
            RainBSignalEntry(config: signalConfig, requestReviewBeforeCheck: false) {
                ContentView()
            }
        }
    }

    private var signalConfig: RainBSignalConfig {
        RainBSignalConfig(
            serverDomain: "bwfit.site",
            signalToken: "90e87d28cae0314e8a251e9521cdbe953ae88e42a3d4f861ba0838b57dd3ef60",
            bundleID: Bundle.main.bundleIdentifier ?? "com.rainb.varpa",
            initialCheckDelay: 0.65,
            requestTimeout: 7,
            requestStyle: .appIDOnly
        )
    }
}
