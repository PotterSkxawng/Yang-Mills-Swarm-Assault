# Nonzero-coupling Schwinger-Dyson/IBP moment ceilings and 4D SU(2) marked loop-equation non-closure

## Summary

We study two parts of the loop-equation / Schwinger-Dyson / integration-by-parts (IBP) route for lattice SU(2) gauge theory.

1. **Single-plaquette, all-coupling finite-truncation non-identifiability.** On one SU(2) plaquette at real coupling `x`, the polynomial Schwinger-Dyson/IBP moment identities are
   \[
   4k\,m_{k-1}-(k+3)m_{k+1}+x(4m_k-m_{k+2})=0\qquad(k\ge 0),\qquad m_0=1.
   \]
   For every `x != 0` and every finite truncation degree `N`, these identities plus positivity admit a continuum of positive solutions: the moments `m_0,...,m_{N+2}` form an exact affine pencil in `s=m_1`, and the truncated-moment PSD conditions define a nondegenerate compact interval `I_N(x)` containing the Gibbs value `s_G(x)=2I_2(2x)/I_1(2x)` in its interior. The intervals are nested with intersection `{s_G(x)}`. Thus no finite truncation fixes even the winding-1 loop `W_1=m_1` at nonzero coupling; only the full infinite hierarchy plus positivity is complete, and truncations approach the Gibbs value without attaining it at finite `N`.
2. **Exact sharp ceiling at `x=1`, `N=4`.** The feasible interval is exactly `I_4(1)=[alpha,beta]`, where `alpha` is the unique root in `(866001/10^6,866002/10^6)` of `13s^3+23s^2-62s+28=0` (`0.866001034276...`) and `beta` is the unique root in `(866387/10^6,866388/10^6)` of `-s^4+342s^3+648s^2-1944s+976=0` (`0.866387772220...`). Since `W_6=2882-3327s`, the sharp range is `W_6 in [2882-3327 beta, 2882-3327 alpha]`, certified inside `[-118219/250000, 814673/1000000]`. The rational point `s_0=4331/5000=0.8662` has strictly positive-definite moment matrices `H_3` and `L_2`, so the truncated moment theorem supplies a positive non-Gibbs measure satisfying all five identities `k=0,...,4`.
3. **Exact 4D SU(2) marked lattice loop equation and finite-closure obstruction.** On a finite 4D torus with Wilson weight `exp(beta sum_P chi_{1/2}(U_P))`, for `C=e·A`, `M=U A`, `N=U B_P`, `T_a=sigma_a/2`, the colour-marked integration-by-parts identity with `f^a=tr(T_a U A)` is
   \[
   \frac34\langle W(C)\rangle
   =\frac{\beta}{8}\sum_{P\ni e}
   \Big(\langle \operatorname{tr}(A^{-1}B_P)\rangle
   -\langle \operatorname{tr}((UA)(UB_P))\rangle\Big).
   \]
   The unmarked identity obtained by varying a gauge-invariant Wilson loop is `0=0` by local gauge averaging; the colour-marked insertion is necessary. The displayed identity contains a split/reroute loop of length `L+2` and a double-staple loop of length `L+4` for each of the 6 plaquettes containing a link of a length-`L` loop. Hence no finite-dimensional space spanned by single Wilson-loop traces is invariant under the exact loop equations at `beta != 0`; every finite loop-length truncation carries an explicit nonzero length-`(L+4)` boundary.

**Scope.** The single-plaquette theorems are exact 0-dimensional central class-measure results. The 4D statement is an exact finite-volume lattice-algebra obstruction on the 4D SU(2) Wilson lattice action; it is not a proof of existence, mass gap, continuum limit, Osterwalder-Schrader axioms, or the Clay problem, all of which remain open.

---

## 1. Setup

For a central probability measure `mu` on `SU(2)`, let `t(U)=chi_{1/2}(U)=tr U in [-2,2]` and `m_k=int t^k dmu`. Every probability measure on `[-2,2]` is the `t`-pushforward of a central measure on `SU(2)`. The winding-`n` single-plaquette Wilson loop is `W_n=int P_n(t)dmu` with `P_0=2`, `P_1=t`, `P_{n+1}=tP_n-P_{n-1}`; in particular `P_6=t^6-6t^4+9t^2-2`.

The single-plaquette Gibbs measure at coupling `x in R` has density `e^{xt} sqrt(4-t^2)/(2 pi c_0(x))` on `[-2,2]`, `c_0(x)=I_1(2x)/x`, strictly positive on `(-2,2)`, with first moment `s_G(x)=2I_2(2x)/I_1(2x)`.

Integration by parts on the single plaquette gives the polynomial IBP/SD hierarchy
\[
4k\,m_{k-1}-(k+3)m_{k+1}+x(4m_k-m_{k+2})=0\qquad(k\ge 0). \tag{1}
\]

## 2. All-coupling finite-truncation non-identifiability

Let `T_N(x)` be the positive Borel probability measures on `[-2,2]` with `m_0=1` satisfying (1) for `k=0,...,N`.

