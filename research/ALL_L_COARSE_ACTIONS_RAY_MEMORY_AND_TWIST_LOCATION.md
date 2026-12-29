# All-`L` exact coarse actions along RG-LIM rays: factorization, unbounded fibre memory, variable-block 2D Wilson classification, and twist-plane block location

## Integrator card

- **Exact claims and labels:**
  1. **All-`L` exact-action factorization and semigroup law (`PROVED`, operator-lattice/action algebra).** For straight-path block maps on aligned periodic tori, exact conditional-expectation pushforwards satisfy `B_M B_L = B_{LM}` for all integers `L,M >= 2` (and componentwise for anisotropic block factors), and along any variable-block floor-compatible ray `N_K = M_K N_0` with `M_K = prod_{j=1}^K L_j`, `L_j >= 2`, the exact coarse action `A_K = B_{L_K}...B_{L_1} A_{beta_{N_K}} = B_{M_K} A_{beta_{N_K}}` depends only on the total block factor `M_K`, not on its factorization or order. Its fibre/OS operator is `T_{A_{beta_{N_K}}}(Lambda_{N_K})^{M_K}` and reproduces the exact fine sector traces `L_{e,N_0}^{(s)}(t; A_K) = L_{e,N_K}^{(s)}(t; A_{beta_{N_K}})` for every sector `e`, every `t>0`, and every `K`.
  2. **Unbounded boundary-memory ceiling along RG-LIM rays in finite-abelian 4D gauge (`PROVED` finite-group theorem under inherited nonsingularity; `SHARP CEILING` on fixed-memory exact coarse operators).** For finite abelian `G = Z_q`, `q` prime, spatial dimension `n >= 2`, coarse spatial torus `S^n`, cumulative block `M_K = prod_{j=1}^K L_j >= 2`, and a fine nonsingular positive transfer operator `T` on `(M_K S)^n` (e.g. the exact finite-group Z2 testbed), the exact pushed-forward coarse action `A_K = B_{M_K} A` has blocked trace sequence whose minimal hidden-operator dimension is at least `q^{(n-1)(M_K S)^n+1}` and is attained by the fibre operator `T^{M_K}`; an operator built on `r_K` consecutive coarse spatial-link slices requires
     `r_K >= ceil( ((n-1)(M_K S)^n + 1) / ((n-1)S^n + 1) )`.
     For 4D Z2 `L=2, S=1` along `M_K = 2^K` (`K=1..5`): hidden-dimension exponents `(17, 129, 1025, 8193, 65537)`, memory orders `(6, 43, 342, 2731, 21846)`, ratio exponents over the fixed coarse dimension `(14, 126, 1022, 8190, 65534)`. Thus no fixed finite-dimensional hidden space and no fixed coarse-slice memory order can realize the exact coarse trace sequence along a nontrivial RG-LIM ray; boundary memory must diverge as `Theta(M_K^n)`.
  3. **Variable-block exact 2D Wilson RG-LIM classification and squarefree visibility (`PROVED` exact 2D Wilson + `COUNTEREXAMPLE`/refinement in actual 2D Wilson).** For exact 2D `U(1)` or `SU(2)` Wilson theory along any floor-compatible variable-block ray `N_K = M_K N_0`, `M_K = prod_{j=1}^K L_j`, `L_j >= 2`, `N_0 s in Z`, with `beta_{N_K} -> infinity`, the exact coarse action `A_K = B_{M_K} A_{W,beta_{N_K}}` has character weights `q_rho(beta_{N_K})^{M_K^2}` (`q_m = I_m/I_0` for `U(1)`, `q_j = I_{2j+1}/I_1` for `SU(2)`), independent of factorization. With `gamma_K = N_K^2 / beta_{N_K}`, `(RG-LIM)` holds iff `gamma_K` converges in `(0, infinity]`; the finite-`gamma` limits are the explicit analytic weights `exp(-gamma m^2/(2N_0^2))` (`U(1)`) and `exp(-2 gamma j(j+1)/N_0^2)` (`SU(2)`), with trace limits `2 sum_{m>=1} e^{-gamma s t m^2}` and `sum_{j in e, j!=0} e^{-4 gamma s t j(j+1)}`; `gamma_K -> infinity` sends weights to `1` and all traces to `0`; `gamma_K -> 0` makes every trace diverge for all `t>0`; no limit in `[0,infinity]` fails `(RG-LIM)` for every `t>0`. The tightness dichotomy `t_U=0 <=> liminf gamma_K>0`, `t_U=infinity <=> liminf gamma_K=0` persists. The fixed-`L` squarefree anomaly is **not** invisible to variable-block rays: the primorial sequence `N_K = 2*3*5*...*p_K` (`s=1,N_0=1`, block factors `L_j=p_j`) is floor-compatible and consists entirely of squarefree numbers, so it sees the second limit `gamma_1 != gamma_0` while every fixed-`L` geometric ray tail (`K>=2`, divisible by `L^2`) sees only `gamma_0`.
  4. **All-`L` twist-plane block-location law and minimal-torus exact coarse action (`PROVED` geometry and finite-abelian symmetry).** For any straight-path block map `Q_L`, every integer fine twist plane `x_mu=a`, every `L>=2`, and every compact centre element `k`, `Q_L o C^{fine}_{k,a,mu} = C^{coarse}_{k,floor(a/L),mu} o Q_L`: aligned planes `a=Lc` are the special case `c`, and all `L` fine plane locations in a coarse block collapse to the same coarse plane. For every finite abelian gauge group `G` and every positive plaquette action, the exact coarse action on the one-site coarse torus `1^d` is constant in all coarse link variables for every `L>=2` and every coupling (flat-cocycle transitivity on `G^d`), extending the 2+1D `L=2` rational constant-weight observation to all dimensions, all `L`, all couplings, and all finite abelian groups. For `SU(2)`, only the `Z_2^d` centre-sign-flip invariance `V_mu -> -V_mu` is forced by flat centre cocycles; constancy is not claimed.
  5. **Actual 4D `SU(2)` Wilson scope (`OPEN`).** Actual 4D `SU(2)` Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap, and Clay remain **OPEN**. No finite-group, 2D Wilson, or symmetry result here proves or refutes any actual 4D `SU(2)` Wilson principal-box limit.
