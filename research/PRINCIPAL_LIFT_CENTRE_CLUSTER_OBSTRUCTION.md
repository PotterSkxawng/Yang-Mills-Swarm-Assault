# Principal-stratum lift, centre-stratum cluster obstruction, and the exact oscillation `3*pi^4` of the lift-derived heat coefficient

**Date:** 2026-12-24

**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns the reduced constant-holonomy / adjoint one-loop model on `SU(2)^3/SO(3)_Ad` or its flat-chart Lie-algebra lift space. **Actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, the mass gap and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants (toron / principal-box effective-potential campaign).
- **Opening exploited:** the accepted flat-chart lift-fiber theorem (`A_i = (theta_i+2 pi k_i)n_i`, unbounded curvature, heat coefficient `a_2 = -(16/3)W(A)`, zero-momentum fiber operator `L_0(A)`) whose scope note left open whether an Ad-invariant determinant on the holonomy quotient exists; the centre action `T_i(v_i)=(r_i-pi)n_i` and bounded centre-invariant compact lift `W_c` (`0<=W_c<=3`, smooth, degree-4 agreement with `W`); the exact `cW` oscillation budget `osc(cW)=3 pi^4 |c|`; and the exact `k=0` fiber spectra `pi^2 diag(1,2,1)` and `pi^2 diag(25,26,1)`.
- **Claims and labels:**
  1. **`PROVED` - principal-lift uniqueness and global-lift obstruction.** On the dense open stratum `M°={(g_1,g_2,g_3) in M : g_i != -I for all i}` of `M=SU(2)^3/SO(3)_Ad`, the principal-branch logarithm `A^0(g_i)=theta_i n_i`, `0<=theta_i<pi`, `g_i=exp(A^0_i)=cos theta_i I + i sin theta_i (n_i·sigma)`, is the unique continuous (hence unique smooth) SO(3)-equivariant section of `exp` over `SU(2)\{-I}`. There is **no continuous global lift assignment** `A:M->(su(2))^3` with `exp(A_i)=g_i`: along the closed loop `g_1(t)=exp(i t sigma_3)`, `t in [0,2 pi]`, every continuous lift is `A_1(t)=(t+2 pi m)e_3` with constant `m in Z`, forcing `A_1(2 pi)=A_1(0)+2 pi e_3 != A_1(0)`.
  2. **`PROVED` - exact centre-stratum cluster sets of the lift-derived heat coefficient.** Define `W_*(g)=sum_{i<j}|A^0_i x A^0_j|^2` on `M°` (so the lift-derived heat coefficient is `a_2^*=-(16/3)W_*`). `W_*` is smooth and SO(3)-invariant on `M°`, but fails to extend continuously at every point of the `-I` strata except the three points with exactly one `-I` and two `+I`, where the continuous limit is `0`. Exact cluster sets:
     - one central factor `(-I, g_2, g_3)`, with fixed noncentral `g_j=exp(A_j)`, `|A_j|=theta_j in (0,pi)` and axis angle `alpha`: `W_*` cluster set `= c + [lambda_-(M), lambda_+(M)]`, `c=theta_2^2 theta_3^2 sin^2 alpha`, `M=pi^2[theta_2^2(I-n_2 n_2^T)+theta_3^2(I-n_3 n_3^T)]`. Explicit exact example `theta_2=theta_3=pi/2`, `n_2 perpendicular n_3`: cluster set `[5 pi^4/16, 9 pi^4/16]` (`approx [30.44, 54.79]`), with the two values attained at `n=e_1` and `n=e_3`.
     - two central factors `(-I,-I,g_3)`, `|A_3|=theta_3 in [0,pi)`: cluster set `[0, pi^4+2 pi^2 theta_3^2]`; at `theta_3=pi/2` this is `[0, 3 pi^4/2]`.
     - all-central `(-I,-I,-I)`: cluster set `[0, 3 pi^4]` (`approx [0, 292.23]`), min `0` at parallel axes and max `3 pi^4` at orthonormal axes; every intermediate value is attained by connectedness of `(S^2)^3`. Consequently `a_2^*` has all-central cluster set `[-16 pi^4, 0]`.
  3. **`PROVED` - zero-momentum determinant cluster obstruction.** With `L_0(A)=4 sum_i(|A_i|^2 I - A_i A_i^T)` (`=-sum_i ad_{A_i}^2`) and `D_0^*=det L_0(A^0)`, `D_0^*` is smooth on `M°`, continuous with value `0` at the three one-`-I`/two-`+I` points, and non-extendable at every other `-I` stratum. Exact values: all-central cluster set `[0, 512 pi^6]` (`0` at parallel axes, `512 pi^6` at orthonormal axes); at `(-I,-I,I)` cluster set `[0, 128 pi^6]`; at the one-central example `(-I, pi/2 e_1, pi/2 e_2)` it takes the exact values `30 pi^6` (`n=e_1`) and `50 pi^6` (`n=e_3`); at `(-I,I,pi/2 e_2)` it ranges over `[0, 20 pi^6]`.
  4. **`PROVED` - sharp oscillation and comparison with the bounded compact lift.** On `M°`, `0 <= W_* < 3 pi^4`, `inf W_* = 0` (attained at commuting triples), `sup W_* = 3 pi^4` (not attained; approached with pairwise orthogonal axes and `theta_i -> pi`). Hence `osc(W_*)=3 pi^4`, the exact constant appearing in the `cW` oscillation budget. At the one-central example `(-I, pi/2 e_1, pi/2 e_2)`, the bounded centre-invariant compact lift `W_c` of the prior toron report takes the exact value `1`, which lies **outside** the principal-lift cluster interval `[5 pi^4/16, 9 pi^4/16]` (`5 pi^4/16 > 1`); at `(-I,-I,-I)`, `W_c=0` while `W_*` has cluster set `[0,3 pi^4]`. Thus `W_c` is not a continuous selection of lift-derived values; it is a genuine non-lift-derived compact lift.
  5. **`OPEN`.** Existence and construction of a genuinely nonperturbative Ad-invariant determinant on the group-link holonomy quotient (finite-box/group-link computations are separate and not excluded by this obstruction); principal holonomy reduction; actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, mass gap and Clay.
