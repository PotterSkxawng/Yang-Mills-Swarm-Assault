# report - R2 Referee/Replication, Opening 17 (Hidden-holonomy pinning)

**Slot:** report (R2 Referee/Replication) · **Opening 17:** Hidden-holonomy pinning
**Date:** 2026-12-23 · **Work directory (all writes):** `[redacted]/yang-mills/the working archive`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED`/`ERRATUM` used only as ancillary flags. No claim below is a proof or refutation of 4D SU(2) Wilson `(H2)`, of hidden-holonomy pinning for actual Wilson, or of the Clay mass gap.

---

## 0. Verdict card (at a glance)

| # | Item audited / replicated | Verdict here | Evidence |
|---:|---|---|---|
| 1 | **Actual 4D SU(2) Wilson: hidden-holonomy pinning / curvature pinning of transverse hidden links** | **OPEN** | No proof or counterexample in Opening 17 or earlier working reports inputs. Every positive theorem is for the row-reduced cyclic-Ising ladder; every counterexample is in a non-Wilson (nonlocal winding-line/flux-potential) class. |
| 2 | **Conditional-independence pinning bound** `C_A^{min,line} ≤ n'/M` whenever hidden rows are conditionally independent given visible rows (`Jh=0`), all `M≥n'`, all couplings (an earlier working report Prop. 1, an earlier working report Thm. 1) | **PROVED** (row/torus model); independently re-derived and numerically replicated | Product law `M=8,n'=4`: `C_A=0.5000000000`; `Jh=0,Jc=0.5,2`: `0.459625, 0.416853 ≤ 0.5`; `M=8,n'=2,Jc=1`: `0.191916 ≤ 0.25` (`logs/ladders.log` §A). |
| 3 | **Exact finite-volume `C_A^{min,line}` tables**, `μ(Jh,Jc)` (an earlier working report §§2-4) | **NUMERICAL replicated** (exact finite-state linear algebra, own code) | Decoupled `M=8,Jh=1,2,3`: `7.19977, 372.99475, 20344.72` vs targets `7.19977, 372.995, 20345`; `M=12,Jh=2`: `248.66317` vs `248.663`; full ladder `M=8,10,12, Jh=20, Jc=0.5`: `0.500000, 0.572818, 0.672214` = sector-2 `0.500000, 0.572818, 0.672214`; sector-2 `M=14` table `0.748374/0.779822/0.833247` vs `0.74837/0.77982/0.83325` (`logs/ladders.log` §§C-E). |
| 4 | **Rare two-domain-wall sector growth**: `Jh→∞` reduction to `C_A^{(2)}(M,Jc)` uniform in `Jc`, Fourier test function linear lower bound (an earlier working report §4) | **PROVED** in the sector-2 model, with a **new explicit finite-`M` bound** | `PROVED` for all `M=2m≥6`, `n'=4`, every `Jc≥0`: `C_A^{(2)}(M,Jc) ≥ m²/(6π²(m+1)) ≥ M/(16π²)`. Replicated `E'(f)` table `M=8..20` to `≤1e-3`; explicit bound `E'≤6m(m+1)/(m−1)` verified (`logs/ladders.log` §F). Full-ladder finite-`Jh` lifting is **PROOF SKETCH WITH GAPS** (relies on an earlier working report's `O(√δ)` sector-projection argument; requires `δ=[m(m−1)/2]e^{-4Jh}sech²(2Jc)→0`). |
| 5 | **Exact closed forms** for pinned (`qh=qv=1, qc=q`) and decoupled (`qh=q, qv=qc=1`) ladders, `n'=2,4` (an earlier working report) | **PROVED** at 18 certified finite rational parameter sets; **CONJECTURE** remains for all `L,q` | Independent exact rational LDL^T certificates: `18/18 PASS`, nullity≥1 with exact rational ratio equal to formula; deflated-C negative control `PSD=False` (`logs/exact_rational.log`). Pinned minimizer is degenerate (nullity `2` at `L=2`, `3` at `L=3`); decoupled nullity `1`. |
| 6 | **Staggered/Néel hidden mode** `Jh<0` at positive path coupling `Jc=1` (an earlier working report) | **NUMERICAL replicated**; **COUNTEREXAMPLE** in row-reduced non-Wilson class only | `M=8,n'=2,Jv=0,Jc=1`: `C_A=0.19192, 0.79825, 32.82116, 1781.705` at `Jh=0,-1,-2,-3` vs targets `0.1919,0.7982,32.82,1781.7`; staggered trial ratio `1693.87` vs `1693.9` (`logs/ladders.log` §G). |
| 7 | **External comparator rStation #10** (`β<1/9`, unrefereed, cite only) | **CLAIMED**; elementary arithmetic verified; **not usable as an input** | 18 links share a plaquette with a fixed link in `Z^4`; `18·(β/2)=9β`, threshold `β<1/9=0.111111`; Wilson region inside rStation #2 `β_W<1/8`; fixed lattice spacing, no continuum; AI-generated, proofs not independently checked (`logs/external.log`). |
| 8 | **External comparator Cohen TV Dobrushin exact threshold** (Zenodo 24506169 / concept 24400025 v3) | **CLAIMED** (unrefereed, computer-assisted, not end-to-end formalized); series/root independently verified | `β₀(4)=0.131030771115...` (abstract `0.13103077...`), `π/24<β₀(4)<2/15`; `β₀(3)=0.196792942...`; exact row sum `6(d−1)L₁/I₁`; `β₀(4)≈0.1310 > 1/8=0.125 > 1/9=0.1111 > 1/12=0.0833` (`logs/external.log`). Fixed spacing, strong coupling; **not** hidden-holonomy pinning for intermediate non-Wilson laws, **not** continuum/gap input. |
| 9 | **Errata** to an earlier working report and minor ledger notes | **ERRATUM** (details §6) | `Z_h` exponent (E1); sine-ratio inequality typo (E2); pinned minimizer degeneracy (E3); explicit-`M` constant improvement (E4). Conclusions unchanged. |

