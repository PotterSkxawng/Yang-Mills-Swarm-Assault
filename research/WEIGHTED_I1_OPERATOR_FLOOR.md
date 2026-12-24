# Weighted (I1), the history-weighted density floor, and the operator-representative bound: sharp admissibility exponent and multiscale obstruction

## Integrator card

- **Ledger item moved:** weighted (I1) / weighted density floor / operator-representative bound (Campaign C14, item L1).
- **Opening exploited:** prior-wave conditional-chain synthesis; prior-wave weighted conditional-expectation norm dictionary and finite-volume density-floor theorem; Smith TeX `sec06.tex:151-166` (`varpi`, `P_k=A_0(log g_k^{-2})^{p0}`, `beta_0=1/7`), `sec06.tex:255-282` (history-weighted class), `sec06.tex:346-352,584-612` ((R4)(d)/(B6)), `sec06.tex:2852-2876` (Remark UVL), `sec06.tex:4763-4817` (`s06:eq:joint-size`), `sec01.tex:85-93,253`.
- **Exact claims and labels:**
  1. **Theorem 1 (Operator-representative identity), `PROVED` (abstract).** For a probability space with sub-sigma-algebra `G`, `G`-measurable `w>=0`, and atom mass `p_G`, `||w P_G||_{L^1 -> L^infty} = ess sup w/p_G`; on a finite cell partition with masses `p_A` and cell weights `w_A`, the sharp constant is `max_A w_A/p_A`. Every admissible history weight must satisfy `W_j(A) <= C p_j(A)` on every history atom.
  2. **Theorem 2 (Large-field admissibility exponent and exact gap), `PROVED-CONDITIONAL` on Smith (R4)(d)/(B6).** With `c_* := 2A_0/(1+beta_0) = 7A_0/4`, every deterministic per-cell weight admissible against the large-field probability bound must have exponent `c_eff >= c_*`, and Smith's printed `varpi(g_k)=exp(-c_varpi p(g_k))` (`c_varpi<c_*`) is non-admissible: `varpi/q_k >= C^{-1} exp(Delta p(g_k))` with exact gap `Delta = 7A_0/4 - c_varpi > 0`, diverging super-polynomially. The saturating exponent is `c_* = 7A_0/4`.
  3. **Theorem 3 (Multiscale history-weight accumulation obstruction), `PROVED-CONDITIONAL` on the printed history-weight product reading of `sec06.tex:255-282` and `s06:eq:band`.** For a large-field history active over `N` scales, `sum_{k=0}^{N-1} p(g_k) >= (N/2)[log(1+a_- N/2)]^{p0}`. Hence the saturated history weight `W_N <= exp[-c_* (N/2)(log(1+a_-N/2))^{p0}]` satisfies `W_N / [c a^kappa (N log L)^K] -> 0` at the finest scale `s_0=a=L^{-N}` for every `kappa>=0` and every fixed log power `K`; the effective floor exponent is `kappa_eff(N) >= (c_*/2)(log(1+a_-N/2))^{p0}/log L -> infinity`, not any finite `kappa`. The same scale is reached by the product of per-step Gaussian determinant floors, which yields `kappa_eff = infinity` (method obstruction).
  4. **Proposition 4 (Precise failing lemma and dichotomy), `PROVED` (logic) plus finite-volume `PROVED` obstruction.** The minimal missing lemma is **FLOOR-kappa**: a joining-scale history/cell partition with `p_j(A) >= c s_j^kappa (log(1/s_j))^K`, `kappa<1` (or `kappa=0+`), on the support of the admissible weight. Printed bounds do not supply it: either long-lived large-field histories have non-excludable mass, in which case Theorem 3 fails the floor for every `kappa`, or their mass is negligible and the floor reduces to the small-field atom partition, where bounded-action finite-volume positivity gives `kappa=infty` (`rho_B >= exp(-48 beta n'^4)` with exact count `N_P=6n'^2(n'+1)^2`) and product step-density bounds also give `kappa=infty`.
  5. **Cross-lane finite-volume check (`PROVED`, finite arithmetic).** Exact counts `|U_B|=4n^3(n+1)` and `N_P(n)=6n^2(n+1)^2`; inequality `N_P<=24n^4`; `rho_B >= exp(-2 beta N_P) >= exp(-48 beta n^4)`. Jensen `Z_B>=e^{-beta N_P}` is an **upper** bound on `rho_B`, not a lower bound: for one plaquette `Z(beta)=e^{-beta}E[e^{beta x}]>e^{-beta}`, so at `U_p=-I`, `rho=e^{-2beta}/Z<e^{-beta}`. Thus a claimed lower bound `rho_B>=exp(-beta N_P)` is false for every `beta>0`; Jensen sharpens the opposite tail.
