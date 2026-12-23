# Campaign C15: Gauge compression, physical kernels, torons, and gauge-invariant testbeds

**Role:** Campaign Chief C15 · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; all finite/testbed/sub-legal results are separated from actual 4D SU(2) Wilson claims. no breakthrough result; Clay remains `OPEN`.

---

## 0. Verdict at a glance

1. **Campaign consolidation.** No C15 child slots (`prior reports`) had landed reports at execution time; this chief report consolidates the C15 programme on the the prior campaign Opening-26 base (prior reports, a prior report T1-T3, prior reports) and adds new exact certificates, a twisted-sector H2 table, an exact fixed-torus `4x4` product-Haar frontier, and the gauge-artifact vs physical-obstruction criterion. Actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, toron fluctuation control, and the mass gap remain `OPEN`.

2. **Theorem 1 (Exact full-space vs gauge-invariant H2 frontier decomposition) - `PROVED`.** For every gauge-invariant probability law on a finite torus and equivariant straight-path block map, the gauge average `Pi` gives `L^2(mu')=A' ⊕ A'^⊥`, and `L'=L'_gi ⊕ L'_⊥`, `Q=Q_gi ⊕ 0`, `P=P_gi ⊕ I`, `T_c=T_{c,gi} ⊕ 0`. With `lambda_min^⊥ := inf sigma(L'|_{A'^⊥}) > 0` at finite `beta`:
   \[
   S^{full}(n',n;C_A,C_B)\ \Longleftrightarrow\ S^{gi}(n',n;C_A,C_B)\ \wedge\ C_A\ge 1/\lambda_{\min}^{\perp}.
   \]
   Hence `C_A^{min,full}=max(C_A^{min,gi}, 1/\lambda_min^⊥)`, and for every `C_A >= 1/lambda_min^⊥`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)`; below the floor no `C_B` works. The full-space discrepancy is exactly one additive floor in `C_A`; the Schur data `epsilon_parallel=inf sigma(U^*L'U)` and `ell=||P L' U||` are unchanged. On the complement `A'^⊥` the exact minimal `C_A` is `1/lambda_min^⊥`, independent of `C_B`. Combined with the universal single-link bound `lambda_min^⊥ <= 1` (a prior report Thm 2.1), every full-space H2 pair must satisfy `C_A >= 1`; at product Haar `lambda_min^⊥=1` exactly, so the 4D proper-cube inflation is exactly `(n'+2)/n'=1+2/n'` in `C_A` and nothing in `C_B`.

3. **New exact finite-beta full-space and per-sector certificates on 2D Z2 `2x2 -> 1x1` (`PROVED` rational brackets; `TOY` `M=2,L=1`).** Decomposing the full 256-dim `L^2` space into the 8 gauge-character sectors of `(Z2)^3` (each 32-dim), exact Fraction `LDL^T` brackets show:
   - `1/lambda_min^⊥ = 1` (`m=0`), `2.017672454747...` (`m=1/2`, bracket `[1893730083728/938571609723, 25221/12500]`), `13.006727384814...` (`m=4/5`, bracket `[48202447525863379/3705962776082388, 1300673/100000]`).
   - The complement floor is **sector non-uniform**: at `m=1/2` six nontrivial gauge-character sectors give `2.017672454747`, one sector `(1,0,1)` gives `1.5` (bracket `[1.4999999999377038, 1.50001]`); at `m=4/5` six give `13.006727384814`, one gives `10.5` (`[10.49999999949488, 10.50001]`); at `m=0` six give `1`, one gives `0.5`.
   - Reproduced gauge-invariant brackets: `m=1/2` `C_A^{min,gi}=0.7571866541` (`[1361680272411/1798341617578, 75719/100000]`), `C_B^{min,inf}=1.0305446623` (`[6495069803091/6302560229374, 20611/20000]`), `C_B^{min}(C_A=1)=1.7371331616` (`[496018446175/285538528176, 86857/50000]`); `m=4/5` `0.9732842316`, `8.3484484673`, `196.1854490611` with exact brackets in `z2_2x2_full_results.json`. Full frontier at `m=1/2`: `C_A^{min,full}=2.017672454747`; at `C_A=2`, `C_B^{min,full}=1.1369691630` (`[1389964177344526/1222517041468239, 113697/100000]`); at `m=4/5`, `C_B(2)=13.0531208474` (`[22479414433707647654/1722148649146442187, 1305313/100000]`). This sharpens a prior report OPEN #2 on this exact finite model (a prior report's numerical floor values are now bracketed by exact rational PSD certificates).

4. **First exact twisted-flux-sector H2 table (`PROVED` rational brackets, `TOY` 2D Z2 `2x2 -> 1x1`).** `H^2(T^2,Z2)=Z2`: trivial cocycle `eta=(1,1,1,1)` vs nontrivial `eta=(-1,1,1,1)` (one frustrated plaquette, total flux `-1`) are different Gibbs measures `mu_eta`. Exact brackets:

   | `m` | sector | `C_A^{min,gi}` | `C_B^{min,inf}` | `C_B^{min}(C_A=1)` | `1/lambda_min^⊥` |
   |---:|---|---:|---:|---:|---:|
   | 0 | trivial / twist (same) | 0.5 | 0.5 | 0.5 | 1 |
   | 1/2 | trivial | 0.7571866541 | 1.0305446623 | 1.7371331616 | 2.0176724547 |
   | 1/2 | twist | 0.6498873537 | 0.6355932203 | 0.6428571429 | 1.4050750127 |
   | 4/5 | trivial | 0.9732842316 | 8.3484484673 | 196.1854490611 | 13.0067273848 |
   | 4/5 | twist | 0.7352065931 | 0.7323555039 | 0.7341920375 | 1.7392505459 |

   Exact endpoint brackets: twist `m=1/2`: `C_A in [3236462857033/4980036682990,64989/100000]`, `C_B^inf in [5655060946767/8897295889630,1589/2500]`, `C_B(1) in [41970120093807/65286853480847,32143/50000]`, floor `[1192079910126/848410155617,35127/25000]`; twist `m=4/5`: `C_A in [165794272776572295/225507055902683482,73521/100000]`, `C_B^inf in [403294840412281545/550681790815171376,18309/25000]`, `C_B(1) in [1311824138550306801/1786758874531617041,3671/5000]`, floor `[2082119339127198/1197135941108993,86963/50000]`. **Sector non-uniformity is exact and large** (e.g. `C_B^{min,inf}` `8.348` trivial vs `0.732` twist at `m=4/5`; `C_B(C_A=1)` `196.19` vs `0.734`). In this toy the sector-uniform constant `sup_{w in H^2} C^{min}(mu_{eta^w})` is attained at the trivial sector; nevertheless single-sector/trivial data do not determine twisted sectors, so the `sup_w` quantifier proved in a prior report is indispensable.

5. **Exact fixed-torus product-Haar frontier on 2D Z2 `4x4 -> 2x2` (`PROVED`; `TOY` sub-legal torus).** Enumerating all `2^17=131072` fine cycles (weight histogram `{0:1,4:24,6:128,8:876,10:3584,12:13160,14:28032,16:39462,18:28032,20:13160,22:3584,24:876,26:128,28:24,32:1}`; 31 coarse-measurable cycles), the exact fixed-torus gauge-invariant frontier is `(C_A^{min},C_B^{min})=(1/2,1/4)`: minimal anchor coverage of a non-coarse cycle is 8 (out of `n'^2=4`, `L'` eigenvalue 2) giving `C_A=1/2`; maximal `lambda_c(T)/lambda_S(pi(T))=1/4` attained at a coarse noncontractible 2-link loop (`lambda_c=1/2`, `lambda_S=2`). This is consistent with `H2_REP`'s uniform `C_B^{min}=1` (a large-torus infimum approached, not a lower bound on every fixed torus); do not quote `C_B>=1` for a fixed small torus.

6. **Gauge-artifact vs physical-obstruction criterion - `PROVED` exact statements / `OPEN` actual Wilson.**
   - **(i) Vertical/pure-gauge sector `A'^⊥`:** any H2 diagnostic defined on all `L^2(mu')` acquires exactly the gauge-variant floor `C_A >= 1/lambda_min^⊥` and no `C_B` cost. A full-space obstruction or inflation in `C_A` is not physical; the physical H2 problem is the compression to `A'` (Def. 99). At `beta=0` 4D the full/gauge-invariant `C_A` ratio is exactly `(n'+2)/n'`.
   - **(ii) Covariant linearized connection is not a compact gauge-invariant observable.** In the free-Maxwell benchmark the transverse connection covariance grows as `lambda_T(L,0)=L^2/(4pi^2)+31/96+O(L^{-2})` (a prior report), but multiplying by the gauge-invariant field-strength factor `|s(K)|^2=4 sin^2(pi/L)` gives `|s(K)|^2 lambda_T = 1 + 31 pi^2/(24 L^2)+O(L^{-4}) = O(1)`. Hence the `L^2` growth is an artifact of using the non-gauge-invariant transverse connection; field-strength (plaquette) covariance is bounded and gives no H2 obstruction in this benchmark. Compact-`A'` low-momentum control for actual Wilson (`(GI-LM)`) remains `OPEN`.
   - **(iii) Torons and flux sectors:** flat toron holonomy functions lie in `A'` and are `c`-measurable (`Q=I`, `P=0`), so the exact flat law is benign for H2 and torons are physical (not gauge artifacts); near-flat fluctuation control is a separate `OPEN` Wall-I problem. Twisted cocycle sectors are distinct measures `mu_{eta^w}` (not orthogonal subspaces), so any sector-uniform statement requires `sup_w`; the exact table above demonstrates non-uniformity.

