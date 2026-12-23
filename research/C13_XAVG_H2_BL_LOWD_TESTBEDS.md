# Low-dimensional X_avg/H2/BL testbeds, an L,n-uniform p=1 theorem for 1D Ising, and hidden-holonomy pinning

**Scope.** Block-averaging route to the mass gap: the averaged exterior-information inequality `(X_avg)`, the boundary-layer norm `(BL)`, the split Hilbert-space inequality `(H2)`, and hidden-holonomy pinning. All positive theorems below are exact statements for 1D Ising product blocks, 2D Z2 gauge tubes, or cyclic-Ising row ladders. Actual 4D SU(2) Wilson `(X_avg)`, `(BL)`, `(H2)` and pinning remain open; no 4D Wilson or Clay claim is made.

**Labels.** `PROVED` = complete proof in the stated model/abelian or toy class or exact rational certificate; `PROVED-CONDITIONAL` = named unproved input; `NUMERICAL` = floating-point finite computation; `COUNTEREXAMPLE` = explicit refutation in the stated class; `OPEN` = not settled.

---

## 0. Exact operator frame

Let `mu'` be a fine probability law, `c` a block map, `mu^c = c_* mu'`, `U F = F o c`, `P'_x` the fine conditional expectation given the exterior of a fine cube `V'_x`, `T(x)` the coarse variables whose fine supports meet `V'_x`, and `P_T = E_{mu^c}[ . | c_{E\T(x)}]`. Put

```
M_x = U* P'_x U,   D_x = M_x - P_T = (I-P_T) M_x (I-P_T) >= 0,
S = sum_x D_x,     A = sum_x (I-P_T).
```

Then for every coarse `F` with `g_x = (I-P_T)F`,

```
<F, D_x F> = || P'_x(g_x o c) ||^2_{mu'},    <F, A F> = sum_x ||g_x||^2_{mu^c},
E'_{n'}(F o c) = n'^{-1} <F, (A-S) F>,     (X_avg)(eps_X)  <=>  S <= eps_X A.
```

Universally `0 <= D_x <= I-P_T`, hence `0 <= S <= A` and the trivial `(X_avg)(1)` always holds; the content of `p=1` is `S <= (B/n')A` with `B` uniform. The split `(H2)` inequality `Var(f|c)/C_A + E^c_n(F_f)/C_B <= E'_{n'}(f)` is, on `L^2(mu') = H + V` with `H = Ran U`, exactly the positive-semidefinite operator inequality `C_A^{-1} Pi_V + C_B^{-1} T_c <= L'`; sharp constants are the Schur-complement quantities `C_A^{min} = 1/lambda_min(S_V)` and `C_B^{sep} = lambda_max((U* S_H U)^{-1} L_c)`.

On the minimal-side torus, `p=1` with constant `B` implies `(BL)` with `C_partial <= B(2+8/n')^4 <= 256 B` (limit `16 B`); at general aspect `C_partial <= B(2L/n')^4`, which is not `L`-uniform. Thus the normalized average inequality is strictly weaker than uniform `(BL)` at growing aspect.

---

## 1. New theorem: L,n-uniform p=1 X_avg for 1D Ising product blocks

**Model.** Periodic fine Ising chain of `M=2L` spins `sigma_i in {+1,-1}`, weight `prod_i (1 + t sigma_i sigma_{i+1})` with `t = tanh beta in (0,1)`, `y=t^2 in (0,1)`. Coarse blocks `B_y={2y,2y+1}` (`y in Z_L`), `c_y = sigma_{2y} sigma_{2y+1}`. Fine cube side `n'=2n`, `1 <= n < L`; `T(x)` has size `n` for aligned/even `x` and `n+1` for offset/odd `x`.

**Lemma 1 (exact single-cube rank-one contraction; proved in the archive).** For every cube translate `x`,

```
D_x <= R_x (I - P_T),
R_x = y^p S_m(y) S_q(y) / ( S_{p+q}(y) S_{m+p}(y) ),    S_k(y)=1+y+...+y^{k-1},
```

