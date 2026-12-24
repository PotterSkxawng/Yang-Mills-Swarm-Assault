# report - E4 Certification: level-uniform dilation-defect towers, corrected endpoint constants, and the sharp weight frontier

**Slot:** report (E4 Computation/Certification 4, Campaign C20) · **Date:** 2026-12-23
**Files (all writes in this slot):** `REPORT.md`, `certify.py` (pure Python 3 stdlib, deterministic, reads no files), `certify.log` (`SUMMARY: PASS=371 FAIL=0`).
**Scope:** exact/interval functional analysis and abstract positive-partition certificates. Nothing below is a theorem about the actual 4D SU(2) Wilson measure; actual Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, seed `E` and the mass gap stay open.

---

## 0. Verdict at a glance

1. **Uniform geometric coexistence tower (`PROVED`, Theorem 1).** The ceiling-rounded report tower (`a=2, υ=1/10, γ=19/10`, `j_K=ceil(19K/40)`, integral data only at `K=40t`) is replaced by an **all-level** tower: take `a=5, υ=1` (`γ=a−υ=4`), `L=2`, `S_K=2^K`, `x_K=2^{-4K}`, `w_K=x_K`, `Z_K(S)=exp(F_0S^4)·2cosh(w_KS^4)`. Every `K≥1` has exact saturation `w_KS_K^4=S_K^4x_K=1` (room `4j_K−γK≡0`, instead of the report room oscillating in `[0,4)`). With `G_K(S)=log(1+e^{-2w_KS^4})`, `ρ_{N,K}=G_N−G_K`, for `N→∞` the exact limits are
   `ρ_{N,K}(S_K)→Δ=log(2/(1+e^{-2}))=0.56621916951697281297…`,
   `(D_N−D_K)(S_K)→J_ex=16Δ−θ+log(1+e^{-32})=8.36635953171163236232…` (`θ=log2`).
   The `log(1+e^{-32})` term is nonzero (`1.266416…×10^{-14}`); it corrects the report J-limit, and at general amplitude `c` it is structurally essential (§4).
2. **Uniform critical positive tower at `p=4` (`PROVED`, Theorem 2).** Take `a=5, υ=1`, `L=3`, endpoint `s=s_max(4)=2`, `S_K=3^K`, `x_K=3^{-4K}`, lattice side `n_K=S_K3^K=3^{2K}`. On the disjoint dyadic orbits `O_m={2^j3^m:j∈Z}` put `log I_N(2^j3^m)=16^{j}/16` for `j≤0`, `0≤m<N`, zero otherwise. Then `D_N(S)∈{0,1}` globally, `D_N(S)=1` iff `S=3^m` with `m<N`, and for **every** `K≥1`, `N≥K+1`: `ρ_{N,K}(S_K)=1/16`, `D_N(S_K)−D_K(S_K)=1`. Sharp constants: `C_4=1/16` for `(R_4)`, `C_4^D=1` for `(R_4^D)`. Every `(R_p)`, `p<4`, fails: `|ρ|/(S_K^px_K)=(1/16)3^{(4−p)K}`; every fixed log-improved bound `C S^4x_K/(1+\log_2S)^α` (`α>0`) fails since `(1+K\log_2 3)^α→∞`. This eliminates the `K=40t` sparsity of the report critical tower.
3. **Level-uniformity classification (`PROVED`, Theorem 3).** For `H_vol(a,υ)` datum `γ=a−υ`, block factor `L`, `x_K=L^{-γK}`, exact saturation `S_K^4x_K=1` requires `S_K=L^{γK/4}`. Integral coarse sides for all `K` exist iff `γ/4∈Z` (otherwise minimal level period `τ=denom(γ/4)` in lowest terms: report `γ=19/10` gives `τ=40`; our `γ=4` gives `τ=1`). A piecewise critical positive tower additionally requires `L` not a power of `2`; `L=2` creates orbit collisions (`D_3(2)=15/16∉{0,1}`), while `L=3` is collision-free. The smooth coexistence tower admits `L=2` with translation-invariant profile `G_K(2^{K+d})=Φ(d)`.
4. **Sharp scaling and weight frontier (`PROVED`/`PROVED-CONDITIONAL`, Theorem 4).** For amplitude `c∈(0,1]` (admissible `w_K=cS_K^{-4}≤x_K`):
   `Δ(c)=θ−log(1+e^{-2c})>0`, `J_ex(c)=15θ−16log(1+e^{-2c})+log(1+e^{-32c})`.
   `J_ex(0)=0`, `J_ex'(c)=32/(e^{2c}+1)−32/(e^{32c}+1)>0` for `c>0`, and `J_ex(c)=120c²+O(c³)`; hence `J_ex(c)>0` for every `c>0` (the naive `16Δ(c)−θ` is negative for `c<0.0443`). A single fixed field `w_K≡w` gives `ρ≡0`; nonzero response with `y_K=w_KS_K^4≤1` requires `y_K→c∈(0,1]` and `y_N→0`. For any positive weight `v` on `{2^j}`, if `v(2^K)/16^K→0` then both weighted residual and defect bounds fail at `S_K=2^K` (RHS `→0` vs limits `Δ(c),J_ex(c)>0`). This includes every `K(v)<∞` weight via tail domination `v_j≤Cρ^j`, `ρ<16` (`(ρ/16)^K→0`), and curved-log weights; the monomial `v=S^4` (`p=4`, `K(v)=∞`) is the exact frontier (`v(S_K)x_K=1`; residual bound holds with `C=1`).
