# earlier report - Campaign C18 Red-Team 1 (X1): Adversarial Audit of the C18-L4 O4c/L10/CFN Scalar Chain and C18-L1 Harvested Openings

**Slot:** earlier report · Campaign C18 · Role Adversarial/Red-Team 1 (X1). **Date:** 2026-12-24.

## Integrator card

- **Ledger item moved:** **C18-L4** (primary) - Exploit O4c/L10/CFN scalar reductions (earlier report/261/268/273/276/277/289/455) toward the constructive chain; and **C18-L1** (secondary harvest/consumer-fidelity audit). Proposed status change: C18-L4 adversarial audit complete with **3 line-locked errata/clarifications** (one substantive estimator erratum in earlier report Theorem 3, two precision/boundary errata); core algebra and minimal residual survive. Actual-Wilson inputs remain `OPEN`.
- **Opening exploited:** earlier report/261/268/273/276/277/289/455 scalar reductions and their earlier working reports exploitation claims (earlier report M=20 moving-CFN package, earlier report X1 audit, earlier report consumer DAG, earlier report patch claim, earlier report/356/359 claim scope), plus harvested C18-L1 constants (1027/1028 phase boundary, K=210/238 Ritz ratios, `BP_loc` inheritance).
- **Exact claims / labels:**
  1. **ERRATUM E1 (`PROVED`, exact rational counterexample):** earlier report Theorem 3 defines the observable estimator with a stray `A_L`: `\tilde B_N := A_L(u_0−u_N−N A_L)/Σ_N`. The recursion only gives `u_0−u_N−N A_L = Σ_{j<N}(c_j(δ_j)/u_j+r_j)`, so `\tilde B_N = A_L B_eff + A_L[Σ(c_j−B_eff)/u_j+R_N]/Σ_N`, not `B_eff+...` as printed in its line-107 identity. With `c_j≡B_eff`, `R_N=0`, the printed estimator equals `A_L B_eff` (exact test: `A_L=1/2,B_eff=1/2` gives `1/4`, error `−1/4`) while the printed error formula gives `0`. Correction: remove the prefactor, `\tilde B_N := (u_0−u_N−N A_L)/Σ_N`, with `|\tilde B_N−B_eff| ≤ (C_avg/U_*+C_r C_h^{(20)})/Σ_N`; the stated detection-depth formula `\ln N ≳ A_L(C_avg/U_*+C_r C_h)/Δ` and budgets are unchanged. This repeats the earlier report/earlier report stray-`A_L` defect in the observable form; the earlier report planned erratum patch is confirmed necessary.
  2. **ERRATUM / PRECISION E2 (`PROVED` constant clarification, no theorem failure):** earlier report Theorem 4(2) attributes `(C_const)` with `M_0=1/2` to the stationary saturated Gaussian model. For stationary `c_k=c_2`, `b_k:=c_k(0)=c_2(R_*^G)=B_L` for every `k`, hence `Σ_{j<N}(b_j−B_L)≡0` and the exact constant is `M_0=0`; the displayed sum `−(1/2)(1−2^{−N})` is the partial sum of the **orbit** sequence `c_{2,k}−B_L=−2^{−(k+2)}`, not of `b_k`. `M_0=1/2` is valid as a non-sharp upper bound but should not be quoted as the model's `(C_const)` constant.
  3. **ERRATUM E3 (`PROVED`, boundary):** earlier report Theorem 2(3) states the sparse-spike blocks are disjoint via `N_k−L_k≥N_{k−1}` with `N_k=2^{2^k}`, `L_k=⌊N_k/k²⌋`. At `k=1`, `N_1=4`, `L_1=4`, start `0<2=N_0` (or undefined `N_0` if indexed from 1), so the displayed inequality fails at the boundary. The defined blocks `k≥1` are nevertheless pairwise disjoint (`[0,4)`, `[12,16)`, `[228,256)`, ...), the inequality holds for every `k≥2`, heights `1/k→0`, exact density at `N_6` is `<0.01`, and the divergence lower bound `>6.79` survives. Repair: state the inequality for `k≥2` and note block 1 starts at `0`.
  4. **SURVIVAL (`PROVED` algebra / `NUMERICAL` exact intervals):** independently verified periodic moving-CFN coboundary, row-sum coefficient `15`, Wick counts `23/463/271`, `p0=24`, composition count `5430` with true `max(E−j)=−1`, `C_v^{(32)}−C_v^{(20)}=4(2^{32}−2^{20})(C_r+4C_θ)`, `q=1` harmonic frontier limit `c/A`, `C_h` budgets (`C_h^{(20)}(10^{20})≈1.00779×10^{14}`, `C_h^{(32)}≈1.97274×10^{34}`, `log10 N≈4.17×10^{15}`), and C18-L1 constants `1027<q<1028`, `D(1027)>2/137>D(1028)`, `15ln2`, `15ln(3/2)`, K=210/238 ratios and Ω thresholds.
  5. **C18-L1 scope audit (`PROVED` audit):** no overclaim found in earlier report/earlier report/earlier report claims: actual Wilson `(O4c)/(LOC2*)`, `(SI+)`, `B_eff≤B_L/=B_L`, transient, `E`, `(I1)/(I2)`, mass gap remain `OPEN`; earlier report's DAG conclusion (11 actual-Wilson targets all `OPEN`) is consistent. Consumer hazard retained: earlier report still quotes the refuted `BP_loc 15/16` lineage (`earlier report` counterexample, dossier E-C18-05); earlier report contract must consume corrected `m²` ceiling and not the stale `15/16`.
