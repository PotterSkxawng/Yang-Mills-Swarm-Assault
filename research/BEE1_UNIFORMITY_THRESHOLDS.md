# BEE-1 uniformity thresholds across n, L, beta, and towers

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact scale dictionary for BEE-1 → M1 - `PROVED` (all n, all β, arithmetic).** Let `B_n(L) := n' λ_max(A_n^{-1/2} S_n A_n^{-1/2}) = n' ε_X^{sharp}(n')` be the sharp BEE-1 constant on the fine torus of side `2L` at cube `n'=2n` (`S_n=Σ_x D_x`, `A_n=Σ_x(I-P_T)`, mean-zero coarse `L²`). Then BEE-1 with constant `B` at level `n` gives
   \[
   \beta_0\le 1+\frac{K_{0,n}(B)}{n},\qquad K_{0,n}(B)=\frac{B\,n}{2n-B}=\frac{B}{2-\frac{B}{n}}\quad(0\le B<2n).
   \tag{0.1}
   \]
   `K_{0,n}(B)` is strictly decreasing in `n`. Over all `n≥2`, a uniform `K_0` exists **iff `B<4`**, with the sharp value `K_0=2B/(4-B)` attained at `n=2`; for `B≥4` the first admissible level is `N_min(B)=⌊B/2⌋+1` with `K_0=B N_min/(2N_min-B)` (e.g. `B=4→6`, `B=8→20`, `B=16→72`). For a level-dependent sequence, under `B_n<2n` for all n,
   \[
   \sup_{n\ge2}n(\beta_0(n)-1)<\infty\iff \sup_{n\ge2}B_n<\infty
   \]
   (the direction `⇐` uses `K_n=B_n n/(2n-B_n)≤B_n/2` for `2n≥2B_*`). For a target `K_0=K_*` and starting coarse cube `n0`, the exact allowed window is `B≤2K_* n0/(n0+K_*)`, equivalently `n0≥B K_*/(2K_*-B)` (impossible if `B≥2K_*`). Tables: `tables/table_A1..A3`, `logs/scale_thresholds.log §A`.

2. **All-L findings - `PROVED` + `NUMERICAL` counterexample + `QUOTE`.**
   - `L≤n` (i.e. `n'≥2L`) is **trivial**: every fine cube is the whole torus, the fine exterior is empty, `P'_x=expectation`, so `P'_x(g_x∘c)=0` for mean-zero `g`; `S=0`, `B_n(L)=0`, `K_0=0`. Nontrivial range is `L≥n+1`.
   - **L-monotonicity is FALSE** (`NUMERICAL` counterexample to the natural lifting guess): in the 1D massive Gaussian first-chaos family (`m²=1`), `B_2(3)=1.4545 > B_2(4)=1.1579 < B_2(6)=1.2020`, and the minimal torus `L=n+1` exceeds the `L≥2n+4` plateau by >20% (`n=3: 1.5181 vs 1.3625`; `n=4: 1.5439 vs 1.4559`). Conditional expectations depend on the whole coarse torus, so one cannot reduce L-uniform BEE-1 to `L→∞` or to v7's `L≥2n+4` side condition.
   - **L-uniform BEE-1 is strictly weaker than L-uniform (BL)**: BEE-1(B) gives only `C_∂≤B(L/n)^4` (the `A`-sum can be `(2L)^4‖F‖²`), whereas `BL(C_∂)+BP_f(ϖ)` gives BEE-1 with `B=C_∂/ϖ` independent of L (`PROVED`). For 1D product-block laws `B≤2` holds uniformly for **all** `L≥n+1`, all real `F` (`QUOTE` XAVG_CLASSIFY Thm (0.3)); plugging in (0.1) yields the unconditional consequence `β_0≤1+2/n` (`K_0≤2`) in that model class, though L-uniform full-space (BL) fails there (`QUOTE` report). Actual SU(2) Wilson L-uniform BEE-1 remains `OPEN`.

