# Ledger-integrity audit for the literal-L10 / (E1) / (SI+) moving-coboundary campaign

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (provenance and log audit; reproducible pure-stdlib check script, **58 PASS / 0 FAIL**): of the nineteen computation-and-theory workstreams of the preceding wave, only three produced final reports; the wave's campaign ledger and dossier were left at their launch templates, and the next wave's seed list named only those empty files. One further workstream left a passing 46-check audit log and a clean 430+26 seed rerun without a report; three others left unfinished drafts (39/4, a `NameError` crash, and 74/3) with no reports and therefore supply no evidence.
  2. `ERRATUM` (report integrity, abstract model class; exact rational arithmetic): the periodic/resonant transfer-model report claims **54 PASS / 0 FAIL**, but its own check log and a rerun of its check script give **49 PASS / 5 FAIL**. Two failures are false displayed values: for `b=(0,1/3,1/2)`, the centered primitive `alpha=(0,-5/18,-2/9,0)` has `max|alpha|=5/18` and `max_s|b_s-mean|=5/18`, not `2/9` (a printed `2/9 > 1/4` is also false). The other three failures come from a faulty assertion (`|(a-rad)-Bmid|=|a-b|>0` instead of `|a-(Bmid-rad)|=0`); the reported radii `34/77, 2/5, 1/10` are correct.
  3. `ERRATUM` (model class; 70-digit `Decimal`): a prior campaign ledger attached a `log10` residual of `~23.35` at `u=10^100, M=32` to the alternating coefficient sequence `3/10, 4/5`. The correct value is **23.7468** (`eta=1/4`); **23.3489** belongs to the `eta=1/10` sequence (difference `log10(2.5)=0.397940`). The unreported 46-check log records both numbers.
  4. `PROVED` (independent confirmation): the accumulated-residual sign-erratum report's certified counterexample is confirmed by a 70-digit Decimal bisection and 1000-step orbit: `v_N~136.16600484 > U_*=6`, `Psi(v_N)-Psi(h)=124.860360011971735`, printed residual `249.86036 > Eps_old=34.174327`, corrected residual `-0.139640` inside `Eps_Abel=23.757661`. Its printed window values `52.2324` and `38.3435` were computed with `M_e=5`; with the counterexample's `M_e=125` the correct values are `212.2324363` and `198.3435474`, preserving the Abel improvement.
  5. `PROVED` / salvage with erratum (abstract finite-dimensional model class): the resonant transfer-model report's surviving exact core independently re-derives - constraint ranks `5` for nonresonant `diag(1/2,1/3)`, `4` with null vector `x-y^2` for `diag(1/4,1/2)`, `4` with null vector `x^2-y^2` for `diag(1/2,-1/2)`, isotropic nullities `3` (`d=2`) and `7` (`d=3`), the `lambda=0` boundary; exact orbit `(4^{-k},2^{-k})` on the invariant parabola `x=y^2`, contraction bound `7/8`, tuning orbit `t 2^{-k}` with minimax radius `|t|/2`, and phase-model orbit constancy. This core may be used only with the `5/18` erratum and repaired assertions.
  6. `PROVED` (exact arithmetic for the transferred currency register, audited 18/0 by the scout report): `M(a)=4a+8` gives `M=20` at `a=3`; `C_v^(32)-C_v^(20)=4(2^32-2^20)(C_r+4C_theta)` for the inherited constant and `(16/9)(2^32-2^20)(C_r+2C_theta)` for the sharp one; at the normalized rational test point the sharp constant is `478/675 < 317/100`; the finite-depth estimator erratum gives `(sum c/u)/(sum 1/u)=1/2` versus the printed `A_L(sum c/u)/(sum 1/u)=1/4`; the split ratio `(1+ln N)/(ln(N/4+e))^2` exceeds 1 at `N=16,17` (`1.039743, 1.017061`) and first drops below 1 at `N=18` (`0.995740`); the step-margin peak is `e^{M/2-1}` (`3.27e6` at M=32, `8103` at M=20); the block-map saturated model has minimax `1`, sum `4(1-2^{-N})` and averaged `4/h`, while the fixed-theta Gaussian model has minimax `1/8`, sum `1/2-2^{-(N+1)}` and averaged `1/(2h)` - they must not be mixed.
  7. `PROVED` (governance audit): by 22:14 UTC eight of the twenty workstreams had reports on disk, nine were claim-only, and one was unstaffed. A launch-time owner-column mismatch was corrected by the campaign chief at 21:45 UTC. The live ledger still showed no occurrence of `M=20` while quoting `M=32` seven times; two preceding-wave reports were absent from the ledger and lane board; one lane-board row retained a stale template reference.
- **Scope:** document/provenance audit, exact rational arithmetic, 70-digit Decimal corroboration and log-integrity checks. All mathematical items are abstract scalar normal-form or finite-dimensional model-class statements. **No actual 4D SU(2) Wilson input is proved or refuted; literal L10, `(E1)`, `(SI+)`, `B_eff<=B_L`/`=B_L`, the scalar sequence, transient centering, and mass gap remain `OPEN`.**
- **Constants:** `c_G=11/(3*pi^2)`, `c_*=17/(3*pi^4)`, `gamma_2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11*pi^2)`; errata values `5/18`, `23.7468`, `23.3489`, `34.174327`/`23.757661`, `212.232436`/`198.343547`; currency `M=20`, `478/675<317/100`, peaks `e^15=3269017.37`, `e^9=8103.08`, radii `1` vs `1/8`, sums `4` vs `1/2`.
- **Files:** this public report; the internal version adds the reproducible check script and its log (`SUMMARY PASS=58 FAIL=0 TOTAL=58`) and a snapshot of the launch-window campaign ledger.
- **One-line public summary:** A ledger-integrity audit recovers three unharvested reports from the prior wave, shows that one flagship transfer-model report contradicts its own check log and carries wrong period-3 values while its rank-classification core survives, corrects a misattributed residual constant, and confirms the transferred `M=20` currency arithmetic.
- **Opening exploited:** the campaign entered the wave with all eight ledger items `OPEN`, a launch owner-column mismatch, three partial claims, and a seed list that named only empty prior-wave ledger files rather than the three reports actually produced.
- **Ledger item moved:** the errata register (period-3 values and check bug, alternating residual attribution, accumulated-residual window values, `M=20` currency arithmetic) and the dependency/conflict register (harvest edges from the prior-wave reports to the moving-coboundary, scalar-frontier, separator and bridge items).

