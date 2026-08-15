## Why

The OnixResearch stack owns bounded mechanisms for process execution, tree
copying, HTTP, and observability. It has no bounded retention mechanism for
concurrent in-memory caches.

UCAN, Basalt, Animus, and Lattice consumers must currently grow unbounded or
hand-roll eviction. Hand-rolled eviction couples policy with locks and skips
positive and negative evidence.

## What Changes

- Establish `bounded-cache-core`, a `no_std` pure core that owns deterministic
  retention decisions from supplied values.
- Establish the standard shell crate `bounded-cache` for shards,
  synchronization, pre-allocated arenas, counters, deferred release, and
  optional trimming.
- Define the evidence claim boundary and required non-claims.
- Record the reviewed Apache-2.0 reference in `README.md` with its source and
  license notice.
- Add positive, negative, and boundary fixtures for every declared decision.

## Impact

- **Files**: the two crates, `README.md`, `AGENTS.md`, `flake.nix`, `cairn-policy/`,
  and this lifecycle package.
- **Testing**: Cargo tests, Clippy, formatting, the core `no_std` wasm check,
  Cairn validation and gates, and `nix flake check`.

## Dependencies

Reviewed reference: `adanil-code/LRUHashTable`
(<https://github.com/adanil-code/LRUHashTable>) under Apache-2.0.

Adjacent stack mechanisms with distinct claim boundaries:
`bounded-exec` explicit-resource-watermark admission and `host-control`
watermark-shedding-policy.

## Non-goals

- Do not claim parity or equivalence with the reference implementation.
- Do not require NUMA-affinity allocation in the first release.
- Do not implement a kernel-mode variant now.
- Do not move scheduling or background work into the core.
- Do not add implicit default bounds.
