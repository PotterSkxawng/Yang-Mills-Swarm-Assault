# report REPORT - E3 Exploit-Computation, Opening 38: Wall bridges SC-W/FT-W and separators

**Slot:** report (Opening 38, E3 Exploit-Computation) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; audit findings marked `AUDIT`.

**Status:** all computations completed and passed. No actual finite-β 4D SU(2) Wilson input is closed or refuted; Clay mass gap **OPEN**.

---

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson:** `SC-W` (`E/FVC ⇒ (H2)/BP_loc`) and `FT-W` (`(H2)+BP_loc ⇒ E/FVC`) remain **OPEN**. Nothing here closes or refutes an actual-Wilson bridge (`QUOTE` report/282/284/286/287/288/289; no new external estimate in report).
2. **Literal `FT-W` is false; new fully rational counterexamples (`COUNTEREXAMPLE`, `PROVED` finite positive transfer spectra).** With rational transfer spectrum `{1,1/2}`, excitation in a nonzero flux sector (`z_i≡0`), `ℓ0=2,t*=1,Θ=1/2`: full gap `Δ=ln2≥m`, `θ(t*)=1/2≤Θ` (and `θ(ℓ0)=1/4`), yet `D=15ln(25/17)=5.784937…≫2/137`. Seven flux states at `1/2`, `Θ=0`, give `D=15ln(121/23)=24.904445…`; `m=1` with `z≡0` also refutes the zero-flux-gap reading. All rational-log certificates in `checks.py §1`.
3. **Sharp trace thresholds and a genuinely undecided band (`PROVED` finite/interval).** Let `f(θ)=2ln(1+θ)−ln(1+θ²)` (strictly increasing on `[0,1]`).
   - Necessary per-torus thresholds `t_i=f^{-1}(2/(137w_i))` re-certified: `t_0=0.00091324251713…`, `t_1=0.00182815764194…`, `t_2=0.00366303648934…`, `t_3=0.00735320719635…` (agree report).
   - Sufficient uniform envelope threshold `η_*=e^{1/2055}−1=0.000486736422615…` (`30ln(1+η_*)=2/137`); sharp uniform necessary threshold `t_*=f^{-1}(2/2055)=0.000486854994185…`. `η_*<t_*`, ratio `t_*/η_*=1.000243605…`.
   - **Band family:** at the single rational trace `θ=0.0004868∈(η_*,t_*)`, a single mode gives `D=15f(θ)=0.0145968919…<2/137` (`E` passes), while `M=4868` equal modes at eigenvalue `10^{-7}` give `D=0.0146004458…>2/137` (`E` fails). Trace alone in `(η_*,t_*)` does not decide `E`; spectral shape/multiplicity does.
4. **Exact multiplicity-gap budget (`PROVED` interval arithmetic).** For `M` equal excitations of energy gap on four identical tori, put `t=θ(S)=M e^{-x}`, `θ(2S)=t²/M`. Then `D_M(t)=30ln(1+t)−15ln(1+t²/M)`, strictly increasing on `(0,1]`, with unique root `t_M`:
   \[
   \eta_*<t_M<t_*\ (M>1),\quad t_1=t_*,\quad x_{\min}(M)=\ln(M/t_M),\quad \ln(M/t_*)<x_{\min}(M)<\ln(M/\eta_*)\ (M>1).
   \]
   Certified brackets (`checks.log §3`): `x_min(1)=7.627544232…`, `x_min(2)=8.320813223…`, `x_min(4)=9.014021292…`, `x_min(10)=9.930348551…`, `x_min(16)=10.400361312…`, `x_min(100)=12.232955559…`, `x_min(1000)=14.535542844…`. As `M→∞`, `t_M↓η_*`, `x_min(M)=ln M+ln(1/η_*)+o(1)`. The sufficient budget `x≥ln(M/η_*)` (report Lemma 3.2) is asymptotically exact and conservative by `<ln(t_*/η_*)=0.0002436` for every finite `M`.
