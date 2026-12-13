import Vermilion.Obligations
import bounds_proofs.Specs

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

-- vrml:user:begin
private theorem ceil_div_le_dividend {a b : Int} (ha : 0 ≤ a) (hb : 0 < b) :
    (a + b - 1) / b ≤ a := by
  have hdiv := Int.ediv_add_emod (a + b - 1) b
  have hrem_nonneg : 0 ≤ (a + b - 1) % b := Int.emod_nonneg (a + b - 1) (by omega)
  have hba : a ≤ a * b := by
    have := Int.mul_le_mul_of_nonneg_left (show (1 : Int) ≤ b by omega) ha
    omega
  by_contra hgt
  have hge : a + 1 ≤ (a + b - 1) / b := by omega
  have hmul : (a + 1) * b ≤ ((a + b - 1) / b) * b :=
    Int.mul_le_mul_of_nonneg_right hge (by omega)
  have hcomm : ((a + b - 1) / b) * b = b * ((a + b - 1) / b) := Int.mul_comm _ _
  have hdist : (a + 1) * b = a * b + b := by
    rw [Int.add_mul, Int.one_mul]
  omega

private theorem ceil_div_reduce {dividend divisor : Int}
    (hd : Vermilion.inUnsignedRange 32 dividend)
    (hb : Vermilion.inUnsignedRange 32 divisor)
    (hpos : divisor > 0) :
    ((((Vermilion.ediv (((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) % 18446744073709551616) (divisor % 18446744073709551616)) % 18446744073709551616) % 4294967296) = (dividend + divisor - 1) / divisor) := by
  unfold Vermilion.inUnsignedRange at hd hb
  have hd_mod : dividend % 18446744073709551616 = dividend := Int.emod_eq_of_lt hd.1 (by omega)
  have hb_mod : divisor % 18446744073709551616 = divisor := Int.emod_eq_of_lt hb.1 (by omega)
  rw [hd_mod, hb_mod]
  have hsum_mod : (dividend + divisor) % 18446744073709551616 = dividend + divisor :=
    Int.emod_eq_of_lt (by omega) (by omega)
  rw [hsum_mod]
  have hnum_mod : (dividend + divisor - 1) % 18446744073709551616 = dividend + divisor - 1 :=
    Int.emod_eq_of_lt (by omega) (by omega)
  rw [hnum_mod, Vermilion.ediv_of_ne_zero _ (by omega)]
  have hq_nonneg : 0 ≤ (dividend + divisor - 1) / divisor :=
    Int.ediv_nonneg (by omega) (by omega)
  have hq_le : (dividend + divisor - 1) / divisor ≤ dividend :=
    ceil_div_le_dividend hd.1 hpos
  rw [Int.emod_eq_of_lt hq_nonneg (by omega), Int.emod_eq_of_lt hq_nonneg (by omega)]
-- vrml:user:end

namespace bounds_proofs.ceil_div

-- vrml:begin bounds_proofs.ceil_div.ensures_0_0 51d57cf8bbcc47e7
/--
Generated VC `bounds_proofs.ceil_div.ensures_0_0`.

- Rust source: `verification/bounds_proofs.rs:63:9-63:38`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_0`
- Statement hash: `51d57cf8bbcc47e7`
-/
def ensures_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 63
  startColumn := 9
  endLine := 63
  endColumn := 38
  assertId := "0_0"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "51d57cf8bbcc47e7"
}
@[vrml_obligation] theorem ensures_0_0
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (branch_0 : divisor = 0) :
    (divisor = 0) → (0 = 0) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.ensures_0_0

-- vrml:begin bounds_proofs.ceil_div.ensures_0_1 36816b5feef4100b
/--
Generated VC `bounds_proofs.ceil_div.ensures_0_1`.

- Rust source: `verification/bounds_proofs.rs:64:9-64:78`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_1`
- Statement hash: `36816b5feef4100b`
-/
def ensures_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 64
  startColumn := 9
  endLine := 64
  endColumn := 78
  assertId := "0_1"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "36816b5feef4100b"
}
@[vrml_obligation] theorem ensures_0_1
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (branch_0 : divisor = 0) :
    (divisor > 0) → ((0 * divisor) ≥ dividend) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.ensures_0_1

-- vrml:begin bounds_proofs.ceil_div.ensures_0_2 7e514cd8f8750a88
/--
Generated VC `bounds_proofs.ceil_div.ensures_0_2`.

