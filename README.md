# Correspondence

**A proposed discipline for checking what survives between a claim, its evidence and its consequences.**

A laboratory reports that a substance was *not detected above a threshold*. A summary says the substance was *absent*. A decision system correctly applies a rule for samples known to be safe. An operator receives a green light.

The instrument can be calibrated, the quotation traceable, the rule formally proved and the software working exactly as specified. The release can still be unjustified.

**Where did the right to say “safe” come from?**

Correspondence is the practice of answering that question at every consequential change of representation. It applies to human reasoning, scientific models, formal proofs, automated decisions and public communication. It applies just as strongly when we criticize someone else’s work.

**Status: working draft 0.1 · open to challenge · not a certification scheme.** We have not established that applying this method improves outcomes across disciplines. [Help test that claim.](CHALLENGES.md)

## A five-minute review

Pick one conclusion someone might act on. Put it beside its strongest supporting evidence. Then write three sentences:

1. **The evidence establishes** … under these conditions.
2. **To reach the conclusion we also need** … because …
3. **The evidence could still be right and the conclusion wrong if** …

Try to make the third sentence concrete. If you succeed, you have located a gap in that inference. You have not necessarily disproved the conclusion. If you cannot find a counterexample, you have not thereby proved the inference.

[Read a worked example](examples/water-report.md) · [Use the review template](REVIEW.md) · [Read the discipline](DISCIPLINE.md)

## The same question in different work

| Boundary | What might be true | What still needs justification |
|---|---|---|
| Historical text → interpretation | The quotation is exact. | The author meant what we attribute to them in this context. |
| Hypothesis → mathematics | The chosen space admits a solution. | The observed phenomenon requires that space. |
| Specification → proof | Every accepted request is valid. | Valid requests can actually succeed; a system that refuses everything also satisfies the first sentence. |
| Search → evidence | The retrieved source discusses the claim. | It supports that claim rather than reporting, qualifying or disputing it. |
| Decision → action | A command was acknowledged. | The intended effect occurred once, on the right target, under valid authority. |
| Measurement → intervention | An effect was observed in a sample. | The intervention caused it and the result applies to this population. |
| Correction → public record | The original report was amended. | Decisions, summaries and people relying on the old report were reached. |

Different fields require different warrants. A proof is not an experiment; an experiment is not authorization; an authorization is not evidence that an action succeeded.

## A small part you can run

Is a pass/fail summary enough to audit a failed check? We used a verified finite checker on **its own reports**. The summary preserves the status but loses the information needed to identify the failure witness. The same distinction separates what a certificate warrants from what is actually in the sample.

[Run the Lean demo and inspect the limits](docs/STATUS.md) · [Original seven obligations](docs/FORMALIZATION.md) · [Formal library](Correspondence/)

Only the narrow mathematical claims are machine-checked. The discipline as a whole is not self-certifying. You do not need Lean to use or criticize it.

## How to use this repository

- **Reviewers:** start with a failure someone cannot afford. Reconstruct the obligation before adopting the author’s checklist.
- **Practitioners:** specialize the [review record](REVIEW.md) locally. Keep domain-specific evidence and acceptance tests with the work they describe. No particular software, organization or model is required.
- **Critics:** show us a case where this discipline misses a consequential error, rejects sound work or costs more than it saves. [How to contribute](CONTRIBUTING.md).

The proposal draws on established practices in requirements traceability, verification and validation, assurance cases, source criticism, reproducible research and provenance. [Background and limits](BACKGROUND.md) explains what we are and are not claiming as a contribution.

> Never let the authority of the machinery exceed the authority of the evidence.

## License

The written discipline, documentation, review templates and prose examples are licensed under [CC BY 4.0](LICENSES/CC-BY-4.0.txt). Software, including Lean source, code snippets and build configuration, is licensed under [Apache 2.0](LICENSES/Apache-2.0.txt). These licenses apply to the respective materials, not as a choice between licenses. Third-party material retains its own terms.

Suggested attribution: *Correspondence*, Donald Thompson and contributors, with a link to the version used. Identify any adaptations.
