## Goals

- Prove scan resistance of the owned deterministic policy.
- Import test construction ideas only, never the crate.
- Keep every fixture deterministic.

## Fixture families

- Full sweep: touch every key once in key order, then revisit the pre-sweep hot set. Assert the hot set's retention outcome.
- Repeated partial sweep: sweep a fixed contiguous band repeatedly while a hot set lives outside it. Assert the hot set stays resident within the declared bounds.
- Scan-with-revisit: interleave one full sweep with periodic revisits of the hot set. Assert the promotion decisions match the declared policy.
- Watermark interaction: sweep until the high watermark trips and continue through hysteresis. Assert the retention state at each watermark transition.

## Determinism

Each fixture replays a recorded workload trace and asserts one exact retention state. No fixture reads clocks, thread scheduling, or random sources. Two runs of one trace must produce identical states.

## Boundary

The komora-io `cache-advisor` design is cited in fixture comments as the source of the scan-workload construction. No dependency edge, vendored code, or behavioral parity claim exists.

## Verification

Positive coverage: each family asserts the declared retention and promotion outcomes.

Negative coverage: traces that would defeat a naive LRU must not defeat the owned policy, and any deviation from the declared outcomes must fail the fixture.

Boundary coverage: determinism assertions replay each trace twice; no fixture may depend on insertion order of the workload beyond the trace itself.
