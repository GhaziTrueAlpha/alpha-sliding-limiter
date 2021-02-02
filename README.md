# SlidingLimiter: per-key sliding-window rate limiter for OTP

> Bursty callers slip through fixed-window rate limiters by firing at window edges. SlidingLimiter keeps a per-key sliding window log inside a gen_server, returns remaining quota or an exact retry-after delay, injects the clock for deterministic tests, and sweeps stale keys on a timer.

**Stack:** Erlang

**Status:** v0.3.0 development checkpoint (2021-02-02)

## Recent checkpoints
- v0.1.0 (2020-01-09): bootstrap rate_window gen_server with fixed allow counting
- v0.2.0 (2021-01-26): store per-key timestamp logs and prune entries older than the window
- v0.3.0 (2021-02-02): prepare add injectable clock option and remember each key window size implementation notes in DEVLOG

## Next milestone
- v0.4.0: add injectable clock option and remember each key window size
