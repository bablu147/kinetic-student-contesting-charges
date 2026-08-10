# Kinetic Student — Contesting Charges

A production-minded Flutter take-home implementation by Bablu Gupta. It turns the supplied charge-contesting brief into a responsive Maintenance Hub, inspection report, charge review, and contest workflow for Web and Android.

The important product rule is explicit: an outstanding charge can be accepted or contested during its 30-day grace period; at the exact deadline, an untouched charge is automatically accepted.

<p align="center">
  <img src="docs/images/maintenance_hub_desktop.jpg" width="720" alt="Maintenance Hub desktop layout">
</p>

<p align="center">
  <img src="docs/images/maintenance_hub_mobile.jpg" width="280" alt="Maintenance Hub mobile layout">
</p>

## One-minute quick start

Prerequisites: Flutter 3.44 or newer and a Chrome or Android target.

```bash
flutter pub get
flutter run -d chrome
```

The demo opens at `/maintenance`. Select the outstanding Wardrobe charge, inspect its evidence, then choose **Accept** or **Contest**. A contest reason must contain 10–500 non-whitespace characters.

For Android:

```bash
flutter devices
flutter run -d <android-device-id>
```

Release/build commands:

```bash
flutter build web --release
flutter build apk --debug
```

## Architecture

The project uses a feature-first layered architecture. It keeps business rules independent of Flutter while avoiding ceremony that would be disproportionate for a focused take-home.

```mermaid
flowchart TD
  P["Presentation\nScreens and widgets"] --> A["Application\nBloc and Cubit state"]
  A --> D["Domain\nEntities, lifecycle rules, repository contracts"]
  X["Data\nFixture DTOs, repository, SharedPreferences, analytics"] -. "implements contracts" .-> D
  M["main.dart\nComposition root"] --> P
  M --> X
```

- `presentation`: responsive Material UI, routing surfaces, accessibility semantics, and localization lookups.
- `application`: `MaintenanceBloc`, `ChargeCubit`, and `ContestChargeCubit`; each owns one user workflow and exposes explicit loading, success, and failure states.
- `domain`: immutable Freezed entities, repository interfaces, deadline transitions, and contest validation. It has no Flutter UI dependency.
- `data`: JSON fixtures, DTO mapping, repository implementation, local action persistence, and an analytics boundary.
- `main.dart`: the composition root that wires concrete data services to the application.

The dependency direction is deliberate: presentation depends on application, application depends on domain, and data implements domain contracts. That gives the interview-sized app clean seams for unit tests and a future API-backed repository without splitting it into unnecessary packages.

## Charge lifecycle

| Current status | Trigger | Result | Visible in demo |
|---|---|---|---|
| Outstanding | Student accepts | Accepted, student timestamp recorded | Open |
| Outstanding | Student submits a valid reason | Contested, reason and timestamp recorded | Open |
| Outstanding | Clock reaches the exact 30-day deadline | Accepted, deadline source recorded | Open |
| Accepted or Contested | Any repeated action | Rejected by the domain service | Open, read-only |
| Resolved and paid | Operator fixture | Terminal historical record | History |

`ChargeLifecycleService` owns these transitions. Deadline evaluation is deterministic and clock-injected, so edge cases just before, at, and after the deadline are directly unit tested.

## Data and persistence

The supplied scenario is represented by `assets/fixtures/maintenance.json`. The repository maps that fixture into typed domain objects and overlays student decisions as versioned JSON payloads stored with `SharedPreferences` under `charge_action_<id>` keys.

This means an accepted or contested decision survives app and browser restarts. The fixture remains immutable, which keeps the demo repeatable and leaves a clear replacement seam for an HTTP or database repository.

## Responsive and accessible behavior

