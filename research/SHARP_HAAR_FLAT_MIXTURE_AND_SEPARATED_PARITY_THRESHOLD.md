# Sharp boundary laws for the Haar-flat Wilson-mixture witness and the separated-parity hidden-mode threshold

## Integrator card

- **Exact claims and labels.**
  1. **Theorem 1 (sharp Haar-flat mixture law, `PROVED`, SU(2) Wilson-mixture endpoint class).** On the 4D torus of side `L`, `N=L^4`, plaquettes `|P|=6N`, let `mu_0` be product-Haar links (`beta=0` Wilson measure), let `mu_inf` be any flat-connection probability measure (the `beta -> infinity` Wilson limit), and let `mu_alpha=(1-alpha)mu_0+alpha mu_inf`. For `f=|P|^{-1} sum_p P_p`, `P_p=1-(1/2)ReTr U_p`, and for every cube side `1<=n<=L-1` (in the link-neighborhood normalization `E_n=m^{-1} sum_x E Var(f|links outside V_x)`, `m=n^3(n+1)`):
     `E_n^{mu_alpha}(f) / Var_{mu_alpha}(f) = E_n^{mu_0}(f) / (1/(24N)+alpha)` exactly,
     with `1/(24N) <= E_n^{mu_0}(f) <= 16/N`. Hence for `alpha=1/2`,
     `1/(12N+1) <= E_n^{mu}(f)/Var_mu(f) <= 384/(12N+1) = Theta(L^{-4})`,
     independent of `n` at leading order and sharp up to the explicit constants. Along the UV-wing sequence this gives the upper bound `< 2^{-67}` at `k=12`, more than a factor `2^{54}` below the inherited `128(n/L)^4` range bound (`1/8192` at `k=12`). At `n=L`, `E_L(f)=Var_mu(f)` and the ratio is exactly `1` for every `alpha`.
  2. **Theorem 2 (sharp separated-parity threshold, `PROVED` / `COUNTEREXAMPLE`, abstract hidden-mode model only).** For `L=3m`, triples `{z,z+m e_1,z+2m e_1}` and the product of uniform even-parity laws on `{+1,-1}^3`, the noiseless model has `lambda_n=0` for every `1<=n<=L/3` and `lambda_n>0` for every `L/3<n<=L`. Thus the boundary is inclusive at `n=L/3`; the strict inequality `n<L/3` in the prior separated-parity reports is not sharp. The smooth noisy witness with `X=Y+Z` and `E_n(X_a)/Var(X_a) <= (3 eps^2+eps^4)/(1+eps^2)` also holds at `n=L/3`.
  3. **Proposition 3 (erratum and boundary audit, `PROVED` exact arithmetic).** (a) The prior UV-wing parametrization with `L_k=36*2^k`, `n_k=2^{k+1}` has constant ratio `n_k/L_k=1/18`, not the actual UV-wing sequence `L_k=2^{3k/2}` with `n_k/L_k=2^{1-k/2}->0`; the conclusion survives and is repaired by `L_k=2^{3k/2}` with `m=12` code sites at spacing `n_k` (not `n_k+1`), since `12 n_k<=L_k` for all even `k>=12`. (b) The link-neighborhood multiplicity is `m=n^3(n+1)`, not `n^4`; the inherited `128(n/L)^4` bound is valid but non-sharp and is replaced by Theorem 1.
- **Scope.** Theorems 1 uses only the two actual SU(2) Wilson endpoint measures (`beta=0` and `beta -> infinity`), not a single finite-beta or pure actual 4D SU(2) Wilson measure. Theorem 2 is an abstract probability/hidden-mode model. Pure actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Constants.** `Var_{mu_0}(f)=1/(24N)`; `E_n^{mu_0}(f) in [1/(24N),16/N]`; exact mixture ratio `E_n^{mu_0}(f)/(1/(24N)+alpha)`; at `alpha=1/2` lower `1/(12N+1)`, upper `384/(12N+1)`; legacy bound `128(n/L)^4`; threshold `n<=L/3`; noisy ratio `(3 eps^2+eps^4)/(1+eps^2)` with values `13/20`, `301/10100`, `30001/100010000`.
- **Files.** `REPORT.md`, `checks.py` -> `checks.log` (pure Python 3 stdlib, exact rational arithmetic, `122 PASS / 0 FAIL`).
- **One-line public summary.** The Haar-flat Wilson-mixture hidden-label witness has sharp order `Theta(L^{-4})` in the cube-complement normalization with an exact jump to ratio `1` at `n=L`, and the separated-parity hidden-mode boundary is exactly `n<=L/3` with a positivity proof above it.
- **Opening/seed exploited -> result -> ledger change.** Prior-wave Haar-flat mixture range bound `128(n/L)^4`, the separated-parity strict boundary `n<L/3`, and the prior UV-wing parametrization were attacked. Result: exact sharp mixture law, inclusive parity threshold with above-threshold positivity, and two errata/repairs. Ledger item `C16-L5` moves on its Wilson-mixture and parity/hidden-mode components from range-bound/abstract-witness status to sharp boundary laws plus corrected scalings; pure-Wilson status is unchanged.

