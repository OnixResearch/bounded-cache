## Goals

- Establish the `no_std` pure retention core.
- Establish the standard sharded shell.
- Keep every bound explicit.
- Defer all payload release until after the synchronization boundary.
- Leave payload correctness and freshness to consumers.

## Core contract

The core accepts supplied values: capacity, active count, LRU and free-list
state, generation values, promotion threshold, and watermarks.

It returns deterministic decisions: eviction target, promotion disposition,
trim plan, free-list transition, and deferred-release plan.

It reads no clock, memory, or scheduler state.

## Retention policy

- Strict LRU at threshold 0; FIFO at threshold 100; lazy promotion in between.
- Promotion is a generation-delta decision over supplied values.
- Shard routing mixes the supplied key hash with a deterministic avalanche
  step before selection.
- Watermark trimming uses hysteresis: trim above a high watermark, stop at a
  low watermark, per shard.
- The core returns a release plan. The shell executes it after the guard
  releases.

## Shell contract

The shell owns shard routing, per-shard synchronization, atomic counts, the
pre-allocated arena, free-list execution, and release execution.

Optional background trimming calls the same core decisions.

## Verification

Positive coverage includes strict-LRU eviction order, promotion at and below
threshold, in-bounds watermark plans, free-list invariants, and
deferred-release ordering.

Negative coverage includes missing explicit bounds, reversed watermarks, and
boundary over-claims.

Boundary coverage includes zero capacity, single slot, threshold 0 and 100,
and arena capacity floors.