7. **Consumer bridge and red-team audit.** All targets must be stated on `A'`: H2 `(C_A^{min},C_B^{min})`; fibre margin `alpha_D`, compressed Schur `kappa` on `A'` (T3); `(BL)`/`(X_avg)` only one-sided compression (`||S_gi|| <= ||S||`, `eps_X^gi <= eps_X^full`), full/invariant equality remains `OPEN`; no single-sector or full-space constant may be quoted as physical. **Errata confirmed/flagged:** prior reports full-space equivalence is false (`COUNTEREXAMPLE`); a prior report F2 mixture `eps_X` gap retracted; a prior report flat-law toy corrected; a prior report corner inequality direction corrected (`2/(8+m^2) <= 1/4`); a prior report 1D normalization factor-2; Misumi wording "both center symmetries unbroken". New red-team warning: `C_B^{min}=1` in `H2_REP` is a uniform large-torus constant, not a fixed-torus lower bound (counterexample: exact `4x4` fixed-torus `C_B^{min}=1/4`).

8. **Open items.** Actual 4D SU(2) Wilson `(H2)` on `A'`, uniform `lambda_min^⊥`, compact-`A'` low-K `(GI-LM)`, uniform `sup_w` flux-sector H2 constants, near-flat toron fluctuations, `E`, and mass gap: all `OPEN`; no breakthrough.

