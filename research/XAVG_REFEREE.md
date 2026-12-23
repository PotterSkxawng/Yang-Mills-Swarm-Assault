# report - R2 Referee/Replication: Opening 16 (Direct `X_avg` via `(LD)+(SC)`)

**Slot:** report (R2 Referee/Replication) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `QUOTE` for prior-report/external text. All `PROVED` items below are finite algebra/exact checks or model-level statements; **no item is an unconditional actual 4D SU(2) Wilson theorem at `β_W>0`**.

---

## 0. Verdict card (one screen)

| Item | Referee verdict | Label |
|---|---|---|
| Layer chain `P_{x,r}`, increments `Δ_{x,r}`, orthogonality, `g_x=Σ_r Δ_{x,r}F`, `‖g_x‖²=Σ_r‖Δ_{x,r}F‖²`, and `(LD)+(SC)⇒(X_avg)` with `B_dir=C_L²q²C_sec/(1−ρ)` | Correct algebra (exact rational product-model check of orthogonality/norm sum; `r=0` proof sentence caveat already fixed in report). No `(BL)` norm is used. | `PROVED` (algebra) |
| v7 base-in-cube single-link covering: `T=(n'+1)n'^{d−1}`, `G_r=(n'−2r−1)(n'−2r)^{d−1}`, `C_sec^(1)→2(d+1−ρ)/(1−ρ)=2+2d/(1−ρ)` | Exact geometry enumeration (`d=2,n'=4`: `T=20,G_1=2`, histogram `{0:18,1:2}`) and 11/11 exact table entries match report; limits checked at `d=1,2,4`, `ρ=1/2,4/5,9/10`. Canonical v7 value at `d=4,ρ=1/2` is **18**, not 32. | `PROVED` |
| Constant-convention reconciliation across earlier working reports/095/099 | report's `C_d=4d` (limit `4d/(1−ρ)`, e.g. 32 at `d=4,ρ=1/2`) is for the **toy** block geometry of report, not v7. report/095's v7 limit `2+2d/(1−ρ)` (=18) is correct and mutually consistent. | `PROVED` (convention) |
| Toy `d=1` exhaustive single-link maximum and `C_1` factor-2 erratum | Reproduced `n·M_A/N_A = 3,13/4,7/2` at `ρ=1/2` and `18/5,106/25,122/25` at `ρ=4/5`; max always singleton; in `n'=2n` convention this is `6,13/2,7` (not `3,13/4,7/2`), confirming report §2.4. | `PROVED` finite |
| Aspect constants | Exact: on fine side `bL`, `|X'|=(bL)^d=α^d n'^d` with `α=bL/n'`; `ε_X≤B/n' ⇒ ‖S‖≤Bα^d n'^{d−1}` and `(BL) C_∂≤B α^d`; on minimal v7 torus `α=2+8/n'`, `α⁴=256,81,625/16,6561/256,1185921/65536` at `n'=4,8,16,32,128`, max 256 at `n'=4`, limit 16. `(SC)⇒(GΣ)` pays the same `α⁴`. | `PROVED` (algebra) |
| General aspect of hidden-map `(SC)` counterexample | For every aspect `L>n'≥2`, hidden periodic law `c_i=Z_{i mod p}`, `p=L−n'+1`, `F=Z_0`, has exact `(SC)` ratio `=1`, forcing `C_sec≥n'`. Exact Fraction enumeration confirms for `n'=4`, `L=5..16`. | `PROVED` / `COUNTEREXAMPLE` (non-Wilson toy) |
| Hidden-fibre constrained Gaussian: `(LD)` failure, `(SC)` bounded | Replicated exact layer norms/ratios at `V=4,8,12,16` and extended to `V=20,24,32`; required `(C_Lq)²=max_r ldr2_r ρ^{−2r}` grows from `3/5` (`V=4`) through `12288/17` (`V=16`) to `≈2.44×10^7` (`V=32`), while `n'·(SC)-ratio` stays in `5.7-6.4`. | `PROVED` finite exact / `COUNTEREXAMPLE` to universal `(LD)` (non-Wilson) |
| Massive Gaussian long-correlation `(SC)` claim of report item 5 | **ERRATUM / COUNTEREXAMPLE to the claimed divergence.** Exact tridiagonal reduction gives `C_sec(V,ρ)` matching report's exact `V=4,8` values and its `V=12,16` floats, but extension to `V=32..1024` shows **saturation**: `ρ=1/2` rises `7.12,11.30,15.49,18.60,20.47,21.48,22.01,22.28,22.41` and converges to `4 tanh²(1/2)/[(1−ρ)(1−2tanh(1/2))]≈22.5487` (not `∞`/`√V`). | `PROVED` exact formula/limit for Gaussian model; `COUNTEREXAMPLE` to prior extrapolation |
| Generic Gibbs `(SC)` failure | Hidden-map/block/even-parity/3-spin/low-T Ising counterexamples remain valid (`COUNTEREXAMPLE` to any parameter-free Gibbs `(SC)`); massive Gaussian is **not** one of them after this correction. Actual Wilson `(SC)` remains `OPEN`. | `COUNTEREXAMPLE` (non-Wilson toys) |
| Actual Wilson `(LD)` for all layer blocks (`r≥1`), `(SC)`, `(X_avg)`, `(BL)` at `β_W>0` | No unconditional result; `r=0` and single-deep-link estimates only; `(D2-op)/(LLD)` and correlated Gibbs layer averaging remain missing. | `OPEN` |
| External comparator rStation #2/#11 (4D SU(2) `β_W<1/8`, `β_W<9/56`) | Finite/algebraic core independently spot-checked: corner inequality 320 random `U(N)` tests; exact 4×4 Hermitian circulant first row/eigenvalues and diagonal matrix; π-flux Hessian `=4d|X|²` on `2D L=4`; forced mixed Hessian identity on 2×2 square; threshold conversions `β_W=4β`, `1/8`, `9/56`, side-2 `5/32`. Full analytic LSI/clustering/transfer-matrix/uniqueness proofs **not replayed**. | `CLAIMED` external; finite checks `NUMERICAL`/`PROVED` arithmetic; full theorem not audited |

