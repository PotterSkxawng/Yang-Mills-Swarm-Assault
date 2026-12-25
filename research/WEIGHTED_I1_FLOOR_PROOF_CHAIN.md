# Weighted (I1), finite-volume Wilson density band, sharp single-plaquette infimum, and the precise failing lemma FLOOR-kappa

## Integrator card

- **Exact claims and labels:**
  1. **Weighted operator-representative identity (`PROVED`, abstract).** For a probability space `(Omega,F,nu)`, sub-sigma-algebra `G`, `G`-measurable `w >= 0`, and atom mass `p_G`, the sharp constant of `h |-> w E_nu[h|G]` from `L^1` to `L^infinity` is `||w P_G||_{L^1 -> L^infinity} = ess sup_omega w(omega)/p_G(omega)`. Consequently a scale-`j` weighted `(I1)` bound with uniform constant `C` is equivalent to the atom-wise density floor `w_j(A) <= C p_j(A)` on every cell; together with `w_j(A) >= c s_j^kappa (log(1/s_j))^K` it forces the probability-mass floor `p_j(A) >= (c/C) s_j^kappa (log(1/s_j))^K`.
  2. **Corrected finite-volume Wilson density band (`PROVED`, finite volume; `ERRATUM` to a factor-1 Jensen lower bound).** For the finite-volume 4D SU(2) Wilson measure on a block `B` of `n^4` sites (`n < L` in `Z_L^4`), the exact counts are `|U_B| = 4 n^3 (n+1)` and `N_P(B) = 6 n^2 (n+1)^2`, and for every boundary configuration
     `exp(-2 beta N_P(B)) <= rho_B <= exp(beta N_P(B))`,
     with `rho_B = e^{-S_B}/int e^{-S_B} dHaar`. For cubes this is `exp(-12 beta n^2 (n+1)^2) >= exp(-48 beta n^4)`; for arbitrary `n^4`-site sets `N_P <= 24 n^4` gives `exp(-48 beta n^4)`. The claimed factor-1 lower bound `rho_B >= exp(-beta N_P)` is **false** in the stated generality for every `beta > 0`: exact one-plaquette integration gives `Z(beta) = e^{-beta} F(beta) > e^{-beta}` with `F(beta)=sum_{k>=0} (beta/2)^{2k}/(k!(k+1)!)`, so `U_p = -I` has `rho = e^{-2beta}/Z(beta) < e^{-beta}`. The seed constant `768 beta n^4` remains valid but loose; the correct finite-volume coefficient is `12 beta n^2(n+1)^2` (cubes) and `48 beta n^4` (uniform quartic).
  3. **Exact one-plaquette infimum and sharpness of the factor 2 (`PROVED`, exact finite integral).** For one plaquette with boundary links fixed, `inf_U rho(U; beta) = e^{-beta}/F(beta)`, and for every `beta > 0`, `e^{-2 beta} < e^{-beta}/F(beta) < e^{-beta}`. As `beta -> 0+`, `(e^{-beta}/F(beta))/e^{-2 beta} = e^{beta}/F(beta) -> 1`; as `beta -> infinity`, `F(beta) ~ sqrt(2/pi) e^{beta} beta^{-3/2}`, so the ratio grows like `sqrt(pi/2) beta^{3/2}`. Thus the exponent constant `2` is asymptotically sharp at small `beta` and cannot be reduced to `1`.
  4. **Positivity-only density floor has `kappa = infinity` (`PROVED`, finite-volume/abstract obstruction, corrected constants).** With cube side `n' = L^N` and lattice scale `a = L^{-N} = 1/n'`, the guaranteed floor in 2 is `exp(-12 beta L^{2N}(L^N+1)^2)`. Hence `log(1/floor)/log(1/a) = 12 beta L^{2N}(L^N+1)^2 / (N log L) -> infinity`, so `kappa_eff = infinity`; for every `kappa >= 0` and every `K in R`, this positivity floor is below `c n'^{-kappa}(log n')^K` for all large `N`. Bounded-action Gibbs positivity alone cannot yield a finite-`kappa < 1` density floor.
  5. **Large-field exponent gap and multiscale history-weight failure (`PROVED-CONDITIONAL` on the printed Balaban/Smith bounds and history-weight product reading).** With `P_k = A_0 (log g_k^{-2})^{p_0}`, `beta_0 = 1/7`, the sharp admissible deterministic exponent is `c_* = 2 A_0/(1+beta_0) = 7 A_0/4`; the printed `varpi(g) = exp(-c_varpi p(g))` has exact deficit `Delta = 7 A_0/4 - c_varpi > 0`, and on a large-field atom of conditional probability `q_k <= C exp(-2P_k/(1+beta_0))`, `varpi(g_k)/q_k >= C^{-1} exp(Delta p(g_k)) -> infinity`, so printed `varpi` is not an admissible operator-representative weight. For a history active over `N` scales, the trajectory bound gives `S_N = sum_{k<N} p(g_k) >= (N/2)[log(1+a_- N/2)]^{p_0}`, and the multiplicative weight obeys `W_N = exp(-c_varpi S_N) < c s_0^kappa (log(1/s_0))^K` for every `kappa >= 0`, `K in R` at the finest scale `s_0=a`. This refutes the printed candidate weight; it does not by itself refute existence of a different admissible weight.
  6. **Precise failing lemma (`OPEN` for actual Wilson).** **FLOOR-kappa:** there exist a joining-scale cell/history partition with cell masses `p_j(A)`, constants `c>0`, `kappa<1`, `K in R`, and `F_j`-measurable weights `w_j` with `w_j(A) <= C p_j(A)` on every cell and `w_j(A) >= c s_j^kappa (log(1/s_j))^K` on a set of `nu`-mass `>= 1-epsilon`. Actual 4D SU(2) Wilson `(I1)`/weighted density-operator-representative floor remains **OPEN**; all finite-volume/abstract/conditional results above are labelled exactly as such and no Wilson theorem is claimed.