- **Scope:** abstract/finite/kinematic theorems and `PROVED-CONDITIONAL` applications to Smith's printed bounds. **No actual 4D SU(2) Wilson `(I1)`, density/operator-representative floor, OPE, `(I2)`, Ward/F3, reconstruction or mass gap is proved here; these remain `OPEN`.**
- **Constants:** `c_*=2A_0/(1+beta_0)=7A_0/4`; `Delta=7A_0/4-c_varpi>0`; `N_P(n)=6n^2(n+1)^2`; `|U_B|=4n^3(n+1)`; `rho_B>=e^{-2beta N_P}>=e^{-48 beta n^4}`; `W_N/b_0 -> 0`; exact single-plaquette infimum `e^{-2beta}/Z(beta)`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`TOTAL PASS=80, FAIL=0`; see §6).
- **One-line public summary:** The operator-representative bound for the Wilson history weight is exactly an atom-wise density floor; the printed large-field weight misses the sharp admissible exponent `7A_0/4` by an exact gap, and its multiplicative history version accumulates to an effective floor exponent diverging like `(log N)^{p0}`, isolating the precise failing floor lemma for actual-Wilson (I1).
- **Opening exploited -> result -> ledger change:** prior-wave atom-operator formula plus printed (R4)(d)/varpi constants -> Theorems 1-3 and Proposition 4 -> the ledger item changes from an undifferentiated "density floor OPEN" to: large-field exponent and gap exact; multiplicative history-weight floor obstructed for every finite `kappa`; minimal open leaf named (`FLOOR-kappa`), actual-Wilson (I1) still `OPEN`.

---

## 1. Theorem 1 - The operator-representative bound is an exact atom-density floor

Let `(Omega,F,nu)` be a probability space, `G subset F` a sub-sigma-algebra, `P_G h=E_nu[h|G]`, `w>=0` `G`-measurable. Let `p_G(omega)=nu(A_G(omega))` be the `G`-atom mass (set `w/p_G=+infinity` where `p_G=0` and `w>0`).

**Theorem 1 (`PROVED`, abstract).** The weighted pointwise domination (WPD) / operator-representative constant is
```
C_OR(w) := ||w P_G||_{L^1(F) -> L^infty(G)} = ess sup_omega w(omega)/p_G(omega).
```
In particular `(I1)`-type weighted conditional-expectation control at a scale with `G`-measurable weight `w` and uniform constant `C` is equivalent to the atom-wise density floor `w(A) <= C nu(A)` on every `G`-cell `A`. On a finite or countable cell partition `{A}` with `p_A=nu(A)>0` and `w_A` constant on `A`, the sharp constant is `C_*=max_A w_A/p_A`.

**Proof.** On an atom `A`, `P_G h=(int_A h dnu/p_A)1_A`. Hence `|E[h|G](omega)|<=nu(|h|1_A)/p_A<=nu|h|/p_A`, giving `w|E[h|G]|<=C_OR(w) nu|h|` on `A` and, summing over atoms, `||wP_G h||_infty<=C_OR(w)||h||_1`. Sharpness: if `nu(B)=q>0` for an `F`-event `B subset A`, take `h=1_B`; then `nu|h|=q`, `E[h|G]=q/p_A` on `A`, and the ratio `w_A(q/p_A)/q=w_A/p_A`. For `A in F` take `h=1_A`. Taking events shrinking to a maximizing `omega` gives the ess sup (and a finite partition attains it). `q.e.d.`

