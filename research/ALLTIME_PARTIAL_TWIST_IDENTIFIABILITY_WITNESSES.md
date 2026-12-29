# All-time partial-twist gap identifiability, temporal reversal witnesses, common-mode blindness, and a determined-weight erratum

## Integrator card

- **Ledger item moved:** Twisted-ratio constraints with `z/A`/neutral spectral input; partial-twist blindness and sharp witnesses (flux/twist sector thermodynamics campaign).
- **Claims and labels:**
  1. **Theorem 1 (`PROVED`, finite-N exact Walsh algebra; erratum `COUNTEREXAMPLE` in the probability class).** For measured twisted ratios `r_S = (r_k)_{k in S}` on `K = F_2^3`, the determined linear functionals of the sector weight vector `p` are exactly those whose Walsh support is contained in `S u {0}`. Correction of an inherited corollary: for every nonempty proper `S`, **no single sector weight `p_e` is determined by `r_S`**; `p_e` is determined for all `e` if and only if `S = K\{0}`. Pair differences are determined exactly when `H_{a+b} = {k : k.(a+b)=1} subset S`; total flux is determined only for all seven twists. An explicit strictly positive rational pair with identical `r_S` and different `p_1` certifies the erratum.
  2. **Theorem 2 (`PROVED` in finite-volume reflection-positive centre-graded transfer algebra; `COUNTEREXAMPLE` rational diagonal operators in that class).** For every certified pair `H_{a+b} subset S`, the complete all-time table `{r_S(T):T>=1}` determines the difference sequence `p_a(T)-p_b(T)` for all `T`. Conversely, for every proper `S` and every uncertified nonzero flux pair `H_{a+b} not subset S`, there exist two rational diagonal centre-graded positive transfer operators `R^+,R^-` with simple Perron eigenvalue `1` in the trivial sector, strictly positive measured twists for all `T>=1`, strict zero-flux dominance `p_0(T)>p_e(T)`, identical full-time partial table `r_k^+(T)=r_k^-(T)` for all `k in S,T>=1`, and **reversed strict gap ordering** `E_{a,0}^+ < E_{b,0}^+` while `E_{a,0}^- > E_{b,0}^-`. With `lambda_* < 1/6` all seven twists are strictly positive for all `T`. The top gap value can be tuned by `lambda_* in (1/8,1)`, e.g. `lambda_*=4/5` gives gaps `log(5/4)` vs `log 8`.
  3. **Theorem 3 (`PROVED`; `COUNTEREXAMPLE` rational diagonal class).** Even on a hyperplane `S=H_f` (the minimal set certifying a pair difference `a+b=f`), the full-time table does not always decide whether the certified pair's gap ordering is strict or tied: rational diagonal operators `R^A,R^B` with all seven twists strictly positive for all `T>=1`, strict zero-flux dominance, identical total trace and identical full-time `r_{H_f}(T)` table, have `E_{a,0}^A < E_{b,0}^A` strictly while `E_{a,0}^B = E_{b,0}^B`. Explicit witness `f=3`, `S={1,2,5,6}`, pair `(1,2)`, eigenparameters `lambda_0=1/64`, `mu_a=1/8`, `mu_b=1/16`.
  4. **Corollary 4 (`PROVED` finite-N/inherited algebra; actual 4D SU(2) Wilson `OPEN`).** All neutral spectral data enter the twisted/trace constraints only through the scalar bound `z<=A`; for spanning `S` and deficits `d_k=1-r_k`, the exact finite-time criterion is `B_S(d) <= (delta-A)/(1+delta)`. Combining temporal blindness (Theorem 2), hyperplane common-mode blindness (Theorem 3), non-spanning invisible sectors (`B_S=+infinity`), and neutral-spectator blindness, the minimal missing actual-Wilson lemma is: uniform-in-`N` principal-box bound `z_N(s)<=A<delta` plus measured spanning-deficit bounds with `B_S(d_N)<= (delta-A)/(1+delta)` (or equivalent sector-resolved input), together with sector-resolved convergence for continuum transfer. No all-time or partial-twist refinement substitutes for either ingredient.
