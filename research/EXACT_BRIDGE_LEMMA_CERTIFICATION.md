# Integrator card

- **Exact claims and labels:**
  1. `PROVED-CERTIFIED` exact rational/interval computation table: 67 checks PASS, 0 FAIL in pure Python 3 standard-library arithmetic, with three corruption tests rejecting deliberately falsified claims. Every certified inequality is checked on exact rational endpoints; floating point is used only for display or for screening candidates that are then re-solved and re-verified exactly.
  2. `COUNTEREXAMPLE` (exact finite-box/toy class) for the principal-box and transfer/flux bridge lemmas listed below: GF(2) coarse spatial-link dimension obstruction (fine dimension 131072 versus coarse dimension 8; 2+1D 32 versus 4); exact floor-compatibility criterion and failure witness; Schatten-tail inference failure; strictly positive non-injective kernels; finite-time trace non-identifiability; exact thermal flux-sector switching with zero-flux dominance; exact rational erratum witness for the layered phase-selection bound; exact rational two-block sharpness witness.
  3. `PROVED-CERTIFIED` exact enumeration/robustness checks: 64 explicit fractional Fano cover vertices each feasible and rank-7 active, 127-subset cover table in 9 orbits, non-uniform gain factor 875; exact centre-sector dimensions 15,99,421,1359,3633,8470,17802,34497,62623,107745,177255,280735; exact 4-star and 8-star coherence values with Lemma L refuted at n'=10; exact CB1 boundary slack and 1027/1028 phase boundary.
  4. `ERRATUM` (precision/display): the six-decimal toron ratio `684.827802` has natural logarithm `6.529167422718...`, whereas the reported log bracket `[6.529167423,6.529167424]` corresponds to the underlying ratio `684.8278021928...` (since `exp(6.529167423) in (684.827802,684.827803)`). The bracket is valid for the hidden-digit certified lower bound, not for the literal truncated six-decimal display; quote the ratio with enough digits or round it upward.
  5. All actual four-dimensional SU(2) Wilson targets remain `OPEN`. No toy, finite-group, reduced-chart, finite-box, or conditional result below is claimed as an actual Wilson theorem.
- **Scope:** exact finite algebra and model-class computation for principal-box, toron/effective-potential, transfer and flux/twist bridge lemmas; reduced local-chart toron model; constrained pure-link layered model; finite-volume reflection-positive block class; product-Gaussian coherence testbed.
- **Constants:** `c=1/8192`; `delta` in `(0.0001220777633837710765, 0.0001220777633837710766)`; `rho0=0.432881354205626...`; `L0=0.567186745302569...`; `Phi_*(c)=2.7942523523e-5`; CB1 slack `4.4687116210274198e-8`; `beta_*=(10000/22449)^3=10^12/11313344184849`; `Omega_nz=3.374903941760...`; cW escape threshold `0.02231995...`; `s*_Z2 < 2.12259893 < s*_SU2`; `R_coh(4-star,n'=4)=1044495/16399`; `R_w(4-star,n'=4)=1044495/1572608`; BP_loc witness `1/10>1/16`.
- **Files:** `certify_c21.py`, `certify_c21.log`, `certification_table.md`, `certification_table.json`, this report.
- **One-line public summary:** Exact rational certification suite enumerating 67 checks across principal-box, toron, transfer and flux/twist bridge lemmas, with explicit finite-box and toy counterexamples, exact vertex/cover enumeration, and reproducible corruption-tested tables.
- **Opening exploited -> result -> ledger change:** prior-wave exact bridge constants, the finite-group coarse-operator obstruction, reduced-chart toron Ritz thresholds, finite-volume flux/twist sector algebra, product-Gaussian coherence formulas, the layered phase-selection erratum, and CB1 boundary arithmetic -> independent exact-arithmetic replay, explicit counterexample certificates, and one precision erratum -> principal-box/toron/transfer/flux exact-computation lane moves from `OPEN` to delivered certified sweep; exact-arithmetic companion table delivered for the bridge-lemma enumeration lane; all actual-Wilson leaves remain `OPEN`.

# Exact certification report

## 1. Method and reproducibility

