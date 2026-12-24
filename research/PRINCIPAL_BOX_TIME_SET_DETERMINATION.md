# earlier report - Sharp time-set determination for principal-box traces: unbounded-times rigidity, weighted Müntz converse, and a proof-gap audit of the general-time-set criterion

**Slot:** earlier report · **Campaign C02** (Principal-box limit) · **Role:** Exploitation Lead - Theory (L1) · **Date:** 2026-12-24

## Integrator card

- **Claims / labels:**
  1. **Theorem U** (unbounded/positive-accumulation time-set determination for finite-multiplicity spectra) - `PROVED`.
  2. **Min-energy rigidity Lemma** for positive integer-multiplicity atomic measures - `PROVED`.
  3. **Theorem W** (exact weighted-class iff: bounded-mass positive measures are determined on `Z` iff the Blaschke sum `B(Z)=sum_{z in Z} z/(1+z^2)=infinity`; counterexamples via Müntz-Szász when `B(Z)<infinity`) - `PROVED` / `COUNTEREXAMPLE` in the weighted positive-measure class.
  4. **Erratum / proof-gap audit** of the general-`Z` clause of earlier report Theorem AP: the proof's half-plane Blaschke sum is on `Z∩(a,infinity)`, not the total `sum 1/z`; sets accumulating only at `0` are not covered by that proof - `PROOF SKETCH WITH GAPS` (statement not refuted for integer spectra; proof step invalid as written).
  5. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`:** unchanged **`OPEN`**. Nothing here proves or refutes actual Wilson dynamics; all non-Wilson counterexamples are labeled abstract/weighted.
- **Scope:** abstract principal-box trace sequences `L_N(t)=sum_j e^{-t E_{N,j}}` of positive trace-class transfer operators with finite multiplicities, uniform exponential tightness `(U)`, and time-set convergence criteria. No 4D SU(2) Wilson theorem or counterexample is claimed.
- **Constants:** inherited `c=1/8192=2^{-13}`, `delta=e^c-1=1.2207776338377108e-4`, `log(1/delta)=9.010852311502157`, `2/137`, `(32/63)^8/64<c`, `C_*D_*=3416/3425` re-audited. New exact arithmetic: `sum_{k>=1} 2^{-k}=1`; `B({2^k})≈0.883093<1`; finite rational sharpness witnesses for `{2,4,...,2^K}`, `K=1..4`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}`.
- **One-line public summary:** Time-set criteria for principal-box trace limits are sharpened: in the finite-multiplicity trace class any unbounded time set suffices under uniform tightness, while for arbitrary weighted positive measures the exact criterion is the Blaschke sum.
- **Opening exploited:** earlier report Theorem AP (`(U)` + integer-time convergence ⇒ full `(CTL)` via Blaschke), its general-`Z` clause, and the explicitly `OPEN` sparse-infinite-Blaschke-set question of earlier report §2.1; earlier report's real-variable Müntz-Szász route; earlier report's Schatten-tail/`t_U` dictionary; earlier report/048 `(CTL)⇔(U)+(V)`.
- **Ledger item moved:** **C02-L1** (exact classification/obstruction of discrete-time + tightness criteria for `(CTL)_s`; closes the sparse-infinite-set `OPEN` for all unbounded/positive-accumulation sets and flags a seed proof gap); cross-link **C02-L4** (`(U)` is exactly uniform Schatten-`p` boundedness for all `p>0`). Actual-Wilson C02-L1 remains `OPEN`.

---

## 0. Verdict at a glance

1. **Initial expectation refuted, stronger theorem obtained (`PROVED`).** earlier report Theorem AP assumes `sum_{z in Z}1/z=infinity` (Blaschke divergence on a right half-plane). In the actual trace class of principal-box limits - positive trace-class operators with **finite integer-multiplicity** spectra - this condition is **not necessary**. Under uniform exponential tightness `(U)`, convergence of `L_N(z)` at every point of *any unbounded* `Z⊂(0,infinity)` already forces full `(CTL)` (convergence for all `t>0`) by asymptotic min-energy/multiplicity rigidity of positive counting measures. The same holds if `Z` has any positive finite accumulation point (Montel-Blaschke). This answers the sparse-infinite-Blaschke-set `OPEN` of earlier report §2.1 for all unbounded sets in the **affirmative**: e.g. `Z={2^k}` (`sum 1/z=1<infinity`) and `Z={k^2}` (`sum 1/z=pi^2/6<infinity`) both determine `(CTL)` under `(U)`.
2. **Exact weighted-class converse (`PROVED`/`COUNTEREXAMPLE`).** If arbitrary positive real weights (finite positive measures, no integer-multiplicity atom constraint) are allowed in the uniformly bounded-mass class, Blaschke divergence `B(Z)=sum_{z in Z} z/(1+z^2)=infinity` is the exact iff for determination: for every closed discrete `Z` with `B(Z)<infinity`, Müntz-Szász non-density yields two distinct finite positive weighted measures with equal Laplace transforms on all `z in Z` and different values at some `t*>0`. This pinpoints integer multiplicity/minimum-energy rigidity as the exact reason sparse unbounded sets become sufficient in Theorem U, and recovers the Müntz counterexample for e.g. `Z={2^k}` and bounded `Z={1/2^k}` in the weighted class only.
3. **Proof-gap audit of earlier report Theorem AP (`PROOF SKETCH WITH GAPS`/erratum).** The displayed Blaschke sum in the proof on `H_a={Re z>a}` must be taken over `Z∩(a,infinity)`: `sum_{z in Z,z>a}(z-a)/(1+(z-a)^2)`. The total hypothesis `sum_{z in Z}1/z=infinity` does not imply this divergence for any `a>0` when `Z` accumulates only at `0` (e.g. `Z={1/k}`: `sum 1/z=sum k=infinity` but `Z∩(a,infinity)` is finite for every `a>0`). The general clause is therefore unproved by the given argument at the `0`-accumulation boundary; the statement is not refuted here for integer spectra, and the weighted bounded-mass version at `Z={1/k}` follows from `B(Z)=infinity` by a different (whole-half-plane) Montel argument.
4. **Sharpness boundaries certified.** `(U)` cannot be dropped: the earlier report exact family `E_N=4j log2`, multiplicity `8^j`, converges to `0` at every integer `m>=1` (an unbounded time set) but diverges at `t=1/2`, so `(U)` fails (`checks.log` §4, exact rational). Any *finite* `Z` remains nondetermining even for finite rational/integer spectra: exact nullspace witnesses match the finite truncations `{2,4,...,2^K}` (`K=1..4`) with positive integer-multiplicity rational spectra and differ at `t*=3` (`checks.log` §3).
5. **Actual 4D SU(2) Wilson status: `OPEN`.** No actual-Wilson convergence, divergence, or counterexample is produced. The missing Wilson input remains a proof of uniform tightness `(U)` (equivalently uniform Schatten-`p` bounds for all `p>0`) at the tuned principal box; Theorem U says that once `(U)` is available, any unbounded discrete set of certified trace limits suffices, replacing analytic/Blaschke propagation at that point.