3. **All-β windows - `PROVED-CONDITIONAL` on (BL), exact rational formulas.** If `(BL)` holds at scale `n'=2n0` with constant `C_∂` (`‖Σ_xD_x‖≤C_∂ n'^3`) and `(BP_f)` holds with `ϖ=ϖ_{n'}(β)=1-α_{n'}(β)` (`QUOTE` v7 Thm 72(i), `ξ=(9/2)|β|<1`), then BEE-1 holds with `B=C_∂/ϖ`, and M1 with `K_0=2B/(4-B)` requires `C_∂<4ϖ`. For target `K_0=K_*`:
   \[
   C_\partial\le \frac{4K_*\varpi}{2+K_*},\qquad
   \beta_{\max}(C_\partial,K_*,n_0)=\frac{4n'^2\alpha_*}{18n'-3+18n'^2\alpha_*},\quad \alpha_*=1-\frac{C_\partial(2+K_*)}{4K_*},
   \tag{0.2}
   \]
   capped by the BP ceiling `α_{n'}(β)<1`: `64/357≈0.17927` at `n'=4`, increasing to `2/9` asymptotically (since `α_{n'}~18c/((1-18c)n')→0`). Exact table: `C_∂=1` allows `β≤16/141≈0.1135` for `K_0=1`, `≈0.1502` for `K_0=2`, `≈0.1684` for `B<4` at `n0=2` (`n0=8`: up to `≈0.2053`); `C_∂=1/2` gives `β≤0.1606, 0.1684, 0.1744` (`K_0=1,2,B<4`). Full `tables/table_B2_beta_max.csv`, `table_B3_Cdelta_max.csv`. Weak-coupling lower bounds on `B`: tiled cover `B_n^lead=(n+1)β²/(16n(n+2))` (max `3β²/128` at n=2, matching `n(β_0-1)=3β²/256` of report) and single-plaquette trial `B_n≥5β²/(16n')+19β⁴/432+…` (`QUOTE` XAVG_SCALING eq.5; asymp. `p=1` coefficient `19β⁴/432`). No unconditional actual-Wilson fixed-window theorem: (BL) itself is `OPEN` at every fixed `β>0`; (0.2) records the exact `C_∂` threshold any future (BL) proof must meet.

4. **Tower-level summability - `PROVED` arithmetic.** Along a dyadic tower with coarse cube sizes `N_j=2^{j-1}n_0` (`j=1..k`, fine `n'_j=2N_j=2^j n_0`), if BEE-1 holds at step `j` with `B_j<2N_j`, then `C_{B,j}=1/(1-B_j/(2N_j))=1+K_{0,j}/N_j` and
   \[
   \Gamma_{i,k}=\prod_{j=i}^k C_{B,j}\le\exp\Big(\sum_{j=i}^k\frac{K_{0,j}}{N_j}\Big)
   =\exp\Big(\sum_{j=i}^k\frac{B_j}{2N_j-B_j}\Big).
   \tag{0.3}
   \]
   **Exact criterion:** `Γ_{i,k}` stays bounded as `k→∞` iff `Σ_j B_j/(2N_j-B_j)<∞` (given `B_j<2N_j`). Consequences: (i) constant `B` gives `O(1)` factors (exact `Γ` table `table_C1`: `B=1,n0=2→1.7314`; `B=3,n0=2→9.5604`); (ii) polynomial growth `B_j≤C j^p` is summable for **every finite p**: `Σ j^p/2^j=1,2,6,26,150` for p=0..4, giving `logΓ≤2C S_p/n0` once `B_j≤N_j`; (iii) under the one-loop tuning `β_j≤s j` (`s=103/400=0.2575`) and any polynomial `B(β)=O(β^q)` (e.g. quartic trial `19β⁴/432`), `B_j=O(j^q)` and `logΓ≤2C S_q/n0` (quartic case: `C=19s⁴/432≈1.93e-4`, `logΓ≤300C/n0≈0.0290` at `n0=2`); (iv) only super-exponential-in-j growth breaks (0.3): `B_j~C2^{θj}` summable iff `θ<1`; `θ=1` diverges; `B_j=o(2^j)` alone is insufficient (needs `ΣB_j/2^j<∞`). Note `B<4` is only the uniform-`n≥2` `K_0` threshold; tower closure tolerates any bounded/polynomial `B_j` as long as `B_j<2N_j`. The real tower blockers remain non-Wilson intermediate laws, uniform `C_A`, and proving `B_j` bounds outside the strong-coupling window, not summability.

5. **Exact all-f finite-block 1D quartic optimization - `PROVED` rational certificates + `NUMERICAL`.** On the periodic 1D chain of `L` blocks (fine `2L` bits, weight `a^{E_2}b^{E_4}` with nearest-neighbour quadratic plus quartic 4-body term, straight-path Z2 block map `c_y=φ_{2y}⊕φ_{2y+1}`, cube `n'=2n`) we construct the **full** `2^L`-dimensional coarse operators `S=ΣD_x`, `A=Σ(I-P_T)` in exact `Fraction` arithmetic and certify `n'λ_max(S,A)` by rational lower (eigenvector) and exact LDLᵀ PSD upper bounds (`L≤4`, absolute `B_low/B_high` gap ≤1e-5; tables/`table_allf_quartic_exact.csv`). Product case `a=b=1` gives exact `B=0` all L,n (as required). Every tested local quartic Gibbs model has small bounded `B_n(L)` (max `1.0281` at `(a,b)=(2,3),L=6,n=2`; all `B_n≪2n`), no uniform-`K_0` counterexample; `B_n(L)` is not monotone in n at fixed L either (e.g. `(2,1),L=4`: n=1:0.1270, n=2:0.0269, n=3:0.0037). This matches p=1 behaviour of local models, in contrast to nonlocal hidden-fibre/RP Gaussian counterexamples (`QUOTE` XAVG_CLASSIFY, XAVG_BLOCKFACTOR: `p=1` fails there for *all* n).

6. **Corrected 1D massive-Gaussian first-chaos audit - `NUMERICAL`.** Correcting the conditional-projection residual matrix (block structure `b_T=a_T`, `b_{T^c}=-K^Ta_T` with `K=C_{c}[T,T^c]C_c[T^c,T^c]^{-1}`) and the conditional-covariance product `C_{:,out}C_{out,out}^{-1}C_{out,:}`, we compute `B_lin(n,L,m²)=n'λ_max(S,A)` (`src/gauss_scan.py`, `logs/gauss_scan.log`): for `m²=1` it increases slowly and appears to converge (`n=1,2,4,8,16`: `0.991, 1.203, 1.456, 1.624, 1.724`, fit `C-a/n` gives `C≈1.83`); for `L≥2n+4` it is L-independent (tested up to `L=48`), while at small L it is non-monotone (item 2); product limit `m²=1e6` reproduces `n'/(n'+1)` exactly (`n=1..4`); at `n=8,m²=1`, `B/16=0.10152` matches report's `ε_X=0.101520`. The linear-in-n growth in the earlier the working archive did not reproduce with the corrected residual/product formulas; R2 should re-check that prototype. (First chaos is a subspace; all-f Gaussian remains open apart from product-block theorems.)

7. **Bottom line for actual SU(2) Wilson.** BEE-1 at fixed `β_W>0` and uniform `K_0` is still `OPEN`; no counterexample found. What E3 adds is the exact scale map: any BL proof with `C_∂(β)` at `n'=4` immediately yields the exact window `β≤β_max(C_∂,K_*,2)` of (0.2); a fixed-window bound must meet `C_∂<4ϖ` (i.e. `<4` at `β=0`, `<155/56≈2.768` at `β=1/8`, `<9/8=1.125` at `β=1/6`); if `C_∂≥4ϖ`, one can only start the tower at `n0>B/2` with larger `K_0`; tower products need only `ΣB_j/(2N_j-B_j)<∞` (polynomial growth harmless); L-uniformity cannot be obtained by monotonicity in L and requires a direct L-uniform bound or the BL+BP route (which costs `(L/n)^4` in the converse direction).

---

## 1. Exact scale dictionary (PROVED arithmetic)

Definitions match `M1_ALLF` §1 and `XAVG_CLASSIFY` (0.1): `S=Σ_x D_x`, `A=Σ_x(I-P_T)`, `B_n(L)=n'λ_max(S,A)` on mean-zero coarse `L²(μ^c)`, `BEE-1` is `S≤(B/n')A`. `XAVG_CLASSIFY` proves this is exactly equivalent to `(X_avg)` with `ε_X=B/n'` and to `p=1` being `sup_n n'λ_max<∞`.

### 1.1 Thresholds for constant B
| B | uniform from n0=2? | K0 (all n≥2) | N_start if B≥4 | K0 from N_start |
|---:|---|---:|---:|---:|
| 1/4 | yes | 2/15 | - | - |
| 1/2 | yes | 2/7 | - | - |
| 1 | yes | 2/3 | - | - |
| 2 | yes | 2 | - | - |
| 3 | yes | 6 | - | - |
| 15/4 | yes | 30 | - | - |
| 4 | no | - | 3 | 6 |
| 5 | no | - | 3 | 15 |
| 8 | no | - | 5 | 20 |
| 16 | no | - | 9 | 72 |

`K0(n,B)=Bn/(2n−B)`, decreasing in n to `B/2`; max at n=2 gives `2B/(4−B)`. For target `K0=K*`, max uniform `B` at starting level `n0` is `2K* n0/(n0+K*)` (`table_A2`): e.g. `K*=1`: `n0=2,4,8,16` allow `B=4/3, 8/5, 16/9, 32/17`; `K*=2`: `B=2, 8/3, 16/5, 32/9`. `N_min(B,K*)=ceil(BK*/(2K*−B))` (`table_A3`).

### 1.2 Sequence/level-resolved form
If at level n the sharp constant is `B_n<2n`, then `K_{0,n}=B_n n/(2n−B_n)` and `β_0(n)≤1+K_{0,n}/n`. Uniform `K_0` over n≥2 ⇔ `sup_n B_n<∞` (proof: if sup B_n=B*<∞ then for n>B*/2, `K_{0,n}≤B* n/(2n−B*)≤B*` up to the finite initial set; conversely `B_n→∞` gives `K_{0,n}≥B_n/2→∞`). If BEE-1 holds only at a single level/setting, its exact maximal `β_0` is `1/(1−B/(2n))`, and `K_{0,n}(B)` is the exact converted constant (no loss beyond the definition of `B_n`).

### 1.3 Weak-coupling leading coefficients (QUOTE+PROVED exact arithmetic)
From the tiled cover `c2(n)=(n+1)/(32n²(n+2))` (earlier working reports): matching `β_0−1≈B/(2n)` gives `B_n^lead=2n c2(n)β²=(n+1)β²/(16n(n+2))`, `n(β_0−1)=n c2(n)β²=(n+1)β²/(32n(n+2))`, max `3β²/256` at n=2 (`B_2^lead=3β²/128`). Note this is a lower-bound-consistent sharp `B` at order β² from the tiled trial; the single-plaquette `X_avg` trial (XAVG_SCALING eq. (5)) instead gives `B_n≥5β²/(16n')+19β⁴/432+O(β⁶)` (the `p=1` asymptotic coefficient `19β⁴/432` is `O(β⁴)` and dominates for large n at fixed small β; crossover at `n'≈(5/16)/(19/432)β^{-2}`).

---

## 2. All-L details (§D of `scale_thresholds.py`, `gauss_L_table.log`)

1. **Trivial wrapping range (`PROVED`).** For `L≤n`, `n'=2n≥2L`; in every coordinate the cube covers the fine torus; fine exterior is empty; `P'_x=E_μ` and `E_μ[g∘c]=E_{μ^c}[g]=0` for mean-zero g; `D_x=0` all x. Checked exactly in the 1D Z2 quartic toy for `L=2,3`, `n=L,L+1` (`logs/checks_extra.log`: `S=0` matrix, `B=0`).
2. **No L-monotonicity (`NUMERICAL` counterexample to the naive lifting argument).** If `L|L'`, lifting an `L`-periodic coarse `g` to `L'` does not preserve `⟨g,Sg⟩/⟨g,Ag⟩` because `P_T` and `D_x` involve conditional laws of all coarse links outside `T(x)`, whose wrap-around correlations change with torus size. 1D massive Gaussian first chaos, `n=2, m²=1`: `L=2:0 (trivial), 3:1.4545, 4:1.1579, 5:1.1733, 6:1.2020, 7:1.1859, 8:1.2028, 10:1.2028`. Minimal nontrivial `L=n+1` is >20% above large-L plateau (`n=1: 1.2000 vs 0.9910`; `n=3: 4:1.5181 vs 1.3625`; `n=4: 5:1.5439 vs 1.4559`). So L-uniform bounds need direct L-independent arguments; checking `L≥2n+4` alone misses `L=n+1`.
3. **Relation to (BL) (`PROVED`).** `BEE-1(B)` at side L: `⟨S⟩≤(B/n')⟨A⟩≤(B/n')(2L)^4‖F‖²` (since `‖g_x‖²≤‖F‖²` and there are `(2L)^4` starts). With `(BL)` normalization `‖S‖≤C_∂ n'^3 = 8C_∂ n^3` in 4D (`n'=2n`), this gives `C_∂≤B(L/n)^4`. Conversely `BL(C_∂)+BP_f(ϖ)` gives `BEE-1(C_∂/ϖ)` independent of L. Thus BL+BP is a sufficient L-uniform route; BEE-1⇏L-uniform BL because of the `(L/n)^4` loss.
4. **Exact product-block L-uniform result (`QUOTE` XAVG_CLASSIFY).** Any 1D product-block law on 2-site blocks with block-local coarse variables satisfies `ε_X≤2/(n'+1)` (`B≤2`) for **all** `L≥n+1`, all n≥2 and all real F; hence by (0.1) `β_0≤1+2/n` (`K0=2`) unconditionally in this class, while L-uniform full-space (BL) fails for the iid block-average Gaussian (report). For iid block-average Gaussian the exact all-L value is `ε_X=1/(n'+1)`, `B=n'/(n'+1)<1`, giving `K0<2/3`.
5. **Gaussian audit (`NUMERICAL`, `logs/gauss_scan.log`, `logs/gauss_L_table.log`, `logs/verify_gauss_formula.log`).** Corrected `B_lin`:
   - `m²=1`: `n=1..16: 0.9910,1.2028,1.3625,1.4559,1.5641(n=6),1.6243,1.6894,1.7240`, concave increasing toward `~1.83`.
   - `m²=4`: `0.8002,1.0078,1.1045,1.1601,1.2216,1.2549,1.2901,1.3084`; `m²=0.1`: `1.3433,1.8284,1.9575,1.9449,1.9647,2.0755,2.1979,2.2643` (correlation length ~3.2 comparable to n; slowly rising).
   - Product limit `m²=1e6`: `n=1..4: 0.666668,0.800001,0.857144,0.888890` vs exact `n'/(n'+1)=2/3,4/5,6/7,8/9`.
   Full-loop and parity-reduced implementations agree to 1e-6 (`verify_gauss_formula.log`), matching report `ε_X=0.101520` at `n=8,m²=1` (`B/16=1.6243/16`).

---

## 3. All-β window dictionary (PROVED-CONDITIONAL arithmetic; `table_B1..B3`)

Let `c=|β_W|/4`, `ξ=18c=(9/2)|β_W|`, `α_{n'}=c(18n'-3)/((1-18c)n'^2)`, `ϖ_{n'}=1-α_{n'}` (v7 Thm 72(i) / XAVG_RP §2.1). Admissible BP_f range: `|β_W|<2/9` and `α_{n'}<1`; worst `n'=4` gives `β<64/357`. `ϖ` increases with `n'` to 1 (`α_{n'}~18c/((1-18c)n')→0`), so larger towers have better constants:

| β_W | ϖ(n'=4) | ϖ(8) | ϖ(16) | ϖ(∞) |
|---:|---:|---:|---:|---:|
| 1/20 | 923/992 | 3827/3968 | 15587/15872 | 1 |
| 1/10 | 283/352 | 1267/1408 | 5347/5632 | 1 |
| 1/8 | 155/224 | 755/896 | 3299/3584 | 1 |
| 1/7 | 91/160 | 499/640 | 455/512 | 1 |
| 1/6 | 9/32 | 81/128 | 417/512 | 1 |
| 64/357 | 0 | 45/92 | 273/368 | 1 |

**Requirement on BL:** for finite target `K_0`, `C_∂≤4K_0ϖ/(2+K_0)`; for bare `B<4`, `C_∂<4ϖ`. At `n'=4` and `β=0`: `C_∂` must be `<4` (`B<4`), `<8/3` for `K0≤4`, `<2` for `K0≤2`, `<4/3` for `K0≤1`. At `β=1/8`: `<155/56≈2.768` (`B<4`), `<155/112≈1.384` (`K0≤2`), `<155/168≈0.923` (`K0≤1`). At `β=1/6`: `<9/8=1.125` (`B<4`), `<9/16=0.5625` (`K0≤2`), `<3/8=0.375` (`K0≤1`).

**Inverse exact window `β_max(C_∂,K_*,n0)`** (formula (0.2), `tables/table_B2_beta_max.csv`): e.g. `n0=2` (`n'=4`):
- `C_∂=1/4`: `β_max=52/303≈0.1716` (`K0=1`), `≈0.1744` (`K0=2`), `≈0.17699` (`B<4`);
- `C_∂=1/2`: `≈0.1606, 0.1684, 0.1744`;
- `C_∂=1`: `16/141≈0.11348` (`K0=1`), `≈0.1502` (`K0=2`), `≈0.1684` (`B<4`);
- `C_∂=2`: only feasible for `K0≥4` (`K0=4: ≈0.1135`, `B<4: ≈0.1502`); for `K0=1,2` impossible at any β because `C_∂≥4K_0/(2+K_0)` at ϖ≤1.
`n0=8` (`n'=16`): `C_∂=1`: `K0=1: ≈0.1782`, `K0=2: ≈0.1978`, `B<4: ≈0.2053`; `C_∂=2`: `B<4: ≈0.1978`. Exact rationals in CSV.

**Caveats.** (i) `(BL)` is unproved for actual SU(2) Wilson at any `β_W>0`; all numbers above are the exact thresholds that any BL constant must satisfy. (ii) BEE-1 at fixed β can hold even if BL fails (product-block example, §2), so these are sufficient, not necessary. (iii) At `β_W` beyond the BP window (`≥64/357` already for n'=4, `≥2/9` asymptotically), BP_f itself is `OPEN` and no conditional window is supplied. (iv) Full `β≤β_0/(1−κ)` still needs M2 (`κ≤K_1/n`) separately; BEE-1 delivers only `β_0`.

---

## 4. Tower-level details (§C of `scale_thresholds.py`, `table_C1..C2`)

Dyadic step `j` (`j=1..k`): coarse cube `N_j=2^{j-1}n_0`, fine cube `n'_j=2^j n_0`, BEE-1 constant `B_j` (`<2N_j`), `C_{B,j}=1/(1-B_j/(2N_j))=1+K_{0,j}/N_j`, `K_{0,j}=B_j N_j/(2N_j-B_j)`. Exact bound (0.3): `logΓ_{i,k}≤Σ_j K_{0,j}/N_j=Σ_j B_j/(2N_j-B_j)` (uses `log(1+y)≤y`).

- **Constant B**: exact product `Γ_{1,k}` converges (e.g. `B=1,n0=2: 1.73137`; `B=3,n0=2: 9.56043`; `B=1,n0=4: 1.73137` because ratio doubles); the bound `exp(ΣK0/N)` is `e^{0.6067}=1.834` vs exact `1.731` (`B=1,n0=2`), tight enough for Cor. 102.
- **Polynomial `B_j≤C j^p`**: `ΣB_j/N_j=2C S_p/n0` with `S_p=1,2,6,26,150` for `p=0..4` (checked exact to 60 terms). If additionally `B_j≤N_j` (i.e. `C≤n0/(2 max_j j^p/2^j)`, with max `=1/2,1/2,9/8,4,81/4` for p=0..4 at `n0=2` allowed `C≤2,2,8/9,1/4,4/81`), then `logΓ≤2C S_p/n0`. **Any finite polynomial growth of `B_j` is harmless for tower summability.**
- **Tuning**: along `β_j≤s j` (`s=0.2575`) with `B(β)=O(β^q)` (quartic asymptotics `19β⁴/432` from XAVG_SCALING eq. (5)), `B_j=O(j^q)` and `Γ` stays bounded: quartic case `logΓ≤300C/n0≈0.0290` at `n0=2` (`C=2138466739/11059200000000≈1.93e-4`). Even v7's worst `β_j≤j+2` gives polynomial growth, hence summable `Γ`.
- **Failure threshold**: `B_j~C2^{θj}` summable iff `θ<1`; `θ=1` diverges (each `x_j=B_j/(2N_j)=C/n0` constant). `B_j=o(2^j)` alone is insufficient (`ΣB_j/2^j` must converge).
- **What remains open**: this is only the tower-product half. `C_{A,j}≤C_A^0` uniform, non-Wilson intermediate laws (`QUOTE` v7 Remark 123), and actual bounds `B_j<2N_j` at every scale (outside strong coupling) are still missing for any unconditional diagonal `(H2)`.

---

## 5. Exact all-f 1D quartic chain (`src/allf_quartic_1d.py`, `logs/allf_quartic_1d.log`, `logs/checks_extra.log`)

**Model.** Fine periodic chain of `M=2L` bits `φ_i∈{0,1}`, spins `s_i=(-1)^{φ_i}`, weight `w(φ)=a^{E_2}b^{E_4}` with `E_2=#{i:s_is_{i+1}=1}`, `E_4=#{i:s_is_{i+1}s_{i+2}s_{i+3}=1}` (positive integer `a,b`; `a=b=1` product). Straight-path Z2 gauge block map `c_y=φ_{2y}⊕φ_{2y+1}`; coarse space full `L²({0,1}^L,μ^c)` dim `2^L`; cube `n'=2n`, `n=1..L-1`; `T(x)` coarse blocks whose path meets `V'_x`. We assemble exact rational matrices:
- `P_T[a,b]=W_b 1_{a_{T^c}=b_{T^c}}/Σ_{b'~a}W_{b'}`;
- `B_x[c,c']=Σ_e w(e,c)w(e,c')/(Z w(e))` (fine conditional expectation on exterior patterns `e`), `S_x=R^T B_x R`, `A_x=R^T diag(μ)R`, `R=I-P_T`;
- `B_n(L)=n'λ_max(S,A)` on mean-zero; rational lower from rounded eigenvector, rational upper from exact `Fraction` LDLᵀ PSD test of `λ_hi A-S` on a mean-zero basis.

**Certified results (L≤4 exact; L=5,6 double precision).** Selected `B_n(L)`:
| (a,b) | L=2: n=1 | L=3: n=1,n=2 | L=4: n=1,2,3 |
|---|---:|---|---|
| (2,1) | 0.105644-0.105646 | 0.124935-0.124936, 0.022093-0.022096 | 0.127049-0.127050, 0.026904-0.026908, 0.003661-0.003666 |
| (1,2) | 0 (exact) | 0.376805-0.376806, 0.416206-0.416208 | 0.245155-0.245156, 0.191330-0.191332, 0 (exact) |
| (2,3) | 0.004356 (exact bound) | 0.779853-0.779854, 0.593075-0.593076 | 0.576168, 0.466068-0.466072, 0.091276-0.091278 |
| (3,2) | 0.036705-0.036706 | 0.483714-0.483716, 0.258247-0.258248 | 0.587802-0.587804, 0.519221-0.519224, 0.184079-0.184080 |

Float `L=5,6` (e.g. `(2,3),L=6: n=1..5: 0.8168,1.0281,0.8333,0.5310,0.1766`; `(2,1),L=5: 0.1273,0.0274,0.0045,0.0005`) and `L=5` for other sets are in `table_allf_quartic_float.csv`; all exact tables/CSV in `table_allf_quartic_exact.csv`. Product `a=b=1`: exact zero for L=2,3,4. `n≥L` (`L≤n` wrapping) gives exact `S=0` for all tested sets (`checks_extra.log`). **Interpretation:** in every tested local 1D quartic model the sharp all-f `B_n(L)` is O(1) and much smaller than `2n`; no uniform-`K_0` counterexample. Nonlocal hidden-fibre/RP Gaussian counterexamples to `p=1` (`XAVG_CLASSIFY` §0.3-0.4, `XAVG_BLOCKFACTOR` §0.3-0.5) lie outside this local class and confirm no generic RP/coarse-law proof exists.

---

## 6. Status, thresholds, and what is open

| Item | Result | Label |
|---|---|---|
| Exact `K0(n,B)=Bn/(2n−B)`; uniform all n≥2 iff `B<4`, `K0=2B/(4−B)`; `B≥4` start `⌊B/2⌋+1` | §1, tables A1-A3 | `PROVED` |
| Sequence criterion: uniform `K0` ⇔ `sup_n B_n<∞` (given `B_n<2n`) | §0.1, §1.2 | `PROVED` |
| `L≤n` trivial `B=0`; L-monotonicity false (counterexample 1D Gaussian); L-uniform BEE⇏L-uniform BL (`(L/n)^4` loss) | §2 | `PROVED` / `NUMERICAL` |
| Product-block 1D: `B≤2` all L≥n+1 ⇒ `K0≤2` (`β0≤1+2/n`); iid Gaussian exact `B<1` | §2.4 (`QUOTE` XAVG_CLASSIFY) | `PROVED` (quoted model theorem) |
| BL+BP_f ⇒ BEE-1 `B=C_∂/ϖ`; exact `β_max(C_∂,K_*,n0)` formula; BP ceiling 64/357→2/9; threshold `C_∂<4ϖ` | §3, tables B1-B3 | `PROVED-CONDITIONAL` |
| Weak-coupling `B_n^lead=(n+1)β²/(16n(n+2))`; `B_n≥5β²/(16n')+19β⁴/432+…` trial | §1.3, §3 (`QUOTE` XAVG_SCALING/report) | `PROVED`/`QUOTE` |
| Tower `Γ≤exp(ΣB_j/(2N_j−B_j))`; exact summability iff `ΣB_j/(2N_j−B_j)<∞`; polynomial/quartic growth summable; threshold `B_j~2^{θj}`, `θ<1` | §4, tables C1-C2 | `PROVED` |
| Exact all-f 1D quartic chain optimizer (`L≤4` rational certificates, `L=5,6` float); local `B_n` bounded | §5, tables | `PROVED` rational + `NUMERICAL` |
| Corrected 1D massive Gaussian first-chaos `B_lin`: bounded/converging in n, L-independent for L≥2n+4, non-monotone small L; exact product limit | §2.5, `logs/gauss_*.log` | `NUMERICAL` |
| Actual 4D SU(2) Wilson: BEE-1 fixed `β_W>0`; uniform `K_0`; (BL) for L-uniform bounds; M2 `κ≤K1/n` | not proved here | **`OPEN`** |
| Uniform-K0 counterexample for actual SU(2) | none found; nonlocal Gaussian/RP counterexamples do not transfer | `OPEN` |

**Quantifier/uniformity map (one line each).** (a) *n*: uniform `K0` breaks as soon as `sup B_n` diverges; `B<4` suffices for all n≥2, otherwise start `N_min(B)=⌊B/2⌋+1`; target `K*` needs `n0≥BK*/(2K*−B)`. (b) *L*: `L≤n` trivial; no monotone reduction in L; L-uniform BL is sufficient but stronger than L-uniform BEE-1 by `(L/n)^4`; product-block B≤2 all L is the only unconditional L-uniform theorem quoted. (c) *β*: BP_f + BL gives exact rational windows (B2); without BL actual SU(2) fixed-β BEE-1 stays open; quartic `19β⁴/432` is only a weak-coupling lower-bound trial. (d) *tower levels*: only polynomial-in-j `B_j` growth is harmless (any finite power), exponential `2^{θj}` is the exact breaking threshold; remaining blockers are non-Wilson intermediate laws, uniform `C_A`, and proving `B_j` bounds at all scales.

---

## 7. Files and reproduce

All in the working archive, pure Python 3 stdlib:
- `src/scale_thresholds.py` → `logs/scale_thresholds.log`, `tables/table_A1_uniform_K0.csv`, `table_A2_Bmax.csv`, `table_B1_varpi.csv`, `table_B2_beta_max.csv`, `table_B3_Cdelta_max.csv`, `table_C1_tower_constant.csv`, `table_C2_tower_poly.csv`. (`python3 src/scale_thresholds.py`; all assertions pass.)
- `src/allf_quartic_1d.py` → `logs/allf_quartic_1d.log`, `tables/table_allf_quartic_exact.csv`, `table_allf_quartic_float.csv`. (`python3 src/allf_quartic_1d.py`; exact zero/PSD assertions pass.)
- `src/checks_extra.py` → `logs/checks_extra.log` (exact `L≤n` wrapping `S=0` checks).
- `src/gauss_core.py`, `src/gauss_scan.py` → `logs/gauss_scan.log` (corrected first-chaos table); `src/verify_gauss_formula.py` → `logs/verify_gauss_formula.log` (full-loop vs parity cross-check); `src/gauss_L_table.py` → `logs/gauss_L_table.log` (small-L/non-monotonicity table).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