5. **Certified constant table (`certify.py`, 371 PASS / 0 FAIL).** Rational interval enclosures, no floating-point assumptions:
   `θ∈[0.693147180559945309417232121458, …459]`, `e^{-2}∈[0.135335283236612691893999494972, …973]`,
   `g_*∈[0.126928011042972496443726806358, …359]`, `Δ∈[0.566219169516972812973505315099, …100]`,
   `J∈[8.366359531711619698158852920139, …140]`, `J_ex∈[8.366359531711632362324402014235, …236]`,
   `log(1+e^{-32})∈[0.000000000000012664165549094095, …096]`,
   `Ddiff(2S_K)→15θ−16log(1+e^{-32})∈[10.397207708398977014609696316344, …345]`,
   `logcosh1∈[0.4337808304830271870264946, …7]` (`Δ=1−logcosh1`, `J=15Δ−g_*`).
6. **Red-team audit (`PROVED` counterchecks).** (i) report Thm 4's limit `Ddiff(R_K)→J` omits `+log(1+e^{-32})` because `G_K(2R_K)=log(1+e^{-32})` is a positive `K`-independent constant, not `→0`; headline `≥J/2` unaffected. (ii) report Rem. 4.2's `Ddiff(2R_K)→15θ` omits `−16log(1+e^{-32})`; exact limit `10.397207708398977…`. (iii) report's local-ratio example remains valid (`M=32>16`, `K≤5/16<∞`), but its subclaim `K_j≤0.065` for `j≥1` is **false**: `K_1≥0.09765>0.065`. Correct bound: `K_j≤(1/16)(1+1/2+1/16+1/512+1/61440)<0.0985`; `K(w)=K_0≤5/16` still holds because `K_0` dominates. All other inherited constants audited here agree.

---

## 1. Objects, operator, exact algebra and certified checks