- **Scope:** exact action-algebra/twist geometry in arbitrary spatial dimension; finite abelian `Z_q` hidden-dimensional/memory ceiling under inherited nonsingularity; exact 2D `U(1)`/`SU(2)` Wilson coarse-action classification along variable block sequences; finite-abelian minimal-torus symmetry. Not actual 4D `SU(2)` Wilson.
- **Constants:** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `2/137=0.0145985401459854`; `log 2 > c`; squarefree density `6/pi^2=0.6079271018540266`; 4D Z2 `L=2,S=1` hidden exponents `17,129,1025,8193,65537` and memory orders `6,43,342,2731,21846`; ratio exponents `14,126,1022,8190,65534`; 4D Z2 `L=2,S=2` orders `8,61,482,3856`; 2+1D Z2 `L=2,S=1` orders `3,9,33,129`; 4D Z2 `L=2,S=1` exact `ceil((2*8^K+1)/3)`; variable-block check point `N_0=2, s=1, gamma=2, M=24, N=48, beta=N^2/gamma=1152`, `U(1)` weight max relative error `1.7322e-3`, `SU(2)` max relative error `5.1621e-3`, `U(1)` log-ratio relative error `4.3437e-4`, `SU(2)` log-ratio relative error `4.3412e-4`; exact finite-group checks use `G=(Z_2)^3`, weight `W=(9,5,5,5,3,3,3,1)`, `q_chi(W^{*(LM)^2})`; twist-plane checks use `Z_2` and quaternion `Q_8`; 4D flat-cocycle checks at `d=2,3,4`, `L=2,3`.
- **Files:** `REPORT.md` (this note); `checks.py`; `checks.log` (`SUMMARY PASS=117 FAIL=0`, pure Python 3 standard library, deterministic, no file reads, no network).
- **One-line public summary:** Exact straight-path blocking is factorization-independent for all block factors, forces unbounded fibre memory along every finite-abelian RG-LIM ray, classifies variable-block 2D Wilson `(RG-LIM)` with squarefree visibility on primorial rays, and pins twist planes to `floor(a/L)` with constant minimal-torus coarse action for finite abelian groups.
- **Opening exploited:** the exact blocked fibre/OS operator theorem and finite-abelian hidden-dimension/memory ceiling for one blocked slab; the exact rational 2+1D `Z_2` fibre-summed coarse kernel on `1^3` and its constant-weight flat-connection explanation; the fixed-`L` 2D `U(1)`/`SU(2)` weight-powering lemma `q -> q^{L^2}`, ray `(RG-LIM)` `gamma_K`-trichotomy, and squarefree all-ray obstruction; the all-`L` aligned-plane centre-twist intertwining and exact action composition law; the open request for iterated-ray exact actions, fibre/OS operator formulation of `(RG-LIM)`, and sharp obstruction/ceiling statements.
- **Ledger item moved:** principal-box campaign item `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance. It is advanced by: (a) exact variable-block/factorization semigroup theorem for `A_K`; (b) sharp unbounded boundary-memory and coarse-slice-order ceiling along every finite-abelian RG-LIM ray with explicit 4D Z2 tables; (c) variable-block exact 2D `U(1)`/`SU(2)` `(RG-LIM)` classification and primorial-ray refutation of fixed-`L`-only ray-invisibility; (d) all-plane twist location law and finite-abelian minimal-torus constancy theorem. Actual 4D `SU(2)` Wilson `(FV-LIM)/(RG-LIM)` remains **OPEN**.

---

## 1. Setting and inherited exact identities

Let `A` be a positive gauge-invariant lattice gauge action on a periodic spacetime torus with spatial torus `Lambda` (side `L` in each fine direction; anisotropic side vectors allowed componentwise). Let `T_A(Lambda)` be its positive transfer operator along the time direction, with torus partition function `Z_A(M x Lambda) = Tr T_A(Lambda)^M` for integer `M >= 1`. For an integer block factor `L >= 2`, the straight-path block map is

`Q_L(U)_{y,mu} = prod_{j=0}^{L-1} U_{L y + j e_mu, mu}`,

and the exact pushforward action `B_L A` is defined by the conditional expectation over the fibre `Q_L^{-1}(V)` with respect to normalized round/fibre measure:

`e^{-(B_L A)(V)} = integral_{Q_L U = V} e^{-A(U)} d nu_V(U)`.

For a finite group this is the normalized fibre sum. The inherited disintegration/twist identities are

`Z_{B_L A}(M x Lambda) = Z_A(LM x L Lambda)`,   `Z^k_{B_L A}(M x Lambda) = Z^k_A(LM x L Lambda)`

for every `L >= 2`, every `M >= 1`, and every centre twist `k`; sector traces match with the same centre label in the aligned-plane geometry. The inherited fibre/OS identity is `T^{fibre}_{A,L} = T_A(L Lambda)^L` on the fine boundary fibre Hilbert space `H_{L Lambda}`. What follows uses these identities only; all actual-Wilson 4D conclusions remain open.

---

## 2. All-`L` exact-action factorization theorem (`PROVED`)

### Theorem 1 (semigroup law and factorization independence)

Let `L_j >= 2` be integers and let `M_K = prod_{j=1}^K L_j`. On aligned periodic tori where the straight-path maps `Q_L` are defined:

1. **Composition of block maps:** `Q_M o Q_L = Q_{LM}` for all `L,M >= 2` (componentwise for anisotropic block vectors `L=(L_mu)` and `M=(M_mu)`).
2. **Exact pushforward semigroup:** `B_M o B_L = B_{LM}` as actions, for all positive gauge-invariant `A` (for compact Wilson actions the continuous conditional-expectation versions agree everywhere; for finite groups pointwise).
3. **Variable-block factorization:** Along any floor-compatible ray `N_K = M_K N_0`, the exact coarse action `A_K^{(N_0)} = B_{L_K}...B_{L_1} A_{beta_{N_K}}` equals `B_{M_K} A_{beta_{N_K}}` and is independent of the factorization and ordering of the factors `L_j`. Its fibre/OS operator is `T_{A_{beta_{N_K}}}(Lambda_{N_K})^{M_K}` on `H_{Lambda_{N_K}}`, with exact sector trace identity
   `L_{e,N_0}^{(s)}(t; A_K^{(N_0)}) = L_{e,N_K}^{(s)}(t; A_{beta_{N_K}})` for every `e`, every `t>0`, every `K`.
4. **Anisotropic form:** The same statements hold with `L` and `M` replaced by componentwise vectors of integers `>= 1`, `Q_M o Q_L = Q_{M dot L}`, and `B_M B_L = B_{M dot L}`.

**Proof.** For a fixed direction `mu`, the coarse link `(Q_M(Q_L U))_{z,mu}` is the ordered product of `M_mu` intermediate links, each itself the ordered product of `L_mu` fine links, starting at fine coordinate `(M dot L) z`; regrouping gives exactly `Q_{M dot L}(U)` (associativity of the product in any compact group; for abelian groups order is irrelevant). For the semigroup of pushforwards, let `E` denote conditional expectation with respect to Haar/fibre measure. Since `Q_M o Q_L = Q_{LM}`, the tower property gives
`E[ E[e^{-A} | Q_L] | Q_M] = E[e^{-A} | Q_M o Q_L] = E[e^{-A} | Q_{LM}]`
almost surely; hence `B_M(B_L A) = B_{LM} A`. Positive continuous weights on compact finite tori yield continuous fibre integrals, so equality holds everywhere; for finite groups every conditional expectation is a finite normalized sum. Iterating over `j=1..K` gives `B_{L_K}...B_{L_1}A = B_{M_K}A`, which depends only on the product `M_K`; different parenthesizations/orderings of the same product coincide by associativity. The fibre operator and sector trace identity are the inherited straight-path block identity applied with the single total block factor `M_K`. QED.

**Remark 2.1 (no fixed-coupling orbit claim).** At finite `beta`, the moving couplings `beta_{N_K}` in `A_K` differ between levels `K`, so `A_K` is generally not an orbit of a single fixed action under `B_L`; Theorem 1 is an exact identity on each level for arbitrary factorizations. This is consistent with the inherited moving-coupling non-orbit observation.

**Remark 2.2 (all-`L` equivariance and factorization).** Because `B_{L_K}...B_{L_1} = B_{M_K}`, the all-`L` straight-path equivariance is compatible with arbitrary variable block sequences; no odd/even or coprimality condition enters. The only arithmetic restriction is geometric alignment `T_{N_K} = M_K T_{N_0}`, which for a floor-compatible infinite ray is equivalent to `N_0 s in Z`.

---

## 3. Unbounded boundary memory along finite-abelian RG-LIM rays (`PROVED`/sharp ceiling)

Let `G = Z_q` with `q` prime, spatial dimension `n >= 2`, coarse spatial torus `S^n` (`S >= 1` sites per direction). On the fine spatial torus `(M S)^n` with `M >= 2`, the gauge-invariant spatial-link Hilbert space has dimension

`dim H_{(M S)^n} = q^{(n-1)(M S)^n + 1}`

by quotienting the `q^{n (M S)^n}` link configurations by the `q^{(M S)^n - 1}` independent gauge transformations (constant gauge transformations have kernel `q` on a connected graph). Let `T` be the positive transfer operator of a positive gauge-invariant action `A` on the fine torus, assumed nonsingular (for the exact finite-group Z2 testbed this is verified; e.g. in the electric-basis construction `T = D W D` with `D` and `W` positive definite at finite coupling). The exact pushed-forward coarse action is `A_M = B_M A` on `S^n`.

### Theorem 2 (hidden dimension and coarse-slice memory along the ray)

Assume `T := T_A((M S)^n)` is nonsingular. Put `B := T^M` on `H_{(M S)^n}`. Then:

1. **Exact fibre trace realization:** `Tr(B^m) = Z_{A_M}(m x S^n)` for all integers `m >= 1`; the fine boundary fibre operator `B = T^M` attains the minimal trace-realizing hidden dimension.
2. **Hidden-dimension lower bound:** any finite-dimensional operator `tilde T` on any hidden space `K` satisfying `Tr(tilde T^m) = Z_{A_M}(m x S^n)` for all `m >= 1` (the weaker trace-sequence requirement; sectorwise versions hold by inserting centre projections) obeys
   `dim K >= dim H_{(M S)^n} = q^{(n-1)(M S)^n + 1}`.
   Equality is attained by the fibre operator on `H_{(M S)^n}`.
3. **Coarse-slice memory order:** an operator built on `r` consecutive coarse spatial-link slices has dimension `dim(H_{S^n})^r = q^{r((n-1)S^n+1)}`, so necessarily
   `r >= ceil( ((n-1)(M S)^n + 1) / ((n-1)S^n + 1) )`.
4. **Ray divergence:** along any nontrivial variable-block ray `M_K = prod_{j=1}^K L_j >= 2^K`, the minimal hidden dimension is at least `q^{(n-1)(M_K S)^n+1}` and the required coarse-slice order obeys
   `r_K >= ceil( ((n-1)(M_K S)^n + 1) / ((n-1)S^n + 1) ) ~ M_K^n` as `M_K -> infinity` for fixed `S >= 2`, and `~ ((n-1)/n) M_K^n` for `S=1`. In particular no fixed finite-dimensional hidden space and no fixed finite Markov order can realize the exact coarse trace sequence of the whole ray.

**Proof.** For the first identity, `Tr(B^m) = Tr(T^{M m}) = Z_A(M m x (M S)^n) = Z_{B_M A}(m x S^n)` by the inherited partition-function/twist identity; sector versions follow by inserting centre projections. For any finite-dimensional `X`, the identity `-x d/dx log det(I-xX) = sum_{m>=1} Tr(X^m) x^m` shows that all trace powers `m>=1` determine `det(I-xX)`. Since `T`, hence `B=T^M`, is nonsingular, `deg det(I-xB) = dim H_{(M S)^n}`. If `tilde T` has the same trace powers, `det(I-x tilde T) = det(I-x B)`, and the degree of the left side is at most `dim K`, proving (2). (The same argument applies inside each centre sector after Fourier projection.) The coarse-slice dimension is `dim(H_{S^n})^r`, giving (3). Item (4) substitutes the exact dimension exponents and the elementary ceiling formula; the asymptotic ratio follows by dividing numerator and denominator by `S^n` (for `S=1`, the `+1` in the denominator makes the denominator `n`). QED.

**Table 1 (exact 4D Z2 values, `L=2`, i.e. `M_K=2^K`).**

| `K` | `M_K` | fine side `M_K^3` | hidden-dim exponent `2 M_K^3+1` | ratio exponent `2(M_K^3-1)` | memory order `ceil((2 M_K^3+1)/3)` |
|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 8 | 17 (`2^17=131072`) | 14 (`2^14=16384`) | 6 |
| 2 | 4 | 64 | 129 (`2^129`) | 126 | 43 |
| 3 | 8 | 512 | 1025 (`2^1025`) | 1022 | 342 |
| 4 | 16 | 4096 | 8193 | 8190 | 2731 |
| 5 | 32 | 32768 | 65537 | 65534 | 21846 |

The first row recovers the inherited one-step 4D Z2 ceiling `2^17` vs coarse `2^3`, ratio `2^14`, `r>=6`; rows `K>=2` are new and show super-exponential hidden-dimension growth and exponential coarse-slice order `Theta(8^K)`. For `L=2,S=2` (`M_K=2^K`) the orders are `(8,61,482,3856)` for `K=1..4`; for 2+1D Z2 `S=1` they are `(3,9,33,129)` for `K=1..4`.

**Corollary 2.1 (sharp ceiling, scope).** In finite-abelian gauge in spatial dimension `>=2`, an exact RG-LIM realization along a nontrivial ray cannot be a sequence of transfer operators on a fixed finite-dimensional coarse space with uniformly bounded boundary memory: the minimal fibre dimension grows as `q^{Theta(M_K^n)}` and the minimal coarse-slice Markov order grows as `Theta(M_K^n)`. For continuous `SU(2)` the spatial link Hilbert space is already infinite-dimensional, so this finite-group dimension count does not apply there; actual 4D `SU(2)` Wilson `(RG-LIM)` remains `OPEN`.

---

## 4. Variable-block exact 2D Wilson RG-LIM classification and primorial visibility (`PROVED` + `COUNTEREXAMPLE` in actual 2D Wilson)

Let `s > 0`, `N >= 1`, `T_N = floor(N s)`, and `beta_N -> infinity`. On the 2D spatial cycle of `S = 2 T_N` links, the normalized positive transfer operator has character eigenvalues `q_m(beta)^S` for `U(1)` (`m in Z`) and `q_j(beta)^S` for `SU(2)` (`j in (1/2)Z_{>=0}`), where

`q_m(beta) = I_m(beta)/I_0(beta)` (`U(1)`),   `q_j(beta) = I_{2j+1}(beta)/I_1(beta)` (`SU(2)`),

with modified Bessel functions `I_n`. The inherited straight-path weight-powering lemma gives `q_rho(B_L A_beta) = q_rho(beta)^{L^2}` for every `L >= 2` on exact rescaled tori; by Theorem 1 the same identity iterates to `q_rho(B_{M_K} A_beta) = q_rho(beta)^{M_K^2}`.

### Theorem 3 (variable-block exact classification)

Fix `L_j >= 2`, `M_K = prod_{j=1}^K L_j`, `N_0 >= 1` with `N_0 s in Z` (floor-compatible; then `T_{N_K} = M_K T_{N_0}` and `S_K = M_K S_0`), `N_K = M_K N_0`, and `beta_{N_K} -> infinity`. Put

`A_K = B_{L_K}...B_{L_1} A_{W,beta_{N_K}} = B_{M_K} A_{W,beta_{N_K}}`,   `gamma_K = N_K^2 / beta_{N_K} in (0, infinity)`.

Then:

1. **Exact coarse weights and traces.** `A_K` has character weights `c_rho^{(K)} = q_rho(beta_{N_K})^{M_K^2}`, independent of the factorization of `M_K`. For every sector `e` and every `t>0`,
   `L_{e,N_0}^{(s)}(t; A_K) = L_{e,N_K}^{(s)}(t; A_{W,beta_{N_K}})`.
2. **Finite positive limit.** If `gamma_K -> gamma in (0, infinity)`, then for every fixed `m>=1` / `j>=0`, `c_m^{(K)} -> exp(-gamma m^2/(2N_0^2))` (`U(1)`) and `c_j^{(K)} -> exp(-2 gamma j(j+1)/N_0^2)` (`SU(2)`), the coarse weights converge uniformly in `C^r` for every `r>=0` to positive analytic weights, and for every `t>0`
   `L_{0,N_0}^{(s)}(t; A_K) -> 2 sum_{m>=1} exp(-gamma s t m^2)` (`U(1)`),
   `L_{e,N_0}^{(s)}(t; A_K) -> sum_{j in e, j!=0} exp(-4 gamma s t j(j+1))` (`SU(2)`),
   with ordered coarse levels `E_m = s gamma m^2` (`U(1)`) and `E_j = 4 s gamma j(j+1)` (`SU(2)`).
3. **Escape to infinity.** If `gamma_K -> infinity`, then `c_rho^{(K)} -> 0` for every fixed `rho`, the weights converge uniformly to `1`, and `L_{e,N_0}^{(s)}(t; A_K) -> 0` for every `e` and every `t>0`.
4. **UV divergence.** If `gamma_K -> 0`, then `c_rho^{(K)} -> 1` for every fixed `rho`, the coarse weights do not converge in `C^0`, and `L_{e,N_0}^{(s)}(t; A_K) -> +infinity` for every `e` and every `t>0`.
5. **No limit.** If `gamma_K` has no limit in `[0,infinity]`, then `L_{e,N_0}^{(s)}(t; A_K)` fails to converge for every `e,t>0`, because the limiting trace function is strictly monotone in `gamma`.
6. **Criterion and tightness.** `(RG-LIM)` along the variable-block ray holds iff `gamma_K` converges in `(0,infinity]`. The tightness exponent satisfies `t_U = 0` iff `liminf gamma_K > 0` and `t_U = infinity` iff `liminf gamma_K = 0`.

**Proof.** By the inherited Bessel asymptotics for fixed `m`/`j`:
`-log q_m(beta) = m^2/(2 beta) + O_m(beta^{-2})` (`U(1)`), and
`-log q_j(beta) = ((2j+1)^2 - 1)/(2 beta) + O_j(beta^{-2}) = 2j(j+1)/beta + O_j(beta^{-2})` (`SU(2)`).
Substituting `beta = beta_{N_K} = N_K^2/gamma_K = M_K^2 N_0^2/gamma_K` gives
`-M_K^2 log q_m(beta_{N_K}) = gamma_K m^2/(2 N_0^2) + O_m(gamma_K^2/N_K^2)`,
and similarly `-M_K^2 log q_j(beta_{N_K}) = 2 gamma_K j(j+1)/N_0^2 + O_j(gamma_K^2/N_K^2)`; hence the fixed-`rho` weight limits in items 2-4. Uniform Gaussian bounds on `q_m,q_j` (inherited from the fixed-`L` proof; they depend only on `M_K^2/beta_{N_K}` and `N_K`) give dominated convergence in `C^r` and the trace limits for `gamma_K` in a compact subset of `(0,infinity)`. For `gamma_K -> infinity`, split `m <= beta_{N_K}` and `m > beta_{N_K}` in the upper bound `q_m <= exp(-m^2/(2(beta+m)))`; the first part is bounded by a Gaussian sum of width `lambda_K^{-1/2}` with `lambda_K = M_K^2/beta_{N_K} = gamma_K/N_0^2 -> infinity`, and the second is exponentially small; uniform convergence to `1` and trace limit `0` follow. For `gamma_K -> 0`, the inherited lower bound `q_m >= exp(-C m^2/beta)` on `m^2 <= beta/C` with a growing truncation `M'_K ~ kappa/sqrt(gamma_K s t)` gives divergence of every trace and failure of `C^0` convergence; item 5 follows from strict monotonicity of `gamma -> sum exp(-c gamma m^2)` on `(0,infinity)`. Item 6 is the same sandwich as in the fixed-`L` proof, with `M_K` replacing `L^K`. The stability of the weight powers under arbitrary factorization is immediate from `c_rho^{(K)} = q_rho(beta_{N_K})^{M_K^2}` and Theorem 1. QED.

