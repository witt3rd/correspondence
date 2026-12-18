module

public import Correspondence.Finite

@[expose] public section

namespace Correspondence.Reflexivity

/-- Reports from the actual checker. The second state is the positive case. -/
def report (n : Nat) : Option (Nat × Nat) :=
  check [0, n] (fun _ => ()) (fun x => decide (x ≠ 0))

def reports := [report 0, report 1, report 2]

def passed (r : Option (Nat × Nat)) := r.isNone

def identifiesOne (r : Option (Nat × Nat)) := decide (r = some (0, 1))

/-- The summary preserves the status question for every report. -/
theorem status_exact : Exact passed (fun r => r = none) (fun b => b = true) := by
  intro r
  cases r <;> simp [passed]

/-- The same checker accepts the compressed status and rejects the witness question. -/
theorem summary_boundary :
    check reports passed passed = none ∧
    check reports passed identifiesOne = some (some (0, 1), some (0, 2)) := by
  decide

/-- No alternate decoder of this single bit could answer the witness question on all three. -/
theorem no_witness_reader : ¬ ∃ q, ExactOn reports passed identifiesOne q :=
  conflict_excludes_reader (check_failure summary_boundary.2)

/-- Adequate representation does not certify a particular implementation. -/
theorem wrong_reader : ¬ ExactOn reports passed passed (fun _ => true) := by
  intro h
  have impossible := h (some (0, 1)) (by decide)
  exact Bool.noConfusion impossible

/-- Omission can hide the very conflict sought. An empty pass is vacuous. -/
theorem missing_cases :
    check ([] : List Bool) (fun _ => ()) id = none ∧
    check [false] (fun _ => ()) id = none ∧
    check [false, true] (fun _ => ()) id = some (false, true) := by
  decide

end Correspondence.Reflexivity
end
