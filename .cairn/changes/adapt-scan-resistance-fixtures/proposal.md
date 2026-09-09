## Why

Bounded Cache owns bounded memory retention with deterministic eviction and promotion, free-list integrity, watermark hysteresis, and deferred-drop ordering. Its adversary model includes scan workloads that stream once over the full key space. Deterministic policy is only trustworthy if scan resistance is demonstrated, not assumed.

The komora-io audit (2026-09-09) reviewed `cache-advisor`, a scan-resistant concurrent lazy LRU, and rejected it as a dependency: bounded-cache owns deterministic eviction, and a concurrent lazy policy would weaken that claim. The audit kept one transfer: the scan-resistance test construction. This change adapts that construction as fixtures against bounded-cache's own policy, without importing the crate.

## What Changes

- Add adversarial scan fixtures: sequential full-key-space sweeps, repeated partial sweeps, and scan-mixed-with-revisit workloads.
- Assert the declared retention outcomes for each fixture: what stays resident, what evicts, and the promotion decisions.
- Keep the fixtures deterministic; identical workload traces must produce identical retention states.
- Record the design borrowing in the fixture comments with the komora-io source reference; add the reference under `## References` in `README.md`.

## Impact

Immediate outcome: scan resistance becomes a checked property of the owned policy. Durable capability contribution: an adversarial workload suite reusable for any future policy change. Maintenance owner: this repository. Repeatability evidence: fixtures replay workload traces deterministically and assert exact retention states.

## Dependencies

None. The komora-io `cache-advisor` repository is a design reference only; no code is imported and no dependency edge is added.

## Non-goals

- Do not add `cache-advisor` or any komora-io dependency.
- Do not change eviction, promotion, hysteresis, or deferred-drop semantics.
- Do not claim equivalence with concurrent LRU behavior.
- Do not relax determinism requirements for any fixture.