- Mobile uses a single-column flow with scroll-safe evidence and actions.
- Tablet expands cards while keeping touch targets and line lengths comfortable.
- Desktop uses a bounded two-column layout rather than stretching content edge to edge.
- Light and dark system themes share semantic color tokens.
- Keyboard activation is supported for navigation and decision actions on Web.
- Important controls have descriptive semantics, status changes use live regions, evidence has numbered labels, and decorative imagery is excluded from screen readers.
- All user-facing strings are routed through Flutter localization resources; English is the implemented locale.

The final visual QA covered 360×800, 768×1024, and 1440×1000 viewports, keyboard navigation, deep-link refresh, dark mode, and browser console errors.

## Tests and CI

Run unit, application, widget, and golden tests with coverage:

```bash
flutter test --coverage test
```

Run the complete local suite, including the real-Chrome flows:

```bash
./tool/test_all.sh
```

The browser suite requires a ChromeDriver compatible with the installed Chrome and available on `PATH`. The script starts it on port 4444 when needed. Flutter Web integration tests run in release mode to avoid local DWDS/Chrome debug-protocol incompatibilities.

| Layer | What is verified |
|---|---|
| Domain | Deadline boundaries, legal transitions, validation, and immutability |
| Data | Fixture mapping, persistence overlay, analytics events, and failures |
| Application | Loading, retry, accept, contest, and failure state transitions |
| Widgets | Hub, inspection, charge, contest, router, accessibility, and responsive layouts |
| Goldens | Mobile, desktop, and dark status components |
| Browser integration | Contest plus restart persistence, and accept flow in real Chrome |

GitHub Actions enforces formatting, static analysis, the full test suite, Web release build, and Android debug APK build. Local verification runs the automated unit/widget/golden checks plus two browser journeys.

## Brief interpretations

- The brief names Open and History tabs but does not completely specify where Accepted and Contested records belong. This implementation keeps Outstanding, Accepted, and Contested in **Open** because they still require operational follow-up; only the terminal Resolved/Paid state appears in **History**.
- “30 days” is implemented as `raisedAt + 30 days`. At that exact instant—not after the next calendar day—the charge becomes accepted.
- Accept and Contest are intentionally irreversible in the client. A real product should require an authenticated server command and return an authoritative status.
- The historical fixture represents operator-resolved records. Operator resolution/payment controls are outside this student-facing brief.
- “Raise Task” and the other bottom-navigation areas are visible for information architecture continuity, but show a scoped-demo message instead of inventing workflows not requested by the brief.

## Trade-offs and production next steps

- The app is offline-first demo code: there is no authentication, backend API, payment provider, or cross-device synchronization.
- Local persistence is appropriate for demonstrating restart behavior, not authoritative financial state. Production transitions need server-side idempotency, audit history, authorization, and conflict handling.
- Analytics are represented by an injected in-memory boundary; a production adapter would add consent, batching, and a real provider.
- English is the only translated locale even though the localization seam is established.
- Web and Android runners are delivered and verified. The Flutter feature code is platform-neutral, but an iOS host runner/signing build is not included in this submission.
- A backend-connected version should add API contract tests, visual regression review in CI, and device-level accessibility checks with TalkBack and VoiceOver.

## AI-assisted engineering, human-owned decisions

Codex was used openly as an engineering accelerator for requirement mapping, design alternatives, bounded implementation, test scaffolding, debugging support, and QA. Bablu Gupta retained ownership of the product interpretation, layered architecture, charge-lifecycle invariants, review decisions, and final verification.

The safety-critical charge workflow is deterministic Dart: no AI model runs inside the app or decides whether a charge is accepted or contested. Legal transitions, deadline handling, validation, and typed failures live in the domain layer and are checked by unit, widget, golden, and browser evidence. A manual physical-device launch was also observed during the session; it is not a durable CI artifact.

The optional [AI-assisted engineering evidence](docs/ai-assisted-engineering.md) records the collaboration contract, human decisions, safety case, limitations, original image prompts, and clearly labelled estimates of time and token use. Exact historical token metering was unavailable, so the document avoids false precision.

For the interview presentation, use the focused three-minute script in [`docs/walkthrough.md`](docs/walkthrough.md).