`certify_c21.py` is deterministic, uses only the Python 3 standard library, and performs no file reads. Rational intervals are pairs of `fractions.Fraction`; exponentials use range-reduced Taylor series with geometric remainder bounds, logarithms use `atanh` series after power-of-two reduction, pi is bracketed by Machin's formula, and square roots by integer `isqrt`. All interval operations are outward rounded to denominator `10^45` after each step, so no certified inequality depends on floating point.

Run `python3 certify_c21.py` from the report directory. Output:

```
SUMMARY: 67 PASS, 0 FAIL
```

The script writes `certification_table.md` and `certification_table.json`. Section 7 contains three corruption tests: a falsified delta decimal, the old uncorrected 4-star numerator, and the reversed flux-sector switching inequality are all rejected.

## 2. Certified bridge-constant replay

The exact table confirms, among other rows:

- Tuned-box constants: `c=1/8192`; `delta` matches `1.220777633837710765e-4` to better than `1e-23`; `q=2^34/63^8 < c`; `rho0 > 0.4328`; `L0 > 0.5671`; `2/137 > c`; `30c=15/4096 < 2/137`; ratio `30c/(2/137)=4110/16384`; `30/2055=2/137` exactly; `8(32/63)^(19/2)<2/137` by exact squaring.
- Sharp single-cubic functional: `Phi_*(c)=2.7942523523e-5` and `Phi_*(c)<2/137`.
- CB1 boundary: `slack = 1/(4096*4097) - log(1+delta^2) = 4.4687116210274198e-8 > 0`; `15 ln(1028/1027) > 2/137 > 15 ln(1029/1028)`; `q=1/(exp(2/2055)-1)` lies strictly between 1027 and 1028 (`1027.00008110299...`).
- Exact centre-sector dimensions for cutoffs `N=1..12`: `[15,99,421,1359,3633,8470,17802,34497,62623,107745,177255,280735]`, with the `N=4` sector vector `[285,192,192,134,192,134,134,96]`.
- Rational sharpness witness: `K=(1/5)[[1,2],[2,4]]`, `D=diag(16,9)` gives residual `T-PTP=[[0,24/5],[24/5,36/5]]`, characteristic polynomial `lambda^2-(36/5)lambda-576/25`, and top eigenvalue `48/5=M a^2 b/(2a-b)` with `a=4,b=3,M=1`.

## 3. Principal-box finite-box and toy counterexamples

1. **Literal all-`L` coarse spatial-link transfer identity is false.** Exhaustive GF(2) incidence ranks on the Z2 pure-gauge spatial torus give, in 4D at `L=2,S=1`, fine `(links,rank,dimension)=(24,7,2^17=131072)` and coarse `(3,0,2^3=8)`. In 2+1D on a `2x2` fine torus the dimensions are `32` versus coarse `4`. An `8x8` coarse operator cannot carry `131072` nonzero eigenvalues counted with multiplicity, so the naive coarse spatial-link spectrum identity cannot hold for arbitrary positive actions in `d>=2`. The partition-function/fibre-OS versions are not attacked by this counterexample.
2. **Floor compatibility.** Exact enumeration over 2304 rational cases verifies `T_{LN}=L T_N` if and only if `{Ns}<1/L`. The all-`K` ray condition is `N_0 s in Z`. Witness `s=7/10, L=3, N_0=2`: `T_6=4` but `3T_2=3`. For `L=6, s=1/2, N_0=1`, `T_{6^{K+1}}=6T_{6^K}` holds for all `K>=1` although the denominator 2 is not a power of 6, refuting the naive "denominator is a power of L" reading.
3. **Schatten-tail inference fails as printed.** The exact rational sequence `r_{K,j}=1/K` for `j<=K` (and 0 otherwise) has `sum_j r_{K,j}=1` for every `K`, while for fixed `J=2` the tail is `(K-2)/K -> 1`, not 0. The repaired monotone tail bound is checked exactly for `K<=15`.
4. **Strict positivity does not imply injectivity.** The exact positive matrix `J_n/n` has row sums 1, rank one, eigenvalues 1 and 0 of multiplicity `n-1` (checked `n=2,3,5`); the analytic kernel `1+(1/2)cos(x-y)` has rank at most 3 and kills `sin(2x), cos(2x)`.
5. **Finite-time traces do not determine atom number.** Exact rational families `A` (one atom `E=log 2`) and `B` (atoms `E_j=j log 2`, `j>=2`) have identical traces at `t=1` (`1/2`) and differ at `t=2` (`1/4` versus `1/12`); `A'` with three copies of `r=1/6` matches `B` at both `t=1,2`. Also, with rational stand-in `theta0=5e-5<delta`, the infinite-atom family has `sum e^{-sE}=theta0/2` and `X=log(1+theta0/2)<c`, showing `(B_tun)`-type trace budgets are blind to atom number.
6. **Two-dimensional threshold ordering certified exactly.** At the rational separator `a=2.12259893`, exact rational interval arithmetic gives `X_Z2(a)<c` and `X_SU2(a)>c`, proving `s*_Z2 < a < s*_SU2`. The floating display gives `s*_Z2=2.122598915422`, `s*_SU2=2.122598950805`, gap about `3.5383e-8`.