- **Constants:** `c_G=11/(3π²)=0.3715110066885718…`, `c_*=17/(3π⁴)=0.0581738994432112…`, `γ_2=51/121`, `A_L(13)≈0.952906917895741`, `B_L(13)≈0.149213105997897`, `B_L/A_L=17/(11π²)`, `C_avg=3C_a+2C_θ/A_L`, `C_v^{(20)}=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^{20}(C_r+4C_θ)]`, `h_min=1467`, `q=1/(e^{2/2055}−1)≈1027.0000811`, `684.827802>680.315562>671.583488`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** An adversarial audit of the O4c→L10→moving-CFN scalar-reduction chain finds a repeated misplaced `A_L` in the observable finite-depth estimator identity plus two precision/boundary errata, and independently confirms the surviving algebra, constants, and actual-Wilson `OPEN` scope with pure-stdlib checks.
- **Opening → result → ledger change:** O4c/L10/CFN scalar reductions (earlier report/268/273/276/277/289/455; earlier report/352) → three line-locked errata/clarifications + survival certificate → C18-L4 adversarial status `ERRATA + CORE SURVIVES`, actual-Wilson residuals `OPEN`; C18-L1 harvest claims survive scope audit.

---

## 1. Audit map: opening → result → ledger change

| Ledger item | Opening audited | Result | Label | Ledger change |
|---|---|---|---|---|
| C18-L4 | earlier report Theorem 3 observable estimator (`\tilde B_N` with `A_L`) | Printed definition/identity wrong by base term `A_L B_eff`; exact rational counterexample; corrected estimator and bound given | `ERRATUM` (`PROVED`) | E1 line-locked; earlier report patch confirmed |
| C18-L4 | earlier report Theorem 4(2) saturated Gaussian `(C_const)` constant | Stationary `b_k=B_L` gives exact `M_0=0`; displayed sums are orbit `c_{2,k}` sums; `1/2` valid but non-sharp | `ERRATUM/CLARIFICATION` (`PROVED`) | E2 line-locked; constant corrected |
| C18-L4 | earlier report Theorem 2(3) sparse-spike blocks | `N_k−L_k≥N_{k−1}` fails at `k=1`; disjointness and divergence survive | `ERRATUM` (`PROVED`, boundary) | E3 line-locked; statement repaired |
| C18-L4 | Moving-CFN Theorem 1 algebra, Wick/row-sum counts, `C_v` transfer, frontier, `C_h` budgets | All reproduced from definitions | `PROVED` / `NUMERICAL` | Survival confirmed |
| C18-L1 | Harvested C18 constants and scope claims from earlier earlier working reports claims | `1027/1028`, separator witnesses, K=210/238 ratios verified; all actual-Wilson nodes `OPEN`; stale `15/16` hazard flagged | `PROVED` audit | Harvest survives; one consumer warning |

No circularity was found in the audited chain: the O4c/LOC2 row-sum inputs bound one-step coefficients and the remainder exponent; the moving-CFN/scalar theorems are abstract difference-equation results independent of any Wilson-specific value `B_eff`; the independent roots `E`, `(I1)/(I2)`, UV transfer, mass gap are untouched.

## 2. Erratum E1: stray `A_L` in earlier report Theorem 3 observable estimator (`PROVED`)

