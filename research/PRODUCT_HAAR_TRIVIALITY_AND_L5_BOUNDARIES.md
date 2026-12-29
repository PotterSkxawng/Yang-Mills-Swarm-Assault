# Product-Haar triviality theorem for the diagonal continuum limit, and exact boundary certificates for the finite-torus (H1) corridor

## Integrator card

- **Claims / labels.** (C1) **Product-Haar triviality theorem** (`COUNTEREXAMPLE` / sharp obstruction to the nontriviality inference; `PROVED` in the explicit model): at zero coupling `beta_W=0` (product Haar, which is the SU(2) Wilson measure at `beta_W=0`) every torus satisfies `BP(n,1)` with the sharp constant `varpi_0=1`; the straight-path dyadic tower satisfies `(H2)` exactly with `C_{A,j}=C_{B,j}=1`, `C_A=Gamma=1`, so the Cor. 102 formula gives `BP(n_k,1)` with the model-optimal constant; yet every Def.-44 continuum limit of canonical bounded-stencil gauge-invariant fields is trivial (`H=C Omega`), and mean-zero fields admit no Def.-44 limit at all. (C2) **Small-k boundary of the quoted Cor. 166 entrywise route** (`PROVED-CONDITIONAL` on the quoted paper bounds and the recorded sharpened algebra; exact `Fraction`/integer certificate): the hypothesis `k>=12` is conservative by one level for the entrywise column-sum proof: `k=11, beta_W=13=k+2` passes exactly on even `L=8,...,31654` (`L_max_even=31654`, `31656` fails), while `k=10, beta_W=12` fails already at `L=6`; at `L=8`, exact integer `beta_max` is `11` for `k=10` and `21` for `k=11`. (C3) **Diagonal volume-growth boundary** (`PROVED` exact quantifier check): the legal constant choice `L_{0,k}=2n_0+4` in Cor. 166 has `L_k=2^k L_{0,k}->infinity` automatically but physical side `L_k a_k=L_{0,k}a_0` constant, so it violates Theorem A'/B2's independent hypothesis `L_k a_k->infinity`; legal sequences with `L_{0,k}->infinity` exist (explicit certified family). (C4) **Regularity/existence separation** (`COUNTEREXAMPLE` in the model to dropping side hypotheses): product Haar satisfies `BP` on all tori and the AC bound for bounded `Z_k`, yet mean-zero fields have no Def.-44 limit; with `Z_k=c a_k^{-2}` all limiting two-point numbers exist as an explicit compactly supported nonzero kernel but no Def.-44 object can realize them. `beta_W=0` row and `varpi_0=1` sharpness are certified exactly.
- **Scope.** Model/algebra and finite-torus quantifier statements only. (C1)-(C4) concern the zero-coupling SU(2) Wilson measure, the quoted Cor. 165/166 entrywise proof route, and the hypotheses of Theorem A'/B2. They do not assert anything about the actual tuned weak-coupling (`beta_k->infinity`) 4D SU(2) Wilson measures. All actual-Wilson targets - all-tori `(H1)`, `(H2)_diag`, Def.-44 diagonal-limit existence/nontriviality/regularity, `(M1)-(M4)`, mass gap - remain `OPEN`.
- **Constants.** `b=2^k`, `B=6 beta_W`, `q=4 beta_W/(4 beta_W+1)`, `eta=48(1+B)^2 q^{b-4}`, `K=B eta/(1-eta)`, `h=B(B+1)eta/(1-eta)+K^2`, `c(L)=(4L^4-1)K^2/(1-h)`, `L^4_max=(1-h)/(12K^2)+1/4`; product-Haar `varpi_0=1`, `C_A=C_B=Gamma=1`, Cor. 102 `varpi=1`; boundaries `L_max_even(11,13)=31654`, `beta_max(L=8,k=10)=11`, `beta_max(L=8,k=11)=21`, `L_{0,k}=2n_0+4` constant vs `L_{0,k}=2^{floor(2^k/(34k))}` growing.
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library, deterministic, exact `Fraction`/integer, `TOTAL PASS=118 FAIL=0`).
- **One-line public summary.** A zero-coupling product-Haar SU(2) Wilson model meets every analytic hypothesis (all-tori `BP` with the optimal constant, exact split constants, optimal Cor. 102 `BP`) yet admits only trivial continuum limits of bounded-stencil fields; exact certificates also place the sharp small-`k` and volume-growth boundaries of the finite-torus `(H1)` route.
- **Opening exploited.** The zero-coupling paragraph of the wave-39 sharpened finite-torus corridor report (all-tori `BP` yet trivial bounded-field limit), the unfinished wave-40 red-team exploration of the `k=10,11` entrywise boundary and the constant-`L_0` volume quantifier, and the open existence/nontriviality/regularity side inputs isolated in the `(H1)` and diagonal-limit surveys.
- **Ledger item moved.** Campaign C07 item **C07-L5** ("Coarse (H1) all tori and A' diagonal limit, regularity, and nontriviality"), with boundary contact to C07-L2/L3 constants. Opening -> result -> ledger change: an informal `beta_W=0` observation becomes an exact model triviality theorem plus exact regularity/AC separation; the `k>=12` and `L_k a_k->infinity` boundaries are certified. Actual-Wilson `(H1)`/A' leaves stay `OPEN`.