On a side class closed under `S↦2S`, put `D_N(S)=16logZ_N(S)−logZ_N(2S)`, `TF(S)=16F(S)−F(2S)`. With fixed-cutoff pressures `F_r=lim_{S→∞}S^{-4}\log Z_r(S)`, canonical `G_r=\log Z_r−F_rS^4=o(S^4)`, `ρ_{N,K}=G_N−G_K`, one has exactly `D_N−D_K=Tρ_{N,K}`. On a dyadic orbit `(Tf)_j=16f_j−f_{j+1}`; for weights `w_j>0`, `X_w={f:sup_j|f_j|/w_j<∞}`, `M(w)=sup_j w_{j+1}/w_j`, `K(w)=sup_j w_j^{-1}Σ_{m≥0}16^{-(m+1)}w_{j+m}`. The report/281 theorem (re-audited with exact `Fraction` checks): `T` bounded iff `M(w)<∞` (`‖T‖=16+M(w)`); injective iff `inf_jw_j/16^j=0`; bijective with bounded inverse iff `K(w)<∞` (`‖T^{-1}‖=K(w)≥1/16`, `M(w)≤256K(w)−16`); and `K(w)<∞` iff `w_{j+m}≤Cρ^mw_j` for some `C<∞, ρ<16`, so `⋃_{K(w)<∞}X_w=⋃_{p<4}X_{2^{pj}}`. Sharp residual↔defect constants: `K(w)` and `16+M(w)`; for `w_j=2^{pj}`, `p=0,1,2,3`, `(K,16+M)=(1/15,17),(1/14,18),(1/12,20),(1/8,24)`. Exact-orbit cancellation (`D_N=D_K` all sides + canonical thermodynamic limits, or `ρ∈X_w` with `K(w)<∞`) forces `ρ=0`; the kernel `c16^j` lies in no `K(w)<∞` space.

`certify.py` re-verifies: finite-window `T_J` inverse `(T_J^{-1})_{j,l}=16^{-(l−j+1)}` (`l≥j`) and `T_JT_J^{-1}=I` for `J≤6`; geometric-series identity `K(q^j)=1/(16−q)` for nine rational `q<16`; power table; tail-domination equality `16K(16−1/K)^m=16q^m/(16−q)`; kernel `T(16^j)=0` and `16^j/2^{pj}→∞` for `p<4`.

---

## 2. Level-uniform towers (Theorems 1-2)

### 2.1 Coexistence tower: `a=5, υ=1, L=2, γ=4`, every level `K`

Set `F_0∈R`, `S_0=1`, and for every integer `K≥1`: `S_K=2^K`, `x_K=2^{-4K}`, `w_K=x_K`, `log Z_K(S)=F_0S^4+log(2cosh(w_KS^4))`. Then `F_K=F_0+w_K` exists because `S^{-4}\log(2cosh(w_KS^4))=w_K+o(1)`; `G_K(S)=\log(1+e^{-2w_KS^4})∈(0,\log2)` is canonical. Let `Φ(t)=\log(1+e^{-2t})`; then `G_K(S)=\log(1+e^{-2S^4/S_K^4})`, so on `S=2^j`, `G_K(2^j)=Φ(2^{4(j−K)})` is exactly translation-invariant in `j−K` (no ceilings). Saturation is exact at every `K`: `w_KS_K^4=1` and `w_K=x_K`, room `0`.

Fix `K`, `N>K`, `y_N=(S_K/S_N)^4=2^{-4(N−K)}→0`. At `S_K`: `G_K(S_K)=g_*`, `G_N(S_K)=Φ(y_N)→Φ(0)=θ`, so `ρ_{N,K}(S_K)→θ−g_*=Δ`. At `2S_K`: `G_K(2S_K)=Φ(16)=\log(1+e^{-32})`, `G_N(2S_K)=Φ(16y_N)→θ`, so `ρ_{N,K}(2S_K)→θ−\log(1+e^{-32})`. Hence
`(D_N−D_K)(S_K)=16ρ(S_K)−ρ(2S_K)→16Δ−θ+\log(1+e^{-32})=J+\log(1+e^{-32})=J_ex`,
and at `2S_K`, `(D_N−D_K)(2S_K)→16(θ−\log(1+e^{-32}))−θ=15θ−16\log(1+e^{-32})`.
Choose `N=N(K)` so `y_N≤(θ−Δ)/4`; since `Φ` is increasing, `ρ_{N,K}(S_K)≥Δ−y_N≥3Δ/4`, and `Ddiff(S_K)≥J_ex−32y_N≥J_ex−8(θ−Δ)>4`. Thus `ρ≥Δ/2` and `Ddiff≥J_ex/2` for all `K`. Since `S_K^px_K=2^{-(4−p)K}→0` for every `p<4`, `(R_p)` and `(R_p^D)` fail at every `K`. The same uniform tower satisfies `(R_4)` (residual `O(S^4x_K)` with `C=1`) and `(R_4^D)`.