- **Scope:** abstract finite-measure operator theory; exact finite-volume 4D SU(2) Wilson lattice combinatorics and Haar integrals; exact single-plaquette integral; conditional reading of Smith `sec06.tex` printed bounds. No continuum Wilson `(I1)`, OPE, Ward/F3, reconstruction, or mass gap is proved.
- **Constants:** `||wP_G||_{L^1->L^infinity}=ess sup w/p_G`; `N_P(cube)=6n^2(n+1)^2`; `|U_B|=4n^3(n+1)`; `rho_B in [e^{-2 beta N_P}, e^{beta N_P}]`; `12 beta n^2(n+1)^2 <= 48 beta n^4 <= 768 beta n^4`; `F(beta)=sum_{k>=0}(beta/2)^{2k}/(k!(k+1)!)`; `inf rho = e^{-beta}/F(beta)`; `c_* = 2A_0/(1+beta_0)=7A_0/4`; `Delta = 7A_0/4 - c_varpi > 0`; `S_N >= (N/2)[log(1+a_- N/2)]^{p_0}`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (`TOTAL PASS=119 FAIL=0`).
- **One-line public summary:** Weighted (I1) is exactly an atom-density floor; finite-volume Wilson positivity gives the corrected band `e^{-2 beta N_P} <= rho_B <= e^{beta N_P}` with exact count `N_P=6n^2(n+1)^2` and one-plaquette infimum `e^{-beta}/F(beta)`, while the dyadic positivity floor has `kappa=infinity` and the precise remaining actual-Wilson input is the cell-mass floor FLOOR-kappa.
- **Opening exploited:** prior-wave weighted conditional-expectation norm dictionary and finite-volume Wilson block-density theorem (earlier report); exact block count and sharpened constants (earlier report/265/269); sharp `varpi` exponent/multiscale reading from Smith (`sec06.tex:137-166,255-282,346-352,584-612`).
- **Ledger item moved:** C14-L1. Opening: conflicting finite-volume density constants (`e^{-beta N_P}` vs `e^{-2 beta N_P}`) and an unproved `kappa<1` floor. Result: corrected finite-volume band and exact one-plaquette infimum, corrected `kappa=infinity` obstruction, and the precise failing lemma FLOOR-kappa. Ledger status: `OPEN` (Wilson) with finite-volume positivity obstruction `PROVED` and inherited factor-1 lower bound `ERRATUM`; C14-L6 finite-volume exact test corrected accordingly.