---

## 1. Quoted setting and statements

`a_k=2^{-k}a_0`, `n_0>=2`, `n_k=2^k n_0`, `L_k=2^k L_{0,k}` even, `ell=n_0 a_0`, `T=C_c^infinity({t>0} x R^3)`.

- **Definition 44** (quoted): a continuum limit of `(omega_k,O_k)` is `(H,Omega,H,psi)` with unit `Omega`, self-adjoint `H>=0`, `H Omega=0`, `psi:T->H` of dense range, and for all `f,g in T` and dyadic `tau>=0`
  `langle psi(f), e^{-tau H} psi(g) rangle = lim_k omega_k(vartheta(overline{O_k(f)}) tau_{tau/a_k} O_k(g))`, `langle Omega, psi(f) rangle = lim_k omega_k(O_k(f))`.
  It is trivial if `H=C Omega`.
- **Definition 62** (quoted): `BP(n,varpi)` on a torus `Lambda_L` is `varpi Var_mu(f) <= E_n(f) = n^{-4} sum_{x in X} mu(|f-P_x f|^2)` for every real gauge-invariant `f`, where `P_x` is conditional expectation given the links outside the `n`-cube `V_x`.
- **Corollary 102** (quoted): under `(H1) BP(n_0,varpi_0)` on the coarsest block laws and `(H2)` split inequalities with `C_{A,j}<=C_A`, `prod_{i=j}^k C_{B,i}<=Gamma`, one gets `BP(n_k,varpi)` on the fine Wilson measure with `varpi=min(varpi_0,1/C_A)/Gamma`.
- **Theorem A' / B2** (quoted/verified): consumes diagonal `BP(n_k,varpi)` on finite tori `L_k even`, `L_k->infinity`, `L_k a_k->infinity`, canonical or AC-regular bounded observables with uniform renormalization/AC, and existence of the Def.-44 diagonal limit; concludes `sigma(H) subset {0} union [m_*,infinity)`, `m_*=16 varpi/(625e^2 ell)`, `0` simple, and if nontrivial gap `>=m_*`.
- **Corollary 166** (quoted): `k>=12`, `b=2^k`, `0<=beta_W<=k+2`, `n>=2`, `L` even with `2n+4<=L<=e^{2^k/(17k)}` implies `BP(n,1/2)` for the straight-path block-variable law of the SU(2) Wilson measure on `Lambda_{bL}`.

## 2. Product-Haar triviality theorem (C1) and regularity separation (C4)

### 2.1 Product Haar satisfies all-tori `(H1)` with sharp `varpi_0=1`

Let `lambda` be normalized Haar measure on `G=SU(2)`, and let `mu` be product Haar `lambda^{tensor E}` on the links of any torus `Lambda_L` (even, `L>=2n+4`) or box. Since `beta_W=0` makes the Wilson weight identically one, `mu` is the SU(2) Wilson measure at `beta_W=0`.

