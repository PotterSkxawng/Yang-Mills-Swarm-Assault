# Nonabelian finite-group certification of all-`L` block-spin equivariance, exact coarse actions `A_K`, and `(RG-LIM)` ray tests

## Integrator card

| Field | Entry |
|---|---|
| **Claims / labels** | **PROVED (exact finite-group computation, rational arithmetic).** On the 2D nonabelian `D_4` lattice-gauge testbed (`|D_4|=8`, centre `Z_2`, rational positive class weight `w=(11,7,5,3,2)`), spatial-circle transfer matrices obey the exact composition law `T_S = T_1^S` (`S=1..6`), the centre-sector odd rank-one spectrum `x^3(x-9^S)`, and the exact all-`L` identity `T_{LS}^L = T_S^{L^2}` for `L=2..5`, `S=1,2` (sector-resolved characteristic polynomials and power traces equal). The explicit coarse kernel `A_1=B_L A` built from full fine-configuration fibres (`L=2`: literal `8^2=64`-configuration summation; `L=3`: `8^3=512`-configuration fibre counts) equals `8^{L^2-1} T_L^L`; hence `A_K=B_L^K` is exact and `B_M B_L = B_{LM}` holds as exact matrix powers. **PROVED (exact rational principal-tuning family).** For `w_N(e)=1`, `w_N(g)=ε=σ/N^2` (`g≠e`), the normalized coarse operator along `N_K=2^K N_0` has exact trace `1 + 4((1-ε)/(1+7ε))^{4^K} → 1+4e^{-8σ}` at every finite `K`; alternating `σ_K∈{1,2}` gives distinct limits (ray `(RG-LIM)` fails). **PROVED (exact `Z_q` computation).** `T_S=T_1^S` for `q=2,3,5`, `S=1..3`; coarse fibre factor `q^{L^2-1}`; exact `Z_3` `2×2` fibre pushforward over all `6561` configurations gives strictly positive rational coarse weights. **COUNTEREXAMPLE (finite group).** The non-straight gauge-covariant block map `h'_y=h_y+W` on `Z_5`, `L=2,S=2` sends holonomy `W→3W` and sector `1→3` on all `625` configurations, so straight-path alignment is essential. **OPEN** for actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`. |
| **Scope** | Exact finite-group (`D_4`, `Z_q`) 2D lattice-gauge transfer/coarse-action testbeds and exact rational arithmetic only. No actual 4D SU(2) Wilson theorem, proof, or counterexample is claimed or implied. |
| **Exact constants** | `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `δ = e^c-1 = 1.2207776338377108e-4` (rational enclosure verified); `log 2 > 1/2 > c`; `D_4` weight sum `Σw = 43`, Perron row sums `43^S`, odd-sector eigenvalue `9^S`; explicit coarse kernel scalar `8^{L^2-1}`; `Z_q` coarse factor `q^{L^2-1}`; floor witness `L=3,m=2,s=7/10`: `⌊6s⌋=4 ≠ 3 = 3⌊2s⌋`; `Z_5` non-straight shear `W' = 3W (mod 5)`. |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, no file reads); `checks.log` (**SUMMARY CHECKS=248 FAIL=0; ALL CHECKS PASSED**). |
| **Public one-line summary** | Exact rational nonabelian `D_4` and `Z_q` finite-group testbeds certify all-`L` block-spin transfer/coarse-action equivariance, exact iterated coarse actions and ray `(RG-LIM)` limits, and a non-straight sector-label obstruction. |
| **Opening exploited** | Prior principal-box-limit package: straight-path all-`L` sector equivariance and `(RG-LIM)` ray equivalence; exact finite-group `Z_q` finite-atom principal-box limit and rational block-trace identities; `(FV-LIM)_tr` vs `_inf` split and floor-compatibility criterion; finite-group all-`t` contrast and `t_U` exponent; `D_4` twist/Polyakov verification. |
| **Ledger item moved** | Principal-box limit ledger item `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance: exact computation/certification delivered on nonabelian `D_4` and `Z_q` testbeds (operator-level all-`L` including even `L`, explicit `A_1` fibre kernel, exact `A_K` composition, exact ray `(RG-LIM)` convergence/nonconvergence family, non-straight sector obstruction, floor witness). Actual 4D SU(2) Wilson status remains **OPEN**. |

---

## 1. Setup and exact definitions

All computations use exact rational arithmetic (`fractions.Fraction`), no floating-point certification. They are finite-group testbeds tied to the principal-box block-spin target, not actual 4D SU(2) Wilson dynamics.

### 1.1 `D_4` transfer matrix on a spatial circle

Let `G = D_4 = <r,s | r^4=s^2=1, srs=r^{-1}>`, `|G|=8`, elements `(a,b)=r^a s^b`, centre `z=r^2`. Choose the rational positive class function
`w(e)=11`, `w(r^2)=2`, `w({r,r^3})=5`, `w({s,r^2s})=7`, `w({rs,r^3s})=3`, with `Σ_g w(g)=43`.

On a spatial circle of `S` links, with periodic Euclidean time one-step transfer between spatial link configurations `U=(U_0,…,U_{S-1})` and `V=(V_0,…,V_{S-1})` and temporal links `W=(W_0,…,W_{S-1})`, set plaquette holonomies
`P_i = U_i W_{i+1} V_i^{-1} W_i^{-1}` (indices mod `S`). Gauge invariance makes the kernel depend only on the spatial holonomies `h_U = U_0⋯U_{S-1}`, `h_V = V_0⋯V_{S-1}` up to conjugacy. With the gauge-fixing representatives `U=(1,…,1,h_U)`, `V=(1,…,1,h_V)` define the `8×8` rational matrix
\[
T_S[h,h'] \;=\; \frac{1}{8}\sum_{W_0,\dots,W_{S-1}\in G}\ \prod_{i=0}^{S-1} w(P_i),\qquad h,h'\in G.
\]
The scalar `1/8` is a fixed normalization convention; normalized eigenvalues and all exact identities below are independent of it.

### 1.2 Exact `D_4` identities certified

`checks.py` §2 verifies, with exact rational comparisons:

1. **Spatial composition.** `T_S = T_1^S` for `S=1,…,6` (independent DP evaluation of the `W`-sum equals exact matrix powers). Consequently `T_S` is symmetric, strictly positive, class-invariant in rows and columns, centre-equivariant (`T_S[za,b]=T_S[a,zb]`), and has constant row sum `43^S`.
2. **Centre sectors.** Under `h↦zh`, the `8` holonomy values split into four pairs. On the `χ=-1` sector the characteristic polynomial is exactly `x^3(x-9^S)` for every `S=1..6` (rank one, unique nonzero eigenvalue `9^S`). On the `χ=+1` sector the degree-`4` characteristic polynomial has `43^S` as an exact root (Perron eigenvalue); sector traces add to `Tr T_S`.
3. **All-`L` block-spin identity.** For every `L=2,3,4,5` and `S=1,2` (with `LS≤6`),
   \[
   T_{LS}^{\,L} \;=\; T_S^{\,L^2}
   \]
   as exact `8×8` rational matrices; hence the sector-resolved characteristic polynomials agree, and the power-trace identity `Tr T_{LS}^{pL} = Tr T_S^{pL^2}` holds for `p=1,2,3`. This covers even `L=2,4` and odd `L=3,5` at operator level, beyond the trace/twist tests of the seeds.
4. **Explicit coarse kernel `A_1 = B_L A` from full fine configurations.** On the fine spatial circle of length `L`, let `Q_L(U,V) = T_L[\operatorname{hol}U,\operatorname{hol}V]` on `G^L`. The block-pushforward coarse kernel on the coarse one-link circle is the sum over boundary fibre representatives `U` with product `h`, `V` with product `h'`, and over all `L-1` intermediate fine spatial slices:
   - for `L=2`, literal summation over all `8^2=64` fine configurations gives `T_{\mathrm{coarse}}[h,h'] = 512\,(T_2^2)[h,h']`;
   - for `L=3`, explicit fibre enumeration of all `8^3=512` configurations (64 per holonomy) gives `T_{\mathrm{coarse}}[h,h'] = 8^8\,(T_3^3)[h,h']`;
   in general `T_{\mathrm{coarse}} = |G|^{L^2-1} T_L^L = 8^{L^2-1} T_1^{L^2}`. Thus the exact coarse action `A_1` exists as a positive coarse transfer operator with rational entries; no spectral-only shortcut is used for `L=2,3`.