---

## 1. Opening -> result -> ledger change

The prior wave left three statements in tension:

1. the weighted operator-representative criterion reduces the history-weighted `(I1)` to an atom-mass density floor `w <= C p_G`;
2. the finite-volume 4D SU(2) Wilson block density was reported as `rho_B >= exp(-beta N_P)` with `N_P = 6n^2(n+1)^2` (factor 24 in the crude quartic form), while another thread reported `rho_B >= exp(-2 beta N_P)` (`12 n^2(n+1)^2` cubical, `48 n^4` uniform);
3. the actual-Wilson density floor with exponent `kappa<1` remained open and the printed large-field weight `varpi` was claimed to be too small at coarse scales and too large at histories.

This report resolves (1)-(3) at the proof-chain level: it proves the corrected two-sided finite-volume band and exact one-plaquette infimum (hence isolates the factor-1 claim as a direction error in Jensen), proves the `kappa=infinity` obstruction with corrected constants, audits the large-field/multiscale argument to its exact conditional scope, and states the minimal missing lemma FLOOR-kappa.

---

## 2. Theorem A - weighted (I1) is exactly an atom-density floor (`PROVED`, abstract)

Let `(Omega,F,nu)` be a probability space, `G subset F` a sub-sigma-algebra, `P_G h = E_nu[h|G]`, `p_G(omega) = nu(A_G(omega))` the `G`-atom mass (with `w/0 := +infinity` where `w>0` on a null atom), and `w >= 0` `G`-measurable.

**Theorem A.** `C_OR(w) := ||w P_G||_{L^1(F) -> L^infinity(G)} = ess sup_omega w(omega)/p_G(omega)`. On a finite or countable cell partition `{A}` with masses `p_A > 0` and weights `w_A`, `C_OR(w) = max_A w_A/p_A`.

**Proof.** On an atom `A`, `P_G h = (int_A h dnu/p_A) 1_A`, so `|E[h|G]| <= int_A |h| dnu/p_A <= ||h||_1/p_A`; hence `||wP_G h||_infinity <= (ess sup w/p_G) ||h||_1`. Sharpness: if `B subset A` is `F`-measurable with `nu(B)>0`, take `h=1_B`; then `||h||_1=nu(B)` and `E[h|G]=nu(B)/p_A` on `A`, so the ratio is `w_A/p_A`. For `A in F` take `h=1_A`; on a finite partition the maximum is attained. QED.

**Corollary A1 (floor implication).** If `w_j(A) <= C p_j(A)` and `w_j(A) >= c s_j^kappa (log(1/s_j))^K` on a family of cells of total mass `>=1-epsilon`, then `p_j(A) >= (c/C) s_j^kappa (log(1/s_j))^K` on those cells. Conversely, from any such probability-mass floor one may take `w_j = c s_j^kappa (log)^K` on those cells and `w_j=0` elsewhere, obtaining an admissible weight with constant `C` (where `p_j` satisfies the floor on that set; outside it set weight to `min(w_j, C p_j)` for admissibility).

**Relation to inherited work.** This is a self-contained proof of the operator-representative identity used in earlier report and earlier report; the finite-`q` counterexample `m=k^2` equal atoms with `p=1/k^2`, `w=1/k` gives `||wP_G||_{L^1->L^2}=1` for every `k` while `C_OR=k -> infinity`, so no finite-`q` norm can replace `L^1->L^infinity` in the floor criterion.

