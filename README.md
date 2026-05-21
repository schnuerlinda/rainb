# RainB Varpa

RainB Varpa is a standalone SwiftUI iPhone app concept for the Swedish niche sport varpa.

The app combines a premium dark Rain-style sports interface with playable skill systems:

- Clubhouse dashboard with live stone, weather, and throw metrics.
- Cast Arcade with unique rule cards for rain, wind, memory, and duel modes.
- Stoneforge for tuning stone mass, edge bite, and rain wax.
- Rain Map with weather bands and lane-bias visualizations.
- Almanac explaining real varpa roots and the fictional RainB layer.
- Local profile with rank, achievements, progress reset, and onboarding replay.
- Persistent offline progress using UserDefaults.
- English and Swedish in-app language switch.
- Privacy manifest and App Store metadata notes.
- Vendored RainBVarpaSignalKit local Swift Package wired into the app root.
- Codemagic workflow for package resolution, signing setup, build versioning, and IPA export.
- TestFlight publishing workflow is configured in `codemagic.yaml` for App Store app id `6771802710`.

Open `RainBVarpa.xcodeproj` and run the `RainBVarpa` target on an iPhone simulator.
