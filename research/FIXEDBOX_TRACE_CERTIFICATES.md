# Exact 3D SU(2) fixed-box trace certificates, 4D tail audit, and truncation ceiling

**Date:** 2026-12-23
**Status:** substantive; actual 4D SU(2) Wilson fixed-box crossover trace remains **OPEN**.

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson fixed-box trace at the crossover `X_N(s)≤1/8192`: `OPEN`.** No unconditional proof or counterexample for actual 4D SU(2) Wilson is produced here, and no top-tier/a breakthrough is claimed. All exact/certified numbers below concern the 4D `(1,1,1)` truncation slice, the exact 3D (2+1D spacetime) SU(2) single-plaquette testbed, and the 2+1D Z2 testbed.
2. **`PROVED` + `EXACT/CERTIFIED` - new exact 3D SU(2) testbed (2+1D SU(2) Wilson on spatial torus `(1,1)`).** Using an exact Clebsch-Gordan recoupling formula for multiplication by `χ_K([U,V])` in the gauge-invariant basis `|n,m,J⟩` (`0≤n,m≤N`, `|n−m|≤J≤n+m`, `n+m+J` even), every plaquette-character matrix element `M_K` is computed in exact rational arithmetic and is verified rational (`K=0` identity norm `(J+1)/((n+1)(m+1))` matches exactly; all generated `M_K` for `N=1,K≤12` and `N=2,K≤10` lie in `Q`). Combined with exact rational-Bessel intervals and two explicit truncation/tail bounds - (i) link-representation cutoff `N` with `η_N=sqrt(c_{N+1}c_0)`, `δ_N=e^β(2c_0η_N+η_N²)`, `Tr T−Tr(P_NTP_N)≤e^βTr(DQ_N)` and (ii) plaquette-character tail `ρ_K=e^β−Σ_{K≤K_{\max}}a_K(K+1)` - this yields certified rational-interval brackets for `X(1)=log Tr T−log λ_max(T)`.
   - Certified rows (`3D SU(2)`, spatial `(1,1)`): at `N=1`, `X(1)∈[0.004235,0.025520]` at `β=0.05`; `[0.007749,0.052078]` at `β=0.10`; `[0.010528,0.079669]` at `β=0.15`; `[0.012561,0.108283]` at `β=0.20`; `[0.014385,0.168540]` at `β=0.30`; `[0.009326,0.300731]` at `β=0.50`. `PROVED`: `X(1)>0.0042>1/8192=1.2207×10^{-4}` for all these `N=1` rows (and `>0.009` for `β∈[0.10,0.50]`).
   - At `N=2`: `[0.015845,0.052036]` (`β=0.10`), `[0.089947,0.107937]` (`β=0.20`), `[0.137662,0.167361]` (`β=0.30`), `[0.217056,0.295268]` (`β=0.50`), `[0.394858,0.649638]` (`β=1.0`). `PROVED`: `X(1)>0.0158>1/8192` on every certified `N=2` row, including `β=1.0`. Full table in `tables_3d_su2_certified.json` and `logs/cert_rows.log`.