## 4. Toron / effective-potential arithmetic

- Exact scaling threshold: `X_*=22449/10000`, `beta_* = 1/X_*^3 = 10^12/11313344184849`, and `X_*^3 beta_*=1` exactly. For `X=22450/10000`, `beta=8000000/90518849`.
- Cross-shape adjudication: the a=6/5, K=238 halfline `0.088391194...` is larger than `883/10000=0.0883` (and `(22457/10000)^3*(883/10000)>1`), so the a=6/5 K=238 table does not improve the a=1 K=210 threshold at `0.0883`. Certified ordering: `0.0882 < 0.08825 < 0.0883 < 0.088391194...`.
- `exp(6.528) < 684.827802`; `ln(684.827802)=6.529167422718...`; `exp(6.529167423)=684.8278021928...`. The reported log bracket matches the hidden-digit certified ratio, not the truncated six-decimal display (precision erratum above).
- `Omega_nz = sqrt(3) pi - 2.066494150942 = 3.374903941760...`; `6.543111 > 3.375 > Omega_nz`; the `cW` escape threshold `6.5225/(3 pi^4)=0.02231995...` is bracketed by exact rational pi bounds.

## 5. Flux/twist finite-volume toy and Fano cover census

1. **Genuine thermal switching with positive twists and zero-flux dominance.** Blocks `R_0=[1]`, `R_1=[2/5]`, `R_2=diag(1/4,1/4)`, `R_3=...=R_7=[1/100]` are verified exactly: `Z_2(1)=1/2 > 2/5=Z_1(1)`; for `T>=2`, `Z_1(T)>Z_2(T)` because `Z_2(T)/Z_1(T)=2(5/8)^T <= 25/32 < 1`; `sum_{e!=0} Z_e(T) <= 19/20 < 1 = Z_0(T)` for every `T>=1`, so all seven twisted ratios `r_k(T)` are strictly positive for all `T>=1`. Gap ordering is `log(5/2) < log 4`. This is an exact reflection-positive centre-graded block counterexample, not actual dynamics.
2. **Single-snapshot finite-rank interval.** For `z=1/2, d=4, T=1`, the rank-1 endpoint has gap `log 2`, the equal-rank endpoint gap `log 8`; every interior gap is attained by one atom `mu1 in [1/8,1/2]` and three equal atoms `(1/2-mu1)/3`, checked exactly at `mu1=1/4` (`rest=1/12`).
3. **Fractional Fano cover catalogue.** The four orbit families are constructed explicitly: 1 uniform vector `(1/8,...,1/8)`; 7 four-caps (`1/4` on each); 28 line-plus-point vectors (`1/4` on a Fano line, `1/2` on one outside point); 28 basis vectors (`1/2` on an independent triple). All 64 are distinct, feasible for `2 sum_{k: e.k=1} w_k >= 1` for all nonzero `e`, and each has exactly 7 independent active constraints (rank 7 over the rationals), so each is a vertex of the dual polytope; completeness of the 64-vector catalogue is the prior-wave active-set enumeration result. The uniform slice reproduces the exact 127-subset table in 9 orbits: single 7 (`unbounded`), pair 21 (`unbounded`), line 7 (`unbounded`), basis 28 (`3/2`), four-set containing a line 28 (`5/4`), four-cap 7 (`1`), five-set 21 (`1`), six-set 7 (`1`), all-seven 1 (`7/8`). The non-uniform example `eps=(1000,1,1,1,1,1,1)*1e-5` has multi-defect frontier `tau=1e-5` versus uniform rule `8.75e-3`, ratio exactly `875`. Uniform-threshold constants `r_1c,r_23,r_13,r_all` match the printed digits to 16 places.