5. **Coarse action composition and iterates.** As exact matrix powers, `B_M B_L = B_{LM}` because `(L^2)(M^2)=(LM)^2`, and `A_K=B_2^K` has transfer exponent `T_1^{4^K S} = T_S^{4^K}` (checked exactly for `K=1,2,3`, `S=2`). This is the finite-group realization of exact coarse actions `A_K^{(N_0)}` at fixed coarse spacing.

### 1.3 Exact principal-tuning ray `(RG-LIM)` family

Take the rational family `w_N(e)=1`, `w_N(g)=ε=σ/N^2` for `g≠e`. Then `T_N = (1-ε)B_0 + εJ`, where `J=T(1)` is the all-ones `8×8` matrix and `B_0=T(1_{\{e\}})` is the class-average projection (rank `5`, identity on class functions). With Perron eigenvalue `λ_N = Σ_g w_N(g)=1+7ε`, on the class-function space the normalized operator is
\[
R_N = \frac{T_N}{\lambda_N} = P_{\mathrm{const}} + r_N P_{\mathrm{orth}},\qquad r_N=\frac{1-\varepsilon}{1+7\varepsilon}.
\]
Along the ray `N_K=2^K N_0` with `N_0=1` and `M_K=L^{2K}=4^K`, the exact trace is
\[
\operatorname{Tr} R_{N_K}^{M_K} = 1+4\,r_{N_K}^{4^K} \longrightarrow 1+4e^{-8\sigma},
\]
and `checks.py` §3 verifies the exact rational trace formula for `K=1,2,3`, strict contraction of the normalized matrices (`max entry diff 3.903678e-3 → 5.210114e-4`), and that alternating `σ_K∈{1,2}` yields distinct coarse limits (difference `9.368157e-4 > 10^{-4}`), so ray `(RG-LIM)` fails for the alternating tuning. Since the finite-group spatial Hilbert space has dimension `5`, this family has finite atoms: `(CTL)` along the ray holds while `(P)`/`(FV-LIM)_inf` fail, matching the finite-group branch of the seed package.

