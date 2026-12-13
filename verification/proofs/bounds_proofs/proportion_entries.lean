import Vermilion.Obligations
import bounds_proofs.Specs

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

namespace bounds_proofs.proportion_entries

-- vrml:begin bounds_proofs.proportion_entries.assert_0 a90233bad269ede3
/--
Generated VC `bounds_proofs.proportion_entries.assert_0`.

- Rust source: `verification/bounds_proofs.rs:40:23-40:64`
- Rust/SST construct: possible arithmetic underflow/overflow
- AssertId: `0`
- Statement hash: `a90233bad269ede3`
-/
def assert_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 40
  startColumn := 23
  endLine := 40
  endColumn := 64
  assertId := "0"
  functionName := "bounds_proofs.proportion_entries"
  kind := "assert"
  statementHash := "a90233bad269ede3"
}
@[vrml_obligation] theorem assert_0
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100) :
    Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.proportion_entries.assert_0

-- vrml:begin bounds_proofs.proportion_entries.assert_1 0d304e7685e71b85
/--
Generated VC `bounds_proofs.proportion_entries.assert_1`.

- Rust source: `verification/bounds_proofs.rs:40:23-40:73`
- Rust/SST construct: possible division by zero
- AssertId: `1`
- Statement hash: `0d304e7685e71b85`
-/
def assert_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 40
  startColumn := 23
  endLine := 40
  endColumn := 73
  assertId := "1"
  functionName := "bounds_proofs.proportion_entries"
  kind := "assert"
  statementHash := "0d304e7685e71b85"
}
@[vrml_obligation] theorem assert_1
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100)
    (assert_0 : Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616))) :
    100 ≠ 0 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.proportion_entries.assert_1

-- vrml:begin bounds_proofs.proportion_entries.ensures_2_0 dca21c12f60eb5fd
/--
Generated VC `bounds_proofs.proportion_entries.ensures_2_0`.

- Rust source: `verification/bounds_proofs.rs:35:9-35:86`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `2_0`
- Statement hash: `dca21c12f60eb5fd`
-/
def ensures_2_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 35
  startColumn := 9
  endLine := 35
  endColumn := 86
  assertId := "2_0"
  functionName := "bounds_proofs.proportion_entries"
  kind := "ensures"
  statementHash := "dca21c12f60eb5fd"
}
@[vrml_obligation] theorem ensures_2_0
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100)
    (assert_0 : Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616)))
    (assert_1 : 100 ≠ 0) :
    ((((((capacity % 18446744073709551616) * (proportion % 18446744073709551616)) % 18446744073709551616) / 100) % 18446744073709551616) % 4294967296) = bounds_proofs.proportion_entries_spec capacity proportion := by
  unfold Vermilion.inUnsignedRange at requires_0 requires_1 assert_0
  unfold bounds_proofs.proportion_entries_spec
  have hc_mod : capacity % 18446744073709551616 = capacity := Int.emod_eq_of_lt requires_0.1 (by omega)
  have hp_mod : proportion % 18446744073709551616 = proportion := Int.emod_eq_of_lt requires_1.1 (by omega)
  rw [hc_mod, hp_mod] at assert_0 ⊢
  have hprod_nonneg : 0 ≤ capacity * proportion := Int.mul_nonneg requires_0.1 requires_1.1
  have hprod_le : capacity * proportion ≤ capacity * 100 := Int.mul_le_mul_of_nonneg_left requires_2 requires_0.1
  have hprod_mod : (capacity * proportion) % 18446744073709551616 = capacity * proportion :=
    Int.emod_eq_of_lt hprod_nonneg (by omega)
  rw [hprod_mod]
  have hdiv_nonneg : 0 ≤ (capacity * proportion) / 100 := by omega
  have hdiv_le : (capacity * proportion) / 100 ≤ capacity := by omega
  rw [Int.emod_eq_of_lt hdiv_nonneg (by omega), Int.emod_eq_of_lt hdiv_nonneg (by omega)]
-- vrml:end bounds_proofs.proportion_entries.ensures_2_0

-- vrml:begin bounds_proofs.proportion_entries.ensures_2_1 f899438e3a94250b
/--
Generated VC `bounds_proofs.proportion_entries.ensures_2_1`.

