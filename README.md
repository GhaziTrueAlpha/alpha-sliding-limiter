# SlidingLimiter: per-key sliding-window rate limiter for OTP

> Bursty callers slip through fixed-window rate limiters by firing at window edges. SlidingLimiter keeps a per-key sliding window log inside a gen_server, returns remaining quota or an exact retry-after delay, injects the clock for deterministic tests, and sweeps stale keys on a timer.

**Stack:** Erlang

**Status:** v0.13.0 development checkpoint (2026-04-17)

## Recent checkpoints
- v0.8.0 (2024-02-07): validate sweep and clock options during init
- v0.9.0 (2024-02-12): summarize add rw_sup supervisor and named limiter startup option implementation notes in DEVLOG
- v0.10.0 (2024-08-18): add rw_sup supervisor and named limiter startup option
- v0.11.0 (2026-04-06): harden snapshot pruning, retry floor, and unknown call responses
- v0.12.0 (2026-04-10): capture add eunit tests for limit exhaustion and exact retry-after implementation notes in DEVLOG
- v0.13.0 (2026-04-17): refine add eunit tests for limit exhaustion and exact retry-after implementation notes in DEVLOG

## Next milestone
- v0.14.0: add eunit tests for limit exhaustion and exact retry-after