The calculation works for any `a>υ>0` with `γ=a−υ∈4Z_{>0}`: take `S_K=2^{γK/4}`, `x_K=S_K^{-4}=2^{-γK}`; `Δ,J_ex` are universal. For non-integral `γK/4`, `S_K` is not an integer torus; report `γ=19/10` requires `j_K=ceil(19K/40)` and only `K=40t` gives integral `S_K=2^{19t}` with zero room. `certify.py` checks `K=1..40`: report room has minimum `0`, maximum `≥3.8`, `≥3` values, while `γ=4` room is identically `0`.

### 2.2 Critical positive tower at `s=s_max(4)=2` with every `K`

Take `L=3`, `a=5, υ=1` (`γ=4`), `S_K=3^K`, `x_K=3^{-4K}`, `n_K=S_K3^K=3^{2K}` (integral every `K≥1`). Define on `O_m={2^j3^m:j∈Z}`: `log I_N(2^j3^m)=16^{j}/16` if `j≤0` and `0≤m<N`, zero otherwise. Then `F_N=0`, `G_N=\log I_N=o(S^4)`. Compute `D_N=16G_N(S)−G_N(2S)`:
- `j≤−1`: `16·(16^{j}/16)−16^{j+1}/16=0`;
- `j=0`, `m<N`: `16·(1/16)−0=1`;
- `j=0`, `m≥N`: `0`;
- `j≥1`: both terms zero, so `0`.
Thus `D_N(S)=1_{S=3^m,\,0≤m<N}∈{0,1}` globally. For every `K≥1`, `N≥K+1`: `ρ_{N,K}(S_K)=1/16−0=1/16`, `(D_N−D_K)(S_K)=1−0=1`. For `S=2^j3^m`, `m≥K`, `K≤m<N`: `|ρ_{N,K}(S)|=16^{j−1}=(1/16)S^4 3^{-4m}≤(1/16)S^4x_K`; hence `(R_4)` holds with exact constant `C_4=1/16` (attained at `m=K,j=0`). Also `|Ddiff|≤1` at `j=0` and `1/(S^4x_K)=3^{-4(m−K)}≤1`, so `(R_4^D)` holds with exact constant `C_4^D=1` (attained at `m=K`). For every `p<4`: `|ρ(S_K)|/(S_K^px_K)=(1/16)3^{(4−p)K}→∞`; for every `α>0`: `|ρ(S_K)|/(S_K^4x_K(1+\log_2S_K)^{−α})=(1/16)(1+K\log_2 3)^α→∞`, and the same for the defect value `1`.

**Why `L=3`.** For the piecewise profile `L=2` puts `S_K=2^{γK/4}` on one dyadic orbit: with `γ=4`, `S_1=2,S_2=4=2S_1`; then `D_3(2)=16/16−1/16=15/16∉{0,1}`. `L=3` is the smallest block factor whose powers are non-dyadic, making `O_m` disjoint and the profile single-valued.

---

## 3. Level-uniformity/integrality classification (Theorem 3)

