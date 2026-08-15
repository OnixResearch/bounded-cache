//! Standard-library sharded shell for bounded concurrent cache retention.
//!
//! This crate is the imperative shell. It owns:
//!
//! - shard routing and per-shard synchronization;
//! - atomic active-count telemetry;
//! - pre-allocated node arenas and free lists (zero hot-path allocation);
//! - deferred drop: payload releases happen strictly after the guard
//!   releases, per the plan produced by `bounded-cache-core`;
//! - optional watermark-trimming worker cycles.
//!
//! All retention decisions come from the pure core. The shell never decides
//! policy and never reads a clock to choose an eviction target.

#![deny(missing_docs)]

/// Returns the placeholder workspace marker.
///
/// The component change defines and implements the sharded shell in this
/// crate. This stub exists so the crate builds while the change is open.
#[must_use]
pub fn placeholder() -> &'static str {
    "bounded-cache-sharded-shell"
}
