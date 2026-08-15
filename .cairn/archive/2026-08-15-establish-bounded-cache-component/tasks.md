## Phase 1: Core decisions

- [x] [serial] Implement the deterministic retention core: eviction target, promotion disposition, watermark trim plans, free-list transitions, and deferred-release plans from supplied values. r[bounded_cache.retention.policy] r[bounded_cache.retention.watermark] r[bounded_cache.retention.deferral]
- [x] [serial] Implement explicit capacity and arena planning math. Add no implicit default bounds. r[bounded_cache.retention.arena]
- [x] [serial] Implement the deterministic avalanche mixer for shard routing over the supplied key hash. r[bounded_cache.retention.policy]

## Phase 2: Standard shell

- [x] [depends:bounded_cache.retention.arena] Implement the pre-allocated arena with a free list so the retention hot path performs no runtime allocation. r[bounded_cache.retention.arena]
- [x] [depends:bounded_cache.retention.policy] Implement shard routing and per-shard synchronization for short exclusive sections. r[bounded_cache.retention.policy]
- [x] [depends:bounded_cache.retention.deferral] Execute deferred-release plans strictly after the guard releases, with no user destructor inside the synchronization boundary. r[bounded_cache.retention.deferral]
- [x] [serial] Implement optional watermark-trimming cycles that call the same core decisions. r[bounded_cache.retention.watermark]

## Phase 3: Fixtures and evidence

- [x] [parallel] Add positive fixtures for eviction order, promotion at and below threshold, in-bounds watermark plans, free-list invariants, and deferred-release ordering. r[bounded_cache.retention.verification]
- [x] [parallel] Add negative and boundary fixtures for missing bounds, reversed watermarks, zero capacity, single slot, threshold 0 and 100, and boundary over-claims. r[bounded_cache.retention.verification]
- [x] [serial] Document the claim boundary and required non-claims in `README.md` and `AGENTS.md`. r[bounded_cache.retention.boundary]
- [x] [serial] Run no-std, wasm, workspace, Clippy, Cairn, and Nix checks, then record evidence. r[bounded_cache.retention.verification]