---

## 3. Theorem B - finite-volume Wilson density band and one-plaquette infimum

### 3.1 Exact block counts and corrected band

Let `T_L^4 = (Z/LZ)^4`, `L>=3`, vertices `v`, positively oriented links `(v,mu)`, and anchored plaquettes `(v;mu<nu)`. Let `B = {0,...,n-1}^4` with `1<=n<=L-1`, and let `U_B` be all links with at least one endpoint in `B`. Direct coordinate counting (checked exhaustively on `Z_3^4,Z_4^4` and all 81 rectangular boxes of `Z_4^4`) gives
```
|U_B| = 4 n^3 (n+1),           N_P(B) = 6 n^2 (n+1)^2.
```
For a general `n^4`-site subset `B`, every vertex lies in exactly 24 anchored plaquettes, so the union bound gives `N_P(B) <= 24 n^4` (sharp for scattered sites). For the Wilson action `S_B = beta sum_{p touching U_B} (1 - (1/2)Tr U_p)`, `0 <= S_B <= 2 beta N_P`.

**Theorem B1 (`PROVED`, finite volume).** For every boundary configuration and every block configuration,
```
exp(-2 beta N_P(B)) <= rho_B(U_B) := e^{-S_B} / int e^{-S_B'} dHaar(U_B') <= exp(beta N_P(B)).
```
Consequently, for cubes `rho_B >= exp(-12 beta n^2(n+1)^2) >= exp(-48 beta n^4)`, and for arbitrary `n^4`-site `B`, `rho_B >= exp(-48 beta n^4)`.

**Proof.** Lower bound: `e^{-S_B} >= e^{-2 beta N_P}` and `Z_B = int e^{-S_B} <= 1`, hence `rho_B = e^{-S_B}/Z_B >= e^{-2 beta N_P}`. Upper bound: `e^{-S_B} <= 1`; for every touching plaquette, at least one link is free and integrated over Haar, and `int_{SU(2)} Tr(A U B) dU = 0`, so `E_Haar[S_B] = beta N_P` regardless of boundary. Since `x |-> e^{-x}` is convex, Jensen gives `Z_B = E[e^{-S_B}] >= e^{-beta N_P}`, hence `rho_B <= 1/e^{-beta N_P} = e^{beta N_P}`. QED.

**Erratum E1 (factor-1 lower bound).** The claimed lower bound `rho_B >= e^{-beta N_P}` is false in the stated generality for every `beta > 0`. The Jensen bound is a lower bound on `Z_B`, hence an upper bound on `rho_B`; it cannot improve the numerator's lower bound `e^{-2 beta N_P}`. Explicitly, for one plaquette with one free link, `Z(beta) = e^{-beta} F(beta)` with `F(beta) = sum_{k>=0}(beta/2)^{2k}/(k!(k+1)!) > 1` for `beta > 0`; at `U_p=-I` (`S=2beta`), `rho = e^{-2beta}/Z(beta) = e^{-beta}/F(beta) < e^{-beta}`. The earlier `exp(-24 beta n^4)` constant is therefore doubled to `exp(-48 beta n^4)`; the inherited seed bound `exp(-768 beta n^4)` remains valid because `48 <= 768`.

### 3.2 Exact one-plaquette infimum (`PROVED`)