**Bottom line:** the strongest Opening 17 internal result survives independent replication: in the row-reduced cyclic-Ising ladder, conditional independence gives a sharp absolute `C_A^{min,line} ≤ n'/M`, but any positive path coupling `Jc` still leaves a rare two-wall sector with `C_A^{(2)}(M,Jc) ≥ cM` (and with staggered hidden stiffness the fixed-`M` saturation itself can diverge). This is a clean **scale-uniform coupling failure** for the toy class, not a Wilson theorem. The two external Dobrushin comparators are fixed-spacing, strong-coupling, link-variable criteria in a tiny bare-`β` window and do not supply the missing Wilson-specific rare-sector/intermediate-law pinning inequality; actual 4D Wilson remains **OPEN**.

---

## 1. Statement fidelity of Opening 17

Opening 17 asks to analyse: (i) exact finite-volume cyclic-Ising ladders; (ii) rare two-wall sector growth; (iii) conditional-independence/Dobrushin pinning; (iv) explicit scale-uniform coupling failure; (v) low-temperature or staggered-mode diagnostics.

Fidelity checks against the actual definitions used by the internal reports:

1. **Model class.** `μ(Jh,Jc)` on `M=2m` cyclic rows has visible even rows `e_k` and hidden odd rows `h_k`, weight
   `w(e,h) ∝ exp(Jh Σ_k h_k h_{k+1} + Jc Σ_k h_k(e_k+e_{k+1}))`.
   This is a **1D row-holonomy reduction** (full support, finite range, nearest-neighbour on the cycle, translation-invariant). In 2D Z2 gauge language the `Jh` term is a potential on winding-line holonomies and is **nonlocal in the links**; hence counterexamples in this class are **non-Wilson**. The model is *not* a 2D/4D Wilson measure. `C_A^{min,line}` is the fibre constant of the row-holonomy subalgebra, i.e. a lower bound on the full 2D model's `C_A^{min}` (supremum over a larger `V`), not an upper bound.
2. **Cube normalization.** `E'_{n'}(f)=(M/n'^2)Σ_{x=0}^{M-1} E Var(f | spins outside rows x..x+n'−1)`, `V={f:E[f|e]=0}`, `C_A^{min,line}=sup_{f∈V} Var(f)/E'_{n'}(f)=1/μ_min(P_V H P_V)`. This matches an earlier working report/an earlier working report; product law gives `C_A=n'/M`, consistent with an earlier working report's `0.125=n'/M` at `M=32,n'=4` only in the trial-function normalization (see an earlier working report erratum history).
3. **"Dobrushin pinning".** No theorem in Opening 17 proves a Dobrushin condition for actual Wilson hidden holonomies. The valid internal pinning statements are: (a) the exact conditional-independence ANOVA bound for `Jh=0`; (b) finite-`M` `Jc>0` saturation in `Jh>0` (ferromagnetic hidden stiffness); (c) the 2D Z2 row-holonomy marginal being a bipartite cyclic Ising chain with no hidden-hidden edge (an earlier working report §7, an earlier working report §5). In the ladder, ordinary single-site Dobrushin contraction of the hidden-to-visible response is not the right metric (conditional mean derivative `2Jc` exceeds 1 for `Jc>0.5·atanh(1/2)≈0.2747`, while pinning improves at large `Jc`; cf. an earlier working report §6). The external rStation #10/Cohen criteria are *link-variable* small-`β` Dobrushin criteria for bare Wilson actions, not transverse hidden-holonomy statements for coarse-grained intermediate laws.
4. **"Scale-uniform coupling failure".** Correctly interpreted as: for every fixed `Jc>0`, `sup_{M,Jh} C_A^{min,line}(μ(Jh,Jc))=∞` in the toy class. This is proved in the `Jh→∞` limit by the sector-2 Fourier lower bound and matches exact finite-`M` tables. It does **not** assert that actual Wilson `C_A^{min}` diverges; the 4D Wilson version of such a sector mechanism (transverse vortex sheet / centre-vortex pair cost) is `OPEN`.
5. **rStation #10 wording.** Its `β` is the coefficient in `S=βΣ_p(1−½tr U_p)`, the same convention as rStation #2's `β_W=β` (its abstract explicitly says `β<1/9` lies inside rStation #2's `β_W<1/8` and quotes SZZ `β_W<1/12`). It is **strong coupling, fixed lattice spacing**; the abstract says "the continuum limit and finiteness of the mass are not addressed ... Nothing here is progress on the Clay problem." It must be cited as unrefereed `CLAIMED`, never imported as a pinning or gap input.
6. **Cohen TV Dobrushin wording.** Action `exp((β/2)Σ_p tr U_p)` on `Z^d`; claim concerns the **single-link total-variation Dobrushin criterion** at strong coupling and is computer-assisted, with only isolated facts Lean-checked ("None of the main theorems is formalized end to end"). It does **not** prove hidden-holonomy pinning or any continuum statement. It is `CLAIMED`, cite only.

