module

public import Correspondence.Finite

@[expose] public section

/-! Fictional integer-valued example. Only nondetection records are in scope. -/
namespace Correspondence.Certificate

structure Sample where
  concentration : Nat
  limit : Nat
  notDetected : concentration < limit
  deriving Repr

def low : Sample := ⟨2, 10, by decide⟩
def high : Sample := ⟨7, 10, by decide⟩
def sensitive : Sample := ⟨2, 3, by decide⟩

def compliant (x : Sample) := decide (x.concentration < 5)

/-- Every concentration consistent with nondetection is below 5. -/
def justified (x : Sample) := decide (x.limit ≤ 5)

theorem warrant_iff (x : Sample) :
    justified x = true ↔ ∀ c : Nat, c < x.limit → c < 5 := by
  simp only [justified, decide_eq_true_eq]
  constructor
  · exact fun h _ hc => Nat.lt_of_lt_of_le hc h
  · intro h
    exact Nat.le_of_not_lt (fun h5 => Nat.lt_irrefl 5 (h 5 h5))

theorem warrant_sound (x : Sample) (h : justified x = true) : compliant x = true :=
  decide_eq_true ((warrant_iff x).mp h x.concentration x.notDetected)

theorem threshold_not_truth : ¬ Representable Sample.limit (fun x => compliant x = true) :=
  collision_obstructs (a := low) (b := high) rfl (by decide) (by decide)

theorem threshold_exact_for_warrant :
    Exact Sample.limit (fun x => justified x = true) (fun k => k ≤ 5) := by
  intro x
  simp [justified]

def casesToReview := [low, high, sensitive]

theorem certificate_checks :
    check casesToReview Sample.limit compliant = some (low, high) ∧
    check casesToReview Sample.limit justified = none ∧
    check casesToReview (fun _ => ()) justified = some (low, sensitive) :=
  ⟨rfl, rfl, rfl⟩

end Correspondence.Certificate
end
