import Vermilion.Obligations
import bounds_proofs.Specs

set_option linter.unusedVariables false
set_option linter.style.nameCheck false
set_option linter.dupNamespace false

namespace bounds_proofs.floor_power_of_two_bounded

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_0_0 5e621a67ed15f529
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_0_0`.

- Rust source: `verification/bounds_proofs.rs:81:9-81:36`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_0`
- Statement hash: `5e621a67ed15f529`
-/
def ensures_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 81
  startColumn := 9
  endLine := 81
  endColumn := 36
  assertId := "0_0"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "5e621a67ed15f529"
}
@[vrml_obligation] theorem ensures_0_0
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (branch_0 : value = 0) :
    (value = 0) → (0 = 0) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_0_0

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_0_1 9aa74980e721feec
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_0_1`.

- Rust source: `verification/bounds_proofs.rs:82:9-82:49`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_1`
- Statement hash: `9aa74980e721feec`
-/
def ensures_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 82
  startColumn := 9
  endLine := 82
  endColumn := 49
  assertId := "0_1"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "9aa74980e721feec"
}
@[vrml_obligation] theorem ensures_0_1
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (branch_0 : value = 0) :
    (value > 0) → ((1 ≤ 0) ∧ (0 ≤ value)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_0_1

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_0_2 e5d303fae5334627
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_0_2`.

- Rust source: `verification/bounds_proofs.rs:83:9-83:57`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `0_2`
- Statement hash: `e5d303fae5334627`
-/
def ensures_0_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 83
  startColumn := 9
  endLine := 83
  endColumn := 57
  assertId := "0_2"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "e5d303fae5334627"
}
@[vrml_obligation] theorem ensures_0_2
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (branch_0 : value = 0) :
    (value > 0) → ((0 * 2) > value) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_0_2

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_0 d2ab34551194458a
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_0`.

- Rust source: `verification/bounds_proofs.rs:91:13-91:26`
- Rust/SST construct: loop invariant on entry
- AssertId: `0_0`
- Statement hash: `d2ab34551194458a`
-/
def invariant_entry_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 91
  startColumn := 13
  endLine := 91
  endColumn := 26
  assertId := "0_0"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_entry"
  statementHash := "d2ab34551194458a"
}
@[vrml_obligation] theorem invariant_entry_0_0
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False) :
    1 ≤ 1 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_0

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_1 b7ef79eedd1e9734
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_1`.

- Rust source: `verification/bounds_proofs.rs:92:13-92:27`
- Rust/SST construct: loop invariant on entry
- AssertId: `0_1`
- Statement hash: `b7ef79eedd1e9734`
-/
def invariant_entry_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 92
  startColumn := 13
  endLine := 92
  endColumn := 27
  assertId := "0_1"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_entry"
  statementHash := "b7ef79eedd1e9734"
}
@[vrml_obligation] theorem invariant_entry_0_1
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False) :
    1 ≤ value := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_1

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_2 38a889e413722ed6
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_2`.

- Rust source: `verification/bounds_proofs.rs:93:13-93:29`
- Rust/SST construct: loop invariant on entry
- AssertId: `0_2`
- Statement hash: `38a889e413722ed6`
-/
def invariant_entry_0_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 93
  startColumn := 13
  endLine := 93
  endColumn := 29
  assertId := "0_2"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_entry"
  statementHash := "38a889e413722ed6"
}
@[vrml_obligation] theorem invariant_entry_0_2
    (value : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False) :
    value ≤ 4096 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_entry_0_2

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.assert_1 5440798271609a34
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.assert_1`.

- Rust source: `verification/bounds_proofs.rs:89:20-89:32`
- Rust/SST construct: possible division by zero
- AssertId: `1`
- Statement hash: `5440798271609a34`
-/
def assert_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 89
  startColumn := 20
  endLine := 89
  endColumn := 32
  assertId := "1"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "assert"
  statementHash := "5440798271609a34"
}
@[vrml_obligation] theorem assert_1
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096) :
    2 ≠ 0 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.assert_1

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.assert_2 7512a3d946495534
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.assert_2`.