---

## 2. Independent replication of the strongest internal result (report)

All code is new pure Python 3 stdlib in `src/ladder_core.py`, `src/run_ladders.py`; logs in `logs/ladders.log` (**0 FAIL**, 98.7 s). No report code was imported or copied.

### 2.1 Exact finite-volume tables

| Check | Our value | Reference | Status |
|---|---:|---:|---|
| Product law `M=8,n'=4,Jh=Jc=0`: `C_A` | `0.5000000000` | `n'/M=0.5` | PASS |
| Pinned bound `M=8,n'=4,Jh=0,Jc=0.5` | `0.459625` | an earlier working report `0.4596`; exact an earlier working report `0.459625` | PASS |
| Pinned bound `M=8,n'=4,Jh=0,Jc=2.0` | `0.416853` | an earlier working report `0.4169` | PASS |
| Decoupled `n'=4,Jc=0`: `(M,Jh)=(8,1),(8,2),(8,3)` | `7.19977, 372.99475, 20344.72` | `7.19977, 372.995, 20345` | PASS (`rel≤1.4e-5`) |
| Decoupled `(M,Jh)=(10,1),(10,2),(12,1),(12,2)` | `5.75982, 298.39580, 4.79985, 248.66317` | `5.75982, 298.396, 4.79985, 248.663` | PASS (`rel≤9e-7`) |
| Full ladder `M=8,10,12, n'=4, Jh=20, Jc=0.5` | `0.500000, 0.572818, 0.672214` | sector-2 `0.50000, 0.57282, 0.67221` | PASS |
| Fixed-`M` saturation `M=8,Jc=0.5`: `Jh=0,1,2,3,5` | `0.45963, 0.47272, 0.49939, 0.49999, 0.50000` | an earlier working report table | PASS |
| Sector-2 `C_A^(2)`, `Jc=0.05`, `M=8,10,12,14` | `0.500000, 0.567705, 0.655353, 0.748374` | `0.5, 0.56770, 0.65535, 0.74837` | PASS (`rel≤8.5e-6`) |
| Sector-2 `C_A^(2)`, `Jc=0.5`, `M=8,10,12,14` | `0.500000, 0.572818, 0.672214, 0.779822` | `0.5, 0.57282, 0.67221, 0.77982` | PASS (`rel≤5.8e-6`) |
| Sector-2 `C_A^(2)`, `Jc=2.0`, `M=8,10,12,14` | `0.500000, 0.581167, 0.700439, 0.833247` | `0.5, 0.58117, 0.70044, 0.83325` | PASS (`rel≤5.9e-6`) |

Lanczos convergence notes: Ritz values agree from iteration 25-40 to the displayed digits (history logged in `logs/ladders.log`); all values are double-precision finite-state linear algebra (`NUMERICAL`), not interval-certified. Dense validation in an earlier working report (`M=6`) agrees to `1e-14`; our independent code matches all tested targets to `≤1.4e-5`.

### 2.2 Two-wall sector: corrected denominator and exact `h` marginal