- **Scope:** finite-dimensional / trace-class reflection-positive centre-graded transfer operators on `K=F_2^3`, and exact finite-N Walsh algebra. The witnesses are rational diagonal operators in that abstract class; they are **not** actual 4D SU(2) Wilson transfer matrices. No actual-Wilson value `z_N`, `r_{k,N}`, `E_{e,0}`, sector-resolved convergence, total gap, mass gap, or continuum statement is claimed; all remain `OPEN`.
- **Exact constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `P=delta/(1+delta)=1.220628622225587...e-4`; temporal witness `lambda_0=1/8`, `lambda_*=4/5`, vacuum copies `K_0=2`: measured twist `r_k(T)=(1+2 lambda_*^T)/(1+8 lambda_0^T+10 lambda_*^T)`, total trace `Z(T)=1+8 lambda_0^T+10 lambda_*^T`; gaps `log(5/4)=0.2231435513...` vs `log 8=2.0794415416...`; all-seven-positive variant `lambda_*=1/7` gives gaps `log 7` vs `log 8`; common-mode witness `lambda_0=1/64`, `mu_a=1/8`, `mu_b=1/16`, strict gap `log 8 < log 16`, tied gap `log 8`.
- **Files:** `REPORT.md` (this file), `checks.py`, `checks.log` (`SUMMARY PASS=54 FAIL=0`, pure Python 3 stdlib, deterministic, no file reads, exact `Fraction` arithmetic and 220-digit `Decimal`).
- **One-line public summary:** Complete all-time partial-twist gap theory: certified sector differences are reconstructed, every uncertified flux-pair gap ordering is reversed by rational reflection-positive operators with an identical full-time partial twist table, hyperplane data cannot separate strict gap order from a tie, and a prior determined-weight corollary is corrected; actual 4D Wilson dynamics remain open.
- **Opening exploited -> result -> ledger change:** Prior-wave partial-twist identifiability, neutral-spectral collapse and sharp witnesses (*Partial-twist identifiability, neutral-spectral collapse, and sharp ambiguity witnesses for flux/twist traces*), full-time twisted-ratio gap identifiability and neutral-spectator blindness (*Full-time twisted-ratio identifiability and neutral-spectator blindness in flux-sector thermodynamics*), and the all-T positive-semigroup refinement (*All-time positive-semigroup sharpness for cubic twisted-ratio thresholds*) -> combined into an all-time partial-twist theorem, temporal reversal and common-mode rational witnesses, and an explicit erratum -> moves the ledger item from "fixed-time partial-twist algebra closed; all-time partial table limitations and determined-weight statement uncorrected" to "all-time partial-twist gap identifiability and blindness solved sharply in the reflection-positive centre-graded class; determined-weight corollary corrected; minimal missing actual-Wilson lemma isolated; actual Wilson still OPEN".
- **Checks:** `python3 checks.py > checks.log 2>&1` -> `SUMMARY PASS=54 FAIL=0`, exit code 0.

---

## 1. Setting and inherited exact identities

Let `K = F_2^3 = {0,1,...,7}` with bitwise inner product `k.e = sum_j k_j e_j mod 2` and characters `chi_k(e) = (-1)^(k.e)`. Let `R` be a finite-volume centre-graded self-adjoint positive transfer operator on `H = direct_sum_{e in K} H_e`, commuting with centre twists, with simple Perron eigenvalue `1` in `H_0` and no eigenvalue `1` in `H_e` for `e != 0` (equivalently blocks `R = direct_sum_e R_e` with `R_e >= 0`). For integer `T >= 1`:

```
Z_e(T) = Tr(R_e^T) = sum_j mu_{e,j}^T >= 0,   Z(T) = sum_e Z_e(T),
p_e(T) = Z_e(T)/Z(T),   r_k(T) = sum_e chi_k(e) p_e(T),   r_0(T) = 1.
```

