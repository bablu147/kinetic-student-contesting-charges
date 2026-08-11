# Kinetic Student — Contesting Charges

My implementation of the Kinetic "Contesting Charges" take-home task: a Flutter app where a student reviews a maintenance charge raised against their booking, checks the inspection evidence behind it, and either accepts or contests it. It runs on Web and Android against a seeded mock backend, with decisions persisted across restarts.

The core product rule: an outstanding charge can be accepted or contested during its grace period (30 days by default, configurable per charge); at the deadline, an untouched charge is accepted automatically.

<p align="center">
  <img src="docs/images/maintenance_hub_desktop.jpg" width="720" alt="Maintenance Hub desktop layout">
</p>

<p align="center">
  <img src="docs/images/maintenance_hub_mobile.jpg" width="280" alt="Maintenance Hub mobile layout">
</p>

## Quick start

Prerequisites: Flutter 3.44 or newer and a Chrome or Android target.

```bash
flutter pub get
flutter run -d chrome
```

The app opens on the Maintenance Hub. Open the outstanding Wardrobe charge from the banner or the charge card, review the evidence, then Accept or Contest. A contest reason needs at least 10 characters after trimming (the field caps input at 500).

For Android:

```bash
flutter devices
flutter run -d <android-device-id>
```

Release builds:

```bash
flutter build web --release
flutter build apk --debug
```

The mock backend can be tuned from the command line, which is handy for demoing loading and failure states:

```bash
flutter run -d chrome --dart-define=MOCK_LATENCY_MS=1500 --dart-define=SIMULATE_COMMAND_FAILURE=true
```

`SIMULATE_COMMAND_FAILURE` makes the first accept/contest command fail so the retry flow can be exercised end to end.

## Architecture

Feature-first layers, with the dependency arrows pointing at the domain:

```mermaid
flowchart TD
  P["Presentation\nScreens and widgets"] --> A["Application\nBloc and Cubit state"]
  A --> D["Domain\nEntities, lifecycle rules, repository contracts"]
  X["Data\nFixture DTOs, repository, SharedPreferences, analytics"] -. "implements contracts" .-> D
  M["main.dart\nComposition root"] --> P
  M --> X
```

- `presentation` — responsive Material UI, routing surfaces, accessibility semantics, localized strings.
- `application` — `MaintenanceBloc`, `ChargeCubit`, `ContestChargeCubit`. Each owns one workflow with explicit loading, success, and failure states.
- `domain` — immutable Freezed entities, repository interfaces, the charge lifecycle rules, and contest validation. No Flutter dependency.
- `data` — JSON fixture loading, DTO mapping, the repository implementation, SharedPreferences persistence, and an in-memory analytics sink.
- `main.dart` / `app.dart` — the composition root that wires concrete services together.

I chose `flutter_bloc` because it is what I use in production: the hub is a `Bloc` (it reacts to repository snapshots over time, and events make that traceable), while the charge and contest flows are `Cubit`s (simple command/response state with no event ceremony). `bloc_test` keeps the state machines directly testable. Riverpod or Provider would also have worked; the deciding factor was familiarity and the testing story, not a belief that Bloc is the only right answer.

Navigation is centralised in `go_router`. `/charges/:id` and `/charges/:id/contest` are directly addressable on web (deep links survive a refresh), unknown ids get a not-found screen, and an ineligible contest URL redirects back to the charge.

## Charge lifecycle

| Current status | Trigger | Result |
|---|---|---|
| Outstanding | Student accepts | Accepted, student timestamp recorded |
| Outstanding | Student submits a valid reason | Contested, reason and timestamp recorded |
| Outstanding | Clock reaches the deadline | Accepted automatically, deadline source recorded |
| Accepted or Contested | Any repeated action | Rejected by the domain service |
| Resolved / Paid | Operator fixture | Terminal record, History only |

`ChargeLifecycleService` owns these transitions as pure functions with an injected clock, so the edge cases just before, at, and after the deadline are unit tested directly. The deadline is `raisedAt + gracePeriodDays` (default 30) per charge.