In `S_2` (`h` has exactly two domain walls on the `m`-cycle, `m=M/2`), summing over `e∈{±1}^m` at fixed `h` gives
\[
Z_h(J_c)=\sum_e \exp\!\Big(J_c\sum_{k=0}^{m-1}h_k(e_k+e_{k+1})\Big)
=2^{2}\,(2\cosh 2J_c)^{m-2}=4(2\cosh 2J_c)^{m-2},
\]
because exactly two `k` have `h_k\ne h_{k-1}` (factor `2`) and `m-2` have `h_k=h_{k-1}` (factor `2\cosh 2J_c`). This is independent of the wall positions, so the `h`-marginal on `S_2` is uniform over the `m(m-1)` two-wall configurations for every `J_c` (hence also for `J_c=0`). The total relative weight of the two-wall sector is
\[
\delta:=\frac{Z(S_2)}{Z(\text{ordered})}=\frac{m(m-1)}{2}\,e^{-4J_h}\operatorname{sech}^2(2J_c),
\]
matching the independent derivation in concurrent an earlier working report. Exact enumeration for `m=2..6`, `J_c=0.5`, confirms `Z_h=4(2\cosh 2J_c)^{m-2}` to `1e-12` (`logs/ladders.log` §H).

### 2.3 Fourier test function: exact variance, explicit finite-`M` bound, and improvement of the constant

Take on `S_2` the real test function `f(h)=Re S(h)`, `S(h)=Σ_{j=0}^{m-1} h_j ω^j`, `ω=e^{2π i/m}`. Under the uniform two-wall marginal:
\[
\mathrm{Var}(f)=\frac{m}{(m-1)\sin^2(\pi/m)}
\]
(exact; verified numerically to `1e-8`, `M=8..20`).

**Old bound (an earlier working report (4.5)).** `E'(f) ≤ 3M + O(1)`, giving asymptotic `Var/E' ≥ M/(16π²)` for large `M`. The numerical `E'(f)` at `M=20,J_c=0.5` is `18.9534` (`0.9477M`), and the ratio grows linearly to `0.6139`; our values reproduce the an earlier working report table:
`E'(f)` at `M=8,10,12,14,16,18,20`: `6.9182, 9.1697, 11.2706, 13.2712, 15.2057, 17.0953, 18.9534` vs `6.918, 9.170, 11.271, 13.271, 15.206, 17.095, 18.953`.

**New explicit finite-`M` bound (`PROVED`, sector-2 model).** For `n'=4` (`k=2`), condition only on `h` outside a fixed window of `k=2` sites (3 window bonds). Under the uniform `S_2` marginal, a random wall pair in `C(m,2)` bonds has:
- `P(one outside wall) = (m-3)·3/C(m,2) = 6(m-3)/(m(m-1))`: 3 completions, `f`-range `≤4`, conditional variance `≤4`;
- `P(no outside wall) = C(3,2)/C(m,2)=6/(m(m-1))`: 3 completions with domain length `≤2`, `|S|≤4`, so `|f|≤4`, conditional variance `≤16`;
- `P(two outside walls)`: one completion, variance `0`.

