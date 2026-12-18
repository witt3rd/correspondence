# First formal scope: exact decisions from deterministic representations

**Design record · 0.1.** Source: [the initial discipline](../DISCIPLINE.md) and [the fictional certificate](../examples/water-report.md) at `0534b1d`. The mathematical targets were discussed before this record. They are elementary consequences of standard logic and factorization through fibres, not claims of novelty or a blind empirical test.

**Question.** For a fixed question about an original state, can the answer be recovered from a representation alone? A representation may discard information. It must not merge two states that need different answers to that question.

Let `f : X → Y` be a total deterministic representation, `P : X → Prop` the original property, and `Q : Y → Prop` a proposed reading. `Exact f P Q` means `∀ x, P x ↔ Q (f x)`. `Representable f P` means that *some* such `Q` exists. In particular the latter does not certify a reader already in production. Soundness runs from the passed check back to the intended property. All seven obligations below are fixed before implementation.

| Source obligation and locator | Formal target and inputs | Narrowing or added assumptions | Required result and limit |
|---|---|---|---|
| C1 · §2, preserve consequential distinctions | `representable_iff` for all `f, P` | One binary proposition, exact answers, no side information | Existence of a reading iff `P` agrees within every fibre. Not an algorithm for arbitrary types. |
| C2 · §5, show a passing representation that loses a consequential difference | `collision_obstructs` for `a b : X` with equal images, `P a`, `¬ P b` | Two admissible states, not just two possible descriptions | No exact reader. Not a verdict on which state actually occurred. |
| C3 · §2, preserve justification through a chain | `sound_comp` for `f : X → Y`, `g : Y → Z`, `P,Q,R` and both soundness hypotheses | The intermediate predicate is the same on both edges | Sound composite; no guarantee that either edge is sound in a real deployment. |
| C4 · §3, postprocessing alone cannot restore a distinction | `no_recovery` given `¬ Representable f P` and `g : Y → Z` | Deterministic, no extra evidence | No exact recovery through `g ∘ f`. Not a bound on approximate or statistical inference. |
| C5 · §5, test for blanket refusal | `reject_all` for arbitrary `f,P`, with a positive witness for incompleteness | Total yes/no check; no timing or fairness | Always false is sound but incomplete when a legitimate case exists. |
| C6 · §7, review after premise changes | `transport` for predicates `old,new,C` on one domain; `weakening_counterexample` on `Bool` | Same meaning of conclusion, pointwise implication | Strengthening suffices; weakening alone does not guarantee transfer. A lost proof does not imply a false conclusion. |
| C7 · §5 and §7, check the decision rather than its description | `check_pass_iff`, `check_failure`, `check_total` for `xs : List X`, `f : X → Y`, `[DecidableEq Y]`, `p : X → Bool` | Finite enumeration; equality and the supplied decision are trusted inputs | Pass iff an exact Boolean reader exists **on the list**. Failure returns two listed states with equal images and different required answers. Terminate structurally. No claim of coverage beyond the list without evidence. |

## Acceptance and stopping rule

- Check the declarations with Lean 4.37.0, Core/Std only. No placeholders, custom axioms or native proof shortcuts. Report compilation, theorem assumptions, replay and independent checks separately.
- Demonstrate a failed and a successful representation. For the fictional certificate distinguish *actual compliance* from *permission supported by a bound*. Include an omitted-state example and an empty list; do not present the absence of tested cases as evidence of coverage.
- Apply the checker to its own outputs. Show a property preserved by a summary and a property it loses. Include an example where an exact reader exists but a particular reader is wrong.
- Record limitations and hand off for independent review. Stop here. Natural-language fidelity, evidence independence, probabilistic error, causal effects, empirical usefulness and soundness of the proof system itself are not consequences of these theorems.