5. **Finite-group pure-link flat-refinement separators - exact classification (`PROVED` group theory + interval arithmetic; `COUNTEREXAMPLE` constrained class).**
   - **Universal theorem:** for every nontrivial finite group `G`, `N_G=|Hom(Z^4,G)|≥6|G|k(G)−8|G|+3`, where `k(G)` is the number of conjugacy classes. If `k(G)≥3` then `N_G/|G|≥10+3/|G|>10`; if `k(G)=2` the class equation forces `G≅Z_2`, where `N_G/|G|=8`. Hence **`N_G/|G|≥8` for all nontrivial finite `G`, with equality iff `G≅Z_2`**, so the full flat-constraint defect `D=15ln(N_G/|G|)` satisfies
     \[
     D\ge 45\ln2=31.191623125\ldots>2/137 ,
     \]
     and `E` fails for every nontrivial finite `G` (not only the groups tabulated).
   - Exact `N_G` table (`checks.py §4`; brute-force commuting-4-tuple enumeration matches for order≤8): `Z_2..Z_12`, dihedral `D_6,D_8,D_10,D_12`, `S_3,S_4,A_4,A_5,Q_8,2T,Heis_3`; confirms `N_{Q8}=736`, `N_{2T}=5856`, `N_{S3}=N_{D6}=126`, `N_{A5}=5820`, `N_{Heis3}=26001`; all `D>2/137`. `Q8` has `376` conjugation orbits on `Hom(Z^4,Q8)` (16 of size 1, 360 of size 2).
   - **Restricted holonomy law (`PROVED` corollary):** for any gauge-invariant union `Ω` of conjugacy classes of `Hom(Z^4,G)`, the flat-constraint Haar refinement supported on `Ω` has `Z(S)=N_Ω|G|^{-3V-1}`, `Z(2S)=N_Ω|G|^{-48V-1}`, hence
     \[
     D_\Omega=15\ln\frac{N_\Omega}{|G|}.
     \]
     Thus `E` fails iff `N_Ω>|G|e^{2/2055}`. For `G=Z_2`: `|Ω|=1` gives `D=−10.397` (pass), `|Ω|=2` gives `D=0` (pass), `|Ω|=3` gives `D=6.082` (fail), `|Ω|=4,8,16` give `10.397,20.794,31.192` (fail). For `Q8` the smallest union of orbits with `N_Ω>8` has `N_Ω=9`, giving `D=15ln(9/8)=1.766746…>2/137`. `(H2)=(1,1,1)` and `BP_loc` persist by report Lemmas C-D (flatness/gauge-invariance/Haar refinement arguments unchanged); full `BP` and coarse `(H1)` fail.
6. **Level-uniform constants - exact-product optimisation (`PROVED` algebra/interval; `PROVED-CONDITIONAL` gap).** In the same quoted Gram closure (`SDPI_GRAM_CLOSE` Prop. 3) with `u=C_A^0=1+a+m≥2`, replace the bound `∏(1+K/(2^j n_0))≤e^{2K/n_0}` by the exact product
   \[
   \Gamma_{\rm ex}(u)=\prod_{j\ge0}\Bigl(1+\frac{K(u)}{2^j n_0}\Bigr),\qquad K(u)=K_0+2K_1+\frac{4uK_1}{u-1-a},\qquad \varpi_{\rm ex}=\frac{\min(1/2,1/u)}{\Gamma_{\rm ex}(u)}.
   \]
   Stationarity is the exact rational equation `(4u_0K_1/(u-u_0)^2)S(K(u))=1/u`, `S(K)=Σ_{j≥0}(n_0 2^j+K)^{-1}`. At the report benchmark `K_0=0,K_1=1,n_0=2,a=0`: `u_exp=5.828427`, `ϖ_exp=1.857e-4`; new exact optimum `u_ex=3.040413`, `m=u−1=2.040413`, `K=7.9604`, `logΓ_ex=4.256532`, `logϖ_ex=−5.368525`, `ϖ_ex=0.00466100`, a **25.0945×** increase in the conditional BP constant and hence in `m_*^{imp}=ϖ/(16e²ℓ)` (`PROVED` interval bracket). Other rows: `K_1=0.25,n_0=2`: `ϖ_ex=0.0777575` (1.6927×); `K_1=1,n_0=4`: `ϖ_ex=0.0238811` (3.7223×); `K_1=4,n_0=2`: `ϖ_ex=3.386e-5` (4.1378×10^7×); `K_1=1,n_0=2,a=0.5`: `ϖ_ex=0.00310733` (25.0945×). Inputs `(M1)-(M3)` remain `OPEN` for actual Wilson.