### Proposition 3.1 (primorial variable-block ray sees the squarefree anomaly; actual 2D Wilson)

In the actual 2D `U(1)` or `SU(2)` Wilson principal-box families, set `beta_N = N^2/gamma_N` with bounded `gamma_N = gamma_1` on squarefree `N` and `gamma_N = gamma_0` on non-squarefree `N` (`0 < gamma_0 != gamma_1 < infinity`). Then:

- For every fixed `L>=2`, every `N_0>=1`, every `K>=2`, `L^K N_0` is divisible by `L^2`, hence is not squarefree; every fixed-`L` ray tail sees only `gamma_0`. Thus every fixed-`L` geometric ray has the `gamma_0` limit and exact `(RG-LIM)` on every floor-compatible ray (inherited squarefree obstruction).
- The primorial sequence `N_K = p_1 p_2 ... p_K` (`2,6,30,210,...`, `L_j = p_j`, `N_0=1`, `s=1`) is a valid floor-compatible variable-block ray and every `N_K` is squarefree. Along it `gamma_{N_K}=gamma_1` for all `K`, so by Theorem 3 the exact coarse weights converge to the `gamma_1` limit and every sector trace converges to the `gamma_1` value, which differs from every fixed-`L` ray limit.
- Consequently, all fixed-`L` `(RG-LIM)` convergence plus all-`L` factorization independence does **not** imply a common limit along variable-block rays or full `(CTL)_s/(FV-LIM)`; the squarefree anomaly is ray-invisible only for fixed-`L` geometric rays, not for all exact block-spin sequences.