3. **`PROVED` - proof erratum to report with the result preserved.** report's trace-power step asserts `B=P_NTP_N≤T` ("`T−B≥0`"). This is false for a positive compression of a positive operator: explicit counterexample `T=[[1,1],[1,1]]`, `P=diag(1,0)`, `T−B=[[0,1],[1,1]]` has determinant `−1` and one negative eigenvalue. The final inequality `0≤Tr T^t−Tr B^t≤t||T||^{t−1}e^{3β}Tr(DQ_N)` is still **true**, with a correct proof via the compression identity: set `X=T^{1/2}QT^{1/2}` (`0≤X≤T`); `B` and `T−X=T^{1/2}PT^{1/2}` have the same nonzero spectrum, so `Tr T^t−Tr B^t=Tr(T^t−(T−X)^t)≤t||T||^{t−1}Tr X`, `Tr X=Tr(QT)≤e^{3β}Tr(DQ_N)`. The same correction applies to the 3D testbed tail theorem (which we prove this way).
4. **`EXACT/CERTIFIED` - independent recomputation of the 4D `(1,1,1)` slice tail certificate.** `src/checks_4d.py` independently reproduces the state totals `15,99,421,1359` and parity-sector dimensions `[1,3×1,3×2,5]`, `[28,3×14,3×8,5]`, `[28,3×39,3×60,96]`, `[285,3×192,3×134,96]`, and the report tail values (`β=0.3,N=4`: `η=3.2895×10^{-4}`, `δ=1.6460×10^{-3}`, relative `6.47×10^{-4}`). Minimal cutoffs for relative spectral tail `1e-4/1e-6/1e-8`: `β=0.05: 4/5/7`, `β=0.10: 4/6/8`, `β=0.15: 5/7/8`, `β=0.20: 5/7/>8`, `β=0.30: 5/8/>8`, `β=0.50: 6/>8/>8`. `PROVED`: the exact 4D `(1,1,1)` slice at fixed box is far from `c=1/8192` (`X(1)≈0.27` at `β=0.3` from report's conditional brackets), so a finite-box truncation cannot be pushed to the crossover by raising `N` at fixed box; the tail theorem makes truncation error explicit but cannot create a uniform-in-`N/box` bound.
5. **`EXACT/CERTIFIED` - independent 2+1D Z2 check.** `src/z2_check.py` rebuilds the exact rational `2×2` Z2 transfer matrix (`dim 32`) from the cycle basis and `C=∏_p(1+tS_p)`, `κ(m)=tanh(β)^{|m|}` with the **full link vector** Hamming weight. At `t=tanh(β/2)=4/11`: exact `Tr T=12.895661968548…`, and exact rational Collatz-Wielandt gives `X(1)∈[1.38037253586293,1.38037253677813]`, matching report's `1.38037253642281±7×10^{-15}`; at `t=1/10`: `X(1)∈[0.17444486463,0.17444490001]`. This confirms report's certified Z2 implementation and our 2+1D Z2 convention.
6. **Finite-box truncation ceiling.** In the 3D SU(2) `(1,1)` box, the crude norm tail `δ_N` (which is sharp in the `K` bound `||ω||_∞=e^β`) grows quickly with `β`; at `β=0.50` the `N=1→2` lower-bound improvement `0.0093→0.217` is large and `δ_N` is still `0.0898` at `N=2`, so a fixed small `N` no longer gives a tight interval; at `β=1.0`, `N=2` loses the lower bound (`X_lo` becomes negative for `N=1`). Thus the explicit tail certificate, not the exact matrix alone, sets the finite-box truncation ceiling: precision targets `1e-4/1e-6` need increasing `N` (4D table; 3D `δ_N` table in `logs/cert_rows.log`), and no fixed-`N` interval certifies the crossover sharp value. The actual 4D principal-box crossover bound remains `OPEN`.

---

## 1. Set-up and definitions

### 1.1 4D `(1,1,1)` Wilson slice (quoted/used from report)
Spatial 3-torus `(1,1,1)` has three self-loop links `U,V,W` at one site; residual gauge is simultaneous conjugation. With link representation labels `0≤n_i≤N` (`dim n_i+1`, spin `n_i/2`), `End(V_n)=⊕_{j=0}^n V_j` (integer spins), and
`d(n_1,n_2,n_3)=#{(j_1,j_2,j_3): 0≤j_i≤n_i, |j_1−j_2|≤j_3≤j_1+j_2}`.
The truncated transfer operator is `T=D^{1/2}KD^{1/2}` with `K=ω([U,V])ω([V,W])ω([W,U])`, `ω(g)=e^{β cosθ_g}`, `D` eigenvalue `∏ c_{n_i}(β)`, `c_n=2I_{n+1}(β)/β`. `||K||≤e^{3β}`, `η_N=||D^{1/2}Q||=sqrt(c_{N+1}c_0²)`, `||D^{1/2}P||=c_0^{3/2}`, `||T||≤e^{3β}c_0³`.

### 1.2 3D SU(2) testbed (2+1D spacetime Wilson, spatial torus `(1,1)`)
Two spatial links `U,V` at one site, one spatial plaquette `[U,V]`. On the gauge-invariant subspace of `L²(SU(2)²)` (simultaneous conjugation), orthonormal states are
`|n,m,J⟩`, `0≤n,m≤N`, `|n−m|≤J≤n+m`, `n+m+J` even, with unnormalized function
`f_J^{n,m}(U,V)=Σ_{a b c d} P^J_{ac,bd} D^n_{ab}(U) D^m_{cd}(V)`,
`P^J_{ac,bd}=Σ_A C^{nmJ}_{acA}C^{nmJ}_{bdA}`, `∫|f_J^{n,m}|²=(J+1)/((n+1)(m+1))`.
The transfer operator is `T=D^{1/2}KD^{1/2}`, `D` eigenvalue `c_n(β)c_m(β)`, `K=ω([U,V])`,
`ω(g)=Σ_{K≥0} a_K(β)χ_K(g)`, `a_K(β)=2(K+1)I_{K+1}(β)/β` (note the dimension factor `K+1`), `c_n(β)=2I_{n+1}(β)/β`, `||K||_∞=e^β`.
The exact matrix entries are `M^{nmJ;n'm'J'}_K=∫ f_J^{n,m*} χ_K([U,V]) f_{J'}^{n',m'}`; after CG recoupling with `D^nD^K=Σ_p C C D^p`, all inner sums collapse to a single magnetic-index sum plus `p,q` intermediate spins:
`M_K=Σ_{p,q} 1/((p+1)(q+1)) Σ_{...} C^{nKp}C^{nKp}C^{n'Kp}C^{n'Kp} C^{mKq}C^{mKq}C^{m'Kq}C^{m'Kq}` `× P^J_{ac,bd}P^{J'}_{a'c',b'd'}` (`src/test_cg.py`, `src/exact_cg.py`).

---

## 2. Exact 3D SU(2) testbed matrices and certified trace intervals

### 2.1 Exact rational matrix elements (`PROVED` finite arithmetic; `EXACT/CERTIFIED`)
`src/exact_cg.py` implements CG coefficients as exact algebraic atoms `(Fraction T, squarefree prime set)`; product/accumulation keeps all radical content symbolically, and every `M_K` for the generated tables has empty radical key, hence is an exact rational number (`Fraction`). Validation:
- `K=0`: `M_0=δ_{nn'}δ_{mm'}δ_{JJ'}(J+1)/((n+1)(m+1))`; checked exactly on all generated entries.
- `N=1` table `mk_N1_K12.json` (`5` states, `K≤12`), `N=2` table `mk_N2_K10.json` (`14` states, `K≤10`). Selected exact values (verified against independent double evaluation `test_operator.py`): `M_0((0,0,0),(0,0,0))=1`, `M_K((0,0,0),(0,0,0))=1/(K+1)` for all `K`; `M_K((1,1,0),(1,1,0))=(1/4)` (`K=0`), `1/4` (`K=1`), `1/6` (`K=2`), ...; `M_0((1,1,2),(1,1,2))=3/4`, `M_1=11/12`, `M_2=3/4`; `M_1((1,1,0),(1,1,2))=1/12`.
- The `K=0` identity and exact symmetry/hermiticity of assembled `K` matrices were also checked in double for all `N≤2`, with all truncated `K` eigenvalues nonnegative (PSD check).

### 2.2 Tail certificates (`PROVED` inequalities; `EXACT/CERTIFIED` evaluations)
Let `P=P_N` project onto link labels `n_1,n_2≤N`, `Q=I−P`, `B=PTP`, and `K_{>Kmax}=Σ_{K>Kmax}a_Kχ_K`. Since `P` commutes with `D` and `||K||_∞=e^β`:
1. **Operator/eigenvalue tail.** `||T−PTP||≤δ_N:=e^β(2c_0η_N+η_N²)`, `η_N=sqrt(c_{N+1}c_0)`, `||D^{1/2}P||=c_0`, `||T||≤e^βc_0²`.
2. **Trace-power tail.** For all integers `t≥1`, `0≤Tr T^t−Tr B^t≤t(e^βc_0²)^{t−1}e^βTr(DQ_N)` (`PROVED` via the compression argument in §0.3; **not** via `T−B≥0`).
3. **Character-sum tail.** `|ω−ω_{≤Kmax}|≤ρ_K:=e^β−Σ_{K≤Kmax}a_K(K+1)` pointwise, hence `||P(T−T_{Kmax})P||≤c_0²ρ_K` and `|Tr(P(T−T_{Kmax})P)|≤Tr(PD)ρ_K`.
4. **Certified bracket.** With `B_{Kmax}=P T_{Kmax} P`, its entries are exact rational interval sums `Σ_{K≤Kmax}a_K M_K`, widened by `±c_0²ρ_K`; `Tr B_{Kmax}` widened by `Tr(PD)ρ_K`; then
`X(1)=log Tr T−log λ_max(T)` lies in
`[log(Tr B_{Kmax,lo})−log(λ_max(B_{Kmax,h})+δ_K), log(Tr B_{Kmax,h}+e^βTr(DQ_N)+Tr(PD)ρ_K)−log(λ_max(B_{Kmax,lo}))]`,
where `δ_K=δ_N+c_0²ρ_K` (more precisely we use `λ_max(T)≥λ_max(B_{Kmax})−c_0²ρ_K` for the lower bound and `λ_max(T)≤λ_max(B_{Kmax})+δ_N+c_0²ρ_K` for the upper bound).
`λ_max(B_{Kmax})` is bracketed rigorously by rational Rayleigh quotient (lower) and exact rational Collatz-Wielandt on the entrywise-absolute matrix (upper). Logs are outward-rounded 60-digit `Decimal.log()` intervals; Bessel series have positive-term geometric tails (`src/cert3d.py`).

### 2.3 Certified 3D SU(2) table (`EXACT/CERTIFIED`; `tables_3d_su2_certified.json`, `logs/cert_rows.log`)
All endpoints below are outward-rounded rational intervals; `β` is exact rational (`1/20,1/10,3/20,1/5,3/10,1/2,1`). `N=1` uses `K≤12`; `N=2` uses `K≤10`.

| `β` | `N` | `X(1)` certified interval | `λ_max` bracket | `δ_total` (tail) | `ρ_K` |
|---:|---:|---|---|---:|---:|
| 0.05 | 1 | `[0.0042347, 0.0255203]` | `[1.0135532, 1.0351335]` | `2.16e-2` | `1.9e-26` |
| 0.10 | 1 | `[0.0077494, 0.0520785]` | `[1.0292630, 1.0749415]` | `4.57e-2` | `3.6e-26` |
| 0.15 | 1 | `[0.0105282, 0.0796687]` | `[1.0472135, 1.1198057]` | `7.26e-2` | `5.4e-24` |
| 0.20 | 1 | `[0.0125615, 0.1082830]` | `[1.0675017, 1.1701556]` | `1.03e-1` | `2.3e-22` |
| 0.30 | 1 | `[0.0143854, 0.1685403]` | `[1.1155468, 1.2892995]` | `1.74e-1` | `4.4e-20` |
| 0.50 | 1 | `[0.0093256, 0.3007314]` | `[1.2455637, 1.6189296]` | `3.73e-1` | `3.4e-17` |
| 1.00 | 1 | `[−0.0451931, 0.6896482]` | `[1.8553791, 3.3672552]` | `1.51` | `2.9e-13` |
| 0.10 | 2 | `[0.0158450, 0.0520359]` | `[1.0292635, 1.0671836]` | `5.06e-3` | `1.5e-21` |
| 0.20 | 2 | `[0.0899469, 0.1079369]` | `[1.0675103, 1.0867830]` | `1.60e-2` | `3.0e-18` |
| 0.30 | 2 | `[0.1376624, 0.1673615]` | `[1.1155913, 1.1488181]` | `3.28e-2` | `2.6e-16` |
| 0.50 | 2 | `[0.2170559, 0.2952683]` | `[1.2459315, 1.3448614]` | `8.98e-2` | `7.4e-14` |
| 1.00 | 2 | `[0.3948583, 0.6496383]` | `[1.8631415, 2.3633803]` | `5.00e-1` | `1.6e-10` |

`PROVED` consequences: for every listed `β∈[0.05,0.50]`, `N=2` certifies `X(1)>0.0158>1/8192`; for `β=1.0`, `N=2` still certifies `X(1)>0.3948>1/8192`. The `N=1` row at `β=1.0` fails to prove positivity of `X` (lower endpoint negative) because `δ_N` exceeds `λ_max`, illustrating the truncation-ceiling effect. The exact 3D SU(2) box therefore passes `X(1)≤1/8192` only in the deep strong-coupling regime (numerical leading `X(1)≈12β²`, crossing near `β≈0.003`; `NUMERICAL`, not certified here), consistent with the finite-atom obstruction pattern on fixed boxes.

**Numerical orientation (`NUMERICAL`, double precision, not certificates; `src/test_operator.py` output):** `N=1/2` float `X(1)` at `β=0.1`: `0.05117/0.05202`; `β=0.5`: `0.27150/0.29346`; `β=1.0`: `0.55082/0.63269`; `β=2.2`: `1.08553/1.33396`; the true values lie inside our certified brackets where computed.

---

## 3. 4D `(1,1,1)` slice tail recomputation and proof audit

### 3.1 Independent exact interval table (`src/checks_4d.py`, `logs/checks_4d.log`)
We re-derived multiplicities via a 3D prefix sum of the SU(2) triangle indicator and independently evaluated `c_n`, `η_N`, `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`, `||T||≤e^{3β}c_0³`, `Tr(DQ_N)` with outward-rounded `Fraction` intervals (denominator `10^{30}`) and a geometric remainder bound. Exact totals/sectors match earlier working reports (`15,99,421,1359`; sector arrays match). Selected rows (compare report §1.3):

| `β` | `N` | `η_N` | `δ_N` | `δ_N/||T||` | `Tr(DQ_N)` |
|---:|---:|---:|---:|---:|---:|
| 0.05 | 4 | `3.6842e-6` | `8.5648e-6` | `7.365e-6` | `4.297e-11` |
| 0.10 | 4 | `2.0863e-5` | `5.6431e-5` | `4.165e-5` | `1.455e-9` |
| 0.20 | 4 | `1.1853e-4` | `4.3521e-4` | `2.353e-4` | `5.245e-8` |
| 0.30 | 4 | `3.2895e-4` | `1.6460e-3` | `6.470e-4` | `4.518e-7` |
| 0.50 | 4 | `1.2068e-3` | `1.1340e-2` | `2.305e-3` | `7.627e-6` |

Minimal `N` for relative operator tail `≤1e-4 / 1e-6 / 1e-8`: `β=0.05: 4/5/7`, `0.10: 4/6/8`, `0.15: 5/7/8`, `0.20: 5/7/>8`, `0.30: 5/8/>8`, `0.50: 6/>8/>8`. All values agree with report's table to the displayed digits. The same compression proof gives the valid trace-power tail bound `Tr T^t−Tr B^t≤t||T||^{t−1}e^{3β}Tr(DQ_N)`.

### 3.2 Proof erratum (`PROVED`; figures in §0.3)
report §1.2 writes "Since `B≤T` in quadratic form" and uses `T−B≥0`. Counterexample `T=[[1,1],[1,1]]≥0`, `P=diag(1,0)`: `B=PTP=[[1,0],[0,0]]`, `T−B=[[0,1],[1,1]]`, `det=−1`, eigenvalues `(1±√5)/2` (one negative). Hence `B≤T` is false in general. The trace inequality used later is nevertheless valid via `X=T^{1/2}QT^{1/2}`, `0≤X≤T`, `T−X=T^{1/2}PT^{1/2}` sharing nonzero spectrum with `B=PTP`; `f(s)=Tr((T−sX)^t)`, `f'(s)=−tTr(X(T−sX)^{t−1})`, `||T−sX||≤||T||`, `Tr X=Tr(QT)≤e^{3β}Tr(DQ_N)`. Also the upper bound on `X(t)` only needs `λ_max(T)≥λ_max(B)` (Poincaré interlacing), so `log(Tr B+τ)−log λ_max(B)` is valid; report's weaker `log(l_B−δ_N)` is valid but not sharp. These are proof/constant-direction corrections only; the final certified intervals of report stand under the repaired proof.

---

## 4. 2+1D Z2 independent check

`src/z2_check.py` builds the exact rational transfer matrix on the `2×2` spatial torus (`dim=32`, `4` plaquette masks, `nb=5` cycles) with `C=∏_p(1+tS_{p})`, `κ(m)=(2t/(1+t²))^{|m|}` where `|m|` is the Hamming weight of the **full link cycle** (not the cotree coordinate; using cotree weight gives a wrong matrix and wrong `X`). Top eigenvalue is bracketed in the Perron block by exact rational Collatz-Wielandt; `Tr T` is exact rational and logs are outward-rounded. Results: at `t=4/11` (`β=2 atanh(4/11)=0.762140…`), `Tr T=12.895661968548…`, `X(1)∈[1.38037253586293,1.38037253677813]`, matching report's certified `1.38037253642281±7e-15`; at `t=1/10`, `X(1)∈[0.17444486463,0.17444490001]`. (`X(2)` was not certified here; report's certified table remains the reference.)