For finite-rank diagonal witnesses the `mu_{e,j} in [0,1]` are listed eigenvalues with multiplicity; the trace-class statements are verbatim with spectral measures. Since `R_0` has simple Perron eigenvalue `1` and all other neutral eigenvalues lie in `[0,1)`, `Z_0(T) -> 1`; each nonzero flux sector has spectral radius `< 1`, so `Z(T) -> 1` and `p_0(T) -> 1`. For `e != 0` let `mu_e` be the largest eigenvalue of `R_e` (set `mu_e=0` if `R_e=0`) and `E_{e,0} = -log mu_e in (0,infinity]`.

The exact Walsh dictionary (inherited, re-verified in `checks.py` S1/S4) is:

```
r_k = sum_e chi_k(e) p_e,    p_e = (1/8) sum_k chi_k(e) r_k,
r_0=1,                        sum_e chi_k(e) = 8 delta_{k,0},
p_flux := 1-p_0,              d_k := 1-r_k = 2 sum_{e: k.e=1} p_e,
sum_{k != 0} d_k = 8(1-p_0),  p_a - p_b = (1/4) sum_{k in H_{a+b}} chi_a(k) r_k,
```

where `H_f := {k in K : f.k = 1}` has four elements and does not contain `0` or `f`. Also, from the inherited trace criterion, with `X:=log Z`, `phi:=sum_{e!=0}Z_e`, `q:=phi/(1+z)`:

```
X <= c := 1/8192  <=>  z + phi <= delta = e^c-1  <=>  p_flux <= (delta-z)/(1+delta).
```

The check script re-derives `c`, `delta`, `P=delta/(1+delta)` with an exact rational Taylor bracket for `exp(c)` and verifies the identities on exact rational data.

---

## 2. Theorem 1: determined functionals and the determined-weight erratum

**Theorem 1 (`PROVED` finite-N algebra).** Let `S` be a nonempty subset of `K\{0}` and let `r_S = (r_k)_{k in S}` plus `r_0=1` be measured.

1. A linear functional `L(p)=sum_e c_e p_e` is uniquely determined by `r_S` for all probability vectors `p` iff `c in span{chi_0, chi_k : k in S}` as vectors indexed by `e`, equivalently its Walsh coefficients `hat c(k) = (1/8) sum_e c_e chi_k(e)` vanish for every `k not in S u {0}`. The observation kernel in the sum-zero subspace has dimension `7-|S|`.
2. **Corrected determined-weight corollary.** For every nonempty proper `S`, no single sector weight `p_e` (`e in K`) is determined by `r_S`. All single sector weights are determined iff `S = K\{0}` (all seven twists), in which case Walsh inversion gives them.
3. For `a != b`, `p_a - p_b` is determined by `r_S` iff `H_{a+b} subset S`, by the exact formula above. Total flux `p_flux = 1-p_0` has full nonzero Walsh support and is determined iff `S = K\{0}`.

**Erratum.** A prior report stated the corollary "`p_e` is determined by `r_S` iff `e in S u {0}`". That statement is false for every proper `S`. The confusion is between a sector index `e` (the vector `delta_e`, whose Walsh coefficients are `chi_k(e)/8`, nonzero for all `k`) and the single measured character `chi_e`.

*Counterexample (exact rational).* Take `S={1,2,4}` and `e=1`. Put `rho=1/64`, `t=1/16`, `k*=3`, and

```
p^0_x = (1/8)(1 + rho sum_{k in S} chi_k(x)),    p^+ = p^0 + t chi_{k*},    p^- = p^0 - t chi_{k*}.
```

`p^+,p^-` are strictly positive probability vectors (minimum entry `29/512`), have identical measured twists `r_k(p^+)=r_k(p^-)=rho` for every `k in S` (because `chi_{k*}` is orthogonal to `chi_0` and to `chi_k` for `k in S`), yet `p^+_1 = 33/512` while `p^-_1 = 97/512`. The exhaustive exact row-span test over all `127 x 8` pairs `(S,e)` confirms `p_e` is determined only for `S=K\{0}`; the pairwise-difference criterion passes all `127 x 28 = 3556` tests (`224` certified pairs, of which `168` are flux-flux pairs).