7. **Audit notes (`AUDIT`).**
   - `SDPI_GRAM_CLOSE` Prop. 3 requires `n≥max(4,2K_1)`; report's table rows at `n_0=2,K_1=4` (indeed any `K_1>2`, and `K_1=1` at `n=2<4`) lie outside the displayed hypothesis at the first dyadic step. For `K_1=1,K_0=0` the direct Gram check still closes at `n=2` (`K=10,C_B=6,β≤2,δ²≤4,margin≥4`); for `K_1=4`, `κ≤2` violates `κ<1/2`. Restrict to `n_0≥max(4,2K_1)` or prove the first step separately.
   - report's `M=1` table value `7.6275` is `ln(1/t_*)=7.627544…` (single-mode threshold), distinct from `ln(1/η_*)=ln C_opt=7.627788…` (envelope/sufficient threshold); both correct for their own objects.
8. **External scope (integrated from verified report survey; no new input).** an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), `submissions/openai-20261028/submission`: Lean-checked Wightman QFT from 4D Wilson lattice, 9,477 Lean files, **no unique infinite-volume limit and no mass gap**; KITP statements 3 (Nov 9) and 4 (Nov 25, 2026) validate statement fidelity only, "not an endorsement". Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2, mode-separated Linux rerun) and #11 (V-5, full build ~9h54m, standard axioms) closed, open verification/reading project, no proof. Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, **cite only, do not copy**): SU(2), subsequential, one renormalized Lagrangian density observable, 12,591 Lean files, no gap. `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) free-field control shows public existence statement alone is not YM-specific. Cohen "One phase or many?" (2026-11-27) Lean equivalences inside an external public claim hierarchy (one phase ↔ clustering ↔ unique heat-invariant vector ↔ character space singleton) concern existence/uniqueness vocabulary, not a gap estimate. No external estimate closes `E`, `(H1)`, `(H2)` or `P`; all remain **OPEN**.

---

## 1. Exact tables (reproduced/certified in `checks.log`)

### 1.1 Multiplicity-gap budget (`§3`; rational interval certificates)

| `M` | `t_M` root bracket (12 dp) | `x_min(M)=ln(M/t_M)` | `ln(M/η_*)` |
|---:|---|---:|---:|
| 1 | 0.000486854994 | 7.627544232 | 7.627787808 |
| 2 | 0.000486795694 | 8.320813223 | 8.3209350 |
| 3 | 0.000486775934 | 8.726318925 | 8.7264001 |
| 4 | 0.000486766055 | 9.014021292 | 9.0140822 |
| 5 | 0.000486760128 | 9.237177020 | 9.2372257 |
| 10 | 0.000486748275 | 9.930348551 | 9.9303729 |
| 16 | 0.000486743830 | 10.400361312 | 10.4003765 |
| 100 | 0.000486737608 | 12.232955559 | 12.2329580 |
| 1000 | 0.000486736541 | 14.535542844 | 14.5355431 |

### 1.2 Finite groups (`§4`; `D=15ln(N_G/|G|)`, all `>2/137`)

| `G` | `|G|` | `N_G` | `N_G/|G|` | `D` | `k(G)` |
|---|---:|---:|---:|---:|---:|
| `Z_2` | 2 | 16 | 8 | 31.191623 | 2 |
| `Z_3` | 3 | 81 | 27 | 49.437553 | 3 |
| `Z_4` | 4 | 256 | 64 | 62.383246 | 4 |
| `Z_6` | 6 | 1296 | 216 | 80.629176 | 6 |
| `D_6 ≅ S_3` | 6 | 126 | 21 | 45.667837 | 3 |
| `D_8` | 8 | 736 | 92 | 67.826829 | 5 |
| `D_10` | 10 | 700 | 70 | 63.727429 | 4 |
| `D_12` | 12 | 2016 | 168 | 76.859460 | 6 |
| `Q_8` | 8 | 736 | 92 | 67.826829 | 5 |
| `A_4` | 12 | 576 | 48 | 58.068015 | 4 |
| `2T` | 24 | 5856 | 244 | 82.457523 | 7 |
| `S_4` | 24 | 2016 | 84 | 66.462252 | 5 |
| `Heis_3` | 27 | 26001 | 963 | 103.050801 | 11 |
| `A_5` | 60 | 5820 | 97 | 68.620665 | 5 |