- **Scope:** reduced constant-holonomy / adjoint one-loop model on `SU(2)^3/SO(3)_Ad` and its principal lift stratum; exact finite-dimensional algebra and topology. Not a finite-beta 4D SU(2) Wilson theorem.
- **Key constants:** `3 pi^4` (`osc(W_*)`, all-central cluster maximum); one-central example cluster `[5 pi^4/16, 9 pi^4/16]`; two-central `[0, pi^4+2 pi^2 theta_3^2]`; `D_0` all-central `[0,512 pi^6]`; `(-I,-I,I)` `[0,128 pi^6]`; one-central `D_0` values `30 pi^6, 50 pi^6`; `(-I,I,pi/2 e_2)` `D_0` range `[0,20 pi^6]`; `W_c` witness `1 < 5 pi^4/16`; inherited `a_2=-(16/3)W`, `k=0` ratio `325`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**45 PASS / 0 FAIL**, pure Python 3 standard library, deterministic, no external input).
- **One-line public summary:** The principal lift of `SU(2)^3/SO(3)_Ad` is unique on the dense stratum avoiding `-I` but cannot extend to the centre strata: the lift-derived heat coefficient has exact direction-dependent cluster intervals (`[0,3 pi^4]` at the all-central point) and sharp oscillation `3 pi^4`, obstructing every continuous lift-derived Ad-invariant determinant while separating it from the bounded compact lift `W_c`.
- **Ledger status change:** the lift-dependence half moves from "flat-chart `P_A` does not descend to the holonomy quotient; nonperturbative Ad-invariant determinant OPEN" to a sharp continuous-category obstruction theorem for **every lift-derived determinant**: no continuous SO(3)-invariant extension of the principal-lift heat coefficient or zero-momentum determinant exists across any non-exceptional `-I` stratum, with exact cluster sets and sharp oscillation `3 pi^4`; the existence of a genuinely group-theoretic nonperturbative Ad-invariant determinant remains `OPEN` and is now decoupled from flat-chart/lift data.

