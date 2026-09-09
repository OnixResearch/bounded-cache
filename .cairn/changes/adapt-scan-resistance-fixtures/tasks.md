## Fixtures

- [ ] [serial] Add the full-sweep, repeated partial-sweep, scan-with-revisit, and watermark-interaction fixture families with recorded traces. r[bounded_cache.scan_resistance.fixtures]
- [ ] [serial] Assert the declared retention and promotion outcomes for every family. r[bounded_cache.scan_resistance.fixtures]
- [ ] [serial] Cite the komora-io cache-advisor design as the source of the scan-workload construction in fixture comments. r[bounded_cache.scan_resistance.fixtures]

## Boundary

- [ ] [serial] Document that no komora-io code is imported, no dependency edge exists, and no concurrent-LRU parity is claimed. r[bounded_cache.scan_resistance.boundary]

## Verification

- [ ] [parallel] Add determinism assertions replaying each trace twice with identical retention states. r[bounded_cache.scan_resistance.verification]
- [ ] [parallel] Add negative cases where naive-LRU-defeating traces must not defeat the owned policy. r[bounded_cache.scan_resistance.verification]
- [ ] [serial] Run package, workspace, Clippy, Cairn, and Nix checks; append the komora-io reference under `## References` in `README.md`; document non-claims. r[bounded_cache.scan_resistance.verification]