**Label:** `COUNTEREXAMPLE`/sharp refinement inside the actual 2D `U(1)` and `SU(2)` Wilson principal-box families; not actual 4D `SU(2)` Wilson. The exact primorial ray observation is checked in `checks.log` §S5.

---

## 5. All-`L` twist-plane block location and minimal-torus exact coarse action (`PROVED`)

### Theorem 4 (twist-plane block-location law)

Let `Q_L` be the straight-path block map from fine torus side `L S` in each spatial direction to coarse torus side `S`, with `L>=2`. Fix a direction `mu`, an integer fine hyperplane location `a in {0,...,LS-1}`, and a centre element `k` of a compact gauge group with finite centre (or any central element `k`). Let `C^{fine}_{k,a,mu}` multiply every link of direction `mu` based on the fine hyperplane `x_mu = a` by `k`, and define `C^{coarse}_{k,c,mu}` analogously on the coarse torus at `x_mu=c`. Then

`Q_L o C^{fine}_{k,a,mu} = C^{coarse}_{k,floor(a/L),mu} o Q_L`.

In particular the previously used aligned-plane identity `Q_L o C^{fine}_{k,Lc,mu} = C^{coarse}_{k,c,mu} o Q_L` is the special case `a=Lc`; all `L` fine twist planes inside the coarse block `c` map to the same coarse plane `c`.