*Proof of (1)-(3).* Since `r_k = sum_e chi_k(e) p_e` are the character coordinates of `p`, knowing `r_0=1` and `r_k` for `k in S` gives exactly the projection of `p` onto the span of the corresponding linearly independent character vectors; a linear functional factors through this projection iff it lies in that span. For `p_e`, `c=delta_e` has `hat c(k)=chi_k(e)/8 != 0` for all eight `k`, so it is in the span only when `S u {0}=K`. For `p_a-p_b`, `hat c(k)=(chi_a(k)-chi_b(k))/8`, which is `chi_a(k)/4` on `H_{a+b}` and `0` otherwise. For `p_flux`, `c=1-delta_0` gives `hat c(k)=-1/8` for all `k != 0`. ∎

---

## 3. Kernel-perturbation lemma (all-time invisible directions)

**Lemma 2 (`PROVED`).** Let `nu_e` be the positive spectral measure of `R_e` (`Z_e(T)= integral mu^T d nu_e`), and let `w=(w_e)` be a family of signed measures satisfying, weakly,

```
sum_e w_e = 0   and   sum_e chi_k(e) w_e = 0   for every k in S.
```

Then for any `nu^0` such that `nu^pm_e := nu^0_e +- w_e` are positive measures (and if `e=0`, `nu^0_0 +- w_0` has total mass `>=1` with a Perron atom at `1` unchanged), the associated reflection-positive centre-graded operators `R^+,R^-` satisfy, for all `T>=1`:

```
Z^+(T) = Z^-(T),   Tr(C_k (R^+)^T) = Tr(C_k (R^-)^T),   r_k^+(T)=r_k^-(T)  for all k in S.
```

If additionally `w_0` changes only eigenvalues `<1`, then `R^0` and both perturbations have simple Perron eigenvalue `1` in `H_0`. The proof is immediate: each trace is the integral of `mu^T` against `sum_e chi_k(e) nu_e` (with `chi_0=1`), and both perturbation terms vanish by hypothesis. ∎

This is the mechanism behind both all-time blindness theorems below. In the finite-rank witnesses the signed measures are integer-multiplicity atoms, so positivity is literal operator positivity.

---

## 4. Theorem 2: all-time partial-twist difference reconstruction and temporal blindness

**Theorem 2 (`PROVED` general transfer algebra; `COUNTEREXAMPLE` rational diagonal class).** Let `S` be nonempty.

(a) *Certified difference reconstruction.* For every distinct `a,b in K` with `H_{a+b} subset S`, the full-time table `{r_k(T) : k in S, T>=1}` determines

```
p_a(T) - p_b(T) = (1/4) sum_{k in H_{a+b}} chi_a(k) r_k(T)     for every T>=1.
```

For a nonzero flux pair `a,b in K\{0}` we have `p_a-p_b=(Z_a-Z_b)/Z` with `Z(T)->1`; therefore the table determines the asymptotic exponential rate and eventual sign of the sequence `p_a(T)-p_b(T)`. If `mu_a != mu_b`, then `lim_{T->infinity} (1/T) log|p_a(T)-p_b(T)| = log max(mu_a,mu_b)` and the eventual sign is positive iff `mu_a>mu_b` (i.e. `E_{a,0}<E_{b,0}`); if the sequence changes sign infinitely often then `mu_a=mu_b` (gaps equal). For `S=K\{0}` all seven sector weights are known at all times, recovering every individual flux gap and bottom multiplicity by the inherited limits `E_{e,0}=lim -(1/T) log(p_e/p_0)`, `m_e=lim (p_e/p_0)e^{T E_{e,0}}`.