---

## 5. What this means for the crossover target, and external adaptation status

- **Finite-box truncation ceiling (`PROVED` + `EXACT/CERTIFIED`).** The exact truncated matrix plus the explicit tail theorem gives rigorous intervals only while `δ_N` (dominated by `e^{Pβ}` times `η_N`) is below the signal `λ_max(T)`. In the 3D SU(2) `(1,1)` testbed this works through `β≤0.5` at `N=2` but fails to prove positivity at `β=1` for `N=1`; in the 4D `(1,1,1)` slice, relative tail `1e-6` already requires `N=6-8` at `β=0.5` and `>8` for `1e-8`, and the fixed-box trace is orders of magnitude above `c`. Thus finite-box truncation cannot prove `(B_tun)`; one needs a uniform-in-`N`/box spectral input (`(P)`/uniform cutoff profile), which remains `OPEN` for actual 4D SU(2) Wilson.
- **No extrapolation.** Neither the exact 4D `(1,1,1)` slice nor the exact 3D SU(2) `(1,1)` single-plaquette testbed nor 2+1D Z2 data implies the actual 4D SU(2) principal-box crossover bound. They calibrate exact matrix/tail pipelines and confirm the finite-atom obstruction pattern.
- **External adaptation (checked against report survey, 2026-12-23 04:20Z snapshot):**
  - Purity bootstrap lineage: an external public claim "The periodic spin-one Haldane gap" (2026-09-24), T. Grover arXiv:2611.07400 (purity bootstrap in arbitrary dimensions), rStation #2/#4/#10/#11 (AI-generated, no explicit licence, cite only; 4D `1/69` / `1/450` purity thresholds and `β_W` windows are `CLAIMED`, unrefereed), J. G. George Zenodo 23227070 (CC-BY-4.0, posterior localization obstruction + purity threshold `1/4096`), da Silva Jr Zenodo 25508176 (MIT, conditional `D_ret` seed `0.058`). None is used as an actual 4D Wilson estimate here; all are adjacent method/calibration only.
  - Francescato 3D SU(2) Wilson (Hexagon `2612.00919v3` and `2612.03348v2`, CC-BY-4.0, unrefereed, AI-generated): certificates for 3D SU(2) transfer gap uniform in volume for `0<β≤1.80`, thresholds `0.069→0.13`, area law under arithmetic/implementation hypotheses. These are **3D**, not 4D; our 3D SU(2) single-plaquette exact/certified testbed is independent finite-box calibration, not a verification of Francescato's claimed uniform-volume theorem, and gives no 4D conclusion.
  - Shoal `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim October package `yang-mills-group/YM` at `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only, no licence), KITP statements 3/4: statement-fidelity and baseline context only; no mass-gap input.
  - an earlier working report leads and all other external claims in that survey remain `CLAIMED`/adjacent unless explicitly re-proved; no external estimate closes our `X≤1/8192` target.

