# Opening 23 red-team audit: 1D Ising BL/X_avg, boundary rank, low-D separators

**Slot:** report (R1 Red-Team, Opening 23) · **Wave:** report · **Date:** 2026-12-23
**Scope:** Adversarial audit and consolidation of Opening 23: exact 1D Ising all-`L` BL divergence, 2D Z2 tubes, boundary-rank counterexamples, normalized `(X_avg)` tests, and rigorous separation of `(BL)` from `(H2)`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **The actual 4D SU(2) Wilson wall is unchanged (`OPEN`).** Nothing here proves or refutes `(BL)`, `(H2)`, `(X_avg)` or the mass gap for actual 4D SU(2) Wilson. All positive results are exact finite algebra, exact 1D/2D toy testbeds, or conditional/structural statements. The Clay problem remains `OPEN`.
2. **1D Ising all-`L` BL divergence is `PROVED` and independently verified; exact arithmetic checks pass.** The inherited finite-`L` formulas of report and report agree exactly; two algebraically distinct expressions for `q_n(t)` agree coefficient-wise as polynomials (`n=1..6`); the sum-of-squares identity for `N_n(t)` passes coefficient-wise; exact brute-force enumeration over all fine states (`L=3,4,5`, `n=1,2`, rational `t`) matches `Q_eps(X)`/`A_eps`, and report's `T1_L,T2_L` formulas match report's `Q_eps` formulas with **zero** discrepancy; `(4.6)` has zero violations on the tested exact grid and its proof is valid (the positive `T1,L-K` term was silently dropped, which is legitimate; we supply the exact identity). Hence for every `t=tanhβ∈(0,1)`, `n≥1`, `||S|| ≥ ⟨χ,Sχ⟩ ≥ (q_n(t)/2)L` for all large `L`, so no `L`-uniform `C_∂` exists in `(BL)`.
3. **Normalized `(X_avg)` is `L`-uniform (`PROVED`), but the sharp `ε_X` is only `NUMERICAL`.** Universally `0⪯S⪯A` gives `ε_X≤1` for every `L`; on the global character `χ`, the limit ratio `→ q_n(t)/(2-t^{2n}-t^{2n+2})∈(0,∞)` is `PROVED`. report's exact finite-enumeration values (`ε_X≈0.00504736` at `β=0.1,n=1`) are `NUMERICAL`/`QUOTE`, not an analytic `L`-independence theorem. report's item-4 heading “ratio is `L`-independent” is misleading if read as the full sharp `ε_X(L)`; only the mode ratio is proved.
4. **Boundary-rank counterexample: report Theorem 2(5)/Theorem 3 is `COUNTEREXAMPLE` (refuted), and exact rank is `2^{L-|T|}` in the tested 1D cases.** New exact `Fraction` matrices for `D_x` confirm `rank(D_x)=2^{L-|T|}` at `L=3,4,5`, `n=1`, and also `L=4`, `n=2` (`T` sizes `2/3` give ranks `4/2`); `L=4,n=1` gives ranks `8` (even) and `4` (odd), `L=5` gives `16/8`, matching report. Thus the `≤q²=4` boundary-rank shortcut is false; rank grows exponentially with `L` (full fine-exterior frame dimension). **ERRATUM:** report's Remark after its closed forms still says “boundary rank `≤q²=4` per cube (Theorem 3 of 1D2D_THEOREM.md) is fixed”; that sentence is stale and contradicts report and our exact checks. Any public consolidation must strike/correct it.
5. **2D Ising `4×4` table independently reproduced (`NUMERICAL`).** Fresh enumeration over `2^16` states and dense generalized eigensolves give `β=0.1`: `||S||=0.127895`, `ε_X=0.014185` (exact match to report's table); `β=0.3`: `2.208828` vs quoted `2.208887`, `0.230205` vs `0.230208`; `β_c`: `4.102860` vs `4.103013`, `0.455574` vs `0.455579` (differences `≤1.5×10^{-4}`, float eigensolver tolerance; table is `NUMERICAL`/`TOY`, sub-legal `n=1,L_c=2`, not asymptotic).
6. **2D Z2 tubes are only `NUMERICAL`/`TOY`, not an all-`L` separation.** The quoted raw partition identity was clarified and independently checked in exact `Fraction` arithmetic on small tori: the printed `Z_raw=2^{2L_xL_t}(1+m^{L_xL_t})/(1-m²)^{L_xL_t/2}` is the actual Boltzmann sum (it includes `cosh^P`); the polynomial sum `Σ_links∏_p(1+mU_p)` equals `2^{2L_xL_t}(1+m^{L_xL_t})` without the denominator. The `4×2`/`8×2` tube constants (`C_A^min=1`, `C_B^sep−1=2m^4+O(m^6)`, `n'ε_X` constant from `n'=2→4`, `R_coh=4`) are finite-toy observations on a sub-legal fixed-coarse torus (`L_c<2n+4`, `n=1` toy); they do **not** prove bounded `(BL)` or an `L→∞` `(H2)`/`(X_avg)` theorem. Site-cube vs base-link cube conventions change `H2` constants and even the sign of `S(1,1)` at `n=1` (report); any consolidation must state the convention.
7. **Main red-team verdict on “separate `(BL)` from `(H2)` rigorously”:** only the weaker separation is `PROVED`: local 1D Ising product-block Gibbs has uniform `(BL)` failure while `(X_avg)` holds with `ε_X≤1` and its global-mode ratio is `L`-independent; finite-scale `H2` constants are tame only `NUMERICAL` (`L=4,6`). **Full `L`-uniform `(H2)` constants `C_A,C_B` for this model are `OPEN`** (also flagged OPEN by earlier working reports). Therefore one may **not** claim “BL failure does not imply H2 failure” as a proved theorem for `(H2)`; it is proved for `(X_avg)` and numerically supported for finite-scale `(H2)`. Conversely, on minimal/constant-aspect tori report's no-bypass theorem (`PROVED`) gives `p=1 (X_avg) ⇒ (BL)` with `C_∂≤B(bL/n')^d≤256B` on the v7 minimal torus, so there is no logical bypass of `(BL)` there; only growing aspect separates the two.
8. **External inputs (report survey integration):** report's verified survey contains **no external theorem or verified constant closing `(BL)/(X_avg)/(H2)` for 4D Wilson**. Yi Yu, Zenodo 25530047 (certified SU(3) plaquette bounds at β=6; no licence, unrefereed, AI agents) and rStation AI-generated preprints (no explicit licence) are **cite-only** context; we import no arithmetic or files from them. Our exact-rational certificate workflow is in the spirit of those packages but all numbers here are independently generated. Credit lines appear in §5.

---

## 1. What is actually proved vs open (consolidated Opening 23 ledger)

| Item | Statement | Status | Evidence |
|---|---|---|---|
| Exact H2 Schur/operator identity | `S(n',n;C_A,C_B) ⇔ C_A^{-1}Π_V+C_B^{-1}T_c⪯L'`; sharp `C_A^{min}, C_B^{sep}, C_B^{min}(C_A)` | `PROVED` (all finite tori, all dimensions; restated in `1D2D_THEOREM`, `GAUSSIAN_H2`, `XAVG_RP`) | algebra; not re-proved here |
| Exact BL/operator identities | `D_x=(I-P_T)M_x(I-P_T)≥0`, `S=ΣD_x`, `A=Σ(I-P_T)`, `⟨F,D_xF⟩=‖P'_x(g_x∘c)‖²`, `(X_avg)(ε)⇔S⪯εA` | `PROVED` | `1D2D_THEOREM` Thm 2; `XAVG_RP` Prop. 1 |
| Universal Loewner chain | `0⪯D_x⪯I-P_T`, `0⪯S⪯A⪯|X'|I`, hence `ε_X≤1` universally | `PROVED` | report Lemma 2.1; algebra |
| General-aspect no-bypass | `ε_X≤B/n' ⇒ C_∂≤B(bL/n')^d`; on v7 minimal torus `C_∂≤B(2+8/n')^4≤256B` (`→16B`); constant-aspect equivalence given `(BP_f)` | `PROVED` / `PROVED-CONDITIONAL` on `(BP_f)` | report Thm 2.3, Cor. 2.4; exact Fraction table in report |
| Sharpness of `|X'|` factor | 1D Ising global mode: `⟨χ,Aχ⟩/L→a_n(t)=2-t^{2n}-t^{2n+2}`, so `||A||/|X'| ≥ a_n(t)/2→1 (t→0)`; exact values `19899/20000` (`t=1/10,n=1`), `27/32` (`t=1/2,n=1`) | `PROVED` asymptotic + exact Fractions | report §2.3; arithmetic rechecked by hand/exact evaluation |
| 1D Ising coarse marginal | `μ^c(c)=2^{-L}∏_y(1+tc_y)(1+t^Lχ(c))/(1+t^{2L})` | `PROVED` + exact brute check | report Lemma 1/report (4.1); our audit `max err=0` at `(L,r)=(3,2),(4,3),(5,2)` |
| 1D Ising exact finite-`L` cube forms | `Q_ε,A_ε` closed forms (report); `T_{1,L},T_{2,L}` (report); `⟨χ,Sχ⟩=L(Q_0+Q_1)` | `PROVED` + exact Fraction brute check | `audit_checks.py` 6 cases, `Q/A` equality and `T` vs `Q` equality exact (51 checks, 0 fail) |
| Closed-form rates | `q_n(t)=[t^{2n}(1-t^{2n+2})²+t^{2n+2}(1-t^{2n})²]/(1-t^{4n+2}) = t^{2n}[(1+t²)(1+t^{4n+2})-4t^{2n+2}]/(1-t^{4n+2})>0`; `a_n(t)=2-t^{2n}-t^{2n+2}>0` | `PROVED` | polynomial equality + SOS identity verified exactly `n=1..6` (`audit_checks.py`); analytic proof report §2/report Thm 4.2 |
| Finite-`L` lower bound | `⟨χ,Sχ⟩/L ≥ q_n(t)-6t^{2L}/(1-t²)` (`L>n`); hence `≥(q_n/2)L` for `L≥L_0(t,n)` | `PROVED` (proof repaired/confirmed) | report (4.6); exact identity `2(T_{1,L}-K)=4t^{2L}(1-t^{2n})(1-t^{2n+2})/[(1+t^{2L})(1-t^{4n+2})]≥0`; exact grid `audit_checks.py` (0 violations), high-precision grid `bound_grid.py` |
| All-`L` uniform BL failure | For every `β>0` (`t∈(0,1)`) and fixed `n≥1`, `||S||≥⟨χ,Sχ⟩→∞` linearly in `L`; no `L`-uniform `C_∂`; hence 4D `(BL)` must be aspect-fixed or replaced by normalized `(X_avg)` | `PROVED` (1D toy; **not** 4D Wilson) | report §2, report Thm 4.2; verified |
| Uniform `(X_avg)` in 1D Ising | `ε_X(L)≤1` all `L`; global-mode ratio `→q_n(t)/a_n(t)∈(0,∞)`; exact sharp `ε_X` at `L=4,6,8` is `NUMERICAL` (`0.00504735/0.00504736`, `n'ε_X≈0.01009` at `β=.1,n=1`), not analytic all-`L` | bounds `PROVED`; sharp value `NUMERICAL`/`QUOTE` | Lemma 2.1 + report §4.4; `audit_checks.py` limit tables |
| Boundary-rank theorem of report | Claimed `rank(D_x)≤q²=4` in 1D via two boundary spins | **`COUNTEREXAMPLE`** | report §3.2; our exact matrices: `rank(D_x)=2^{L-|T|}` for `L=3,4,5,n=1` and `L=4,n=2` (`rank_audit.py`) |
| Exact fibre frame | `D_x=A_xA_x^*`, `A_xh=(I-P_T)E[h|c]` over full fine exterior; exponential dimension in 1D; in 2D `q^{|∂V|}` boundary states is exponential in `n'` | `PROVED` identities; rank lower bounds exact | report §3.1; report Thm 2(5) corrected |
| 2D Ising `4×4` `n'=2` table | `||S||=0.127895,2.208828,4.102860`; `ε_X=0.014185,0.230205,0.455574` at `β=0.1,0.3,β_c` | `NUMERICAL` (independently reproduced; `TOY`) | `audit_2d_ising.py`; matches report to `≤1.5×10^{-4}` |
| 2D Z2 tubes | `4×2/8×2` toy constants; `C_A^{min}=1` (degenerate coarse tube), `C_B^sep≈1+2m^4`, `n'ε_X` const at `n'=2→4`, `R_coh=4` | `NUMERICAL`/`TOY` (quoted earlier working reports; not independently re-enumerated here) | convention-sensitive; no asymptotic `L` theorem |
| 2D Z2 partition identity | printed `Z_raw` = Boltzmann sum `=2^{2L_xL_t}(1+m^{L_xL_t})/(1-m²)^{L_xL_t/2}`; naive polynomial sum lacks denominator | `PROVED` exact Fraction on `1×2,2×2,4×2` | `z2_audit.py` all exact equalities |
| 1D Ising `H2` constants `L`-uniform | `sup_L C_A^{min}, C_B^{sep}<∞` for interacting 1D Ising block-product | **`OPEN`** | earlier working reports; finite `L=4,6` numerics only; our attempted reductions §4 |
| 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, `(H2)` at `β_W>0`/tuning | - | **`OPEN`** | unchanged; no breakthrough claim is made |

---

## 2. Red-team findings and repairs/errata

1. **Refuted boundary-rank claim and stale report sentence (`COUNTEREXAMPLE`/`ERRATUM`).** report Thm 2(5)/Thm 3 asserted `rank(D_x)≤q²=4` in 1D from two boundary spins. report correctly refuted this because `g_x=(I-P_T)F` need not be `σ(c_{T(x)})`-measurable. Our exact `Fraction` matrix construction independently confirms `rank(D_x)=2^{L-|T|}` at `n=1` (`L=3: 4/2`, `L=4: 8/4`, `L=5: 16/8`) and also at `n=2` (`L=4: 4/2`), and `rank(S)=2^L-1` on the tested mean-zero coarse space. **report's Remark line “boundary rank ≤q²=4 per cube ... is fixed” is stale** and must be replaced by the full-exterior frame statement (rank grows with `L`); its `delocalized frame vectors` conclusion survives but rank is not 4.
2. **report finite-`L` bound `(4.6)` proof.** As written, the derivation drops the `T1,L` error. This is legitimate because `T1,L≥K`; we derived the exact formula `2(T1,L−K)=4t^{2L}(1−t^{2n})(1−t^{2n+2})/[(1+t^{2L})(1−t^{4n+2})]≥0`. Hence `q_L ≥ q_n − 6t^{2L}/(1−t²)` follows from `2T1,L≥2K` plus the two `T2` error bounds. The inequality is valid; we recommend printing the `T1,L≥K` identity in any public version. Exact rational grid (`t=1/10,1/3,1/2,3/4,9/10`, `n=1..4`, `L≤15`) shows zero violations; broad float/Decimal grids are consistent (Decimal comparisons at ultra-small scales are roundoff-limited, not mathematical violations).
3. **report item-4 heading overstatement.** “On the same model, `(X_avg)` holds `L`-uniformly and its ratio is `L`-independent” is correct for the global character `χ` limit ratio and for the universal bound `ε_X≤1`; it is not an analytic proof that the sharp operator constant `ε_X(L)` (or sharp `H2` constants) is `L`-independent. Keep the labels as in §1.
4. **2D Ising table precision.** Our independent enumeration reproduces `β=0.1` exactly and `β=0.3/β_c` within `1-2×10^{-4}` (report floats). No conceptual discrepancy; do not quote more digits than the eigensolver tolerance supports.
5. **2D Z2 conventions and scope.** (i) The `Z_raw` formula is the true Boltzmann sum with `cosh^P` absorbed; the unnormalized product polynomial sum is `2^{2L_xL_t}(1+m^{L_xL_t})`. (ii) Tube `8×2` (`coarse 4×1`, `n=1`) is sub-legal (`L_c<2n+4`); `C_A^min=1` is a topological/fibre artifact of the degenerate coarse direction; `S(1,1)` violation is finite-toy. Site-cube vs base-link-cube conventions flip the sign of `S(1,1)` at `n=1` (`+0.25` vs `−0.0476` at `m=0.2`) and alter `C_B^sep`; never mix conventions when consolidating.
6. **report code comment (minor).** The comment in `check_formulas.py` line 48 writes normalizer `2^L(1+t^L)`; the code and the report formula use the correct `2^L(1+t^{2L})`, and our brute check confirms max error `0`. Fix comment only.
7. **No circularity in the 1D separation, but no full `H2` theorem either.** The universal `S⪯A` bound does not assume `(BL)`. The `(BL)⇒(X_avg)` implication requires `(BP_f)` (proved only small-`β` for Wilson), and the converse no-bypass needs `(BP_f)`; keep quantifiers explicit. Claiming `H2` bounded from the `L=4,6` numerics would be an overclaim.
8. **External survey integration.** report found no external result supplying 4D `(BL)/(X_avg)/(H2)` input; all external YM mass-gap reductions remain conditional and `OPEN`. Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds at β=6; no licence listed; AI agents, unrefereed, no continuum/gap) and rStation AI-generated preprints (no explicit licence) are cited only; no files copied or arithmetic imported. Shoal `shoal/yang-mills-mass-gap` issues #8/#11, OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only, unlicensed), and other report credits carry forward where relevant.

