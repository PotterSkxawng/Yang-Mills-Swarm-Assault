# report - C13 X_avg/H2/BL testbed/reproduction suite, exact Z2-tube certificates, and pinning audit

**Slot:** report · **Campaign:** C13 (X_avg/H2/BL direct attack, pinning, low-dimensional testbeds) · **Role:** E3 Computation/Certification 3 · **Date:** 2026-12-23
**Labels:** `PROVED` (finite exact arithmetic/theorem), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` result below is a finite exact statement about a low-dimensional/model-class testbed; **no actual 4D SU(2) Wilson input is proved (all remain `OPEN`).**

---

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | Independent pure-stdlib reproduction suite: **57 PASS / 0 FAIL** across 1D Ising block-product, 2D Z2 gauge tube, seam/offset Hamming/Krawtchouk algebra, covering constants, massive Gaussian, hidden-block law, rStation threshold arithmetic, SU(2) one-plaquette moments, and cyclic-Ising ladder pinning. | `PROVED` (finite exact checks; deterministic log) |
| 2 | **New exact rational 2D Z2-gauge-tube certificates** at `Lx=4`, `u∈{1/3,2/3,3/4}` and `Lx=6`, `u=1/3`: exact kernel vectors plus exact rational LDL upper brackets certify `ε_X(u)=u^4/(1+u^4+u^8)` and `||S||=2Lx ε_X` at these six new parameter points (in addition to reproducing report's published points at `u=1/2`). | `PROVED` (finite exact) |
| 3 | Structural reduction observed in the Z2 tube: for `Lx=4,6` the top-`ε_X` eigenspace has dimension `2^{Lc}` (`Lc=Lx/2`), contains only functions of the vertical coarse holonomies `cv` (independent of horizontal holonomy `bh`), and at `Lx=4` `S_sym` is radial on the `cv` hypercube with entries depending only on `d_H(cv,cv')`; the `λ`-kernel vector is `bh`-independent and weight-shell-dependent. | `PROVED` finite observation (`Lx=4,6`); all-`Lx` proof `OPEN` |
| 4 | **Discrepancy/errata audit (seam Krawtchouk):** report's displayed tuple `(-364,-150,20,-1)` is the unnormalised `C(4,r)`-scaled Krawtchouk transform; the actual Hamming-scheme eigenvalues of the seam overlap matrix are `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)` and weighted trace `1040` (confirming report's correction). Row sum `1535`, `T_full=64n'^3-216n'^2+248n'-97`, and raw-union `2145` distinction reproduce. | `PROVED` / `ERRATUM` clarification |
| 5 | All actual 4D SU(2) Wilson targets (`(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `(H2)`, hidden-holonomy pinning, all-order seam orthogonality) remain `OPEN`; no a Clay-level result/a breakthrough claim. | `OPEN` |

---

## 1. Inputs and scope

Read (read-only, as data): `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W38.md`; report opening/final syntheses `the working archive`, `report/REPORT.md`, `report/REPORT.md`; and the C13-adjacent report reports `report..138` (fibre/coherence), `report..147` (direct X_avg), `report..155` (pinning), `report..210` (seam/offsets, H2 low-D), plus prior report/108 equations used for the ladder. External claims (rStation #2/#11 thresholds; Yi Yu certificate-format comparator) remain cited-only/unrefereed; no external code or numbers were copied. No report sibling reports for C13 had landed at computation time; report remains the comparison baseline.

The suite is `src/w38_212_suite.py` (Python 3 stdlib only: `fractions.Fraction`, exact integer/Fraction linear algebra, pure-Python Jacobi diagnostics) → `logs/suite.log` (**57 PASS / 0 FAIL**, exit 0). Tables are in `tables/`. Additional structural probe logs are `logs/z2_kernels.log`, `logs/z2_struct.log`, `logs/z2_quick.log`.

---

## 2. New exact 2D Z2 gauge-tube certificates (Opening 23 / C13 separators)

Model: 2D Z2 gauge on the `Lx × 2` torus, rational `u = tanh β = p/q`, base-link cube `n'=2`, coarse variables `(bh, cv_0,…,cv_{Lc-1})`, `Lc=Lx/2`, `2^{Lc+1}` coarse states; exact symmetric forms `S_sym, A_sym` on coarse states as in the report convention (re-implemented independently in `src/w38_212_suite.py`, `build_z2_tube`). For each `(Lx,u)`, the candidate eigenvalues `ε_X=u^4/(1+u^4+u^8)`, `λ=2Lx ε_X` are certified by (i) an exact rational nullspace check (`nullity_Q(ε A_sym - S_sym)=2^{Lc} ≥ 2`, `nullity_Q(λ D - S_sym)=1`) and (ii) exact rational LDL positivity of `(ε+δ)A_sym - S_sym` on `1^⊥` and `(λ+δ)D - S_sym` (full space), with `δ=10^{-7} max(1, value)`.

| `Lx` | `u` | `ε_X` exact | `λ=||S||` exact | `ε_X` decimal | `nul_eps` | `nul_lam` | cert |
|---:|---:|---|---|---:|---:|---:|---|
| 4 | `1/2` | `16/273` | `128/273` | 0.0586080586 | 4 | 1 | exact (reproduces report) |
| 4 | `1/3` | `81/6643` | `648/6643` | 0.0121932862 | 4 | 1 | exact NEW |
| 4 | `2/3` | `1296/8113` | `10368/8113` | 0.1597436213 | 4 | 1 | exact NEW |
| 4 | `3/4` | `20736/92833` | `165888/92833` | 0.2233688451 | 4 | 1 | exact NEW |
| 6 | `1/2` | `16/273` | `64/91` | 0.0586080586 | 8 | 1 | exact (reproduces report) |
| 6 | `1/3` | `81/6643` | `972/6643` | 0.0121932862 | 8 | 1 | exact NEW |

**Consequences (finite exact).** `||S||=2Lx ε_X` at all six rows and `ε_X` is `Lx`-independent (`Lx=4,6`), with the exact uniform normalized bound `n'ε_X = 2ε_X ≤ 2/3`, equality at `u=1`, and identity `2/3 - 2ε_X = 2(1-u^4)^2/[3(1+u^4+u^8)] ≥ 0` checked exactly at `u=1/2,1/3,2/3`. Thus this low-dimensional gauge model has **BL divergence `||S||~2Lx ε_X → ∞` at fixed `u>0`** while **normalized `(X_avg)` is `Lx`-uniform with `B=2/3`** - an exact separator in the finite-group class. All-`Lx` proof of the closed form remains `OPEN`; new exact points at `u=1/3,2/3,3/4` strengthen the conjecture beyond the three originally certified couplings.

**Structural observation (new, `PROVED` at `Lx=4,6` finite matrices).** `nullity(ε A - S)=2^{Lc}` (`4` at `Lx=4`, `8` at `Lx=6`), matching report's logged `16` at `Lx=8`; the `ε`-kernel is supported on `cv`-dependent, `bh`-independent functions. At `Lx=4`, `S_sym` depends only on `d_H(cv,cv')` with shell values `(44390400/23387, -22195200/23387, 0)` for distances `0,1,2`, independent of `bh`; the `bh`-invariant effective block of `A_sym` has shell values `(33292800/257, -16646400/257, 0)`. The simple `λ`-kernel vector at `u=1/2` is `bh`-independent with signs by Hamming weight and odd-weight magnitude ratio `289/225=(17/15)^2` (`logs/z2_kernels.log`). This gives a concrete symmetry-reduction route toward an all-`Lx` proof (`OPEN`).

---

## 3. Reproduction suite summary (57 PASS / 0 FAIL)

| Area | Exact checks (all passed) | Comparison |
|---|---|---|
| 1D Ising block-product | Symbolic SOS identity for `N_n(t)` (`n=1,2,3`); exact F-mode `qbar` at `(L,n,t)=(4,1,1/10),(4,1,1/3),(6,1,1/10),(8,1,1/10)` against `q_n(t)` and finite-`L` bound `6t^{2L}/(1-t^2)`; exact rational `p=1 (X_avg)` certificates at `L=4,n=1,t=1/10` (`lb=0.010163127624 ≤ n'ε_X ≤ 2541/250000=0.010164`, gap `8.72e-7`) and `t=1/3` (`lb=0.127048508154 ≤ 127049/1000000`, gap `4.92e-7`); exact `rank_Q(D_x)=8` at `L=4,n=1,t=1/10` (`2^{L-|T|}=8>q^2=4`). New: exact F-mode row `L=8,t=1/10` agrees with limit to `2e-16`. | Reproduces earlier working reports values and exact fractions; no discrepancy. |
| 2D Z2 tube | Six exact certificates above; `S_sym` symmetry; `2/3-2ε_X` identity; structural radiality checks. | Reproduces report published `Lx=4,6` points and extends to new `u`. |
| Seam/offset | `N_h=[65,84,99,108,108]`; row sum `1535`; actual Hamming eigenvalues `[1535,-91,-25,5,-1]`; weighted trace `1040`; `T_full(n'=2,4,6,8,10)=[47,1535,7439,20831,44783]`; raw union `(2n'-1)^4-(2n'-4)^4=[81,2145,10545,29889,64785]`. | Confirms report/198/370/376; identifies normalized-vs-actual eigenvalue display (see §4). |
| Covering | Exact `C_sec^(1)(n',d=4,ρ=1/2)=79/20, 4019/576, 730531/69632` at `n'=4,8,16`. | Reproduces report/144/196/198 constants exactly. |
| Gaussian | Massive`(m²=1/V²)` periodic Gaussian `C_sec(V=4)=4966/697`, `C_sec(V=8)=56239527991347215/4978174337955682=11.297219457051`; limit `22.5487055974` at `ρ=1/2`; hidden-block law `C_sec=2n` for `n=2,4,6,8`. | Confirms report corrected report saturation; no divergence. |
| Finite matrices/SU(2) | rStation thresholds `β=1/32→β_W=1/8`, `β=9/224→β_W=9/56`, side-2 `5/128→5/32`; exact SU(2) fundamental commutator norm `Σ_a||[X,E_a]||²=2||X||²` (Frobenius); 4×4 corner-circulant trace identity at exact rational `(c,s,ρ)`; one-plaquette `I_1(1)/I_0(1)=0.446389965897`. | Exact finite pieces reproduce; external claims remain `CLAIMED`/cite-only. |
| Pinning ladder | Exact brute-force sector ratio `Z2/Z0=2m(m-1)/[p_h²(q_c+q_c^{-1})²]` at four `(M,p_h,q_c)` points; `J_h=0` conditional-independence checks `91/200=0.455≤0.5` (`M=4,n'=2`), `7381/11625=0.63492473≤2/3` (`M=6,n'=4`), and non-CI violation `238469/458875=0.51968183>0.5` (`M=4,p_h=2,q_c=2`); exact staggered/linear table at `M=8,n'=4` matches report fractions exactly (e.g. `ph=1/4,qc=2` staggered `4092223570043/2371037393875`, `ph=4,qc=2` staggered `53547013/138972875`); Dobrushin threshold `2tanh(2ln3/4)=1`, `J=1` row sum `1.928055160152`. | Reproduces report exact rational facts; no discrepancy. |

