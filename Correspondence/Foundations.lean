module

@[expose] public section

/-! Exact binary questions about deterministic representations. See docs/FORMALIZATION.md. -/
namespace Correspondence

universe u v w
variable {X : Type u} {Y : Type v} {Z : Type w}

def Sound (f : X → Y) (P : X → Prop) (Q : Y → Prop) : Prop :=
  ∀ x, Q (f x) → P x

def Complete (f : X → Y) (P : X → Prop) (Q : Y → Prop) : Prop :=
  ∀ x, P x → Q (f x)

def Exact (f : X → Y) (P : X → Prop) (Q : Y → Prop) : Prop :=
  ∀ x, P x ↔ Q (f x)

def Representable (f : X → Y) (P : X → Prop) : Prop :=
  ∃ Q, Exact f P Q

def PreservesDistinctions (f : X → Y) (P : X → Prop) : Prop :=
  ∀ a b, f a = f b → (P a ↔ P b)

/-- C1. This is logical factorization, not effective decidability. -/
theorem representable_iff (f : X → Y) (P : X → Prop) :
    Representable f P ↔ PreservesDistinctions f P := by
  constructor
  · rintro ⟨Q, h⟩ a b hab
    rw [h a, h b, hab]
  · intro h
    refine ⟨fun y => ∃ z, f z = y ∧ P z, fun x => ⟨fun hx => ⟨x, rfl, hx⟩, ?_⟩⟩
    rintro ⟨z, hz, hp⟩
    exact (h z x hz).mp hp

/-- C2. A single pair can defeat every exact reader of this representation. -/
theorem collision_obstructs {f : X → Y} {P : X → Prop} {a b : X}
    (same : f a = f b) (yes : P a) (no : ¬ P b) : ¬ Representable f P :=
  fun h => no (((representable_iff f P).mp h a b same).mp yes)

/-- C3. The same Q occurs at both sides of the intermediate boundary. -/
theorem sound_comp {f : X → Y} {g : Y → Z} {P : X → Prop} {Q : Y → Prop} {R : Z → Prop}
    (first : Sound f P Q) (second : Sound g Q R) : Sound (g ∘ f) P R :=
  fun x h => first x (second (f x) h)

/-- C4. No side channel: g has access only to the image under f. -/
theorem no_recovery {f : X → Y} {P : X → Prop} (g : Y → Z)
    (lost : ¬ Representable f P) : ¬ Representable (g ∘ f) P := by
  rintro ⟨R, h⟩
  exact lost ⟨R ∘ g, h⟩

/-- C5. Sound even on an empty domain; incomplete if a positive case exists. -/
theorem reject_all (f : X → Y) (P : X → Prop) :
    Sound f P (fun _ => False) ∧ ((∃ x, P x) → ¬ Complete f P (fun _ => False)) := by
  refine ⟨fun _ h => h.elim, ?_⟩
  rintro ⟨x, hx⟩ h
  exact h x hx

/-- C6. Transfer an implication under a stronger premise on the same domain. -/
theorem transport {old new C : X → Prop} (stronger : ∀ x, new x → old x)
    (original : ∀ x, old x → C x) : ∀ x, new x → C x :=
  fun x h => original x (stronger x h)

/-- C6. Weakening to True loses a conclusion, without losing every conclusion. -/
theorem weakening_counterexample :
    (∀ x : Bool, x = true → True) ∧
    (∀ x : Bool, x = true → x ≠ false) ∧
    ¬ (∀ x : Bool, True → x ≠ false) := by
  exact ⟨fun _ _ => trivial, by decide, fun h => h false trivial rfl⟩

end Correspondence
end