Tab placement follows section 4.5 of the brief: the History tab lists every charge that is no longer outstanding, most recent decision first, including the contest reason. The appendix screenshots also show an accepted charge still sitting on the Open hub with its payment banner, so decided-but-unresolved charges stay visible in Open too until they are resolved.

## Data and persistence

Seed data lives in `assets/fixtures/maintenance.json`. The repository maps it into typed domain entities and overlays the student's decisions, which are stored through `SharedPreferences` as small versioned JSON payloads under `charge_action_<id>` keys. Decisions survive an app or browser restart; unreadable or future-version payloads are skipped so a bad entry can never break loading. The fixture itself stays immutable, which keeps the demo repeatable and leaves one clear seam for a real backend.

In production I would replace `FixtureMaintenanceRepository` with a Dio-based implementation at the same interface — interceptors for auth and retry, DTO mapping as here — without touching the UI or application layers.

## Responsive and accessible behaviour

- Single column on mobile, bounded two-column layout on desktop; checked at 360×800, 768×1024, and 1440×1000 with no horizontal scrolling.
- Light and dark themes share one set of colour tokens; the app follows the system theme.
- Keyboard: the web flow is fully navigable, the evidence viewer supports arrow keys and Escape, and tapping a thumbnail opens a full-screen viewer with pinch zoom on touch and double-click zoom with a mouse.
- Screen readers get descriptive labels on interactive elements, live regions for status changes, and numbered evidence images; decorative imagery is excluded.
- Performance: const constructors throughout, lazily built lists, WebP assets, and money handled as integer minor units.
- All user-facing strings live in `lib/l10n/app_en.arb`; English is the implemented locale.

## Tests and CI

Run the unit, application, widget, and golden suites with coverage:

```bash
flutter test --coverage test
```

Run everything, including the real-Chrome integration flows:

```bash
./tool/test_all.sh
```

The browser suite needs a ChromeDriver matching the installed Chrome on `PATH`; the script starts it on port 4444 if it isn't already running. Web integration tests run in release mode to avoid DWDS debug-protocol issues.

| Layer | What is verified |
|---|---|
| Domain | Deadline boundaries, legal and illegal transitions, reason validation |
| Data | Fixture mapping, persistence overlay, corrupt-payload handling, analytics events |
| Application | Loading, retry, accept, contest, and failure transitions |
| Widgets | Hub, inspection, charge, contest, router, semantics, responsive layouts |
| Goldens | Banner and charge card variants — mobile, desktop, and dark |
| Browser integration | Contest flow with restart persistence, and the accept flow, in real Chrome |

GitHub Actions runs formatting, analysis, the test suite, a Web release build, and an Android debug APK on every push, and uploads the web build and APK as artifacts. Golden tests run in a separate macOS job because the reference images are rendered on macOS; comparing on the same OS keeps them pixel-exact instead of hiding differences behind a diff tolerance.

## Interpretations and trade-offs

- The accepted banner's **Pay** action explains that payment sits outside this module, as do "Raise Task", the inventory report, and the other bottom-navigation areas. They render as the mock shows but lead to a scoped-demo notice rather than invented workflows.
- Accept and Contest are deliberately irreversible in this client. A real product would treat the server as the authority: authenticated commands, idempotency, and an audit trail.
- The hub has no back control because it is the app's root route; the inner screens all have one.
- Booking dates render in the locale format (`Sep 1, 2026`) rather than the mock's `MM/DD/YYYY`, which I consider a small readability improvement for a UK product.
- Local persistence demonstrates restart behaviour; it is not authoritative financial storage.
- Analytics go to an injected in-memory sink; a production adapter would add consent handling, batching, and a real provider.
- Web and Android are the delivered targets. The Dart code is platform-neutral, but I have not included or tested an iOS runner in this submission.

## Tools

I used AI coding assistants (OpenAI Codex and Anthropic Claude Code) while building this — mostly for scaffolding, test boilerplate, and debugging — alongside the usual IDE tooling. The architecture, the lifecycle rules, the brief interpretations above, and the final review of every change are mine, and I'm happy to walk through or modify any part of the code. No AI runs inside the app; the charge lifecycle is deterministic Dart covered by the test suite. The three demo images (the property header and the two wardrobe photos) are AI-generated originals rather than photographs.