For one plaquette, condition on three links; the fourth `U` is Haar-distributed and `x = (1/2)Tr(AUB)` has the same distribution as `(1/2)Tr U`. Writing `x = cos theta` with Weyl measure `(2/pi) sin^2 theta dtheta` on `[0,pi]`, and using the standard Bessel integral,
```
E[e^{beta x}] = (2/pi) int_{-1}^{1} e^{beta x} sqrt(1-x^2) dx = 2 I_1(beta)/beta
             = sum_{k>=0} (beta/2)^{2k}/(k!(k+1)!) =: F(beta).
```
Therefore `Z(beta) = E[e^{-beta(1-x)}] = e^{-beta} F(beta)`. Since `S=1-x in [0,2]`, the infimum of `rho = e^{-S}/Z` is attained at `S=2` (`U=-I`), giving
```
rho_min(beta) = e^{-2beta}/Z(beta) = e^{-beta}/F(beta).
```
**Theorem B2 (`PROVED`).** For every `beta > 0`,
```
e^{-2 beta} < rho_min(beta) < e^{-beta}.
```
Moreover `rho_min(beta)/e^{-2 beta} = e^{beta}/F(beta) -> 1` as `beta -> 0+`, and `F(beta) ~ sqrt(2/pi) e^{beta} beta^{-3/2}` as `beta -> infinity`, so the ratio grows like `sqrt(pi/2) beta^{3/2}`.

**Proof.** `F(beta) = 1 + beta^2/8 + ... > 1`, giving `rho_min < e^{-beta}`. Also `Z(beta) = E[e^{-S}] < 1` for `beta>0` because `S>=0` and `P(S>0)>0`, so `e^{beta} = 1/Z(beta) * F(beta) > F(beta)`, giving `rho_min > e^{-2 beta}`. The small-`beta` expansion `F=1+beta^2/8+O(beta^4)` gives `e^{beta}/F -> 1`; the large-`beta` asymptotic is the standard `I_1` saddle-point asymptotic. QED.

Thus the exponent constant `2` in Theorem B1 is asymptotically sharp as `beta -> 0+`; it cannot be lowered to `1`.

---

## 4. Theorem C - positivity-only floor obstruction has `kappa = infinity`

Along dyadic cubes `n' = L^N`, `a = L^{-N} = 1/n'`, Theorem B1 gives the guaranteed floor
```
rho_B >= exp(-12 beta L^{2N}(L^N+1)^2).
```
Hence the effective floor exponent at the finest scale is
```
kappa_eff(N) := log(1/floor)/log(1/a) >= 12 beta L^{2N}(L^N+1)^2 / (N log L) -> infinity.
```
For every `kappa >= 0`, `K in R`, `c>0`, and sufficiently large `N`,
```
exp(-12 beta L^{2N}(L^N+1)^2) < c L^{-N kappa}(N log L)^K,
```
so the positivity-only floor is weaker than any power-law floor. Equivalently, `j=0` channel terms lose `exp(c a^{-4})`, which exceeds every power of `a^{-1}`. This proves the corrected finite-volume obstruction: bounded-action positivity/Jensen alone cannot supply a finite-`kappa` (let alone `kappa<1`) density floor. It does not assert that the true Wilson RG density lacks a better floor; that is `OPEN`.

---

## 5. Large-field exponent and multiscale history weight (conditional audit)

Use the printed Smith constants: `P_k = A_0 (log g_k^{-2})^{p_0}`, `p_0>1`, `beta_0=1/7`, `varpi(g)=exp(-c_varpi p(g))` with `0 < c_varpi < 2A_0/(1+beta_0)`, and the conditional large-field bound `q_k <= C exp(-2P_k/(1+beta_0))`.

1. **Exact missing exponent.** `c_* = 2A_0/(1+beta_0) = 7A_0/4` exactly (checked symbolically for several rational `A_0`). For a deterministic weight `w(g)=exp(-c_eff p(g))`, admissibility `w <= C' q_k <= C'C exp(-c_* p(g))` forces `c_eff >= c_*` as `p(g)->infinity`. For the printed `varpi`,
   ```
   varpi(g_k)/q_k >= C^{-1} exp((7A_0/4 - c_varpi) p(g_k)) = C^{-1} exp(Delta p(g_k)) -> infinity,
   ```
   with `Delta = 7A_0/4 - c_varpi > 0`; `varpi` is not an admissible weight on the large-field sector. The canonical admissible weight is state-dependent (`q_k` or a regularized version).