---

## 4. Discrepancies and inherited-constant audit

1. **Seam Krawtchouk normalisation (report vs report/370).** For `N_h=(65,84,99,108,108)`, the symmetric Hamming-scheme matrix has actual eigenvalues `λ_r=Σ_h N_h K_h(r)` (equivalently `C(4,r)^{-1}Σ_h C(4,h)N_h K_r(h)`) equal to `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)` and trace `1535+4(-91)+6(-25)+4(5)-1=1040`. The tuple `(-364,-150,20,-1)` printed in report §1.1 is `C(4,r)λ_r` (raw normalised Krawtchouk transform). Row sum `1535`, polynomial `T_full=64n'^3-216n'^2+248n'-97`, and raw-union `2145` are correct. This is a display/normalisation erratum, not a change to any bound; report's correction is confirmed.
2. **Z2 tube normalisation/scope.** report's `ε_X` formula, `Lx`-independence, and `B=2/3` normalized `(X_avg)` bound reproduce. The all-even-`Lx` closed form remains `OPEN`; our six new exact parameter points and `nullity=2^{Lc}` structural observation refine it. No conflict with report.
3. **report vs report parameter conventions.** Our exact 1D Ising certificates use rational `t=tanhβ` directly (`t=1/10,1/3`), not `β=0.1,0.3`; matches report's convention warning. No cross-`t` comparison is made.
4. **report massive Gaussian `V=8` fraction** is reproduced exactly; the earlier decimal-only disagreement was only display rounding. report exact ladder fractions and report's conditional-independence table are reproduced exactly.