**Consequence (history atoms).** For a multiscale history partition with history weight `W_j(A)=prod_k w_k(A)` on the history atom `A` at scale `j`, a uniform operator-representative bound `C` requires
```
W_j(A) <= C p_j(A)          for every history atom A.
```
This is the only input used below; no particular functional-analytic representative is assumed.

**Relation to inherited results.** This is consistent with and sharpens the prior-wave weighted-norm report: `L^1 -> L^infty` is the only norm producing a pointwise atom floor; `L^1 -> L^q` (`q<infty`) gives `ess sup w p_G^{1/q-1}` and the `m=k^2`, `p=1/k^2`, `w=1/k` family has uniform `L^1->L^2` norm `1` but `C_OR=k -> infinity` (checked in `checks.py` §A). It also implies the cap-1 and non-atomic obstructions: on a non-atomic partition every positive weight has `C_OR=infinity`.

---

## 2. Theorem 2 - Sharp large-field admissibility exponent and exact `varpi` gap

Use Smith `sec06.tex:151-166`: `p(g)=(log g^{-2})^{p0}` with `p0>1`, `P_k=A_0 p(g_k)`, `beta_0=1/7`,
```
varpi(g)=exp(-c_varpi p(g)),          0 < c_varpi < 2A_0/(1+beta_0) = 7A_0/4.
```
Use (R4)(d) (`sec06.tex:346-352,584-612`, from Theorem `s03:thm:balaban`(B6)): given `V_{k+1}`, the conditional probability `q_k` that a given scale-`k` cell is a large-field cell obeys
```
q_k <= C exp[-2P_k/(1+beta_0)] = C exp[-c_* p(g_k)],      c_* := 2A_0/(1+beta_0)=7A_0/4.
```
Smith also records the weaker printed consequence `C exp[-2P_k/(1+beta_0)] <= varpi(g_k)` for `g_k<=gamma`, valid because `c_varpi<c_*`.

**Theorem 2 (`PROVED-CONDITIONAL` on printed (B6)/(R4)(d)).**
1. **Necessary exponent (`c_eff >= c_*`).** Let `w(g)=exp(-c_eff p(g))` be a deterministic per-cell weight. At a large-field cell atom `A` of mass `p_A=q_k`, Theorem 1 requires `w(g_k) <= C' p_A <= C'C exp(-c_* p(g_k))`. Letting `p(g_k)->infinity` along the trajectory forces `c_eff >= c_*`. Equivalently, the minimal admissible deterministic exponent is `c_* = 7A_0/4`; no deterministic per-cell exponent below `c_*` can satisfy the operator-representative bound.
2. **Exact `varpi` gap.** For the printed `varpi` (`c_varpi<c_*`), the ratio of weight to atom mass obeys
```
varpi(g_k)/q_k >= C^{-1} exp[(c_*-c_varpi) p(g_k)] = C^{-1} exp[Delta (log g_k^{-2})^{p0}],
Delta := 7A_0/4 - c_varpi > 0.
```
Thus `Delta>0` is exact, `varpi/q_k -> infinity` faster than every power of `log g_k^{-2}`, and `C_OR(varpi)=infinity`: the printed `varpi` is **not** an admissible operator-representative weight on the large-field sector, even though it is a valid upper envelope for the component bound.
3. **No state-independent repair below `c_*`.** Because `q_k` has only an upper bound, the canonical admissible weight is the state-dependent conditional probability `w=q_k` itself (or a regularized version); any state-independent deterministic weight satisfying `w<=C'q_k` everywhere is bounded above in exponent by `c_*`. The invariant statement is the exponent gap `Delta`; `c_*` is the least deterministic exponent compatible with the printed bound.

**Proof.** Substitute `q_k<=C exp(-c_* p)` into `w_A<=C'p_A`; take logs and divide by `p(g_k)->infinity` for part 1. Part 2 is direct subtraction of exponents. Part 3 follows because the inequality `exp(-c_eff p)<=C'C exp(-c_* p)` for all large `p` is equivalent to `c_eff>=c_*`. `q.e.d.`

This makes the inherited `varpi` obstruction quantitative and exact: the missing factor is `exp[(7A_0/4-c_varpi)(log g_k^{-2})^{p0}]`, not merely "some failure".

