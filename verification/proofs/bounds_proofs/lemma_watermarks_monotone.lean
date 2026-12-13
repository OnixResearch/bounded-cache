import Vermilion.Obligations
import bounds_proofs.Specs

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

namespace bounds_proofs.lemma_watermarks_monotone

-- vrml:begin bounds_proofs.lemma_watermarks_monotone.ensures_0_0 dfcbbc7a404d02b4
/--
Generated VC `bounds_proofs.lemma_watermarks_monotone.ensures_0_0`.

- Rust source: `verification/bounds_proofs.rs:51:9-52:69`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_0`
- Statement hash: `dfcbbc7a404d02b4`
-/
def ensures_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 51
  startColumn := 9
  endLine := 52
  endColumn := 69
  assertId := "0_0"
  functionName := "bounds_proofs.lemma_watermarks_monotone"
  kind := "ensures"
  statementHash := "dfcbbc7a404d02b4"
}
@[vrml_obligation] theorem ensures_0_0
    (capacity : Int)
    (low : Int)
    (high : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 low)
    (requires_2 : Vermilion.inUnsignedRange 32 high)
    (requires_3 : low ≤ high)
    (requires_4 : high ≤ 100) :
    bounds_proofs.proportion_entries_spec capacity low ≤ bounds_proofs.proportion_entries_spec capacity high := by
  unfold Vermilion.inUnsignedRange at requires_0
  unfold bounds_proofs.proportion_entries_spec
  have h : capacity * low ≤ capacity * high := Int.mul_le_mul_of_nonneg_left requires_3 requires_0.1
  omega
-- vrml:end bounds_proofs.lemma_watermarks_monotone.ensures_0_0

-- vrml:begin bounds_proofs.lemma_watermarks_monotone.ensures_0_1 e06134bab63c320e
/--
Generated VC `bounds_proofs.lemma_watermarks_monotone.ensures_0_1`.

- Rust source: `verification/bounds_proofs.rs:53:9-53:81`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_1`
- Statement hash: `e06134bab63c320e`
-/
def ensures_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 53
  startColumn := 9
  endLine := 53
  endColumn := 81
  assertId := "0_1"
  functionName := "bounds_proofs.lemma_watermarks_monotone"
  kind := "ensures"
  statementHash := "e06134bab63c320e"
}
@[vrml_obligation] theorem ensures_0_1
    (capacity : Int)
    (low : Int)
    (high : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 low)
    (requires_2 : Vermilion.inUnsignedRange 32 high)
    (requires_3 : low ≤ high)
    (requires_4 : high ≤ 100) :
    bounds_proofs.proportion_entries_spec capacity high ≤ capacity := by
  unfold Vermilion.inUnsignedRange at requires_0
  unfold bounds_proofs.proportion_entries_spec
  have h : capacity * high ≤ capacity * 100 := Int.mul_le_mul_of_nonneg_left requires_4 requires_0.1
  omega
-- vrml:end bounds_proofs.lemma_watermarks_monotone.ensures_0_1

end bounds_proofs.lemma_watermarks_monotone

