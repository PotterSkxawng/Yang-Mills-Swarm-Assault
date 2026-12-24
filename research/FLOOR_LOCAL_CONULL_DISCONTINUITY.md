# Floor-local rational/irrational discontinuity is conull, and variable-block eventual exactness

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact arithmetic; errata + repair): for fixed `L >= 2`, `theta = {N_0 s}`, an eventually exact fixed-`L` ray (`T_{L^{k+1} N_0} = L T_{L^k N_0}` for all `k >= K_0`) exists iff the reduced denominator of `theta` is `L`-smooth (all prime factors divide `L`), not necessarily a power of `L`. The printed "power of `L`" statement is false at composite `L`; witness `L=6, s=1/2, N_0=1` (denominator `2`, not a power of `6`, exact for all `k >= 1`).
  2. `PROVED` (exact arithmetic): for an arbitrary block sequence `N_{k+1} = L_k N_k` with integers `L_k >= 2`, eventual exactness (all steps `k >= K` exact for some `K`) holds iff `N_K s` is an integer for some `K`, equivalently the reduced denominator of `N_0 s` divides `P_K = N_K/N_0` for some `K`. For fixed repeated `L` this recovers the `L`-smooth criterion; for free block factors eventual exactness is possible iff `s` is rational. For irrational `s`, no block sequence can be eventually exact.
  3. `COUNTEREXAMPLE` (abstract positive trace-class diagonal family; floor-local; not actual 4D Wilson): there is a single floor-local family with simple top eigenvalue `1` and uniform tightness such that `lim_N L_N^{(r)}(t) = 0` for every rational `r` and every `t > 0`, while `limsup_N L_N^{(s)}(t) = exp(-t) > 0` for Lebesgue-almost-every irrational `s` and every `t > 0`. Thus rational-scale convergence to a constant (continuous) limit plus uniform tightness plus floor-locality does not control irrational scales; the discontinuity set has full Lebesgue measure. Uniform scale equicontinuity therefore fails at almost every irrational scale.