- Rust source: `verification/bounds_proofs.rs:65:9-65:102`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_2`
- Statement hash: `7e514cd8f8750a88`
-/
def ensures_0_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 65
  startColumn := 9
  endLine := 65
  endColumn := 102
  assertId := "0_2"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "7e514cd8f8750a88"
}
@[vrml_obligation] theorem ensures_0_2
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (branch_0 : divisor = 0) :
    ((divisor > 0) ∧ (dividend > 0)) → ((((0 - 1) : Int) * divisor) < dividend) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.ensures_0_2

-- vrml:begin bounds_proofs.ceil_div.ensures_0_3 1bc01336c84160bf
/--
Generated VC `bounds_proofs.ceil_div.ensures_0_3`.

- Rust source: `verification/bounds_proofs.rs:66:9-66:41`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_3`
- Statement hash: `1bc01336c84160bf`
-/
def ensures_0_3_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 66
  startColumn := 9
  endLine := 66
  endColumn := 41
  assertId := "0_3"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "1bc01336c84160bf"
}
@[vrml_obligation] theorem ensures_0_3
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (branch_0 : divisor = 0) :
    (divisor > 0) → (0 ≤ dividend) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.ensures_0_3

-- vrml:begin bounds_proofs.ceil_div.assert_1 6b979915d873ca88
/--
Generated VC `bounds_proofs.ceil_div.assert_1`.

- Rust source: `verification/bounds_proofs.rs:71:24-71:60`
- Rust/SST construct: possible arithmetic underflow/overflow
- AssertId: `1`
- Statement hash: `6b979915d873ca88`
-/
def assert_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 71
  startColumn := 24
  endLine := 71
  endColumn := 60
  assertId := "1"
  functionName := "bounds_proofs.ceil_div"
  kind := "assert"
  statementHash := "6b979915d873ca88"
}
@[vrml_obligation] theorem assert_1
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False) :
    Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.assert_1

-- vrml:begin bounds_proofs.ceil_div.assert_2 248709d37c2249d7
/--
Generated VC `bounds_proofs.ceil_div.assert_2`.

- Rust source: `verification/bounds_proofs.rs:71:24-71:67`
- Rust/SST construct: possible arithmetic underflow/overflow
- AssertId: `2`
- Statement hash: `248709d37c2249d7`
-/
def assert_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 71
  startColumn := 24
  endLine := 71
  endColumn := 67
  assertId := "2"
  functionName := "bounds_proofs.ceil_div"
  kind := "assert"
  statementHash := "248709d37c2249d7"
}
@[vrml_obligation] theorem assert_2
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616))) :
    Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.assert_2

-- vrml:begin bounds_proofs.ceil_div.assert_3 23b504bc1673950c
/--
Generated VC `bounds_proofs.ceil_div.assert_3`.

- Rust source: `verification/bounds_proofs.rs:72:5-72:33`
- Rust/SST construct: possible division by zero
- AssertId: `3`
- Statement hash: `23b504bc1673950c`
-/
def assert_3_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 72
  startColumn := 5
  endLine := 72
  endColumn := 33
  assertId := "3"
  functionName := "bounds_proofs.ceil_div"
  kind := "assert"
  statementHash := "23b504bc1673950c"
}
@[vrml_obligation] theorem assert_3
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)))
    (assert_2 : Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1)) :
    (divisor % 18446744073709551616) ≠ 0 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.assert_3

-- vrml:begin bounds_proofs.ceil_div.ensures_4_0 59fa4a8c846e7f7b
/--
Generated VC `bounds_proofs.ceil_div.ensures_4_0`.