---

## 1. Proof of Theorem 1 (`PROVED`)

Let `Pi = R'` be the fine gauge average. By a prior report Thm 2.1 / a prior report Lemma 1.1 (reproved by direct commutation), `P'_x`, `L'`, `Q=UU^*`, `T_c=UL_cU^*`, and all BL/X_avg operators commute with `Pi`; hence `L^2(mu') = A' ⊕ A'^⊥` with `A'=Ran Pi` is reducing. Since `U` has image in `A'` (pullback of coarse-invariant functions is fine-invariant), `U^*` vanishes on `A'^⊥`; thus on `A'^⊥`: `Q=0`, `P=I-Q=I`, `T_c=U L_c U^*=0`. The full-space H2 inequality `L' >= C_A^{-1} P + C_B^{-1} T_c` therefore splits orthogonally into the compressed inequality on `A'` and `L'_{⊥} >= C_A^{-1} I` on `A'^⊥`, the latter equivalent to `C_A >= 1/lambda_min^⊥` with `lambda_min^⊥=inf sigma(L'_{⊥})>0` on the finite-dimensional complement (positive at finite `beta` by a prior report Lemma 3.1). This proves the equivalence, the `C_A` floor, and `C_B` independence. The Schur data `U^*L'U` and `P L'U` depend only on the `A'` blocks since `U` lands in `A'` and `P=Pi+(I-Pi)` kills the complement. Universal `lambda_min^⊥ <= 1`: any mean-zero single-link function `f(U_e)` has `R'f=0` (Haar average of link under gauge transformations vanishes), lies in `A'^⊥`, and `L'` has at most `n'^d` cubes containing `e`, each term `(I-P'_x)` bounded by `I`, so `<f,L'f> <= ||f||^2`. At product Haar `L'` is diagonal on link-character products with eigenvalue `|union An(e)|/n'^d`, and a single nontrivial link attains `1`; hence `lambda_min^⊥=1`. ∎