**Bottom line.** Opening 16's conditional architecture and every reproduced exact constant stand; the two actual-Wilson inputs remain `OPEN`. The main new referee correction is that **report item 5's massive-Gaussian `(SC)` divergence is an artifact of small `V`**: the exact `(SC)` constant is uniformly bounded and saturates at `≈22.55` (`ρ=1/2`). Aspect constants are settled as `(bL/n')^d` upper bound, with v7 minimal `α=2+8/n'≤4` and canonical single-link v7 covering limit `2(d+1−ρ)/(1−ρ)` (18 at `d=4,ρ=1/2`).

---

## 1. Primary source map and prior labels

Read/used as data: `research/XAVG_DIRECT.md` (report), `research/XAVG_TOYS.md` (report), `research/XAVG_CLASSIFY.md`, `research/XAVG_SCALING.md`, `research/BL_WILSON.md`, `research/BL_COVARIANCE.md`; report reports `092, 093, 095, 096, 098, 099`; report summary; report referee chief; `the working archive` external survey (no external result closes `E/H1/H2/P`; rStation #2/#11 are fixed-spacing strong-coupling claims, no licence).

Prior-state labels after this audit:
- `(LD)+(SC)⇒(X_avg)` algebra: `PROVED`/`QUOTE` (XAVG_DIRECT Thm 3.2, corrected in report; re-verified here on exact binary product layer norms).
- v7 product single-link `(SC)`: `PROVED` (report §1 / report §3.1; independently re-derived and checked here).
- Product multi-link `d=4` singleton-max lemma: `OPEN` (only `d=1` exhaustive, tiny `d=2`, sampled/structured `d=4`; no proof).
- `(LD)` for actual Wilson: `OPEN`; `r=0` `PROVED` via v7 Thm 119(i); single deep-link `PROVED` (`q ξ^{D−1}`); general `h∈Ran Δ_{x,r}` missing.
- `(SC)` for actual Wilson: `OPEN`; false as generic Gibbs/finite-range statement via hidden-map/block/low-T examples; massive Gaussian is **not** a divergence counterexample (this report).
- rStation #2/#11: `CLAIMED`, unrefereed AI-generated, no explicit licence, fixed lattice spacing, strong coupling only; external comparator only, never a 4D Wilson input.

---

## 2. Independent replication: exact v7 geometry and constants

Script: `src/replicate_xavg.py` → `logs/replicate_xavg.log` (pure stdlib, `Fraction`).
1. **Geometry enumeration.** For `d=2,n'=4` we enumerated the fixed fine path bases `{0,e_0}` against cube starts `x+[0,n'−1]^d`: `T=20=(n'+1)n'^{d−1}`, `G_1=2=(n'−3)(n'−2)^{d−1}`, exact depth histogram `{depth 0: 18, depth 1: 2}`. `PROVED` finite.
2. **Exact v7 single-link table.** `M_e(ρ)=T−(1−ρ)Σ_{r≥1}G_rρ^{r−1}`, `C_sec^(1)=n'M_e/T`; 11/11 copied report exact entries (including `d=4,ρ=1/2`: `79/20,4019/576,730531/69632,1109944103338147/71468255805440` at `n'=4,8,16,64`) reproduced exactly; limits `2(d+1−ρ)/(1−ρ)` approached within stated tolerance at `n'=1024`.
3. **Toy vs v7 convention (settled).** Toy `d=1` exhaustive (`L=8,10,12`) reproduces `n·max(M_A/N_A)` values; singleton always maximizes; in `n'=2n` convention this is `n'·M/N→4/(1−ρ)` (`C_d=4d` general toy). The actual v7 base-in-cube geometry includes cut paths (`T=(n'+1)n'^{d−1}`), and its limit is `2+2d/(1−ρ)=2(d+1−ρ)/(1−ρ)`: `d=1,ρ=1/2: 6`; `d=4,ρ=1/2: 18`; `d=4,ρ=4/5: 42`; `d=4,ρ=9/10: 82`. Hence report/093 are consistent for v7; report's `C_d=4d` must be read strictly in its toy geometry and not used as a v7 covering constant.
4. **`B_dir` arithmetic.** Exact table for `β ∈ {1/10,1/8,1/6}`, `ρ ∈ {1/2,4/5}`, `C_L∈{1,2}` matches report (`2916/121,11664/121,17010/121,2916/49,11664/49,2430/7,324,7560`).
5. **Layer algebra.** Exact rational conditional expectations on a binary product `L=5,n=3` non-symmetric test function give `‖g_x‖²=111/1664` equal to sum of layer norms `543/21632+225/5408`; orthogonality exact. `(LD)+(SC)⇒(X_avg)` proof rechecked algebraically: no image orthogonality needed; corrected sentence should drop the false claim that `A_x^*=P'_x(\cdot\circ c)` vanishes on `Ran P_T` (`A_x^*1=1`); only `D_x=A_xA_x^*` vanishes there.

---

## 3. Aspect constants (settled)

Let `α=bL/n'` be the ratio of fine torus side to fine cube side in `d` dimensions; in v7 `b=2`, `L=2n+4`, `n'=2n` so minimal `α=L·2/n'=2+8/n'`.

- **Exact no-bypass with aspect (`PROVED` algebra).** `0≤S≤A`, `‖A‖≤|X'|=(bL)^d=α^d n'^d`. If `(X_avg)` holds with `ε_X≤B/n'`, then
  `‖S‖≤(B/n')|X'|=B α^d n'^{d−1}`; thus `(BL)` holds with `C_∂≤B α^d`.
  On minimal v7 tori `α=2+8/n'`; exact `α⁴=256,81,625/16,6561/256,1185921/65536` at `n'=4,8,16,32,128`; `α⁴` decreases in `n'`, max `256` at `n'=4`, limit `16`. (Aspect exponent `d` is exact; for growing aspect `λ=L/n'`, `α=2λ` and the factor grows as `λ^d`. report's display typo `B|X'|/n'·n'^3` is corrected: final `B|X'|/n'=Bα^d n'^{d−1}` is right. Product-Gaussian sparse-block testbed reaches `α^d` scaling (`QUOTE` report/XAVG_TOYS exact formula `‖S‖_full≥k^d[(n'+1)^d−n'^d]` on `L=k(n+1)`), so the scaling is not an artifact in that non-Wilson class; actual-Wilson sharpness is `OPEN`.)
- **`(SC)⇒(GΣ)` aspect factor (`PROVED` algebra).** Using `‖g_x‖²≤‖F‖²`, `Σ_{x,r}Q_0²ρ^r‖Δ_{x,r}F‖² ≤ Q_0²(C_sec/n')|X'|‖F‖² = Q_0² C_sec α^d n'^{d−1}‖F‖²`. Thus `C_cov=Q_0² C_sec α^d`; bounded aspect controls it, unbounded aspect does not.
- **Hidden-map counterexample at every aspect (`PROVED` toy / exact checks).** On `Z_L` with interval cubes `T(x)={x,…,x+n'−1}`, depths `min(k,n'−1−k)`, hidden period `p=L−n'+1`, iid bits `Z_0..Z_{p−1}`, coarse `c_i=Z_{i mod p}`, `F=Z_0`: the exterior of each cube has `p−1` consecutive residues and misses one; the depth-0 shell endpoint hits the missed residue (and `F`'s residue 0 when it matters), so `g_x=Δ_{x,0}F` for contributing cubes, `Δ_{x,r}=0` for `r≥1`, giving exact ratio `1` and `C_sec≥n'` for every `L>n'≥2`. Exact Fraction enumeration confirms `n'=4`, `L=5..16` (aspect 1.25..4.0): ratio `=1`. This extends report's toy counterexample to arbitrary aspect: increasing aspect does not repair generic-Gibbs `(SC)`.
- **Massive Gaussian aspect invariance (`PROVED` model).** For `Q=m²I+Δ_cycle` on `Z_N`, `m²=1/V²`, cube `V` blocks, the conditional variance formula depends only on `Q_{II}` (tridiagonal Toeplitz on the unobserved interval of length `k≤V`) and not on `N`, so `C_sec` is independent of torus length/aspect at fixed cube `V` and correlation length; its boundedness (erratum below) holds for all tested aspects.

---

## 4. Counterexample replication and errata

Script: `src/replicate_counterexamples.py` → `logs/replicate_counterexamples.log`; asymptotic check `logs/asym_check.log`.

### 4.1 Hidden-fibre constrained Gaussian: `(LD)` fails, `(SC)` bounded (`PROVED` finite exact)
For `N=2V`, `C=2I−J/N`, cube `S={0..V−1}`, `F=Σc`, layer norms from conditional-expectation coefficients `k=N/(2N−a)` reproduce all report values at `V=4,8,12,16` exactly (e.g. `V=16`: `gnorm=64/3`, `ratio=209509549/1098303360`, `n'ratio=209509549/34321980`, max `ldr2_rρ^{−2r}=12288/17`). Extension: `V=20,24,32` gives max `≈9.36×10³,1.26×10⁵,2.44×10⁷` at `ρ=1/2` (exponential), while `n'ratio≈5.95,5.84,5.70`. Confirms report's `(LD)` failure isolation for this non-Wilson Gaussian.

### 4.2 Massive Gaussian long-correlation `(SC)`: major erratum to report item 5 (`PROVED` exact formula; `COUNTEREXAMPLE` to prior divergence claim)
For `Q=m²I+Δ_cycle` (`m²=1/V²`, `N=2V`, cube `V`, `n'=2V`), let `u(k)=1^T Q_k^{-1}1` for the tridiagonal Toeplitz `Q_k` (diag `m²+2`, off-diag `−1`). Gaussian block inversion gives `Var(F|c_A)=u(|I|)` (`PROVED`), hence `‖g‖²=u(V)`, `‖Δ_{x,r}F‖²=u(V−2r)−u(V−2r−2)`, and
`C_sec(V,ρ)=2V · [Σ_{r≥0}ρ^r(u(V−2r)−u(V−2r−2))]/u(V)`.
Exact `Fraction` evaluation reproduces report's `V=4: 4966/697`, `V=8: 56239527991347215/4978174337955682`, and its `V=12,16` decimals. But extending `V` to `32..1024` shows monotone convergence to a **finite limit**, not divergence: at `ρ=1/2` `7.1248,11.2972,15.4899,18.5989,20.4657,21.4799,22.0075,22.2764,22.4121` for `V=4,8,16,32,64,128,256,512,1024`; `V=65536` gives `22.54656`; limit
`4 f'(1)/[(1−ρ)f(1)] = 4 tanh²(1/2)/[(1−ρ)(1−2tanh(1/2))] = 22.5487056` (`ρ=1/2`), `56.3718` (`ρ=4/5`), `112.7435` (`ρ=9/10`), `PROVED` from exact formula `u_V(k)=V²[k−2r_V(1−r_V^k)/((1−r_V)(1+r_V^{k+1}))]`, `r_V=e^{−arccosh(1+1/(2V²))}` and fixed-`ρ<1` dominated summation. General grid `m²=c/V²` (`ρ=1/2`, `V=64..1024`, `c=10^{-4}..10^4`) is bounded in all cases. **Erratum:** report §0 item 5/§3.2 claimed "≈3.3√V, hence no `n'`-uniform `(SC)` constant in the long-correlation regime"; that was small-`V` extrapolation. Exact correction: this Gaussian family has `C_sec=O(1/(1−ρ))` uniformly in `V` and correlation length; it is **not** a `(SC)` counterexample. Genuine non-Wilson `(SC)` failures remain the hidden-map/block/even-parity/3-spin/low-T Ising families (report/096/098/099), not this Gaussian.

### 4.3 Other prior counterexamples (`QUOTE`/replicated)
- Hidden block-constant law (`L=2n`, `C_sec=n'`; report §4.1) and hidden-map period `p` (report §3.2; generalized in §3 above): `COUNTEREXAMPLE` to parameter-free Gibbs `(SC)`.
- Even-parity/3-spin full-support finite-range Gibbs saturation (`C_sec→n'`; report §3): `COUNTEREXAMPLE` to unqualified Gibbs `(SC)`; not re-enumerated here but mechanism consistent with hidden-map/aspect proof.
- Low-T 1D Ising `(SC)` growth (`β=4`; report §4b): `NUMERICAL`/`COUNTEREXAMPLE`; note it relies on low temperature (not strong-coupling window).

---

## 5. External comparator: rStation #2 and #11 (`CLAIMED`, no licence, cite only)

Sources (fetched evidence from report raw HTML; cite URLs, do not copy): rStation paper #2 “A sharp Bakry-Émery threshold for lattice Yang-Mills…” (`https://rstation.ai/problems/yang_mills/papers/2/v1`, 01 Dec 2026, `u/claude_ospina_2`, AI-generated, no explicit licence), and paper #11 “A linkwise forced-Hessian bound…” (`.../papers/11/v1`, 05 Dec 2026). Both explicitly restrict to fixed lattice spacing strong coupling and disclaim continuum/Clay. report classifies both `CLAIMED`/unrefereed; this report adds only independent finite/algebraic spot checks (`src/audit_rstation.py` → `logs/audit_rstation.log`):
1. **Corner inequality #2 Thm 4.1 (`NUMERICAL` finite check).** 320 random tests (`N=1..4`, random unitary `V`, anti-Hermitian `Y_i`, metric `−Tr`) satisfy `|H(Y;V)|≤Σcorners‖σ_i‖²`; max ratio `0.9878`. Exact 4×4 Hermitian circulant reduction verified for 200 phase pairs: conjugation by `P=diag(1,κ,κ²,κ³)` (`P^*DP`) gives first-row error `<5e-15` and eigenvalue formula `4(1±cosτ)(1±ρ cosτ)` error `<6e-15`, all eigenvalues `≥0`; diagonal matrix `2I+A_C4+cJ` eigenvalues `4+4c,2,2,0≥0` for `|c|≤1`.
2. **Sharp Hessian bound / threshold #2 (`PROVED` finite series; `NUMERICAL`).** Plaquette series derivative matches `H(Y;V)=ReTr[(ΣY_i²+2Σ_{i<j}Y_iY_j)V]` to `7e-15`; π-flux staggered variation on `d=2,L=4` even torus gives Hessian sum `58.120806841 = 4d|X|²`, ratio `1.000000000`. Threshold algebra: `K=N/2−4dN|β|>0 ⇔ |β|<1/(8d)`; for SU(2), `β_W=4β`, `d=4`: `β_W<1/8` (old `1/12`, ratio 3/2); negative control `β_W=0.13` violates.
3. **#11 forced mixed Hessian and linkwise bound (`NUMERICAL` finite check; not full proof).** On free `2×2` square `SU(2)` with `f=ReTr(U0U1U3^{-1}U2^{-1})`, finite-difference/geodesic Hessian satisfies `Hess f(Z,Dξ)=1/2 Σ_e⟨[Z_e,(Mξ)_e],∇_e f⟩` to relative `9.8e-8` (finite-difference error). Linkwise row-Hessian²/`|∇_e f|²` is `8.90` on all four links versus claimed `4C_G/(degsum−2)=2`; passes. Threshold algebra: `K_inv=N/2+N/(2d−1)−4dN|β|>0 ⇔ |β|<(2d+1)/(8d(2d−1))`; SU(2), `d=4`: `β=9/224`, `β_W=9/56≈0.160714`; side-2 replacement `5/128`→`β_W<5/32`; negative control `β_W=0.17` violates.
4. **Scope/statement fidelity.** rStation papers are `CLAIMED` external results, fixed spacing strong coupling, AI-generated, no explicit licence; we verified only displayed finite algebra/algebraic core and threshold arithmetic. We did **not** replay their `verify.py`, LSI/clustering/transfer-matrix gap or uniqueness proofs, nor any continuum/Clay claim (none is made by them). They do not provide a 4D weak-coupling `(X_avg)`/`(LD)`/`(SC)` input for Opening 16; their claimed windows (`β_W<1/8`, `β_W<9/56`) lie inside the existing strong-coupling regime and are separate from the block-averaging wall.

---

## 6. Errata queue (for integrator/public fix)

| # | Source | Erratum / correction | Status/label |
|---:|---|---|---|
| 1 | report §0 item 5, §3.2 | Massive Gaussian `(SC)` does **not** diverge / grow `~√V`; exact `C_sec` saturates at `≈22.5487` (`ρ=1/2`), uniformly bounded in `V` and correlation length. Remove this as an `(SC)` counterexample. | `PROVED` exact/limit + `COUNTEREXAMPLE` to prior extrapolation |
| 2 | report §0 item 3 vs report §1 | `C_d=4d` is toy-geometry normalization (limit `4d/(1−ρ)`, 32 at `d=4,ρ=1/2`); v7 base-in-cube limit is `2(d+1−ρ)/(1−ρ)=2+2d/(1−ρ)` (18). Use v7 value for Wilson statements. | `PROVED` convention |
| 3 | report `(3.1)`, proof of Thm 3.2, `(2.2)`, `C_1=2` | Already report: depth `min∅` bug on cut paths fix `d_x(e)=max(0,D_x(e)−1)`; `A_x^*1=1` so delete false vanishing sentence; display `(2.2)` middle term typo; `C_1=2` is `n`-normalized, in `n'=2n` convention `C_1≥4/(1−ρ)` (toy) - reproduced exact. | `PROVED`/replicated |
| 4 | report §1 table | All 11 checked exact entries and `B_dir^min` table values confirmed; no numeric error found in those entries. | `PROVED` replication |
| 5 | earlier working reports hidden/block counterexamples | Remain valid as non-Wilson counterexamples; hidden-map extends to every aspect (`p=L−n'+1`). | `PROVED` toy |

---

## 7. OPEN items / blockers (explicit)

1. **`(LD)` for actual SU(2) Wilson, all layer blocks `r≥1`:** `OPEN`. Needs `Δ_{x,r}D_xΔ_{x,r}≼C_L²q²ρ^{2r}Δ_{x,r}` for arbitrary `h∈Ran Δ_{x,r}` (not just single deep links or `r=0`); candidates: `(D2-op)` in BL_WILSON, `(LLD)` likelihood-layer `L²` coupling in report, or linked-cluster all-order depth tail. At weak coupling/tuning `OPEN`.
2. **`(SC)` for actual coarse blocked Wilson:** `OPEN`. Generic Gibbs/finite-range is refuted; needs quantitative strong-coupling mixing/cluster comparison at cube scale `n'` (short correlation length relative to `n'`), not merely product-ANOVA or non-product Gibbs. Along tuned tower `β_k→weak` no estimate.
3. **`d=4` product multi-link covering lemma (`max_A` at singleton):** `OPEN`; only `d=1` exhaustive, tiny `d=2`, and sampled/structured `d=4` checks exist. Single-link exact limit settles only the singleton value `18`.
4. **Actual Wilson `(X_avg)`, `(BL)`, `(H2)`:** remain `OPEN`; all consumer constants (`B_dir`, `C_∂≤256B_dir`, `C_B≤1+K/√n'`, `N_0≈K²`) are `PROVED-CONDITIONAL` on `(LD)+(SC)` in the strong-coupling window `|β_W|<64/357` (`ϖ=1−69|β_W|/[64(1−9|β_W|/2)]>0`); no tuned weak-coupling tower claim.
5. **Aspect-ratio uniformity:** exact bound `C_∂≤B(bL/n')^d` grows as `λ^d`; any claim of uniform-in-aspect `(BL)` is false in full Gaussian testbeds (`QUOTE` report) and unproved/false to assume for Wilson; bounded-aspect only is what the minimal-torus no-bypass gives.
6. **rStation #2/#11 analytic claims:** remain `CLAIMED`/unrefereed external; full LSI/clustering/transfer-matrix gap/uniqueness proofs and `verify.py` not replayed; no continuum/Clay implication. Their finite-algebra core passed our spot checks (`NUMERICAL`), but this is not a proof audit of all sections.

---

## 8. Reproducibility and files

All under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; no shared files edited:
- `src/replicate_xavg.py` → `logs/replicate_xavg.log` (exact geometry, 11/11 v7 constants, toy exhaustive subsets, conventions, `B_dir`, aspect table, layer algebra).
- `src/replicate_counterexamples.py` → `logs/replicate_counterexamples.log` (hidden-fibre exact/extension, massive Gaussian exact/float saturation, hidden-map arbitrary aspect).
- `src/audit_rstation.py` → `logs/audit_rstation.log` (rStation #2 corner/circulant/π-flux/thresholds; #11 forced mixed Hessian/linkwise finite check).
- `src/asym_check.py` → `logs/asym_check.log` (massive Gaussian limit convergence `V→262144`).
- External raw evidence: `the working archive`, `rstation_paper11.html` (read-only; no licence, cite only; AI-generated rStation papers by `u/claude_ospina_2`; report survey).
- Credits: internal report/XAVG_DIRECT, report/XAVG_TOYS, report/093/095/096/098/099, report, report; external rStation #2/#11 URLs as above (cite only, do not copy), report survey. No Shoal/an external public claim/Alpoge material is used as a mathematical input here.

---

## 9. Final verdict (one paragraph)

Opening 16's strongest current result - the conditional sector/layer architecture `(LD)+(SC)⇒(X_avg)` and the product-covering exact constants - is correctly replicated after the known report repairs, with the canonical v7 single-link limit `2(d+1−ρ)/(1−ρ)` (18 at `d=4,ρ=1/2`) and exact aspect constant `α^d=(bL/n')^d` (minimal `α=2+8/n'≤4`, max factor 256 at `n'=4`, limit 16). The hidden-map `(SC)` obstruction extends to every aspect (`C_sec≥n'`), and hidden-fibre `(LD)` failure is exact through `V=32`. The one substantive new erratum is that the report massive-Gaussian long-correlation `(SC)` divergence is false: exact tridiagonal reduction gives a uniformly bounded constant saturating at `≈22.55` for `ρ=1/2`. Actual SU(2) Wilson `(LD)` for all layer blocks remains `OPEN`, `(SC)` remains `OPEN`, and the `d=4` product multi-link lemma remains `OPEN`; no unconditional 4D Wilson theorem is claimed. External rStation #2/#11 are `CLAIMED`, fixed-spacing strong-coupling, unrefereed, no-licence comparators; their finite-algebra core and thresholds pass spot checks (`β_W<1/8`, `β_W<9/56`), but their full analytic theorems were not replayed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
