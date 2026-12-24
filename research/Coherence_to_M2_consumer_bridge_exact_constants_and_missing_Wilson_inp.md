# Coherence-to-M2 Consumer Bridge: Exact Constants and Missing Wilson Inputs

## Summary card

- **Scope:** exact Hilbert-space block algebra and certified arithmetic for the bridge from block-average coherence and weighted coherence to SDPI Gram closure and conditional mass-gap constants. The product-Gaussian sharp coherence theorem (`R_coh(g) <= n'^3` for all mean-zero coarse `g`, sharp constant `C=1`) is a non-gauge product-measure testbed theorem; it is **not** an actual 4D SU(2) Wilson theorem.
- **Labels:** transport identities, SDPI block/Gram closure, exact-product optimizer, seam polynomials, `V_2` arithmetic, and exact checks = `PROVED`/`NUMERICAL`; the implication chain from named Wilson hypotheses to a spectral-gap bound = `PROVED-CONDITIONAL`; all actual-Wilson coherence, weighted, Gram-uniformity, finite-box, limit, and existence inputs = `OPEN`.
- **One-line result:** the sharp `C=1` testbed theorem improves the coherence input constant only inside its product-measure class; on the actual Wilson tower the same conditional chain requires named open hypotheses, and it supplies no input to the independent finite-box thermal route or to constructive existence/OS.

## 1. Exact transport theorem (`PROVED`)

Let `n'=2n` be the fine cube side, `T=n'^{-4} sum_x R_x = [[A,C],[C^*,D]]` with `A,D` positive, and define `L(g)=D_coh(g)/(n'^4 A(g)) in [0,1]`, `W(g)=||sum_x w_x(g)||^2/(n'^8 A(g))`, `kappa=||A^{-1/2} C D^{-1} C^* A^{-1/2}||`, `tau=||D||`, `alpha_D=||D^{-1}||`. Then

    W(g) = R_coh(g) L(g) / n'^4,        W/tau <= kappa <= alpha_D W.

Consequences:
- `R_coh <= C_R n'^3` alone gives `W <= C_R/n'` and `kappa <= alpha_D C_R/n'`. With `n'=2n_{j-1}`, this is `kappa_j <= (alpha_D C_R/2)/n_{j-1}`, so the Gram-closure leakage constant is `K_1 = alpha_D C_R/2`.
- If in addition `L <= C_L/n'`, equivalently weighted coherence `(W)_K: W <= K/n'^2` with `K=C_R C_L`, then `kappa <= alpha_D C_R C_L/n'^2 = (alpha_D C_R C_L/4)/n_{j-1}^2`; the `n^{-2}` branch uses `K_1^{(2)} = alpha_D K/4`.
- Sharpness: the scalar blocks `T=[[1,1/n'],[1/n',2/n'^2]]` (`W=1/n'^2`, `kappa=1/2`, `alpha_D=n'^2/2`) and `T=[[1,1],[1,n'^2]]` (`kappa=1/n'^2`, `W=1`, `tau=n'^2`, `alpha_D=1/n'^2`) show that neither factor can be dropped: weighted coherence without an `alpha_D` bound does not imply M2, and M2 without a `tau` bound does not imply weighted coherence.
- Product-Gaussian quadratic trial `g=c^2-1`: `R_coh=(2/3)n'^3`, `L=3/[4(2n'+1)]`, `A=2+1/n'`, `W=1/[2n'(2n'+1)]`, `kappa=1/(2n'+1)^2`, `n'^2 kappa -> 1/4`.
- Wilson `V_2` flat-face channel: `R_coh^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1) < n'^3`, with `R_coh^{(2)}/n'^3 -> 1^-`; hence actual Wilson coherence must have `C_R >= 1`. The corrected weighted channel quotient is `N_2/(n'^6 A_0) -> 1/64` with `A_0=(n'+1)(n'+3)/n'^2 -> 1`; the older `1/16`, `A_0 -> 1/4` values are stale and must not be used.
- Seam offsets (closed-link 16-offset, fixed-cube convention): per-offset `R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` (`65` at `n'=4`); `16 R_w = 64n'^3-288n'^2+448n'-240 <= 64n'^3`; full fixed-cube row sum `T_full=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`). The raw union `(2n'-1)^4-(2n'-4)^4=2145` at `n'=4` is not the fixed-cube row sum. Row-sum criterion: `R_coh(g) <= max_x sum_y max(G_xy(g),0)/G_xx(g)`; a uniform bound `<= C n'^3` is exactly the missing common-mode/seam input for actual Wilson.

## 2. SDPI Gram closure and conditional mass-gap constants

For positive blocks with `alpha, beta, beta_0, kappa, delta^2` as in the standard SDPI setup: `beta <= beta_0/(1-kappa)` (inequality only; equality fails for a rational 4x4 block) and `delta^2 <= alpha beta kappa` (`PROVED`). Under `alpha <= u_0=1+a`, `beta_0 <= 1+K_0/n`, `kappa <= K_1/n`, `n>K_1`, with `u=u_0+m=1+a+m`, `r=u/m`:

    C_B^*(n) = (1 + K_0/n) (1 + r K_1 / (n - K_1)),

