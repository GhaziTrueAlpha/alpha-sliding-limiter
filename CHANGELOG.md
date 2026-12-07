# Changelog

All notable milestones for this project. Versions match the commit timeline.

## v0.1.0 — 2020-01-09

- bootstrap rate_window gen_server with fixed allow counting

## v0.2.0 — 2021-01-26

- store per-key timestamp logs and prune entries older than the window

## v0.3.0 — 2021-02-02

- prepare add injectable clock option and remember each key window size implementation notes in DEVLOG

## v0.4.0 — 2022-03-18

- add injectable clock option and remember each key window size

## v0.5.0 — 2023-03-24

- add delete, gc, snapshot, and stop management APIs

## v0.6.0 — 2023-03-30

- outline schedule periodic sweep timer to evict stale keys implementation notes in DEVLOG

## v0.7.0 — 2024-01-27

- schedule periodic sweep timer to evict stale keys

## v0.8.0 — 2024-02-07

- validate sweep and clock options during init

## v0.9.0 — 2024-02-12

- summarize add rw_sup supervisor and named limiter startup option implementation notes in DEVLOG

## v0.10.0 — 2024-08-18

- add rw_sup supervisor and named limiter startup option

## v0.11.0 — 2026-04-06

- harden snapshot pruning, retry floor, and unknown call responses

## v0.12.0 — 2026-04-10

- capture add eunit tests for limit exhaustion and exact retry-after implementation notes in DEVLOG

## v0.13.0 — 2026-04-17

- refine add eunit tests for limit exhaustion and exact retry-after implementation notes in DEVLOG

## v0.14.0 — 2026-09-11

- add eunit tests for limit exhaustion and exact retry-after

## v0.15.0 — 2026-10-13

- test sliding expiry as timestamps age out one by one

## v0.16.0 — 2026-10-22

- tighten test per-key isolation, delete, badarg, unknown calls, and manual gc implementation notes in DEVLOG

## v0.17.0 — 2026-11-15

- test per-key isolation, delete, badarg, unknown calls, and manual gc

## v0.18.0 — 2026-11-24

- prepare cancel sweep timer on terminate and test timer sweep plus supervisor child implementation notes in...

## v1.0.0 — 2026-12-07

- cancel sweep timer on terminate and test timer sweep plus supervisor child

## License

MIT © 2026 Alpha Insiders