(`Z_5,Z_8,Z_12` also certified: ratios `125,512,1728`, `D=72.425,93.575,111.821`.) Brute-force 4-tuple counts confirm `N_G` for `Z_2…Z_8,D_6,D_8,S_3,Q_8`; `Q8` and `D8` both give `736` (isomorphic groups), while `Q8`-specific orbit count is `376`.

### 1.3 Exact-product level-uniform optimisation (`§5`; certified `log ϖ` brackets)

| parameters | `u_exp` | `ϖ_exp` | `u_ex` | `K_ex` | `logΓ_ex` | `ϖ_ex` | factor |
|---|---:|---:|---:|---:|---:|---:|---:|
| `K1=.1 n0=2` | 2 | 0.183940 | 2 | 1.0000 | 0.868877 | 0.209711 | 1.1401× |
| `K1=.125 n0=2` | 2 | 0.143252 | 2 | 1.2500 | 1.054977 | 0.174100 | 1.2153× |
| `K1=.25 n0=2` | 2.618034 | 0.045939 | 2.123579 | 2.3900 | 1.801058 | 0.077758 | 1.6927× |
| `K1=1 n0=2` | 5.828427 | 1.857e-4 | 3.040413 | 7.9604 | 4.256532 | 0.00466100 | 25.0945× |
| `K1=1 n0=4` | 3.732051 | 0.006416 | 2.541216 | 8.5954 | 2.802026 | 0.0238811 | 3.7223× |
| `K1=2 n0=4` | 5.828427 | 1.857e-4 | 3.040413 | 15.9208 | 4.256532 | 0.00466100 | 25.0945× |
| `K1=4 n0=2` | 17.944272 | 8.184e-13 | 4.204114 | 28.9936 | 8.857214 | 3.386e-5 | 4.1378e7× |
| `K1=1 n0=2 a=.5` | 8.742641 | 1.238e-4 | 4.560619 | 7.9604 | 4.256532 | 0.00310733 | 25.0945× |

All `exp`-bound values agree report Theorem 2; exact-product values are rigorously bracketed in `checks.log §5` (`PROVED` algebra/interval), conditional on `(M1)-(M3)` being open for actual Wilson.

---

## 2. Files and reproducibility

- `checks.py` - pure Python 3.9 stdlib; deterministic; `python3 checks.py` exits 0; **156 checks / 0 failures**. Sections: `§0` interval arithmetic; `§1` rational literal-FT-W counterexamples; `§2` sharp thresholds/band; `§3` multiplicity budgets; `§4` finite groups/minimality/restricted Ω; `§5` exact-product optimisation and Prop. 3 legality audit.
- `checks.log` - full captured output with every rational bracket and PASS line.
- Reproduce from `the working archive`: `/usr/bin/python3 checks.py > checks.log` (about 20 s).

## 3. Non-claims and OPEN items

- No actual finite-β 4D SU(2) Wilson statement is proved or refuted. Separators are constrained pure-link/flat-constraint measures; counterexamples are finite/abstract positive transfer spectra.
- Exact-product optimisation is a conditional constant improvement only; `(M1)-(M3)` and hence actual `SC-W` are OPEN.
- `(H1)+(H2)+BP_loc ⇒ E` remains unrefuted/OPEN; restricted-`Ω` and single-orbit controls pass `E` algebraically (`D≤0`), with `Ω={trivial}` giving negative defect (lost RP).
- External factual claims are quoted from report's verified survey and not re-fetched here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