sharp for the scalar-block extremizer. The `n^{-2}` variant uses `C_B^{**}(n)=(1+K_0/n)(1+rK_1/(n^2-K_1))`. Along `n_l=2^l n_0`, the exact product is `Gamma_ex(m)=product_l (1+K_0/n_l)(1+r K_1/(n_l-K_1))` (finite whenever `n_0>K_1`, otherwise start at the first level with `n_l>K_1`). Corollary 102 then yields `BP(n_k,varpi)` with

    varpi = min(1/2, 1/u) / Gamma_ex(m),     m_* = 16 varpi / (625 e^2 ell),     ell = n_0 a_0,

and the repaired diagonal theorem gives `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*`. The literal Corollary 102 ceiling is `8/(625 e^2 ell)`; an exact rational certificate proves `8/(625 e^2) < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 < log(3425/3416)`, so literal Corollary 102 cannot reach the direct-chain constant, while `1/(32 e^2) > 61407/23338112` shows the repaired constant can.

Exact-product optimizer: interior optimum `m*` solves `sum_l s x_l/(1+s x_l) = 1/(1+s)` with `s=u_0/m`, `x_l=K_1/n_l`; boundary `m=1-a` is optimal iff `y S(y) <= (1-a)/2`, where `S(y)=sum_l (2^l+y)^{-1}` and `y = u_0 K_1/[(1-a)n_0]`. At `a=0,n_0=2,K_0=0`: the boundary threshold is `K_1^{*,ex}=2 y_* = 0.5941737946...` with `y_*=0.2970868973...`; `K_1=0.5` gives boundary `m*=1`, `varpi=0.1816863120...`; `K_1=1` gives interior `m*=1.4000636250...`, `varpi=0.0632457319...` (certified lower bound `>0.06324`); the `n^{-2}` branch at `K_1=1` gives `0.2539024...`, and the weighted `V_2` feed `K_1=1/256` gives `0.498699610...`.

If (only as a conditional illustration) the testbed `C_R=1` coherence constant and a uniform `alpha_D` bound held on a dyadic tower with `a=0,K_0=0,n_0=2`, then `K_1=alpha_D/2`:

| `alpha_D` bound | `K_1` | `m*` | `varpi_ex` | `m_* ell` | `m_*^{imp} ell` |
|---:|---:|---:|---:|---:|---:|
| `0.1` | `0.05` | `1` | `0.45241332` | `1.5674e-3` | `3.8267e-3` |
| `0.5` | `0.25` | `1` | `0.30281052` | `1.0491e-3` | `2.5613e-3` |
| `1.0` | `0.50` | `1` | `0.18168631` | `6.2947e-4` | `1.5368e-3` |
| `2.0` | `1.00` | `1.400064` | `0.06324573` | `2.1912e-4` | `5.3496e-4` |

At `C_R=1,n_0=2` the closure requires `K_1<n_0`, i.e. `alpha_D<4`; at `alpha_D>=4` one must start the product at a later level or use a direct bound.

## 3. What coherence feeds and what it does not

The consumer graph has three independent branches:

1. **Block-spin/SDPI gap branch (the only branch fed by coherence):** exact transport `E1` -> coherence-to-M2 `E2` -> Gram closure `E3` -> exact product `E4` -> Corollary 102 / repaired diagonal theorem `E5`. Its open roots are `(WC)` actual-Wilson coherence, `(AD)` uniform fibre margin `alpha_D`, `(L)` denominator decay / `(W)` weighted coherence, `(SO/CM)` seam/common-mode elimination, `(M1)` all-f `beta_0` bound, `(M2)` leakage bound (supplied conditionally by `(WC)+(AD)`), `(M3)` fixed margin `alpha`, `(M4)/(H2)` uniform split inequality on every intermediate non-Wilson tower law, `(H1)` all-tori coarse `BP` (the diagonal-tori version is a known quote), the diagonal limit/nontriviality/regularity package, and existence of a nontrivial OS continuum limit for the gap statement to be nonvacuous.
2. **Finite-box thermal/purity branch (no coherence input):** the Smith `E` condition `D_N(h;ell_0)<=2/137` for all `N>=K`, equivalently the FVC package at a dyadic box, equivalently along-tuning `(B^0)`; a stronger sufficient target is the one-box pressure bound `X <= 1/8192` (`x*` about `3.486e-5`). All are `OPEN` at weak coupling; strong-coupling windows stop near `beta_W` about `0.36` while the crossover is near `2.2`.
3. **Existence/constructive RG branch (no coherence input):** Balaban inputs, exact-shooting/L10 two-loop remainder, `(I1)/(I2)`, UV/OS transfer, the One Cube cube estimate `(D)` along tuning and continuum limit `(E)` with OS axioms and nontriviality. All `OPEN`. Corollary 102's "every continuum limit has a gap" is conditional on such a limit existing and being nontrivial.