- Rust source: `verification/bounds_proofs.rs:63:9-63:38`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_0`
- Statement hash: `59fa4a8c846e7f7b`
-/
def ensures_4_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 63
  startColumn := 9
  endLine := 63
  endColumn := 38
  assertId := "4_0"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "59fa4a8c846e7f7b"
}
@[vrml_obligation] theorem ensures_4_0
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)))
    (assert_2 : Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1))
    (assert_3 : (divisor % 18446744073709551616) ≠ 0) :
    (divisor = 0) → ((((Vermilion.ediv (((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) % 18446744073709551616) (divisor % 18446744073709551616)) % 18446744073709551616) % 4294967296) = 0) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.ceil_div.ensures_4_0

-- vrml:begin bounds_proofs.ceil_div.ensures_4_1 18ca6b9444de46f5
/--
Generated VC `bounds_proofs.ceil_div.ensures_4_1`.

- Rust source: `verification/bounds_proofs.rs:64:9-64:78`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_1`
- Statement hash: `18ca6b9444de46f5`
-/
def ensures_4_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 64
  startColumn := 9
  endLine := 64
  endColumn := 78
  assertId := "4_1"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "18ca6b9444de46f5"
}
@[vrml_obligation] theorem ensures_4_1
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)))
    (assert_2 : Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1))
    (assert_3 : (divisor % 18446744073709551616) ≠ 0) :
    (divisor > 0) → (((((Vermilion.ediv (((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) % 18446744073709551616) (divisor % 18446744073709551616)) % 18446744073709551616) % 4294967296) * divisor) ≥ dividend) := by
  intro hpos
  rw [ceil_div_reduce requires_0 requires_1 hpos]
  have hdiv := Int.ediv_add_emod (dividend + divisor - 1) divisor
  have hrem_lt : (dividend + divisor - 1) % divisor < divisor := Int.emod_lt_of_pos _ hpos
  have hcomm : ((dividend + divisor - 1) / divisor) * divisor = divisor * ((dividend + divisor - 1) / divisor) :=
    Int.mul_comm _ _
  omega
-- vrml:end bounds_proofs.ceil_div.ensures_4_1

-- vrml:begin bounds_proofs.ceil_div.ensures_4_2 51a927256cde638a
/--
Generated VC `bounds_proofs.ceil_div.ensures_4_2`.

- Rust source: `verification/bounds_proofs.rs:65:9-65:102`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_2`
- Statement hash: `51a927256cde638a`
-/
def ensures_4_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 65
  startColumn := 9
  endLine := 65
  endColumn := 102
  assertId := "4_2"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "51a927256cde638a"
}
@[vrml_obligation] theorem ensures_4_2
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)))
    (assert_2 : Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1))
    (assert_3 : (divisor % 18446744073709551616) ≠ 0) :
    ((divisor > 0) ∧ (dividend > 0)) → ((((((Vermilion.ediv (((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) % 18446744073709551616) (divisor % 18446744073709551616)) % 18446744073709551616) % 4294967296) - 1) * divisor) < dividend) := by
  intro ⟨hpos, _⟩
  rw [ceil_div_reduce requires_0 requires_1 hpos]
  have hdiv := Int.ediv_add_emod (dividend + divisor - 1) divisor
  have hrem_nonneg : 0 ≤ (dividend + divisor - 1) % divisor := Int.emod_nonneg _ (by omega)
  rw [Int.sub_mul, Int.one_mul, Int.mul_comm ((dividend + divisor - 1) / divisor) divisor]
  omega
-- vrml:end bounds_proofs.ceil_div.ensures_4_2

-- vrml:begin bounds_proofs.ceil_div.ensures_4_3 1b37d4d47d6c7f9d
/--
Generated VC `bounds_proofs.ceil_div.ensures_4_3`.

- Rust source: `verification/bounds_proofs.rs:66:9-66:41`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `4_3`
- Statement hash: `1b37d4d47d6c7f9d`
-/
def ensures_4_3_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 66
  startColumn := 9
  endLine := 66
  endColumn := 41
  assertId := "4_3"
  functionName := "bounds_proofs.ceil_div"
  kind := "ensures"
  statementHash := "1b37d4d47d6c7f9d"
}
@[vrml_obligation] theorem ensures_4_3
    (dividend : Int)
    (divisor : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 dividend)
    (requires_1 : Vermilion.inUnsignedRange 32 divisor)
    (then_0_assume_3 : (divisor = 0) → False)
    (then_0_assume_4 : (divisor = 0) → False)
    (assert_1 : Vermilion.inUnsignedRange 64 ((dividend % 18446744073709551616) + (divisor % 18446744073709551616)))
    (assert_2 : Vermilion.inUnsignedRange 64 ((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1))
    (assert_3 : (divisor % 18446744073709551616) ≠ 0) :
    (divisor > 0) → ((((Vermilion.ediv (((((dividend % 18446744073709551616) + (divisor % 18446744073709551616)) % 18446744073709551616) - 1) % 18446744073709551616) (divisor % 18446744073709551616)) % 18446744073709551616) % 4294967296) ≤ dividend) := by
  intro hpos
  rw [ceil_div_reduce requires_0 requires_1 hpos]
  exact ceil_div_le_dividend requires_0.1 hpos
-- vrml:end bounds_proofs.ceil_div.ensures_4_3

end bounds_proofs.ceil_div