---

## 1. Setting and exact definitions

Fix the principal-box trace framework of earlier report/048. For each cutoff `N`, let `R_N` be a positive trace-class contraction with simple top eigenvalue `1`; write its excited eigenvalues (with multiplicity) as `e^{-E_{N,j}}`, `E_{N,j} in [0,infinity)`, `j=1,...,J_N` (`J_N` finite or countably infinite, `E_{N,j}` nondecreasing and tending to infinity if infinite so that `L_N(t)<infinity` for all `t>0`). Define
\[
L_N(t):=\sum_j e^{-tE_{N,j}}=\operatorname{Tr}R_N^t-1\quad(t>0).
\]
The spectral counting measure is `mu_N=sum_j delta_{E_{N,j}}`. A sequence has **uniform exponential tightness**
\[
(U):\qquad \forall t>0\quad \sup_N L_N(t)<\infty .
\]
Equivalently `(U)` says `sup_N ||R_N||_p^p <= 1+sup_N L_N(p) < infinity` for every `p>0` (uniform Schatten-`p` bound). `(CTL)` means `L_N(t)` converges in `[0,infinity)` for every `t>0` (and every centre sector `e` in the application).

Two data classes are distinguished:
- **Counting/finite-multiplicity class (`C_m`):** excited spectra with integer multiplicities (actual positive trace-class transfer operators), as in earlier report/048 and the campaign ledger.
- **Weighted bounded-mass class (`C_w`):** `L_N(t)=sum_{j=1}^{K_N} w_{N,j}e^{-tE_{N,j}}` with real weights `w_{N,j}>=0` and `sup_N sum_j w_{N,j} <= M < infinity`; equivalently finite positive Borel measures on `[0,infinity)` with uniformly bounded total mass. This is the class in which Müntz-Szász signed-measure counterexamples can be split into positive parts.

For `Z⊂(0,infinity)`, define the **Blaschke sum**
\[
B(Z):=\sum_{z\in Z}\frac{z}{1+z^2}\in[0,\infty].
\]
If `Z` is bounded away from `0` (e.g. `Z⊂[z_0,infinity)`), `B(Z)<infinity` iff `sum_{z in Z}1/z<infinity`. If `Z` accumulates at `0`, `B(Z)` behaves as `sum z`.

**Opening/seed exploited → result → ledger change.** Seeds:
- **earlier report Theorem AP:** `(U)` + convergence of `L_N(m s_0)` for all integers `m>=1` ⇒ `(CTL)`; general clause adds any `Z` with `sum 1/z=infinity`. The proof uses bounded holomorphic functions on half-planes and Blaschke uniqueness at `z_m` (or zeros in `Sampling`). It also left sparse infinite Blaschke-convergent time sets implicit.
- **earlier report Theorem T1:** finite-rational time sets are nondetermining (PTE/Thue-Morse alternating spectra with `(U*)`); §2.1/§4.2 explicitly leaves "sparse infinite Blaschke-convergent sets" `OPEN`.
- **earlier report Theorem 2:** real-variable Müntz-Laplace propagation via `(U)+(I)`, using Müntz-Szász density iff `sum 1/lambda=infinity`.
- **earlier report Lemma 2.1 / `t_U`:** uniform Schatten-`p` bound for `p<t` + Hilbert-Schmidt convergence ⇒ `Tr R^t` convergence; `(U)` is precisely the family of all Schatten-`p` bounds.