For `γ=a−υ>0`, `L≥2`, `x_K=L^{-γK}`, exact saturation `S_K^4x_K=1` gives `S_K=L^{γK/4}`. Writing `γ/4=r/s` lowest terms, `S_K` is an integer for all `K≥1` iff `s=1`; otherwise the minimal level period is `τ=s` (`S_K` integral exactly when `s|K`). report `γ=19/10`: `τ=40`; our `γ=4`: `τ=1`. For the critical piecewise tower also require `L` not a power of `2`; `L=3` suffices. The smooth coexistence tower needs no disjointness; `L=2` gives `Φ(j−K)`. Hence both obstructions exist at every level once `γ=4`; any `γ∉4Z` leaves sparse levels with non-integral `S_K`, and ceiling rounding makes the room `β_K=4ceil(γK/4)−γK∈[0,4)` oscillate, so `w_K/x_K=2^{-β_K}` never settles. Choosing `γ=4` removes this tower non-uniformity completely.

---

## 4. Sharp coexistence scaling and weight threshold (Theorem 4)

### 4.1 Amplitude classification and corrected defect limit

For `c>0`, `w_K=cS_K^{-4}`. On `S_K=2^K`, `G_K(S)=\log(1+e^{-2cS^4/S_K^4})`. With `N>K`, `y_N=c\,2^{-4(N−K)}→0`:
`ρ_{N,K}(S_K)→Δ(c)=θ−\log(1+e^{-2c})>0`.
At `2S_K`: `ρ(2S_K)→θ−\log(1+e^{-32c})`, and
`(D_N−D_K)(S_K)→J_ex(c)=16Δ(c)−θ+\log(1+e^{-32c})=15θ−16\log(1+e^{-2c})+\log(1+e^{-32c})`.
`Δ'(c)=2/(e^{2c}+1)>0`; `J_ex'(c)=32/(e^{2c}+1)−32/(e^{32c}+1)>0` for `c>0` (since `e^{32c}>e^{2c}`); `J_ex(0)=15θ−16θ+θ=0`; `J_ex''(0)=240`, so `J_ex(c)=120c²+O(c³)`. Hence `Δ(c),J_ex(c)>0` for every `c>0`. The naive `16Δ(c)−θ` is negative for `0<c<0.0443`; the omitted `log(1+e^{-32c})` term (at `c=1` only `1.266416…×10^{-14}`, shifting J in the 15th decimal) restores positivity near `c=0`. `certify.py` certifies `J_ex'(c)>0` for sample `c=1/100,1/10,1/2,1,2` via exact lower bounds `e^{30c}>1`, and encloses `J_ex(1/100)≈0.01194577`, `J_ex(1/10)≈0.86693913`, `J_ex(1/4)≈2.81231137`, `J_ex(1/2)≈5.38502082`, `J_ex(1)=8.366359531711632`, `J_ex(2)=10.106808861714223`, `J_ex(5)=10.396481326011710`.

### 4.2 Scaling classification and weight frontier

Within the admissible class `w_K≤x_K=S_K^{-4}` (`y_K=w_KS_K^4≤1`), with `w_N/w_K→0`: `ρ_{N,K}(S_K)=Φ(y_N)−Φ(y_K)`. If `y_K→0`, both `Φ→θ` and `ρ→0`; if `y_K→c∈(0,1]` and `y_N→0`, `ρ→Δ(c)≤Δ(1)=Δ` and `Ddiff→J_ex(c)≤J_ex(1)=J_ex`; if `y_K→c` and `y_N→dc` (`d∈(0,1)`), `ρ→Φ(dc)−Φ(c)∈(0,Δ(c))`. Thus the worst admissible case is exactly `c=1`, our uniform tower. A single fixed field `w_K≡w` gives `ρ≡0`; nonzero response requires the drift `y_K→c>0` while `y_N→0`.