earlier report §3 (`REPORT.md` lines 101-112) defines
```
Σ_N := Σ_{j=0}^{N−1} 1/u_j,    \tilde B_N := A_L (u_0 − u_N − N A_L)/Σ_N
```
and claims at line 107
```
\tilde B_N − B_eff = A_L [ Σ_{j<N}(c_j(δ_j)−B_eff)/u_j + R_N ] / Σ_N.
```
But Theorem 1's recursion is `u_j−u_{j+1}=A_L+c_j(δ_j)/u_j+r_j`; telescoping gives
```
u_0−u_N−N A_L = Σ_{j<N}(c_j(δ_j)/u_j+r_j),
\tilde B_N = A_L B_eff + A_L[Σ_{j<N}(c_j(δ_j)−B_eff)/u_j+R_N]/Σ_N.
```
The printed identity omits the base term `A_L B_eff`. **Exact counterexample:** `A_L=1/2`, `B_eff=1/2`, `N=3`, `u_0=20`, `u_{j+1}=u_j−A_L−B_eff/u_j`, `r_j=0`. Then `c_j≡B_eff`, `C_a=C_θ=C_r=0`, so the printed RHS bound is `0`, yet `\tilde B_N=A_L B_eff=1/4` and `\tilde B_N−B_eff=−1/4` (checked exactly in `checks.py` S1). **Correction:** remove the prefactor:
```
\tilde B_N := (u_0−u_N−N A_L)/Σ_N,
\tilde B_N−B_eff = [Σ_{j<N}(c_j(δ_j)−B_eff)/u_j+R_N]/Σ_N,
|\tilde B_N−B_eff| ≤ (C_avg/U_*+C_r C_h^{(20)})/Σ_N.
```
The detection-depth consequence `\ln N ≥ A_L(C_avg/U_*+C_r C_h^{(20)})/Δ+O_h(1)` is unchanged because `Σ_N=(1/A_L)\ln N+O_h(1)`. The same stray `A_L` was already logged for the unobservable earlier report estimator by earlier report E1; earlier report's observable rewrite inherited it in both definition and error identity. earlier report's claimed erratum patch is therefore necessary and correctly targeted. Scope: exact algebra/model class; no actual-Wilson value is involved.

## 3. Erratum / clarification E2: saturated Gaussian `(C_const)` constant (`PROVED`)

earlier report §4(2) (line 131) writes of the stationary saturated Gaussian model `c_2(R)=θ+R/4+1/20`, `θ=B_L−3/10`, `R_*=1`, `F(δ)=δ/2`, `R_0=0`: it "has fixed `c_2`, `B_eff=B_L`, `c_{2,k}=B_L−2^{−(k+2)}`, bounded partial sums `Σ_{k<N}(c_{2,k}−B_L)=−(1/2)(1−2^{−N})`, T2 window, and `(C_const)` with `B=B_L,M_0=1/2`."

In `(C_const)` the sequence is `b_k:=c_k(0)`, not the orbit value `c_{2,k}=c_k(δ_k)`. For a stationary `c_k=c_2` with `δ=0` at `R=R_*^G=1`, `b_k=c_2(1)=θ+1/4+1/20=B_L` for every `k`. Hence `Σ_{j<N}(b_j−B_L)≡0`, so the exact `(C_const)` constant is `M_0=0`. The displayed partial sum `−(1/2)(1−2^{−N})` is `Σ_{k<N}(c_{2,k}−B_L)` along the orbit `δ_k=−2^{−k}` (`c_{2,k}=B_L+δ_k/4=B_L−2^{−(k+2)}`), a different sequence. `M_0=1/2` is a valid (non-sharp) upper bound, so Theorem 4(2) survives as stated with `≤1/2`, but the sharp constant and attribution must be corrected to `M_0=0` for `b_k`; checks S2 verify both sums exactly.

## 4. Erratum E3: sparse-spike boundary inequality (`PROVED`, boundary)

earlier report Theorem 2(3) (lines 85-89) sets `N_k=2^{2^k}`, `L_k=⌊N_k/k²⌋`, spikes `ε_j=1/k` on `[N_k−L_k,N_k)`, and states `N_k−L_k≥N_{k−1}` for disjointness. At `k=1`: `N_1=4`, `L_1=4`, `N_1−L_1=0<N_0=2` (and `L_0` is undefined). So the displayed inequality is false at `k=1`. The defined blocks for `k≥1` are still pairwise disjoint: block 1 is `[0,4)`, block 2 is `[12,16)` (`12≥N_1=4`), and for every `k≥2`, `N_k−L_k≥N_k(1−1/k²)≥N_{k−1}`. Heights `1/k→0`, exact mass density at `N_6` is `0.00463<0.01`, and the lower bound `T_{N_6}^h(ε)≥(1/6)\ln(1+L_6)>6.79` at `A=h=1` survives. Repair: state the inequality for `k≥2`; start block 1 at `0` by definition.

## 5. Survival audit (`PROVED` / `NUMERICAL`)