A dense reflection-positive all-to-all Gaussian has `R_coh=Theta(n'^4)` (exact `3M(N-V)/(3N-V)`, `720/47` at `N=16,V=1,M=16`), so positivity/reflection positivity/bounded covariance alone cannot give `O(n'^3)`. The product-Gaussian proofs use pathwise independence and exact edge factorization that are absent for the coupled SU(2) Haar Wilson measure; an abelian `U(1)` Villain tower also shows that no "all non-Wilson towers" uniform theorem can hold. Vanishing margin fails, and the sharp no-margin branch with `c=1` is incompatible with the product-Haar lower bound `alpha >= n/(n+1) > 1-1/n`; feasible `c<1` is open.

## 4. Register of missing actual-Wilson inputs (all OPEN)

| Input | Exact statement needed | Consequence if supplied | Current obstruction |
|---|---|---|---|
| `(WC)` | `R_coh(g) <= C_R n'^3` for every mean-zero coarse gauge-invariant `g`, all chaos orders, all dyadic rungs/tower laws | `K_1 = alpha_D C_R/2` (diagonal) | `OPEN`; testbed `C=1` only; `V_2` forces `C_R>=1`; dense Gaussian counterexample |
| `(AD)` | `alpha_D=||D^{-1}|| <= a_0 < infinity` uniformly along the dyadic tower | converts `W` to `kappa` via `kappa <= a_0 W` | `OPEN`; scalar block `S1` shows necessity |
| `(L)` | `L(g)=D_coh(g)/(n'^4 A(g)) <= C_L/n'` for all mean-zero coarse `g` | `K_1^{(2)} = alpha_D C_R C_L/4` | `OPEN`; not implied by diagonal coherence |
| `(W)` | `W <= K/n'^2` uniformly (sharp weighted constant) | `K_1^{(2)} = alpha_D K/4`; high-payoff `n^{-2}` branch | `OPEN`; `V_2` forces `K>=1/64`; 4-edge star gives testbed lower bound `K_W>=1`; `K_W=1/4` refuted |
| `(SO/CM)` | uniform positive seam row sum `<= C n'^3`, or Wilson-specific common-mode elimination | route to `(WC)`/`(W)` | `OPEN`; a nonlocal reflection-positive Gaussian reaches `Theta(n'^4)` |
| `(M1)` | all-f level-uniform `beta_0 <= 1+K_0/n` on every rung/intermediate law | explicit `K_0` in `C_B^*` | `OPEN` |
| `(M2)` | `kappa <= K_1/n` (or direct `K_1/n^2`) on every rung/intermediate law | Gram closure constants | as independent Wilson hypothesis `OPEN`; supplied conditionally by `(WC)+(AD)` |
| `(M3)` | uniform fixed margin `alpha <= u_0=1+a` (with `u=u_0+m`, `m>0`) | `r=u/m`, scalar-sharp closure | `OPEN`; vanishing margin fails; `c>=1` no-margin branch impossible |
| `(M4)/(H2)` | split inequality `S(n_j,n_{j-1};C_A,C_B)` at every rung for all intermediate non-Wilson tower laws, uniform `C_A`, bounded product `C_B` | Corollary 102 across scales | `OPEN`; abelian Villain tower failure; Wilson-specific input needed |
| `(H1)` | coarse `BP(n_0,varpi_0)` on all tori; diagonal version quote `BP(n_0,1/2)` | base of Corollary 102 | all-tori variant `OPEN`; diagonal is a conditional quote |
| limit/regularity | diagonal continuum limit with bounded `Z`/AC regularity and nontriviality | repaired `m_*^{imp}` gap | `OPEN`; not constructed by coherence or Gram bounds |
| thermal wall | Smith `E`, FVC package, or `(P)` `X<=1/8192` | independent gap route | `OPEN`; no edge from coherence |
| existence/UV | One Cube `(D)+(E)` with OS axioms; RG/L10 remainder and UV/OS transfer | makes the gap statement physical | `OPEN`; no edge from coherence |

## 5. Exact checks and reproducibility

All rational identities above (transport/scalar blocks `S1,S2`, product-Gaussian trial, `V_2` formulas and limits, `K_1` factors, scalar-extremizer saturation of `C_B^*`, no-margin benchmark, `625/256`, the exact rational Corollary 102 ceiling certificate, seam polynomials and values) are verified in a self-contained pure-standard-library exact-arithmetic script with **151 PASS / 0 FAIL**; numerical optimizer values are computed at 70 decimal digits and matched to the certified brackets. The script and its logged output accompany this note.

**Final labels:** exact transport/Gram/optimizer/seam/`V_2` identities and checks = `PROVED`/`NUMERICAL`; product-Gaussian sharp `C=1` coherence = `PROVED` in the non-gauge testbed only; conditional consumer chain = `PROVED-CONDITIONAL`; actual 4D SU(2) Wilson coherence, weighted and seam bounds, SDPI Gram uniformity, finite-box thermal inputs, continuum limit/OS existence, and mass gap = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
