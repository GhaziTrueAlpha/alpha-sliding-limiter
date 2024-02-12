# SlidingLimiter: per-key sliding-window rate limiter for OTP

> Bursty callers slip through fixed-window rate limiters by firing at window edges. SlidingLimiter keeps a per-key sliding window log inside a gen_server, returns remaining quota or an exact retry-after delay, injects the clock for deterministic tests, and sweeps stale keys on a timer.

**Stack:** Erlang

**Status:** v0.9.0 development checkpoint (2024-02-12)

## Recent checkpoints
- v0.4.0 (2022-03-18): add injectable clock option and remember each key window size
- v0.5.0 (2023-03-24): add delete, gc, snapshot, and stop management APIs
- v0.6.0 (2023-03-30): outline schedule periodic sweep timer to evict stale keys implementation notes in DEVLOG
- v0.7.0 (2024-01-27): schedule periodic sweep timer to evict stale keys
- v0.8.0 (2024-02-07): validate sweep and clock options during init
- v0.9.0 (2024-02-12): summarize add rw_sup supervisor and named limiter startup option implementation notes in DEVLOG

## Next milestone
- v0.10.0: add rw_sup supervisor and named limiter startup option
