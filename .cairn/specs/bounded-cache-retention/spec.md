# Bounded Cache Retention Specification

## Purpose

Defines the `bounded-cache-retention` capability.

## Requirements

### Requirement: Explicit arena and capacity

r[bounded_cache.retention.arena] The core MUST require an explicit capacity. The shell MUST back the cache with a pre-allocated arena and free list so the retention hot path performs no runtime allocation. The arena MUST never hold more active entries than its declared capacity.

#### Scenario: Operator supplies an explicit capacity

r[bounded_cache.retention.arena.capacity]
- GIVEN an operator supplies an explicit capacity for a new cache
- WHEN the shell builds the arena
- THEN the arena MUST allocate exactly to that capacity
- AND no implicit default capacity MUST be assumed

#### Scenario: Retention exceeds capacity

r[bounded_cache.retention.arena.overfill]
- GIVEN the arena is at its declared capacity
- WHEN an insertion requires a slot
- THEN the shell MUST reuse a free or evicted slot
- AND the active entry count MUST stay at or below capacity

### Requirement: Deterministic retention decisions

r[bounded_cache.retention.policy] The core MUST decide eviction and promotion from supplied values only. It MUST read no clock, memory, or scheduler state. The promotion decision MUST honor an explicit threshold where 0 means strict LRU and 100 means FIFO. Shard routing MUST apply a deterministic avalanche step to the supplied key hash.

#### Scenario: Strict LRU promotion

r[bounded_cache.retention.policy.strict_lru]
- GIVEN a threshold of 0 and a node now qualifies as most recently used
- WHEN the core evaluates promotion
- THEN the node MUST promote

#### Scenario: FIFO promotion

r[bounded_cache.retention.policy.fifo]
- GIVEN a threshold of 100 and any node age
- WHEN the core evaluates promotion
- THEN the node MUST NOT promote

#### Scenario: Core reads environmental state

r[bounded_cache.retention.policy.no_env]
- GIVEN an implementation reads a clock, memory, or scheduler state
- WHEN the core purity check runs
- THEN that implementation MUST fail the check

### Requirement: Watermarked trim plans

r[bounded_cache.retention.watermark] The core MUST produce trim plans from explicit high and low watermarks. A plan MUST trim when the observed count is above the high watermark and MUST stop at or below the low watermark. The shell MUST NOT invent watermarks.

#### Scenario: Count above the high watermark

r[bounded_cache.retention.watermark.above]
- GIVEN an observed count above the high watermark
- WHEN the core builds a trim plan
- THEN the plan MUST select eviction targets
- AND trimming MUST stop at or below the low watermark

#### Scenario: Count at or below the high watermark

r[bounded_cache.retention.watermark.below]
- GIVEN an observed count at or below the high watermark
- WHEN the core builds a trim plan
- THEN the plan MUST trim nothing

### Requirement: Deferred release ordering

r[bounded_cache.retention.deferral] The core MUST return release plans so the shell drops payloads after it releases the guard. The shell MUST NOT run user destructors inside the synchronization boundary.

#### Scenario: Payload evicted under contention

r[bounded_cache.retention.deferral.contention]
- GIVEN a node is evicted while other threads wait
- WHEN the shell processes the release plan
- THEN the guard MUST be released first
- AND the payload MUST drop only after release

#### Scenario: Destructor inside the boundary

r[bounded_cache.retention.deferral.internal_drop]
- GIVEN user destructor code runs inside the synchronization boundary
- WHEN the deferral contract is verified
- THEN that placement MUST fail the contract

### Requirement: Claim boundary

r[bounded_cache.retention.boundary] The component MUST NOT claim payload correctness, cache-freshness, throughput, or key-distribution quality. Those claims remain consumer-owned.

#### Scenario: Consumer over-claims retention evidence

r[bounded_cache.retention.boundary.overclaim]
- GIVEN a consumer or document claims freshness or correctness from the cache
- WHEN the claim boundary is verified
- THEN the claim MUST fail unless the consumer owns it

### Requirement: Fixture coverage

r[bounded_cache.retention.verification] Positive, negative, and boundary fixtures MUST cover every decision, the deferred-release contract, and the claim boundary.

#### Scenario: Complete focused matrix passes

r[bounded_cache.retention.verification.matrix]
- GIVEN decisions, fixtures, documentation, and dependency evidence are complete
- WHEN focused no-std, wasm, workspace, Clippy, Cairn, and Nix verification runs
- THEN in-bounds inputs MUST behave as declared
- AND every missing-bound, reversed-watermark, boundary, or over-claim input MUST fail as declared