**Proof.** A coarse link `V_{y,mu}` at coarse coordinate `y_mu = c_0` is the product of fine links of direction `mu` based at `x = L y + j e_mu` for `j=0,...,L-1`, whose `mu`-coordinates are `L c_0 + j`. The fine twist plane `x_mu=a` meets this line in exactly one factor if `c_0 = floor(a/L)` (taking `j = a - L c_0`, `0 <= j < L`), and in no factor otherwise. Since `k` is central, that single factor `k` moves outside the product, multiplying `V_{y,mu}` by `k`. No coarse link in another direction is changed because only direction-`mu` fine links are twisted; links with `c_0 != floor(a/L)` contain no twisted factor. Hence the identity holds for every configuration. For `a=Lc`, `floor(a/L)=c` recovers the inherited aligned-plane law. QED.

**Finite checks:** exhaustive `Z_2` enumeration for 2D `L=2,3` and basis/random tests for 2D `L=4`, 2D `S=2,L=2,3`, 3D `S=1,L=2,3`, plus nonabelian quaternion `Q_8` central-twist tests on 2D/3D tori (`checks.log` §S3).

### Theorem 4b (minimal-torus constancy for finite abelian gauge)

Let `d >= 1`, coarse spatial torus `1^d` (one site in each direction, self-loop links `V_1,...,V_d`), fine torus `L^d` (`L>=2`), and `G` a finite abelian gauge group. For any positive gauge action `A` depending only on plaquette products (or any action invariant under flat `G`-cocycles), the exact pushed-forward coarse action `A_L = B_L A` on `1^d` is constant on `G^d` for every `L>=2` and every choice of coupling/weights.

