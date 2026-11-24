# SlidingLimiter: per-key sliding-window rate limiter for OTP

> Bursty callers slip through fixed-window rate limiters by firing at window edges. SlidingLimiter keeps a per-key sliding window log inside a gen_server, returns remaining quota or an exact retry-after delay, injects the clock for deterministic tests, and sweeps stale keys on a timer.

**Stack:** Erlang

**Status:** v0.18.0 development checkpoint (2026-11-24)

## Recent checkpoints
- v0.13.0 (2026-04-17): refine add eunit tests for limit exhaustion and exact retry-after implementation notes in DEVLOG
- v0.14.0 (2026-09-11): add eunit tests for limit exhaustion and exact retry-after
- v0.15.0 (2026-10-13): test sliding expiry as timestamps age out one by one
- v0.16.0 (2026-10-22): tighten test per-key isolation, delete, badarg, unknown calls, and manual gc implementation notes in DEVLOG
- v0.17.0 (2026-11-15): test per-key isolation, delete, badarg, unknown calls, and manual gc
- v0.18.0 (2026-11-24): prepare cancel sweep timer on terminate and test timer sweep plus supervisor child implementation notes in...

## Next milestone
- v1.0.0: cancel sweep timer on terminate and test timer sweep plus supervisor child
