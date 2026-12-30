# Dummy Bank

A small retail banking demo: splash, login, account summary, bottom tabs and a customer profile. "Dummy Bank" is a made-up brand.

## Running it

Requires Xcode 16 or later. The app targets iOS 17 and has no third-party dependencies.

1. Open `DummyBank.xcodeproj`
2. Select the `DummyBank` scheme and an iPhone simulator
3. Run with `Cmd+R`, test with `Cmd+U`

Log in with `testuser` / `Password123`.

To run on a device, choose your team under Signing & Capabilities for the app target.

## Architecture

Clean Architecture with MVVM. Dependencies point towards the domain layer.

| Folder | Contents |
| --- | --- |
| `App` | Entry point, `AppContainer` (builds the object graph) and `RootView` (splash, login or tabs) |
| `Domain` | Entities, repository protocols and use cases |
| `Data` | HTTP client, DTOs and repository implementations |
| `Presentation` | SwiftUI views, view models and session state, grouped by feature |

A request flows like this:

`HomeView` → `AccountOverviewViewModel` → `GetAccountOverviewUseCase` → `CustomerRepository` / `AccountRepository`

## Key decisions

- **SwiftUI and `@Observable`** keep view state simple and avoid Combine boilerplate.
- **URLSession with async/await** is enough for a single GET request, so Alamofire wasn't needed.
- **Initializer injection** through `AppContainer`. Repositories and the HTTP client are protocols, so tests can replace them. Use cases are plain structs because their dependencies are already replaceable.
- **One shared view model for Home and Profile.** It is created after login and owned by the tab view, so switching tabs doesn't trigger another request and logging out discards the customer data.
- **DTOs are separate from entities**, so a change in the API response stays inside the data layer.
- **The launch screen is static.** `SplashView` matches it and fades into Login as soon as the app is ready, with no timer.
- **A failed pull to refresh keeps the current data** and shows an alert. A failed first load shows an error with a retry button.

## Extras

Logout, pull to refresh, account details, retry, in-memory session, dark mode, Dynamic Type and VoiceOver labels, and one UI test.

## Tests

- `DummyBankTests` covers login validation, loading, failure and retry, refresh, the single fetch, and decoding. It uses mocks and doesn't touch the network.
- `DummyBankUITests` covers login, tab selection and logout. The launched app does call the live API, but the test doesn't depend on the response.

## Limitations

- Credentials, account numbers and balances are mocked locally.
- The first user returned by the API is always treated as the signed-in customer.
- The session lives in memory, so relaunching the app returns to Login.
- Payments and Cards are placeholders.
- Text is in English only and isn't localised.
