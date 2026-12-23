# R7 toron referee: V_nz chart, K11/16 Ritz, beta threshold

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, with `QUOTE`/`ERRATUM` as ancillary flags. Every reduced/constant-mode statement below is labelled as such; **actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E` and the Clay mass gap remain `OPEN`.**

---

## 0. Verdict card

| # | Question | Verdict | Evidence |
|---:|---|---|---|
| 1 | **V_nz chart oscillation vs K=4/K=7 allowance** | **Resolved (`PROVED` corner value + `NUMERICAL` cell extremality; model-level).** On the correct period-`π` Voronoi/centre cell (`α_i∈[-π/2,π/2]`, distance to nearest centre point), `V_nz = U_1l(α) − 2 dist(α, πZ³)` has range `[-3.374903942, 0]`, oscillation **`3.374904 < 3.7281 (K=4) < 3.9682 (K=7) < 4.2111 (K=16 optimized)`** at `β=1`. So adding `V_nz` does **not** lift the constant-mode obstruction at `β=1` (margin factors `1.424` K=4, `1.810` K=7, `2.308` K=16). The doubled-chart value **`10.882796` is a chart artifact** (assigns nonzero `2|α|` at centre-equivalent `α=(π,π,π)` where `U_1l=0`); it is not the `n=0` transverse zero-point function. Off-torus `SO(3)`-invariant extension choice remains `OPEN`/`PROOF SKETCH WITH GAPS`. | `v_nz_check.py`→`v_nz_check.log`; §1 |
| 2 | **Ritz K=10-20, optimize a** | **`PROVED` exact rational moment matrices + `NUMERICAL` optimized table; new rigorously certified bounds at K=11 and K=16.** Built independent exact Wishart/eigenvalue moment engine (verified against direct 9-variable Wick and against report K=2/4/7 to all printed digits). Optimized `a` raises the `β=1` allowance from `3.7281` (K=4) / `3.9682` (K=7) to **`4.1670` (K=11)** and **`4.2111` (K=16)**; `B_16(1)/δ=67.43` (vs `41.60` K=4, `52.89` K=7 at their old `a`). Bonus K=23 (degree 6): `B/delta=71.41` at `β=1,a=1.08` (`NUMERICAL`). | `ritz_exact.py`, `ritz_run.py`, `optimize.log`, `verify.log`, `checks_independent.log`; §2 |
| 3 | **Does the constant-mode Hamiltonian fail for all `β≥0.21`?** | **YES in the flat-chart constant-mode model (`PROVED`).** Exact rational inertia + rational `exp(-t)` certificates: at `β=21/100`, K=11 (`a=7/20`) gives `B ≥ 1.63068 δ` and K=16 (`a=27/70`) gives `B ≥ 1.69008 δ` rigorously (`B_16≥2.06322e-4 > δ=1.22078e-4`). A dilation monotonicity lemma (`PROVED`, §3.2: optimized Ritz `B_K(β)` is nondecreasing in `β`) extends the certificate to every `β≥0.21`. Optimized numerical thresholds drop from `β_c≈0.20266` (K=4) to `0.19429` (K=7), `0.17862` (K=11), **`0.17659` (K=16)**. Compact-quotient cutoff certificate stays `β≥0.25`; actual Wilson `OPEN`. | `certify.py`→`certify.log`; `thresholds.py`→`thresholds.log`; §3 |
| 4 | **Reconcile report / report / report** | **All three upheld on the `√3π` period-`π` cell correction** (and `report`'s `2√3π` rejected). Independently reproduced: `Ω_crit(1)=12.091537`, `Ω_crit^0(1)=9.837231` (window `9.84-12.09`, not `12.12`), corrected crossings `0.053345/0.213381` vs old `0.462289/1.849156`, free-rotor roots `0.0247291026/0.0989164105` (wrong `θ=c` roots `0.0247289533/0.0989158134`, shift `1.49e-7`), `Ω_1l=2.066494150942`, glueball `m_g/Λ=6.9091` (`Ω_glue=2.352` vs old `4.520`; budget `4.4187` vs `6.5864`). Nuance: report's factor-2 cell error invalidates its harmonic crossing/lift narrative but **not** its independent variational `β≥0.21` K=4 obstruction (report already says the latter stands). | §4; `v_nz_check.log` |
| 5 | **External survey integration (report)** | **No external input changes R7; no 4D Wilson result exists.** report verified survey confirms Clay `OPEN`; OpenAI/Alpöge-Sussman existence only (no uniqueness/mass gap); one-box/purity thresholds (Smith `2/137`, Maloney `1/48`, da Silva `0.058`, arhancanli `0.058`/`1/46`, rStation `1/69`, Grover 4D `1/450`-`1/4096`) are **analogies only**, never 4D SU(2) Wilson proofs. All credits preserved in §5. | §5; `[internal archive]` |

**One-line bottom line.** The corrected period-`π` cell resolves the `V_nz` comparison in favour of failure at `β=1` (`3.3749 < 3.728/3.968`, even stronger with optimized `K=11/16` allowances `4.167/4.211`), optimized Ritz `K=11/16` gives rigorous trace certificates, and the flat-chart constant-mode Hamiltonian is proved to fail `(B°)` for every `β≥0.21`; actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. `V_nz` chart dependence and the K=4/K=7 allowance

**Setup (`PROVED` algebra; `NUMERICAL` evaluation).** With `d=α/π ∈ R³`, the exact continuum one-loop holonomy potential is
`U_1l(d) = (1/π²) Σ_{m∈Z³\{0}} (1−cos 2π m·d)/|m|⁴ = (Z_3(2) − S_2(2πd))/π²`,
`Z_3(2)=16.532315959762`, `U_1l(0)=0`, `U_1l` even and period `1` in each `d_i` (period `π` in `α_i`). My independent Ewald representation reproduces all 8 earlier working reports high-symmetry values to `< 5e-10`, `Ω_1l = U_1l(1/2,1/2,1/2)=2.066494150942`, cusp ratio `0.999905423`, and the rigorous triangle bound `2Z_3(2)/π²=3.350147643`.

**Two charts.**
- **Period-`π` Voronoi/centre cell** (`d_i∈[-1/2,1/2]`, corresponding to `α_i∈[-π/2,π/2]`; Voronoi radius `√3π/2` in `α`): the local `n=0` transverse zero-point energy is `2 dist(α, πZ³)=2π|d|`. Then
  `V_nz(d) = U_1l(d) − 2π|d|`.
  At the Voronoi corner `d=(1/2,1/2,1/2)`: `V_nz = 2.066494151 − √3π = 2.066494151 − 5.441398093 = −3.374903942`; at the centre `d=0`, `V_nz=0`. Grid `N=14` over the symmetry-reduced cell plus boundary-face and diagonal scans locate the minimum only at the corner and maximum `0` only at `0`; **oscillation = 3.374903942 (`NUMERICAL` extremality, `PROVED` corner/centre values)**.
- **Doubled chart** `d_i∈[-1,1]` (`α_i∈[-π,π]`, report's `|α|≤√3π`): using the non-periodic chart function `U_1l(d) − 2π|d|` gives at `d=(1,1,1)` (centre-equivalent to `0`, `U_1l=0`) the value `−2√3π = −10.882796185`, oscillation `10.882796185`. This is the earlier working reports factor-2 artifact: `2|α|` is not the nearest-centre transverse zero-point function and assigns maximum weight at a centre point where the periodic potential vanishes. It is a `COUNTEREXAMPLE` to using `2√3π` as the holonomy-potential oscillation, not a valid `V_nz` value.

**Comparison with allowances at β=1.** `θ ≥ e^{−Ω} B_K` fails to lift if `Ω < log(B_K/δ)`.
- K=4 (report `a=1.2`): allowance `3.7281`; margin `e^{3.7281−3.374904} = 1.4236`.
- K=7 (report `a=1.2`): allowance `3.9682`; margin `1.8099`. Optimized K=7 (`a=1.1033`): allowance `3.9782`; margin `1.8280`.
- K=11 optimized (`a=0.9820`): allowance `4.1670`; margin `2.2057`.
- K=16 optimized (`a=1.0366`): allowance `4.2111`; margin `2.3083`.

Thus **at `β=1`, `V_nz` with its period-`π` oscillation `3.374904` is below both old allowances and all optimized allowances**; adding it cannot lift the reduced-model obstruction (consistent with report F5, now numerically resolved on the correct chart). Crossing where the optimized allowance first exceeds `3.374904` (`NUMERICAL`): `β=0.7878` (K=4), `0.7372` (K=7), `0.6696` (K=11), `0.6568` (K=16); above these `β` the crude bounded-potential bound certifies failure in the combined model. Below them `Ω > allowance` and this bound is inconclusive (the actual constant-mode Hamiltonian without `V_nz` already fails at `β≥0.21`, §3).

**Extension caveat (`OPEN`/`PROOF SKETCH WITH GAPS`).** `V_nz` is naturally defined on commuting holonomies; extending it `SO(3)`-invariantly to the full nine-dimensional constant-mode space (including non-commuting triples) requires a choice. The restriction to commuting triples has oscillation `3.374904` (a lower bound for any extension), but an arbitrary extension can have larger oscillation (e.g. the naive flat-chart extension using `2√(Tr G)` on `|v_i|≤π` reaches `10.8828`). A natural nearest-centre extension `U_ext(V)=U_1l(π√diag(G))−2√(Tr G)` has oscillation `3.374904` on the Voronoi polydisc `|v_i|≤π/2`; making the trial subspace compactly supported there (Gaussian tail/cutoff cost not bounded here) would turn the `β=1` comparison into a local-chart theorem for that explicit extension. I do not claim it for arbitrary extensions.

---

## 2. Independent exact-moment Ritz engine and K=10-20 results

**Method (`PROVED` exact algebra; independent implementation).** `G=VVᵀ` with `V` 3×3 i.i.d. `N(0,σ²)`. Using the independent triangular factor `V=Q R` (`R=[[A,B,C],[0,D,E],[0,0,F]]`, `A²~σ²χ²_3`, `D²~σ²χ²_2`, `F²~σ²χ²_1`, `B,C,E~N(0,σ²)` independent):
- `e1 = A²+B²+C²+D²+E²+F²`, `e2 = A²D²+A²E²+A²F²+B²E²+B²F²+C²D²+D²F² − 2BCDE`, `e3 = A²D²F²`.
- Only even powers of `A,D,F` and `B,C,E` survive in `E[e1^a e2^b e3^c]`, and **all such moments are exact rationals times `(σ²)^{a+2b+3c}`** (stored as `Fraction`).
- Kinetic matrix from `F_i=P_i(G)e^{−a TrG}`, `S=∇_G P`: `E[∇F_i·∇F_j] = 4 E[Tr(S_i S_j G) − a(d_i+d_j)P_iP_j + a² e1 P_iP_j]`, with `S_P = αI+βG+γG²` (`α,β,γ` exact in `e1,e2,e3`).
- Basis: monomials `e1^a e2^b e3^c` of weighted degree `a+2b+3c ≤ D`: `D=2→K=4`, `D=3→K=7`, `D=4→K=11`, `D=5→K=16`, `D=6→K=23`.

**Verification.**
- Exact moment engine vs independent direct 9-variable Gaussian Wick expansion: all 10 tested e-monomials match exactly (`e1` 9, `e1²` 99, `e2` 18, `e1e2` 234, `e2²` 720, `e3` 6, `e1e3` 90, `e2e3` 360, `e3²` 360, `e1²e2` 3510).
- Reproduces report K=4 table at `a=1.2,0.568,0.4,0.35,0.31,3.9` and K=7 `β=1,a=1.2` eigenvalues `(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)`, `B_7/δ=52.8903`, `Ω_allow=3.9682` to all printed digits.

**Optimized `a` table (`NUMERICAL`; maximize `B_K=Σ_{j≥1}e^{−λ_j}` over `a`, golden-section after log-grid scan; `B/delta` shown):**

| `β` | K=4 (D=2) | K=7 (D=3) | K=11 (D=4) | K=16 (D=5) | `a_opt` K=16 |
|---:|---:|---:|---:|---:|---:|
| 0.21 | 1.1140 | 1.2667 | 1.6310 | **1.6902** | 0.3864 |
| 0.25 | 1.8589 | 2.1094 | 2.6904 | 2.7888 | 0.4312 |
| 0.30 | 3.0832 | 3.4948 | 4.4167 | 4.5804 | 0.4835 |
| 0.50 | 11.012 | 12.508 | 15.462 | 16.072 | 0.6669 |
| 1.00 | 46.337 | 53.420 | 64.525 | **67.430** | 1.0366 |
| 2.00 | 149.24 | 176.42 | 209.74 | 220.94 | 1.6260 |
| 10.0 | 1080.1 | 1370.6 | 1625.3 | 1763.2 | 4.8943 |

Allowances `log(B/delta)` at `β=1`: K=4 `3.8359` (optimized) but at report's `a=1.2` `3.7281`; K=7 `3.9782` optimized (`3.9682` at `a=1.2`); K=11 `4.1670`; K=16 `4.2111`. Bonus K=23 (D=6, single-point `NUMERICAL`): `β=0.21,a=0.42` gives `B/δ=1.7844`; `β=1,a=1.08` gives `B/δ=71.4077` (`log=4.2684`), showing continuing but diminishing returns.

**Optimized failure thresholds (`NUMERICAL`, solve `max_a log B_K(β,a)=0`):**
`β_c(K=4)=0.20266`, `β_c(K=7)=0.19429`, `β_c(K=11)=0.17862`, **`β_c(K=16)=0.17659`** (consistent with report's `β_c^{var}≈0.203` for K=4/5). So K=11/16 lower the variational threshold by ~13% (from 0.203 to 0.177), and all stay far below the principal crossover `β=O(1)`.

---

## 3. Rigorous Ritz certificates and the all-`β≥0.21` decision

### 3.1 Exact rational inertia beyond float diagonalization (`PROVED` finite arithmetic)

At rational `(a,β)` I build exact rational `S,H` (`Fraction`), run exact unpivoted `LDLᵀ` inertia of `H−tS`, and bisect on rational `t` to obtain ordered eigenvalue upper bounds `t_j` with `λ_j<t_j` (verified `S≻0` implicitly by the pencil inertia counts; zero pivots protected by symmetric swaps/nudges). Then `B_K ≥ Σ_{j=1}^{K−1} exp(−t_j)` and `exp(−t_j)` is bounded below by a rigorous rational alternating Taylor interval (`certify.py`).

Certified cases (`certify.log`):
- **K=11, `β=21/100`, `a=7/20`:** `t_0..t_10 = [5.49934, 8.60916, 11.13098, 13.33260, 14.85924, 18.18535, 19.43230, 20.02579, 24.59724, 32.22519, 38.42537]`; `B ≥ 1.9906938481e-4`; **`B/δ ≥ 1.63068 > 1`**.
- **K=16, `β=21/100`, `a=27/70`:** `t_0..t_15 = [5.49797, 8.58559, 11.00807, 12.92610, 14.51477, 17.31949, 18.56094, 19.12125, 20.75867, 22.99507, 23.94882, 26.19072, 29.44496, 32.33345, 40.12848, 46.60217]`; `B ≥ 2.0632152654e-4`; **`B/δ ≥ 1.69008 > 1`**.
- **K=16, `β=1`, `a=26/25`:** `B ≥ 8.2309736982e-3`; **`B/δ ≥ 67.42402 > 1`**.

### 3.2 Dilation monotonicity lemma (`PROVED`, flat-chart constant-mode model)

Let `H(β)=−(4β)⁻¹Δ_V + β e2(G(V))` on `R⁹`, and let `λ_j^*(β)` be the optimized degree-`D` Ritz eigenvalues over all Gaussian-polynomial trial spaces `S_{a,D}`. For `β₂>β₁` put `r=β₂/β₁`, `c=r^{1/4}`, and map `f(V)↦g(V)=f(cV)`. Since `e1,e2,e3` are homogeneous of weighted degrees `1,2,3` in `G` (degrees `2,4,6` in `V`), `g` lies in `S_{a c²,D}`, and its Rayleigh quotient under `H(β₂)` equals that of `f` under
`−(c²/(4β₂))Δ_W + β₂ c⁻⁴ e2(G(W)) = −(4√r β₁)⁻¹Δ_W + β₁ e2(G(W)) ≤ H(β₁)`
in quadratic-form order (both coefficients `≤`). Minimax over subspaces gives `λ_j^*(β₂) ≤ λ_j^*(β₁)` for every `j`, hence **`B_K^*(β)=Σ_{j≥1}exp(−λ_j^*(β))` is nondecreasing in `β`**. Combined with the exact K=16 certificate at `β=0.21`, **the flat-chart constant-mode Hamiltonian fails `(B°)` for every `β≥0.21`**: `θ_cl(β) ≥ B_16^*(β) ≥ B_16(0.21;a=27/70) ≥ 2.0632e-4 > δ`. (`PROVED` for the flat-chart model; compactification/cutoff at `β∈[0.21,0.25)` remains `PROOF SKETCH WITH GAPS` per report, and compact-domain certificate stays `β≥0.25`.)

---

## 4. Reconciliation of report / report / report and errata audit

Independently reproduced (`v_nz_check.log`):
- `Ω_crit(1)=12.091537`, `Ω_crit^0(1)=9.837231`; `Ω_crit(0.4)=10.646885/7.769799`, `Ω_crit(2)=13.145994/11.008922`. The slot-string `12.12` occurs at `β=1.018728`, not at `β=1`: use **9.84-12.09** (report F1 / report R1 / report / report F5 upheld).
- Free-rotor roots: solving `X=log(1+θ)=1/8192 ⇔ θ=δ` gives `β_all*=0.0247291026`, `β_0*=0.0989164105`; report's `0.0247289533/0.0989158134` solve `θ=c` (shift `1.493e-7`), harmless for the `β=1` failure but must be corrected.
- Period-`π` cell: `√3π=5.441398093`; crossings `Ω_crit=√3π` at `0.053345`, `Ω_crit^0=√3π` at `0.213381`; doubled-cell `2√3π=10.882796185` crossings `0.462289/1.849156`. **earlier working reports/report are correct; report's `2√3π` is the doubled-chart artifact.** report's `2√3π` oscillation, Gaussian upper `10.887` at `β=1` (should be `5.458` on the correct cell), crossings and "above zero-flux at `β=1`" narrative are invalid as holonomy-potential statements; its `K=2/4/7` variational eigenvalues/bound and `β≥0.21` obstruction (in flat chart) are independent and survive (reproduced §2/§3).
- Glueball/budget: stated `m_g/√σ=3.8, Λ/√σ=0.55 ⇒ m_g/Λ=6.9091`, not `2.09`; at `β=1` corrected `Ω_glue=2.352` (not `4.520`) and budget sum `4.4187` (not `6.5864`); still far below thresholds.
- report's certified `Ω_1l` interval `[2.0664941509415617423521, …523]` agrees with my `2.066494150942`; report's FVC-vs-X distinction, factor-7 withdrawal, and report's F1-F7 errata are outside R7's computation but are consistent with the report survey and are not contradicted here (`QUOTE`/audited).
- Nuance on report §5 flag 1 wording "load-bearing for its claimed lift window": report's **harmonic** lift/un-lift window (`β≤0.462/1.849`) uses the erroneous cell, so those numbers must be repaired; the actual `β_c` bounds come from the independent variational construction and remain valid. Label as clarification, not conflict.

---

## 5. External survey integration (report verified findings)

- Baseline: Clay Mathematics Institute Yang-Mills page fetched 2026-12-23 states **Unsolved**; KITP 3rd/4th statements validate existence formalizations without uniqueness/mass gap; Shoal `shoal/yang-mills-mass-gap` (issues #8, #11) reports OpenAI `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; **cite only, do not copy**) as existence-only, SU(2), one observable/subsequence, no mass gap; free-field control in `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) shows public existence statement alone is not YM-specific.
- One-box/purity/bootstrap comparators (all conditional/adjacent, **not** 4D Wilson proofs): OpenAI Haldane gap (Sep 24, 2026), Grover arXiv:2611.07400, rStation #4 `1/69`/`1/450`, Smith Zenodo 24094979 `2/137`, Maloney Zenodo 24628312 `1/48`, George Zenodo 23227070 `1/4096`, da Silva Jr Zenodo 25508176 `0.058` (MIT), Agience/Sessford v0.4.3, arhancanli/yang-mills-mass-gap (WIP, no licence, cite only) `0.058`/`1/46` small box `2×4³ b≤0.91`, Francescato Hexagon `2612.00919v3`/`2612.03348v2` (3D SU(2), CC-BY-4.0).
- Strong-coupling/LSI frontier: Osterwalder-Seiler; Shen-Zhu-Zhu CMP 2023; rStation #2 `β_W<1/8`, #11 `β_W<9/56≈0.161` (4D SU(2), fixed spacing, AI-generated, cite only); Piazza-Shen arXiv:2610.35286 2D all-β; Nissim arXiv:2510.22788 't Hooft; Misumi arXiv:2612.00849 R²×T² twisted flux; Adhikari-Cao; Shen arXiv:2611.39042. None reaches the `β_eff=O(1)` principal crossover or supplies an actual-Wilson holonomy potential `V_eff^(s)`.
- **Bearing on R7:** none of the external material produces a 4D Wilson holonomy potential, flux gap, or gap proof; and none bears on the finite-dimensional constant-mode `H_cl` or `V_nz` comparison. The report warnings are adopted: do not conflate finite-box/constant-mode/3D/2D results with 4D Wilson mass gap, and treat unlicensed/unrefereed claims as `CLAIMED`/NO-BEARING. All credit lines above and in `[internal archive]` are retained.

---

## 6. Statement fidelity, residual OPEN items, files

**OPEN / caveats.**
- Actual 4D SU(2) Wilson `V_eff^(s)`, `(B°)`, `(B_tun)`, `E`, `FVC`, principal continuous spectrum: **OPEN** (no change).
- Off-commuting extension of `V_nz` in the 9D constant-mode space: choice-dependent; only the period-`π` Voronoi oscillation `3.374904` is intrinsic; compact-support cutoff with `V_nz` at `β=1` is `PROOF SKETCH WITH GAPS`.
- Compact-quotient cutoff/certificate: local-chart `β≥0.21` (`PROVED` flat chart); compact-domain `β≥0.25` (`QUOTE` report; not re-certified here).
- K=23 high-degree results are single-point `NUMERICAL`, not included in the exact rational certificates (which cover K=11 and K=16, inside the requested K=10-20 range).
- earlier working reports reports' private/public propagation: flag `2√3π→√3π`, free-rotor `θ=c→θ=δ`, glueball ratio, and the present exact Ritz K=11/16 certificates to the integrator; do not edit the public repository here.

**Files in `[internal archive]`:**
- `REPORT.md` (this verdict card).
- `v_nz_check.py` → `v_nz_check.log`: independent theta/free-rotor/Ewald/`U_1l`/`V_nz` chart-check (pure stdlib, ~6.5 s).
- `ritz_exact.py`, `ritz_run.py` → `verify.log`, `optimize.log`: exact Wishart/eigenvalue moment engine; report replication; optimized `a` tables for K=4/7/11/16.
- `certify.py` → `certify.log`: exact rational `S,H`, exact inertia bisection, rigorous rational `exp` intervals; K=11/K=16 certificates.
- `thresholds.py` → `thresholds.log`: optimized `β_c(K)` and `V_nz` allowance crossings.
- `checks_independent.py` → `ci.out` (`checks_independent.log`); `test_d6.py`/`test_d6.log` (K=23 bonus); `test_rational_a.py`/`test_rational_a.log`; `bench_frac.py`/`bench.log`.

**Reproduction:**
```sh
cd [redacted]/yang-mills/[internal archive]
python3 v_nz_check.py > v_nz_check.log
python3 ritz_run.py verify > verify.log
python3 ritz_run.py optimize > optimize.log
python3 certify.py > certify.log
python3 thresholds.py > thresholds.log
python3 checks_independent.py > ci.out
```

**Public submission.** To be submitted through `the release process/submit_public.py --wave report --slot report` (private inbox only; never edit `the public repository`); submission status recorded here after call.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