`python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files) gives **PASS=84 FAIL=0 TOTAL=84** (`checks.log`).

- **S0 constants:** Machin π and atanh `ln3/ln13` enclosures; `c_G∈[0.3715110066885718,0.3715110066885719)`, `c_*∈[0.0581738994432112,0.0581738994432113)`, `A_L(3),B_L(3),A_L(13),B_L(13)`, `γ_2=51/121`, `c_G²γ_2=c_*`, `B_L/A_L=17/(11π²)`.
- **S4 moving-CFN algebra:** exact F(δ)=δ/2 period-2 rational test reproduces `a_{k+1}(Fδ)−a_k(δ)=c_k(δ)−B` and `a_k^*(0)=0`; Wick channels `qC:1,rCC:3,aaC:1,avCC:3,vvCCC:15` total `23`, monomials `4+27+9+48+375=463`, Wick-weighted `4+27+½·9+48+½·375=271`, coefficient sum `1+3+½+3+15/2=15`, `p0=24` (`C(16,6)^4>41^6`); all `5430` compositions `j≥6,k≤6` satisfy `E≤j` with true maximum `−1`; `C_v^{(32)}−C_v^{(20)}=4(2^{32}−2^{20})(C_r+4C_θ)>0`; numerical q=1 harmonic convolution is `0.58685` at `N=2×10^5` and decreases from `0.59912` at `N=5×10^4` toward `c/A=0.5` with the expected slow `1/ln N` approach (consistent with the corrected factor).
- **S5 C18-L1 constants:** `1027<q=1/(e^{2/2055}−1)<1028` (80-digit Decimal), `D(1027)>2/137` margin `>1e-9`, `D(1028)<2/137` margin `>1e-5`, separator witnesses `15ln2`, `15ln(3/2)>2/137`, K=210 hierarchy `680.315562>671.583488>574.883`, K=238 `684.827802>680.315562`, `ln684.827802>6.528`, `ln680.315562>6.5225`, `6.528>6.5225>6.3116>3.374904`.
- **S6 C_h budgets:** at `h=10^{20}`, `C_h^{(20)}≈1.00779×10^{14}`, `C_h^{(32)}≈1.97274×10^{34}`, `C_h^{(32)}/C_h^{(20)}≈1.957×10^{20}` (`C_h^{(20)}/C_h^{(32)}≈5.1×10^{-21}`), `log10 N(M=20,Δ=0.01)≈4.17×10^{15}`; at `h=10^{50}`, `C_h^{(20)}≈5.03×10^{-9}` and budget `41.3842`. Boundary stress: fixed mismatch `1/2` exceeds `C_θ/u` at `u=10^4,10^6` for `C_θ=100`, confirming the uniform-in-`u` quantifier is load-bearing.

## 6. C18-L1 harvest / consumer-fidelity audit

- earlier report consumer DAG conclusion (`60` nodes/`109` edges; `11` actual-Wilson targets `AW-E, AW-Existence, AW-MassGap, AW-E1, AW-Btun, AW-H2, AW-BPloc, AW-M2, AW-Wcoh, AW-H1, AW-alphaD` all `OPEN`; no accepted non-Wilson result closes any) is consistent with the reviewed reports. All earlier report/earlier report claims are explicitly `PROVED-CONDITIONAL` or `COUNTEREXAMPLE` model-class; none claims unconditional actual Wilson `(O4c)`, `(SI+)`, `B_eff`, `E`, or mass gap.
- **Consumer warning (stale inheritance):** earlier report still quotes `earlier report ... m=1/2: 15/16` and the abstract separator `E+FVC+(H1)+RP+BP_loc(15/16) ⇏ (H2)_diag` in its accepted-results table, although earlier report refutes the `BP_loc(1−m^4)/15/16` proof (`1/10>1/16`; corrected per-mode ceiling `m²`) and report dossier records E-C18-05. earlier report/356/359 consumers must cite the corrected `m²` ceiling and the earlier report counterexample, not `15/16` as a live theorem.

## 7. Residual OPEN items and scope

Actual 4D SU(2) Wilson remains `OPEN` for every load-bearing node: `(O4c)/(LOC2*)` named readings and uniform-in-`R` ball, one-step autonomy/`(SI+)` or bounded forcing, `(C_const)` for actual `b_k`, `B_eff≤B_L`/`=B_L`, transient-orbit constancy for literal `(E1)`, independent `E`, `(I1)/(I2)`, UV transfer, mass gap, Clay. No result here is a top-tier/a candidate result or actual-Wilson proof.

## 8. Reproduction and credits

From `the working archive report/`:
```
python3 checks.py > checks.log
```
Pure Python 3 stdlib (`fractions`, `math`, `itertools`, `decimal`, `sys`), deterministic, no file reads/network; expected final line `SUMMARY PASS=... FAIL=0 TOTAL=...`. Internal seeds earlier report/261/268/273/276/277/289/455 and earlier report/352/355/141/081 read as data; external credits unchanged (Smith Zenodo 24094979 CC-BY-4.0 conditional; Balaban 1982/1984-88; an external public claim yang-mills-group/YM pin `319ecd5…` Apache-2.0 existence only; Alpöge-Sussman cite-only; Shoal #8/#11 verification only; no unlicensed material copied).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