---

## 1. Setup, conventions, and inherited facts

Let `su(2) ~ R^3` with `A = theta n`, `theta=|A|>=0`, `n in S^2`, and
`exp(A) = cos(theta) I + i sin(theta) (n·sigma) in SU(2)`.
The adjoint action `ad_A v = 2 A x v`; in the 3-dimensional adjoint representation
`-ad_A^2 = 4(|A|^2 I - A A^T)`.  (Both identities are checked exactly in `checks.py`, S1.)

The compact constant-holonomy quotient is `M = SU(2)^3 / SO(3)_Ad` under simultaneous conjugation.  Put
`M° = {(g_1,g_2,g_3) in M : g_i != -I for all i}`.
Since `exp` maps the open ball `{|A|<pi}` diffeomorphically onto `SU(2)\{-I}`, `M°` is a dense open connected stratum of `M`.  The singular set is the union of the three `-I` strata `{g_i=-I}`.

Inherited from the prior toron lift-fiber and compact-lift reports (used only as inputs, re-verified arithmetically in `checks.py` S1):
- lift fiber: for `g != +-I`, `exp(A)=g` iff `A=(theta+2 pi k)n`, `k in Z`; for `g=-I`, `A=(2k+1)pi n`, `k>=0`;
- heat-kernel coefficient of the flat-chart constant-connection operator: `a_2(A)=-(16/3)W(A)` with `W(A)=sum_{i<j}|A_i x A_j|^2`;
- zero-momentum fiber operator: `L_0(A)=-sum_i ad_{A_i}^2 = 4 sum_i (|A_i|^2 I - A_i A_i^T)`;
- bounded centre-invariant compact lift: `W_c = sum_{i<j} sin^2 r_i sin^2 r_j sin^2 gamma_ij`, `0<=W_c<=3`, smooth on `M`, agreeing with `W` through degree 4 at the identity;
- `k=0` spectra for `A_1=(pi/2)e_3`, `A_2=(pi/2)e_1`: `L_0=pi^2 diag(1,2,1)`, determinant `2 pi^6`; shifted `A_1=(5pi/2)e_3`: `pi^2 diag(25,26,1)`, determinant `650 pi^6`, ratio `325`.

All angles below are in radians, with `pi` treated as a positive transcendental symbol in exact rational checks; a rational Machin bracket `3.14159 < pi < 3.14160` is used only for numerical displays and elementary inequalities.

---

## 2. The principal lift: uniqueness on `M°` and nonexistence of a continuous global lift (`PROVED`)

### 2.1 Principal section on `SU(2)\{-I}`

On `SU(2)\{-I}` define `A^0(g)=theta n` for `g=cos theta I + i sin theta (n·sigma)`, `0<=theta<pi`.  Because `exp` restricts to a diffeomorphism from `{|A|<pi}` onto `SU(2)\{-I}`, `A^0` is smooth, and it is SO(3)-equivariant: if `g'=h g h^{-1}` then `A^0(g')=Ad_h A^0(g)`.  Hence the induced functions
`W_*(g)=sum_{i<j}|A^0(g_i) x A^0(g_j)|^2`, `L_0^*(g)=4 sum_i (|A^0(g_i)|^2 I - A^0(g_i)A^0(g_i)^T)`, `D_0^*(g)=det L_0^*(g)`
are smooth and SO(3)-invariant on `M°` (and on `(SU(2)\{-I})^3` before quotienting).

**Lemma 2.1 (`PROVED`).** Every continuous section `s: SU(2)\{-I} -> su(2)` of `exp` (i.e. `exp(s(g))=g`) is equal to `A^0`.