## 1. Setting and normalization

Let `Lambda_L=(Z/LZ)^4`, `N=L^4`, links `E` with `|E|=4N`, plaquettes `P` with `|P|=6N`. For a site block `B_x` of side `n<L` and links `V_x={links with at least one endpoint in B_x}`, one has `|V_x|=4 n^3(n+1)=4m`, where `m=n^3(n+1)` is the number of anchors whose `V_x` contains a fixed link. The link-neighborhood normalization inherited from the bounded-density setting is
`E_n(f)=m^{-1} sum_x E[Var(f | F_{V_x^c})]`.
For `n=L`, `V_x=E` for every anchor and the site-cube normalization `E_L(f)=L^{-4} sum_x E[Var(f | F_{empty})]=Var(f)` gives ratio `1`.

The plaquette action density is `f=|P|^{-1} sum_p P_p`, `P_p=1-(1/2)ReTr U_p in [0,2]`.

## 2. Theorem 1: sharp Haar-flat mixture law

**Lemma 2.1 (Haar moments and exact variance).** Under `mu_0`, `E_0[P_p]=1`, `Var_0(P_p)=1/4`, distinct plaquettes are uncorrelated, and `Var_{mu_0}(f)=1/(4|P|)=1/(24N)`.

Proof. For `SU(2)`, `Tr U=2 cos(theta)` is real. With the Weyl measure `(2/pi) sin^2(theta) d theta` on `[0,pi]`, the exact Beta integral gives `E[cos^2 theta]=1/4` and `E[cos theta]=0`. Hence `E[P_p]=1`, `E[P_p^2]=1+1/4=5/4`, and `Var(P_p)=1/4`. Distinct plaquettes share at most one link; each plaquette has a link not in the other, and integration over that independent Haar link kills the covariance because the fundamental character has zero mean. Therefore `Var_0(f)=|P|^{-1}Var(P_p)=1/(4*6N)=1/(24N)`. QED.

**Lemma 2.2 (Efron-Stein upper bound and product lower bound).** For every `1<=n<=L-1`,
`1/(24N) <= E_n^{mu_0}(f) <= 16/N`.

Proof. Condition on `V_x^c`; the inside links `V_x` are still independent product Haar. Let `H_x` be the plaquettes meeting `V_x`; `|H_x|<=6|V_x|=24m`. The conditional expectation removes all terms outside `H_x`, so the residual is `|P|^{-1} S_x` with `S_x=sum_{p in H_x} P_p`. Resampling one inside link changes at most six plaquettes by at most `2` each, hence changes `S_x` by at most `12`. Efron-Stein on the `|V_x|=4m` independent inside links gives
`Var_0(S_x | F_{V_x^c}) <= |V_x|*12^2 = 576 m`.
Dividing by `|P|^2=36N^2` gives `Var_0(f|F_{V_x^c})<=16m/N^2`; averaging over `N` anchors and dividing by `m` gives `E_n^{mu_0}(f)<=16/N`.

For the lower bound, product ANOVA on link variables writes `f-E_0 f=sum_{A nonempty} f_A`. Conditional expectation on `F_{V_x^c}` retains exactly components with `A` not contained in `V_x^c`, equivalently `A` meeting `V_x`. Every nonempty `A` contains a link `e`, and exactly `m` anchors have `e in V_x`; hence each component is retained with total weight at least `m/m=1`, so `E_n^{mu_0}(f)>=Var_0(f)=1/(24N)`. QED.

