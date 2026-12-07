# SlidingLimiter: per-key sliding-window rate limiter for OTP

Bursty callers slip through fixed-window rate limiters by firing at window edges. SlidingLimiter keeps a per-key sliding window log inside a gen_server, returns remaining quota or an exact retry-after delay, injects the clock for deterministic tests, and sweeps stale keys on a timer.

**Stack:** Erlang  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Per-key sliding window log with exact retry-after milliseconds instead of coarse fixed buckets
- Injectable millisecond clock plus manual gc and read-only snapshot APIs for deterministic testing
- Periodic sweep timer with timer handle cancellation on terminate to avoid stale messages
- Supervisor helper for starting a named limiter under an OTP supervision tree

## Quick start
```bash
erlc -o ebin src/rate_window.erl src/rw_sup.erl test/rate_window_tests.erl; erl -noshell -pa ebin -eval "eunit:test(rate_window_tests, [verbose])" -s init stop
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `docs/DEVLOG.md`
- `src/rate_window.erl`
- `src/rw_sup.erl`
- `test/rate_window_tests.erl`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
