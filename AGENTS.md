# Agent Notes

- Preserve the `bounded-cache-core` `no_std` functional-core boundary. The core owns every deterministic retention decision from supplied values.
- Keep locks, counters, arenas, allocations, and payload release in the standard shell.
- Release payloads only after the guard releases. Never run user destructors inside the synchronization boundary.
- Keep every bound explicit: capacity, promotion threshold, and watermarks must be supplied values. Add no implicit default limit.
- Use named constants for every nontrivial numeric value.
- Add positive and negative tests together, for every decision and plan.
- Add no sibling-path dependencies to consumers. Adoption requires an exact published Git revision.
- Run Cargo tests, Clippy, formatting, the core wasm check, and `nix flake check` before release claims.
- Do not push unless explicitly requested.