with `(m,p,q)=(n,n+1,L-n-1)` for aligned/even `x` and `(m,p,q)=(n+1,n,L-n)` for offset/odd `x` (q=0 gives R_x=0). Also `rank(D_x)=2^{L-|T(x)|}`.

Proof structure. Conditioned on the coarse exterior `c_{T^c}`, gauge the block signs in `T` to `+1`; only the product character `C_T = prod_{y in T} c_y` couples to the pair `u` of boundary fine spins. The joint law of `(C_T,u)` is `P(C,u) proportional to (1+Ca)(1+Cub)(1+uc)` with `a=t^m`, `b=t^p`, `c=t^q`; its determinant numerator is `4b(1-a^2)(1-c^2)` while the two marginals have products `(1-a^2)(1-b^2c^2)/(4(1+abc)^2)` and `(1-c^2)(1-a^2b^2)/(4(1+abc)^2)`. The squared correlation ratio is therefore `R_x = b^2(1-a^2)(1-c^2)/[(1-b^2c^2)(1-a^2b^2)] = y^p S_m S_q/(S_{p+q}S_{m+p})`. The rank formula follows because on each fixed exterior fibre the innovation is a single rank-one direction along `C_T`.

**Theorem 1 (`PROVED`).** For every `beta>0`, every `L>=n+1`, every `n>=1`,

```
R_x <= y^{p_x},   p_even=n+1, p_odd=n,   hence   S <= y^n A,
epsilon_X(L,n,beta) <= tanh^{2n}(beta).
```

Consequently, for every fixed `beta in (0,infty)`,

```
sup_{L>=n+1} n' epsilon_X  =  sup_L 2n epsilon_X  <=  2n tanh^{2n}(beta)  <=  2 / (e log(1/tanh^2 beta))
                               =  1 / (e log coth beta)  =:  B(beta) < infty,
```

uniformly in `L` and `n`. More strongly, `epsilon_X` decays exponentially in `n'` at fixed `beta`, so `n'^p epsilon_X` is bounded in `L,n` for every `p>=0` at fixed `beta`. As `beta -> infty`, `B(beta) ~ e^{2 beta}/(2e)` diverges; the theorem is not uniform in `beta`.

Proof. In Lemma 1, `S_q/S_{p+q} <= 1` and `S_m/S_{m+p} <= 1`, so `R_x <= y^p`. For aligned cubes `p=n+1` and for offset cubes `p=n`; summing `D_x <= R_x(I-P_T) <= y^n(I-P_T)` over the `2L` translates gives `S <= y^n A`. For the maximization, set `u = n log(1/y) > 0`; then `n y^n log(1/y) = u e^{-u} <= 1/e`, i.e. `2n y^n <= 2/(e log(1/y))`. Since `log coth beta = (1/2) log(1/y)`, the displayed `B(beta)` follows. QED.

**Remark.** Prior archive work proved `epsilon_X <= min(tanh^2 beta, 2/3)` and listed the `L`-uniform `p=1` bound as open because it did not retain the `n`-dependence `y^p`. The same closed form gives the sharper `y^n` above at no extra cost. The constant `2/3` remains sharp as a supremum over `L,n,beta` (at `n=1`, offset cubes, `L -> infty`, `beta -> infty`), while at fixed `beta` the bound decays exponentially.

---

## 2. All-L BL divergence in the same model

Let `chi(c) = prod_y c_y`, so `||chi||=1`. The exact coarse law is

```
mu^c(c) = 2^{-L} prod_y(1+t c_y) (1+t^L chi(c)) / (1+t^{2L}),
```

and for every `beta>0`, `n>=1`,

```
lim_{L -> infty} <chi, S_L chi>/L = q_n(t)
 = t^{2n} [ (t-t^{2n+1})^2 + (1-t^{2n+2})^2 ] / (1-t^{4n+2}) > 0,
a_n(t) := lim_L <chi, A chi>/L = 2 - t^{2n} - t^{2n+2} in (0,2).
```

The numerator identity `N_n(t) = 2t(1-t^{2n+1})^2 + 2t^{2n+1}(1-t)^2 + (1-t)^2(1-t^{2n+1})^2 > 0` is exact. Hence `||S|| >= <chi,S chi> = L(q_n(t)+o(1)) -> infty`, so no `L`-uniform `(BL)` constant exists for any `beta>0` and fixed `n`.