**Exploitation result.** Positivity + integer multiplicity creates a rigidity mechanism not captured by Blaschke/Müntz: any unbounded set of time moments determines a positive counting measure with finite Laplace transform (Theorem U). In the weighted class the Blaschke/Müntz criterion is exact (Theorem W). The original seed's sufficient Blaschke condition is thus superseded for unbounded sets in `C_m`, while its general-`Z` proof needs the half-plane-local Blaschke condition corrected (Section 4). **Ledger change:** C02-L1 time-set sub-item moves from "AP Blaschke-sufficient; sparse sets OPEN" to "exact classification in `C_m` and `C_w`, proof gap identified"; actual-Wilson C02-L1 stays `OPEN`.

---

## 2. Min-energy rigidity of positive counting measures

### Lemma 1 (well-ordering and asymptotic dominance; `PROVED`)

Let `mu` be a nonzero positive purely atomic measure on `[0,infinity)` with integer weights (counting multiplicities) and finite Laplace transform
\[
\mathcal L_\mu(t):=\int_{[0,\infty)}e^{-tE}\,d\mu(E)<\infty\quad\text{for some/all }t>0.
\]

1. Every bounded interval contains finitely many atoms (counting multiplicity), so `supp(mu)` is either finite or a strictly increasing sequence `E_1<E_2<...` with `E_k -> infinity`. In particular the minimum energy `E_1` and its integer multiplicity `m_1>=1` exist; if there is a second atom, `E_2-E_1>0`.
2. As `z -> infinity` along real numbers,
   \[
   \mathcal L_\mu(z)=m_1 e^{-E_1 z}\bigl(1+o(1)\bigr).
   \]
3. If `mu,nu` are two such measures and `\mathcal L_\mu(z_k)=\mathcal L_\nu(z_k)` for an unbounded sequence `z_k -> infinity`, then `mu=nu`.

**Proof.** (1) For `R<infinity` and any `t>0`, `L_mu(t) >= e^{-tR} mu([0,R])`, hence `mu([0,R]) <= e^{tR}L_mu(t)<infinity`; integer weights make `mu([0,R])` nonnegative integer, so at most `floor(e^{tR}L_mu(t))` atoms lie in `[0,R]`. If the support is nonempty, `supp∩[0,E]` is finite for any atom `E`, hence has a minimum. Ordering distinct atoms yields either termination or escape to infinity.

(2) Let `delta:=E_2-E_1>0` when a second atom exists (otherwise the claim is exact). Write `R(z):=sum_{k>=2} m_k e^{-(E_k-E_1)z}`, so `\mathcal L_\mu(z)=e^{-E_1 z}(m_1+R(z))`. For `z>=2` and every `k>=2`, `E_k-E_1>=delta`, so
\[
m_k e^{-(E_k-E_1)z}
=m_k e^{-(E_k-E_1)z/2}e^{-(E_k-E_1)z/2}
\le e^{-\delta z/2}\,m_k e^{-(E_k-E_1)z/2}.
\]
Summing gives `R(z) <= e^{-\delta z/2} R(z/2)`. Iterating `k` times gives
\[
R(z)\le \exp\!\Bigl(-\delta z\Bigl(\frac12+\frac14+\cdots+\frac1{2^k}\Bigr)\Bigr)R(z/2^k)
=\exp\bigl(-\delta z(1-2^{-k})\bigr)R(z/2^k).
\]
Choose `k=k(z)` with `z/2^k in [1,2]` (so `2^k <= z`). Then `R(z/2^k) <= sum_{j>=2} m_j e^{-(E_j-E_1)} <= e^{E_1} \mathcal L_\mu(1) < infinity`, a constant independent of `z`, and `delta z(1-2^{-k}) >= delta(z-1) -> infinity`. Hence `R(z)->0` as `z->infinity`. ∎

(3) Let `E_1,m_1` and `E'_1,m'_1` be the minima/multiplicities of `mu,nu`. Along `z_k->infinity`, `L_mu(z_k)=L_nu(z_k)`. Dividing `m_1 e^{-E_1 z_k}(1+o(1)) = m'_1 e^{-E'_1 z_k}(1+o(1))`. If `E_1<E'_1`, the left/right ratio grows like `e^{(E'_1-E_1)z_k}->infinity`, impossible; if `E'_1<E_1`, similarly; hence `E_1=E'_1`, and then `m_1=m'_1` from the leading coefficients. Subtract `m_1 delta_{E_1}` from both measures; the remainders are positive integer atomic measures with finite Laplace transforms and still have equal Laplace transforms at all `z_k`. If one remainder is zero and the other nonzero, the nonzero one has strictly positive Laplace transform for every finite real `z`, contradicting equality at `z_k`. Otherwise repeat the same argument inductively for the next atom. Since supports are well-ordered increasing sequences, induction over the atom index exhausts both supports and gives `mu=nu`. ∎

**Remark (where integer multiplicity enters).** For weighted measures with real weights and finite total mass, support may accumulate at an interior energy `E_0>0`? No-finite total mass permits atoms accumulating at `E=0` (or at any `E_0`) with summable real weights, destroying the existence of a minimum-energy atom. This is exactly how Müntz-Szász counterexamples escape Lemma 1 in the weighted class (Theorem W below): masses accumulate near energy `0` (i.e. `r=e^{-E}` near `1`) with summable real weights; integer weights `>=1` cannot have infinite atoms in a bounded energy interval with finite Laplace transform.

---