**Lemma 2.3 (singular label identification).** For `1<=n<=L-1` and `L>=3`, every complement `V_x^c` contains all four links of at least one intact plaquette. Under `mu_0` its holonomy is Haar and is nonidentity almost surely; under `mu_inf` it is the identity. Thus the component label is measurable from `F_{V_x^c}` almost surely, so
`E_n^{mu_alpha}(f)=(1-alpha) E_n^{mu_0}(f) + alpha E_n^{mu_inf}(f)=(1-alpha)E_n^{mu_0}(f)`,
because `f=0` on flat connections. Also `Var_{mu_alpha}(f)=(1-alpha)Var_0(f)+alpha(1-alpha)` since the component means are `1` and `0`. QED.

**Theorem 1.** For every `0<alpha<1` and `1<=n<=L-1`,
`E_n^{mu_alpha}(f)/Var_{mu_alpha}(f) = E_n^{mu_0}(f)/(1/(24N)+alpha)`.
For `alpha=1/2`, Lemma 2.2 gives
`1/(12N+1) <= E_n^{mu}(f)/Var_mu(f) <= 384/(12N+1)`.
The exact order is `Theta(N^{-1})=Theta(L^{-4})` for every `n<=L-1`. On the UV wing `L_k=2^{3k/2}`, `n_k=2^k n_0` with `n_0=2`, the inherited range bound is `128(n_k/L_k)^4=2^{11-2k}` (`1/8192` at `k=12`), whereas the new upper bound at `k=12` is `384/(12*2^{72}+1)<2^{-67}`, a strict improvement by more than `2^{54}`. At `n=L`, no outside plaquette exists, the label is not identified, and `E_L^{mu}(f)=Var_mu(f)`, ratio `1`, giving a sharp spatial transition at the global cube size.

## 3. Theorem 2: sharp separated-parity threshold

Let `L=3m`, partition `Lambda_L` into triples `T={z,z+m e_1,z+2m e_1}`, and let `mu_0^par` be the product over triples of the uniform law on `E_3={y in {+1,-1}^3:y_1y_2y_3=1}`.

**Inclusive boundary.** For `1<=n<=m`, a cube of side `n` spans `n` consecutive residues in each coordinate, whose coordinate-1 differences lie in `{0,...,n-1}`; it cannot contain two triple sites separated by cyclic distance `m` or `2m`. Hence every cube meets each triple in at most one site, so its complement contains at least two sites of every triple and parity determines the third. For `f=Y_a` at any site, `f` is measurable with respect to every `F_{V_x^c}`, so `E_n(f)=0<Var(f)=1` and `lambda_n=0` for all `1<=n<=m=L/3`. This includes the boundary `n=L/3`, sharpening the strict inequality `n<L/3`.

With iid `N(0,eps^2)` noise `X=Y+Z` on every site, the same geometry gives for `f=X_a`, `Var(f)=1+eps^2`, and for the `n^4` anchors containing `a`,
`E Var(X_a|F_{V_x^c}) <= E[(X_a-X_b X_c)^2]=3 eps^2+eps^4`
with `b,c` the two parity partners outside the cube. Thus `E_n(f)/Var(f)<= (3 eps^2+eps^4)/(1+eps^2)->0` at `n=L/3` as well.

**Above-threshold positivity.** Let `n=m+1` (so `n<=L` since `m>=1`; for `L=3,m=1`, `m+1=2<L`). For each triple `T` and each of its three sites `k`, some cube `V_x` of side `m+1` contains exactly the other two sites of `T`: along coordinate 1 an interval of `m+1` residues covers any pair of the three equally spaced positions at cyclic distance `m` and excludes the third, and the remaining three coordinates can be chosen to contain the triple's fixed transverse coordinate. Suppose `E_n(f)=0` for some `f`. Since every conditional-variance term is nonnegative, `f` is measurable with respect to `F_{V_x^c}` for every anchor `x`. Decompose `f` into ANOVA components over independent triples. Fix a nonzero component `f_S` with `T in S`. Conditional expectation onto `V_x^c` factorizes over triples. For the anchor whose complement sees only site `k` of `T`, the conditional-expectation operator on `H_T` (the mean-zero functions of `T`, spanned by `Y_1,Y_2,Y_3`) is the orthogonal rank-one projection `Q_k` onto `span{Y_k}`; on the other factors it is a contraction `R_x`. Invariance `P_x f_S=f_S` forces
`||f_S||^2=<f_S,(Q_k tensor R_x)f_S> <= <f_S,(Q_k tensor I)f_S> <= ||f_S||^2`,
so `(Q_k tensor I)f_S=f_S` and the `T`-factor of `f_S` lies in `span{Y_k}`. This holds for `k=1,2,3`; the intersection of the three one-dimensional spans is `{0}`, contradicting `f_S!=0`. Hence `E_n(f)>0` for every nonconstant `f`. On the finite space `lambda_{m+1}>0`. For larger `n`, `E_n(f)` is nondecreasing in `n` (larger cube means conditioning on a smaller sigma-field), so `lambda_n>=lambda_{m+1}>0` for all `n>L/3`. At `n=L`, `lambda_L=1`. QED.

