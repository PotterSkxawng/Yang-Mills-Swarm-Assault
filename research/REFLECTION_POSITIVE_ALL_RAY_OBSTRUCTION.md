# Reflection-positive realization of the all-ray obstruction for principal-box limits

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | **Lemma 1 (`PROVED`, finite exact algebra):** every finite positive spectrum `1 = lambda_1 > lambda_2 >= ... >= lambda_d >= 0` with `S := sum_{k>=2} lambda_k < 1` is the spectrum of a real symmetric **PSD**, **entrywise strictly positive** `d x d` matrix `T = (1/d) J + sum_{k=2}^d lambda_k u_k u_k^T` in the Walsh-Hadamard basis, with simple top eigenvalue `1`. **Lemma 2 (`PROVED`):** every such `T` is positivity improving and is the transfer matrix of a reflection-positive finite 1D nearest-neighbour chain (explicit quadratic-form proof). **Theorem 3 (`PROVED` / `COUNTEREXAMPLE`, model class):** explicit rational prime/composite families of such reflection-positive, positivity-improving, uniformly gapped transfer matrices satisfy all-ray common-limit convergence, uniform exponential tightness `(U)`, uniform Schatten-`p` bounds for every `p>0` (`t_U=0`), yet full `(CTL)_s` fails for every `t>0` and `(P)_s` fails. |
| **Scope** | Finite-dimensional 1D classical / abstract positive transfer matrices. **Not actual 4D SU(2) Wilson theory.** No actual-Wilson theorem or counterexample is claimed; actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E` remain `OPEN`. |
| **Constants** | Spectral sum `S_N <= 3/4`; uniform spectral gap `1 - lambda_max >= 1/2` (energy gap `>= log 2`); uniform trace `<= 7/4`; 2x2 family trace `<= 3/2`; rational limits `2^{-t}` on primes, `4^{-t}` on composites and along every geometric ray; `(U)` bound `L_N(t) <= 2^{-t}(1 + 1/(3^t - 1))`. |
| **Files** | `REPORT.md` (this note), `checks.py`, `checks.log` (`SUMMARY PASS=13919 FAIL=0`), `CLAIM.md`. |
| **One-line public summary** | Any finite positive spectrum with spectral sum below one is realized by a strictly positive PSD reflection-positive transfer matrix, and this shows the all-ray principal-box obstruction survives positivity improving, reflection positivity and uniform spectral gaps. |
| **Opening exploited** | The prime/all-ray common-limit obstruction with `(U)` (abstract spectral family), the all-`L` straight-path `(RG-LIM)` ray equivalence, and the finite-time/tightness ceilings: the open question was whether such abstract obstructions survive in genuinely positive, reflection-positive, uniformly gapped transfer matrices with uniform trace/Schatten bounds. |
| **Ledger item moved** | `C02-L1` obstruction side sharpened in the physically admissible class; supports `C02-L3` (all-ray `(RG-LIM)` cannot be upgraded to full `(CTL)` even with reflection-positive positivity-improving uniformly gapped matrices and uniform Schatten bounds). Actual-Wilson `C02-L1` remains `OPEN`. |

---

## 0. Verdict at a glance

1. **Walsh-Hadamard positive-PSD realization (`PROVED`).** We construct explicit rational, symmetric, PSD, entrywise strictly positive finite matrices with any prescribed finite positive spectrum `{1, lambda_2, ..., lambda_d}` provided the excited spectral sum `S = sum_{k>=2} lambda_k < 1` (pad by zero eigenvalues to a power-of-two dimension). The construction is an exact finite identity, independent of any limiting or numerical procedure.
2. **Reflection positivity and positivity improving (`PROVED`).** Strict positive entries give positivity improving and a simple Perron eigenvalue `1`. PSD gives reflection positivity of the associated finite 1D nearest-neighbour chain at every bond via the exact quadratic form `f^T T f`.
3. **Rational prime/composite 2x2 counterexample (`COUNTEREXAMPLE`, model class).** Taking `mu_N = 1/2` on primes and `1/4` on composites gives a **two-dimensional** family of reflection-positive, positivity-improving matrices with simple top eigenvalue `1`, uniform gap `>= 1/2`, uniform trace `<= 3/2`, and excited trace `L_N(t) = mu_N^t`. Along every geometric ray `{L^K N_0}` one eventually has `mu_N = 1/4`, so every ray has the same limit `4^{-t}` for every `t>0`; `(U)` and uniform Schatten bounds hold; yet `L_N(t)` tends to `4^{-t}` on composites and `2^{-t}` on primes, so full `(CTL)_s` fails at every `t>0`, and `(P)_s` fails (the ordered first excited energy alternates between `log 2` and `log 4`).
4. **Growing escaping-tower reflection-positive realization (`PROVED` / `COUNTEREXAMPLE`, model class).** Adding `N` tower eigenvalues `N^{-1}3^{-j}` (`j=1,...,N`) and padding to `d_N = 2^{ceil(log2(N+2))}` yields an explicit finite-dimensional reflection-positive family with `S_N <= 1/2 + 1/(2N) <= 3/4`, trace `<= 7/4`, uniform gap `>= 1/2`, exact excited trace `L_N(t) = mu_N^t + N^{-t} sum_{j=1}^N 3^{-jt}`, uniform `(U)`/Schatten bounds for all `p>0`, identical all-ray common limit `4^{-t}`, and failure of both `(CTL)` and `(P)` (tower escape plus prime/composite oscillation).
5. **Consequence (`PROVED` no-go in the RP class).** Reflection positivity, positivity improving, uniform spectral gap, uniform trace/Schatten bounds and all-ray `(RG-LIM)` convergence with a common limit do **not** imply full `(CTL)_s` or `(P)_s`. Some non-ray uniformity or an analytic/time-set input remains indispensable; the abstract obstruction is not an artifact of non-positive kernels. Actual 4D SU(2) Wilson status is unchanged: `OPEN`.

---

## 1. Setting and inherited facts

Fix a positive trace-class transfer operator `R_N` with simple top eigenvalue `1` and excited eigenvalues `r_{N,j} in (0,1]`. Its excited trace is
\[
L_N(t) := \operatorname{Tr} R_N^t - 1 = \sum_{j\ge 1} r_{N,j}^t,\qquad t>0,
\]
and energies are `E_{N,j} = -log r_{N,j} >= 0`. The relevant principal-box quantifiers are:
- **`(CTL)`**: for every `t>0`, `L_N(t)` converges in `[0, infinity)` as `N -> infinity` (with sector/scale labels when present).
- **`(U)` / `(U*)`**: `sup_N L_N(t) < infinity` for every `t>0`.
- **`(P)`**: ordered levels `E_{N,j}` converge to finite limits for every fixed `j`; failure includes escape `E_{N,j} -> infinity`.
- **All-ray `(RG-LIM)`**: for every integer `L>=2` and base `N_0>=1`, the sequence `N_K = L^K N_0` has convergent traces at every `t>0`; by the all-`L` straight-path block-spin theorem this is `(CTL)` restricted to geometric rays.

The seed prime-indicator theorem produces a common all-ray limit plus `(U)` but fails full `(CTL)` using an abstract spectral family (not a positive-entry/PSD matrix). The question addressed here is whether the obstruction survives in the **physically admissible structural class** of strictly positive, reflection-positive, positivity-improving, uniformly gapped finite transfer matrices with uniform trace and uniform Schatten-`p` bounds for all `p>0`.

**Seed convention note (self-contained).** With the standard primality indicator `a_N = 1` on primes and `0` otherwise, the seed formula `E_{N,1} = 1 + a_N` makes composites have `E=1` and gives common ray limit `e^{-t}`; the seed statement's stated `e^{-2t}` common ray limit is obtained by `E_{N,1} = 2 - a_N` (equivalently `1` on primes and `2` on composites). Our constructions below define their own spectra explicitly and verify the limits independently, so no seed convention is used silently.

---

## 2. Walsh-Hadamard positive-PSD realization lemma

### Lemma 1 (`PROVED`, finite exact algebra)

Let `d = 2^m >= 2` and let `lambda_2 >= ... >= lambda_d >= 0` with `S := sum_{k=2}^d lambda_k < 1` (zeros allowed). For `k, i in {0,...,d-1}`, let `s_k(i) = (-1)^{popcount(k AND i)}` be the Walsh sign vectors and `u_k = s_k / sqrt(d)` the orthonormal Walsh-Hadamard basis, with `u_1 = (1,...,1)/sqrt(d)`. Define
\[
T := u_1 u_1^T + \sum_{k=2}^{d} \lambda_k u_k u_k^T
   = \frac{1}{d} J + \frac{1}{d}\sum_{k=2}^{d} \lambda_k s_k s_k^T .
\]
Then:

1. `T` is real symmetric, `T_{ij} = (1/d)\bigl(1 + \sum_{k=2}^d \lambda_k s_k(i)s_k(j)\bigr)`, hence
   \[
   T_{ij} \ge \frac{1-S}{d} > 0 \qquad \forall i,j,
   \]
   so `T` is entrywise strictly positive.
2. `T` is positive semidefinite with eigenvalues `1, lambda_2, ..., lambda_d`; `T u_1 = u_1`, `T u_k = lambda_k u_k`, `lambda_1 = 1` is simple because `lambda_k <= S < 1`, `Tr T = 1+S`, and the spectral gap is `1 - max_{k>=2} lambda_k`.
3. For every `p>0`, `Tr T^p = 1 + sum_{k=2}^d lambda_k^p`.

**Proof.** Walsh orthogonality gives `sum_i s_k(i)s_l(i) = d delta_{kl}` and `s_k(i) in {+1,-1}`, hence `J = s_1 s_1^T`, `s_1 s_1^T u_k = 0` for `k>=2`, and `(s_k s_k^T/d) u_l = delta_{kl} u_k`. Therefore `T u_1 = u_1` and `T u_k = lambda_k u_k`. PSD follows from the displayed sum of rank-one PSD terms with nonnegative coefficients. Entry lower bound follows from `|s_k(i)s_k(j)| = 1`:
`T_{ij} >= (1 - sum_{k>=2} lambda_k)/d = (1-S)/d > 0`. The remaining identities are immediate. `square`

**Padding.** Given `m` excited levels `lambda_2 >= ... >= lambda_{m+1} >= 0` with sum `S<1`, choose `d = 2^{ceil(log2(m+1))}` and append `d-1-m` zeros to obtain a `d x d` matrix. Zero eigenvalues are allowed and entries remain strictly positive because only the sum of nonzero `lambda_k` enters the lower bound.

**Sharpness of `S<1`.** For `d=2`, `T = [[(1+lambda)/2,(1-lambda)/2],[(1-lambda)/2,(1+lambda)/2]]`: `lambda=1` makes the off-diagonal entries zero (not strictly positive), and `lambda>1` makes them negative. The threshold `S=1` cannot be crossed inside this positive-basis construction.

### Lemma 2 (`PROVED`, positivity improving and reflection positivity)

Let `T` be a finite symmetric PSD matrix with all entries strictly positive and top eigenvalue `1`.

1. **Positivity improving.** Every entry of `T^m` is strictly positive for every `m>=1`; in particular `T` has a simple Perron eigenvalue `1` with strictly positive eigenvector, and for every nonzero nonnegative vector `v`, `Tv` is strictly positive.
2. **Reflection positivity.** Consider the finite 1D nearest-neighbour chain with spins `sigma_1,...,sigma_{2n}` taking values in `{1,...,d}`, free boundary, and weight `w(sigma) = prod_{i=1}^{2n-1} T_{sigma_i,sigma_{i+1}}`. Reflect about the central bond `(n,n+1)` by `(theta F)(sigma_1,...,sigma_n) = F(sigma_{n+1},...,sigma_{2n})` for functions `F` on the right half. Then for every `F`,
   \[
   \langle \theta F, F\rangle_w := \frac{1}{Z}\sum_\sigma w(\sigma) F(\sigma_{n+1},...,\sigma_{2n}) F(\sigma_n,...,\sigma_1) \ge 0.
   \]

**Proof.** Part 1 is immediate from `T_{ij}>0` and Perron-Frobenius (or direct matrix multiplication). For part 2, group configurations by the two spins `x = sigma_n` (left boundary) and `y = sigma_{n+1}` (right boundary); summing over the interior spins of each half-chain produces the same function `f(x)` of the boundary spin on both sides because the two half-chain kernels are identical and `T` is symmetric. Thus the numerator equals
\[
\sum_{x,y} f(x)\, T_{xy}\, f(y) = f^T T f \ge 0,
\]
using PSD of `T`. For `n=2` this is explicitly `Q(F) = f^T T f` with `f(b) = sum_a T_{ab} F(b,a)`; for higher `n` the same boundary reduction applies recursively. `square`

### Corollary (universality of the RP realization)

Every finite positive spectral family with top eigenvalue `1` and excited spectral sum `<1` at each index is unitarily/spectrally realized by an entrywise strictly positive PSD reflection-positive transfer matrix. Consequently any finite-spectrum abstract obstruction whose per-index excited eigenvalues sum below one automatically survives the requirements of positivity improving and reflection positivity.

---

## 3. Reflection-positive all-ray counterexamples

### 3.1 Rational two-dimensional family (`COUNTEREXAMPLE`, model class)

For integers `N>=2`, define
\[
\mu_N := \begin{cases} 1/2, & N \text{ prime},\\ 1/4, & N \text{ composite},\end{cases}
\qquad
T_N := \frac12 \begin{pmatrix} 1+\mu_N & 1-\mu_N\\ 1-\mu_N & 1+\mu_N \end{pmatrix}
= \frac{1}{2}J + \mu_N u_2 u_2^T,
\]
with `u_2 = (1,-1)/sqrt(2)`. By Lemma 1-2 (or direct computation):

- `T_N` is symmetric PSD, all entries in `{1/4, 3/8, 5/8}` are strictly positive, eigenvalues are `1` and `mu_N in {1/2,1/4}`, the top eigenvalue `1` is simple, and the uniform spectral gap is `1 - mu_N >= 1/2`.
- `T_N` is positivity improving and reflection positive for every `N`; `Tr T_N = 1 + mu_N <= 3/2`.
- Excited trace: `L_N(t) = mu_N^t` for every `t>0`; `Tr T_N^p = 1 + mu_N^p` gives uniform Schatten-`p` bounds for every `p>0` (`t_U=0`).
- **Uniform `(U)`**: `sup_N L_N(t) = 2^{-t} < infinity` for every `t>0`.
- **Prime/composite subsequences**: on primes `L_N(t) -> 2^{-t}`; on composites `L_N(t) -> 4^{-t}`. These are distinct for every `t>0`, so `(CTL)` fails at every `t>0`; `(P)` fails because the ordered first excited energy oscillates between `log 2` and `log 4` (no escape is needed).
- **All geometric rays**: for every `L>=2` and `N_0>=1`, `N_K = L^K N_0` is composite for all sufficiently large `K` (if `N_0=1`, `L^K` is composite for all `K>=2`; if `N_0>=2`, `N_K` factors nontrivially for every `K>=1`). Hence for every `t>0`,
  \[
  \lim_{K\to\infty} L_{L^K N_0}(t) = 4^{-t},
  \]
  the same limit for all `L, N_0`. Thus all-ray `(RG-LIM)` traces converge to a common limit at every `t>0` with uniform `(U)` and uniform Schatten bounds, yet full `(CTL)`/`(P)` fail.

This is already a complete counterexample in **dimension two**, with uniform gap, uniform trace and strict positivity.

### 3.2 Rational growing tower realization (`PROVED` / `COUNTEREXAMPLE`, model class)

To realize simultaneously the escaping-tower behavior of the seed abstract family in the RP class, define for `N>=2` the excited eigenvalues
\[
\mu_N \quad(\text{as above}),\qquad \nu_{N,j} := \frac{1}{N\,3^j},\quad j=1,\dots,N,
\]
so there are `N+1` excited levels. Their sum satisfies
\[
S_N = \mu_N + \frac{1}{N}\sum_{j=1}^{N} 3^{-j}
\le \frac12 + \frac{1}{N}\cdot\frac12 = \frac12 + \frac{1}{2N} \le \frac34 < 1 .
\]
Pad to `d_N = 2^{ceil(log2(N+2))}` eigenvalues (with zero eigenvalues) and build `T_N` by Lemma 1 using the `d_N`-point Walsh basis. Then:

- Every `T_N` is real symmetric PSD, entrywise strictly positive (entries `>= (1-S_N)/d_N >= 1/(4d_N) > 0`), hence positivity improving and reflection positive by Lemma 2, with simple top eigenvalue `1`.
- Uniform bounds: `Tr T_N = 1+S_N <= 7/4`; `lambda_max(excited) <= 1/2`, so gap `>= 1/2`; exact excited trace
  \[
  L_N(t) = \mu_N^t + \frac{1}{N^t}\sum_{j=1}^{N} 3^{-jt}
  \le 2^{-t} + \frac{1}{2^t(3^t-1)} \qquad (t>0),
  \]
  using `N>=2` and `sum_{j>=1} 3^{-jt} = 1/(3^t-1)`. Hence `(U)` holds for every `t>0`; `Tr T_N^p = 1+L_N(p)` gives uniform Schatten-`p` bounds for every `p>0` (`t_U=0`).
- Along `N -> infinity`: the tower term is at most `N^{-t}/(3^t-1) -> 0` for every fixed `t>0`. Thus `L_N(t) -> 2^{-t}` on primes and `L_N(t) -> 4^{-t}` on composites. Full `(CTL)` fails at every `t>0`; `(P)` fails: the ordered first excited level alternates between `log 2` and `log 4`, and every tower level `-log nu_{N,j} = log N + j log 3` escapes to infinity for fixed `j` as `N -> infinity`.
- Along every geometric ray `{L^K N_0}`, eventually `N_K` is composite, the tower term vanishes as `K -> infinity`, and `L_{N_K}(t) -> 4^{-t}` for every `t>0`, the same limit for every `(L,N_0)`.

**Exponential analogue.** Replacing `mu_N` by `e^{-1}` on primes and `e^{-2}` on composites, and the tower by `N^{-1} e^{-j log 3} = N^{-1}3^{-j}` (`j=1,...,N`), gives the exact seed limits `e^{-t}` on primes and `e^{-2t}` on composites/rays, with spectral sum `S_N <= e^{-1} + 1/(2N) <= e^{-1}+1/4 < 1` and tower energies `log N + j log 3`; the same lemmas apply.

### 3.3 Theorem 3 (Reflection-positive all-ray obstruction; `PROVED` in model class)

There exists a sequence of finite-dimensional real symmetric PSD transfer matrices `T_N` with:
1. strictly positive entries (positivity improving) and reflection positivity of the associated finite 1D chain at every bond;
2. simple top eigenvalue `1` with uniform spectral gap `>= 1/2` and uniform trace `Tr T_N <= 7/4`;
3. uniform exponential tightness `sup_N L_N(t) < infinity` for every `t>0`, and uniform Schatten-`p` bounds for every `p>0` (`t_U=0`);
4. for every `L>=2`, `N_0>=1` and every `t>0`, `L_{L^K N_0}(t) -> 4^{-t}` as `K -> infinity`;
5. nevertheless full `(CTL)` fails for every `t>0` (subsequential limits `2^{-t}` on primes and `4^{-t}` on composites) and `(P)` fails.

**Consequence.** None of the conditions "reflection positive", "positivity improving", "uniform spectral gap", "uniform trace", "uniform Schatten-`p` for all `p>0`", "`(U)`", or "all-ray `(RG-LIM)` converges with a common limit" can, alone or together, upgrade to full `(CTL)` or `(P)`. Any actual-Wilson proof must additionally control non-geometric-ray cutoffs (or all sufficiently rich time sets / a uniform analytic compactness input). The obstruction is intrinsic to the quantifiers, not an artifact of abstract non-positive spectra.

---

## 4. Relation to seeds, errata, and ledger scope

- **Prime all-ray obstruction seed:** strengthened from abstract spectra to the reflection-positive positivity-improving finite-dimensional class with uniform gap/trace/Schatten bounds. The seed's convention swap (`E=1+1_{N prime}` vs its stated `e^{-2t}` common limit) is avoided by our self-contained construction; the exponential analogue `E=1` on primes, `2` on composites realizes the seed's stated limits.
- **All-`L` block-spin theorem:** the example is consistent with the exact all-ray `(RG-LIM)` equivalence and shows that even its all-ray hypothesis is far from full `(CTL)` in the RP class; the prime indicator mechanism now has an explicit positive-kernel realization.
- **Tightness/Gödel-type bounds:** our family has uniform `(U)` at all `t>0`, uniform Schatten-`p` for every `p>0`, and `t_U=0`, yet fails `(CTL)`. This is consistent with the sharp finite-time/Blaschke phenomena: uniform tightness and all-ray convergence do not control non-ray/primitive subsequences.
- **Scope guard:** none of the matrices above is a 4D SU(2) Wilson transfer matrix or a 4D lattice-gauge counterexample. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)` and Smith `E` remain `OPEN`. The result is a model-class no-go for a proof route and a structural realization theorem, not a Clay/actual-Wilson claim.