## 1. Prior-wave harvest register

| Workstream outcome | Count | Disposition |
|---|---|---|
| Final reports | 3 | One accepted with a window-value erratum; one 18/0 currency register proposed for acceptance; one self-contradicted (49/5 vs 54/0) salvageable only with erratum |
| Passing checks, no report | 1 (46/0, plus 430/0 + 26/0 seed rerun) | Not a report; its residual-attribution values independently re-derived and used |
| Unfinished drafts, no report | 7 (131/0; 39/4; crash `NameError`; 82/0 referee run; 74/3; Lean fragment; probe) | Non-evidence |
| Claim only or absent | 8 | Unstaffed or unfinished |

The prior wave's campaign ledger still read "no claims accepted yet" and its dossier "Seeded only"; the next wave's seed list pointed only at those empty files.

## 2. Adjudicated errata

1. **Period-3 example.** `b=(0,1/3,1/2)`: mean `5/18`, minimax center `1/4`, radius `1/4`, gap `1/36` stand. `alpha=(0,-5/18,-2/9,0)` gives `max|alpha|=5/18`, and `max_s|b_s-mean|=5/18`; both printed `2/9` values are wrong. The inequality `maxdev > radius` is true with `5/18` and false with `2/9`.
2. **Check assertion.** Testing `|(a-rad)-Bmid|=0` is equivalent to testing `|a-b|=0`, so three endpoint pairs fail for any distinct values. The corrected endpoint test passes and the radii are right.
3. **Alternating residual.** For `3/10, 4/5` the deviation is `±1/4`, giving `log10` ratio `23.7468`; `23.3489` corresponds to deviation `±1/10`. The difference is `log10 2.5`.
4. **Accumulated-residual window values.** The report printed `W_old=52.2324`, `W_Abel=38.3435`, which evaluate the window formula with `M_e=5`; the counterexample has `M_e=125`, so `W_old=212.2324363`, `W_Abel=198.3435474`. The theorem, sign correction, `Eps_old`, `Eps_Abel` and ordering are unaffected.
5. **Cross-report agreement.** Two independent sibling reports quote the same corrected constants, and this audit's exact/Decimal checks agree; no contradiction was found among them.

## 3. Salvage core of the periodic/resonant report

Exact `Fraction` re-derivation confirms: nonresonant `diag(1/2,1/3)` rank 5 with trivial nullspace; multiplicative resonance `diag(1/4,1/2)` rank 4 with null vector `x-y^2`; sign resonance `diag(1/2,-1/2)` rank 4 with null vector `x^2-y^2`; isotropic contraction nullities `3` (`d=2`) and `7` (`d=3`); `lambda=0` boundary rank 1 with null vector `delta^2-delta_0 delta`; the polynomial contraction `F(x,y)=(x/4+(x-y^2)/16, y/2+(x-y^2)/8)` preserves `x=y^2`, has exact orbit `(4^{-k},2^{-k})`, box bounds and Lipschitz bound `7/8`, and its tuning family `p_t=x-y^2+t y` has orbit value `t 2^{-k}` and minimax radius `|t|/2`; the alternating-phase coefficient is constant on the orbit.

## 4. Currency arithmetic

Exact checks confirm the `M=20` row-sum exponent (`4*3+8`), both `C_v` difference identities, the rational test `478/675 < 317/100`, the estimator correction (`1/2` vs `1/4`), the split boundary (`N=18`), the margin peaks `e^15` and `e^9`, both saturated-model sum identities for `N=1..20`, the minimax radii `1` and `1/8`, and the factor-8 separation between the two saturated models.

## 5. Lane board and conflict register

- Material, non-fatal overlaps with distinct methods: (i) two lanes auditing the sharp `C_v`/pinning constants; (ii) four lanes touching the scalar rate/forcing frontier (signed harmonic operator, three-frontier classification plus finite testbeds, clean-room replication, state-dependent weighted forcing); (iii) three bridge lanes covering consumer interface, E/mass-gap/H2 contract, and external credits - their cut-sets and constant versions must be reconciled; (iv) several lanes touching the errata register - to be consolidated by the chief.
- Flags: the `M=20` currency note is absent from the live ledger text though sibling reports already use it; two prior-wave reports are absent from ledger and lane board; one lane-board row keeps a stale template reference; the chief's list of prior-wave reports lacking final reports omits seven additional unfinished drafts.

## 6. Reproducibility and scope

The accompanying pure-stdlib check script runs read-only and deterministically, ending `SUMMARY PASS=58 FAIL=0 TOTAL=58` (13 log/file consistency checks, 9 period-3 checks, 6 rank checks, 4 invariant-model checks, 6 Decimal counterexample checks, 8 residual/currency checks, 10 saturated-model/estimator/margin checks, 2 inherited-identity checks). All items are provenance, exact finite arithmetic, or abstract/model-class results; actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