For any positive weight `v` on `{2^j}` with `v(2^K)/16^K→0`, the weighted residual/defect bounds fail at `j=K` for all large `K` because `|ρ_{N,K}(2^K)|→Δ>0`, `|Ddiff(2^K)|→J_ex>0` while `Cv(2^K)16^{-K}→0`. Every `K(v)<∞` weight satisfies `v_j≤Cρ^j` (`ρ<16`), so `v(2^K)x_K≤C(ρ/16)^K→0`; curved-log weights `w_{a,c}(S)=S^42^{-c(\log_2S)^a}` also fail since `v(2^K)x_K=2^{-cK^a}→0`; generally any `v(2^K)=o(16^K)`. Conversely `v_j=16^j` (`p=4`, `K(v)=∞`) has `v(S_K)x_K=1` and the residual bound holds with `C=1`: for `j≤K`, `|ρ|≤|y_K−y_N|≤16^{j−K}=v_jx_K`; for `j>K`, `|ρ|≤log2≤16^{j−K}`. Thus `p=4` is the exact weight frontier (`T` non-invertible there); all `p<4`/`K(v)<∞` fail.

---

## 5. Red-team audit, errata, and certified checks

| ID | Prior statement | Audit finding | Impact |
|---|---|---|---|
| E1 | report Thm 4: `(D_N−D_K)(R_K)→J=16Δ−θ` | `G_K(2R_K)=log(1+e^{-32})` is a positive `K`-independent constant, not `→0`; exact limit `J_ex=J+log(1+e^{-32})=8.366359531711632…` (diff `1.266416…×10^{-14}`) | headline `≥J/2` unaffected; corrected constant supplied |
| E2 | report Rem. 4.2: at `S=2R_K`, `Ddiff→15θ=10.397207708399…` | exact limit `15θ−16log(1+e^{-32})=10.397207708398977…` (diff `2.03×10^{-13}`) | display correction only |
| E3 | report Thm 2(5): `K_j≤(1/16)(1+1/32+1/4096+1/3840)<0.065` for `j≥1` | **false**: at `j=1`, `w_2/(16w_1)=8/16=1/2`, so `K_1≥(1/16)(1+1/2+1/16)=0.09765>0.065`. Correct bound `K_j≤(1/16)(1+1/2+1/16+1/512+1/61440)<0.0985` | `K(w)≤5/16` still true (`K_0` dominates); counterexample/tail criterion unaffected |
| E4 | report local-ratio `w_1/w_0=32` etc. | re-verified `w=(1,32,256,512,…)`, `M=32`, `K_0≤5/16`; `K_j` corrected as above | none on headline |
| E5 | report/282 constants `Δ=0.566219169516973…`, `J` table, `K(1)=1/15`, `17/15` | all re-verified by rational intervals and finite `T_J` identities; direct defect-level constant remains `1`, not `17/15` | none |
| E6 | report/281 critical tower `K=40t` sparse with `L=3,γ=19/10` | correct, now upgraded to all-level `K≥1` with `γ=4`, `L=3`; `L=2` collision proven (`D_3(2)=15/16`) | stronger counterexample |

Additional certified checks: `Δ=1−logcosh1`, `J=15Δ−g_*=16Δ−θ`, `g_*=θ−Δ`; `logcosh1∈[0.4337808304830271870264946,…7]`; `J_ex=15θ−16g_*+log(1+e^{-32})`; `S_K^4x_K=1` for `K≤24` (coexistence) and `K≤19` (critical); finite-`K` intervals `ρ(20,10)=0.566219169516063…`, `Ddiff(20,10)=8.366359531711632…`, `ρ(60,10)=0.566219169516972…`; small-side `T(S^8)=−240S^8` and coefficient `120`; report `s=8/5` table (`−19/10,−13/10,−7/10,−1/10`) and near-4 `p=19/5,s=149/100` (`−19/500`, room `3/50`) re-verified.

---

## 6. Consumer bridge to `(UPT)⇒(R_0)⇒E`