## 4. Proposition 3: errata and repairs

**(a) UV-wing scaling audit.** The prior high-risk separated-parity report used `n_k=b_k n_0`, `L_k=b_k L_0` with fixed `b_k=2^k`, `n_0=2`, `L_0=36`. This sequence has `n_k/L_k=2/36=1/18` constant, whereas the actual UV-wing sequence has `L_k=b_k L_{0,k}=2^{3k/2}` and `n_k/L_k=2^{1-k/2}->0`; the two differ by the unbounded factor `2^{k/2}/36`. The witness conclusion is not refuted. Repair: use `m=12`, `n_k=2^{k+1}`, `L_k=2^{3k/2}`, and place the 12 code sites at spacing `n_k` (not `n_k+1`). For every even `k>=12`, `12 n_k=24*2^k<=2^{3k/2}=L_k` because `24<=2^{k/2}` (at `k=12`, `2^{k/2}=64`), and the cyclic gap `L_k-11n_k>=n_k`; every cube of side `n_k` still contains at most one code site. Exact checks cover `k=12,14,20,40`. The claimed bound `R_m(eps)` is unchanged.

**(b) Link-cube multiplicity and constant.** In the link-neighborhood definition, `|V_x|=4n^3(n+1)` and a fixed link lies in `m=n^3(n+1)` anchored blocks, not `n^4` as an inherited parenthetical states (at `n=2`, `m=24!=16`). The prior range proof used `m<=2n^4` and is valid; its `128(n/L)^4` bounds remain true but are non-sharp. Theorem 1 replaces them by the exact order `Theta(L^{-4})`.

## 5. Exact checks

`checks.py` uses only Python 3 standard-library exact integer and `Fraction` arithmetic and exits 0 on success. `checks.log` reports `122 PASS / 0 FAIL` in five sections:

| Section | Content | Result |
|---|---|---|
| S0 | Weyl/Beta exact moments `E[cos^2]=1/4`, `Var(P_p)=1/4`, `Var_0(f)=1/(24N)` for `N=1,2,3,81,256` | PASS |
| S1 | 4D torus `L=3,4`: counts `N,4N,6N`, distinct plaquettes share at most one link, `|V_x|=4m` and link multiplicity `m=n^3(n+1)` for `n<L`, intact outside plaquette for every anchor and `n<=L-1`, `n=L` boundary | PASS |
| S2 | Efron-Stein chain yielding `16/N`, exact sandwich `[1/(12N+1),384/(12N+1)]`, UV-wing comparison at `k=12,14,20`, `n=L` ratio `1` | PASS |
| S3 | Partitions on `L=3,6`, cube intersections at most one per triple for `n<=m`, pair patterns and all-three patterns for `n>m`, single-triple exact positive-definite quadratic form (`leading minors 2,4,8`), noisy ratio values `13/20,301/10100,30001/100010000` | PASS |
| S4 | Scaling audit and embedding `12 n_k<=L_k`, legacy ratio `1/18`, multiplicity `m!=n^4`, inclusive boundary `n=L/3` for `L=3,6,9` | PASS |

Reproduce: `python3 checks.py` from the report directory (expected exit 0, `TOTAL PASS=122 FAIL=0`).

## 6. Scope and verdict

- Theorem 1: `PROVED` exact identities and sharp bounds in the Haar-flat SU(2) Wilson-mixture class; the mixture is gauge-invariant and non-Gaussian, and the result does not assert anything for a single pure finite-beta Wilson measure. Pure actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- Theorem 2: `PROVED` exact threshold/positivity and `COUNTEREXAMPLE` family, abstract hidden-mode probability model only; no lattice-gauge or 4D Wilson claim except the explicitly scoped noisy abstract model.
- Proposition 3: `PROVED` arithmetic errata and repairs; inherited conclusions remain valid after explicit reparametrization and constants.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
