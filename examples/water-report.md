# Worked review: the certificate that said “not detected”

**Fictional example.** The substance, values and rule are invented to isolate an inference. They are not health guidance or regulatory limits.

## Decision and sources

A distributor must decide whether to release lot L. The fictional rule R1 allows release only when accepted evidence establishes that the concentration in a specified sample is below **5 units/L**. For this example, take the sample as representative and ignore measurement error. The idealized assay reports “not detected” exactly when the concentration is below its reporting threshold.

- **Certificate C1**: “Lot L, sample S. Not detected. Reporting threshold: 10 units/L.”
- **Summary S1**: “The substance is absent.”
- **Rule implementation**: release when the supplied numeric concentration is less than 5. Its comparison is verified for numeric inputs.
- **Adapter**: translates “not detected” into the number 0.
- **Release log**: “Release command accepted.”

Stop after assessing whether the record justifies release and whether it establishes that shipment occurred. Do not infer the actual concentration.

## Correspondence review

| Source and locator | Next statement or effect | What changed | Judgment |
|---|---|---|---|
| C1: concentration below 10 | S1: concentration equals 0 | An upper bound became an exact value. | Reconstruction failure. C1 does not say this. |
| C1 and R1 | Below 10 therefore below 5 | The required bound is stricter than the evidence. | Argument failure. Even the accurately quoted certificate is insufficient. |
| Adapter output 0 | Numeric check returns true | The comparison is correct for the supplied number. | The verified rule never checked the meaning of its input. |
| Command accepted | Lot shipped | Acknowledgment became a claim about a subsequent physical event. | Open. No independent dispatch observation is in the record. |

### What, exactly, was refuted?

A sample containing **7 units/L** satisfies C1 and fails R1. That refutes the universal claim *every sample passing this assay’s nondetection check meets the release limit*. It does not establish that **this** lot contains 7, that this lot violates the limit, or that the laboratory made an error.

A sample containing **2 units/L** yields the same report and meets the concentration limit. The evidence cannot distinguish these worlds. Consequently, **release is not justified by C1 alone; actual compliance is unknown**. Rejecting the inference is not a finding of contamination.

### A control against excessive refusal

If a valid certificate for the same sample instead has a threshold of **3 units/L**, nondetection establishes a concentration below 5 under the example’s assumptions. A reviewer who always refuses nondetections misses that distinction. The required information is the bound, not an exact concentration.

## Change record

Suppose the laboratory issues **C2**, confirming that the actual threshold was 3 and C1 printed the wrong value. Authenticate the correction and bind it to the same sample. C2 now supports the threshold decision. It still does not support S1’s claim of absence. The adapter’s translation remains wrong. The release log still does not establish shipment. A decision before C2 must be evaluated against evidence available at the time.

The laboratory’s correction, the reviewer’s proposed change to the adapter and an independent repeat assay would be three different contributions. Another summary of C2 would not be a repeat assay.

## Apply the discipline to this example

This example demonstrates a distinction in elementary logic. It does **not** demonstrate that this review practice prevents real incidents, outperforms existing practice, or handles uncertain sampling. A critic can accept every step here and reject the broader methodology. [That distinction is one of our open challenges.](../CHALLENGES.md)