(b) *Temporal partial-twist blindness.* Conversely, let `S` be proper and let `a,b in K\{0}` be distinct with `H_{a+b} not subset S`. Choose any `k* in H_{a+b}\S` and put `eta(e) := chi_{k*}(e)`. Then `sum_e eta(e)=0`, `sum_e chi_k(e) eta(e)=8 delta_{k,k*}=0` for all `k in S`, and `eta(a)=-eta(b)`. For any rational `lambda_0 < lambda_*` in `(0,1)`, define diagonal blocks `R^pm = direct_sum_e R^pm_e` by the eigenvalue multisets

```
R^pm_e : one eigenvalue lambda_0 for every e;  one Perron eigenvalue 1 in H_0;
         1 +- eta(e) copies of lambda_* in every e;  plus K_0=2 extra neutral copies of lambda_* in H_0.
```

All multiplicities are nonnegative integers (`1 +- eta(e) in {0,2}`), so `R^+,R^-` are finite-rank nonnegative diagonal (hence reflection-positive) centre-graded operators with simple Perron eigenvalue `1` in `H_0` and all other eigenvalues in `(0,1)`. Their exact sector and total traces are

```
Z_e^pm(T) = lambda_0^T + (1 +- eta(e)) lambda_*^T           (e != 0),
Z_0^pm(T) = 1 + lambda_0^T + (3 +- 1) lambda_*^T,
Z^pm(T)   = 1 + 8 lambda_0^T + 10 lambda_*^T                (identical for + and -),
Tr(C_k R^pm{}^T) = 1 + 2 lambda_*^T +- 8 lambda_*^T delta_{k,k*}.
```

Hence:

1. For every `k in S` and `T>=1`, since `k* not in S`,

```
r_k^+(T) = r_k^-(T) = (1 + 2 lambda_*^T) / (1 + 8 lambda_0^T + 10 lambda_*^T) in (0,1),
```

identical full-time partial table, strictly positive measured twists. If `lambda_* < 1/6` then for `k=k*` the minus trace is `1 - 6 lambda_*^T >= 1 - 6 lambda_* > 0`, so **all seven** twists are strictly positive at every `T>=1`.

2. *Strict zero-flux dominance.* With `lambda_0<lambda_*`:
```
R^+: Z_0^+-Z_e^+ = 1+2 lambda_*^T (eta(e)=+1),  1+4 lambda_*^T (eta(e)=-1);
R^-: Z_0^--Z_e^- = 1+2 lambda_*^T (eta(e)=+1),  1              (eta(e)=-1).
```
Both are `>0` for all `T>=1` and all `e != 0`, so `p_0(T)>p_e(T)` strictly.

3. *Reversed gaps.* For every nonzero flux sector, the top eigenvalue in `R^+` is `lambda_*` when `eta(e)=+1` and `lambda_0` when `eta(e)=-1`; in `R^-` the roles are swapped. Since `eta(a)=-eta(b)`, exactly one of `a,b` has `eta=+1`; therefore

```
E_{a,0}^+ < E_{b,0}^+   and   E_{a,0}^- > E_{b,0}^-   (if eta(a)=+1),
```

or the reverse assignment if `eta(a)=-1`. The two possible gap values are `-log lambda_*` and `-log lambda_0` (with `lambda_0=1/8`): choosing `lambda_*=4/5` gives `log(5/4)=0.2231435513... < log 8=2.0794415416...`; choosing `lambda_*=1/7` gives all seven twists positive and gaps `log 7 < log 8`. Varying `lambda_* in (1/8,1)` makes the smaller gap arbitrarily close to `0` while the same partial-table collision persists.

*Proof of (a).* The formula is the inherited Walsh identity for `p_a-p_b`; `H_{a+b} subset S` means every `r_k` on the right is measured. `Z(T)->1` gives the asymptotic conclusions. *(b)* is Lemma 2 with `w_e = eta(e) delta_{lambda_*}` plus the direct trace computations. Exhaustive exact verification over all `127` nonempty `S` and all `2667 = 127 x 21` nonzero flux pairs confirms existence of `k*` with the four identities for all `2499` uncertified pairs; `checks.py` constructs the full two-operator witness for `S={1}`, pair `(1,2)`, `k*=2` at `lambda_*=4/5` and `lambda_*=1/7` and verifies all traces, positivity, dominance and top-eigenvalue reversal exactly. ∎