## 3. Theorem U - Unbounded / positive-accumulation time sets determine `(CTL)` in the counting class

### Theorem U (`PROVED`)

Let `Z⊂(0,infinity)` have an accumulation point in `(0,infinity]` - equivalently, either `Z` is unbounded, or `Z` has a finite positive accumulation point. Let `{E_{N,j}}` be any family of finite-multiplicity nonnegative spectra satisfying `(U)`. If `L_N(z)` converges in `R` for every `z in Z`, then `L_N(t)` converges in `[0,infinity)` for every `t>0` (`(CTL)`). Moreover the limit `L_infinity(t)` is the Laplace transform of a positive, locally finite, integer-multiplicity atomic measure on `[0,infinity)` with finite Laplace transform for all `t>0`.

#### Proof, case A: finite positive accumulation point `z_*>0`

For any target `t>0`, choose `a>0` with `a<min(t,z_*)`. For `z` in the half-plane `Re z>a`, define `F_N(z):=sum_j e^{-zE_{N,j}}`. Since `E_{N,j}>=0`, `|F_N(z)|<=sum_j e^{-(Re z)E_{N,j}}=L_N(Re z)<=L_N(a)<=A_a` for all `Re z>a` (monotonicity in the real part), with `A_a:=sup_N L_N(a)<infinity` by `(U)`. Thus `{F_N}` is a uniformly bounded holomorphic family on `H_a={Re z>a}`. By Montel, every subsequence has a locally uniformly convergent subsubsequence. If `F,G` are two locally uniform limits, `D=F-G` is bounded holomorphic on `H_a` and vanishes at every `z in Z∩(a,infinity)`. Because `z_*>a`, `Z∩(a,infinity)` has infinitely many points in a compact subset of `H_a` accumulating at `z_*`; hence its Blaschke sum in `H_a` diverges (infinitely many zeros at bounded distance from `a` with positive `Re(z-a)` give terms bounded below, so the sum is `infinity`). Blaschke uniqueness for bounded holomorphic functions on a half-plane forces `D≡0`. Therefore `F_N` converges locally uniformly on `H_a`, in particular on real `t>a`. Since `t>0` was arbitrary and `z_*>0`, choosing `a<min(t,z_*)` gives convergence at every `t>0`. ∎(case A)

#### Proof, case B: `Z` unbounded

Subsequential extraction: Take any subsequence `N_k`. On a compact interval `[a,b]⊂(0,infinity)`, `(U)` gives a uniform derivative bound. For `t>=a` and `a_0:=a/2`, writing `t=a_0+s` with `s>=a/2`,
\[
|L_N'(t)|\le \sum_j E_{N,j}e^{-tE_{N,j}}
=e^{-a_0 t}\sum_j E_{N,j}e^{-sE_{N,j}}
\le e^{-a_0 a}\frac{1}{e(s-s_1)}L_N(s_1)
\]
for any `0<s_1<s` (using `\sup_{E>=0} E e^{-(s-s_1)E}=1/(e(s-s_1))`); choosing `s_1=a/4` gives `s-s_1>=a/2` and a bound proportional to `A_{a/4}`. Hence `{L_{N_k}}` is uniformly bounded and equicontinuous on each `[a,b]`; by Arzelà-Ascoli and a diagonal over rational times and compacts `[1/m,m]`, every subsequence has a further subsequence `N_{k_r}` such that `L_{N_{k_r}}(t)` converges for every `t>0`.

Identify the limit as a measure: For such a subsequence, let `mu_r:=sum_j delta_{E_{N_{k_r},j}}`. For every `R>0` and fixed `t>0`, `mu_r([0,R]) <= e^{tR}L_{N_{k_r}}(t) <= e^{tR}A_t`, uniformly in `r`. By diagonal compactness on `[0,R]`, pass to a further subsequence (still indexed by `N_k`) with `mu_r -> mu` vaguely on `[0,infinity)`, where `mu([0,R])<infinity` for each `R`. Because each `mu_r` is integer atomic and `mu_r([0,R])<=K_R:=floor(e^{tR}A_t)<infinity`, at most `K_R` atoms lie in `[0,R]`; extracting convergent atom positions on each `[0,R]` (diagonal `R=1,2,...`) shows `mu` is positive, purely atomic with **integer multiplicities** on `[0,infinity)`, and finite Laplace transform for all `t>0` (proved next).

For fixed `t>0`, choose `t_1 in (0,t)` and `A:=A_{t_1}<infinity`. For `E>R`, `e^{-tE}<=e^{-(t-t_1)R}e^{-t_1E}`, so the tail satisfies
\[
\int_{E>R}e^{-tE}\,d\mu_r(E)\le A\,e^{-(t-t_1)R}\qquad(\forall r).
\]
On `[0,R]`, `E mapsto e^{-tE}` is continuous and bounded; vague convergence gives `\int_{[0,R]}e^{-tE}d\mu_r -> \int_{[0,R]}e^{-tE}d\mu`. Letting `R->infinity` along continuity points yields `\int e^{-tE}d\mu <infinity` and `L_{N_{k_r}}(t) -> \mathcal L_\mu(t)`. Thus every `t`-convergent subsequence limit of `L_N` is the Laplace transform of an integer counting measure with finite Laplace transform for all `t>0`.

