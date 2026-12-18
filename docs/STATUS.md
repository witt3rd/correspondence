# What the formal core establishes

**Working draft 0.1 · Lean-only verification · independent assessment pending.** Written obligations: `822a9cd`. Implementation checked: `d22c4fc`. The [initial prose](../DISCIPLINE.md) predates the formalization. The checker addresses a narrow question about information loss, not every principle in that document.

## Result in one sentence

A representation retains enough information to answer a yes/no question exactly **if and only if** any two states represented identically require the same answer. A representation can therefore be adequate for one decision and inadequate for another.

### Run it

Use the Lean 4.37.0 toolchain pinned in `lean-toolchain`. No external Lean packages or mathematical libraries are required. From the repository root:

```sh
lake build
lake exe demo
lake env lean Examples.lean
lake env lean Audit.lean
```

`demo` runs five fixed cases. To check your own finite model, supply a Lean list of admissible states, a representation with decidable equality on its outputs, and a Boolean reference decision. For example:

```lean
import Correspondence

-- A summary replaces both values with the same label.
#eval Correspondence.check [2, 7] (fun _ => "below ten") (fun x => decide (x < 5))
-- some (2, 7)
```

`some (a,b)` means the two listed states become indistinguishable but require different answers. `none` means no such pair **on the supplied list**. It is not permission to act. The checker materializes all ordered pairs: quadratic space and pair count, suitable only for small examples. Termination of the definition does not guarantee adequate memory or time on a particular machine.

## Source-to-theorem review

The [original targets](FORMALIZATION.md) give scope and assumptions. Below are the corresponding implementation results. Read `P` and `Q` as propositions about states; `p` and `read` are Boolean functions in the finite checker.

| Written claim | Declaration and conditions | Difference from everyday use | What is established |
|---|---|---|---|
| C1 · preserve relevant distinctions | [representable_iff](../Correspondence/Foundations.lean), all total `f : X → Y` and `P : X → Prop` | Exact truth, one property; no noise | Factorization through `f` iff `P` is constant on fibres. The proof constructs a predicate, not a general algorithm. |
| C2 · demonstrate loss | [collision_obstructs](../Correspondence/Foundations.lean), `f a = f b`, `P a`, `¬ P b` | Both states must be admissible | No exact reading on this domain. It does not say which state occurred. |
| C3 · compose sound checks | [sound_comp](../Correspondence/Foundations.lean), `Sound f P Q`, `Sound g Q R` | Same intermediate predicate and compatible domains | `Sound (g ∘ f) P R`. Soundness alone says nothing about whether a valid case passes. |
| C4 · no recovery by processing alone | [no_recovery](../Correspondence/Foundations.lean), `¬ Representable f P`, any `g : Y → Z` | No new information or independent inputs | No exact reader after composition. Estimates or additional measurements are not ruled out. |
| C5 · vacuous assurance | [reject_all](../Correspondence/Foundations.lean), any `f,P`; `∃ x, P x` for incompleteness | Only binary checks | Blanket rejection is sound and misses every required positive case. |
| C6 · transfer after revisions | [transport and weakening_counterexample](../Correspondence/Foundations.lean), pointwise stronger premise and unchanged conclusion; Boolean counterexample | Does not discover dependencies or test whether the change was faithful | A sufficient transfer condition and a counterexample to unrestricted transfer under weakening. |
| C7 · executable check | [check_pass_iff, checked_reader, check_failure, check_total](../Correspondence/Finite.lean), any list `xs`, `f`, `p`, `[DecidableEq Y]` | Caller supplies domain, reference decision and representation. `covered_pass` requires `∀ x, x ∈ xs` for a global conclusion. | Pass iff a Boolean reader exists on the list. A concrete reader works there; every failure is a real conflict. Totality follows from terminating list operations. |

## Self-application: what is lost when we shorten a report?

[Reflexivity.lean](../Correspondence/Reflexivity.lean) takes outputs from real invocations of `check`. They include `none`, `some (0,1)` and `some (0,2)`. It runs the checker again, this time with a summary keeping only whether a report passed.

| Question about the report | Result |
|---|---|
| Did the check pass? | Preserved for every report (`status_exact`). |
| Was the failure witness specifically `(0,1)`? | Lost. The two failing reports give the same bit and require different answers. No alternative reader of that bit can answer this question on the three reports (`no_witness_reader`). |
| Does an adequate representation mean every decoder works? | No. An always-true reader fails even on the status question (`wrong_reader`). |
| Does a pass certify coverage? | No. Both the empty and one-state lists pass where the two-state list fails (`missing_cases`). |

This led to a concrete reporting choice: the [demo](../Main.lean) prints the failure pair and qualifies a pass as applying to listed cases. That is a design response, not an end-to-end proof of the terminal output. The theorem does not certify the renderer, compiler, human interpretation, soundness of Lean, or effectiveness of the broader discipline.

## Where the example stops

[Certificate.lean](../Correspondence/Certificate.lean) models the [fictional water report](../examples/water-report.md) with natural-number concentrations and strict nondetection. A limit of 10 cannot distinguish actual values 2 and 7. Yet the limit alone suffices to say whether **all** consistent concentrations fall below 5. `warrant_iff` proves the latter characterization for every model sample. The assumptions exclude measurement error and do not model sampling, shipping, regulatory authority or a changing certificate. The two concentrations in a witness are possible worlds, not observations.

## Verification record and independent challenge

- Clean build from the implementation commit, Lean 4.37.0 (`8ace68f`), Linux x86-64: passed. [Boundary cases](../Examples.lean) and compiled demo ran successfully. No placeholders or custom axioms were introduced.
- [Axiom report](../Audit.lean): 23 named theorems, nine with no axiom dependencies; the remainder use subsets of `propext` and `Quot.sound`. These are not 23 independent confirmations of a methodology.
- `lake env leanchecker-paranoid <module>` returned success separately for `Correspondence.Foundations`, `Correspondence.Finite`, `Correspondence.Certificate`, `Correspondence.Reflexivity`, `Correspondence` and `Main`. This is Lean replay. Separate tools `nl-fast` and `lean4lean` could not read the artifacts (format 4 / incompatible headers). No independent kernel success is claimed.
- The authoring assistant performed these checks. **Independent review is open.** First reconstruct the obligations from the prose without using the declaration list. Look especially for a mismatch between *representability* and *a specific reader being correct*, and between *the supplied cases* and *the intended domain*. Challenge the certificate model and the significance of the self-application. Report corrections through [the contribution process](../CONTRIBUTING.md).

A clean formal result and a failed claim of practical usefulness could coexist. [Effectiveness remains an empirical question.](../CHALLENGES.md)