**Meaning.** Partial-twist blindness is not a single-time artefact: even the complete infinite time series of `r_S(T)` cannot decide the gap ordering of an uncertified flux pair. Conversely, for certified pairs the normalized difference sequence is the full determined information; Theorem 3 shows that this difference alone may still not decide strict ordering versus a tie.

---

## 5. Theorem 3: common-mode blindness on a hyperplane

**Theorem 3 (`PROVED`; `COUNTEREXAMPLE` rational diagonal class).** Let `f in K\{0}`, `S=H_f` (size `4`). Let `a,b in K\{0}` be distinct with `a+b=f`, and let `{c,c+f}` be another nonzero additive coset of `span(f)` disjoint from `{a,b}`. Then there exist two rational diagonal finite-rank reflection-positive centre-graded operators `R^A,R^B` with simple Perron eigenvalue `1` in `H_0` and all other eigenvalues in `(0,1)`, such that:

- all seven twists are strictly positive at all `T>=1` in both models and zero-flux dominance is strict;
- `Z^A(T)=Z^B(T)` and `r_k^A(T)=r_k^B(T)` for every `k in H_f` and every `T>=1`;
- `E_{a,0}^A < E_{b,0}^A` strictly, whereas `E_{a,0}^B = E_{b,0}^B` (exact tie).

*Proof.* Put `w = delta_a + delta_b - delta_c - delta_{c+f}`. Since `k in H_f` implies `chi_k(f)=-1`, we have `chi_k(a)+chi_k(b)=chi_k(a)(1+chi_k(f))=0` and likewise `chi_k(c)+chi_k(c+f)=0`; also `sum_e w_e=2-2=0`. Thus `w` satisfies Lemma 2 with `S=H_f`. Choose rational `0 < lambda_0 < mu_b < mu_a < 1`. Let `Base0` have one eigenvalue `lambda_0` in every sector, one extra `lambda_0` and Perron `1` in `H_0`, and one eigenvalue `mu_a` in sectors `c` and `c+f`. Define `R^A` by adding one `mu_a` in sector `a` and one `mu_b` in sector `b` to `Base0`. Define `R^B` by adding the Lemma 2 perturbation `w` at eigenvalue `mu_a`: explicitly add one `mu_a` to sectors `a,b` and remove the `mu_a` from sectors `c,c+f`. Both operators are nonnegative diagonal with simple Perron `1`; the perturbation preserves `Z(T)` and every measured trace on `H_f` for all `T`, hence the normalized table `r_{H_f}(T)`.

*Explicit witness and positivity.* Take `f=3`, `H_3={1,2,5,6}`, `(a,b)=(1,2)`, `(c,c+f)=(4,7)`, `lambda_0=1/64`, `mu_a=1/8`, `mu_b=1/16`. The eigenvalue multisets are:

```
Model A: 0:{1,l0,l0} 1:{l0,ma} 2:{l0,mb} 3:{l0} 4:{l0,ma} 5:{l0} 6:{l0} 7:{l0,ma}
Model B: 0:{1,l0,l0} 1:{l0,ma,ma} 2:{l0,ma,mb} 3:{l0} 4:{l0} 5:{l0} 6:{l0} 7:{l0}.
```

Direct coefficient algebra gives

```
Z^A(T)=Z^B(T)=1+9 lambda_0^T+3 mu_a^T+mu_b^T,
Tr_k^A(T)=Tr_k^B(T)=1+lambda_0^T+chi_k(1)(mu_a^T-mu_b^T)   (k in H_3).
```