**Finite-beta sector computation.** The script `z2_2x2_full_exact.py` builds the exact rational matrices of `L'`, `Q`, `P=G-Q` (`G` Gram) on each gauge-character sector (`8 x 32` full basis) and obtains exact rational brackets: a rationalized eigenvector gives the exact lower bound `x^T A x / x^T B x`; an exact Fraction `LDL^T` factorization of `B - A/hi` certifies the upper bound. All logs in `z2_2x2_full.log`, JSON in `z2_2x2_full_results.json`.

## 2. Twisted-sector and `4x4` computations

`z2_2x2_twist_exact.py` multiplies one plaquette coupling by `eta_p=-1` and repeats the exact bracket computation for trivial and twisted `H^2(T^2,Z2)` classes; log `z2_2x2_twist.log`, JSON `z2_2x2_twist_results.json`. `z2_4x4_haar_frontier.py` enumerates all cycles of the 4D? no, 2D `4x4` torus by GF(2) nullspace of the incidence map, computes anchor unions for `n'=2` cubes, identifies coarse-measurable cycles via the 5-dimensional coarse cycle space, and returns exact `(C_A^{min},C_B^{min})=(1/2,1/4)`; log `z2_4x4_haar.log`. Scripts are deterministic pure Python 3 stdlib; all `assert`s pass.

## 3. Credit and scope

Inherited predecessors: A prior report `PURE_GAUGE_MODES.md`; a prior report `H2_REP.md`; a prior report; prior reports; prior reports (`a prior report` T1-T3, `a prior report` exact 2D/3D/1D, `a prior report` referee, `a prior report` scout); a prior report synthesis. External survey/credit lines are unchanged from prior reports: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Alpöge-Sussman (cite only, no licence); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D, conditional/unrefereed); Misumi arXiv:2612.00849 (`R^2 x T^2` unit magnetic flux, fixed compact N, weak coupling; both compact center symmetries unbroken; not 4D); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs); `balaban-lean` (Apache-2.0); rStation/arhancanli/Yi Yu (cite only/no licence). No external work is claimed as a 4D SU(2) Wilson proof. no breakthrough claim.

## 4. Files

All under `the working archive`: `z2_2x2_full_exact.py`, `z2_2x2_full.log`, `z2_2x2_full_results.json`, `z2_2x2_twist_exact.py`, `z2_2x2_twist.log`, `z2_2x2_twist_results.json`, `z2_4x4_haar_frontier.py`, `z2_4x4_haar.log`, `REPORT.md`. Dossier: `campaign notes`. Public candidate submitted via `the submission tool --wave the current campaign --slot this report --theme principal` (integrator owns review/commit/push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
