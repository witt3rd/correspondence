import Correspondence
import Correspondence.Certificate

/-! Boundary cases. Run `lake env lean Examples.lean` after building. -/
open Correspondence Correspondence.Certificate

-- C1–C2: the exact same observation is sufficient for one question but not the other.
example : Representable Sample.limit (fun x => justified x = true) :=
  ⟨_, threshold_exact_for_warrant⟩

example : ¬ Representable Sample.limit (fun x => compliant x = true) := threshold_not_truth

-- C3: if the measured bound warrants release, the true value is below five.
-- The implementation accepts exactly the warrant, not all compliant samples.
example : Sound ((fun k => decide (k ≤ 5)) ∘ Sample.limit)
    (fun x => compliant x = true) (fun b => b = true) := by
  refine sound_comp (f := Sample.limit) (g := fun k => decide (k ≤ 5))
    (P := fun x => compliant x = true) (Q := fun k => k ≤ 5) (R := fun b => b = true) ?_ ?_
  · exact fun x h => warrant_sound x ((threshold_exact_for_warrant x).mpr h)
  · exact fun _ h => of_decide_eq_true h

-- Even exact representation cannot compensate for a wrong downstream check.
example : ¬ Sound (id : Bool → Bool) (fun b => b = true) (fun _ => True) := by
  intro h
  exact Bool.noConfusion (h false trivial)

-- C4: reducing the report to a binary clearance bit cannot recover actual compliance.
example : ¬ Representable ((fun k => decide (k ≤ 5)) ∘ Sample.limit)
    (fun x => compliant x = true) := no_recovery _ threshold_not_truth

-- C5: the always-reject reader misses a real positive instance of the warrant.
example : ¬ Complete Sample.limit (fun x => justified x = true) (fun _ => False) :=
  (reject_all _ _).2 ⟨sensitive, by decide⟩

-- C6: tightening the accepted reporting limit preserves the implication.
example : ∀ x : Sample, x.limit ≤ 3 → compliant x = true := by
  apply transport (old := fun x => justified x = true) _ warrant_sound
  exact fun x h => (threshold_exact_for_warrant x).mpr (Nat.le_trans h (by decide))

-- C7: exhaustive coverage lets a finite result generalize. Duplicates are harmless.
example : Representable (id : Bool → Bool) (fun b => b = true) := by
  apply covered_pass (xs := [false, true, true]) (p := id)
  · intro b; cases b <;> decide
  · decide
