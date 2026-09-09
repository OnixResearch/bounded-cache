# Scan Resistance Fixtures Specification

## Purpose

Prove scan resistance of Bounded Cache's deterministic retention policy through adversarial workload fixtures adapted from the komora-io cache-advisor design, without importing that crate.

## Requirements

### Requirement: Adversarial scan fixtures exist [r[bounded_cache.scan_resistance.fixtures]]

The test suite MUST include full-sweep, repeated partial-sweep, scan-with-revisit, and watermark-interaction fixture families over recorded traces, each asserting the declared retention and promotion outcomes.

#### Scenario: Full sweep

- GIVEN a hot set resident and a trace sweeping every key once in key order
- WHEN the trace replays
- THEN the declared retention outcome for the hot set MUST hold

#### Scenario: Repeated partial sweep

- GIVEN a hot set outside a fixed band and a trace sweeping that band repeatedly
- WHEN the trace replays
- THEN the hot set MUST stay resident within declared bounds

### Requirement: No komora-io code is imported [r[bounded_cache.scan_resistance.boundary]]

The change MUST NOT add a dependency edge or vendored code. Fixture comments MUST cite the design source, and no concurrent-LRU parity MUST be claimed.

#### Scenario: Dependency classification

- GIVEN the workspace dependency graph after the change
- WHEN classification runs
- THEN no komora-io package MUST appear

#### Scenario: Over-claim rejected

- GIVEN documentation claims cache-advisor parity
- WHEN boundary verification runs
- THEN the claim MUST fail verification

### Requirement: Fixtures stay deterministic [r[bounded_cache.scan_resistance.verification]]

Every fixture MUST replay a recorded trace and MUST produce identical retention states across runs. Traces that defeat a naive recency policy MUST NOT defeat the owned policy.

#### Scenario: Determinism replay

- GIVEN one trace replayed twice
- WHEN both runs complete
- THEN the retention states MUST be identical

#### Scenario: Adversarial trace

- GIVEN a trace constructed to evict a hot set under naive recency
- WHEN the owned policy processes it
- THEN the declared retention outcome MUST hold