**Proof.**  At `g=I`, lifts are `0` and `2 pi k n` with `k>=1`, `n in S^2`.  If `s(I)=2 pi k n_0` with `k>=1`, take `g_j=exp(i epsilon n_j·sigma)->I` with `epsilon->0` and `n_j` not tending to `n_0`.  Lifts of `g_j` near norm `2 pi k` have the form `(epsilon+2 pi k)n_j` (the only family with this norm at `epsilon=0`), so `s(g_j)=(epsilon+2 pi k)n_j -> 2 pi k n_j`, contradicting continuity at `I` since `2 pi k n_j` does not converge to `2 pi k n_0`.  Hence `s(I)=0`.  On the simply connected domain `SU(2)\{-I,I}`, the discrete lift index is locally constant; near `I`, continuity with `s(I)=0` forces the branch with norm `<pi`, i.e. `A^0`.  By connectedness of `SU(2)\{-I,I}`, `s=A^0` everywhere.  `square`

Consequently `A^0` is also the unique SO(3)-equivariant continuous (hence smooth) choice of logarithms over `SU(2)\{-I}`, and `W_*`, `L_0^*`, `D_0^*` are canonical on the principal stratum `M°`.

### 2.2 No continuous global lift assignment

**Theorem 2.2 (`PROVED`).** There is no continuous map `A: SU(2)->su(2)` with `exp(A(g))=g`.  A fortiori there is no continuous lift assignment `A: M -> (su(2))^3` with `exp(A_i(g))=g_i`.

**Proof.**  Let `g(t)=exp(i t sigma_3)`, `t in [0,2 pi]`, a closed loop based at `I`.  Suppose `A:[0,2 pi]->su(2)` is continuous with `exp(A(t))=g(t)`.  For `t in (0,2 pi)`, all lifts of `g(t)` are `(t+2 pi m)e_3`, `m in Z`: indeed `exp((t+2 pi m)e_3)=cos(t+2 pi m) I + i sin(t+2 pi m)(e_3·sigma)=g(t)`, and `exp(A)=g(t)` forces the axis along `e_3` and norm congruent to `+-t` modulo `2 pi`, which is the same family since `(t+2 pi m)e_3` already covers negative representatives.  Continuity on `(0,2 pi)` makes `m` constant.  Then `A(0)=lim_{t->0+}(t+2 pi m)e_3=2 pi m e_3`, while `A(2 pi)=lim_{t->2 pi-}(t+2 pi m)e_3=2 pi(m+1)e_3 != A(0)`, contradicting continuity/closedness at `t=0~2 pi`.  The triple statement follows by restricting any continuous `A` on `M` to the loop `(g(t),I,I)`.  `square`

Thus lift selection is not merely non-canonical pointwise; **no continuous global lift selection exists even before requiring SO(3)-equivariance**.  Any lift-derived object on all of `M` must either be multivalued, discontinuous, or replace the Lie-algebra data by a non-lift construction (as `W_c` does).

---

## 3. Exact cluster sets at the centre strata (`PROVED`)

We now show that even the canonical principal lift on `M°` does not give continuous boundary data at the centre strata.  For a point `g^0 in M`, the cluster set of `W_*` at `g^0` is the set of limits of `W_*(g^(m))` over sequences `g^(m) in M°` with `g^(m)->g^0`.

### 3.1 One central factor

Let `g^0=(-I, g_2, g_3)` with `g_j=exp(A_j)`, `A_j=theta_j n_j`, `theta_j in (0,pi)`, and angle `alpha` between `n_2,n_3`.  Along `g^(m) in M°` tending to `g^0`, `A_2^0->A_2`, `A_3^0->A_3`, and `A_1^0=theta_1 n` with `theta_1->pi` and arbitrary `n in S^2`.  Therefore
`W_* -> c + n^T M n`,
`c = theta_2^2 theta_3^2 sin^2 alpha`, `M = pi^2[theta_2^2(I-n_2 n_2^T)+theta_3^2(I-n_3 n_3^T)]`.
Since `n -> n^T M n` is continuous on the connected sphere `S^2`, its image is the full interval `[lambda_-(M), lambda_+(M)]` (it attains the extreme eigenvalues along eigenvectors).  If `theta_2=theta_3=0` (i.e. `g_2=g_3=I`), `M=0` and the cluster set is the singleton `{0}`; otherwise `M != 0` is PSD with two distinct eigenvalues on some directions and the interval has positive length (`M` is a sum of at most two rank-2 projections; it is never a nonzero scalar multiple of `I`).  Thus `W_*` fails to extend continuously at `(-I,g_2,g_3)` unless `g_2=g_3=I`.