For `k in H_3`, positivity of the measured traces follows from `1+lambda_0^T - (mu_a^T-mu_b^T) > 1+lambda_0-mu_a = 57/64 > 0`. For the unmeasured `k in {3,4,7}` the trace is an integer polynomial in `lambda_0^T,mu_a^T,mu_b^T`; bounding every negative-coefficient term by its first power (`x^T <= x` for `x in [0,1]`, `T>=1`) gives a lower bound at least `1-3 mu_a - mu_b = 1-3/8-1/16 = 9/16 > 0` in both models. Hence all seven twists are strictly positive at every `T>=1`.

Finally, in Model A the top eigenvalues of sectors `1` and `2` are `mu_a=1/8` and `mu_b=1/16`, so `E_{1,0}^A = log 8 < E_{2,0}^A = log 16`. In Model B sector `2` acquires an eigenvalue `mu_a=1/8`, so both sectors have top eigenvalue `1/8` and `E_{1,0}^B=E_{2,0}^B=log 8`. The full-time `r_{H_3}` tables and total traces are identical. The same two-coset kernel vector exists for every hyperplane `H_f` (verified for all `f=1..7`); the displayed comparison proves the statement. ∎

---

## 6. Corollary 4: neutral input, exact criterion, and the minimal missing actual-Wilson lemma

**Corollary 4 (`PROVED` inherited/finite-N algebra; actual 4D SU(2) Wilson `OPEN`).**

(a) *Neutral-spectral collapse.* With `Z_0=1+z`, sector weights `p_e` and `X=log Z` depend on the neutral block eigenvalues only through `z`. Any neutral spectral datum `I` (full spectrum, gap plus rank, truncated tail) provides only the implied scalar bound `z<=A(I)`; at fixed `z` finer spacing or multiplicity information cannot tighten any twisted-ratio constraint. The neutral gap/rank corollary `z <= A_eff=(D_0-1)rho^T` is the sharp special case with `D_0` neutral levels of modulus at most `rho` at time depth `T`. (Exact checks verify three distinct neutral spectra with the same `z` produce identical `r_k` and `X`.)

(b) *Exact finite-time twist-budget criterion.* For spanning `S` and measured deficits `d_k=1-r_k`, define

```
B_S(d) := max { sum_{e != 0} q_e : q_e >= 0, 2 sum_{e: k.e=1} q_e = d_k for all k in S, sum_{e!=0} q_e <= 1 }.
```

For every `A in [0,delta)`, every compatible datum with measured deficits `d` and `z<=A` satisfies `X<=c` if and only if

```
B_S(d) <= (delta - A)/(1 + delta).
```

The bound is attained at `z=A` on the boundary and is sharp in the strictly positive group-circulant kernel class; non-spanning `S` has `B_S=+infinity` (an invisible sector `e in S^perp`, `e != 0`, has zero incidence with all measured twists; `92` subsets are spanning and `35` non-spanning). The inherited dual form is `B_S(d)=min{sum_{k in S} y_k d_k : y_k>=0, 2 sum_{k in S:k.e=1} y_k >= 1 for all e!=0}`.

(c) *Spectator blindness and limits of twisted data.* Tensoring any transfer operator with a positive trace-class trivial-centre spectator block `S` with simple top eigenvalue `1` multiplies all `Z_e(T)` and `Z(T)` by `B(T)=Tr(S^T)` and leaves every twisted ratio `r_k(T)` unchanged for all `k,T`. Rank-`d` spectators `B(T)=1+(d-1)2^{-T}` keep the full infinite twist table fixed while driving `X_T -> +infinity`; a rational block family with `R_0=diag(1,a)`, `R_{e_*}=diag(1/2,a/2)` has a twist table independent of `a` but neutral gap `-log a` ranging over `(0,infinity)`. Hence all-time all-twist data without a neutral bound cannot give an upper bound on `X_T` or a positive total spectral gap. (Inherited spectral-identifiability theorem; compatible with our partial-twist results.)

(d) *Minimal missing actual-Wilson lemma.* At a fixed principal box along the tuned `beta_N -> beta_c` sequence, the exact remaining inputs for actual 4D SU(2) Wilson are:

1. **(D-L4-1)** a uniform-in-`N` neutral trace bound `z_N(s) <= A < delta` (or an equivalent finite-rank truncation plus neutral-gap bound);
2. **(D-L4-2)** measured twist deficits `d_{k,N}(s)` on one fixed spanning set `S` satisfying `B_S(d_N) <= (delta-A)/(1+delta)` (on a cubic box one axial twist class suffices; generically a basis; or equivalent sector-resolved flux data);
3. **(D-L4-3)** sector-resolved convergence `(P_sec)` for continuum transfer of finite-`N` statements.

All three are `OPEN` for actual Wilson. The present results prove that no refinement of twisted ratios can replace them: Theorem 2 shows complete all-time partial tables cannot identify uncertified flux gap orderings; Theorem 3 shows hyperplane tables cannot even separate strict order from a tie; non-spanning sets have invisible sectors and `B_S=+infinity`; spectator blindness shows that even all seven twists at all times cannot replace the neutral bound `z<=A`. No toy, finite-dimensional, finite-group or abstract transfer result here is an actual Wilson proof.

---

## 7. Reproducibility, check summary and labels

Run from this directory:

```sh
python3 checks.py > checks.log 2>&1
```

Output: `SUMMARY PASS=54 FAIL=0`, exit code 0. Pure Python 3 standard library, deterministic, no file reads; exact `Fraction` arithmetic for all Walsh/rank/witness identities and 220-digit `Decimal` only for the inherited constants `c,delta,P` and gap logs. Check sections:

- **S0 (4 PASS):** inherited `c=1/8192`, `delta=e^c-1`, `P=delta/(1+delta)` with exact rational Taylor bracket and quoted prefix checks.
- **S1 (10 PASS):** character orthogonality, Walsh inversion, pairwise-difference support on `H_{a+b}`, exhaustive row-space rank/determined-functional test for all 127 subsets and 3556 pairs, `p_e` erratum exhaustive test, explicit `S={1,2,4}` rational counterexample.
- **S2 (18 PASS):** certified/uncertified flux-pair counts (`168`/`2499`), exhaustive existence of `k* in H_{a+b}\S` with orthogonality/sign identities, two explicit rational diagonal operator pairs (`lambda_*=4/5` and `1/7`) verifying identical total trace and measured traces, positivity of measured twists (and all seven in the `1/7` case), strict zero-flux dominance, top-eigenvalue/gap reversal, symbolic trace coefficients and first-power positivity bound.
- **S3 (13 PASS):** hyperplane coset structure for all seven `H_f`, kernel vector `w=delta_1+delta_2-delta_4-delta_7`, explicit Model A/Model B multiplicities, identical total and measured traces for `T=1..20`, all-seven positivity via first-power coefficient bound (`>=9/16`), strict gap order `log 8<log 16` vs tie `log 8`.
- **S4 (9 PASS):** Walsh budget identities `d_k=2 sum_{k.e=1}p_e`, `sum d_k=8(1-p_0)`, exact `X<=c` equivalence, neutral-spectrum collapse example, spanning/non-spanning partition (`92`/`35`) and invisible sector existence.

**Labels.** `PROVED`: Theorem 1 finite-N determined functionals and erratum; Lemma 2; Theorem 2(a) certified difference reconstruction and Theorem 2(b) temporal reversal/positivity/dominance/gap formulas in the reflection-positive centre-graded finite-rank/trace-class class; Theorem 3 hyperplane common-mode blindness; Corollary 4(a)-(d) finite-N/inherited algebra and exact missing-input statement. `COUNTEREXAMPLE`: explicit rational strictly positive probability vectors refuting the determined-weight corollary; explicit rational diagonal reflection-positive transfer-operator pairs refuting all-time partial-table gap identifiability for every uncertified flux pair and strict-vs-tie identifiability on hyperplanes (none is an actual 4D SU(2) Wilson transfer operator). `OPEN`: actual 4D SU(2) Wilson principal-box values `z_N`, `r_{k,N}`, `E_{e,0}`, `(P_sec)`, sector-resolved limits, total gap, mass gap, constructive existence.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