Combining with Theorem 1 gives a sharpened local interacting separator: at every fixed `beta>0` and `n`, uniform `(BL)` fails linearly in `L`, while `(X_avg)` holds with `epsilon_X <= tanh^{2n}(beta)`, which is `O(1/n'^p)` for every `p` (not only `p=1`). The limit ratio on the dominant global mode is `q_n(t)/a_n(t) in (0,infty)`, independent of `L`. Uniform-in-`L` full `(H2)` constants for this interacting model remain `OPEN`.

---

## 3. Low-dimensional separator table (exact constants)

| Testbed | `(BL)` | `(X_avg)` | Exact constants / labels |
|---|---|---|---|
| 1D Ising product-block, `beta>0` | fails all `L`: `||S|| >= L(q_n+o(1)) -> infty` | holds `p=1`, stronger exponential decay | `epsilon_X <= tanh^{2n} beta`; `n' epsilon_X <= 1/(e log coth beta)`; `q_n(t)>0`; `PROVED` |
| 1D iid block-average Gaussian | fails all `L`: `||S|| >= floor(L/(n+1)) -> infty` | holds sharply | `epsilon_X = 1/(n'+1)` exact; `p=2` fails; RP scalar separator; `PROVED` |
| 2D Z2 gauge tube `L_x x 2`, coarse `L_c x 1`, `n'=2`, `m=tanh beta` | fails linearly in `L_x` | holds exactly | `delta(m)=m^4/(1+m^4+m^8)`; `S=delta A` on even subspace, `0` on odd; `epsilon_X=delta`; `||S||=2 L_x delta`; `C_partial=L_x delta -> infty`; `PROVED` |
| 2D Z2 tube at `m=1/2` | fails | holds | `delta=16/273`; `||S||=128/273, 64/91, 256/273, 320/273` at `L_x=4,6,8,10`; exact rational certificates; `PROVED` |
| boundary-rank shortcut | n/a | n/a | `rank(D_x)=2^{L-|T(x)|}` in 1D (`8/4` at `L=4,n=1`; `32/16` at `L=6`); `rank <= q^2=4` is false; `COUNTEREXAMPLE` |
| 4D product-Gaussian cube-dilation lemma | n/a | n/a | inner-corner support gives `16 N^c/N' = [2(n+1)/(2n+1)]^4 > 1+2/n` for all `n>=2`; invalidates the stated proof of `C_B <= 1+2/n`; `COUNTEREXAMPLE` to lemma, bound itself `OPEN` |

The 2D Z2 tube theorem is the sharp gauge example: on the `b_h`-even sector `D_x = delta(m)(I-P_T)` is scalar for every cube translate, while `D_x=0` on the odd sector; thus `epsilon_X` is exactly `L_x`-independent and `||S||` grows linearly in `L_x`. It is a sub-legal tube toy, not 4D Wilson.

---

## 4. Hidden-holonomy pinning and the Dobrushin comparison

**Exact cyclic-Ising row ladder (`PROVED`).** On `L` hidden plus `L` visible spins with weight `exp(J_h sum h_k h_{k+1} + J_c sum h_k(e_k+e_{k+1}))`, summing out `e` gives a cyclic Ising hidden marginal with wall ratio `r=e^{-2J_h}/cosh(2J_c)`; the two-wall/zero-wall odds are `[m(m-1)/2] e^{-4J_h} sech^2(2J_c)` (`m=L`). The hidden-only block heat-bath gap for resampling `k` consecutive spins is exactly

```
D_k(J) = (k+1) - lambda [ (lambda+1)^{k+1} - (lambda-1)^{k+1} ] / [ (lambda+1)^{k+1} + (lambda-1)^{k+1} ],  lambda=e^{2J},
C_A^{min} = k^2 / (L D_k(J)),    R = (2L/(2k)) C_A^{min} = k / D_k(J),   independent of L.
```

