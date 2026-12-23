# Gauge compression, physical torons, and gauge-invariant 1D/2D/3D testbeds (report)

**Scope:** Opening 26 exploit-computation: exact gauge-invariant `A'` compression, full-space versus invariant H2, physical low-K covariance, toron sectors, and exact 1D/2D/3D gauge-invariant testbeds. Pure Python 3 stdlib checks, exact rational arithmetic and finite GF(2) enumerations are in the private slot package accompanying this report.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` for external text. All finite models with `M=2,L=1` are sub-legal toys and are never promoted to actual 4D SU(2) Wilson theorems.

---

## 0. Verdict

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** No breakthrough result, no actual-Wilson proof or counterexample for `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, toron dynamics, or the mass gap. All results here are exact finite-toy/testbed algebra, exact finite-group/GF(2) enumeration, exact Gaussian-rational identities, or 1D/2D/3D testbed results.
2. **Exact compression confirmed; full-space vs invariant H2 sharpened by a universal floor theorem (`PROVED`).** Gauge averages commute with all H2/BL/X_avg operators, so H2 on the gauge-invariant space `A'` is exact. On `A'^⊥`, `P=I`, `Q=T_c=0`, hence full-space H2 is exactly `gi H2 ∧ C_A ≥ 1/λ_min^⊥`.
   - **Theorem (universal pure-sector floor):** for every gauge-invariant measure, every compact gauge group, every dimension `d`, every finite torus and cube side `n'`, any mean-zero function of a single fine link lies in `A'^⊥` and has `L'` Rayleigh quotient `≤ 1`. Hence `λ_min^⊥ ≤ 1` and every full-space H2 constant satisfies `C_A ≥ 1`.
   - **Product Haar (`β=0`) equality:** `λ_min^⊥ = 1` exactly for every compact group/`d`/`n'`; `L'` is diagonal in link-character supports with eigenvalue `|∪ C(e)|/n'^d ≥ 1`. Full-space frontier = gi frontier ∩ `{C_A ≥ 1}`.
   - Exact toy counterexample: 2D Z2 `2×2 → 1×1`, `n'=1`, `m=0`: gi `C_A^min = 1/2`, full-space `C_A^min = 1`; `C_B^min = 1/2` on both. The earlier claim that restriction to `A'` is equivalent to full-space H2 with unchanged frontier is `COUNTEREXAMPLE`.
3. **New exact 1D theorem (`PROVED`).** For every compact `G`, any coupling, `M=2L`, `1≤n'≤M`, `1≤n≤L`: 1D gauge-invariant functions are class functions of the holonomy, the block map preserves holonomy, so `P=0`, `L'=(M/n')I`, `T_c=(L/n)I` on mean-zero `A'`. Therefore H2 holds iff `C_B ≥ n'/(2n)` (`C_A` unconstrained); full-space additionally needs `C_A ≥ 1`. Verified exactly for Z2 (`M=2,4,6`, 9 geometries) and nonabelian `S3` (`36` states, `3` orbits, `L'=2`, `T_c=1`, `C_B=1/2`).
4. **New exact 3D product-Haar Z2 testbed (`PROVED`, exact GF(2) enumeration).** On `2×2×2 → 1^3`, `n'=1`, `m=0`: cycle space dim 17 = 3 toron + 14 face directions; among `131064` non-toron cycles the minimum `L'` eigenvalue is `2`, with weight histogram `{2:21, 3:149, 4:1305, 5:7056, 6:26432, 7:50904, 8:45197}`; toron characters have eigenvalue `1+|T|`. Exact `C_A^min,gi = 1/2`, `C_B^min = 1/2`, full-space `C_A^min = 1`. Product Haar on `2^d→1^d`, `n'=1`, any `d≥2` likewise has `C_A^min,gi=1/2` (embedded 2D diagonal cycle of weight 2).
5. **2D exact rational H2 brackets (`PROVED` bracketing; centers `NUMERICAL`, independently matching prior zoology).** 2D Z2 `2×2 → 1×1`, `n'=n=1`:

| `m=tanh β` | `C_A^min,gi` float | `C_A^min,gi` exact bracket | `C_B^min(∞)` float | `C_B^min(C_A=1)` float | full `C_A^min` |
|---:|---:|---|---:|---:|---:|
| 0 | 0.5000000000 | `[39999971436/79999942873, 50001/100000]` | 0.5000000000 | 0.5000000000 | ≥1 (=1 exact) |
| 1/2 | 0.7571866541 | `[27231868764541/35964538751102, 75719/100000]` | 1.0305446623 | 1.7371331616 | ≥1 |
| 4/5 | 0.9732842316 | `[364095611370568515/374089705301573872, 97329/100000]` | 8.3484484673 | 196.1854490611 | ≥1 |

   Exact rational `LDL^T` positivity certificates give upper bounds; rationalized generalized eigenvectors give lower bounds. Exact flat-sector weight fractions: `1/8`, `81/136`, `6561/7048`; toron/holonomy sector weights are uniform `1/4` each.