Now suppose `L_N(t_0)` does not converge for some `t_0>0`. Since `(U)` bounds it, there are two subsequences with distinct limits at `t_0`. Extract from each a further subsequence converging for all `t>0` and yielding counting measures `mu,nu`. Then `\mathcal L_\mu(z)=lim L_N(z)=\mathcal L_\nu(z)` for every `z in Z`, and `Z` is unbounded. By Lemma 1(3), `mu=nu`, so `\mathcal L_\mu(t_0)=\mathcal L_\nu(t_0)`, contradicting distinct limits. Therefore `L_N(t_0)` converges; `t_0>0` arbitrary gives `(CTL)`. ∎

### Corollary U1 (answers earlier report `OPEN` for unbounded sparse sets; `PROVED`)

In the finite-multiplicity trace class, under `(U)`, convergence of `L_N(z)` at every point of any unbounded `Z⊂(0,infinity)` forces full `(CTL)`, even if `sum_{z in Z}1/z<infinity` (finite Blaschke sum). Examples:
- `Z={2^k:k>=1}`: `sum 1/z = sum 2^{-k}=1<infinity`, `B(Z)=sum 2^k/(1+4^k)≈0.883093<infinity`; still determines `(CTL)`.
- `Z={k^2:k>=1}`: `sum 1/z=pi^2/6<infinity`; still determines `(CTL)`.
- Any increasing integer sequence, any arithmetic progression, any positive-accumulation set: determines `(CTL)`.

Thus the sparse-infinite-Blaschke-convergent sets left `OPEN` in earlier report §2.1 are **not** counterexamples in the actual counting class when unbounded: they are sufficient. (The bounded accumulation-at-`0` subcase is separated below.)

### Corollary U2 (sharpness of `(U)`; `COUNTEREXAMPLE` abstract, exact rational)

`(U)` cannot be dropped from Theorem U. The earlier report exact rational family `E_N=4j log2` with multiplicity `M_N=8^j` (`N=4j`) has
\[
L_N(m)=2^{(3-4m)j}\to0\quad(m=1,2,3,...),
\]
so it converges at the unbounded set `Z=ℕ` (all positive integers), and `X_N(1)=log(1+2^{-j})<c` for all `j>=13`; but
\[
L_N(1/2)=2^j\to\infty,\qquad \sup_N L_N(1/2)=\infty,
\]
so `(U)` fails and `(CTL)` fails. Exact rational verification is in `checks.log` §4 (for `j=1..24`, `m=1..6`, `j=13..24`). This shows the tightness hypothesis in Theorem U and in earlier report Theorem AP is load-bearing.

### Corollary U3 (any finite time set is nondetermining; exact finite-truncation witnesses; `COUNTEREXAMPLE` finite rational/integer spectra)

For every finite `K`, there exist two distinct finite positive rational spectra with **integer multiplicities** whose Laplace transforms agree at all `z∈{2,4,8,...,2^K}` and differ at `t*=3`. We construct them by exact rational nullspace on nodes `r_i=i/Q` (`r_i=e^{-E_i}`): rows `(r_i^{2^k})_{i}` are rational, nullvectors are scaled to integer multiplicities and split into positive/negative parts. Verified exact `Fraction` witnesses (`checks.log` §3):
- `K=1, Q=5`: 4 nodes, nullspace dim 3, 1 positive atom vs 1 negative atom, max coefficient 4, difference at `3` nonzero.
- `K=2, Q=7`: 6 nodes, nullspace dim 4, 2 vs 1 atoms, max coefficient 15.
- `K=3, Q=9`: 8 nodes, nullspace dim 5, 2 vs 2 atoms, max coefficient 116.
- `K=4, Q=11`: 10 nodes, nullspace dim 6, 3 vs 2 atoms, max coefficient 1,747,050.
All `K` moment equalities and the `t*=3` difference are exact rational identities; the pair also differs at `2^{K+1}` in each witness. As `K` grows the witness pairs must change: Theorem U forbids a single sequence converging on the unbounded set `{2^k}` from retaining a `t*=3` discrepancy while satisfying `(U)`.

---

## 4. Theorem W - Exact Blaschke/Müntz criterion in the weighted bounded-mass class

### Theorem W (`PROVED` for sufficiency; `COUNTEREXAMPLE` weighted positive class for necessity)

Let `Z⊂(0,infinity)` and let `(C_w)` be weighted finite positive spectra with uniformly bounded total mass `sup_N sum_j w_{N,j}<=M<infinity`. Then:

1. **Determination iff `B(Z)=infinity`.** If `B(Z)=infinity`, then any `(C_w)` sequence for which `L_N(z)` converges for every `z∈Z` converges for every `t>0`; if `B(Z)<infinity`, there exist two distinct finite positive weighted measures `mu_+,mu_-` (real weights) with finite Laplace transforms, identical on all `z∈Z`, and different at some `t*>0`. Alternating `mu_+,mu_-` gives a `(C_w)` sequence satisfying `(U)` and converging on `Z` but failing `(CTL)` at `t*`.