---

## 5. Certified checks and reproducibility

From this directory:
```sh
python3 checks.py > checks.log
```
`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact `fractions.Fraction` arithmetic. `checks.log` records **`SUMMARY PASS=13919 FAIL=0`**.

Coverage:
- **Section 0:** Walsh orthogonality for `d=2,4,8,16`; exact PSD/eigenpair/trace/gap/entry-lower-bound checks for Walsh-realized spectra; positivity threshold sharpness at `S=1` and `S>1`; padded-zero realization.
- **Section 1:** exact 2x2 rational prime/composite family for `N=2..1000`: strict positivity, PSD, eigenvalues `{1,mu_N}`, uniform gap, trace, `(U)`, distinct prime/composite limits at `t=1,2,3`, eventual compositeness for all `L=2..12`, `N_0=1..60` on geometric rays.
- **Section 2:** growing tower family: exact spectral sum bounds `S_N <= 3/4 < 1`, exact Walsh eigenpairs/positivity/trace/PSD for `N=2..16`, closed-form `L_N(t)` and tower-tail bounds, uniform `L(1)`, `L(2)` bounds, geometric-ray eventual compositeness and approach to `4^{-t}`.
- **Section 3:** exact reflection-positivity quadratic forms `Q = B^T T B` and exact PSD tests for `2x2` and `4x4` matrices, including mutation controls (indefinite and non-symmetric matrices rejected).
- **Section 4:** uniform Schatten-`p` bounds for `p=1,2,3,4`, `t_U=0` evidence, large-`N` prime/composite separation witnesses, and PSD mutation controls.

All constants and inequalities used in the proofs above are independently checked in the log; no numerical approximation is used in any theorem statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