6. **Physical low-K covariance in `d=2,3,4` (`PROVED` exact corner; `NUMERICAL` scaling).** Free-Maxwell Gaussian testbed: `C_f(k)=P(k)/(|s(k)|²+m²)`, `s_μ=e^{ik_μ}-1`, `P=I−ss^*/|s|²`, coarse alias covariance `C_c(K)=2^{-d}Σ_ν M(k_ν)C_f(k_ν)M(k_ν)^*`.
   - **Exact corner (`PROVED`, exact `Q(i)`, zero residual):** `C_c(K_*) = 2/(2d+m²)·(I−J/d)` for `d=1..4`, `m²=0,1,10`; co-closed compression `2/(2d+m²)I_{d−1}`. For `d=4` this gives `1/4,2/9,1/9` (matches prior work); `d=3`: `1/3,2/7,1/8`; `d=2`: `1/2,2/5,1/6`. It also confirms the direction correction `≤1/4` (`2/(2d+m²)` strictly below `1/4` for `m²>0`).
   - **Low-K scaling (`NUMERICAL`):** at `K=(2π/L,0,..)`, `λ_min(B_c^*C_cB_c)=L²/(2^{d−2}π²)+c_d+O(L^{-2})`: `d=2` `6.8284, 26.2741, 104.0869, 415.3451` at `L=8,16,32,64` (`λ/L²→1/π²`); `d=3` `3.5983, 13.3237, 52.2307, 207.8600` (`→1/(2π²)`); `d=4` `1.9430, 6.8071, 26.2611, 104.0758` (`→1/(4π²)`). Massive `m²=1` saturates (`d=4`: `0.4689→0.5020`). Gauge projection removes only longitudinal/corner modes, not physical IR transverse growth; this is a Gaussian benchmark, not a Wilson counterexample.
7. **Toron sectors, quotient definitions, external comparison.** For Z2 Wilson on `T^d`, weight depends only on plaquette image `d1(A)`; flat shifts `ker d1` preserve it and `ker d1/im d0 = H^1(T^d;Z2) = (Z2)^d` gives `2^d` equal-weight toron sectors (`PROVED`). Exact flat fractions: 2D `2×2`: `1/8, 81/136, 6561/7048` at `m=0,1/2,4/5`; 3D `2×2×2`: `1/16384`, `282429536481/601905184768 ≈0.46922`, `79766443076872509863361/80313638839062712827904 ≈0.99319`. SU(2) flat torons `Hom(π1(T^d),SU(2))/conj ≅ (U(1)^d)/Z2`, zero action, holonomy preserved by the block map (`PROVED` algebra). Distinct sector definitions:
   - toron holonomy `H^1(T^d;center)` (`2^d` Z2 sectors; continuous `(U(1)^d)/Z2` for SU(2));
   - electric flux sectors on a spatial `T^2`: `H^1(T^2;Z2)=Z2^2`, 4 sectors (the 3D SU(2) transfer-matrix gap of Francescato includes all four);
   - magnetic 't Hooft flux: `H^2(T^2;Z2)=Z2` (Misumi uses one unit flux on `R²×T²`; flux removes compact adjoint zero modes; free gap `ω0(N)=2 arcsinh sin(π/(2N))`, e.g. `N=2: 1.3169578969`, `N=4: 0.7478194016`, `N=12: 0.2603167485`, `Nω0→π`).
   External results are comparators only: Francescato, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, AI-generated, computer-certificate hypotheses): 3D SU(2) Wilson transfer gap `>0.0765` all `0≤β≤1.80`, `>0.3144` on `(0,1.425]`, `>0.544` rectangular slices (0,1.425], dyadic-window unique limit, area law; **not 4D**). Misumi arXiv:2612.00849 (**not R⁴**). No external verified result supplies 4D weak-coupling `E/H1/H2/P`, toron dynamics, or mass gap.

---

## 1. Files and reproducibility (private slot package)

Pure Python 3 stdlib, deterministic:
- `z2_2d_exact.py` → `z2_2d_results.json` (2D exact rational matrices, brackets, toron weights).
- `test_1d.py` → `z2_1d_results.json` (Z2 M=2,4,6 and S3 1D).
- `z2_cycles.py` → `z2_cycles_results.json` (exact GF(2) cycles d=1,2,3).
- `test_covariance.py` → `covariance_results.json` (exact Q(i) corner d=1..4; low-K d=2,3,4).
- `toron_weights.py` → `toron_weights_results.json` (2D/3D flat fractions).
- `external_comparators.py` → `external_comparators_results.json` (Misumi ω0 table, sector taxonomy).
- `logs/*.log` captured runs; `REPORT.md` full internal report with credits/limitations.

**Limitations/open:** 2D/3D toys use sub-legal `M=2,L=1`, `n'=1`; 3D positive-`m` H2 frontier (invariant dim `131072`) not dense-computed (`OPEN`); BL/X_avg full-space norm equality remains `OPEN` (commutation gives only `≥`); actual 4D SU(2) Wilson walls all `OPEN`.

---

## 2. Credits

Prior internal campaign compression/toron audits (report..208, report) and report external survey. External: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; OpenAI Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); T. Misumi arXiv:2612.00849; M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0); J. Piazza & H. Shen arXiv:2610.35286; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; T. Grover arXiv:2611.07400; OpenAI Haldane gap (Sept 24 2026); rStation papers (AI-generated, unrefereed, no explicit licence, cite only); Yi Yu Zenodo 25530047 (cite only); arhancanli/yang-mills-mass-gap (cite only); Smith Zenodo 24094979 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); scottnarmstrong/yang-mills-informalization (Apache-2.0); hairer/humanise-yang-mills (CC-BY-4.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