---

## 5. Status and scope (no overclaim)

- **Proved here (finite/model-class):** the exact finite-matrix identities and rational certificates in §§2-3; the `1D Ising` and `2D Z2 tube` separators are genuine low-dimensional exact testbeds, **not** actual 4D Wilson results.
- **Open:** actual 4D SU(2) Wilson `(LD)` (all layers), `(SC)` (coarse Gibbs), `p=1 (X_avg)`, `(BL)`, `(H2)_diag`, hidden-holonomy pinning, and all-order seam/common-mode estimates; all-`Lx` Z2 tube closed-form proof; uniform-in-`L` 1D Ising `ε_X` proof. Clay Yang-Mills mass gap remains `OPEN`; no a Clay-level result/a candidate result candidate.

---

## 6. Files and reproducibility

All files under `the working archive`; run from that directory:

```sh
python3 -u src/w38_212_suite.py > logs/suite.log 2>&1
```

- `src/w38_212_suite.py` - complete pure-stdlib suite (sections A-H; 57 PASS / 0 FAIL).
- `logs/suite.log` - deterministic run log (`SUMMARY PASS=57 FAIL=0`, exit 0; ~126 s under shared load).
- `logs/z2_kernels.log`, `logs/z2_struct.log`, `logs/z2_quick.log` - structural exact kernels, `Lx=4` form structure, and float cross-check of new `u` points.
- `tables/z2_tube_certificates.csv`, `tables/reproduction_constants.txt`, `tables/pinning_ladder_exact.csv` - exact tables.

**Credits / external sources.** Internal prior work: report/376/360 syntheses and report/153/196/198/207 reports (read-only comparison targets). External: report survey and its verified external list; rStation #2/#11 (AI-generated, unrefereed, no explicit licence → cite only, no files copied); Yi Yu Zenodo 25530047 (no licence → cite only, certificate-format comparison only); Shoal/an external public claim October package/KITP/Clay references are context only and supply no mathematical input here. No licensed external material was copied; all suite code is original stdlib Python.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
