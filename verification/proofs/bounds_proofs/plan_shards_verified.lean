import Vermilion.Obligations
import bounds_proofs.Specs

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

namespace bounds_proofs.plan_shards_verified

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_0_0 344495bdcd167ffd
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_0_0`.

- Rust source: `verification/bounds_proofs.rs:122:9-122:64`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_0`
- Statement hash: `344495bdcd167ffd`
-/
def ensures_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 122
  startColumn := 9
  endLine := 122
  endColumn := 64
  assertId := "0_0"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "344495bdcd167ffd"
}
@[vrml_obligation] theorem ensures_0_0
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (branch_0 : total_capacity = 0) :
    (1 ≤ bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan 1 0)) ∧ (bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan 1 0) ≤ 4096) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_0_0

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_0_1 21231a4679385d81
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_0_1`.

- Rust source: `verification/bounds_proofs.rs:123:9-123:97`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_1`
- Statement hash: `21231a4679385d81`
-/
def ensures_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 123
  startColumn := 9
  endLine := 123
  endColumn := 97
  assertId := "0_1"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "21231a4679385d81"
}
@[vrml_obligation] theorem ensures_0_1
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (branch_0 : total_capacity = 0) :
    (total_capacity = 0) → ((bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan 1 0) = 1) ∧ (bounds_proofs.ShardPlan.get_ShardPlan_per_shard_capacity (bounds_proofs.ShardPlan.ShardPlan 1 0) = 0)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_0_1

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_0_2 9bcb36b4f2dd7a4b
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_0_2`.

- Rust source: `verification/bounds_proofs.rs:124:9-124:96`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_2`
- Statement hash: `9bcb36b4f2dd7a4b`
-/
def ensures_0_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 124
  startColumn := 9
  endLine := 124
  endColumn := 96
  assertId := "0_2"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "9bcb36b4f2dd7a4b"
}
@[vrml_obligation] theorem ensures_0_2
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (branch_0 : total_capacity = 0) :
    (bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan 1 0) * bounds_proofs.ShardPlan.get_ShardPlan_per_shard_capacity (bounds_proofs.ShardPlan.ShardPlan 1 0)) ≥ total_capacity := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_0_2

-- vrml:begin bounds_proofs.plan_shards_verified.assert_1 4949cc98d8a6ba60
/--
Generated VC `bounds_proofs.plan_shards_verified.assert_1`.

- Rust source: `verification/bounds_proofs.rs:132:30-132:66`
- Rust/SST construct: possible division by zero
- AssertId: `1`
- Statement hash: `4949cc98d8a6ba60`
-/
def assert_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 132
  startColumn := 30
  endLine := 132
  endColumn := 66
  assertId := "1"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "assert"
  statementHash := "4949cc98d8a6ba60"
}
@[vrml_obligation] theorem assert_1
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (then_0_assume_6 : (total_capacity = 0) → False)
    (then_0_assume_7 : (total_capacity = 0) → False) :
    min_items_per_shard ≠ 0 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.assert_1

-- vrml:begin bounds_proofs.plan_shards_verified.call_requires_2 3df2dacc4bc47613
/--
Generated VC `bounds_proofs.plan_shards_verified.call_requires_2`.