2. **Multiscale accumulation.** On the trajectory band `u_k = g_k^{-2} >= C_0 + a_-(N-k)` (`u_k >= u_N + a_-(N-k)`), for `k <= N/2`, `p(g_k) >= [log(1+a_- N/2)]^{p_0}` up to an additive harmless constant in the logarithm (for `N` large). Summing over an active history of `N` scales,
   ```
   S_N := sum_{k=0}^{N-1} p(g_k) >= (N/2) [log(1+a_- N/2)]^{p_0}.
   ```
   Since `p_0>1`, `S_N / N -> infinity` like `(log N)^{p_0}`. Hence the printed multiplicative weight `W_N = exp(-c_varpi S_N)` satisfies, at the finest scale `s_0 = a = L^{-N}`,
   ```
   log(W_N / [c s_0^kappa (log(1/s_0))^K]) <= -c_varpi S_N + kappa N log L + K log(1+N log L) -> -infinity
   ```
   for every `kappa >= 0`, `K in R`. The effective exponent diverges like `(c_varpi/2)(log N)^{p_0}/log L`.
3. **Scope clarification.** This proves that the printed large-field weight `varpi` and its multiplicative history version cannot serve as the required floor weight. It does **not** prove that no other admissible weight `w_j` exists, because admissibility only gives `w_j(A) <= C p_j(A)`, and the large-field bound is an upper bound on `p_j(A)`, not a lower bound. The remaining possibility is exactly FLOOR-kappa below.

---

## 6. The precise failing lemma FLOOR-kappa

**FLOOR-kappa (`OPEN` for actual 4D SU(2) Wilson).** There exist a joining-scale cell/history partition `{A_j}` with cell masses `p_j(A)`, constants `c>0`, `kappa<1`, `K in R`, and nonnegative `F_j`-measurable weights `w_j` such that
```
w_j(A) <= C p_j(A)  for all j,A,        w_j(A) >= c s_j^kappa (log(1/s_j))^K  on a set of nu-mass >= 1-epsilon.
```
By Corollary A1 this is equivalent to a probability-mass floor `p_j(A) >= (c/C) s_j^kappa (log)^K` on mass `>=1-epsilon`.

**Why the inherited routes do not prove it.**
- Bounded-action positivity gives only `p_j(A) >= exp(-2 beta N_P) Haar(A)`, with `2 beta N_P ~ 12 beta s_j^{-4}` at dyadic blocks; this is weaker than any `s_j^kappa` (`kappa=infty`).
- The printed `varpi`/history weight is too small at the finest scale (`(log N)^{p_0}` exponent loss), and is not an admissible weight on large-field atoms (exact gap `Delta>0`).
- Finite-`q` weighted norms do not imply the pointwise floor (`m=k^2` counterexample); non-atomic `F_j` admit no positive admissible weight without a cell discretization.
- Cap-1 weights cannot rescue any unremoved `d_C<=5` channel (inherited exact channel arithmetic).

**What would close C14-L1.** A direct proof of FLOOR-kappa for the actual 4D SU(2) Wilson joining-scale partition (for example from a Wilson-specific RG entropy/density lower bound or a non-multiplicative cancellation), or a sharp no-go showing actual Wilson atom masses violate any such floor. All actual-Wilson analytic inputs `(I1)`, FLOOR-kappa, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, Ward/F3, reconstruction, and mass gap remain `OPEN`.

---

## 7. Reproducible checks (`checks.py` -> `checks.log`, TOTAL PASS=119 FAIL=0)

Pure Python 3 standard library (`fractions`, `itertools`, `math.comb`, `math.factorial`), deterministic, reads no files; all predicates exact `Fraction`/integer, floats only for labelled display.