**Proof.** Fix a direction `mu` and `h in G`. Define a fine 1-cochain `alpha_{h,mu}` that multiplies every link of direction `mu` based on the hyperplane `x_mu=0` by `h`, and leaves all other links unchanged. Because `G` is abelian, the product around any plaquette in the `(mu,nu)` plane contains either both `mu`-links at `x_mu=0` (contributing `h h^{-1}=1`) or neither; plaquettes in planes not involving `mu` contain no modified link. Hence every plaquette weight and the Haar/counting measure are invariant under `U -> alpha_{h,mu} U`. The straight-path image `Q_L(alpha_{h,mu})` is the coarse cocycle multiplying the unique coarse `mu`-link `V_mu` by `h` and leaving `V_nu` (`nu != mu`) unchanged, because on `1^d` there is only one coarse block per direction and the fine hyperplane `x_mu=0` meets its representative fine line in exactly one link. Thus the fibre integral `A_L(V)` is invariant under every independent multiplication `V_mu -> h V_mu` (`h in G`, `mu=1..d`), which acts transitively on `G^d`; hence `A_L` is constant. QED.

**Corollaries and scope:** (i) For `G=Z_2` and `d=4`, the exact coarse action on the one-site `1^4` coarse torus is constant for every `L>=2` and every finite coupling `beta`, extending the 2+1D `L=2`, `1^3` exact rational observation (which is itself the `d=3, L=2, Z_2` case). (ii) For `SU(2)`, only the centre cocycles `h=-1 in Z_2` exist; Theorem 4's flat-cocycle argument gives invariance of `A_L(V)` on `1^4` under independent sign flips `V_mu -> -V_mu` (`mu=1,...,4`), not constancy on `SU(2)^4`. No claim of nonconstancy or of actual-Wilson consequences is made. (iii) The constant value depends on normalization/coupling and carries no local plaquette information on `1^d`, where every coarse plaquette product is trivial; nontrivial coarse action appears only on larger coarse tori.

