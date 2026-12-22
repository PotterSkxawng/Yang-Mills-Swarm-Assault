# Reading paths

The archive is large enough that the same entry point does not fit every reader. Pick the
path that matches your question. Each path links back to the evidence policy, errata, and
research index so you can check labels and corrections in place.

## Path 1: First visit

Goal: understand what the archive claims, what it refuses to claim, and how the attack is
organized.

1. [README](../README.md): status, high-level attack diagram, and scale of the archive.
2. [Status](../STATUS.md): open fronts and verified results at a glance.
3. [Attack map](ATTACK_MAP.md): decomposition into the existence chain and the two
   mass-gap targets.
4. [Results](../RESULTS.md): the main reductions, obstructions, and exact constants.
5. [Open problems](../OPEN_PROBLEMS.md): the minimal statements that remain unproved.

Use [Glossary](GLOSSARY.md) when a symbol or target name is unfamiliar.

## Path 2: Mathematician checking a target

Goal: trace one open target from definition to the reports that reduce it and the
obstructions that constrain a proof.

1. [Open problems](../OPEN_PROBLEMS.md): choose a numbered target.
2. [Evidence policy](EVIDENCE_POLICY.md): understand the label vocabulary and the no-claim
   rule.
3. [Attack map](ATTACK_MAP.md): locate the target in the implication structure.
4. [Research index](../research/INDEX.md): read the reports for that target, starting with
   the orientation reports and then the audit or verification report.
5. [Errata](../ERRATA.md): check whether a constant or claim has been corrected or
   withdrawn.

For the principal-box target, a typical sequence is
[THRESHOLDS.md](../research/THRESHOLDS.md) -> [PRINCIPAL_BOX_ATTACK.md](../research/PRINCIPAL_BOX_ATTACK.md) ->
[FVC_THEOREM.md](../research/FVC_THEOREM.md) -> [TRACE_POSITIVITY.md](../research/TRACE_POSITIVITY.md) ->
[OPEN_PROBLEMS.md](../OPEN_PROBLEMS.md). For the block-averaging target, start with
[SDPI_GRAM_CLOSE.md](../research/SDPI_GRAM_CLOSE.md) and [XAVG_RP.md](../research/XAVG_RP.md),
then read [M2_COHERENCE.md](../research/M2_COHERENCE.md), [BL_SCALING.md](../research/BL_SCALING.md),
and the counterexample reports [NOGO_THEOREM.md](../research/NOGO_THEOREM.md) and
[U1_FAILURE_THEOREM.md](../research/U1_FAILURE_THEOREM.md).

## Path 3: Lean and formalization reviewer

Goal: check what is machine-checked, what is assumed, and how the formal statements track the
reports.

1. [Formalization guide](FORMALIZATION.md): scope, axioms, and checking commands.
2. [Lean workspace](../lean/README.md): directory layout and toolchain pins.
3. [Lean fidelity audit](../research/LEAN_FIDELITY_AUDIT.md): statement-fidelity review.
4. [Smith Lean audit](../research/SMITH_LEAN_AUDIT.md): independent audit of the companion
   formalization behind the Smith preprint.

Proved declarations use only the standard Lean axioms. Analytic hypotheses that are not
proved in Lean are isolated in the formal statements and linked back to the corresponding
open problems.

## Path 4: Referee or auditor

Goal: verify provenance, identify accepted items, and apply corrections before citing or
extending a result.

1. [Consolidated review](../reviews/CONSOLIDATED_REVIEW.md): accepted verifications,
   reductions, testbeds, and open items.
2. [Claim ledger](../ledger/README.md) and [CLAIMS.md](../ledger/CLAIMS.md): primary-source
   claims, verbatim quotations, locators, and discrepancies.
3. [Manifest of sources](../ledger/MANIFEST-sources.md): provenance, HTTP status, byte
   sizes, and hashes for the archived sources.
4. [Errata](../ERRATA.md): corrections and withdrawn claims, with precedence over older
   report text.
5. [Evidence policy](EVIDENCE_POLICY.md): the label rules used across the archive.

The repository does not redistribute raw source files. The ledger records provenance;
the manifest records source identity.

## Path 5: Route designer or future contributor to the mathematics

Goal: find a concrete missing estimate that can be attacked without repeating a closed
route.

1. [Open problems](../OPEN_PROBLEMS.md): choose one numbered input.
2. [Attack map](ATTACK_MAP.md): read the closed-route table before choosing a method.
3. [Route-oriented reports](../research/INDEX.md): check the theme index for the target and
   the counterexample or audit report next to it.
4. [Errata](../ERRATA.md): check retracted targets and corrected constants.
5. [Governance](../GOVERNANCE.md) and [Contributing](../CONTRIBUTING.md): read the read-only
   archive policy before planning any change to the public tree.

On the principal-box side, the exact reductions leave a finite-box weak-coupling estimate or
a continuum spectral limit. On the block-averaging side, the open inputs are uniform Wilson
bounds and intermediate-law control. On the existence side, literal L10, local cancellation,
history-uniform coefficients, volume-uniform remainders, UV transfer, and reconstruction
remain separate obligations.

## Path 6: Citation and licensing

1. [CITATION.cff](../CITATION.cff): citation metadata for the archive.
2. [LICENSE](../LICENSE): MITNC-1.0 terms and exclusions.
3. [Governance](../GOVERNANCE.md): ownership and release rules.
4. [Errata](../ERRATA.md): versioned corrections to cite alongside the archive.

## See also

- [Documentation hub](README.md)
- [Attack map](ATTACK_MAP.md)
- [Architecture](ARCHITECTURE.md)
- [Evidence policy](EVIDENCE_POLICY.md)
- [Research index](../research/INDEX.md)
- [Errata](../ERRATA.md)