**ANOVA proof of `BP(n,1)`.** For product measures, `L^2(mu)` decomposes orthogonally as `direct sum_{S subset E} H_S`, where `H_S` consists of functions depending on links in `S` with zero conditional mean in each coordinate of `S`; write `f- Ef = sum_{S nonempty} f_S` with `||f-Ef||_2^2 = sum_{S nonempty} ||f_S||_2^2 = Var_mu(f)`. Conditional expectation `P_x` given links outside `V_x` satisfies `P_x f_S = f_S` if `S cap V_x = empty`, and `P_x f_S = 0` if `S cap V_x != empty` (one coordinate in `S cap V_x` integrates to zero). Hence, pointwise in the ANOVA sense,
`||(I-P_x)f||_2^2 = sum_{S nonempty, S cap V_x != empty} ||f_S||_2^2`.
For each nonempty finite `S`, choose a link `e in S`; exactly `n^4` translated cubes `V_x` contain `e`. Therefore
`sum_{x in X} mu(|f-P_x f|^2) >= n^4 sum_{S nonempty} ||f_S||_2^2 = n^4 Var_mu(f)`,
and dividing by `n^4` gives `E_n(f) >= Var_mu(f)`. Thus `BP(n,1)` holds for every `n>=2` and every even `L>=2n+4` (and on the infinite lattice). No gauge-invariance restriction is needed in the proof.

**Sharpness `varpi_0<=1`.** Take `f(U)=Re Tr U_e = chi_{1/2}(U_e)` on a single link `e`. It is gauge invariant, `E f=0`, and `Var(f)=1` by Schur orthogonality for SU(2). For cubes with `e in V_x` (exactly `n^4` of them), `P_x f = E f = 0`; for cubes with `e not in V_x`, `P_x f = f`. Hence `E_n(f)= (n^4/n^4) Var(f) = 1 = Var(f)`. So `BP(n,varpi)` forces `varpi<=1`; `varpi_0=1` is the exact maximal constant for product Haar on every torus and every `n>=2`.

Consequently all-tori `(H1)` holds for the block-variable laws too: pushforwards of product Haar under straight-path blocks are product Haar on the coarse torus, so `BP(n_0,1)` holds for every `L in L_k` at every `k`.

### 2.2 Exact `(H2)` constants and optimal Cor. 102 output

Under the straight-path map with block side `2`, product Haar on fine links pushes forward to product Haar on coarse links (disjoint path links; each block product is Haar), and the conditional law on each fibre is Haar. Thus at every dyadic level `j` the tower measure `mu^{(j)}_{k,L}` is product Haar on `Lambda_{L_j}`, and `mu^{(j)}` is the Haar refinement of `mu^{(j-1)}`. Theorem 110 (quoted) gives the split inequality `S(n_j,n_{j-1}; C_{A,j}, C_{B,j})` with `C_{A,j}=1` and `C_{B,j}=(n_j/(2 n_{j-1}))^4`. Since `n_j=2^j n_0 = 2 n_{j-1}`, `C_{B,j}=1` for every `j=1,...,k`. Therefore `(H2)` holds with `C_A=1`, `Gamma=prod C_{B,j}=1`, and Cor. 102 gives `BP(n_k,varpi)` with `varpi=min(1,1/1)/1=1` (matching the direct product-Haar `BP(n_k,1)` and its sharpness).

### 2.3 Theorem (Product-Haar triviality for bounded-stencil fields)

**Statement.** Let `omega_k` be product Haar on `G^{E(Lambda_{L_k})}` (the SU(2) Wilson measure at `beta_W=0`), for any even `L_k=2^k L_{0,k}` with `L_{0,k}>=2n_0+4`. Let `Phi^{(1)},...,Phi^{(m)}` be bounded gauge-invariant local observables on `Z^4`, each supported in a fixed finite set of links (bounded stencil independent of `k`), let `Phi^{(j)}_x` be the translate by `x`, and let
`O_k(f) = sum_{j=1}^m Z_{k,j} a_k^4 sum_{x in Lambda_{L_k}} f(a_k x) Phi^{(j)}_x`
(restricted to positive lattice times). Suppose `(H,Omega,H,psi)` is a Def.-44 continuum limit of `(omega_k,O_k)`. Then `psi(f) in C Omega` for every `f in T`, and since `psi(T)` is dense, `H=C Omega`. In particular no nontrivial Def.-44 limit exists for product Haar in this class, regardless of the choice of field renormalizations `Z_{k,j}` for which the limit exists.

