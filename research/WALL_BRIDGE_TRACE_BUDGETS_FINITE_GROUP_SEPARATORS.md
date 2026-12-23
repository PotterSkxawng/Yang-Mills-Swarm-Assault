# report - B2 Breach-Independent: Wall bridges SC-W/FT-W and separators

**Slot:** report (Opening 38, B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23
**Role:** independent second-method attack on repaired total-trace/FVC-budget forms, level-uniform constants, finite-group pure-link separators, and exact trace multiplicity budgets.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Artifacts:** `REPORT.md`, `checks.py`, `checks.log` (`python3 checks.py`: **163 PASS / 0 FAIL**, pure Python 3 stdlib, Decimal precision 70).

## 0. Verdict at a glance

1. **Exact trace-multiplicity budget (`PROVED`, sharp).** For any finite positive transfer spectrum on a transverse torus, with excited trace `theta(t)=sum_j e^{-t E_j}`, total excited multiplicity `M`, and `X=theta(l0)`, the two-time FVC increment satisfies the sharp two-sided bracket
   `f(X) <= b = 2 log(1+X) - log(1+theta(2 l0)) <= g_M(X) := 2 log(1+X) - log(1+X^2/M)`,
   with `f(X)=g_1(X)` (the FVC Theorem lower envelope) and `sup_M g_M(X)=g_inf(X)=2 log(1+X)` (the multiplicity-free FVC upper envelope). Equality in the upper bound is attained exactly by `M` degenerate modes at one energy. This upgrades the earlier single-mode model table to a theorem for arbitrary finite spectra with a multiplicity bound.
2. **Repaired total-trace FT-W (`PROVED` implication; actual Wilson `OPEN`).** The literal `FT-W` in `WALLS_EQUIVALENCE` is false: independent Decimal recomputation gives the three finite positive counterexamples `D = 7.49393046`, `28.22324622`, `10.35981676` (all `>> 2/137`), and a new rational-eigenvalue witness with `D = 29.94830823`. The repaired total-trace form using full gap `m_i`, total trace at a shorter time `t*`, and the sharp budget `sum_i w_i g_{M_i}(X_i) <= 2/137`, `X_i = Theta_i e^{-m_i(l0-t*)}`, is sufficient and contains the earlier multiplicity-free repair as `M_i = infinity`. Exact uniform thresholds are tabulated (`u_M`: `4.86854994e-4` at `M=1`, `4.86736423e-4` at `M=infinity`; for the SU(2) flux multiplicity `M=7`, `4.86753354e-4`). All roots agree with the earlier table to the quoted digits.
3. **Level-uniform SC-W constants (`PROVED` algebra; actual Wilson `OPEN`).** The repaired SDPI rate form needs constants uniform in level `j`, torus, cutoff and tuning. The exponential product bound `exp(2K/n0)` is valid but very loose: the exact product is
   `Gamma_inf(a) = prod_{r>=0} (1 + a 2^{-r})`, `a = K/n0`, `log Gamma_inf(a) = sum_{r>=1} (-1)^{r+1} a^r/[r(2^r-1)]` for `a<2`.
   At the worked constants `K0=K1=1, C_A^0=2, m=1` (`K=11, n0=2`) this gives `Gamma_inf(5.5)=181.8264` instead of `exp(11)=59874.1` (factor `329.3`), improving `varpi = 1/(2 Gamma_inf)` from `8.3509e-6` to `2.7499e-3`. Two explicit quantifier counterexamples show level-uniformity is indispensable: pointwise `O(1/n_j)` bounds with `K_j=n_j` give product `2^k`, and a 2x2 PSD operator family with positive level-dependent margin `m_j=2^{-j} -> 0` forces `C_{B,j} >= 1 + alpha_j/m_j -> infinity` (product over 32 levels `> 10^141`). Minor corrections: the displayed product denominator in the earlier repair is off by one index, its `exp(2K/n0)` overcounts by a factor `2` in the exponent for that written product, and the boundary `K` formula is `K0+2K1+8K1/(1-a)=K0+10K1` at `a=0` (`11` for `K0=K1=1`), not the printed `K0+6K1`.
4. **Finite-group pure-link separators (`PROVED` in constrained pure-link class; not finite-beta Gibbs).**
   - **Reverse separator, every finite group.** For a finite gauge group `G` of order `>=2`, the flat coarse constraint on the refined torus has exact defect
     `D = 15 log(c_4(G)/|G|)`, `c_4(G)=#{(g1,g2,g3,g4) in G^4 pairwise commuting}`.
     Since `c_4(G) >= 2|G|-1` for every `|G|>=2`, `D >= 15 log(3/2) = 6.081977 > 2/137` always. Exact values: `Z2: 31.191623`, `Z3: 49.437553`, `S3: 45.667837`, `D4 and Q8: 67.826829`, `A4: 58.068015`, `S4: 66.462252`. For abelian `G`, `c_4=|G|^4` recovers `D=45 log|G|`; for all finite abelian `G` the `(H2)` `(1,1,1)` and `BP_loc(n_k,1)` proofs extend verbatim from the earlier `Z_N` argument. For non-abelian `G`, `(H2)` and failure of full `BP`/`(H1)` are `PROVED`, while the gauge-trivialization extension of `BP_loc` is labelled `PROOF SKETCH WITH GAPS`.
   - **Forward separator, finite groups.** For every finite group `G0`, every `N>=3` and even fine side `M_s`, the finite group `G=G0 x Z_{M_s N}` carries a discrete-holonomy pure-link measure with rank-one transfer (`D=0`, `E` holds on every box), product-Haar lower pushforwards (`BP(n0,1)` and all lower split steps `(1,1)`), and top-step lower bound `C_A >= (9/16) L0/n0`. The same holds for cyclic `Z_{M_s N}` with `G0` trivial. Thus the `E`-holds-but-`(H2)_diag`-fails separator is no longer special to SU(2)/compact continuous groups.
5. **Actual 4D SU(2) Wilson status unchanged (`OPEN`).** Neither cross-wall implication is proved or refuted for actual finite-beta Wilson measures. All new separators live in singular constrained pure-link classes; the repaired bridge hypotheses (`FT-W^*`, `SC-W^*`) remain open for actual Wilson and intermediate non-Wilson tower laws. The full-range `(H2)_diag` no-go remains conditional on `(GC*)`.
6. **External report integration.** The verified external survey finds **no** new input for `E`, `(H1)`, `(H2)` or `(P)`: an external public claim October package (commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves existence, not unique infinite-volume limit or mass gap; Alpoge-Sussman (cite only, no licence) is subsequential SU(2) existence; Shoal issues #8/#11 confirm rerun/build but no gap; Cohen one-phase equivalences, Piazza-Shen 2D LSI, rStation strong-coupling LSI/purity, arhancanli/da Silva conditional reductions all lack a 4D weak-coupling seed. They calibrate method/constants only; none alters our `OPEN` verdict.

---

## 1. Exact trace-multiplicity budget and repaired FVC/FT-W forms

### 1.1 Pinned notation (`QUOTE` from FVC Theorem / report)

On the four transverse spatial tori `T_i(l0)` (`i=0,1,2,3`), normalized positive transfer operators have simple Perron eigenvalue `1`; excited energies `{E_j}` give
`theta_i(t)=sum_j e^{-t E_j}`, `z_i(t)` zero-flux trace, `phi_i(t)` electric-flux trace, `theta_i=z_i+phi_i`, full gap `Delta_i=min(Delta_{0,i},Delta_{flux,i})`, weights `w=(8,4,2,1)`, `D=2/137`,
`b_i = 2 log(1+theta_i(l0)) - log(1+theta_i(2l0)) >=0`, and `D_N=sum_i w_i b_i`.
The FVC purity sandwich states `f(theta_i(l0)) <= b_i <= 2 log(1+theta_i(l0))` with `f(X)=2log(1+X)-log(1+X^2)`.

### 1.2 Theorem A - exact multiplicity envelope (`PROVED`, sharp)

Let a finite positive excited spectrum on one torus have energies `E_j>=0` (`j=1,...,M`, at most `M` states counted with multiplicity) and put `X=theta(l0)=sum_j e^{-l0 E_j}`. Then

```
f(X) <= b = 2 log(1+X) - log(1+theta(2 l0)) <= g_M(X) := 2 log(1+X) - log(1 + X^2/M).
```

*Proof.* Let `a_j=e^{-l0 E_j} in (0,1]`. Then `X=sum_j a_j`, `theta(2l0)=sum_j a_j^2`. By Cauchy-Schwarz `X^2 = (sum_j a_j)^2 <= M sum_j a_j^2`, so `theta(2l0) >= X^2/M`; also `theta(2l0) <= X^2` because cross terms `2 sum_{j<k} a_j a_k` are nonnegative. Since `Y -> 2log(1+X)-log(1+Y)` is decreasing in `Y`, substituting the two bounds gives the claim. Equality in the upper bound holds iff all `a_j` are equal (all `M` states degenerate at the same energy), where `theta(l0)=X=M e^{-l0 E}` and `theta(2l0)=X^2/M`; equality in the lower bound holds for `M=1` (or rank one). At `M=1`, `g_1=f`; as `M->infinity`, `g_M(X) -> g_inf(X)=2log(1+X)`. Monotonicity: `d/dX g_M(X) = 2(M-X)/((1+X)(M+X^2)) >0` for `0<X<M`, while `f'(X)=2(1-X)/((1+X)(1+X^2))` is positive only for `X<1`; all FVC thresholds lie in `X<<1`. ∎

**Consequence (`PROVED`).** For a spectrum satisfying full gap `Delta_i >= m_i`, total trace at a shorter time `t*<l0` `theta_i(t*) <= Theta_i`, and total multiplicity `M_i`, one has `X_i=theta_i(l0) <= min(Theta_i e^{-m_i(l0-t*)}, M_i)`, and since `g_{M_i}` is increasing on `(0,M_i)`,
`b_i <= g_{M_i}(X_i^*)`, `X_i^* := min(Theta_i e^{-m_i(l0-t*)}, M_i)`.
If `sum_i w_i g_{M_i}(X_i^*) <= 2/137`, then `D_N(h;l0) <= 2/137`, i.e. Smith `E` holds (`D_N=sum w_i b_i`). This is a sharp total-trace/FVC-budget repair; it reduces to the earlier multiplicity-free `2log(1+X)` form for `M_i=infinity`.

### 1.3 Repaired FT-W forms

- **`FT-W^star` (multiplicity-aware total-trace budget; implication `PROVED`).** There exist `l0`, `K`, `t*<l0`, finite `m_i>0`, `Theta_i>=0`, and integers/conventions `M_i in {1,2,...,infinity}` such that for all `N>=K` and each transverse torus `T_i(l0)`: full gap `Delta_i>=m_i`, total excited trace `theta_i(t*) <= Theta_i`, excited multiplicity `<= M_i`, and
  `sum_i w_i g_{M_i}(min(Theta_i e^{-m_i(l0-t*)}, M_i)) <= 2/137`.
  Then `E` holds. The multiplicity-free form `M_i=infinity` is the earlier repaired `FT-W` (full gap + total trace + sharp inequality `sum w_i 2log(1+X_i) <= 2/137`); for uniform `X_i<=Theta e^{-m(l0-t*)}` it is equivalent to `Theta e^{-m(l0-t*)} <= eta_* = e^{1/2055}-1 = 4.867364226e-4`. Splitting neutral/flux and using `z_i(t0)<=Theta_i`, `phi_i(tf)<=Phi_i`, gaps `m_i,Delta_i`, with `X_i=Theta_i e^{-m_i(l0-t0)}+Phi_i e^{-Delta_i(l0-tf)}` gives the corresponding split-budget form.
- **Actual Wilson status:** `OPEN`. Uniform full gap, total trace and finite uniform multiplicity `M_i` at a uniform crossover time all remain unproved along Smith's tuning `beta_N(h)>=e^{20}/2`. `M_i` is finite at each cutoff but no uniform bound is known; the `M=infinity` form is the safe Wilson-facing sufficient statement.
- **Sharp closed-form thresholds (`PROVED` algebra).** Solving `g_M(x)=c` with `Q=e^c` gives `(M-Q)x^2+2Mx+M(1-Q)=0`, hence the small root
  `x_M(c) = (sqrt(M Q (M+1-Q)) - M)/(M-Q)` for `Q<M+1` (and no restriction if `Q >= M+1`); for `M=1` this is `x_1(c)=(sqrt(Q(2-Q))-1)/(1-Q)`. These exact roots were verified to 55+ digits against `g_M(x_M)=c`; the `M=infinity` root is `e^c-1`.

### 1.4 Tables (exact Decimal roots)

Per-torus necessary thresholds from `f(theta_i)<=D_*/w_i` (`M=1`): `w=8: 9.13242517e-4`; `w=4: 1.82815764e-3`; `w=2: 3.66303649e-3`; `w=1: 7.35320720e-3`.

Uniform single-time threshold `x_unif(M)` from `15 g_M(x)=D_*` and single-mode/degenerate gap requirement `Delta*S >= log(M/x_M)`:

| M | x_unif(M) | Delta*S = log(M/x_M) | earlier quoted theta_c(M) |
|---:|---:|---:|---:|
| 1 | 4.8685499419e-4 | 7.627544 | 4.86855e-4 |
| 2 | 4.8679569396e-4 | 8.320813 | 4.86796e-4 |
| 4 | 4.8676605468e-4 | 9.014021 | 4.86766e-4 |
| 7 | 4.8675335434e-4 | 9.573663 | (new: 7 SU(2) flux sectors) |
| 8 | 4.8675123775e-4 | 9.707199 | 4.86751e-4 |
| 16 | 4.8674382995e-4 | 10.400361 | 4.86744e-4 |
| 64 | 4.8673827441e-4 | 11.786667 | 11.787 |
| 1000 | 4.8673654113e-4 | 14.535543 | 4.867365e-4 |
| infinity | 4.8673642261e-4 (=eta_*) | - | - |

The earlier table agrees to all quoted significant digits; our contribution is the general finite-spectrum theorem (Theorem A), the closed-form `x_M(c)`, and the exact `M=7` SU(2) flux row. The tiny multiplicity dependence of `x_unif` at fixed single-time trace is expected because `g_M-f = log((1+X^2)/(1+X^2/M)) ~ X^2(1-1/M)`; the major `log M` dependence appears in the gap requirement `Delta*S`.

---

## 2. Literal vs repaired FT-W: independent counterexample audit

All counterexamples are finite positive centre-graded spectra with simple Perron eigenvalue `1` (strict positivity can be restored by an arbitrarily small perturbation without changing the inequalities). They are not claimed to be actual Wilson transfer operators.

| Witness | Spectrum | Literal FT-W data | `theta(1)`, `theta(2)` | `b`, `D=15b` (Decimal) |
|---|---|---|---|---|
| A (`COUNTEREXAMPLE`) | vacuum + one flux state `E=1` | `l0=1,t*=1/2,m=1,Theta=1`: gap `1>=1`, `z(t*)=0<=1`, total `theta(t*)=e^{-1/2}=0.60653<=1` | `e^-1`, `e^-2` | `b=0.49959536399`, `D=7.49393045990` (`5.13e2 D_*`) |
| B (`COUNTEREXAMPLE`) | no neutral; 7 flux states `E=1` | `l0=1,t*=1/2,m=1,Theta=0`: full gap `1>=1`, `z(t*)=0<=0`; total `theta(t*)=4.2457` (unbounded by `z`) | `7e^-1`, `7e^-2` | `b=1.88154974795`, `D=28.2232462192` (`1.93e3 D_*`) |
| C (`COUNTEREXAMPLE`) | zero-flux gap `infinity`; one flux state `E=0.1` | `l0=1,t*=1/2,m=1,Theta=1`: zero-flux gap `inf>=1`, `z(t*)=0<=1`, total `theta(t*)=e^{-0.05}=0.95123<=1`; full gap only `0.1<1` | `e^-0.1`, `e^-0.2` | `b=0.69065445077`, `D=10.3598167615` (`7.10e2 D_*`) |
| D (`COUNTEREXAMPLE`, new rational witness) | no neutral; 7 flux states `lambda=1/2` (`E=log2`) | `l0=1,t*=1/2,m=log2,Theta=5`: full gap `log2>=log2`, `z(t*)=0`, total `theta(t*)=7/sqrt2=4.94975<=5` | `7/2`, `7/4` | `b=1.99655388187`, `D=29.9483082281` (`2.05e3 D_*`) |

Defects of the literal `FT-W`: (i) no quantitative FVC scale inequality, so any fixed positive gap/finite trace passes even with `t*` close to `l0`; (ii) `z_i` is only the zero-flux trace, not total `theta_i=z_i+phi_i`; (iii) "gap" is unspecified (zero-flux vs full); witness C exploits the zero-flux gap `infinity` while a low flux mode saturates `D`. Repaired `FT-W^star` rejects all four: e.g. witness A gives `30 log(1+e^{-1/2})=14.222 >> 2/137` and even the `M=1` exact budget gives `15 f(e^{-1/2})=9.523 >> 2/137`; witness B gives `b=g_7(7e^{-1})` exactly, showing why the `M=7` flux multiplicity budget is the relevant envelope.

---

## 3. Level-uniform SC-W constants

### 3.1 Repaired statement and exact product

**`SC-W^star` (`PROVED-CONDITIONAL` implication; actual Wilson `OPEN`).** There exist `C_A^0>1`, `m>0`, `K_0,K_1<infinity` such that for every legal dyadic tower level `j=1,...,k`, every intermediate law, uniformly in torus size, cutoff, tuning **and level `j`**,
`alpha_j <= C_A^0 - m`, `beta_{0,j} <= 1 + K_0/n_{j-1}`, `kappa_j <= K_1/n_{j-1}`.
Then for `n_{j-1} >= max(4,2K_1)`, setting `C_{B,j}=1+K/n_{j-1}`, `K=K_0+2K_1+4C_A^0K_1/m`, the Gram closure gives `S(n_j,n_{j-1};C_A^0,C_{B,j})`, and along `n_j=2^j n_0`
`Gamma_k = prod_{j=1}^k C_{B,j} <= prod_{j=1}^k (1 + K/(2^{j-1}n_0)) < Gamma_inf(K/n_0) := prod_{r=0}^infinity (1 + (K/n_0)2^{-r}) < infinity`.
Hence diagonal `BP(n_k,varpi)` with `varpi = min(1/2,1/C_A^0)/Gamma_inf(K/n0) >0` (and the continuum gap conditional on existence/nontriviality/regularity, unchanged from the consumer chain). For `|a|<2`, `a=K/n0`,
`log Gamma_inf(a) = sum_{r>=1} (-1)^{r+1} a^r/[r(2^r-1)]`; in general the truncation `Gamma_inf(a) <= [prod_{r=0}^{J-1}(1+a2^{-r})] exp(a 2^{1-J})` is certified (at `J=240`, tail log `<=10^{-71}` for our parameters).

### 3.2 Constants and comparison

- Worked constants `K0=K1=1, C_A^0=2, m=1` give `K=11, n0=2`; exact `Gamma_inf(5.5)=181.826416658` versus `exp(2K/n0)=exp(11)=59874.14`: a factor `329.29`. Correspondingly `varpi_exact=1/(2 Gamma_inf)=2.749875e-3` versus `varpi_naive=0.5 e^{-11}=8.350850e-6`.
- `K0=1,K1=1,n0=2` optimizer: `m*=4.828427`, `u*=C_A^0=5.828427`, `K(m*)=7.828427`, `varpi*=6.832914e-5`, matching the earlier table row `6.833e-5`; for `K0=0`, `varpi*=1.8574e-4`, matching `1.857e-4`. `K_1^*=n0(1-a)^2/[16(1+a)]=1/8` at `n0=2,a=0`.
- Boundary formula correction (also flagged by the report referee): inserting `u=2, m=1-a` into `K(m)=K0+2K1+4uK1/m` gives `K=K0+2K1+8K1/(1-a)=K0+10K1` at `a=0`; at `K0=K1=1` this is `11`, not the printed `K0+6K1=7`.
- Product indexing: the earlier written bound `prod_{j=1}^k(1+K/(2^j n0)) <= exp(2K/n0)` is valid but overcounts: its exact product limit is `Gamma_inf(K/n0)/(1+K/n0)` with `sum K/(2^j n0)=K/n0`, so `exp(K/n0)` would already suffice; with the Gram convention `n=n_{j-1}` the product is `prod_{j=1}^k(1+K/(2^{j-1}n0)) -> Gamma_inf(K/n0)` and `sum = 2K/n0`, so `exp(2K/n0)` is valid. In both cases the exact `Gamma_inf` is the sharp level-uniform constant.

### 3.3 Level-uniformity is not cosmetic: explicit counterexamples

1. **Level-dependent `O(1/n_j)` constants (`COUNTEREXAMPLE`, abstract).** With `K_j=n_j=2^j n0`, `beta_{0,j}=1+1/n_j` satisfies `beta_{0,j}-1=O(1/n_j)` separately at every level, but `C_{B,j}=1+1=2` and `prod_{j=1}^k C_{B,j}=2^k -> infinity` (`1.84e19` at `k=64`). Exact summability criterion: if `C_{B,j}=1+a_j/n_{j-1}`, then `Gamma_k=prod_{j=1}^k(1+a_j/(2^{j-1}n0))` converges iff `sum_j a_j 2^{-(j-1)} < infinity` (since `log(1+x)~x`); level-uniform `a_j=O(1)` is sufficient but not necessary (e.g. `a_j=2^j/j^2` gives summable `sum 1/j^2`).
2. **Level-dependent positive alpha margin (`COUNTEREXAMPLE`, explicit 2x2 PSD operators).** Fix any `C_A^0>1` and let `j` range over large levels with `m_j=2^{-j}`, `alpha_j=C_A^0-m_j>=1`. On `R^2` take `T=I_2`, `T_A=alpha_j P_{e1}`, `T_B=P_{v_j}` with `v_j=(1/sqrt(alpha_j), sqrt(1-1/alpha_j))` (so `cos^2 angle(e1,v_j)=1/alpha_j`). Then in the exact Gram dictionary `alpha=alpha_j`, `beta=1`, `delta^2=||T_A T_B^{1/2}||^2 = alpha_j^2 cos^2 angle = alpha_j`. Gram's necessary condition `(C_A^0-alpha_j)(C_B-1)>=delta^2` becomes `m_j(C_B-1)>=alpha_j`, i.e. `C_B >= 1+alpha_j/m_j = 1+(C_A^0-2^{-j})2^j -> infinity`; the product of required `C_B` over just 32 levels is `>10^141`. Hence `m_j>0` at each level cannot replace a uniform positive `m>0` in `SC-W^star`; the Gram closure genuinely requires the fixed margin `m`.

---

## 4. Finite-group pure-link separators

### 4.1 Reverse separator (`E` fails, `(H2)` holds) for every finite group

Let `G` be a finite group, `|G|=N>=2`. On coarse torus `Lambda_{L0}` (`V=L0^4` sites), let `c_b` be the block side `b=2^k` Haar refinement to the fine torus `Lambda_{bL0}` with uniform link measure on `G`. Define `mu` by conditioning the fine uniform link law on `c_b(U)` being a flat coarse `G`-connection. Then:
- `Z(S)=|Flat_G(L0)|/N^{4V}`, `Z(2S)=|Flat_G(2L0)|/N^{4*16V}`.
- Flat connections on a `d`-torus correspond to conjugacy classes of commuting `d`-tuples; each class contributes `N^V/|C_G(tuple)|` connections, so `|Flat_G(L)|=N^{V-1} c_4(G)` (`PROVED`; check abelian: `N^{V-1}N^4=N^{V+3}`).
- Therefore `D = 16 log Z(S) - log Z(2S) = 16 log|Flat(L0)| - log|Flat(2L0)| = 15 log(c_4(G)/N)` exactly (`PROVED`).
- **Universal failure of `E` (`PROVED`).** Every finite group `N>=2` has at least the `N` diagonal tuples `(g,g,g,g)` and the `N-1` tuples `(g,g,g,e)` (`g!=e`), all pairwise commuting, so `c_4(G) >= 2N-1`. Thus `c_4/N >= 2-1/N >= 3/2`, and `D >= 15 log(3/2)=6.081977 >> 2/137` for **every** finite group of order `>=2`. For abelian `G`, `c_4=N^4`, so `D=45 log N`.
- **Exact values (`PROVED` by exhaustive finite enumeration in `checks.py`):**

| G | order | c4(G) | c4/order | D |
|---|---:|---:|---:|---:|
| Z2 | 2 | 16 | 8 | 31.191623 |
| Z3 | 3 | 81 | 27 | 49.437553 |
| Z4 | 4 | 256 | 64 | 62.383246 |
| V4 | 4 | 256 | 64 | 62.383246 |
| S3 | 6 | 126 | 21 | 45.667837 |
| D4 | 8 | 736 | 92 | 67.826829 |
| Q8 | 8 | 736 | 92 | 67.826829 |
| A4 | 12 | 576 | 48 | 58.068015 |
| S4 | 24 | 2016 | 84 | 66.462252 |

- **`(H2)` exact (`PROVED` via quoted v7 Thm 110 for compact groups; finite groups are compact with Haar = uniform):** `S(n_j,n_{j-1};1,1)` at every dyadic step, hence `(H2)` with `(C_A,C_B,Gamma)=(1,1,1)`.
- **Full `BP` and coarse `(H1)` fail (`PROVED`):** any global holonomy class function nonconstant on the flat law (for abelian `G`, a character of `G^4`; for nonabelian `G`, a matrix trace of a faithful representation applied to a noncontractible holonomy) is measurable from outside every cube, has positive variance, and `P_x f=f`, so `E_{n_k}(f)=0`; similarly coarse `BP(n0,varpi0)` fails for every `varpi0>0`.
- **`BP_loc(n_k,1)`:** for every finite **abelian** `G` the earlier holonomy-label proof extends verbatim (`h in G^4` global label; local gauge-invariant functions independent of `h`; `K` preserves the mean-zero-in-`h` subspace; exponent `(n0/L0)^4`). For **non-abelian** `G`, a gauge-trivialization argument on the enlarged contractible coarse box containing the support of a local `f` reduces the conditional fine law to the trivial-connection fiber, so the same step is expected to work; we label this non-abelian `BP_loc` extension `PROOF SKETCH WITH GAPS`.
- **Scope:** constrained pure-link class (singular flat coarse constraint); not a finite-beta Wilson/Villain Gibbs measure. Does not refute `(H1)+(H2)+BP_loc => E` or any actual Wilson statement.

### 4.2 Forward separator (`E` holds, top `(H2)` step fails) for finite groups

**Theorem B (`PROVED`, constrained pure-link class).** Let `G0` be any finite group and let `N>=3`, `M_s` be an even fine 3D side (with `L=M_s/2` even and `M_s>=2n+4`). Set `G=G0 x Z_{M_s N}` (or `G=Z_{M_s N}` if `G0` trivial) and fix a generator `omega` of the cyclic factor. Let `k in {0,...,N-1}` uniform, `h_k=omega^k`, so `h_k^{M_s}=omega^{M_s k}=:H_k` runs over the order-`N` subgroup `H`. Let `phi` be the class function (constant on `G0` classes, depending on `H_k` as `cos(2 pi k/N)`). On the 3D torus `Lambda_{M_s}`, put path links i.i.d. uniform on `G`, independent of `(k,g_hat)`, and non-path links equal to the pure-gauge flat configuration `(g_hat(x) h_k(x,mu) g_hat(x+e_mu)^{-1})` with `h_k(x,0)=h_k`, `h_k(x,nu)=1` for `nu!=0`. Define `g_y=phi(P_y)` and `f=|S_corr|^{-1} sum_{y in S_corr} g_y` with `S_corr={y: y1,y2 not both even}` (`|S_corr|=3 M_s^2/4`). Then:
1. `P_y=g_hat(0,y) H_k g_hat(0,y)^{-1}`, `phi(P_y)=cos(2 pi k/N)` independent of `y`, so `f=X` has mean `0` and variance `sigma^2=1/2` (`N>=3`). For `N=2` `Var=1` and the same proof works with `sigma^2=1`.
2. The 3D cube conditional-variance bound is `E_n^{(3)}(f) <= (16/9)(n/M_s) sigma^2 = (8/9)(n/M_s)` for `N>=3`, so `Var(f)/E_n^{(3)}(f) >= (9/16) M_s/n`.
3. Assembling the 4D product-over-time pure-link measure (temporal links i.i.d. uniform on `G`, each time slice an independent copy of the 3D measure, no temporal plaquettes): the time transfer operator is rank one (`D=0`, `theta_i=0`), so `E` holds on every box and torus; all lower dyadic pushforwards are product Haar on the coarse torus (products of path links are uniform on `G`, temporal links likewise), satisfying `BP(n0,1)` and all lower split steps `S(n_j,n_{j-1};1,1)`. At the top side-2 split, testing `f_4` supported on the odd time slice gives `E'_{n_k}(f_4)=E_{n_k}^{(3)}(f)` and `mu(Var(f_4|c_k))=Var(f_4)=sigma^2`, forcing `C_A >= (9/16)(L0/n0)` (for `N>=3`), which diverges along legal `L0=2^k` sequences.
4. The same product-Haar step uses the exact cube-incidence identity: for product Haar on any finite/compact group, a nonconstant Fourier component supported on a nonempty link set `A` has `E_n/Var >= n^d/L^d` since each fixed link lies in `n^d` cube translates; verified for `(d,L,n)=(3,8,2),(3,16,4),(3,16,8),(4,8,2),(4,16,4),(4,16,8)`.

Thus every finite group of the product form (in particular every cyclic `Z_{M_s N}`) supplies a discrete, finite-valued pure-link separator with `E` holding, `D=0`, `(H1)`/product-Haar lower steps holding, and top-step `C_A` diverging; no continuous holonomy parameter is required. Scope remains the constrained singular class; not a finite-beta Wilson Gibbs measure.

---

## 5. Checks and reproducibility

`checks.py` (pure Python 3 stdlib, Decimal precision 70, deterministic) and `checks.log` (`python3 checks.py`, **163 PASS / 0 FAIL**):

- **A:** exact constants `D_*=2/137`, `D_*/15=2/2055`, `eta_*`; closed-form roots `x_M(c)` from `g_M(x)=c` verified to 55+ digits for all four torus weights and `M=1,2,4,7,8,16`; uniform roots and `Delta*S` table for `M=1,2,4,7,8,16,64,1000`, agreement with earlier quoted `theta_c(M)` to 6 significant digits; sandwich `f<=g_M<=2log`.
- **B:** sharpness of `g_M` on degenerate `M`-state spectra (`M=1,7,16`); two-sided bracket on rational-eigenvalue spectra (exact Fraction `X,Y`, Decimal logs) for `M=7,8,3,1`.
- **C:** literal FT-W counterexamples A-D recomputed independently; exact `D=7.49393045990`, `28.2232462192`, `10.3598167615`, `29.9483082281`; all repaired/envelope/multiplicity bounds reject; `b=g_7(X)` identity verified for witness B.
- **D:** exact q-product `Gamma_inf` with certified tail (`<1e-60`), reproduction of earlier `Gamma=2.384231` at `K=1,n0=2`, factor `329.29` gain at `K=11,n0=2`, `varpi` gain; level-dependent sequence products; explicit 2x2 Gram-margin counterexample requiring `C_B>=1+(2-2^{-j})2^j` (product over 32 levels `1.52e141`); corrected boundary `K=11`; optimizer values `m*=4.828427, u*=5.828427, K=7.828427, varpi*=1.8574e-4` and `K0=1` row `6.833e-5`.
- **E:** exact `c_4(G)` by exhaustive group enumeration for `Z2,Z3,Z4,Z5,Z6,V4,S3,D4,Q8,A4,S4`; abelian `|G|^4` and `45 log|G|` identities; nonabelian `c4>=2|G|-1`; `D>D_*`; universal lower bound `15 log(2-1/N)>D_*` for sample orders up to 1000; finite-group forward arithmetic (`G=Z_{M N}`, `N=3,4,5,6`, `M=2,4,8,16`): `M`-th power image size, mean `0`, variance `1/2`, link/path/`S_corr` counts, ratio bound `(9/16)M/n`, top `C_A` lower bound.
- **F:** product-Haar cube-incidence counts for 3D/4D sample tori.

---

## 6. External survey integration (report), credits and scope

report's verified survey (fetched 2026-12-23) found no external result supplying `E`, `(H1)`, `(H2)` or `(P)`:
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): Lean existence of Wightman QFT from Wilson lattice; explicitly **no unique infinite-volume limit and no mass gap**.
- **Alpoge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy): SU(2), subsequential, one observable, existence only; Shoal issue #11 full build ~9h54m, standard axioms, no mass gap.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8 and #11: verification/rerun protocols; no gap proof; free-field control in `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) shows the public existence statement alone is not YM-specific.
- **Cohen, "One phase or many?"** (2026-11-27): Lean-checked one-phase equivalences inside the an external public claim hierarchy; vocabulary for uniqueness/statement fidelity, no gap.
- **External method/calibration only:** Piazza-Shen arXiv:2610.35286 (2D SU(N) volume-uniform LSI all couplings, two-scale disintegration); rStation papers #2/#4/#10/#11 (AI-generated, no explicit licence; cite only; strong-coupling LSI/purity constants `beta_W<1/8`, `<9/56`, `1-Q<=1/69`, etc., fixed spacing, unrefereed); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D not 4D); arhancanli/yang-mills-mass-gap (no licence; AI-assisted; WIP conditional reduction, threshold 0.058, "mass gap NOT proved"); da Silva Jr Zenodo 25508176 (MIT, conditional seed OPEN); Smith Zenodo 24094979 (CC-BY-4.0, conditional on Hypothesis 10.16); One Cube/Hexagon 2610.00341v7 (CC-BY-4.0, one averaged cube estimate OPEN); Misumi arXiv:2612.00849 (R^2 x T^2 't Hooft flux, not R^4); Yi Yu Zenodo 25530047 (no licence, certified fixed-beta SU(3) plaquette bounds only); an external public claim Haldane gap (Sept 24 2026) and Grover arXiv:2611.07400 (purity bootstrap, non-gauge).
- **Credit lines:** Shoal, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); an external public claim, 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpoge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only; unlicensed, no files copied); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); J. Piazza and H. Shen, arXiv:2610.35286; T. Grover, arXiv:2611.07400; M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure YM); S. Armstrong, `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0); M. Hairer et al., `hairer/humanise-yang-mills` (CC-BY-4.0); A. Ross Cohen, "One phase or many?"; rStation <https://rstation.ai/problems/yang_mills/papers> (AI-generated, unrefereed, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (cite only); da Silva Jr Zenodo 25508176 (MIT); Smith Zenodo 24094979 (CC-BY-4.0); One Cube/Hexagon 2610.00341v7 (CC-BY-4.0); T. Misumi arXiv:2612.00849; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; Yoshida/other lead items as in report report.

All external items are used as context/calibration only; none is a proof input for our theorems, and none changes the `OPEN` status of actual 4D SU(2) Wilson `E`, `(H1)`, `(H2)`, `(P)` or the mass gap.

---

## 7. Open items and blockers

1. **Actual Wilson:** prove (or refute) the repaired `FT-W^star` hypothesis (uniform full gap, total trace, finite uniform multiplicity `M_i` at a shorter time along Smith's tuning) and the repaired `SC-W^star` hypotheses (`alpha_j<=C_A^0-m`, `beta_{0,j}<=1+K_0/n_{j-1}`, `kappa_j<=K_1/n_{j-1}` uniformly in level and intermediate law). Both remain `OPEN`; no new actual-Wilson estimate is proved here.
2. **Non-abelian `BP_loc` extension:** fill the gauge-trivialization proof details for local functions near cube boundaries; currently `PROOF SKETCH WITH GAPS` for non-abelian finite groups, while abelian finite groups and continuous compact groups are covered by the existing proof.
3. **Uniform multiplicity in Wilson:** determine whether any cutoff-uniform bound `M_i` on low-lying excited states is available or whether only the multiplicity-free `M=infinity` form is realistic in 4D weak coupling.
4. **Multiplicity-aware phase transition/twist budgets:** extend Theorem A's `g_M` envelope to the split neutral/flux and twist-ratio FVC packages; the algebraic extension is immediate but not verified numerically here.
5. **No top-tier/a candidate result actual-Wilson claim:** all separators are constrained pure-link class; the Clay problem remains `OPEN`.

## 8. Public submission status

Submitted via `the release process/submit_public.py --wave report --slot report` from the private inbox (the public repository never edited directly); see submission section appended below after submission.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