- **Section 1 (24 checks):** `C_WPD = max w/p_A` on finite partitions with atom-indicator and spike attainments; `m=k^2` counterexample `L^1->L^2` norm 1 vs `C_OR=k` for `k=2..12`; floor implication `w<=Cp, w>=f => p>=f/C` on rational samples.
- **Section 2 (21 checks):** exhaustive enumeration on `Z_3^4`, `Z_4^4` confirming `|U_B|=4n^3(n+1)`, `N_P=6n^2(n+1)^2`, link-touch = vertex-touch, total plaquettes `6L^4`; all 81 rectangular boxes on `Z_4^4` match the general formulas.
- **Section 3 (24 checks):** `N_P<=24n^4` and `2N_P<=48n^4<=768n^4` for `n=1..500` with equality only at `n=1`; `F` coefficient identity with `Catalan_k/(4^k(2k)!)` for `k=0..9`; rational certified enclosures for `F(beta)`, `e^{±beta}`, and `rho_min=e^{-beta}/F(beta)` at `beta=1/10,1/2,1,3/2,2` proving `e^{-2beta}<rho_min<e^{-beta}`; explicit refutation of `rho>=e^{-beta}` at `U=-I`, `beta=1`; sharpness ratio `rho_min/e^{-2beta} -> 1` at `beta=1/100,1/50,1/10`.
- **Section 4 (28 checks):** exact `kappa_eff` lower bounds for `L=2,3,5`, `N=1..8` monotone and exceeding 10 (indeed growing like `L^{4N}/N`); `-log floor > kappa log(1/s)` at `L=2,N=8` for `kappa in {0,1,4,16}`.
- **Section 5 (12 checks):** exact `2A_0/(1+beta_0)=7A_0/4`; `Delta>0`; growth of `Delta p`; rational lower bounds for `S_N` using `log(1+x)>=floor(log_2(1+x))*(2/3)` at `N=10^4,10^5,10^6`, showing the history weight is below the polynomial floor for `kappa=1,K=2,c_*=1` and for `c_*=3/2`.
- **Section 6 (8 checks):** cell-cardinality model `M=R^{n^4}`, `1/floor < M` and average cell mass `< floor`; finite admissibility/floor consistency and failure when `p<f/C`.
- **Section 7 (2 checks):** summary constants `N_P(1)=24, N_P(2)=216, N_P(3)=864`, corrected coefficients `12*1*4=48`.

Run from the repository root:
```
python3 the working archive report/checks.py > the working archive report/checks.log 2>&1
```

---

## 8. Final labels and credits

- **PROVED (abstract/exact):** Theorem A operator-representative identity and floor implication; `m=k^2` finite-`q` counterexample; finite-volume count formulas verified by exhaustive enumeration; Theorem B1 corrected density band `e^{-2beta N_P} <= rho_B <= e^{beta N_P}`; Theorem B2 exact one-plaquette infimum `e^{-beta}/F(beta)` and strict inequalities; Theorem C `kappa=infinity` positivity-only obstruction with corrected constants `12 n^2(n+1)^2` / `48 n^4`.
- **ERRATUM:** factor-1 lower bound `rho_B >= e^{-beta N_P}` (Jensen direction reversed); its `24 beta n^4` quartic constant is corrected to `48 beta n^4`; the `768 beta n^4` seed bound is valid but loose; the inherited `n'=1` sharpness note is corrected to exact `N_P(1)=24`.
- **PROVED-CONDITIONAL on printed Smith bounds/history product reading:** exact `varpi` gap `Delta=7A_0/4-c_varpi>0`; multiscale history-weight failure `W_N < c s_0^kappa(log)^K` for all `kappa>=0`; interpretation that printed `varpi` is non-admissible.
- **OPEN:** actual 4D SU(2) Wilson `(I1)`/weighted density floor/operator-representative bound, FLOOR-kappa, extended OPE and exact coincident subtraction, `(I2)`, Ward/F3, scalar/frame reconstruction, mass gap, Clay problem.
- **Credits (internal, read-only):** prior weighted-norm and finite-volume density reports (earlier report), exact block-count/constant reports (earlier report/265/269), and Smith TeX `sec06.tex` locators. External sources are context only and supply no proof input; no unlicensed material copied, no the public repository files edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
