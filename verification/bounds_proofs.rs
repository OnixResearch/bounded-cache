//! Verus + Vermilion Lean 4 kernel-checked proofs for `bounded-cache-core`
//! (`crates/bounded-cache-core/src/bounds.rs` and `crates/bounded-cache-core/src/shards.rs`).
//!
//! Run with Vermilion (Lean 4 kernel is the sole verifier):
//!   vrml run verification bounds_proofs.rs

use verus_builtin::*;
use verus_builtin_macros::*;

verus! {

/// Upper bound of promotion-threshold and watermark percentages (`bounds::MAX_PERCENT`).
pub open spec fn max_percent_spec() -> int {
    100
}

/// Largest allowed shard count (`shards::MAX_SHARD_COUNT`).
pub open spec fn max_shard_count_spec() -> int {
    4096
}

/// Mathematical specification of deterministic watermark rounding (`bounds::proportion_entries`).
pub open spec fn proportion_entries_spec(capacity: int, proportion: int) -> int {
    (capacity * proportion) / 100
}

/// Executable mirror of `bounds::proportion_entries` proving:
/// - zero overflow in `u64` scaling and `u32` truncation across all `u32` capacities
/// - exact mathematical specification `(capacity * proportion) / 100`
/// - `entries <= capacity`, `proportion == 0 ==> entries == 0`, `proportion == 100 ==> entries == capacity`
pub fn proportion_entries(capacity: u32, proportion: u32) -> (entries: u32)
    requires
        proportion <= 100u32,
    ensures
        entries as int == proportion_entries_spec(capacity as int, proportion as int),
        entries <= capacity,
        proportion == 0u32 ==> entries == 0u32,
        proportion == 100u32 ==> entries == capacity,
{
    let scaled: u64 = ((capacity as u64) * (proportion as u64)) / 100u64;
    scaled as u32
}

/// Monotonicity of watermark rounding: any valid `Watermarks` pair (`low <= high <= 100`)
/// guarantees `low_entries <= high_entries <= capacity` after integer floor division.
pub proof fn lemma_watermarks_monotone(capacity: u32, low: u32, high: u32)
    requires
        low <= high,
        high <= 100u32,
    ensures
        proportion_entries_spec(capacity as int, low as int)
            <= proportion_entries_spec(capacity as int, high as int),
        proportion_entries_spec(capacity as int, high as int) <= capacity as int,
{
}

/// Executable mirror of `shards::ceil_div` proving:
/// - zero overflow in `u64` widening across all `u32` inputs
/// - exact ceiling bounds: `q * divisor >= dividend` and `(q - 1) * divisor < dividend`
/// - `q <= dividend` whenever `divisor > 0`
pub fn ceil_div(dividend: u32, divisor: u32) -> (q: u32)
    ensures
        divisor == 0u32 ==> q == 0u32,
        divisor > 0u32 ==> (q as int) * (divisor as int) >= (dividend as int),
        divisor > 0u32 && dividend > 0u32 ==> ((q as int) - 1) * (divisor as int) < (dividend as int),
        divisor > 0u32 ==> q <= dividend,
{
    if divisor == 0u32 {
        return 0u32;
    }
    let widened: u64 = (dividend as u64) + (divisor as u64) - 1u64;
    (widened / (divisor as u64)) as u32
}

/// Executable mirror of `shards::floor_power_of_two` bounded to `MAX_SHARD_COUNT` (`<= 4096`),
/// proving termination and exact bracket `1 <= p <= value < 2 * p`.
pub fn floor_power_of_two_bounded(value: u32) -> (p: u32)
    requires
        value <= 4096u32,
    ensures
        value == 0u32 ==> p == 0u32,
        value > 0u32 ==> 1u32 <= p && p <= value,
        value > 0u32 ==> (p as int) * 2 > (value as int),
{
    if value == 0u32 {
        return 0u32;
    }
    let mut power: u32 = 1u32;
    while power <= value / 2u32
        invariant
            1u32 <= power,
            power <= value,
            value <= 4096u32,
        decreases
            (value as int) - (power as int),
    {
        power = power * 2u32;
    }
    power
}

/// Shard sizing result mirroring `shards::ShardSizing`.
pub struct ShardPlan {
    pub shard_count: u32,
    pub per_shard_capacity: u32,
}

/// Executable mirror of `shards::plan_shards` (for valid non-zero inputs) proving:
/// - `1 <= shard_count <= 4096`
/// - `total_capacity == 0 ==> shard_count == 1 && per_shard_capacity == 0`
/// - Total allocated arena capacity never under-allocates:
///   `(shard_count as int) * (per_shard_capacity as int) >= (total_capacity as int)`
pub fn plan_shards_verified(
    total_capacity: u32,
    min_items_per_shard: u32,
    target_shard_count: u32,
) -> (plan: ShardPlan)
    requires
        min_items_per_shard > 0u32,
        target_shard_count > 0u32,
    ensures
        1u32 <= plan.shard_count && plan.shard_count <= 4096u32,
        total_capacity == 0u32 ==> (plan.shard_count == 1u32 && plan.per_shard_capacity == 0u32),
        (plan.shard_count as int) * (plan.per_shard_capacity as int) >= (total_capacity as int),
{
    if total_capacity == 0u32 {
        return ShardPlan {
            shard_count: 1u32,
            per_shard_capacity: 0u32,
        };
    }
    let raw_supported: u32 = total_capacity / min_items_per_shard;
    let capacity_supported: u32 = if raw_supported >= 1u32 {
        raw_supported
    } else {
        1u32
    };
    let clamped_target: u32 = if target_shard_count <= capacity_supported {
        target_shard_count
    } else {
        capacity_supported
    };
    let bounded: u32 = if clamped_target <= 4096u32 {
        clamped_target
    } else {
        4096u32
    };
    let shard_count: u32 = floor_power_of_two_bounded(bounded);
    let per_shard_capacity: u32 = ceil_div(total_capacity, shard_count);
    ShardPlan {
        shard_count,
        per_shard_capacity,
    }
}

} // verus!