---

## 3. Theorem 3 - Multiscale accumulation: the multiplicative history weight has `kappa_eff -> infinity`

Smith's history-weighted class (`sec06.tex:255-282`) attaches `varpi(g_k)` per active scale-`k` cell to a large-field component; a component born at a coarse scale and active down to the finest scale carries the product over its active scales; the prior weighted-norm report records the same reading `w_geo=prod_k varpi(g_k)`. Use the trajectory bound `s06:eq:band` (`sec06.tex:142`):
```
u_k = g_k^{-2} >= C_0 + a_- (N-k),        0 <= k <= N,        C_0>0, a_->0.
```
Let `q:=N-k in {1,...,N}`. For the last `N/2` values `q >= N/2` (with `N` large so `C_0+a_-N/2 >= 1+a_-N/2` up to harmless constants),
```
p(g_k) = (log u_k)^{p0} >= [log(1+a_- q)]^{p0} >= [log(1+a_- N/2)]^{p0}.
```
Summing over the `N` scales of a long-lived component:
```
S_N := sum_{k=0}^{N-1} p(g_k) >= (N/2) [log(1+a_- N/2)]^{p0}.       (3.1)
```
Since `p0>1`, `S_N / (N) >= (1/2)(log(1+a_-N/2))^{p0} -> infinity` like `(log N)^{p0}`.

**Theorem 3 (`PROVED-CONDITIONAL` on the printed history-weight product and (3.1)).**
1. For any deterministic admissible exponent `c_eff>=c_*`, the history weight on a component active over all `N` scales is at most
```
W_N = exp(-c_eff S_N) <= exp[-c_* (N/2)(log(1+a_- N/2))^{p0}].
```
At the finest scale `s_0=a=L^{-N}`, every polynomial/logarithmic floor `c s_0^kappa (log(1/s_0))^K = c exp[-kappa N log L + O(log N)]` obeys, for every `kappa>=0` and every fixed `K`,
```
log(W_N / [c s_0^kappa (log(1/s_0))^K])
   <= -(c_*/2)(N)(log(1+a_-N/2))^{p0} + kappa N log L + O(N + log N) -> -infinity.
```
Hence `W_N` is smaller than every polynomial floor at the finest scale; the effective floor exponent is
```
kappa_eff(N) = c_* S_N/(N log L) >= (c_*/2)(log(1+a_-N/2))^{p0}/log L -> infinity.
```
It is not any finite `kappa`, let alone `kappa<1`.
2. **Product-of-step Gaussian determinant obstruction (method).** On the small-field chart at step `k`, the fluctuation law has covariance `g_k^2 Gamma_k(V_{k+1})` with determinant factor `g_k^{D}` (`D` the fixed chart dimension per block). Multiplying per-step density lower bounds over `N` steps yields a mass lower bound `>= exp[-D sum_k log u_k]`, so the corresponding deterministic weight has inverse bounded below by `exp[D sum_{q=1}^N log(C_0+a_-q)] >= exp[(D N/2) log(1+a_-N/2)]`. Comparing to `s_0^{-kappa}=exp[kappa N log L]`, the ratio grows like `exp[(D/2) N log N] >> exp[kappa N]`; the product construction gives `kappa_eff=infinity` for every finite `kappa`.
3. **No contradiction with the one-scale estimate.** Evaluated at a *single* scale `k` with `q=N-k` growing, `p(g_k)=(log(C_0+a_-q))^{p0}` gives only subpower loss `exp[-(log q)^{p0}]`, which is harmless relative to `e^{-kappa N}` when `q ~ N`; the failure in (1) is specifically the **multiplicative accumulation over N active scales**, where `S_N` is `Theta(N(log N)^{p0})`, not `Theta((log N)^{p0})`. This is the new quantitative content of Theorem 3.

**Proof.** Substitute (3.1) into `W_N` and compare exponents; the dominance `(log N)^{p0} >> log N >> 1` as `N->infinity` gives `log(W_N/floor)->-infinity`. Part 2 uses `det(g_k^2 Gamma_k) >= c g_k^{2D}` (bounded covariance operator from (B2)/(B3)) and `prod_k g_k^{-D}=exp(D sum log u_k)`. `q.e.d.`