- Rust source: `verification/bounds_proofs.rs:148:28-148:63`
- Rust/SST construct: call floor_power_of_two_bounded
- AssertId: `2`
- Statement hash: `3df2dacc4bc47613`
-/
def call_requires_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 148
  startColumn := 28
  endLine := 148
  endColumn := 63
  assertId := "2"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "call_requires"
  statementHash := "3df2dacc4bc47613"
}
@[vrml_obligation] theorem call_requires_2
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (then_0_assume_6 : (total_capacity = 0) → False)
    (then_0_assume_7 : (total_capacity = 0) → False)
    (assert_1 : min_items_per_shard ≠ 0) :
    (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) ≤ 4096 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.call_requires_2

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_4_0 b5654391a5a83548
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_4_0`.

- Rust source: `verification/bounds_proofs.rs:122:9-122:64`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_0`
- Statement hash: `b5654391a5a83548`
-/
def ensures_4_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 122
  startColumn := 9
  endLine := 122
  endColumn := 64
  assertId := "4_0"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "b5654391a5a83548"
}
@[vrml_obligation] theorem ensures_4_0
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (shard_count : Int)
    (per_shard_capacity : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (then_0_assume_6 : (total_capacity = 0) → False)
    (then_0_assume_7 : (total_capacity = 0) → False)
    (assert_1 : min_items_per_shard ≠ 0)
    (call_floor_power_of_two_bounded_ensures_0 : Vermilion.inUnsignedRange 32 shard_count)
    (call_floor_power_of_two_bounded_ensures_1 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) = 0) → (shard_count = 0))
    (call_floor_power_of_two_bounded_ensures_2 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((1 ≤ shard_count) ∧ (shard_count ≤ (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096))))
    (call_floor_power_of_two_bounded_ensures_3 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((shard_count * 2) > (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096)))
    (call_ceil_div_ensures_0 : Vermilion.inUnsignedRange 32 per_shard_capacity)
    (call_ceil_div_ensures_1 : (shard_count = 0) → (per_shard_capacity = 0))
    (call_ceil_div_ensures_2 : (shard_count > 0) → ((per_shard_capacity * shard_count) ≥ total_capacity))
    (call_ceil_div_ensures_3 : ((shard_count > 0) ∧ (total_capacity > 0)) → (((per_shard_capacity - 1) * shard_count) < total_capacity))
    (call_ceil_div_ensures_4 : (shard_count > 0) → (per_shard_capacity ≤ total_capacity)) :
    (1 ≤ bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity)) ∧ (bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity) ≤ 4096) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_4_0

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_4_1 12298635ca35b220
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_4_1`.

- Rust source: `verification/bounds_proofs.rs:123:9-123:97`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_1`
- Statement hash: `12298635ca35b220`
-/
def ensures_4_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 123
  startColumn := 9
  endLine := 123
  endColumn := 97
  assertId := "4_1"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "12298635ca35b220"
}
@[vrml_obligation] theorem ensures_4_1
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (shard_count : Int)
    (per_shard_capacity : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (then_0_assume_6 : (total_capacity = 0) → False)
    (then_0_assume_7 : (total_capacity = 0) → False)
    (assert_1 : min_items_per_shard ≠ 0)
    (call_floor_power_of_two_bounded_ensures_0 : Vermilion.inUnsignedRange 32 shard_count)
    (call_floor_power_of_two_bounded_ensures_1 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) = 0) → (shard_count = 0))
    (call_floor_power_of_two_bounded_ensures_2 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((1 ≤ shard_count) ∧ (shard_count ≤ (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096))))
    (call_floor_power_of_two_bounded_ensures_3 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((shard_count * 2) > (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096)))
    (call_ceil_div_ensures_0 : Vermilion.inUnsignedRange 32 per_shard_capacity)
    (call_ceil_div_ensures_1 : (shard_count = 0) → (per_shard_capacity = 0))
    (call_ceil_div_ensures_2 : (shard_count > 0) → ((per_shard_capacity * shard_count) ≥ total_capacity))
    (call_ceil_div_ensures_3 : ((shard_count > 0) ∧ (total_capacity > 0)) → (((per_shard_capacity - 1) * shard_count) < total_capacity))
    (call_ceil_div_ensures_4 : (shard_count > 0) → (per_shard_capacity ≤ total_capacity)) :
    (total_capacity = 0) → ((bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity) = 1) ∧ (bounds_proofs.ShardPlan.get_ShardPlan_per_shard_capacity (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity) = 0)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_4_1

-- vrml:begin bounds_proofs.plan_shards_verified.ensures_4_2 0304d6f14a31b9ca
/--
Generated VC `bounds_proofs.plan_shards_verified.ensures_4_2`.

- Rust source: `verification/bounds_proofs.rs:124:9-124:96`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_2`
- Statement hash: `0304d6f14a31b9ca`
-/
def ensures_4_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 124
  startColumn := 9
  endLine := 124
  endColumn := 96
  assertId := "4_2"
  functionName := "bounds_proofs.plan_shards_verified"
  kind := "ensures"
  statementHash := "0304d6f14a31b9ca"
}
@[vrml_obligation] theorem ensures_4_2
    (total_capacity : Int)
    (min_items_per_shard : Int)
    (target_shard_count : Int)
    (shard_count : Int)
    (per_shard_capacity : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 total_capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 min_items_per_shard)
    (requires_2 : Vermilion.inUnsignedRange 32 target_shard_count)
    (requires_3 : min_items_per_shard > 0)
    (requires_4 : target_shard_count > 0)
    (then_0_assume_6 : (total_capacity = 0) → False)
    (then_0_assume_7 : (total_capacity = 0) → False)
    (assert_1 : min_items_per_shard ≠ 0)
    (call_floor_power_of_two_bounded_ensures_0 : Vermilion.inUnsignedRange 32 shard_count)
    (call_floor_power_of_two_bounded_ensures_1 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) = 0) → (shard_count = 0))
    (call_floor_power_of_two_bounded_ensures_2 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((1 ≤ shard_count) ∧ (shard_count ≤ (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096))))
    (call_floor_power_of_two_bounded_ensures_3 : ((Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096) > 0) → ((shard_count * 2) > (Vermilion.iteP ((Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) ≤ 4096) (Vermilion.iteP (target_shard_count ≤ (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) target_shard_count (Vermilion.iteP (((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) ≥ 1) ((Vermilion.ediv total_capacity min_items_per_shard) % 4294967296) 1)) 4096)))
    (call_ceil_div_ensures_0 : Vermilion.inUnsignedRange 32 per_shard_capacity)
    (call_ceil_div_ensures_1 : (shard_count = 0) → (per_shard_capacity = 0))
    (call_ceil_div_ensures_2 : (shard_count > 0) → ((per_shard_capacity * shard_count) ≥ total_capacity))
    (call_ceil_div_ensures_3 : ((shard_count > 0) ∧ (total_capacity > 0)) → (((per_shard_capacity - 1) * shard_count) < total_capacity))
    (call_ceil_div_ensures_4 : (shard_count > 0) → (per_shard_capacity ≤ total_capacity)) :
    (bounds_proofs.ShardPlan.get_ShardPlan_shard_count (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity) * bounds_proofs.ShardPlan.get_ShardPlan_per_shard_capacity (bounds_proofs.ShardPlan.ShardPlan shard_count per_shard_capacity)) ≥ total_capacity := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.plan_shards_verified.ensures_4_2

end bounds_proofs.plan_shards_verified