2. **Proof of sufficiency.** For `(C_w)`, `|F_N(z)|=|sum_j w_{N,j}e^{-zE_{N,j}}|<=sum_j w_{N,j}<=M` for all `Re z>0` (also on `Re z>=0`). `F_N` is uniformly bounded holomorphic on the right half-plane `H_0={Re z>0}`. Any two subsequential locally uniform limits differ by a bounded holomorphic function `D` vanishing on `Z`. The Blaschke condition for bounded holomorphic functions on `H_0` is exactly `sum_{z∈Z} Re z/(1+|z|^2)=sum z/(1+z^2)=B(Z)`. If `B(Z)=infinity`, Blaschke uniqueness forces `D≡0`; Montel + diagonal gives convergence at every real `t>0`. (If `Z` has a finite positive accumulation point, `B(Z)=infinity` automatically; if `Z` is unbounded and bounded away from `0`, `B(Z)=infinity` iff `sum 1/z=infinity`, recovering earlier report AP's Blaschke clause; if `Z` is bounded accumulating at `0`, `B(Z)` finite can occur, e.g. `Z={1/2^k}`.)

3. **Proof of necessity when `B(Z)<infinity`.** Then `Z` is closed discrete in `(0,infinity)` and countable (since only finitely many `z` exceed any threshold `1/n`). Put `r=e^{-E}∈(0,1]`; the test functions are `r^z`. The Müntz-Szász theorem on `C[0,1]` says that the linear span of `{r^z:z∈Z}` is not dense in `C[0,1]` when
   \[
   \sum_{z\in Z}\frac{z}{1+z^2}<\infty
   \]
   (writing exponents `lambda_n=z_n`: the Müntz condition is `sum lambda_n/(1+lambda_n^2)=infinity` for density; this is identical to the Blaschke sum). By Hahn-Banach/Riesz there exists a nonzero finite signed Borel measure `sigma` on `[0,1]` with `∫_0^1 r^z dσ(r)=0` for all `z∈Z`. Let `mu_+:=sigma^+`, `mu_-:=sigma^-` be its positive/negative parts (`sigma=mu_+-mu_-`, `sigma≠0`). Both are nonzero finite positive measures, hence their Laplace transforms `L_{±}(t)=∫r^t dσ^{±}(r)` are finite for all `t>0` (bounded by total mass) and agree at every `z∈Z` because `L_+(z)-L_-(z)=∫r^z dσ=0`. They cannot agree at every `t>0`: if `∫r^t dσ=0` for all real `t>0`, then taking `t=1,2,...` all moments of `σ` vanish; polynomials are dense in `C[0,1]`, so `σ=0`, contradiction. Pick `t*>0` with `L_+(t*)≠L_-(t*)`. Alternating the finite weighted spectra `mu_+,mu_-` gives `(U)` and bounded total mass, convergence on all `Z`, and failure at `t*`. ∎

### Corollary report (contrast with Theorem U; `PROVED`)

For `Z={2^k}`, `B(Z)≈0.883093<infinity`, so in the weighted class there are two finite weighted measures matching all moments `z=2^k` and differing elsewhere (Müntz); in the counting class Theorem U says no `(U)` sequence can do this. The distinction is exactly the real-weight accumulation at `E=0` allowed in `C_w` and forbidden to a finite-Laplace-transform integer counting measure (Lemma 1(1)). This also explains why the finite truncation integer witnesses of Corollary U3 cannot be stabilized as `K->infinity`: stabilization would produce a Lemma 1 contradiction.

### Corollary report (bounded accumulation at `0`: `Z={1/2^k}` and `{1/k}`)

- `Z={1/2^k}`: `sum z=1<infinity`, `B(Z)=sum 2^{-k}/(1+4^{-k})=sum 2^k/(1+4^k)≈0.883093<1`. Weighted counterexample exists by Theorem W(3). In the counting class, `Z` is bounded with only accumulation at `0`; Theorem U does not apply, and the status is **`OPEN`** (a counting-measure Müntz annihilator with integer weights and finite Laplace transform would settle it; not constructed).
- `Z={1/k}`: `sum z=sum 1/k=infinity`, `B(Z)=sum k/(k^2+1)=infinity`. Weighted bounded-mass determination holds by Theorem W(1) (whole-half-plane Blaschke/Montel, different from earlier report's half-plane proof). Counting class: `B(Z)=infinity` but the earlier report proof gap remains; status `OPEN` for unbounded-mass counting spectra. Exact `check` of finiteness of `Z∩(a,infinity)` for all `a>0` is in `checks.log` §2.

---

## 5. Line-locked proof-gap audit of earlier report Theorem AP and earlier report T1

### 5.1 earlier report Theorem AP general-`Z` clause (`PROOF SKETCH WITH GAPS` erratum)

earlier report Theorem AP statement (file `the working archive report/REPORT.md`, §C4, lines 104-114): after proving the integer-time case `Z={m s_0}`, it says: "More generally, any set `Z⊂(0,infinity)` with `sum_{z∈Z}1/z=infinity` in place of `{m s_0}` gives the same conclusion." The proof fixes `a>0` and `a<t`, defines `F_N(z)=sum e^{-zE}` on `H_a={Re z>a}`, and requires zeros `z_m=m s_0` with `z_m>a`; for general `Z` it writes the Blaschke sum condition as `sum_{z∈Z}1/z=infinity`. The actual Blaschke sum for zeros of a bounded holomorphic function on `H_a` is
\[
\sum_{z\in Z\cap(a,\infty)}\frac{\operatorname{Re}(z-a)}{1+|z-a|^2}
=\sum_{z\in Z\cap(a,\infty)}\frac{z-a}{1+(z-a)^2}.
\]
- If `Z` is unbounded or has a positive accumulation point, this local sum is `infinity` for suitable `a` (for positive accumulation, zeros in a compact subset of `H_a`; for unbounded, local sum diverges if `sum 1/z` diverges on `Z∩(a,infinity)`, though that latter condition is not necessary by Theorem U). So the proof is valid in those cases for the Blaschke route.
- For `Z` accumulating only at `0`, e.g. `Z={1/k}`, `sum_{z∈Z}1/z=sum k=infinity`, but for every `a>0` the set `Z∩(a,infinity)` is **finite** (only `k<1/a`). Hence the local Blaschke sum is finite; the displayed Montel-Blaschke proof provides no determination for any `t>0`. The general clause is therefore not proved by the given argument; a corrected statement must either (i) assume the local Blaschke condition `sum_{Z∩(a,infinity)}(z-a)/(1+(z-a)^2)=infinity` for suitable `a<t`, or (ii) restrict `Z` to unbounded/positive-accumulation sets (covered by Theorem U) or whole-half-plane bounded-mass weighted data (`B(Z)=infinity`, Theorem W).
- **Scope of erratum:** this is a proof-gap erratum, **not** a counterexample to the integer-spectrum statement for `Z={1/k}`; the integer counting class at `Z={1/k}` remains `OPEN` here. For `Z={1/2^k}`, `B(Z)<infinity` and weighted counterexamples exist by Theorem W, but integer counting realization remains `OPEN`.

**Finite atomic realization for `(C_w)`.** Once `mu_+,mu_-` are finite positive Borel measures on `(0,1]` (ignoring any atom at `r=0`, which contributes `0` to every `t>0` moment), choose for each `j` finite atomic positive measures `mu_{+,j},mu_{-,j}` on `(0,1]` with at most `j` atoms and total masses `<= mu_+([0,1]), mu_-([0,1])` such that `L_{mu_{\\pm,j}}(t)->L_{mu_\\pm}(t)` for every `t>0` (quantize `r` on grids of mesh `1/j`). Alternating `mu_{+,j}` at even `N` and `mu_{-,j}` at odd `N` gives a finite-weighted `(C_w)` sequence with `(U)`, convergence at every `z in Z`, and failure at `t*`.

### 5.2 earlier report Theorem T1 / §2.1 sparse-infinite-set `OPEN`

earlier report §2.1 states: "Sparse infinite Blaschke-convergent sets are left `OPEN`." "Sparse" here means closed discrete `Z` with `sum 1/z<infinity` (so unbounded and/or accumulating at `0`). Our resolution:
- If `Z` is **unbounded** (all closed discrete sets with accumulation at infinity, including `{2^k}`, `{k^2}`, any iteration of `2^k`), then by Theorem U it **suffices** under `(U)` in the counting class. The `OPEN` question is answered positively for this branch.
- If `Z` is bounded with only accumulation at `0` (e.g. `{1/2^k}`), Theorem U does not apply; weighted counterexamples exist (Theorem W), while the counting-class status remains `OPEN`.
- If `Z` has a finite positive accumulation point, earlier report's Blaschke sufficiency already applied; Theorem U gives an independent sequential-compactness proof.

### 5.3 Other inherited claims checked

- earlier report Lemma 2.1 (HS convergence + uniform Schatten-`p` for `p<t` => `Tr R_K^t` convergence) is consistent; `(U)` is exactly `sup_N ||R_N||_p^p<infinity` for every `p>0`. No conflict with Theorem U: our counterexample family in the weighted class fails the integer-spectrum/minimum-energy structure, not Schatten bounds; in the counting class `(U)` is assumed and used precisely for extraction.
- earlier report T1 finite-time sharpness for rational sets (`PTE(4,3)`, Thue-Morse) is exact; our `checks.log` §1 reproduces `PTE` equalities `L(1)=2`, `L(2)=18/13`, `L(3)=14/13`, difference `720/28561` at `4`, and the large-`z` dominance sign from max `r=12/13` vs `11/13`.
- earlier report sharp AP family exact rational check reproduced (`checks.log` §4); our Theorem U shows why `(U)` is indispensable, consistent with earlier report §4D.

---

## 6. Certified checks (`checks.py` → `checks.log`)

Run `python3 checks.py` in `the working archive report/` (pure stdlib `fractions`, `math`, `decimal`; deterministic; reads no files). Summary: **239 PASS / 0 FAIL**. Sections:
- §0 inherited constants/inequalities: `c=1/8192`, `2c=1/4096`, `log2>2/3>c`, `delta-c≈7.4506e-9`, `(32/63)^8/64<c`, `2/137>c`, `C_*D_*=3416/3425`.
- §1 min-energy dominance: `PTE(4,3)` equal moments at `1,2,3`, difference `720/28561` at `4`, sign of moments at `z=8,16,32,64` follows maximum `r` (`12/13` vs `11/13`); same-leading-energy pair with second atoms `1/4` vs `1/3` dominated by `1/3` at large `z`, with difference below leading term.
- §2 time-set arithmetic: exact `sum_{k>=1}2^{-k}=1` (`N=40` partial `<1`, remainder `2^{-40}`); `B({2^k})≈0.883093<1`; `sum 1/k^2≈1.6449<2`; harmonic/B sums divergence; `Z={1/k}` has exactly `int(1/a)-1` elements `>a` for `a=1/2,1/4,1/10` (finite), yet `sum 1/z` diverges; `sum 2^{-k}=1` and `B({1/2^k})<1`.
- §3 finite rational/integer sharpness witnesses for `{2,4,...,2^K}`, `K=1..4`: exact `Fraction` nullspace, scaled integer atoms; all moments zero exactly and `t*=3` differences nonzero; table of sizes/max coefficients as in Corollary U3.
- §4 earlier report sharp family: exact rational `L_N(m)=2^{(3-4m)j}` for `j=1..19,m=1..5`; `L_N(1/2)=2^j`; `2^{-j}<=c` for `j>=13`; `log(1+x)<x`.
- §5 uniform-tightness sanity: for `L_N(t)=sum_{k=1}^N e^{-kt}` verify uniform limit `1/(e^t-1)`, derivative bound `<=A/(e(t-a))`, tail bound `<=e^{-(t-a)R}A`, and convergence at `Z={2,4,8,16}` (illustrating Theorem U family).
- §6 weighted contrast sanity: `(1/4)^2 != 1/8` (single counting atom cannot match fractional weight at two times).

---

## 7. Ledger status change and scope statement

| Item | Before earlier report | After earlier report | Label | Evidence |
|---|---|---|---|---|
| C02-L1 (time-set/tightness route to `(CTL)_s`) | Blaschke divergence sufficient (earlier report AP); sparse infinite Blaschke-convergent sets `OPEN` (earlier report) | Theorem U: any unbounded `Z` or positive-accumulation `Z` + `(U)` ⇒ full `(CTL)` in finite-multiplicity class; weighted class iff `B(Z)=infinity`; earlier report general-`Z` proof gap identified; actual-Wilson `(CTL)_s` remains `OPEN` | `PROVED` analysis / `COUNTEREXAMPLE` weighted class / proof-gap erratum | §§2-5; `checks.log` 239 PASS |
| C02-L4 (`(ALIM-mod-C)+(SCH_p)` route) | `(SCH_p)` for each `p<t` + HS ⇒ trace convergence (earlier report Lemma 2.1) | Cross-link: `(U)` ⇔ uniform Schatten-`p` bounds for all `p>0`; once `(U)` holds, any unbounded discrete time set suffices; missing actual-Wilson input is `(U)` (or analytic kernel + Schatten input) | `PROVED` dictionary / actual-Wilson `OPEN` | §1, §3, §7 |
| C02-L5 floor lane | assigned to Chief/E1/X3 | no claim/overlap from earlier report | - | lane board |

**Actual-Wilson scope:** `(B_tun)` (C01/C02-L6), Smith `E`, `(H2)`, and mass gap require actual Wilson input not provided here. Theorem U is an abstract principal-box trace theorem; it does not prove actual 4D SU(2) Wilson `(U)`, `(CTL)_s`, `(P)`, `(FV-LIM)`, or `(RG-LIM)`, and it is not a counterexample to any of them. The weighted counterexamples of Theorem W are outside the finite-multiplicity trace-class class and are not 2D/4D gauge models; they serve to locate the exact role of integer multiplicity and Blaschke/Müntz hypotheses.

**Consumer bridge:** If a future actual-Wilson computation certifies trace limits at an unbounded set of times (e.g. integer times, or `{2^k}`) together with uniform tightness `(U)`, Theorem U upgrades these to full `(CTL)_s` without requiring Blaschke divergence. Conversely, finite-grid/Blaschke-sparse time certificates at finite `Z` cannot replace `(U)` or analytic input (Corollary U3 and Corollary U2). No change to any mass-gap route/II constant `c`, `delta`, `a_*`, `2/137`, `C_*D_*`.

---

## 8. Credits and reproducibility

- Seed credits: earlier report (Theorem AP, consumer package, exact AP family), earlier report (T1 finite-time sharpness, T2-T5, `D_4`/consumer context), earlier report (Thm 2 Müntz-Laplace propagation, prime all-ray obstruction, exact 2D benchmarks), earlier report (Lemma 2.1, `t_U`/Schatten ceiling), earlier report/046 (floor/`(CTL)⇔(U)+(V)`), earlier report/018 (sharp-tail context). All are internal reports; no external data copied; Müntz-Szász and Blaschke uniqueness are classical quoted theorems with standard statements.
- Files: `the working archive report/CLAIM.md`; `the working archive report/REPORT.md`; `the working archive report/checks.py`; `the working archive report/checks.log` (239 PASS / 0 FAIL).
- Reproduce: `cd the working archive report && python3 checks.py` (or redirect to `checks.log`).
- Public submission: via `the release process/submit_public.py --wave report --slot earlier report --title ... --summary ... --theme principal --src the working archive report/REPORT.md --dest research/PRINCIPAL_BOX_TIME_SET_DETERMINATION.md`.
- Labels final: Theorem U, Lemma 1, Corollary U1, Theorem W(1),(2), Corollary earlier working reports weighted part = `PROVED`; Theorem W(3), Corollary U2, Corollary U3 = `COUNTEREXAMPLE` (abstract weighted/finite-rational classes, not actual Wilson); earlier report general-`Z` clause = proof-gap erratum (`PROOF SKETCH WITH GAPS`); actual 4D SU(2) Wilson principal-box limits = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