**Proof.** Fix `f,g in T`. Since `f,g` are compactly supported in `{t>0}`, there are finite `t_min(g),t_max(f)` and a stencil radius `R` such that `tau_t O_k(g)` depends only on links at physical times `> t_min(g)+tau-R a_k` while `vartheta(overline{O_k(f)})` depends only on links at physical times `< t_max(f)+R a_k`. Choose a dyadic `tau > t_max(f)-t_min(g)+2R a_0` (dyadic numbers are unbounded; for each dyadic `tau` and `k` with `tau/a_k in Z`, take `k` large). Then for all sufficiently large `k` the two observables depend on disjoint sets of links. Under product Haar, functions of disjoint link sets are independent, so
`omega_k(vartheta(overline{O_k(f)}) tau_{tau/a_k} O_k(g)) = omega_k(overline{O_k(f)}) omega_k(O_k(g))`.
Let `c_f = langle Omega, psi(f) rangle = lim_k omega_k(O_k(f))`. Passing to the limit in Definition 44 for this fixed large dyadic `tau` gives
`langle psi(f), e^{-tau H} psi(g) rangle = overline{c_f} c_g` for all `f,g in T`.
Taking `g=f`, and using `e^{-tau H} Omega=Omega` and `langle Omega,psi(f) rangle=c_f`,
`|| e^{-tau H/2} (psi(f)-c_f Omega) ||^2 = langle psi(f)-c_f Omega, e^{-tau H}(psi(f)-c_f Omega) rangle = |c_f|^2 - |c_f|^2 - |c_f|^2 + |c_f|^2 = 0`.
The operator `e^{-tau H/2}` is injective on `H` (its spectral multiplier `e^{-tau E}` is strictly positive on `[0,infinity)`). Hence `psi(f)=c_f Omega`. Dense range of `psi(T)` then gives `H=overline{C Omega}=C Omega`. Qed.

### 2.4 Regimes, existence, AC, and sharp boundary examples

1. **Mean-zero fields: no Def.-44 limit at all.** If every `Phi^{(j)}` has Haar mean zero, then `omega_k(O_k(f))=0` for all `k`, so `c_f=0`; the theorem gives `psi(f)=0` for all `f in T`, which contradicts dense range in a Hilbert space with a unit vacuum `Omega`. Hence product Haar admits **no** Def.-44 limit in this class, even though all-tori `(H1)` with `varpi_0=1`, exact `(H2)` with unit constants, and Cor. 102 `BP(n_k,1)` hold. This covers the canonical plaquette trace `Phi_x=Re Tr U_{p(x)}` with any bounded `Z_k`.
2. **Explicit compactly supported limiting kernels (`Z_k=c a_k^{-2}`).** Let `Phi_x=Re Tr U_{p(x)}` with mean zero and `C_Phi := sum_{z in Z^4} Cov(Phi_0,Phi_z) > 0`. (`C_Phi = lim_{L} Var(sum_x Phi_x)/L^4 >=0` by translation invariance and finite range; the configuration `U_e=I` gives `sum_x Phi_x = 2L^4 !=0`, and continuity plus positive density of product Haar gives positive variance, so `C_Phi>0`.) For real `f,g in T` and fixed dyadic `tau>=0`, set `Z_{k}=c a_k^{-2}`. Expanding the covariance and applying `a_k^4 sum_x -> integral` gives
   `lim_k omega_k(vartheta(O_k(f)) tau_{tau/a_k} O_k(g)) = c^2 C_Phi integral_{R^4} f(x) g(x-tau e_0) dx`.
   At `tau=0` this is `c^2 C_Phi integral f g`, nonzero for `f=g`; for `tau` larger than the temporal diameter of `supp f`, the integral is zero. These numerical limits exist for all dyadic `tau`, and all one-point limits are zero, but they are not the two-point functions of any Def.-44 object: the theorem above excludes it, and directly `langle phi(f), e^{-tau H} phi(f) rangle=0` would force `phi(f)=0` by injectivity while its `tau=0` value is nonzero. Equivalently, a nonzero `f` autocorrelation has `K'(0)=0` and `K''(0) = -c^2 C_Phi integral (d_0 f)^2 < 0`, so it is not completely monotone (`K(tau)=integral e^{-E tau} dmu(E)` with `E>=0`) and is killed on a ray. The AC bound of Theorem B2 fails here: its left side is of order `Z_k^2 = c^2 a_k^{-4} -> infinity`.
