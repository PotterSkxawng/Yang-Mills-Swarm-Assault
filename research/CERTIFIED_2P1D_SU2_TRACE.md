# report - Certified 2+1D SU(2) Wilson transfer trace at β=0.1,0.2, exact quaternion-S³ reduction, and truncation-ceiling audit

**Slot:** report (E2 Computation/Certification 2, Campaign C02) · **Wave:** report · **Workdir:** `the working archive`.

---

## 0. Result

1. **`PROVED` (exact algebra + rational interval arithmetic) - full 2+1D SU(2) Wilson transfer trace lower bounds at β=0.1 and β=0.2 on the spatial 1×1 torus.** The 2+1D SU(2) Wilson transfer operator on spatial torus 1×1 (two links U,V; one spatial plaquette [U,V]) is `T = D^{1/2} K D^{1/2}`, `K = w_β([U,V])`, `D=diag(c_{n1}c_{n2})`, `c_n=2I_{n+1}(β)/β`. We construct the gauge-invariant orthonormal basis with link labels `n1,n2≤2` (dimension 14; sectors `(n1,n2,j)`, `0≤j≤min(n1,n2)`, dimension `Σ(min(n1,n2)+1)=14`, `N=1` dimension 5), represent every basis function as an explicit polynomial in quaternion coordinates `(s,w)∈S³`, and reduce every matrix element of `w_β([U,V])` to exact rational S³ moments by Legendre expansion of `(1-c²)^a` up to rank 4 (only `l≤min(deg nU,deg nV)≤4` can contribute) and rational radial moments `E[r^{2M}]`. The infinite exponential is bounded by the uniform Taylor tail `R_K=e^β β^{K+1}/(K+1)!`.
   - Exact-rational intervals (`DIG=25`, `K=6` at β=1/10 and `K=7` at β=1/5, tail `R_K<7.8×10^{-11}`), certified top-eigenvalue upper bound `Ucert` by exact rational LDL of `U I − B_mid` plus Frobenius perturbation control, and the rigorous compression/tail theorem (`B=P_NTP_N`, `Tr T≥Tr B`, `λmax(T)≤λmax(B)+δ_N`, `δ_N=e^β(2c_0η_N+η_N²)`, `η_N=√(c_{N+1}c_0)`, `Tr(QT)≥0`) give **unconditional lower bounds on the actual (infinite-dimensional, untruncated) 2+1D operator**:
     - β=1/10: `N=1` `X(1)≥0.007656421782796`; `N=2` `X(1)≥0.047022961195735` (`exact rational endpoint 18809184478293937414949/400000000000000000000000`), with `δ_2≤0.00506089`, `Tr B∈[1.08422784820,1.08422784824]`, `Ucert=1.02936348729`.
     - β=1/5: `N=1` `X(1)≥0.012476013054314`; `N=2` `X(1)≥0.092912951897834` (`exact rational endpoint 929129518978340798816449/10000000000000000000000000`), with `δ_2≤0.015954`, `Tr B∈[1.18906678454,1.18906678472]`, `Ucert=1.06761025333`.
   - Since `c=1/8192=0.0001220703125`, both certified lower bounds are `>c` by factors `385.2` (β=0.1) and `761.1` (β=0.2). This is a **certified finite-box failure certificate on the 2+1D SU(2) testbed**, not a 4D statement.
2. **`PROVED` - exact quaternion-S³ matrix-element reduction (new reusable method).** For any SU(2) element `U=(u0,u)` and spatial quaternion `w=2u`, `s=2u0`, `2|u×v|²=|w_U×w_V|²/8`, so `x=½Tr[U,V]=1−(1/8)(|w_U|²|w_V|²−(w_U·w_V)²)`. Every `x^k` integral against low-degree gauge-invariant quartic/quintic states is reduced to rational radial moments and S² angular moments; direct `x^k` expansion in monomials was validated to agree exactly with the reduction for `k=0..6` (`1,1/4,1/3,5/32,1/5,11/96,1/7`). `checks.log`: 113/113 PASS including state norms, cross-orthogonality, moment identities, sqrt/log interval enclosure.
3. **`PROVED`/`ERRATUM` - raw-||K|| truncation ceiling limit is `3`, not `4`.** In earlier working reports the relative tail radius is `ρ_N(β)=δ_N/||T||_upper=2√r_N+r_N`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)`. Since `I_n(β)~e^β/√(2πβ)` for fixed `n`, `r_N→1`, hence `ρ_N→3` (`2·1+1`), **not `4`** as printed in report §0 item 2. The qualitative ceiling remains: for each fixed β>0, `ρ_N→0` (finite cutoff exists), and for each fixed N, `ρ_N→3>ε` for every `ε<3`, so no fixed cutoff is uniform along β→∞; `checks.py` verifies `r_1(100)>0.95`. Exact ceiling identity `ρ_N=2√r_N+r_N` and its table are otherwise confirmed.
4. **Scope.** The key missing 4D aspect-ratio principal-box spectral convergence `(P)/(CTL)_s/(PV-LIM)` and `X_cont(s)≤1/8192` for actual 4D SU(2) Wilson remain unaffected; no 4D-Wilson theorem is claimed here. The certified 2D-spatial SU(2) computation supplies an exact calibration showing the full untruncated transfer trace fails `X≤c` by >10²-10³ at weak-coupling crossover couplings, consistent with the 4D toron/free-gluon obstructions.

## 1. Exact construction (summary)

Single-link quaternion functions (orthonormal in Haar): `n=0`: `1`; `n=1`: scalar `s` and vector `w_i` (norm 1); `n=2`: scalar `3−|w|²` (norm 1), vector `s w_i` (norm² 2/3), and five traceless quadratic tensors `{w1²−w2², w1²+w2²−2w3², w1w2,w1w3,w2w3}` (norms `8/3,8,2/3,2/3,2/3`). Gauge-invariant pair states are contractions `Σ_m T^{(n1)}_{j,m}(U)T^{(n2)}_{j,m}(V)` with norm² `Σ_m ρ_{n1,j,m}ρ_{n2,j,m}` (`14` states). Matrix entries of `w_β([U,V])` are enclosed from exact rational `J_{ab,k}=∫Φ_aΦ_b x^k` and `Σ_{k≤K}β^k/k! J_{ab,k}/√(ρ_aρ_b)` plus `R_K`; then `T=D^{1/2}MD^{1/2}`. `λmax(B)` upper bound: round midpoint to grid `10^−9`, exact rational LDL² of `U I−B_mid`, bound `λmin≥d_min/||L^{-1}||_F²` vs `||E||_F`; full formula in `src/specbound.py`.

## 2. Labels

`PROVED`: exact quaternion-S³ moment reduction and truncation-ceiling limit `ρ_N→3`; `EXACT/CERTIFIED` (`PROVED` finite rational arithmetic) full 2+1D SU(2) Wilson `X(1)` lower bounds at β=0.1,0.2 for both N=1,2; `ERRATUM`: report `ρ_N→4` corrected to `3`; `OPEN`: actual 4D SU(2) Wilson principal-box `X_cont≤1/8192` and continuum spectral convergence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