**Exact example.**  Take `theta_2=theta_3=pi/2`, `n_2=e_1`, `n_3=e_2` (orthogonal).  Then `c=pi^4/16` and `M=(pi^4/4)[(I-e_1e_1^T)+(I-e_2e_2^T)] = (pi^4/4) diag(1,1,2)`.  Hence `lambda_-=pi^4/4`, `lambda_+=pi^4/2`, and the cluster set is
`[pi^4/16 + pi^4/4, pi^4/16 + pi^4/2] = [5 pi^4/16, 9 pi^4/16]`.
At `n=e_1` the value is `5 pi^4/16`; at `n=e_3` it is `9 pi^4/16`.  `checks.py` S3 verifies `c`, `M`, both values and the quadratic-form match in exact `Fraction` arithmetic.

### 3.2 Two central factors

Let `g^0=(-I,-I,g_3)` with `g_3=exp(theta_3 n_3)`, `theta_3 in [0,pi)`.  Approaching directions `n_1,n_2 in S^2` give
`W_* -> pi^4 sin^2 angle(n_1,n_2) + pi^2 theta_3^2[sin^2 angle(n_1,n_3)+sin^2 angle(n_2,n_3)]`.
The minimum `0` is attained for `n_1=n_2=n_3`; the maximum `pi^4+2 pi^2 theta_3^2` is attained for pairwise orthogonal `n_1,n_2,n_3` (possible in `R^3`).  The domain `S^2 x S^2` is connected, so the cluster set is exactly `[0, pi^4+2 pi^2 theta_3^2]`.  For `theta_3=pi/2` this is `[0, 3 pi^4/2]`; for `theta_3=0` (the point `(-I,-I,I)`) it is `[0, pi^4]`.

### 3.3 All-central point

At `g^0=(-I,-I,-I)`, approaching directions `n_1,n_2,n_3 in S^2` give
`W_* -> pi^4 [sin^2 angle(n_1,n_2)+sin^2 angle(n_2,n_3)+sin^2 angle(n_3,n_1)]`.
Minimum `0` at `n_1=n_2=n_3`; maximum `3 pi^4` at orthonormal `(n_1,n_2,n_3)`; the sphere product `(S^2)^3` is connected, so the cluster set is the entire interval
`[0, 3 pi^4]`.
In particular the cluster set contains the explicit intermediate value `2 pi^4` (e.g. `n_1=e_1`, `n_2=(3/5,4/5,0)`, `n_3=e_2`, where the three squared sines are `16/25`, `9/25`, `1`, summing to `2`).  Since `a_2^*=-(16/3)W_*`, the all-central cluster set of `a_2^*` is `[-16 pi^4, 0]`.

### 3.4 Continuity classification for `W_*`

Collecting the cases and including strata without `-I` (where `A^0` is smooth):

**Theorem 3.1 (`PROVED`).** `W_*` is smooth on points of `M` with no coordinate equal to `-I`, and continuous with limit `0` at the three points `(-I,I,I)`, `(I,-I,I)`, `(I,I,-I)`.  At every other point with at least one coordinate `-I` it has a nondegenerate cluster interval:
- one `-I`, others not both `I`: `c+[lambda_-(M),lambda_+(M)]` as in §3.1 (positive length);
- two `-I`: `[0, pi^4+2 pi^2 theta_3^2]` (`theta_3 in [0,pi)`), or `[0,pi^4]` when the third coordinate is `I`;
- three `-I`: `[0,3 pi^4]`.