**Interpretation.** If the joining-scale history weight must satisfy `FLOOR-kappa` uniformly over the history class, then the printed multiplicative large-field weight fails at the finest scale for every `kappa>=0`: the decay is `exp[-Theta(N(log N)^{p0})]`, while `FLOOR-kappa` allows only `exp[-O(N)]`. This is a concrete failing lemma for the literal history-weighted `(I1)` chain, not a defect of the actual Wilson measure.

---

## 4. Proposition 4 - Precise failing lemma (`FLOOR-kappa`) and the dichotomy

Define **FLOOR-kappa** (the minimal missing analytic input):
> There exist a joining-scale cell/history partition `{A_j}` with masses `p_j(A)`, constants `c>0`, `kappa<1` (ideally `kappa=0+`), `K in R`, and nonnegative weights `w_j` admissible in the sense `w_j(A)<=C p_j(A)` for all `j,A`, such that `w_j(A) >= c s_j^kappa (log(1/s_j))^K` on a set of `nu`-mass `>=1-epsilon` (equivalently an operator-representative weight with `C_OR(w_j)<=C s_j^{-kappa}(log)^K`).

**Proposition 4 (`PROVED`, logic).** Under the printed Smith bounds:
1. **Long-lived branch.** If histories with a large-field component active over `Theta(N)` scales have total probability not `o(1)` (or are not excluded from the floor set), Theorem 3 shows their admissible weight is `exp[-Theta(N(log N)^{p0})]`, below every polynomial floor at `s_0=a`. Hence FLOOR-kappa fails for every `kappa>=0`.
2. **Small-field branch.** If those histories are `o(1)` and excluded, the floor reduces to the small-field atom partition. The available finite-volume/bounded-action bounds give only `1/rho <= exp(2 beta N_P)` with `N_P=6n^2(n+1)^2` (`n=s/a`), an inverse-quartic-exponential weight loss `kappa=infinity`; and product step-density bounds give `kappa=infinity` by Theorem 3(2). Hence FLOOR-kappa is still not proved.
3. **Conclusion.** The dense/operator-representative route to actual-Wilson `(I1)` is blocked unless a genuinely non-multiplicative cancellation or a direct proof of FLOOR-kappa is supplied. Actual-Wilson `(I1)` remains `OPEN`; the failure is localized to `FLOOR-kappa`, not to the downstream OPE/Ward/reconstruction algebra.

**Proof.** The two cases are exhaustive. Case 1 is Theorem 3(1). Case 2 uses the finite-volume density bound of §5 and Theorem 3(2). `q.e.d.`

**Relation to the scale-adaptive criterion.** The prior-wave scale-adaptive theorem accepts exponents `kappa_j(N)` if `sup_{N,j} E_{N,j}(eta)<infinity`. Theorem 3 supplies an `N`-dependent profile with `kappa_eff(N)=Theta((log N)^{p0}) -> infinity` at a single fixed coarse scale; it fails (S) for every fixed `eta>0`, not merely `kappa<1`. The dichotomy of Proposition 4 is therefore also a failure of the scale-adaptive sufficient criterion at the level of the literal history weight.

---

## 5. Cross-lane finite-volume checks and Jensen direction