- Rust source: `verification/bounds_proofs.rs:97:17-97:29`
- Rust/SST construct: possible arithmetic underflow/overflow
- AssertId: `2`
- Statement hash: `7512a3d946495534`
-/
def assert_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 97
  startColumn := 17
  endLine := 97
  endColumn := 29
  assertId := "2"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "assert"
  statementHash := "7512a3d946495534"
}
@[vrml_obligation] theorem assert_2
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096)
    (assert_1 : 2 ≠ 0)
    (branch_1 : power ≤ ((value / 2) % 4294967296)) :
    Vermilion.inUnsignedRange 32 (power * 2) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.assert_2

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_0 658f3b4cf660c320
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_0`.

- Rust source: `verification/bounds_proofs.rs:91:13-91:26`
- Rust/SST construct: loop invariant preserved by the body
- AssertId: `0_0`
- Statement hash: `658f3b4cf660c320`
-/
def invariant_preserve_0_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 91
  startColumn := 13
  endLine := 91
  endColumn := 26
  assertId := "0_0"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_preserve"
  statementHash := "658f3b4cf660c320"
}
@[vrml_obligation] theorem invariant_preserve_0_0
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096)
    (assert_1 : 2 ≠ 0)
    (branch_1 : power ≤ ((value / 2) % 4294967296))
    (assert_2 : Vermilion.inUnsignedRange 32 (power * 2)) :
    1 ≤ ((power * 2) % 4294967296) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_0

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_1 9eaf30cfe2ab0886
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_1`.

- Rust source: `verification/bounds_proofs.rs:92:13-92:27`
- Rust/SST construct: loop invariant preserved by the body
- AssertId: `0_1`
- Statement hash: `9eaf30cfe2ab0886`
-/
def invariant_preserve_0_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 92
  startColumn := 13
  endLine := 92
  endColumn := 27
  assertId := "0_1"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_preserve"
  statementHash := "9eaf30cfe2ab0886"
}
@[vrml_obligation] theorem invariant_preserve_0_1
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096)
    (assert_1 : 2 ≠ 0)
    (branch_1 : power ≤ ((value / 2) % 4294967296))
    (assert_2 : Vermilion.inUnsignedRange 32 (power * 2)) :
    ((power * 2) % 4294967296) ≤ value := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_1

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_2 bdd3f0d238873b0b
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_2`.

- Rust source: `verification/bounds_proofs.rs:93:13-93:29`
- Rust/SST construct: loop invariant preserved by the body
- AssertId: `0_2`
- Statement hash: `bdd3f0d238873b0b`
-/
def invariant_preserve_0_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 93
  startColumn := 13
  endLine := 93
  endColumn := 29
  assertId := "0_2"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "invariant_preserve"
  statementHash := "bdd3f0d238873b0b"
}
@[vrml_obligation] theorem invariant_preserve_0_2
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096)
    (assert_1 : 2 ≠ 0)
    (branch_1 : power ≤ ((value / 2) % 4294967296))
    (assert_2 : Vermilion.inUnsignedRange 32 (power * 2)) :
    value ≤ 4096 := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.invariant_preserve_0_2

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.assert_0_decreases 465eac345e1a08e7
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.assert_0_decreases`.