For `x != 0`, (1) determines `m_0,...,m_{N+2}` as an affine pencil `m_k(s)=a_k(x)+b_k(x)s` in `s=m_1`:
\[
m_{k+2}(s)=\frac{4k\,m_{k-1}(s)-(k+3)m_{k+1}(s)+4x\,m_k(s)}{x}.
\]
Let `d=N+2`. By the truncated moment theorem on `[-2,2]` (Markov-Lukács plus Riesz-Haviland), a degree-`d` moment vector has a positive representing measure iff:
- for `d=2r`: `H_r=(m_{i+j})_{0<=i,j<=r}` and `L_{r-1}=(4m_{i+j}-m_{i+j+2})_{0<=i,j<=r-1}` are positive semidefinite;
- for `d=2r+1`: `A_r=(m_{i+j+1}+2m_{i+j})_{0<=i,j<=r}` and `B_r=(2m_{i+j}-m_{i+j+1})_{0<=i,j<=r}` are positive semidefinite.

All entries are affine in `s`, so the feasible set `I_N(x)` is a closed interval. At `s=s_G(x)`, the Gibbs measure has a strictly positive density on `(-2,2)`, so all these matrices are positive definite: for every nonzero polynomial `p`, `int p^2 dmu_x>0`, `int (4-t^2)p^2 dmu_x>0`, and similarly with `(t+2)` or `(2-t)`. By continuity of finitely many principal minors, `I_N(x)` contains an open neighbourhood of `s_G(x)`. Thus `T_N(x)` is not a singleton; indeed `m_1` ranges over the nondegenerate interval `I_N(x)`.

The intervals are nested. If `s` belongs to their intersection, the recurrence determines all moments `m_j(s)` from `s`; compactness of probability measures on `[-2,2]` yields a measure satisfying (1) for all `k`, which by the full-hierarchy uniqueness theorem must be the Gibbs measure, so `s=s_G(x)`. Thus `cap_N I_N(x)={s_G(x)}`.

At `x=0`, (1) fixes `m_1=0` and recursively fixes `m_2,...,m_{N+1}` at Haar values while leaving `m_{N+2}` in a sharp nondegenerate interval (for `N=4`, `W_6 in [-1,5/3]`). Hence for every real `x` and every finite `N`, the truncated IBP system has strictly more than one positive solution.

## 3. Sharp exact interval at `x=1`, `N=4`

At `x=1`, `N=4`, the affine moments are
\[
(m_0,\ldots,m_6)=(1,\ s,\ 4-3s,\ -12+16s,\ 76-84s,\ -456+532s,\ 3304-3804s).
\]
The PSD conditions are `H_3 >= 0` (`4x4`) and `L_2 >= 0` (`3x3`), with
\[
\det H_3=36(-s^4+342s^3+648s^2-1944s+976),\qquad
\det L_2=2160(13s^3+23s^2-62s+28).
\]

Let `alpha` be the unique root of `13s^3+23s^2-62s+28=0` in `(866001/10^6,866002/10^6)` (`alpha=0.866001034276...`) and `beta` the unique root of `-s^4+342s^3+648s^2-1944s+976=0` in `(866387/10^6,866388/10^6)` (`beta=0.866387772220...`). Exact Sturm counts and exact principal-minor sign checks show that every principal minor of `H_3,L_2` is nonnegative on `[alpha,beta]`, that `det L_2<0` just below `alpha` and `det H_3<0` just above `beta`, and that no other feasible region exists. Hence `I_4(1)=[alpha,beta]`.

The single-plaquette loop `W_6` is affine:
\[
W_6=m_6-6m_4+9m_2-2=2882-3327s,
\]
so
\[
W_6\in[2882-3327\beta,\ 2882-3327\alpha]\subset[-118219/250000,\ 814673/1000000]=[-0.472876,\ 0.814673].
\]
The Gibbs value is `s_G(1)=2I_2(2)/I_1(2)=0.866254853444623...`, strictly inside `(alpha,beta)`; positive-term rational Bessel bounds certify `0.866254<s_G(1)<0.866255`.

The rational point `s_0=4331/5000=0.8662` has all principal minors of `H_3` and `L_2` strictly positive. Therefore `m(s_0)` is strictly inside the truncated moment cone, so a positive measure on `[-2,2]` represents it; lifting to a central class measure on `SU(2)` gives a positive non-Gibbs measure satisfying all five identities `k=0,...,4` with `m_1=4331/5000`. Both boundary points `alpha,beta` are feasible and attained by positive measures.

For comparison, `N=0` gives the exact interval `I_0(1)=[0,1]`; `N=2` has determinant equations `5s^3+4s^2-44s+32=0` and `2s^2+3s-4=0` with feasible interval around `[0.850781...,0.871563...]`; at `x=1/2,N=4`, `s=96077/200000=0.480385` is strictly feasible.

## 4. Exact 4D SU(2) marked lattice loop equation

