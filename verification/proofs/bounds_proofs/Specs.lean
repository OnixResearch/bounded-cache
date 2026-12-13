import Vermilion.Obligations

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

inductive bounds_proofs.ShardPlan where
  | ShardPlan (shard_count : Int) (per_shard_capacity : Int)
deriving Inhabited

@[simp, grind] def bounds_proofs.ShardPlan.is_ShardPlan : bounds_proofs.ShardPlan → Prop
  | .ShardPlan _ _ => True
instance (x : bounds_proofs.ShardPlan) : Decidable (bounds_proofs.ShardPlan.is_ShardPlan x) := by
  cases x
  exact isTrue trivial

@[simp, grind] def bounds_proofs.ShardPlan.get_ShardPlan_shard_count : bounds_proofs.ShardPlan → Int
  | .ShardPlan shard_count _ => shard_count

@[simp, grind] def bounds_proofs.ShardPlan.get_ShardPlan_per_shard_capacity : bounds_proofs.ShardPlan → Int
  | .ShardPlan _ per_shard_capacity => per_shard_capacity

-- vrml:spec bounds_proofs.proportion_entries_spec verification/bounds_proofs.rs:23:1
def bounds_proofs.proportion_entries_spec (capacity : Int) (proportion : Int) : Int :=
  ((capacity * proportion) / 100)