- Rust source: `verification/bounds_proofs.rs:95:13-95:44`
- Rust/SST construct: loop termination measure must decrease
- AssertId: `0_decreases`
- Statement hash: `465eac345e1a08e7`
-/
def assert_0_decreases_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 95
  startColumn := 13
  endLine := 95
  endColumn := 44
  assertId := "0_decreases"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "assert"
  statementHash := "465eac345e1a08e7"
}
@[vrml_obligation] theorem assert_0_decreases
    (value : Int)
    (power : Int)
    (loop_0_iteration_0 : Vermilion.inUnsignedRange 32 value)
    (loop_0_iteration_1 : Vermilion.inUnsignedRange 32 power)
    (loop_0_iteration_2 : 1 ≤ power)
    (loop_0_iteration_3 : power ≤ value)
    (loop_0_iteration_4 : value ≤ 4096)
    (assert_1 : 2 ≠ 0)
    (branch_1 : power ≤ ((value / 2) % 4294967296))
    (assert_2 : Vermilion.inUnsignedRange 32 (power * 2)) :
    ((0 ≤ (value - ((power * 2) % 4294967296))) ∧ ((value - ((power * 2) % 4294967296)) < (value - power))) ∨ (((value - ((power * 2) % 4294967296)) = (value - power)) ∧ False) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.assert_0_decreases

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_3_0 0ce8bed29f8e30a4
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_3_0`.

- Rust source: `verification/bounds_proofs.rs:81:9-81:36`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `3_0`
- Statement hash: `0ce8bed29f8e30a4`
-/
def ensures_3_0_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 81
  startColumn := 9
  endLine := 81
  endColumn := 36
  assertId := "3_0"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "0ce8bed29f8e30a4"
}
@[vrml_obligation] theorem ensures_3_0
    (value : Int)
    (power : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False)
    (loop_0_exit_0 : Vermilion.inUnsignedRange 32 power)
    (loop_0_exit_1 : 1 ≤ power)
    (loop_0_exit_2 : power ≤ value)
    (loop_0_exit_3 : value ≤ 4096)
    (loop_0_exit_4 : 2 ≠ 0)
    (loop_0_exit_5 : (¬ (power ≤ ((value / 2) % 4294967296)))) :
    (value = 0) → (power = 0) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_3_0

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_3_1 0cc33ba5ca469932
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_3_1`.

- Rust source: `verification/bounds_proofs.rs:82:9-82:49`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `3_1`
- Statement hash: `0cc33ba5ca469932`
-/
def ensures_3_1_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 82
  startColumn := 9
  endLine := 82
  endColumn := 49
  assertId := "3_1"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "0cc33ba5ca469932"
}
@[vrml_obligation] theorem ensures_3_1
    (value : Int)
    (power : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False)
    (loop_0_exit_0 : Vermilion.inUnsignedRange 32 power)
    (loop_0_exit_1 : 1 ≤ power)
    (loop_0_exit_2 : power ≤ value)
    (loop_0_exit_3 : value ≤ 4096)
    (loop_0_exit_4 : 2 ≠ 0)
    (loop_0_exit_5 : (¬ (power ≤ ((value / 2) % 4294967296)))) :
    (value > 0) → ((1 ≤ power) ∧ (power ≤ value)) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_3_1

-- vrml:begin bounds_proofs.floor_power_of_two_bounded.ensures_3_2 e5b17a25eb997784
/--
Generated VC `bounds_proofs.floor_power_of_two_bounded.ensures_3_2`.

- Rust source: `verification/bounds_proofs.rs:83:9-83:57`
- Rust/SST construct: function postcondition (`ensures`)
- AssertId: `3_2`
- Statement hash: `e5b17a25eb997784`
-/
def ensures_3_2_meta : Vermilion.ObligationMeta := {
  rustFile := "verification/bounds_proofs.rs"
  startLine := 83
  startColumn := 9
  endLine := 83
  endColumn := 57
  assertId := "3_2"
  functionName := "bounds_proofs.floor_power_of_two_bounded"
  kind := "ensures"
  statementHash := "e5b17a25eb997784"
}
@[vrml_obligation] theorem ensures_3_2
    (value : Int)
    (power : Int)
    (requires_0 : Vermilion.inUnsignedRange 32 value)
    (requires_1 : value ≤ 4096)
    (then_0_assume_3 : (value = 0) → False)
    (then_0_assume_4 : (value = 0) → False)
    (loop_0_exit_0 : Vermilion.inUnsignedRange 32 power)
    (loop_0_exit_1 : 1 ≤ power)
    (loop_0_exit_2 : power ≤ value)
    (loop_0_exit_3 : value ≤ 4096)
    (loop_0_exit_4 : 2 ≠ 0)
    (loop_0_exit_5 : (¬ (power ≤ ((value / 2) % 4294967296)))) :
    (value > 0) → ((power * 2) > value) := by
  vrml [bounds_proofs.proportion_entries_spec]
-- vrml:end bounds_proofs.floor_power_of_two_bounded.ensures_3_2

end bounds_proofs.floor_power_of_two_bounded