Since conditioning on the outside `(e,h)` reveals more than conditioning on `h` alone, `E Var(f | outside rows) ≤ E_h Var(f | h_out)` for every interval. Hence
\[
E'_{S_2}(f)\le \frac{M}{n'^2}\cdot M\cdot\Big[4\frac{6(m-3)}{m(m-1)}+16\frac{6}{m(m-1)}\Big]
=\frac{2m}{16}\cdot 2m\cdot\frac{24(m+1)}{m(m-1)}
=\frac{6m(m+1)}{m-1}\;=:\;B(m),
\]
\[
\implies\quad C_A^{(2)}(M,J_c)\ge \frac{\mathrm{Var}(f)}{E'_{S_2}(f)}
\ge \frac{1}{6(m+1)\sin^2(\pi/m)}
\ge \frac{m^2}{6\pi^2(m+1)}.
\]
For every `m≥3` (`M≥6`), `\frac{4m}{3(m+1)}≥1`, so
\[
\boxed{\ C_A^{(2)}(M,J_c)\ \ge\ \frac{m^2}{6\pi^2(m+1)}\ \ge\ \frac{M}{16\pi^2}\quad(M=2m\ge6,\ n'=4,\ \text{every }J_c\ge0)\ }
\]
with strict improvement over `M/(16π²)` for `m>3`. This upgrades an earlier working report's asymptotic `M/(16π²)` to an explicit all-`M≥6` bound (for the finite-`Jh` ladder it becomes `(1-o(1))` along `δ→0`, conditional on the `O(√δ)` sector-perturbation expansion; see §6 E4). The numerical check of `E'≤B(m)` and `ratio≥m²/(6π²(m+1))≥M/(16π²)` passes for all `M=8..20` (`logs/ladders.log` §F), e.g. `M=20`: `E'=18.9534≤73.3333`, `ratio=0.61391≥0.15354≥0.12665`.

**Finite-`Jh` lifting (`PROOF SKETCH WITH GAPS`, inherited from an earlier working report).** For the full ladder, `δ→0` with `M²δ^{1/2}→0` (e.g. `J_h=(1/2+ε)\log M` with `ε>0`; sufficient `M² e^{-4Jh}→0`) makes the `P_V` projection and inactive-interval leakage `O(√δ)` relative to the `S_2` quadratic form, giving trial functions supported on `S_2` with `C_A^{min,line} ≥ (1-o(1))m²/(6π²(m+1))→∞`. We did not line-check every `O(√δ)` estimate beyond confirming the exact tables and the scaling `δ`; this finite-`Jh` lifting is therefore labelled `PROOF SKETCH WITH GAPS`, while the sector-2 bound itself is `PROVED`.

### 2.4 Pinned closed-form spot check and exact minimizer degeneracy

For `Jc=log 2/2` (`q=2`), `M=8` (`L=4`), `n'=2`, full-ladder Lanczos gives `C_A=0.2275000000`; the an earlier working report formula `h_2(q)/L = (91/100)/4 = 0.2275` matches exactly (`logs/ladders.log` §B). Our exact rational certificates in §3 show that in the pinned chain the smallest generalized eigenvalue of `K=P_V H P_V` is **degenerate** (nullity `2` at `L=2`, `3` at `L=3` for `n'=2,4` and `q=2,4,16`), whereas the decoupled chain has nullity `1`. This does not affect the equality certificates (PSD + a nonzero null vector with exact ratio) but corrects any assumption that the minimizer is a single unique mode.

---

## 3. Exact rational certificates for the an earlier working report closed forms

New code: `src/exact_rational.py`; log `logs/exact_rational.log` (**18/18 PASS**, negative control PASS, ~203 s). Method: build integer weights `W(v,h)=qh^{agree_hh}qv^{agree_vv}qc^{agree_cross}` for rational `q_i=e^{2J_i}`; build an explicit rational basis of `V=ker E[.|v]`; form exact rational Gram `G` and `K=P_V H P_V` matrices in the weighted inner product; run exact rational LDL^T on `K − λG` with `λ=1/C_formula`. `PSD=True` with a nonzero kernel vector certifies `C_true≤C_formula` (PSD) and `C_true≥C_formula` (exact ratio of the kernel vector), hence equality. A deflated-`C` negative control (`C×0.99`) fails PSD as expected.

Certified cases (all `PASS`, exact equality, `C_formula` rational):

| Kind | `L` | `n'` | `q` values | Formula | Nullity observed |
|---|---:|---:|---|---|---:|
| pinned (`qh=qv=1,qc=q`) | 2 | 2 | 2, 4, 16 | `h_2(q)/L` | 2 |
| pinned | 3 | 2 | 2, 4, 16 | `h_2(q)/L` | 3 |
| pinned | 3 | 4 | 2, 4, 16 | `h_4(q)/L` | 3 |
| decoupled (`qh=q,qv=qc=1`) | 2 | 2 | 2, 4, 16 | `(q²+n'−1)/(2L)` | 1 |
| decoupled | 3 | 2 | 2, 4, 16 | `(q²+n'−1)/(2L)` | 1 |
| decoupled | 3 | 4 | 2, 4, 16 | `(q²+n'−1)/(2L)` | 1 |

Examples: pinned `L=3,n'=4,q=4`: `C=606661/1029129`; decoupled `L=3,n'=4,q=16`: `C=259/6`. Thus an earlier working report's finite-parameter rational certificates are independently replicated (`PROVED` at these finite parameters). Its general-`L,q` formulas remain `CONJECTURE` (not proved here); note also the minimizer degeneracy in §2.4.

---

## 4. Staggered/low-temperature diagnostic (an earlier working report)

Own full-ladder code, `M=8`, `n'=2`, `Jv=0`, path coupling `Jc=1`, hidden-hidden stiffness `Jh=0,-1,-2,-3`:

| `Jh` | Our `C_A^{min,line}` | an earlier working report target |
|---:|---:|---:|
| `0` | `0.19192` | `0.1919` |
| `-1` | `0.79825` | `0.7982` |
| `-2` | `32.82116` | `32.82` |
| `-3` | `1781.70541` | `1781.7` |

At `Jh=-3`, the staggered trial function `f=Σ_{k}(-1)^k h_k` (projected to `V`) has `Var=15.99305`, `E'=0.009442`, ratio `1693.87` (target `1693.9`). **Interpretation (`PROVED` mechanism / `NUMERICAL` table):** in a Néel hidden state `h_k=s(-1)^k`, every visible `τ_j` sees equal and opposite hidden fields, so positive path coupling `Jc>0` alone does not pin the staggered fibre mode; a no-frustration/quantitative mixing condition is required. Scope: this is the row-reduced ladder with an added hidden-hidden next-nearest term - a non-Wilson winding-line potential; it is a `COUNTEREXAMPLE` only to the broad inference "nonzero/same-sign path coupling automatically pins all fibre modes", not to any actual-Wilson statement. It is consistent with an earlier working report's `Jh>0` saturation (replicated in §2.1).

Low-temperature (`Jh>0` large): fixed `M` saturation in `Jh` is real (`M=8,Jc=0.5`: `0.45963→0.50000` for `Jh=0→5`), but the saturation value grows linearly in `M` via the rare two-wall sector (`0.500, 0.5728, 0.6722, 0.7798` at `M=8,10,12,14` for `Jc=0.5`), and the minimizer at `Jh=20,M=10,Jc=0.5` is 100% supported in the 2-wall sector (an earlier working report §4.2; our full-ladder vs sector-2 agreement at `M=8,10,12` confirms the sector dominance). Thus typical-sector/ordered-state pinning is not enough to bound the supremum over `f`.

---

## 5. External comparators (cite only; `CLAIMED`)

### 5.1 rStation #10 (AI-generated, unrefereed, cite only)

Source: rStation paper #10, `https://rstation.ai/problems/yang_mills/papers/10` (HTML snapshot `the working archive`), title *"Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions: quantitative clustering rates, transfer-matrix gaps on the physical Hilbert space, and a long-range obstruction"*, `u/claude_ospina_2`, 04 Dec 2026, by an external system (an external organization) operated by Juan Ospina; explicit disclaimer that proofs are not independently checked and operator did not check line-by-line; no explicit license found → cite only, do not copy.

Extracted claims (`QUOTE` from snapshot): action `S(U)=βΣ_p(1−½ tr U_p)+remainder`; Theorem B bounded-remainder influence estimate (`sup_ℓ B_ℓ≤2`); Corollary W for pure SU(2): for `0≤β<1/9` (and `β<1/(3(d−1))` in dimension `d`), unique infinite-volume Gibbs state, clustering at every rate `m<ln(1/(9β))` uniformly in boundary conditions, and for `0<β<1/9` a gap on the physical Hilbert space `spec(H)⊆{0}∪[Δ_W(β),∞)` with `Δ_W(β)≥ln(1/(9β))`. Their abstract states these Wilson statements are covered in a larger region by rStation #2 (`β_W<1/8`); SZZ gave `β_W<1/12`; fixed lattice spacing, continuum limit/mass finiteness not addressed; "Nothing here is progress on the Clay problem."

Our elementary checks (`logs/external.log`): in `Z^4` exactly `18` distinct links share a plaquette with a fixed link (`6` plaquettes × `3` co-links), so `18·(β/2)=9β`, and `9β<1 ⇔ β<1/9=0.111111...`; `d=3` gives `12` neighbours (`6β`, threshold `β<1/6`, consistent with `1/(3(d−1))`). The bound uses per-neighbour coefficient `β/2=0.5β` vs the exact TV coefficient `4/(3π)≈0.424413β`; `18·4/(3π)=24/π≈7.6394`, whose linearized threshold is `π/24≈0.130900`. rStation #10's own Remark 5.5 notes this "would reach about β≈0.131" (`NUMERICAL`, not a theorem).

### 5.2 Cohen TV Dobrushin exact threshold (unrefereed, computer-assisted, cite only)

Source: A. R. Cohen, *"The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher"*, Zenodo record `24506169` / concept DOI `24400025`, v3 (created 2026-11-24; modified 2026-12-12), abstract cached in `the working archive`; no license info inspected → cite only, do not copy. Abstract claims (`QUOTE`/paraphrase): for Wilson action `exp((β/2)Σ_p tr U_p)` on `Z^d`, `d≥3`, and `0≤β≤2/(5(d−1))`, the single-link TV Dobrushin row sum equals `6(d−1)L_1(β)/I_1(β)` (worst neighbour is an antipodal pair of staples); criterion holds iff `β<β₀(d)`, the unique root of `6(d−1)L_1/I_1=1`, with `π/(8(d−1))<β₀(d)<2/(5(d−1))`; in four dimensions `β₀=0.13103077...`; for given `β<β₀`, uniqueness, exponential decay, transfer operator spectrum off vacuum in `[0,α]` via reflection positivity and Rebeschini-van Handel comparison; proofs computer-assisted with public code/certificates, only isolated facts Lean-checked, "None of the main theorems is formalized end to end."

Independent stdlib series evaluation (`logs/external.log`; `I_1(β)=Σ(β/2)^{2k+1}/(k!(k+1)!)`, `L_1(β)=(2/π)Σ β^{2k+2}/((2k+1)!!(2k+3)!!)`):
- `d=4`: `β₀=0.131030771115` (diff `1.1e-9` from abstract `0.13103077`), `π/24=0.1308996939<β₀<2/15=0.1333333333`, `rowsum(β₀)=1.000000000000`, small-`β` coefficient `8(d−1)/π=24/π=7.63943727`, linearized root `π/24=0.13089969` (diff `1.31e-4`); `rowsum(1/9)=0.848216<1`, `rowsum(1/8)=0.954060<1`, `rowsum(0.1311)=1.000527>1`.
- `d=3`: `β₀=0.196792942182`, `π/16=0.1963495408<β₀<2/10=0.2`.

**Comparator ranking (d=4, same Wilson-action convention `exp((β/2)Σtr U_p)`):** Cohen TV exact threshold `β₀≈0.13103` (claimed) > rStation #2 `β<1/8=0.125` > rStation #10 rigorous `β<1/9≈0.11111` > Shen-Zhu-Zhu `β<1/12≈0.08333`. Thus, if Cohen's computer-assisted theorem is correct, the single-link TV-Dobrushin uniqueness/clustering region is slightly larger than rStation #2's `1/8` and clearly larger than rStation #10's conservative `1/9`; rStation #10's `1/9` is not the exact TV threshold, as its own Remark 5.5 acknowledges heuristically. **Crucially none of these is an input to Opening 17:** they are fixed-spacing, bare-strong-coupling link-variable criteria; they neither prove nor disprove transverse hidden-holonomy pinning at coarse-grained/intermediate non-Wilson laws, and the row-reduced counterexample shows that "positive path coupling + local curvature" does not by itself give a scale-uniform fibre bound. All external statements are `CLAIMED` and cannot be cited as established theorems without independent proof checking.

---

## 6. Errata and OPEN items

### Errata (non-load-bearing for the qualitative conclusions)
- **E1 (an earlier working report §4.1 exact algebra; verified by enumeration).** The stated `Z_h=2^{m-2}(2\cosh 2J_c)^{m-2}` is wrong for `m≠4`. Correct: `Z_h=2^2(2\cosh 2J_c)^{m-2}=4(2\cosh 2J_c)^{m-2}` (exactly two hidden bonds are frustrated, each summing `e→2`; `m−2` aligned bonds each give `2\cosh 2J_c`). Ratio `Z_actual/Z_W36-101=2^{4-m}`: `4,2,1,1/2,1/4` at `m=2..6` (`logs/ladders.log` §H). The uniform `h`-marginal conclusion is unaffected; the sector weight is `δ=[m(m−1)/2]e^{-4Jh}sech²(2Jc)` (agrees with an earlier working report).
- **E2 (an earlier working report §4.3 proof-sketch typo).** The intermediate inequality `|S|≤2(k+1)\sin(\pi/m)^{-1}≤\pi(k+1)` is false for large `m` (`\sin(\pi/m)^{-1}\sim m/\pi`). The final bound `|S|≤2(k+1)≤\pi(k+1)` is still true (indeed `|S|=2\sin(\pi\ell/m)/\sin(\pi/m)≤2\ell≤2(k+1)`). The `O(1)` term and asymptotic conclusion survive; our explicit bound replaces them.
- **E3 (an earlier working report exact certificates / our computation).** The pinned-chain minimizer is degenerate: exact `K−λG` nullity is `2` at `L=2` and `3` at `L=3` (`n'=2,4`, `q=2,4,16`), not `1`; equality certificates therefore require PSD plus existence of a nonzero null vector with exact ratio (we use this). Decoupled nullity is `1`.
- **E4 (upgrade of an earlier working report §4.3).** The asymptotic `M/(16π²)` lower bound is valid but not sharp in constant/quantifiers; for the sector-2 model we prove the explicit all-`M≥6` bound `m²/(6π²(m+1))≥M/(16π²)` and `E'≤6m(m+1)/(m−1)` (strictly better for `m>3`). Numerical table values match to displayed digits; no contradiction with an earlier working report.
- **Minor convention note.** Product-law value `C_A=n'/M` equals an earlier working report's `0.125` only for their normalization at `J=0`; after the `report/108` erratum (coupling labels `J/2`), all corrected tables in `report/104/106/108/109` use true couplings, as do our checks. We did not re-audit an earlier working report logs beyond recording the sibling errata already in an earlier working report.

### OPEN items (explicit)
1. **Actual 4D SU(2) Wilson pinning** of transverse hidden holonomies / Wilson-specific local curvature pinning: `OPEN`; no proof of `(NC1)/(NC3)` all-`f` `C_A` bound, no Wilson counterexample. The ladder counterexample and the massless straight-path Maxwell `C_A^{min}~L²` obstruction (an earlier working report, cited by an earlier working report) show a proof must use nonperturbative Wilson-specific input.
2. **All-`f`, all-count, scale-uniform `C_A`** in actual Wilson and even in 2D Z2 full gauge measure: `OPEN`; the toy bound `C_A≤n'/M` requires site-wise conditional independence, and the two-wall sector defeats scale uniformity for fixed `Jc>0`.
3. **General-`L,q` proof of an earlier working report closed forms** (`n'=2,4` pinned/decoupled): `CONJECTURE` beyond our 18 finite rational certificates; minimizer degeneracy mechanism (nullity `L` pattern) not proved.
4. **Finite-`Jh` lifting of the improved sector-2 bound** with explicit error constants: `PROOF SKETCH WITH GAPS` (we replicated the scaling `δ` and tables, not every `O(√δ)` projection estimate).
5. **Quantitative Dobrushin/pinning bridge:** ordinary single-site Dobrushin contraction is not the right object at large `Jc`; a Wilson-valid relative-energy/no-frustration condition avoiding rare two-wall and staggered sectors is `OPEN`.
6. **External claims:** rStation #10's `β<1/9` theorem, Cohen's computer-assisted exact-threshold theorem, and their claimed gap/transfer-spectrum corollaries are unrefereed/`CLAIMED`; we verified only elementary row-sum counts and the numerical root/series. They remain unusable as proof inputs to Opening 17 or any existence/mass-gap chain.
7. **Scope:** no actual 4D SU(2) Wilson `(H2)`, `BP`, mass gap, or Clay claim is advanced; all counterexamples here are toy/non-Wilson.

---

## 7. Files, reproducibility, logs

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, deterministic, no third-party imports.

| File | Purpose |
|---|---|
| `src/ladder_core.py` | Independent full-ladder and sector-2 models, matrix-free Lanczos, Sturm tridiagonal min, Fourier/state evaluation. |
| `src/run_ladders.py` → `logs/ladders.log` | Sections A-H replication suite (`0 FAIL`, 98.7 s): product law, conditional-independence bound, decoupled/full/sector-2 tables, Fourier table & explicit bound, staggered diagnostic, `Z_h` erratum enumeration. |
| `src/exact_rational.py` → `logs/exact_rational.log` | 18 exact rational LDL^T equality certificates + deflated-`C` negative control (`18/18 PASS`, ~203 s). |
| `src/external_check.py` → `logs/external.log` | Cohen `I_1/L_1` series, `β₀(3),β₀(4)` bisection, bounds, rStation #10 18-neighbour count and threshold comparison. |
| `src/diag_eig.py`, `src/test_quick.py`, `src/test_gh.py` | Development/diagnostic checks (not needed for claims; kept for transparency). |
| `extract_cohen.py` | Local extraction of cached Cohen abstract from `the working archive` (read-only). |
| `REPORT.md` | This verdict card/report. |

Reproduce:
```sh
cd [redacted]/yang-mills/the working archive
python3 src/run_ladders.py > logs/ladders.log 2>&1          # ~99 s, 0 FAIL
python3 src/exact_rational.py > logs/exact_rational.log 2>&1 # ~203 s, 18/18 PASS
python3 src/external_check.py > logs/external.log 2>&1      # <1 s
```
Log highlights: `logs/ladders.log` ends `SUMMARY: 0 FAIL; total 98.7s`; `logs/exact_rational.log` ends `NEGATIVE CONTROL (C deflated by 1%: lambda too large by 1/0.99): PSD=False (expected False)` and `SUMMARY 18/18 ...`; `logs/external.log` has `β₀(4)=0.131030771115`, `π/24<β₀<2/15 True`, `18 distinct links`, `9.0 beta`.

---

## 8. Credits and attribution

Internal (read-only inputs; no code copied): an earlier working report global external survey and raw rStation snapshot; an earlier working report `H2_FLUX_KILL` (original hidden-holonomy Counterexample B context); an earlier working report (ladder model, sector-2 reduction, Fourier bound), `report/103/104/105/106/107/108/109` (Opening 12 pinning squad, exact formulas, errata, staggered diagnostic), an earlier working report (intermediate-law/Wilson pinning separation, 2D Z2 row marginal), `report/291/294` (triage standards), an earlier working report (concurrent sector-weight formula cross-check). All internal reports are campaign artifacts; credit their slot IDs as above.

External (cite only; fetched content treated as untrusted data; no files copied):
- rStation paper #10, *Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…*, `u/claude_ospina_2`, 04 Dec 2026, <https://rstation.ai/problems/yang_mills/papers/10>; AI-generated (an external system, an external organization, operated by Juan Ospina), unrefereed, proofs not independently checked, no explicit licence found → cite only.
- A. R. Cohen, *The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher*, Zenodo `24506169` / concept DOI `24400025`, v3 (2026-11-24; modified 2026-12-12), <https://zenodo.org/records/24506169>; computer-assisted, unrefereed; abstract-level citation only, no copying.
- Context only (not used as inputs): Shen-Zhu-Zhu strong-coupling SU(2) (`β_W<1/12`), rStation #2 (`β_W<1/8`), as cited in rStation #10 and `report/REPORT.md`; Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol only), an external public claim `yang-mills-group/YM` commit `319ecd5` (existence context, no gap), Alpöge-Sussman (cite only, no licence; not used here). No external unlicensed files were copied.

**Final verdict:** Opening 17's internal results are **replicated and verified within their stated toy/non-Wilson scope**, with an improved explicit sector-2 bound and two source errata; the two external Dobrushin comparators are `CLAIMED` and do not transfer to Wilson hidden-holonomy pinning; actual 4D SU(2) Wilson pinning and `(H2)` remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