---

## 6. Reproducibility and verification

From this report's directory:

```sh
python3 checks.py > checks.log
```

`checks.log` records `SUMMARY PASS=117 FAIL=0` and `ALL CHECKS PASSED (117)`, pure Python 3 standard library, deterministic, no file reads, no network. Coverage:

- **S0:** inherited constants `c=1/8192`, `delta` bracket, `2/137`, `log 2>c`, `6/pi^2`.
- **S1:** exact dimension exponent `(n-1)S^n+1` for `n=1..4`, `S=1..3`; inherited 4D/2+1D fine/coarse/ratio values; iterated 4D Z2 `L=2,S=1` exponents `(17,129,1025,8193,65537)`, orders `(6,43,342,2731,21846)`, ratio exponents `(14,126,1022,8190,65534)`; exact ceiling sandwich and asymptotics `((n-1)/n)M^n` for `S=1`; `S=2` orders `(8,61,482,3856)`; 2+1D orders `(3,9,33,129)`; `q`-independence of exponents for primes `2,3,5,7,11`.
- **S2:** exact `Fraction` convolution on `G=(Z_2)^3` with rational weight `W=(9,5,5,5,3,3,3,1)`: `q_chi(B_L w)=q_chi(w)^{L^2}` for `L=2,3,4`; variable factorizations `(2,3)` vs `(3,2)`, `(2,2,3)` vs `(3,2,2)`, `(2,3,5)` vs `(5,2,3)` give identical actions `W^{*(M^2)}`; exact composition `B_2B_3=B_3B_2=B_6` and convolution total sums.
- **S3:** exhaustive/basis/random `Z_2` twist-plane floor-law tests for 2D `L=2,3` (exhaustive), `L=4`, `S=2,L=2,3`, 3D `L=2,3`; nonabelian `Q_8` associativity and central-twist location law for 2D/3D `L=2,3`, `S=1,2` (20 deterministic configs per case).
- **S4:** 4D and lower-dimensional flat `Z_2` cocycle plaquette-even checks and coarse-link shift law at `d=2,3,4`, `L=2,3`; 4D flat cocycles transitively shift all `16` coarse `Z_2^4` holonomies; `SU(2)` centre cocycle intersects every plaquette in `0` or `2` links.
- **S5:** Decimal-80 Bessel ratios at `beta=1152` (`N_0=2, M=24, gamma=2`, `N=48`): `U(1)` coarse weights match `exp(-gamma m^2/(2N_0^2))` with max relative error `1.7322e-3`; `SU(2)` weights match `exp(-2 gamma j(j+1)/N_0^2)` with max relative error `5.1621e-3`; coarse `t=1,s=1` traces match the exact limits (`U(1)` relative error `8.748e-4`, `SU(2)` flux `2.601e-3`, neutral `6.917e-3`); factorization exponents `prod L_j^2=M^2`; `gamma_K -> infinity` trend `c_1 -> 0`; `gamma_K -> 0` trend `c_1 -> 1` (beta 2000, M=6); squarefree primorial chain, fixed-`L` ray tails always divisible by `L^2`, and distinct `U(1)`/`SU(2)` limits at `gamma_0=1, gamma_1=2`.
- **S6:** scope guards and headline values `r=43,342`.

