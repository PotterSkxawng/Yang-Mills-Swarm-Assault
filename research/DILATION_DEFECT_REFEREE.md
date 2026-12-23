# report - Referee replication: dilation-defect inversion, `p=4` log loss, endpoint saturation, and the `(UPT)` bridge

**Slot:** report (R2 Referee/Replication, Opening 31) · **Snapshot:** 2026-12-23
**Status of actual 4D SU(2) Wilson problem:** **OPEN**. No breakthrough result is claimed; no Clay mass-gap proof.

## Verdict

The report Opening-28/31 dilation-defect package is verified as **exact algebra, sharp constants, and abstract/solvable-model obstructions**; no report proves an actual-Wilson `(R_p)` bound for any `p<4`, `(R_0)`, `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, `(UCA)`, `(CF)`, or seed `E`. Independent checks: **1174 PASS / 0 FAIL** (`checks.py`, pure Python 3 stdlib, no file reads, no candidate code imported).

| Item | Label | Finding |
|---|---|---|
| `T f(S)=16f(S)−f(2S)`, monomial eigenvalues `16−2^p`, sharp norms `16+2^p`, `1/(16−2^p)`, finite-window matrices | `PROVED` | Re-derived exactly; all constants and extremal canonical sequences check. |
| Weighted criterion `K(w)=sup_S(1/16)Σ_{i≥0}w(2^iS)/(16^iw(S))<∞` ⇒ `T:X_w→X_w` bijective with `‖T^{-1}‖=K(w)`; for `w=o(S^4)`, `K(w)=∞` ⇒ injective non-surjective | `PROVED` | Proof audited; scope is the stated `w=o(S^4)` class. |
| `p=4` log loss: `K(S^4/(1+log_2S)^α)=∞` for every `α>0`; inverse of a log-improved defect loses exactly one log (`α→α−1` for `α>1`; `0<α≤1` no canonical preimage) | `PROVED` | Exact integral/sum brackets verified for `α=2,3`; harmonic/log divergence checked. |
| `p<4` canonical equivalence `(R_p^D)⇔(R_p)` with constants `1/(16−2^p)` and `16+2^p`; `(R_0)`/`E`/`(CB0)` separations; exact-orbit cancellation under thermodynamic limits | `PROVED` / `COUNTEREXAMPLE` abstract | Exact rational witnesses; global kernel `S^4φ(log_2S)` without TL. |
| Critical positive tower at `s=s_max(4)=59/40`: `(R_4)` with `C=1/16`, `(R_4^D)` with `C=1`, unit defect for all `N≥K+1` (`K=40t`), violates all `p<4` and log-improved bounds | `PROVED` algebra / `COUNTEREXAMPLE` abstract | Exact for `t=1,2,3`; thermodynamic limit `F_r=0`; not Wilson. |
| Endpoint closure `s≤s_max(p)` under `H_vol^pure` strict contraction; sharpness for every `s>s_max(p)` with `D∈{0,1}` and unit defect | `PROVED-CONDITIONAL` / abstract `COUNTEREXAMPLE` | Exact toy `L=3,a=2,υ=1,p=2,s=2,r=1/5,ε=2/5`; `ρ'=3/10` gain check. |
| Coexistence response `ΔG=log cosh y−|y|`, `y=1 → −0.566219169516973…`; gauge saturation for all `p<4` | `PROVED` algebra given two-phase asymptotics; gauge realization `QUOTE/PROOF SKETCH` | Exact exponent tables; not SU(2). |
| `(UPT)` uniform all-torus KP class ⇒ `(R_0)` and `E`; strictly stronger than `(CB0)/(UCA)` | `PROOF SKETCH WITH GAPS / PROVED-CONDITIONAL` | Wrapping-polymer Lipschitz lemma checked only in a hard-core toy; `(UPT)` `OPEN`. |

## Errata and qualifications

1. **New minor erratum (report Prop. 2 error term).** With `R_M` bounded by `C e^{−σM^{d−1}}cosh(\bar u|δ|M^d)`, the claimed `O(e^{−σM^{d−1}})` error in `G_M(βc+δ)−G_M(βc)` is not justified for fixed `δ≠0` when `|\bar u|>\max(u_+,u_−)`. Example `d=4,u_+=1,u_−=−10,\bar u=−4.5,\delta=1/100,M=100`: stated `R` bound log `3.5×10^6` exceeds main log `10^6`. Restrict to `|δ|M^d≤C` (covers all `y=1` results) or include `e^{\bar uδM^d}\cosh y` in the `R_M` bound.
2. **Wording erratum (report Counterexample 2.1).** The `S^4φ(log_2S)` example has constant per-orbit pressure limits (`2` and `3`), but no single side-independent thermodynamic pressure; it does not "alternate along doubling orbits". Counterexample remains valid.
3. **Scope note (report).** "Single criterion for invertibility" holds within `w=o(S^4)`; outside, `w=S^4` has kernel `S^4`, and oscillatory `w` with `sup w(2S)/w(S)=∞` makes `T` unbounded.
4. **Prior errata reaffirmed (report).** P0_SMITH Remark 3.1 false for `0<p<1` (exact `p=1/2,K=2,S=27` witness); exact-RG compatibility clause false for the multi-level family (`D_{K+1}(3^K)=1≠0=D_K(3^K)`); canonical defect⇒residual implication holds for `p<4`; report's defect-level transfer constant `(16+2^p)/(16−2^p)C_p^D` is wrong (direct constant `C_p^D`, e.g. `8` not `24` for `p=3`).

## OPEN items

Actual-Wilson `(R_p)`/`(R_p^D)` (`p<4`, including `p=0`), `(T_p)`, `(CB0)/(CB1)`, `(UPT)/(UCA)/(CF)`, seed `E`, and the mass gap are all **OPEN**. Smith/Bałaban constants are volume-exponential and supply no sub-quartic defect bound; rStation forced-Hessian `β_W<9/56` and related 3D results are unrefereed/lower-dimensional and supply no weak-coupling 4D Wilson input; arhancanli conditional reduction is WIP with open 0.058 seed. Classic Balaban 1984-88 and strong-coupling expansions do not close the gap.

## Credits and licences (no files copied from unlicensed sources)

Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11 (verification protocol; not a proof). an external public claim October Lean package `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission` (Apache-2.0; existence/Wightman construction, no uniqueness/mass gap). L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (unlicensed; cite only, do not copy). KITP Yang-Mills Working Group statements 3-4; Clay Mathematics Institute status page. rStation AI preprints <https://rstation.ai/problems/yang_mills/papers> (unrefereed, no explicit licence; cite only). M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure 4D YM); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2)); arhancanli/yang-mills-mass-gap (no licence; cite only); Balaban (1984-88), Balaban-Imbrie-Jaffe (1985); report external survey and prior report Opening-28 reports (report…253, report, report red-team).

*Internal evidence and reproducible checks: `the working archive`, `checks.py`, `checks.log` (1174 PASS / 0 FAIL); public candidate submitted to integrator inbox only.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