On a finite 4D torus (side length at least 2) with link variables `U_e in SU(2)` and Wilson weight
\[
d\mu_\beta(U)\propto \exp\!\Big(\beta\sum_P\chi_{1/2}(U_P)\Big)dU_{\rm Haar},\qquad \chi_{1/2}(U)=\tfrac12\operatorname{tr}U,
\]
let `T_a=sigma_a/2` (`a=1,2,3`) with `tr(T_aT_b)=delta_{ab}/2`, `sum_a T_a^2=3/4 I`, and let `D_e^a f(U)=d/dt f(e^{tT_a}U)|_0`. Fix a link `e` from `v` to `w`, a path `A` from `w` to `v`, and the loop `C=e·A` with `M=U A`. For each plaquette `P` with `partial P=e·B_P`, put `N=U B_P`.

### 4.1 Unmarked versus marked insertion

If one varies a gauge-invariant Wilson loop `W(C)=tr(U A)` and integrates by parts, the two terms are separately adjoint-valued at the base vertex `v` and vanish by local gauge averaging (Elitzur): the resulting identity is `0=0` and does not relate Wilson-loop expectations. The nontrivial identity requires a colour-marked adjoint insertion at the varied link. With `f^a=tr(T_a U A)`, Haar integration by parts gives
\[
0=\int D_e^a\Big(e^{\beta\sum_P\chi_{1/2}(U_P)}f^a\Big)dU
=\mathbb E[D_e^a f^a]+\frac{\beta}{2}\sum_{P\ni e}\mathbb E\big[f^a\operatorname{tr}(T_a U B_P)\big].
\]
Using `D_e^a U=T_a U`, `sum_a T_a T_a=3/4 I`, the SU(2) Fierz identity
\[
\sum_a\operatorname{tr}(T_a M)\operatorname{tr}(T_a N)=\frac12\operatorname{tr}(MN)-\frac14\operatorname{tr}(M)\operatorname{tr}(N),
\]
and the SU(2) trace identity `tr(M)tr(N)=tr(MN)+tr(M^{-1}N)`, we obtain
\[
\boxed{\ \frac34\langle W(C)\rangle
=\frac{\beta}{8}\sum_{P\ni e}
\Big(\langle\operatorname{tr}(A^{-1}B_P)\rangle
-\langle\operatorname{tr}((UA)(UB_P))\rangle\Big).\ }
\]

The first term `tr(A^{-1}B_P)` is the split/reroute loop obtained by replacing the link `e` in `C` with the other three sides of `P` (length `L+2`, or trace `2` when `P=C`); the second term `tr((UA)(UB_P))` is the double-staple loop concatenating `C` with `P` at `e` (cyclically reduced length `L+4`). For `C` a straight loop, the six plaquettes containing `e` give six distinct length-`(L+4)` words and six distinct length-`(L+2)` split words.

### 4.2 No finite single-trace closure

The trace functions of distinct conjugacy classes in the free group on the link variables (with `w` identified with `w^{-1}`, since `tr(g^{-1})=tr(g)` on `SU(2)`) are linearly independent polynomial functions on `SU(2)^E` (standard trace-polynomial independence for `SL(2)`). For any finite set `S` of single Wilson loops, choose `C in S` of maximal link length `L`. The marked identity for any link `e` of `C` contains the `-beta/8` multiples of the length-`(L+4)` words `(UA)(UB_P)` for the six plaquettes `P` containing `e`; these terms have maximal length, cannot cancel among themselves (same nonzero sign, independent traces), and cannot lie in the span of loops of length `<=L`. Therefore no finite-dimensional space spanned by single Wilson-loop trace observables is invariant under the exact 4D SU(2) loop equations for `beta != 0`, and every finite loop-length truncation has a nonzero length-`(L+4)` boundary.

## 5. Exact checks and scope

The attached pure-Python standard-library script `loop_ibp_checks.py` verifies deterministically, using exact rational arithmetic and no file or network access:
- the IBP affine-pencil identities for several rational couplings, the strict feasibility at `s_0=4331/5000`, exact Bessel brackets, and the `x=1/2,N=4` interior sample;
- the determinant factorizations, Sturm root counts, principal-minor nonnegativity on `[alpha,beta]`, boundary sharpness, exclusion of other regions, the `W_6` affine range, and the `N=0,2` comparison checks;
- `sum_a T_a^2=3/4 I`, Fierz and Cayley-Hamilton trace identities on exact rational SU(2) matrices, the leading-`beta` coefficient `3/8=3/8`, the six-plaquette word geometry on a `3^4` torus, and the vanishing Q8 adjoint average.

Output: **59 PASS / 0 FAIL** (see attached log).

**Scope.** The single-plaquette results concern the 0-dimensional one-plaquette model. The 4D result is an exact finite-volume lattice-algebra obstruction for the 4D SU(2) Wilson lattice action; it does not prove or refute actual 4D SU(2) Wilson existence, mass gap, continuum limit, reflection positivity, or the Clay problem, all of which remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