The Bessel finite-`beta` deviations in S5 are the expected `O(M^{-2})` asymptotic corrections (at `M=24`); all exact identities are proved analytically, and the Decimal checks validate the limit formulas and trend directions numerically.

---

## 7. Ledger status and open frontier

- **Moved:** the principal-box campaign item on `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance, by exact Theorems 1, 2, 3, 4/4b and Proposition 3.1 above.
- **Scope locks:** Theorems 1 and 4/4b are exact action/geometry/symmetry statements in general dimension; Theorem 2 is a finite-abelian gauge statement (under inherited nonsingularity) with explicit 4D Z2 testbed values; Theorem 3 and Proposition 3.1 are exact statements in actual 2D `U(1)`/`SU(2)` Wilson theory. None is an actual 4D `SU(2)` Wilson `(FV-LIM)/(RG-LIM)` theorem or counterexample.
- **Open actual-Wilson frontier:** on a floor-compatible 4D `SU(2)` Wilson ray, proving or refuting `(RG-LIM)` still requires controlling the exact coarse actions `B_{M_K} A_{W,beta_{N_K}}` / their fibre-operator traces uniformly in `K` at principal tuning `ell(beta_N)=log N+C(h)+o(1)`. The finite-abelian ceiling shows that any such realization cannot live on a fixed finite memory space; in continuous 4D `SU(2)` the boundary space is already infinite-dimensional, and no uniform analytic/tightness input is supplied here. Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