Special cases: `D_1=2/(lambda^2+1)`, `C_A^{min}=(e^{4J}+1)/(2L)`; `D_2=8/(lambda^2+3)`, `C_A^{min}=(e^{4J}+3)/(2L)`. Exact `Fraction` checks confirm `D_1,D_2` on rational `lambda`.

**Pinning facts.**
- Conditional independence (`J_h=0`): hidden rows are conditionally independent given visible rows, and `C_A^{min,line} <= n'/M` uniformly in all couplings, sharp at product law (`PROVED`, row/torus toy).
- Rare two-wall sector (`J_h -> infty` at fixed `n'=4`): Fourier test functions give `C_A^{(2)}(M,J_c) >= c M` uniformly in `J_c>=0` at fixed `n'` (`c=1/(16 pi^2)` in the archive bound, improved to `1/(6 pi^2)` leading coefficient); hence choosing `J_h=J_h(M)` with the two-wall sector rare produces `C_A^{min,line} -> infty` for every fixed `J_c`. This is a scale-uniform coupling failure in the ladder toy. Along fixed-aspect towers `n'/M=const`, the linear-in-`M` lower bound does not apply and the pinning question remains `OPEN`.
- Staggered/Neel hidden order (`J_h<0`, `|J_h|` above the transition `A_c = (1/2) log cosh(2J_c)`) escapes positive path pinning; positive `J_c` is not by itself a pinning criterion.
- Dobrushin versus pinning: single-site Dobrushin contraction is neither necessary nor sufficient. Hidden-only ladders have `2 tanh(2|J_h|)<1` for every finite `J_h` (threshold `lambda=3`, i.e. `J=|ln 3|/4=0.274653...` for `2 tanh(2J)=1`) yet `C_A^{min} ~ e^{4J_h}/(2L) -> infty`; conversely path-coupled ladders pin at fixed `L` while the hidden single-site row sum exceeds 1.

**External fixed-spacing comparators (cited, not imported).** rStation preprints (AI-generated, unrefereed, cite URL only) report pure SU(2) strong-coupling Dobrushin uniqueness for `beta<1/9`; Cohen's TV-Dobrushin preprint (CC-BY-4.0, computer-assisted, unrefereed) gives `beta_0(4)=0.131030771115...` via the row sum `18 L_1(beta)/I_1(beta)`. Yi Yu's certified SU(3) plaquette bounds at `beta=6` (Zenodo 25530047, no licence listed, cite only; no continuum or gap) are a format comparator only. None supplies a 4D Wilson `(X_avg)`, `(BL)`, `(H2)`, or pinning input; all are fixed-spacing strong-coupling thresholds far below crossover.

---

## 5. Exact reproducible certification

The companion pure-stdlib script `c13_certify.py` (exact `fractions.Fraction` arithmetic, no third-party packages) verifies:
- closed-form `R_x` bounds `0 < R_x <= y^{p_x}` on an exact rational grid (324 cases) and the Finite-`n` maximizer inequality `2n y^n <= 2/(e log(1/y))`;
- a direct exact single-cube operator check `D_x <= R_x (I-P_T)` at `L=4, n=1, t=1/2` over all `2^8` fine states using exact rational `LDL^T` PSD tests, and exact ranks `rank(D_x)=8` (aligned) and `4` (offset);
- the three algebraic forms of `q_n(t)` and the SOS numerator identity (20 exact cases), including `q=29/112`, `a=27/16`, `q/a=29/189` at `t=1/2,n=1`;
- the Z2 tube formula `delta(m)=m^4/(1+m^4+m^8)`, values `delta(1/2)=16/273` and `||S||=32 L_x/273` at `L_x=4,6,8,10`;
- the pinned ladder formulas `D_1=2/(lambda^2+1)`, `D_2=8/(lambda^2+3)`, `C_A` constants, and the Dobrushin threshold `lambda=3`;
- the minimal-torus no-bypass factor `(2+8/n')^4 <= 256` and its exact rational values.

Result: `TOTAL PASS=28 FAIL=0` (`certify.log`).

---

## 6. Top three concrete attacks