**Corollary.** There is no continuous SO(3)-invariant function on `M` whose restriction to `M°` equals `W_*` (or `a_2^*`).  The lift-derived heat coefficient is an intrinsically principal-stratum object; it cannot be extended through the centre strata, independently of how one resolves the flat-chart integer lifts.

---

## 4. Zero-momentum fiber determinant at the centre strata (`PROVED`)

Recall `L_0^*(g)=4 sum_i (|A^0_i|^2 I - A^0_i (A^0_i)^T)`, positive semidefinite with `det L_0^* >= 0`.

- **All-central `(-I,-I,-I)`.** `A_i^0=pi n_i`, so `L_0^*=4 pi^2 sum_i (I-n_i n_i^T)`.  For parallel axes `L_0^*=12 pi^2(I-nn^T)` has determinant `0`; for orthonormal axes `sum_i(I-n_i n_i^T)=2I`, so `L_0^*=8 pi^2 I` and `det L_0^*=512 pi^6`.  The domain `(S^2)^3` is connected, so the cluster set of `D_0^*=det L_0^*` is `[0, 512 pi^6]` (the image is a connected subset of `R` containing `0` and `512 pi^6`).
- **Two central `(-I,-I,I)`.** `L_0^*=4 pi^2[(I-n_1n_1^T)+(I-n_2n_2^T)]`.  With `t=n_1·n_2`, the eigenvalues are `4 pi^2(1-t)`, `4 pi^2(1+t)`, `8 pi^2`, so the determinant is `128 pi^6(1-t^2) in [0,128 pi^6]`, endpoints `0` (parallel) and `128 pi^6` (orthogonal).  Cluster set `[0,128 pi^6]`.
- **One central with one noncentral and one identity `(-I,I,exp(theta n_3))`.**  `L_0^*=4[pi^2(I-nn^T)+theta^2(I-n_3 n_3^T)]`.  At `n=n_3` the determinant is `0`; at `n perpendicular n_3` the eigenvalues are `4 theta^2`, `4 pi^2`, `4(pi^2+theta^2)`, giving `64 pi^2 theta^2(pi^2+theta^2)>0`.  For `theta=pi/2` the positive value is `20 pi^6` and the cluster set is `[0,20 pi^6]`.
- **One central `(-I, pi/2 e_1, pi/2 e_2)`.**  Direct exact evaluation gives `D_0^*=30 pi^6` at `n=e_1` and `50 pi^6` at `n=e_3`; the determinant is nonconstant.
- **Exceptional points `(-I,I,I)`.**  `A_2^0,A_3^0->0` and `L_0^*->4 pi^2(I-nn^T)`, whose determinant is `0` for every `n`; hence `D_0^*->0`, continuous at these three points.

The same determinant calculation for one or two nonzero `K=4 sum_j theta_j^2(I-n_jn_j^T)` shows `det(K+4 pi^2(I-nn^T)) = det K + 4 pi^2 n^T adj(K) n` is nonconstant in `n` whenever `K != 0` is not a scalar matrix; the sums of one or two such projections are never nonzero scalar matrices.  Hence:

**Theorem 4.1 (`PROVED`).** `D_0^*` is smooth on points without `-I`, continuous (value `0`) at the three one-`-I`/two-`+I` points, and fails to extend continuously at every other `-I` stratum.  Exact cluster sets include `[0,512 pi^6]` at `(-I,-I,-I)`, `[0,128 pi^6]` at `(-I,-I,I)`, and exact values `30 pi^6, 50 pi^6` at the one-central orthogonal `pi/2` example.

---

## 5. Sharp oscillation `3 pi^4`, `cW` budget, and separation from `W_c` (`PROVED`)

### 5.1 Exact oscillation of `W_*` on `M°`

