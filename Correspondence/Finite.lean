module

public import Correspondence.Foundations

@[expose] public section

namespace Correspondence

universe u v
variable {X : Type u} {Y : Type v}

/-- A reader agrees with every listed decision. No requirement off the sample. -/
def ExactOn (xs : List X) (f : X → Y) (p : X → Bool) (read : Y → Bool) : Prop :=
  ∀ x ∈ xs, read (f x) = p x

/-- An independently inspectable reason no such reader can exist. -/
def Conflict (xs : List X) (f : X → Y) (p : X → Bool) (a b : X) : Prop :=
  a ∈ xs ∧ b ∈ xs ∧ f a = f b ∧ p a ≠ p b

variable [DecidableEq Y]

/-- C7. Exhaustive ordered pairs. `none` means no collision on the input list only. -/
def check (xs : List X) (f : X → Y) (p : X → Bool) : Option (X × X) :=
  (xs.flatMap fun a => xs.map fun b => (a, b)).find? fun pair =>
    decide (f pair.1 = f pair.2 ∧ p pair.1 ≠ p pair.2)

/-- A concrete reader for a passed sample. False off the sample is just a default. -/
def reader (xs : List X) (f : X → Y) (p : X → Bool) (y : Y) : Bool :=
  xs.any fun a => decide (f a = y) && p a

variable {xs : List X} {f : X → Y} {p : X → Bool}

theorem check_failure {a b : X} (h : check xs f p = some (a, b)) :
    Conflict xs f p a b := by
  unfold check at h
  obtain ⟨x, hx, hpair⟩ := List.mem_flatMap.mp (List.mem_of_find?_eq_some h)
  obtain ⟨y, hy, he⟩ := List.mem_map.mp hpair
  cases he
  have found := List.find?_some h
  exact ⟨hx, hy, of_decide_eq_true found⟩

theorem checked_reader (h : check xs f p = none) : ExactOn xs f p (reader xs f p) := by
  intro x hx
  apply Bool.eq_iff_iff.mpr
  simp only [reader, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨a, ha, same, yes⟩
    have agree : p a = p x := by
      unfold check at h
      apply Decidable.byContradiction
      intro ne
      exact List.find?_eq_none.mp h (a, x)
        (List.mem_flatMap.mpr ⟨a, ha, List.mem_map.mpr ⟨x, hx, rfl⟩⟩)
        (decide_eq_true ⟨same, ne⟩)
    exact agree.symm.trans yes
  · intro yes
    exact ⟨x, hx, rfl, yes⟩

omit [DecidableEq Y] in
theorem conflict_excludes_reader {a b : X} (h : Conflict xs f p a b) :
    ¬ ∃ q, ExactOn xs f p q := by
  obtain ⟨ha, hb, same, ne⟩ := h
  rintro ⟨q, hq⟩
  exact ne ((hq a ha).symm.trans ((congrArg q same).trans (hq b hb)))

theorem check_pass_iff : check xs f p = none ↔ ∃ q, ExactOn xs f p q := by
  constructor
  · exact fun h => ⟨_, checked_reader h⟩
  · intro ok
    cases h : check xs f p with
    | none => rfl
    | some pair =>
      obtain ⟨a, b⟩ := pair
      exact (conflict_excludes_reader (check_failure h) ok).elim

/-- Total terminating code, with an exhaustive specification of both return cases. -/
theorem check_total (xs : List X) (f : X → Y) (p : X → Bool) :
    (check xs f p = none ∧ ExactOn xs f p (reader xs f p)) ∨
    ∃ a b, check xs f p = some (a, b) ∧ Conflict xs f p a b := by
  cases h : check xs f p with
  | none => exact .inl ⟨rfl, checked_reader h⟩
  | some pair =>
    obtain ⟨a, b⟩ := pair
    exact .inr ⟨a, b, rfl, check_failure h⟩

/-- Lifting a finite pass to C1 requires explicit coverage of the domain. -/
theorem covered_pass (covers : ∀ x, x ∈ xs) (pass : check xs f p = none) :
    Representable f (fun x => p x = true) := by
  refine ⟨fun y => reader xs f p y = true, fun x => ?_⟩
  exact iff_of_eq (congrArg (fun b => b = true) (checked_reader pass x (covers x)).symm)

end Correspondence
end