## 6. Coherence and layered BP_loc exact witnesses

- **Four-star weighted coherence:** exact fractions `R_coh=(n'^6-n'^3/4+15/256)/(n'^3+15/256)`, `R_w=(n'^6-n'^3/4+15/256)/(n'^6+2n'^5-n'^2/16)` reproduce `n'=4: R_coh=1044495/16399`, `R_w=1044495/1572608`; `n'=6: 3976709/18437, 3976709/5308224`; `n'=8: 67076111/131087, 67076111/83885056`. The old numerator gives `1048591/1572608` at `n'=4`, detected as different.
- **Eight-edge star:** exact laws `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)`. Lemma L fails at `n'=10` (`L=1/9>1/10`), equals at `n'=8` (`1/8`), and `R_w` tends to 2 from below, certifying `K_W>=2` in the testbed.
- **Collinear boundary `n'=2`:** `R_coh=24/11=(3/11)n'^3`, `L=11/60`, `R_w=1/10`, with the identity `R_w=R_coh L/n'^2` checked.
- **Layered phase-selection erratum:** exact rational enumeration over the non-hit sign configurations gives `m^2 E[delta_out^2]` equal to `1/10` at `(M,n)=(4,2)`, `31/205` at `(6,2)`, `5471/29930` at `(8,2)`, and `29/224` at `(4,1)`, all strictly above `m^4=1/16`. The two-line `K=1` case is degenerate: `E[delta^2]=m^2=1/4`, giving `m^2 E=m^4=1/16`. Legal four-dimensional geometries have `K=M^2-n'^2>=240`.

## 7. Verdict register (lemma family -> verdict -> actual-Wilson scope)

| Lemma family | Exact-computation verdict | Actual-Wilson scope |
|---|---|---|
| Tuned-box/sharp-tail constants | `PROVED-CERTIFIED` exact arithmetic replay; rational `48/5` sharpness witness | `OPEN` |
| Principal-box coarse spatial-link spectrum | `COUNTEREXAMPLE` finite Z2 dimensions 131072 vs 8 | `OPEN` |
| Floor-compatible rays and Schatten-tail step | exact floor criterion; `COUNTEREXAMPLE` to printed tail inference; Lemma S repair exact | `OPEN` |
| Finite-time atom identifiability | `COUNTEREXAMPLE` exact rational `A,B,A'` traces | `OPEN` |
| Toron Ritz thresholds | `PROVED-CERTIFIED` reduced-model arithmetic; precision erratum on six-decimal display | `OPEN` |
| Flux/twist switching and Fano covers | `PROVED-CERTIFIED` finite-N algebra; `COUNTEREXAMPLE` thermal switching in block class; 64-vertex catalogue verified | `OPEN` |
| Weighted coherence / Lemma L | exact testbed fractions; `COUNTEREXAMPLE` to old 4-star and to Lemma L for `n'>8`; `K_W>=2` | `OPEN` |
| Layered `BP_loc` phase bound | `COUNTEREXAMPLE` `1/10>1/16`; `K=1` degenerate; legal `K>=240` | `OPEN` |
| CB1 and 1027/1028 boundary | `PROVED-CERTIFIED` exact rational boundary slack and phase comparisons | restricted-flat/abstract only |

No row promotes an actual four-dimensional SU(2) Wilson target. The certified table, exact counterexample certificates, and corruption tests are the complete deliverables of this computation lane.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