---

## 3. Reproducible checks in this slot

All pure Python 3 stdlib, deterministic, logs in this directory:

- `audit_checks.py` → `audit_checks.log`: **52 checks, 0 FAIL.** Exact `Fraction` brute-force checks: coarse marginal (`L=3,4,5`), polynomial identities for `q_n(t)` (two formulas) and `N_n(t)` SOS (`n=1..6`), exact `Q_ε/A_ε` cube forms vs brute for `(L,n,t)` cases including `L=3,4,5`, `n=1,2`, `t=1/3,1/2`; exact equality of report `T1/T2` sums with report `Q_eps` sums; exact `(4.6)` grid (zero violations); finite-`L` convergence table (`q_L→q_n`).
- `rank_audit.py` → `rank_audit.log`: exact `Fraction` matrices `D_x` and ranks; `L=3,4,5,n=1` and `L=4,n=2`; exact rank formula `2^{L-|T|}` passes on all tested even/odd cubes; `rank(S)=2^L-1`.
- `audit_2d_ising.py` → `audit_2d_ising.log`: exact `2^16`-state enumeration + dense generalized eig (`4×4,n'=2`); `β=0.1,0.3,β_c` table; reproduces report to numerical precision.
- `z2_audit.py` → `z2_audit.log`: exact `Fraction` brute-force 2D Z2 Boltzmann partition sums vs printed formula on `1×2,2×2,4×2` tori, `m=0,1/2,4/5` (all equal).
- `bound_grid.py` → `bound_grid.log`: float/Decimal grid audit of `(4.6)` and `T1` error (used for exploratory precision; exact Fraction checks in `audit_checks.py` are authoritative).