On `M°`, `0<=theta_i<pi` and `W_*=sum_{i<j} theta_i^2 theta_j^2 sin^2 angle(n_i,n_j)`.  Every term is `>=0` and `<=pi^4` (strictly `<pi^4` unless both `theta_i=theta_j=pi`, excluded on `M°`).  Thus
`0 <= W_* < 3 pi^4`.
The infimum `0` is attained at commuting triples (e.g. `g_1=g_2=g_3=I`, or any commuting noncentral triple).  The supremum `3 pi^4` is approached but not attained: take pairwise orthogonal axes and `theta_1=theta_2=theta_3=c pi` with `c->1-`; then `W_*=3 c^4 pi^4 -> 3 pi^4`.  Hence
`osc(W_*) = sup_{M°} W_* - inf_{M°} W_* = 3 pi^4` (approximately `292.2273`).
The sequence `c=1/2, 3/4, 9/10, 19/20` gives `3 c^4 = 3/16, 243/256, 19683/10000, 390963/160000`, strictly increasing to `3` (`checks.py` S5).

This is exactly the constant in the inherited `cW` counterterm oscillation `osc(cW)=3 pi^4 |c|`: the lift-derived heat coefficient itself realizes the full `3 pi^4` oscillation on the principal stratum, saturating that budget in the limit `theta_i->pi` while remaining discontinuous at the centre strata.

### 5.2 Exact comparison with the bounded compact lift `W_c`

The prior compact lift is `W_c(g)=sum_{i<j} sin^2 theta_i sin^2 theta_j sin^2 angle(n_i,n_j)` on `(SU(2)\{-I})^3` (extended continuously to `M`), with range `[0,3]`.

- At `(-I,-I,-I)` (approach with any `n_i`), `W_c` is `0` (since all `sin^2 theta_i=0`), while the principal-lift cluster set is `[0,3 pi^4]`.  Thus `W_c=0` is one point of the cluster interval at the all-central point, but the lift-derived function has many other cluster values.
- At the one-central example `g^0=(-I, pi/2 e_1, pi/2 e_2)`, `W_c=sin^2(pi/2) sin^2(pi/2) |e_1 x e_2|^2 = 1`.  The principal-lift cluster set there is `[5 pi^4/16, 9 pi^4/16]`, and `5 pi^4/16 > 3 > 1` (using `pi>3`, `5 pi^4/16 > 5*81/16 > 1`; exact rational Machin bracket gives `5 pi^4/16 > 30.4`).  Hence `W_c(g^0)=1` is **not** a limit of `W_*` at `g^0`.

Therefore the bounded compact lift `W_c` is not a continuous selection from the principal-lift cluster correspondence; it is a genuinely different, bounded, centre-invariant compact observable (as anticipated by its degree-4 agreement and bounded range).  More generally, any continuous Ad-invariant function `F` on `M` agreeing with the lift-derived heat coefficient `a_2^*=-(16/3)W_*` on `M°` would extend `W_*` continuously, contradicting Theorem 3.1.  The difference `F-a_2^*` must be a non-lift counterterm carrying the centre-stratum selection, not a local heat-kernel invariant.

---

## 6. Consequence for the nonperturbative Ad-invariant determinant leaf and scope

1. **What is now ruled out (`PROVED` obstruction).** No continuous SO(3)-invariant function on `M=SU(2)^3/SO(3)_Ad` can extend the principal-lift heat coefficient `a_2^*=-(16/3)W_*` or the principal-lift determinant `D_0^*=det L_0(A^0)` from the dense principal stratum `M°` to the centre strata.  This is stronger than the flat-chart statement that `P_A` depends on the integer lift `k`: even after choosing the canonical principal lift on `M°` (unique by Lemma 2.1), the boundary values at `-I` are direction-dependent with exact nondegenerate cluster intervals, and no continuous global lift selection exists at all (Theorem 2.2).
2. **What is not ruled out (`OPEN`).** This does not assert that no nonperturbative Ad-invariant determinant exists on the holonomy quotient.  A group-link or representation-theoretic determinant on `M` is a function of the group elements by construction and is not required to equal the lift-derived `a_2^*` or `D_0^*`; the obstruction says precisely that any such global determinant must differ from lift-derived local data by a centre-stratum counterterm/selection (as `W_c` differs from `W_*`).  Existence/classification of such a genuinely nonperturbative Ad-invariant determinant, and its oscillation relative to the `7.79` compact allowance, remain `OPEN`.
3. **Scope guard.** All statements are exact algebra/topology for the reduced constant-holonomy / adjoint one-loop model on `M` or its Lie-algebra lifts.  No finite-box lattice determinant is computed here and no result is claimed for actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, flux-twist sectors, or mass gap; those remain `OPEN`.  Finite-group and finite-box testbeds elsewhere remain model statements.

