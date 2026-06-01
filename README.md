### Layers
- **Presentation** — Flutter widgets, BLoC consumers. Zero business logic.
- **Domain** — Use cases, entities, abstract repository contracts.
- **Data** — API clients, local DB, repository implementations.

---

## Modules Implemented

| Module | Feature | Status |
|--------|---------|--------|
| 1 | Live Exchange Rate Dashboard | ✅ |
| 2 | Premium Fintech UI | ✅ |
| 3 | Beneficiary Management | ✅ |
| 4 | Transaction Timeline | ✅ |
| 5 | Realtime Rate Simulation | ✅ |
| 6 | Security & Fintech Readiness | ✅ |
| 7 | Performance (1000+ records) | ✅ |

---

## Key Packages & Decisions

| Package | Purpose | Why |
|---------|---------|-----|
| `flutter_bloc` | State management | Predictable, testable, scales well |
| `dio` | HTTP client | Interceptors, error handling, timeout support |
| `hive` / `isar` | Local persistence | Fast, NoSQL, offline-first |
| `flutter_secure_storage` | Secure data | Keychain/Keystore backed storage |
| `local_auth` | Biometric lock | Native fingerprint/Face ID |
| `get_it` | Dependency injection | Simple service locator pattern |
| `intl` | Currency formatting | Handles locale-aware formatting |
| `freezed` | Immutable state/models | Eliminates boilerplate, enforces immutability |

---

## Exchange Rate API

**Provider:** `frankfurter.app` (free, no key required)  
**Endpoint:** `https://api.frankfurter.app/latest?from=USD&to=INR`  
**Refresh:** Rates auto-refresh every 30 seconds. A stale indicator
is shown if the last fetch is older than 30s.

---

## Fee Calculation Logic

Fee rules are defined in `FeeConfig` (not hardcoded in UI):

| Condition | Fee |
|-----------|-----|
| Amount < 100 | Flat $2.50 |
| 100–999 | 1.5% |
| ≥ 1000 | 0.8% |
| Weekend transfer | +1% surcharge |
| Same currency | Flat $1.00 |

---

## Precision Handling

All monetary calculations use Dart's `decimal` package to avoid
IEEE 754 floating-point errors. Rounding follows **half-up** strategy.
Display formatting uses `NumberFormat.currency()` from `intl`.

---

## Security

- Sensitive fields (account numbers, transaction IDs) are masked: `XXXXXX1298`
- Session tokens and beneficiary data stored via `flutter_secure_storage`
- App protected by biometric / PIN lock on resume

---

## Performance

- Transaction list uses `ListView.builder` (lazy rendering)
- Pagination implemented: 20 items per page
- BLoC granularity kept tight — no widget-level state in list items
- `const` constructors used throughout static widgets
- Tested with 1000+ mock transaction records without frame drops

---

## Dark Mode

Theme preference persisted locally using `SharedPreferences`.
Toggleable from the settings screen.

---

## Tradeoffs & Assumptions

- Used `frankfurter.app` as it requires no API key, suitable for demo;
  a production build would use a paid provider (e.g., Fixer.io, CurrencyAPI).
- Websocket simulation (Module 5) uses a local `Stream` with `Timer.periodic`
  to simulate rate fluctuation, since no free public FX websocket was available.
- Beneficiary bank validation logic uses IBAN/account length rules per country;
  not connected to a real bank verification API.
- Biometric lock falls back to PIN if device doesn't support biometrics.

---

## Known Limitations

- No real backend — all transfer flows are simulated.
- Offline mode shows cached data but cannot submit new transactions.
- Limited to ~30 currencies (frankfurter.app coverage).

---

## How to Run

```bash
flutter pub get
flutter run
```

> Minimum Flutter SDK: 3.x  
> Tested on: Android (API 30+), iOS 15+

---

## App Details

Screen Recording : https://drive.google.com/file/d/1P0WVnH8wtaqIyaW5xXz3a98MzMHjpygs/view?usp=sharing
Apk link : https://drive.google.com/file/d/1eXfTOfQ_InkX9wQX8Dz0mt7RV2xphXs8/view?usp=sharing

---



*Built for ThoughtBox Machine Test — May 2026*