1. **Uniform-in-`L` `(H2)` constants for interacting 1D Ising product blocks.** Theorem 1 now supplies the `L,n`-uniform `p=1` `(X_avg)` input with exponential decay, so the only remaining pieces for full `(H2)` are a uniform fine cubical Poincare/`(BP_f)` bound and a uniform square-root/cross-term control `(D)`. Protocol: use the gauge reduction `c_y=sigma_{2y}sigma_{2y+1}`, `tau_y=sigma_{2y}`; conditioned on `c`, the hidden `tau` chain is a ferromagnetic 1D Ising chain with coupling `beta` (uniform gap), and the Schur complements `S_V,S_H` can be bounded with explicit `beta,n` constants. Kill test: compute sharp `C_A^{min},C_B^{sep}` at `L=5,6,7,8` with sparse transfer/Lanczos; a growth in `L` refutes uniform `(H2)`, while a uniform bound gives the first interacting local model with `(BL)` failure and full uniform `(H2)`, deciding the `H2` versus `X_avg` separation.
2. **A single-cube contraction analogue for actual Wilson.** In 1D Ising the whole gain comes from `D_x <= R_x(I-P_T)` with `R_x <= tanh^{2n} beta` (exponential in cube depth). Protocol: try to prove for strong-coupling SU(2) Wilson a cube bound `D_x <= C(beta_W,n') q^{depth}(I-P_T)` from the depth-localized version of the strong-coupling fibre coupling (mark the coarse link in the cube, use exponential decay of fibre-law changes with depth, and square the Hilbert-space estimate); pair it with the all-dimensional product single-link sector-covering theorem for `(SC)`. Kill test: exact cube ratios in 2D Z2 or small 4D gauge tori; a local gauge-invariant law with uniform cube ratio bounded away from `1/n'` while `(X_avg)` fails would refute a cube-only route.
3. **Pinning along the `(H2)`-legal fixed-aspect tower and a quantitative no-frustration criterion.** The ladder theorem gives exact `D_k`, conditional-independence pinning, rare-sector growth at fixed `n'`, and staggered counterexamples, but fixed aspect `n'/M=const` is open. Protocol: sparse exact sector Lanczos at fixed aspect `M=24,28,32,36,40` with `n'=M/2` and rational couplings; derive a criterion combining the two-wall weight and hidden stiffness `|J_h|` versus path coupling `J_c`; test whether conditional independence can be weakened to a cluster-expansion/Dobrushin condition on hidden blocks. Kill test: a fixed-aspect tower with `C_A^{min}` growing while all local two-wall probabilities vanish, or a staggered phase that survives every positive `J_c`.

---

## 7. Consumer bridge

- Theorem 1 and the exact 1D/2D separators tell any proof of Wilson `(X_avg)`/`(H2)` that reflection positivity, gauge invariance, bounded spectrum, and uniform `(BL)` failure are all compatible with `p=1` `(X_avg)`; a successful route must use finite-range locality and quantitative single-cube depth decay.
- The Z2 tube scalar identity `D_x = delta(I-P_T)` is an explicit benchmark any proposed `(X_avg)` proof must reproduce, including its exact `L_x`-independence of `epsilon_X` and linear `(BL)` growth.
- Pinning results feed the diagonal `(H2)`/fibre-margin target: ordinary Dobrushin and fixed-spacing strong-coupling windows are not usable inputs; one needs a scale-uniform rare-sector and staggered-mode control along legal towers. The `rank(D_x)=2^{L-|T|}` counterexample rules out every finite boundary-rank Schur argument.

---

**Final labels.** `PROVED`: Lemma 1 (archive), Theorem 1 and its `n' epsilon_X` bound, 1D Ising BL divergence `q_n(t)>0`, exact 2D Z2 tube formulas, pinned ladder `D_k` formulas, exact rational checks. `COUNTEREXAMPLE`: finite boundary-rank `rank<=q^2`, 4D product-Gaussian cube-dilation lemma, staggered ladder pinning. `OPEN`: uniform-in-`L` interacting 1D Ising `(H2)` constants, all-`L_x` Z2 tube beyond the exact formula (proved all even `L_x` for the scalar tube), fixed-aspect ladder pinning, actual 4D SU(2) Wilson `(X_avg)`, `(BL)`, `(H2)`, pinning, and the Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