- Rust source: `verification/bounds_proofs.rs:36:9-36:28`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `2_1`
- Statement hash: `f899438e3a94250b`
-/
def ensures_2_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 36
  startColumn := 9
  endLine := 36
  endColumn := 28
  assertId := "2_1"
  functionName := "bounds_proofs.proportion_entries"
  kind := "ensures"
  statementHash := "f899438e3a94250b"
}
@[vrml_obligation] theorem ensures_2_1
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100)
    (assert_0 : Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616)))
    (assert_1 : 100 ≠ 0) :
    ((((((capacity % 18446744073709551616) * (proportion % 18446744073709551616)) % 18446744073709551616) / 100) % 18446744073709551616) % 4294967296) ≤ capacity := by
  unfold Vermilion.inUnsignedRange at requires_0 requires_1 assert_0
  have hc_mod : capacity % 18446744073709551616 = capacity := Int.emod_eq_of_lt requires_0.1 (by omega)
  have hp_mod : proportion % 18446744073709551616 = proportion := Int.emod_eq_of_lt requires_1.1 (by omega)
  rw [hc_mod, hp_mod] at assert_0 ⊢
  have hprod_nonneg : 0 ≤ capacity * proportion := Int.mul_nonneg requires_0.1 requires_1.1
  have hprod_le : capacity * proportion ≤ capacity * 100 := Int.mul_le_mul_of_nonneg_left requires_2 requires_0.1
  have hprod_mod : (capacity * proportion) % 18446744073709551616 = capacity * proportion :=
    Int.emod_eq_of_lt hprod_nonneg (by omega)
  rw [hprod_mod]
  have hdiv_nonneg : 0 ≤ (capacity * proportion) / 100 := by omega
  have hdiv_le : (capacity * proportion) / 100 ≤ capacity := by omega
  rw [Int.emod_eq_of_lt hdiv_nonneg (by omega), Int.emod_eq_of_lt hdiv_nonneg (by omega)]
  exact hdiv_le
-- vrml:end bounds_proofs.proportion_entries.ensures_2_1

-- vrml:begin bounds_proofs.proportion_entries.ensures_2_2 22b59ac3369ed672
/--
Generated VC `bounds_proofs.proportion_entries.ensures_2_2`.

- Rust source: `verification/bounds_proofs.rs:37:9-37:47`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `2_2`
- Statement hash: `22b59ac3369ed672`
-/
def ensures_2_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 37
  startColumn := 9
  endLine := 37
  endColumn := 47
  assertId := "2_2"
  functionName := "bounds_proofs.proportion_entries"
  kind := "ensures"
  statementHash := "22b59ac3369ed672"
}
@[vrml_obligation] theorem ensures_2_2
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100)
    (assert_0 : Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616)))
    (assert_1 : 100 ≠ 0) :
    (proportion = 0) → (((((((capacity % 18446744073709551616) * (proportion % 18446744073709551616)) % 18446744073709551616) / 100) % 18446744073709551616) % 4294967296) = 0) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.proportion_entries.ensures_2_2

-- vrml:begin bounds_proofs.proportion_entries.ensures_2_3 7dde8a001b99fc35
/--
Generated VC `bounds_proofs.proportion_entries.ensures_2_3`.

- Rust source: `verification/bounds_proofs.rs:38:9-38:53`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `2_3`
- Statement hash: `7dde8a001b99fc35`
-/
def ensures_2_3_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 38
  startColumn := 9
  endLine := 38
  endColumn := 53
  assertId := "2_3"
  functionName := "bounds_proofs.proportion_entries"
  kind := "ensures"
  statementHash := "7dde8a001b99fc35"
}
@[vrml_obligation] theorem ensures_2_3
    (capacity : Int)
    (proportion : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 capacity)
    (requires_1 : Vermilion.inUnsignedRange 32 proportion)
    (requires_2 : proportion ≤ 100)
    (assert_0 : Vermilion.inUnsignedRange 64 ((capacity % 18446744073709551616) * (proportion % 18446744073709551616)))
    (assert_1 : 100 ≠ 0) :
    (proportion = 100) → (((((((capacity % 18446744073709551616) * (proportion % 18446744073709551616)) % 18446744073709551616) / 100) % 18446744073709551616) % 4294967296) = capacity) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.proportion_entries.ensures_2_3

end bounds_proofs.proportion_entries