Re-run from `[redacted]/yang-mills`:
```
python3 [internal archive]
python3 [internal archive]
python3 [internal archive] 0.1 0.3 0.44068679350977147
python3 [internal archive]
```

---

## 4. The remaining gap: full `L`-uniform `H2` for 1D Ising (`OPEN`, with reduction)

To make “BL is strictly stronger than H2” a theorem for the One-Cube split inequality, one needs, in addition to §1, finite constants `C_A,C_B` independent of `L` with
`C_A^{-1} Var(f|c) + C_B^{-1} E^c_n(F_f) ≤ E'_{n'}(f)` for all fine `f` and all `L`.
The exact Schur form reduces this to uniform bounds on `S_H^c(C_A^{-1})`. A sufficient route is the earlier working reports `(F)+(X_avg)+(D)` split theorem, or its weaker separate form:
- **(A)** `Var(f|c) ≤ C_A E'_{n'}(f)` (fibre Poincaré at cube scale);
- **(B)** `E^c_n(F_f) ≤ C_B E'_{n'}(f)` (coarse cube form controlled by fine cube form);
then `(A)+(B)` give `S` with `(2C_A,2C_B)` (report-A `GAUSSIAN_H2` §1.1).

`PROOF SKETCH WITH GAPS` for 1D: `(F)` can be attacked by conditioning on `c` and representing the fibre as a 1D Ising chain of block spins with couplings `t c_y` (`|β_y|≤atanh t`): the aligned fine cubes give segment conditional variances, and a Dobrushin/martingale Poincaré inequality with constant depending only on `t` should control `Var(f|c)` uniformly in `n,L`; `(X_avg)` follows from the two-boundary-spin Markov property plus exponential decay of `s`-chain correlations; `(D)` follows because each `w_x=(I-P_c)P'_x(g_x∘c)` depends on at most two boundary block spins (`s`-degree ≤2, fixed separation `n` or `n+1`), with Gram decay in `|x-y|`. These steps are not completed here; in particular one must handle the parity/frustration constraint `∏c_y` in the fibre law and give explicit constants uniform in `c` and `L`. We found no counterexample; finite `L=4,6` numerics (`C_A^{min}=1.12295617, C_B^{sep}=1.00569938` at `β=0.1,n=1,L=4`; earlier working reports) are consistent with bounded constants. Until this is proved, Opening 23's rigorous conclusion is the `(BL)` vs `(X_avg)` separation, not `(BL)` vs `(H2)`.

