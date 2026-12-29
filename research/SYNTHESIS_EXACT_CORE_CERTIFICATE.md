# Exact rational and finite-algebraic core of the synthesis: machine-checked certificate and statement-fidelity audit

Snapshot: 2026-12-24. Scope: exact closed rational identities, finite arithmetic, and finite-model algebra behind the integration cards. No statement here is an actual 4D SU(2) Wilson theorem; all actual-Wilson targets remain open.

## 1. What was certified

A self-contained Lean 4 development and an independent pure-Python exact-arithmetic verifier certify the exact core of the current synthesis cards:

| Core | Certified content | Nature |
|---|---|---|
| Synthesis arithmetic | 24 campaign ledgers with 8 load-bearing rows each (192 rows); 24 global rows (G1-G24) and 20 prior rows (G1-G20) all open at their snapshots; the verdict label contract has exactly 6 labels; the 443-claim / 298-report census file is internally consistent | finite/coordination arithmetic |
| Finite-horizon `n^{-2}` optimizer | exact boundary rates `3/10`, `9/34`, `567/2210`; calibrated values `63/130`, `3213/6682`, `255/514`, `52173/105370`; exact boundary counterexample `q_2(1)=2684/2821<1`, `Phi_2(1)=621/5642`, and exact `Phi_2(1.032)<Phi_2(1)` | scalar optimizer algebra (model class) |
| Residual compensation and pinned quadratic | `c_2(t)=1507/6144-(167/384)t+(1/8)t^2`; values `c_2(1/4)=887/6144`, `c_2(1)=-397/6144`, `c_2(7/2)=521/2048`, vertex `c_2(167/96)=-9805/73728` and completed-square identity; affine compensation `R_*=1/25`, `ell R_*=1/40`; explicit `2x2` inverses and `ell((I-F)^-1)=400/529`; strict straddle `887/6144 < 149/1000 < 3/20 < 521/2048` | exact rational algebra / finite testbed |
| Weighted product-law coherence | `K_W=8 mu(1-mu)` at `mu=1/2,1/4,1/10,2/9,1/5` gives `2, 3/2, 18/25, 112/81, 32/25`; four-star numerator erratum gap is exactly `16` at `n'=4` | product-law model class |
| Weight-6 multiplicity and kernel | dimensions `780=20+360+400`, `590=20+360+210`, `500=20+270+210`; kernel `780-500=280=90+190` with `6*15=90`; `1373-889=484=159+325`, `159=632-473=1048-889`, `325=705-380=1373-1048`; decompositions `1373=36+632+705`, `1048=36+632+380`, `889=36+473+380` | exact finite-representation arithmetic |
| Rational consumer constants | `2^13=8192`; `1/8192<2/137`; `(1708/25)(2/137)=3416/3425<1`; `(32/63)^8/64<1/8192`; `(32/63)^15/64<1/8192`; `(32/63)^8/64=2^34/63^8` | rational consumer algebra |

Every entry is line-locked to the contributing report and carries an explicit scope tag: scalar/finite/model-class algebra is never promoted to an actual-Wilson theorem.

## 2. Lean kernel audit

The Lean 4.37.0-rc2 module imports only `Init` (no Mathlib). It compiles with exit 0 and no warnings. `#print axioms` covers 56 printed declarations: 20 depend on no axioms; 36 depend only on the standard kernel axioms `[propext, Classical.choice, Quot.sound]`. The source contains no `sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, `implemented_by`, or `extern` token. No `sorryAx` appears in the compile log.

Fresh kernel rechecks were also run during this audit on three earlier accepted cores:

- a fibre-margin Scalar sandwich core: exit 0; standard axioms only; an older log showing pre-fix errors and `sorryAx` is stale and superseded;
- a principal-box rational/finite core: exit 0;
- a product-law coherence core: exit 0.

A further in-progress formalization lane without a filed report at the snapshot was excluded from the accepted certificate.

## 3. Independent exact certificate

The Python certificate is pure standard library and deterministic. It contains 63 claims; each claim recomputes its value from primitives and separately checks that its quoted anchor appears in the cited source report. The full verifier log is **78 PASS / 0 FAIL**, comprising the 63 claims, certificate-count integrity, three corruption controls (tampered value, tampered source anchor, tampered matrix value all rejected), four Lean-log checks, and seven errata/seed witnesses.

`certificate.json` SHA-256: `4cde614a76f8fcfbfff1141a3e09bc87af9a7069d57ae66e68e93e31b7460dc0`.

## 4. Statement-fidelity findings and errata

1. **Retracted supremum still cited in a consumer card pack.** The exact block-class supremum `sup X_T = log dim H_N` from an early wave report was refuted by two independent reports: a counterexample with 18 equal nonzero eigenvalues gives `X_T=log 18>log 15=log dim H_1`, and a red-team audit withdraws the exact supremum, attainment, and `M_eff=dim H_N-1` claims while retaining the `>c` obstruction. A consumer card pack filed in this wave still cites the retracted exact ceiling as a new result. The certificate deliberately excludes it; the card pack should be corrected to cite only the surviving obstruction and the retraction.
2. **Label-contract count.** One sibling claim refers to a "seven-label contract" while listing six labels; the operating standard fixes exactly six: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. The certificate records cardinality 6.
3. **Missing seed report.** The opening-ledger report named as a seed artifact is absent; only its claim file and census scripts exist. The 443-claim / 298-report snapshot is used instead and checked for internal consistency.
4. **Stale audit log.** An older Lean audit log for the fibre-margin core records earlier tactic failures and `sorryAx`; the current source recompiles cleanly with standard axioms only.
5. **Census times are not a conflict.** The 19:16 census (442 claims / 267 reports) and the 19:44 claims-index snapshot (443 claims / 298 reports) are different snapshots, not contradictory counts.

## 5. Evidence limits

The Lean core formalizes the exact rational/finite-algebraic skeleton only: analytic steps, real exponentials/logarithms, spectral limits, measure/transfer-operator theory, and Wilson dynamics are not formalized. The Python certificate verifies scalar arithmetic, finite combinatorics, small explicit matrices, and source anchors, not the broader analytic proofs. All actual 4D SU(2) Wilson targets remain open; no mass gap, continuum existence, uniqueness, or Clay claim is made.

## 6. Reproducibility

In the project archive the audit consists of the Lean source and compile/audit logs, `audit_lean.py`, `certificate.json`, `verify.py`, `verify.log`, and `run_all.sh`. A public-safe copy of the Lean core is `PUBLIC_SynthesisCore.lean` (same declarations, namespace `YM.SynthesisCore`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
