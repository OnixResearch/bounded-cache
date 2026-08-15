//! `no_std` deterministic retention-policy core for bounded concurrent caches.
//!
//! This crate owns the pure, deterministic decisions a bounded cache needs:
//!
//! - explicit capacity and shard sizing math;
//! - free-list and LRU-chain link algebra over array indices;
//! - eviction-target selection from supplied LRU and free-list state;
//! - lazy promotion decisions from a supplied generation threshold;
//! - watermarked trim plans with hysteresis;
//! - deferred-drop plans that keep payload release outside the synchronization
//!   boundary;
//! - avalanche mixing of keys before shard routing.
//!
//! The core reads no clocks, performs no I/O, and holds no locks. All inputs
//! arrive as values; all outputs are decision structs or plans. The `std` shell
//! crate owns shards, locks, counters, allocations, and release execution.

#![no_std]
#![deny(missing_docs)]

/// Returns the placeholder workspace marker.
///
/// The component change defines and implements the concrete decision types in
/// this crate. This stub exists so the crate builds and its `no_std` boundary
/// stays under check while the change is open.
#[must_use]
pub fn placeholder() -> &'static str {
    "bounded-cache-core"
}