For actual 4D SU(2) Wilson, the same two inequalities (all-`f`, all-`β`/tower, gauge-invariant) are the known open targets (`(F)` etc. only in the small-`β_W` window; `(BL)` open for every `β_W>0`). The 1D result therefore cannot be imported to Wilson; it only shows the sufficiency logic is nontrivial.

---

## 5. Credits and external context (from report survey)

- **Internal lineage:** report `research/1D2D_THEOREM.md`; report `XAVG_RP.md`; report `BL_BOUND.md`; report `BL_SCALING.md`; report `EXACT_GAUGE_H2.md`; report `XAVG_TOYS.md`; report `LOWDIM_SCALING.md`; report `H2_ISING_THEOREM.md`; report (exact 1D Ising separator + general-aspect no-bypass + boundary-rank counterexample); report (closed-form 1D Ising cubes/limits); report (arxiv refs); report-A `GAUSSIAN_H2.md`; report external survey (`[internal archive]`, 97 PASS/0 FAIL). This slot's findings are independent checks/corrections, not edits to those reports.
- **External (cite only; no files copied; no arithmetic imported):** Shoal `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5). OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit, no mass gap). Alpoge-Sussman <https://github.com/ethanwsussman/Yang--Mills--LLM-experiment> (no licence; cite only, no copy). Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice YM at β=6*, Zenodo 25530047, DOI 10.5281/zenodo.25530047 (no licence listed; AI agents; unrefereed; fixed spacing; no continuum/gap) - cited only for rational-certificate packaging comparison. rStation AI-generated preprints #2/#4/#10/#11/#20 (<https://rstation.ai/problems/yang_mills/papers>; no explicit licence; unrefereed; not replayed) - cited only as `CLAIMED` comparators. report credits for all other external items carry forward unchanged.
- **Bottom line:** Opening 23's rigorous core is consolidated: exact all-`L` 1D Ising `(BL)` divergence, uniform `(X_avg)`/mode ratio, exact boundary-rank counterexample (`rank=2^{L-|T|}`, refuting `≤4` and correcting report's stale remark), corrected 2D Z2/toy scope, and no-bypass constants. Full `L`-uniform `(H2)` for the 1D model and all actual 4D SU(2) Wilson targets remain `OPEN`. No breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