1. **Conditional bridge (unchanged labels `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`).** Under `(UPT)` - a `K,N,S,h`-uniform Kotecky-Preiss representation on all coarse tori `M=SL^K` for both `A_K^W` and `A_K^W+W_{N,K}`, with `‖W_{N,K}‖_*≤x_K≤ρ_0` - differentiation along `A+tW` and wrapping-cluster summation give `sup_S|G_{K,W}(S)−G_K(S)|≤C_poly x_K`, hence `(R_0)` with `C_0=C_polyA_0`; with `w=1`, `K(1)=1/15` gives defect constant `17C_0` directly from residual, and `E` follows directly by evaluating `D_K(ℓ_0)→0`. The exact-orbit route is unavailable for bare Wilson pairs (`W_{N,K}` generically nonzero), and `(CB0)` two-box data do not imply `(R_0)` (report abstract separation re-verified).
2. **What the uniform towers change.** The coexistence tower (Thm 1) and critical positive tower (Thm 2) are positive canonical families satisfying `H_vol` norm bounds, exact-RG defect algebra, bounded `D_N∈{0,1}`, and thermodynamic limits, yet violating `(R_0)`, every `(R_p)` (`p<4`), every `K(w)<∞` weighted defect/residual bound, and every fixed log-improved endpoint bound - at **every** level `K`, with no ceiling/period non-uniformity. Therefore no argument using only positivity, `H_vol`, canonical subtraction, exact defect algebra and `K(w)<∞` weights can prove `(R_0)` or `(UPT)`; a Wilson-specific non-coexistence/unique-phase/analyticity input (precisely the content of `(UPT)`) is load-bearing. The towers do **not** refute actual Wilson `(UPT)` or `(R_0)`: the tower pressure `F_K(c)=F_0+|c|` has a cusp at `c=0` (`|c|` non-analytic), so both `A` and `A+tW` cannot simultaneously lie in a uniform KP analyticity class; first-order coexistence is excluded by `(UPT)` by design.
3. **Constructive path to `E`.** For actual Wilson the remaining inputs are unchanged: prove `(UPT)` (uniform all-torus polymer control of `A_K^W` and `A_K^W+W_{N,K}`, giving `(R_0)` and `E` directly), or prove a genuine Wilson `(R_p)` for some `p<4`/`K(w)<∞` weighted defect estimate (Smith/Bałaban constants are volume-exponential and defeat every such weight), or prove `(CB0)/(CB1)` directly for `E` without `(R_0)`. No actual-Wilson statement is upgraded here.

---

## 7. Reproducibility and labels

From `[redacted]/yang-mills/the working archive`:
```sh
python3 certify.py > certify.log   # SUMMARY: PASS=371 FAIL=0
```
`certify.py` uses only `fractions.Fraction` (stdlib), deterministic, reads no files. All constants use outward-rounded fixed-grid rational intervals (`Q=10^65`); transcendental checks are enclosed by exact rational bounds, not floats. Sections: S1 constants; S2 operator/weights/finite `T_J`/local-ratio counterexample+erratum; S3 uniform coexistence tower and weighted/curved-log failure; S4 uniform critical positive tower/profile/`(R_4)`,`(R_4^D)`; S5 amplitude classification/positivity; S6 level-uniformity periods/report room table/L-collision; S7 scaling classification/single-field triviality; S8 audit of bridge/transfer constants and report tables.

**Labels.** Exact operator identities, uniform tower constructions, sharp constants, level-uniformity classification and weight-frontier proofs: `PROVED` (abstract functional/positive-partition class). The `(UPT)⇒(R_0)⇒E` bridge and `(CB0)⇒E` implication: `PROVED-CONDITIONAL` on `(UPT)`/`(CB0)` plus the wrapping-polymer Lipschitz step (`PROOF SKETCH WITH GAPS` as a lemma from bare KP axioms, toy-verified). Physical first-order/Ising realization of coexistence: `PROOF SKETCH WITH GAPS`/not SU(2). Actual 4D SU(2) Wilson `(R_p)`, `(R_p^D)`, `(T_p)`, `(UPT)`, `(UCA)`, `(CB0)`, `(CB1)`, seed `E`, mass gap, Clay problem: `OPEN`. No breakthrough claim is made.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