---

## 6. Files, reproduction, and logs

- `REPORT.md` - this report.
- `src/test_cg.py` - CG recoupling matrix elements in double (validation).
- `src/exact_cg.py` - exact algebraic/rational CG atoms and `M_K` (exact `Fraction`).
- `src/gen_mk.py` - generates `mk_N1_K12.json` (`5` states, `K≤12`) and `mk_N2_K10.json` (`14` states, `K≤10`).
- `src/cert3d.py`, `src/run_cert.py`, `src/cert_rows.py` - exact rational-Bessel intervals, tail bounds, Rayleigh/Collatz-Wielandt brackets, certified 3D SU(2) table.
- `src/checks_4d.py` - independent 4D `(1,1,1)` multiplicity/tail recomputation and compression-proof counterexample.
- `src/z2_check.py` - independent exact rational 2+1D Z2 `2×2` check.
- `tables_3d_su2_certified.json`, `logs/cert_rows.log`, `logs/checks_4d.log`, `logs/z2_check.log`, `mk_N1_K12.json`, `mk_N2_K10.json`.

Reproduce (bounded; pure stdlib):
```bash
cd the working archive
python3 z2_check.py
python3 checks_4d.py
python3 cert_rows.py   # uses pre-generated mk_N*.json; exact table gen is gen_mk.py
```

---

## 7. OPEN / blockers

- **`OPEN`:** actual 4D SU(2) Wilson fixed-box trace at crossover `X_N(s)≤1/8192` at `β_eff=O(1)` and uniform-in-`N`/box spectral input. No unconditional proof/counterexample.
- **`OPEN`:** a sharp tail bound better than the worst-case `||ω||_∞=e^{Pβ}` (positivity/Fourier cancellation, Schur test, or exact tail majorant) is needed to push certified 3D SU(2) intervals past `β≈1` at small `N`; and 4D `(1,1,1)` truncated entries remain floating quadrature in earlier working reports (not interval-certified there; our 3D pipeline is exact because the single-plaquette CG recoupling closes finitely).
- **`OPEN`:** interval certification of report's 4D `(1,1,1)` combined `X(1),X(2),Δ_0` requires outward-rounded quadrature or a finite CG/spin-network evaluation for the 3-plaquette operator; not attempted here beyond the tail half and proof repair.
- **Blockers:** machine CPU contention/restarts during this slot made large `N=2` exact table generation wall-slow (~31 min) though small in CPU; no mathematical blocker for the results above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