- **Scope:** exact floor arithmetic valid for all models; abstract diagonal positive trace-class transfer spectra (not actual 4D SU(2) Wilson). No actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, or mass-gap claim is made; those remain `OPEN`.
- **Constants:** `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `delta = e^c - 1` enclosed by exact rationals `(1/8192, 1/8191) = (1.220703125e-4, 1.2208521548040532e-4)`; `log 2 > c`. Counterexample with `g(N) = floor(sqrt(N))`: forbidden-cell measure `|B_N| <= g(N)/N <= 1/sqrt(N)`; exact scan at `N <= 1600` gives `max_{N>=100} |B_N| = 0.1`, `g(1600)=40`; `exp(-t) = 0.606531, 0.367879, 0.135335` at `t = 0.5, 1, 2`.
- **Artifacts:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library; deterministic; reads no files). `checks.log` final line: `SUMMARY: PASS=84413 FAIL=0`.
- **One-line public summary:** A corrected and extended classification of eventually exact variable-block floor rays, plus a single floor-local uniformly tight positive trace-class family whose rational-scale limit is `0` but whose limsup equals `exp(-t)` on a conull set of irrational scales.
- **Opening exploited -> result -> ledger status change:** prior-wave floor-compatible ray/eventual criterion and single-irrational floor-local counterexample -> composite-`L` errata and variable-block eventual exactness theorem, plus a conull-irrational floor-local counterexample -> the floor-compatible principal-sequence and rational/irrational floor-correction-continuity lane is repaired and its counterexample is sharpened from one irrational scale to full Lebesgue measure; actual-Wilson floor smoothing remains `OPEN`.

---

## 0. Verdict at a glance

For `s > 0` and integer `N >= 1`, put
\[
T_N(s) := \lfloor N s \rfloor, \qquad \theta_N(s) := \{N s\} = N s - T_N(s) \in [0,1), \qquad s_N := \frac{T_N(s)}{N}.
\tag{0.1}
\]
A straight block step `N -> L N` (`L >= 2`) is exact on the floor box iff `T_{L N} = L T_N`, equivalently `{N s} < 1/L`.

1. **Fixed-`L` eventual exactness (`PROVED`, Section 1).** Along `N_k = L^k N_0`, all steps `k >= K_0` are exact iff the reduced denominator of `theta = {N_0 s}` is `L`-smooth. The earlier printed claim "reduced denominator is a power of `L`" is false for composite `L`; all earlier exact tests used prime `L in {2,3,5}`, which masked the distinction. Witness: `L=6, s=1/2, N_0=1`: `T_1=0`, `T_6=3` (step 0 fails), `T_{36}=18=6 T_6`, and all later steps are exact; the denominator `2` is `6`-smooth but not a power of `6`.
2. **Variable-block eventual exactness (`PROVED`, Section 2).** For arbitrary integers `L_k >= 2` and `N_{k+1} = L_k N_k`, there exists `K` such that every step `k >= K` is exact iff `N_K s` is an integer for some `K`. In particular, allowing general block factors makes eventual exactness equivalent to rationality of `s` (choose one block factor to clear the denominator); for irrational `s` no prescribed or adaptive block sequence is eventually exact. This sharpens both the fixed-`L` criterion and the boundary between finite exact windows and infinite/eventual exact chains.
3. **Conull floor-local discontinuity (`COUNTEREXAMPLE`, abstract; Section 3).** Using the first `g(N) = floor(sqrt(N))` rationals in a fixed enumeration to forbid `g(N)` cells of the `N`-grid, define a two-level diagonal positive trace-class transfer family `R_N^{(s)} = diag(1, exp(-E_N^{(s)}))` with `E_N^{(s)} in {1, 1+log N}`. It is floor-local and obeys `0 < L_N^{(s)}(t) <= exp(-t)` uniformly. Yet:
   - for every rational `s`, `L_N^{(s)}(t) = N^{-t} exp(-t) -> 0` for all `t > 0`;
   - for Lebesgue-almost-every irrational `s in [0,1)`, `limsup_{N->infty} L_N^{(s)}(t) = exp(-t) > 0` for all `t > 0`.
   Hence no rational-to-irrational floor-correction continuity holds from rational convergence and uniform tightness alone without uniform scale equicontinuity; the failure set has full Lebesgue measure, not just one constructed irrational point.
4. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** None of the counterexamples is an actual Wilson transfer family; no Wilson-specific uniform floor-smoothing bound is proved.

---

## 1. Fixed-`L` eventual exactness: corrected `L`-smooth criterion

### 1.1 Setup and phase dynamics

Fix `s > 0`, `N_0 >= 1`, integer `L >= 2`, and `N_k := L^k N_0`. Let
\[
\theta := \{N_0 s\} \in [0,1), \qquad x_k := \{L^k \theta\} \in [0,1).
\tag{1.1}
\]
Since `N_k s = L^k T_{N_0} + L^k theta`, one has `T_{N_k} = L^k T_{N_0} + floor(L^k theta)` and `theta_{N_k} = x_k`. The step `N_k -> N_{k+1} = L N_k` is exact iff
\[
T_{L N_k} = L T_{N_k} \iff \lfloor L x_k \rfloor = 0 \iff x_k < \frac{1}{L},
\tag{1.2}
\]
and when (1.2) holds, `x_{k+1} = L x_k` with no wrap.

### 1.2 Corrected criterion (`PROVED`)

**Proposition 1.1.** There exists `K_0 >= 0` with `T_{L^{k+1} N_0} = L T_{L^k N_0}` for all `k >= K_0` iff `theta` is rational and the reduced denominator `d` of `theta` is `L`-smooth, i.e. every prime factor of `d` divides `L`. In that case one may take `K_0` to be the least `j >= 0` with `L^j theta in Z`.

*Proof.* If `d` is `L`-smooth, choose `K_0` with `d | L^{K_0}`; then `L^{K_0} theta in Z`, so `x_k = 0` for all `k >= K_0`, and every step `k >= K_0` satisfies `0 < 1/L` and is exact. Conversely, suppose all steps `k >= K_0` are exact. If `x_{K_0} > 0`, then by induction using (1.2) with no wrap, `x_k = L^{k-K_0} x_{K_0}` for all `k >= K_0`; since `L >= 2`, eventually `x_k >= 1`, contradicting `x_k in [0,1)`. Hence `x_{K_0}=0`, so `L^{K_0} theta in Z` and the reduced denominator `d` divides `L^{K_0}`; every prime factor of `d` divides `L`. The least such `K_0` has `x_{K_0-1} = r/L` with `1 <= r <= L-1` when `K_0 >= 1`, so step `K_0-1` fails; this also proves minimality. QED.

**Erratum and witness (`PROVED` / exact counterexample to the printed claim).** The statement "reduced denominator is a power of `L`" is false when `L` is composite. Take `L = 6`, `s = 1/2`, `N_0 = 1`. Then `theta = 1/2`, reduced denominator `d = 2`, which is `6`-smooth (`2 | 6`) but not a power of `6`. Exact values:
\[
T_1=0,\quad T_6=3,\quad T_{36}=18,\quad T_{216}=108,\quad T_{1296}=648,\quad T_{7776}=3888.
\tag{1.3}
\]
Step `k=0` fails (`T_6=3 != 6 T_1=0`), and for every `k >= 1`, `T_{6^{k+1}} = 6 T_{6^k}`. Thus eventual exactness holds with `K_0=1` despite the denominator not being a power of `6`. The earlier exact checks used `L in {2,3,5}` (all prime), where `L`-smooth coincides with a power of `L`, so the error was invisible there. Composite-`L` nonpower smooth denominators `(L,d) in {(6,2),(6,3),(6,4),(6,9),(10,2),(10,4),(10,5),(12,2),(12,3),(12,4),(12,6),(12,8)}` are all verified in `checks.py`.

The exact existence statement in the prior-wave computation note (reduced denominator `L`-smooth) is correct; the present section supplies a standalone proof, the corrected statement, and the composite-`L` witness. An earlier independent erratum already flagged the `L=6` witness; this report confirms it by direct exact computation and removes the residual ambiguity in the earlier adversarial note.

---

## 2. Variable-block eventual exactness (`PROVED`)

### 2.1 General theorem

**Theorem 2.1.** Let `s > 0`, `N_0 >= 1`, and let `(L_k)_{k>=0}` be any sequence of integers `L_k >= 2`. Put `N_{k+1} := L_k N_k`. Then the following are equivalent:
1. There exists `K >= 0` such that `T_{N_{k+1}} = L_k T_{N_k}` for all `k >= K`.
2. There exists `K >= 0` such that `N_K s` is an integer.
3. Writing `theta = {N_0 s}` with reduced denominator `d` (and `d=1` if `theta=0`), there exists `K >= 0` such that `d | P_K`, where `P_K := N_K/N_0 = prod_{j=0}^{K-1} L_j` (and `P_0=1`).

*Proof.* Let `x_k := {N_k s}`. Step `k` is exact iff `x_k < 1/L_k`, and then `x_{k+1}=L_k x_k` without wrap. `(1) => (2)`: assume all steps `k >= K` are exact. If `x_K > 0`, induction gives `x_k = (prod_{j=K}^{k-1} L_j) x_K >= 2^{k-K} x_K` for all `k >= K`, which exceeds `1` once `k-K > log_2(1/x_K)`, contradicting `x_k in [0,1)`. Hence `x_K=0`, i.e. `N_K s in Z`. `(2) => (1)`: if `N_K s in Z`, then `x_k = { (N_k/N_K) N_K s } = 0` for all `k >= K`; every step `k >= K` satisfies `0 < 1/L_k` and is exact. `(2) <=> (3)`: `N_K s = N_0 P_K s in Z` iff `d | P_K`, because `N_0 s = integer + theta` and `theta` has reduced denominator `d`. QED.

For constant `L_k = L`, condition (3) says `d | L^K` for some `K`, i.e. `d` is `L`-smooth, recovering Proposition 1.1. For variable `L_k`, a phase `x_K` that is nonzero can never be maintained forever: every exact step multiplies it by at least `2`, so it must reach `1`. This proves that no non-integral fractional phase can be rescued by choosing block factors adaptively, even though the factor may be selected arbitrarily large once.

### 2.2 Sharp boundary corollaries

**Corollary 2.2 (rational/irrational dichotomy for free block factors).**
1. If `s = p/q` is rational (lowest terms) and `N_0 >= 1`, choose an integer `L >= 2` divisible by `q/gcd(q,N_0)` (or any `L >= 2` if `q | N_0`). Then the constant-block ray `N_k = L^k N_0` is eventually exact from `K = 1` (or `K = 0` if `q | N_0`). Thus for every rational `s` there exists a floor-compatible eventually exact ray with free block factor; equivalently, allowing general block factors makes eventual exactness possible iff `s` is rational.
2. If `s` is irrational, then `N_K s` is irrational for every integer `N_K >= 1`, so neither (2) nor (1) of Theorem 2.1 can hold. No prescribed or adaptively chosen sequence of integer block factors `L_k >= 2` yields eventual exactness; exact chains remain finite for every base and every block sequence.
3. Requiring exactness from the very start (`K=0`) is strictly stronger: it holds iff `N_0 s in Z` (for any `L_k >= 2`), since `x_0=0` is necessary by the same growth argument. This recovers the earlier infinite exact-chain criterion and separates "infinite exact chain from the base" from "eventually exact chain after one or more incompatible steps".

**Sharp example (exact check).** `s = 1/6`, `N_0 = 1`, block sequence `L_k = 2,3,2,3,...`. Then `N = 1,2,6,12,36,...`, phases `x = 1/6, 1/3, 0, 0, 0,...`, and exactness flags are `[True, False, True, True, True, ...]`: step `0` (`1 -> 2`) is exact because `T_2 = 0 = 2 T_1`; step `1` (`2 -> 6`) fails because `T_6 = 1 != 3 T_2 = 0`; every step from `K=2` onward is exact because `N_2 s = 1 in Z`. Fixed-`L=2` from the same base would never be eventually exact since denominator `3` is not `2`-smooth; the block factor `3` clears the denominator at `N_2 = 6`. This is precisely the boundary phenomenon excluded by the fixed-`L` criterion.

**Checks.** `checks.py` S2 verifies Theorem 2.1 on `480` cases (8 block sequences, `12` rational scales, `5` bases; `416` eventually exact cases), with exact integer/Fraction arithmetic, checks the first zero phase and the preceding failure, and logs the `s=1/6` example.

---

## 3. Conull floor-local counterexample (`COUNTEREXAMPLE`, abstract)

### 3.1 Definition

Enumerate the rationals in `[0,1)` by increasing denominator (reduced fractions), starting with `0/1`:
\[
r_1 = 0/1,\quad r_2 = 1/2,\quad r_3 = 1/3,\quad r_4 = 2/3,\quad r_5 = 1/4,\quad r_6 = 3/4,\quad \dots
\tag{3.1}
\]
Let `g(N) := floor(sqrt(N))`, and let `F_N := {r_1, ..., r_{g(N)}}`. For each `N >= 1` and `m in {0,...,N-1}`, let
\[
I_{N,m} := [m/N, (m+1)/N) \subset [0,1), \qquad
B_N := \bigcup_{r \in F_N} I_{N,\lfloor N r \rfloor}.
\tag{3.2}
\]
Thus `B_N` is the union of the `N`-grid cells containing the first `g(N)` rationals; the number of cells is at most `g(N)`, so
\[
|B_N| \le \frac{g(N)}{N} \le \frac{1}{\sqrt{N}} \longrightarrow 0.
\tag{3.3}
\]
For `s in [0,1)` define
\[
E_N^{(s)} :=
\begin{cases}
1, & s \notin B_N,\\
1 + \log N, & s \in B_N,
\end{cases}
\qquad
R_N^{(s)} := \operatorname{diag}(1, e^{-E_N^{(s)}}),
\qquad
L_N^{(s)}(t) := e^{-t E_N^{(s)}} = \exp(-t E_N^{(s)}).
\tag{3.4}
\]
For general `s > 0`, apply (3.4) to `s mod 1` (equivalently, use `T_N(s) mod N`). Since `B_N` is a union of `N`-grid cells, the construction depends on `s` only through `T_N(s) mod N`; in particular it is floor-local.

### 3.2 Properties (`PROVED`)

**Proposition 3.1.** The family (3.4) has the following properties for every `t > 0`.
1. **Positive trace-class diagonal transfer family:** `R_N^{(s)}` is a positive self-adjoint trace-class operator with simple top eigenvalue `1` and one excited level `E_N^{(s)} >= 1`; it is floor-local.
2. **Uniform tightness `(U)`:**
   \[
   0 < L_N^{(s)}(t) \le e^{-t} \qquad \text{for all } N, s, t > 0.
   \tag{3.5}
   \]
3. **Rational-scale convergence to `0`:** for every rational `s` and every `t > 0`,
   \[
   \lim_{N \to \infty} L_N^{(s)}(t) = 0.
   \tag{3.6}
   \]
4. **Conull irrational limsup:** for Lebesgue-almost-every `s in [0,1)` and every `t > 0`,
   \[
   \limsup_{N \to \infty} L_N^{(s)}(t) = e^{-t}.
   \tag{3.7}
   \]
   In particular, for almost every irrational `s`, `L_N^{(s)}(t)` never converges to `0`; it either oscillates with subsequential values `e^{-t}` and `0`, or it eventually equals the bad/good phase in such a way that its limsup is `e^{-t} != 0`.

*Proof.* (1)-(2) are immediate from `E_N^{(s)} >= 1` and the trace-class diagonal structure `Tr R_N = 1 + exp(-E_N) < infinity`.

(3) Let `s = r_j` be the `j`-th rational in the enumeration (3.1). For every `N >= j^2`, `g(N) = floor(sqrt(N)) >= j`, so `r_j in F_N`; by definition `r_j in I_{N,floor(N r_j)} subset B_N`. Hence for all `N >= j^2`, `E_N^{(r_j)} = 1 + log N`, so
\[
L_N^{(r_j)}(t) = \exp(-t(1+\log N)) = N^{-t} e^{-t} \longrightarrow 0.
\tag{3.8}
\]

(4) Let `S := liminf_{N -> infinity} B_N = union_{M >= 1} intersection_{N >= M} B_N`. For fixed `M` and any `N >= M`,
\[
\mu\Bigl(\bigcap_{N \ge M} B_N\Bigr) \le |B_N| \le \frac{1}{\sqrt{N}}.
\tag{3.9}
\]
Letting `N -> infinity` gives `mu(intersection_{N>=M} B_N) = 0`; a countable union of null sets is null, so `mu(S)=0`. Therefore for Lebesgue-a.e. `s in [0,1)` there holds `s not in S`, i.e. for every `M` there exists `N >= M` with `s notin B_N`. Equivalently, the set of `N` with `s notin B_N` is infinite. For such `N`, `E_N^{(s)}=1` and `L_N^{(s)}(t)=e^{-t}`. Since `L_N^{(s)}(t) <= e^{-t}` for all `N`, it follows that `limsup_N L_N^{(s)}(t) = e^{-t}`. Almost every `s` is irrational because the rationals are countable. QED.

### 3.3 Consequences and scope

**Corollary 3.2 (no rational-only floor-correction propagation).** For the family (3.4), the rational-scale limit function is the constant `0`, which is continuous (indeed real-analytic) on `(0,1)`, and the family is uniformly tight and floor-local, yet on a set of irrational `s` of full Lebesgue measure the limsup of `L_N^{(s)}(t)` is `e^{-t} > 0` for every `t > 0`. Therefore:
- convergence at all rational scales plus uniform tightness plus floor-locality does not imply convergence at irrational scales, even when the rational limit extends to a constant continuous function;
- the failure set of rational/irrational floor-correction continuity is not a single constructed point: it has full measure;
- by the prior-wave scale-equicontinuity propagation theorem, uniform scale equicontinuity must fail at every irrational `s` where the limsup is `e^{-t}` (a full-measure set).

**Relation to earlier counterexamples.** A prior-wave analytic-in-`s` family (with energies `1 + sin^2(pi N s)`) satisfies ray convergence for every scale but is not floor-local; a prior-wave floor-local family fails at a single constructed irrational `alpha = sqrt(2) - 1` via cells selected around `alpha`. The family (3.4) is floor-local and produces nonvanishing limsup on a conull set of irrational scales from a single deterministic rational enumeration, showing that the rational/irrational discontinuity is generic in Lebesgue measure, not an artifact of targeting one point.

**Scope guardrail.** This is an abstract positive trace-class diagonal family, not an actual 4D SU(2) Wilson transfer operator. It refutes only abstract/floor-local propagation principles; it does not disprove actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, or floor smoothing, and provides no Wilson-specific uniform derivative or Schatten bound. Those remain `OPEN`.

---

## 4. Reproducible checks

All assertions and witness computations are implemented in `checks.py` (pure Python 3 standard library: `math`, `fractions`; deterministic; reads no files; no randomness). Run from the report directory:

```
python3 checks.py > checks.log
```

`checks.log` final line is `SUMMARY: PASS=84413 FAIL=0`. Sections:
- **S0:** inherited constants: `c=1/8192=2^{-13}`, exact rational interval `delta in (1/8192, 1/8191)`, `log 2 > c`.
- **S1:** fixed-`L` `L`-smooth criterion over `L=2..12` (composite and prime), `N_0<=10`, rational denominators `q<=12` (`1831` smooth and `3339` non-smooth cases); the `L=6, s=1/2, N_0=1` nonpower witness; 12 composite-`L` nonpower smooth denominators.
- **S2:** variable-block Theorem 2.1 over `480` exact cases (8 block sequences, 12 rational scales, 5 bases; `416` eventually exact); the `s=1/6` boundary example; rational clearing and `sqrt(2)-1` phase checks.
- **S3:** conull counterexample census for `N <= 1600` (`g(N)=floor sqrt(N)`, `g(1600)=40`), forbidden-cell count/distinctness and measure bound `|B_N| <= g(N)/N`, rational exclusion from `N >= j^2` for the first 20 rationals, exact integer-floor samples on `sqrt(2)-1`, `sqrt(3)-1`, `(sqrt(5)-1)/2` (many good and bad cells; `good=1593..1596` out of 1599 sampled levels), and good/bad trace identities at `t=0.5,1,2`.
- **S4:** rational-scale high-cell limit checks and sample irrational limsup reaching `exp(-t)` at `t=0.5,1,2`.

All transcendental evaluations (exponentials and logs in the trace identities) are labeled numerical checks; the cell combinatorics, floor arithmetic, and phase classifications use exact integers and `Fraction`. No external data or unlicensed material is used; the floor-box setup and the earlier single-point counterexample are credited to prior-wave records.

---

## 5. Ledger movement, consumers, and remaining open items

| Item | Before | After | Evidence | Scope |
|---|---|---|---|---|
| Fixed-`L` eventual exactness | printed as "power of `L`"; prime-`L` tests | `PROVED` corrected criterion: reduced denominator `L`-smooth; composite-`L` witness `L=6, s=1/2, N_0=1`; `1831+3339` exact cases | Section 1; S1 | exact floor arithmetic, all models |
| Variable-block eventual exactness | only finite chains classified | `PROVED` Theorem 2.1: eventual exact iff `N_K s in Z` for some `K` iff reduced denominator divides some prefix product; free block factors make eventual exactness equivalent to `s` rational; irrational never | Section 2; S2 | exact floor arithmetic, all models |
| Rational/irrational floor-correction discontinuity | single-alpha floor-local counterexample; analytic non-floor-local family | `COUNTEREXAMPLE` (abstract): one floor-local uniformly tight positive trace-class family with rational limit `0` and `limsup = exp(-t)` on a conull set of irrational `s`; continuity of rational limit insufficient; scale equicontinuity fails on a conull set | Section 3; S3-S4 | abstract positive trace-class; not Wilson |
| Actual-Wilson floor smoothing / `(CTL)_s` etc. | `OPEN` | `OPEN` (unchanged) | throughout | actual 4D SU(2) Wilson |

**Consumers.** (i) Exact block-spin/RG work: fixed-`L` eventual exactness must use the `L`-smooth criterion, not power-of-`L`; a single variable block factor can clear any rational denominator, so claims that "rational `s` has no eventually exact ray" are false when block factors vary, but exactness from the base and all-K cumulative compatibility still require `N_0 s in Z`. (ii) Floor-smoothing/`(CTL)` arguments: rational-scale convergence plus uniform tightness plus floor-locality is far from sufficient for irrational scales; the obstruction is full-measure, so any propagation argument must exhibit genuine uniform scale equicontinuity (or an equivalent uniform derivative/Schatten bound) at the irrational scale. (iii) Scope: none of these results closes an actual-Wilson input.

**Remaining OPEN.** Actual 4D SU(2) Wilson principal-floor `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and mass gap; Wilson-specific uniform floor smoothing/derivative or Schatten bounds; whether any floor-local family can converge at every rational and differ at every irrational simultaneously (full-measure failure is proved here, universal pointwise failure is left open); and whether actual Wilson energies at fixed `N` have any monotonicity/regularity in the box parameter strong enough to rule out the abstract cell oscillation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