---

## 7. Reproducibility

Run `python3 checks.py > checks.log` (pure Python 3 standard library, deterministic, no external files, `<1 s`).  `checks.log` records **45 PASS / 0 FAIL**:

- **S0:** exact rational Machin bracket `3.14159 < pi < 3.14160` (width `<1e-40`), `pi^4 in (97,98)`.
- **S1:** exact `-ad_A^2 = 4(|A|^2 I - A A^T)` and `tr(ad_F^2) = -8|F|^2 = -32|A x B|^2` on rational samples; inherited `k=0` spectra `diag(1,2,1)`, `diag(25,26,1)`, determinants `2, 650`, ratio `325`, `W=pi^4/16, 25 pi^4/16`, `a_2=-pi^4/3, -25 pi^4/3`.
- **S2:** exact quaternion lift equalities `exp(pi/2 e_3)=exp(5pi/2 e_3)=exp(9pi/2 e_3)=i sigma_3`; noncommutativity of `i sigma_3, i sigma_1`; `exp((2k+1)pi n)=-I`; loop endpoint checks `exp(2pi e_3)=I` and winding difference `2 pi e_3`.
- **S3:** exact `W_*` cluster sets: all-central min `0`, max `3`, intermediate rational value `2`; two-central endpoints `0, 3/2` and max formula `1+2c_3^2`; one-central quadratic-form matrix `diag(1/4,1/4,1/2)`, `c=1/16`, direct values `5/16, 9/16`, numerical ordering via the rational `pi` bracket.
- **S4:** exact `D_0` values: all-central `0`, `512`, intermediate in `(0,512)`; `(-I,-I,I)` `0,128`; one-central `30,50`; `(-I,I,pi/2 e_2)` `0,20`; `(-I,I,I)` `0` in all directions.
- **S5:** exact oscillation sequence `3c^4` increasing to `3`; `W_c` values `0` at `(-I,-I,-I)` and `3` at orthonormal `pi/2`; `W_c=1` outside the principal cluster interval (`5 pi^4/16>1`); all-central `a_2` cluster `[-16 pi^4,0]`; `W_*/pi^4=3/16` at `theta_i=pi/2`.
- **S6:** scope guard.

All PASS/FAIL decisions are exact `Fraction` comparisons; numeric displays use the rational `pi` bracket only.

---

## 8. Credits and final labels

- **Inputs credited:** prior-wave toron/principal-box reports for the reduced one-loop model, `U_1l`/`V_nz` constant-holonomy setup, flat-chart lift fiber and heat coefficient `a_2=-(16/3)W(A)`, zero-momentum fiber operator and `k=0` ratio `325`, invariant-ring and extension results, centre action and bounded compact lift `W_c` (`0<=W_c<=3`), and the `cW` oscillation budget `3 pi^4 |c|`.  No external source or unlicensed material used; all new checks use only Python 3 standard library.
- **Final labels:** `PROVED` for Lemma 2.1 (principal-section uniqueness), Theorem 2.2 (no continuous global lift), exact one-/two-/all-central cluster sets of `W_*` and `a_2^*`, continuity classification (Theorem 3.1), `D_0^*` cluster sets and non-extension (Theorem 4.1), sharp oscillation `osc(W_*)=3 pi^4`, and the exact `W_c` out-of-cluster-set witness.  `OPEN` for a genuinely nonperturbative group-link Ad-invariant determinant, principal holonomy reduction, actual 4D SU(2) Wilson targets and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