3. **Concrete valid trivial Def.-44 limit.** Take `Phi_x=|Tr U_{p(x)}|^2` (mean `1` under Haar, bounded by `4`) and `Z_k=1`. Then `omega_k(O_k(f)) -> integral f` and, because the connected covariance is `O(a_k^4)`, the full two-point function converges to `integral f integral g` for every dyadic `tau`. Thus `H=C`, `Omega=1`, `H=0`, `psi(f)=(integral f) Omega` is a Def.-44 limit, and it is trivial. The AC bound holds (the covariance kernel has fixed finite range, so `C_f<infinity`). This shows product Haar is not excluded by the axioms: it simply cannot produce a nontrivial limit.
4. **AC and bounded `Z_k` do not supply existence.** With the mean-zero field `Re Tr U_{p(x)}` and `Z_k=1`, all one-point limits vanish, all two-point limits vanish (`Z_k^2 a_k^4 = a_k^4 -> 0`), and the AC bound holds with a uniform finite constant; yet `psi=0` violates dense range, so no Def.-44 limit exists. Thus `BP` (even with optimal constants) + AC + bounded `Z_k` does not imply existence of the Def.-44 limit; existence is logically independent, as Theorem A'/B2 and Theorem B2 state explicitly.
5. **No renormalization rescues nontriviality.** Theorem 2.3 allows arbitrary `Z_{k,j}` (bounded or not). The only case where a Def.-44 limit exists is the trivial one (`Z_k` finite and nonzero mean, or linear combinations); unbounded `Z_k` with nonzero mean makes one-point expectations diverge, and unbounded `Z_k` with mean-zero fields either fails to give a Def.-44 object (case 2) or has no limit (oscillation). Nontriviality would require `k`-dependent growing-stencil observables outside the canonical bounded-stencil class of Theorem A', which is not the class used in Cor. 102/Theorem A'.

**What C1 does and does not refute.** It does not refute Cor. 102, Theorem A', or their conclusions: for the trivial limit `H=C Omega`, `sigma(H)={0}`, `0` is simple, and the conditional "if nontrivial, gap `>=m_*`" is vacuous. It refutes any claim that the analytic inputs `(H1)` all tori + `(H2)` + Cor. 102 `BP` (even with optimal constants `varpi_0=1`, `C_A=C_B=Gamma=1`) imply existence of a nontrivial Def.-44 limit or force field-renormalization-independent nontriviality. Nontriviality is an independent input in the product-Haar model and remains `OPEN` for the actual tuned weak-coupling Wilson measures. Here the model measure is `beta_W=0<=k+2`, so it is also a valid instance of the quoted Cor. 166 range.

**Refinement of the inherited exploration.** The unfinished opening classified `Z_k a_k^2->0` as a "trivial Def.-44 limit". Strictly, `psi=0` is not a Def.-44 object because `psi(T)` would not have dense range in a Hilbert space with unit `Omega`; the correct statement is "no Def.-44 limit exists". The mathematically load-bearing conclusions (no nontrivial bounded-stencil Def.-44 limit; compactly supported-kernel obstruction for `Z_k~c a_k^{-2}`) are unchanged and are proved above.

## 3. Small-k boundary of the quoted Cor. 166 entrywise route (C2)

From the quoted Theorem 160/161/164, Lemma 126 and Corollary 165, the sharpened entrywise calculation (`research/H1_PROBE.md` 3.1; wave-39 finite-torus corridor report eq. (1)) is:
`b=2^k`, `B=6 beta_W`, `q=4 beta_W/(4 beta_W+1)`, `eta=48(1+B)^2 q^{b-4}`,
`K=B eta/(1-eta)`, `h=B(B+1)eta/(1-eta)+K^2`, `c(L)=(4L^4-1)K^2/(1-h)`.
For `eta<1`, `h<1`, Cor. 165 requires `c(L)<=1/3`, equivalent exactly to
`L^4 <= L^4_max := (1-h)/(12K^2)+1/4`.
A legal even side is any even `L` with `2n+4<=L` and `L^4<=L^4_max`; set `L_max_even = 2 floor((L^4_max)^{1/4}/2)`.