For a block `B` of `n^4` sites in the 4D lattice (`n<n'` with no wrap):
- Exact enumeration (`checks.py` §D) gives `|U_B|=4n^3(n+1)` links touching `B` and
```
N_P(n)=6 n^2 (n+1)^2
```
positively oriented plaquettes with at least one vertex in `B` (verified for `n=1,2,3` on tori of side `n+3`). For `n=1`, `N_P=24`; for `n>=1`, `N_P<=24 n^4`, with equality only at `n=1`.
- For the finite-volume Wilson block conditional density `rho_B=e^{-S_B}/Z_B` w.r.t. product Haar: `0<=S_B<=2 beta N_P`, `Z_B<=1`, hence
```
rho_B >= exp(-2 beta N_P) >= exp(-48 beta n^4).
```
This replaces the loose `exp(-768 beta n'^4)` constant (a factor 16 in the exponent) using the exact count; by `n'=s/a`, `exp(-c n'^4)=exp(-c(s/a)^4)` is still inverse-quartic-exponential at coarse physical scales, i.e. `kappa=infinity` for any positivity-only floor.
- **Jensen direction (erratum to a proposed improvement).** By Jensen, `Z_B=∫e^{-S_B}>=e^{-E S_B}=e^{-beta N_P}`. This is a **lower bound on `Z_B`**, hence an **upper bound** on `rho_B=e^{-S_B}/Z_B` (`rho_B<=e^{beta N_P}`), not a lower bound. For one plaquette, `x=Tr(U_p)/2` has `E[x]=0` and nonconstant law, so `Z(beta)=e^{-beta}E[e^{beta x}]>e^{-beta}` for every `beta>0`; at `U_p=-I` (`S=2 beta`), `rho=e^{-2beta}/Z<e^{-beta}`. Thus `rho_B>=exp(-beta N_P)` is false for every `beta>0` (exact infimum for one plaquette is `e^{-2beta}/Z(beta)`). The true Jensen improvement is on the upper tail `rho_B<=e^{beta N_P}` versus the trivial `e^{2beta N_P}`.

---

## 6. Reproducible checks

`checks.py` is pure Python 3 standard library, deterministic, reads no files. Run:
```
python3 checks.py > checks.log 2>&1
```
`checks.log` reports `TOTAL PASS=80, FAIL=0`. Sections:
- **A:** Sharp `L^1->L^infty`, `L^1->L^2` operator formulas on 5 exact rational partitions including sub-atom spike tests; `m=k^2` counterexample for `k=2..12` (`C_OR=k`, `L^1->L^2` norm `1`).
- **B:** Exact identity `2A_0/(1+beta_0)=7A_0/4`; positive gap `Delta=c_*-c_varpi`; threshold `p_min=log C/Delta`; growing non-admissibility ratio `varpi/q`.
- **C:** Exact lower bound (3.1) for `p0=3/2,2,5/2` and several `C_0,a_-`; monotone growth of `kappa_eff(N)` and determinant-product excess; explicit floor failures for `kappa in {0,1,5,20}` and `L in {2,3}`. Floating-point logs are used only for labelled `NUMERICAL` growth checks; the underlying inequality (3.1) is elementary analytic.
- **D:** Enumeration of touching links/plaquettes for `n=1,2,3`; inequality `6n^2(n+1)^2<=24n^4`; SU(2) moments `E[x^{2m}]=Catalan_m/4^m`; numeric brackets `e^{-beta}<Z(beta)<1` and `rho_min<e^{-beta}` demonstrating the Jensen direction.
- **E:** Uniform-partition floor feasibility `C_needed=Mb`; `kappa_eff` growth `S_512>10*512*log 2`.

---

## 7. Exact labels and open leaves

- **`PROVED` (abstract/exact finite arithmetic):** Theorem 1 operator-representative identity and finite-cell formula; exact counts `N_P=6n^2(n+1)^2`, `|U_B|=4n^3(n+1)`; `rho_B>=e^{-2beta N_P}` and Jensen upper-tail direction; finite-partition floor feasibility.
- **`PROVED-CONDITIONAL` on named printed Smith inputs:** Theorem 2 sharp exponent `c_*=7A_0/4` and exact gap `Delta`; Theorem 3 multiscale accumulation and `kappa_eff(N)->infinity`; product determinant obstruction.
- **`COUNTEREXAMPLE`/`ERRATUM`:** `varpi(g_k)` is non-admissible with exact ratio `exp(Delta p)`; multiplicative history weight is below every polynomial floor at the finest scale; proposed Jensen lower bound `rho_B>=e^{-beta N_P}` is false (it is an upper bound).
- **`OPEN`:** actual 4D SU(2) Wilson `(I1)`, `FLOOR-kappa` on the joining-scale partition, weighted density/operator-representative floor, `(H-I1-ext)`, `(H-OPE-ext)` exact coincident subtraction, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar E1, Wightman reconstruction, mass gap, Clay problem. No actual-Wilson theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