### 1.4 `Z_q` coarse action and non-straight obstruction

For `Z_q` with rational plaquette weight `w(r)`, the holonomy transfer matrix is the circulant `T_1[g,h]=w(g-h)` and `T_S=T_1^S` is verified by explicit plaquette-chain summation for `q=2,3,5`, `S=1,2,3`. Exact fibre counting gives `q^{L-1}` fine configurations per holonomy and coarse kernel factor `q^{L^2-1}`; the composition exponent identity `L^2M^2=(LM)^2` is exact. For `q=3`, `L=2`, explicit pushforward over all `3^8=6561` fine configurations of the `2×2` torus produces strictly positive rational coarse conditional weights and the exact partition-fibre identity.

For the non-straight gauge-covariant block map on `Z_5`, `L=2`, `S=2`, `h'_y := h_y + W(g) mod 5` (with `W=Σ_x g_x`), exhaustive enumeration of all `5^4=625` spatial configurations confirms `W' = 3W mod 5`; hence sector `1` maps to sector `3≠1`, while the straight-path block map preserves `W`. This certifies at configuration level that same-label all-`L` sector equivariance requires the straight-path aligned block map, not gauge covariance alone.

### 1.5 Floor-compatibility arithmetic

For rational `s`, the exact criterion `⌊Lms⌋ = L⌊ms⌋ ⇔ {ms}<1/L` is verified with exact `Fraction` floors for `s∈{7/10,1/2,2/3,5/3}`, `L∈{2,3,4}`, `m=1..7`. The sharp failure witness `L=3,m=2,s=7/10` gives `T_6=4` and `3T_2=3`, so the exact block-spin step is unavailable at that \(N\). This is inherited arithmetic, re-certified here at operator-testbed level.

---

## 2. What changed for the ledger and what remains open

- **Moved:** the computation/certification side of the principal-box limit item `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance now has an exact rational nonabelian `D_4` operator-level certificate for all straight-path blocks `L=2..5` (including even `L`), explicit fine-configuration coarse kernels `A_1` for `L=2,3`, exact coarse composition/iteration identities, a certified ray `(RG-LIM)` convergence/nonconvergence finite-group family, exact `Z_q` fibre pushforward arithmetic, and an exact `Z_5` non-straight sector-label counterexample. `checks.py` has **248 PASS / 0 FAIL**.
- **Not moved / still OPEN:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, the mass gap, and Clay remain **OPEN**. Finite-group transfer matrices have finite spatial dimension (here `5`), so they cannot prove non-escape `(P)` or construct an actual-Wilson UV-tail obstruction. This report makes no toy-to-Wilson promotion. The floor witness shows exact blocking along generic principal floors fails; no incompatible-floor smoothing argument is supplied here (owned by the floor lane).
- **Relation to sibling lanes:** the analytic ray classification and squarefree separation lane and the Lean finite-core lane address the same ledger item by distinct methods; this report supplies the independent nonabelian exact-computation certificate they can cite, with no duplicate proof claim.

---

## 3. Reproducibility

From this directory:
```sh
python3 checks.py > checks.log
```
Pure Python 3 standard library only (`fractions`, `math`, `itertools`), deterministic, no file reads, no network. Output ends `SUMMARY CHECKS=248 FAIL=0` and `ALL CHECKS PASSED`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