**Monotonicity.** For `beta_W>=0`, `q=4 beta/(4 beta+1)` is strictly increasing; `(1+6 beta)^2` is nondecreasing; hence `eta,K,h` are strictly increasing while `eta<1` (respectively `h<1`). Thus `1/(1-h)` and `K^2` increase, so `c(L)` strictly increases with `beta_W` on the feasible region; also `c(L)` strictly increases in `L`. Hence the feasible `beta_W` set at fixed `k,L` is a downward-closed interval of integers, and at fixed `k,beta_W` it suffices to check the largest even side.

**Exact boundary table (decimals are `NUMERICAL` readings of exact `Fraction`s; all comparisons in `checks.log` are exact).**

| `k` | `beta_W=k+2` | `log10 eta` | `log10 K` | `log10 h` | `L^4_max` (approx) | `L_max_even` | `c(8)` (approx) | verdict of entrywise route |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 10 | 12 | -3.726 | -1.869 | -0.0052 | 5.7028 | none (`L4<6^4`) | 250.376 > 1/3 | fails |
| 11 | 13 | -11.433 | -9.540 | -7.643 | 1.0039795e18 | **31654** | 1.36e-15 <= 1/3 | **passes for even `L=8,...,31654`** |
| 12 | 14 | -25.914 | -23.990 | -22.061 | 7.9635701e46 | 531223100504 | 1.71e-44 <= 1/3 | passes (anchor, matches accepted row) |

For `k=11, beta_W=13`: exact brackets `31654^4 <= L^4_max < 31655^4`; `c(31654)=0.3333253084 <= 1/3` and `c(31656)=0.3334095586 > 1/3`. Also `31654 < e^{2^11/(17*11)}` is certified by the exact integer inequality `27^2048 > 31654^187 * 10^2048` (using `e>27/10`); numerically the quoted exponential side is `57060.74`, so the entrywise proof at `k=11` covers the interval `[8,31654]`, not all tori up to the quoted side. For `k=10, beta_W=12`, already `c(6)=79.21>1/3` and `c(8)=250.38>1/3`, so no torus with `n>=2` passes.

**Exact integer `beta_max` at the minimal torus `L=8` (`n=2`).**

| `k` | exact `beta_max(L=8)` | lower witness | first failure | quoted `k+2` |
|---:|---:|---|---|---:|
| 10 | **11** | `c(8)=0.04557<=1/3` at `beta=11` | `c(8)=250.376>1/3` at `beta=12` | 12 (fails) |
| 11 | **21** | `c(8)=0.24802<=1/3` at `beta=21` | `h=1.3895>=1` at `beta=22` | 13 (passes) |

At `k=10,beta=11`, `L^4_max=29956.61`, `L_max_even=12` (`c(12)=0.23073<=1/3`, `c(14)=0.42746>1/3`). At `k=11,beta=21`, `L^4_max=5504.83`, `L_max_even=8` (`c(8)<=1/3`, `c(10)=0.60554>1/3`).

**Verdict.** The quoted `k>=12` in Cor. 166 is not sharp for its entrywise column-sum proof: `k=11` already passes at the quoted coupling `beta_W=13` and minimal torus `L=8`, and in fact for all even `L` up to `31654`. The exact sharp boundary over `k` at `beta_W=k+2,L=8` is `k*=11`; `k=10` fails. This does **not** assert Cor. 166 is false for `k<12` or that `BP` fails outside the entrywise bound; it only locates the proof-route boundary exactly. At `beta_W=0`, `q=eta=K=h=c=0` for every `L`, so the same route gives `BP(n,1/2)` on all tori, consistent with C1.

## 4. Diagonal volume-growth boundary (C3)

Theorem A'/B2 requires both `L_k->infinity` and `L_k a_k->infinity`. In the diagonal dyadic family `L_k=2^k L_{0,k}`, `a_k=2^{-k}a_0`:

- `L_k->infinity` is automatic for every legal `L_{0,k}>=2n_0+4` (constant or growing).
- `L_k a_k = L_{0,k} a_0`, so `L_k a_k->infinity` is exactly `L_{0,k}->infinity`, which is **not** imposed by Cor. 166: the legal constant choice `L_{0,k}=2n_0+4` (even) satisfies `2n_0+4<=L<=e^{2^k/(17k)}` for all `k>=12` (for `n_0=2`, `8<e^{4096/204}` is certified exactly by `27^4096 > 8^204 * 10^4096`) and produces `BP(n_0,1/2)` on coarse tori of side `2n_0+4` at every `k` (block law), but physical side `L_k a_k=(2n_0+4)a_0` is constant. Such a diagonal sequence lies outside Theorem A'/B2's thermodynamic scaling and cannot yield their continuum conclusion.
- Legal growing choices do exist: with `m_k=floor(2^k/(34k))`, `L_{0,k}=2^{m_k}` is even, `L_{0,k}>=8` for `k>=12`, `L_{0,k}->infinity`, and `ln L_{0,k}=m_k ln 2 < m_k <= 2^k/(34k) < 2^k/(17k)`, hence `L_{0,k}<e^{2^k/(17k)}` for all `k>=12`. Thus the volume-growth hypothesis is compatible with Cor. 166 but logically independent of it; the diagonal route must add `L_{0,k}->infinity` explicitly.

This is a quantifier boundary, not a counterexample to Theorem A': sequences violating `L_{0,k}->infinity` are outside its hypotheses. It prevents the informal inference "Cor. 166 already supplies a diagonal sequence satisfying Theorem A'".

## 5. Checks and reproduction

`python3 checks.py` (run in the report's working directory; pure Python 3 standard library, deterministic, no file reads/network) writes the same output as `checks.log`: `TOTAL PASS=118 FAIL=0`, exit `0`.

- `S1`: cube counts `n^4` (`n=2..8`); sharpness `E_n/Var=1` for the single-link trace; `beta_W=0` gives `q=eta=K=h=0`.
- `S2`: `C_{B,j}=(n_j/(2n_{j-1}))^4=1` for `n_0=2,3,4`, `j=1..7`; Cor. 102 `varpi=min(1,1)/1=1`.
- `S3`: exact `Fraction` `eta,K,h,L^4_max,c(L)` at `k=10,11,12`; brackets `31654^4<=L^4_max<31655^4`; `c(31654)<=1/3<c(31656)`; exact integer boundary `beta_max(L=8,k=10)=11`, `beta_max(L=8,k=11)=21`; exact big-integer certificate `31654<e^{2048/187}`; `k=12,beta=14` anchor `L_max_even=531223100504`.
- `S4`: exact `L_k a_k=L_0 a_0` constancy and `L_k>=2n_k+4` for `k=12..20`; exact `8<e^{4096/204}`; growing `L_{0,k}=2^{floor(2^k/(34k))}` legal and unbounded on `k=12..40`.
- `S5`: scaling exponents `a_k^8 a_k^{-4}=a_k^4`, `Z_k=a_k^{-2}` critical scaling, `Z_k=1` vanishing kernel, unbounded `Z_k` one-point divergence sample at `k=12`.
- `S6`: rational support-separation arithmetic for the large-`tau` independence step.

## 6. Scope, ledger status change, and credits

**Ledger change for C07-L5.** Opening: informal zero-coupling remark + unfinished `k=10,11`/constant-`L_0` exploration. Result: exact model theorem (C1) with sharp constants and explicit existence/AC classification (C4), exact small-`k` route boundary (C2), exact volume-growth quantifier boundary (C3). Status: the "nontriviality is not implied" statement is sharpened to "nontriviality is impossible for an explicit model satisfying all analytic hypotheses with optimal constants, and no bounded-stencil renormalization can change this", and the two quantifier boundaries are certified. Still `OPEN`: actual tuned weak-coupling 4D SU(2) Wilson all-tori `(H1)`, `(H2)_diag`, Def.-44 existence/nontriviality/regularity, `(M1)-(M4)`, mass gap. No toy/model statement is promoted to actual Wilson.

**Credits (read-only inputs).** Quoted Cor. 102, Definition 44, Definition 62, Theorem 84, Theorems 160/161/164, Cor. 165/166, Theorem A'/B2 statements and constants are taken from the corpus surveys (`research/H1_PROBE.md`, `research/M3_PROBE.md`, `research/THEOREM_A_TO_SMITH.md`, `research/CORE_REDERIVATION.md`); the sharpened entrywise formula and its `k=12..16` anchor row are from the wave-39 finite-torus corridor report; the `beta_W=0` opening is that report's section 1.2; the `k=10,11` boundary algebra and constant-`L_0` quantifier were left as exploratory scripts in the wave-40 red-team slot and are here turned into certified statements. No external files or unlicensed material were copied; no network was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
