# Actual-Wilson beta=1 slab ceiling: sharp two-sided lower bound and pinning-chain audit

**Labels:** `PROVED` (exact operator algebra and rational-interval certificates), `OPEN` (weak-coupling moving principal box). The main theorem is an exact actual 4D SU(2) Wilson ceiling at pinned coupling `beta=1` on the one-site spatial torus `(1,1,1)`; it is a fixed-slice theorem and does not address weak-coupling moving boxes.

## 1. Result

Let `D` be a positive trace-class diagonal operator with ordered eigenvalues `d_0 >= d_1 >= ... > 0`, and let `K` be bounded self-adjoint with `mI <= K <= MI`, `0 < m <= M`. Put `T_D = D^{1/2} K D^{1/2}` and `X_T = log(Tr(T_D^T) / lambda_max(T_D)^T)`.

**Theorem 1 (`PROVED`).** For every integer `T >= 1`,
\[
X_T \ge \log\!\left(1 + \left(\frac{m}{M}\right)^T \sum_{i\ge1}\left(\frac{d_i}{d_0}\right)^T\right).
\]
For `T=1`,
\[
X_1 \ge \log\!\left(1 + \frac{m}{M}\left(\frac{\operatorname{Tr}D}{d_0}-1\right)\right),
\tag{1}
\]
and the bound (1) is attained exactly in the class `mI <= K <= MI` by `K_* = mI + (M-m)P_0`, where `P_0` projects onto the top eigenspace of `D`.

*Proof.* `mI <= K <= MI` implies `mD <= T_D <= MD`. By min-max (Weyl) monotonicity, `m d_i <= lambda_i(T_D) <= M d_i` for ordered eigenvalues. Hence `lambda_0(T_D) <= M d_0`, while
\[
\operatorname{Tr}(T_D^T) - \lambda_0(T_D)^T = \sum_{i\ge1}\lambda_i(T_D)^T \ge m^T \sum_{i\ge1} d_i^T .
\]
Dividing by `lambda_0(T_D)^T <= (M d_0)^T` and taking logarithms gives the theorem. Equality holds because `K_* = mI+(M-m)P_0` is diagonal with `D` and yields `T_D = diag(M d_0, m d_1, m d_2, ...)`. `square`

**Corollary 1.1 (`PROVED`, actual 4D SU(2) Wilson, `(1,1,1)` spatial slice, `beta=1`, `T=1`).** On the one-site spatial torus `(1,1,1)` the normalized Wilson transfer operator is
\[
T_D = D^{1/2} K D^{1/2},\qquad
D_n = \prod_{i=1}^3 c_{n_i}(\beta),\quad c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta},
\]
\[
K = \omega([U,V])\,\omega([V,W])\,\omega([W,U]),\qquad
\omega(g)=e^{\beta\cos\theta_g},\quad \cos\theta_g=\tfrac12\operatorname{tr}g .
\]
Since `cos theta_g in [-1,1]`, `e^{-3 beta} I <= K <= e^{3 beta} I`. Therefore, at `beta=1`, for every character cutoff and on the full untruncated space,
\[
X_1 \ge \log\!\left(1 + e^{-6}\left(\frac{\operatorname{Tr}D}{c_0(1)^3}-1\right)\right)
\ge \log\!\left(1 + e^{-6}(Q-1)\right)
> 0.002811964\ldots
= 23.0356\ldots \times \frac{1}{8192}
> \frac{1}{8192},
\tag{2}
\]
where the exact `n_i <= 1` subspace (15 states) gives
\[
Q := \frac{\operatorname{Tr}D_{n_i\le1}}{c_0(1)^3}=1+3r+6r^2+5r^3,\qquad r=\frac{c_1(1)}{c_0(1)},
\]
with certified rational enclosures
\[
r\in(0.24019,0.24020),\qquad Q\in(2.13602683409403,\,2.13602683409405),
\]
`c_0(1)=2I_1(1)=1.13031820798497...`, `c_1(1)=2I_2(1)=0.2714953395...`, and `e^{-6} in (0.00247875,0.00247876)`. The lower bound uses only `log(1+x) >= x - x^2/2` for `0 <= x <= 1` with `x=e^{-6}(Q-1) > 0.00281592898776`.

*Proof.* Apply (1) with `m=e^{-3}`, `M=e^3`, `d_0=c_0(1)^3`, and `Tr D >= Tr D_{n_i<=1}`. All `c_n>0`. The 15 states in `n_i<=1` decompose as `1` at `(0,0,0)`, `3` at permutations of `(1,0,0)`, `6` at permutations of `(1,1,0)`, and `5` at `(1,1,1)`, giving the trace `c_0^3+3c_0^2c_1+6c_0c_1^2+5c_1^3 = Q c_0^3`. `square`

**Sharpness witness (`PROVED`, exact rational).** Take `m=1`, `M=3`, `D=diag(1,1/2,1/4)`, `K=diag(3,1,1)`. Then `mI<=K<=MI`, `T_D=diag(3,1/2,1/4)`, `Tr T_D=15/4`, `lambda_max=3`, and `Tr T_D/lambda_max = 5/4 = 1+(1/3)(7/4-1)`.

**Scope.** Corollary 1.1 is an exact actual 4D SU(2) Wilson ceiling at pinned `beta=1`, `T=1`, valid for every cutoff and on the full trace-class space; no numerical diagonalization or quadrature is used. At weak coupling `beta -> infinity` the class factor `e^{-6 beta}` degenerates and this mechanism gives no bound on the moving principal box `T_N=Ns`; the weak-coupling tuned-box target remains `OPEN`.

## 2. Pinning-chain audit (`PROVED`)

For the moving-box reduction, the quoted pinning inequality says: if `X_{(2T_0)^3}(T_0)<=c=1/8192` for integer `T_0>=3`, then for every integer `T_1>=T_0`,
\[
X_{(2T_1)^3}(T_1) < \frac{u^{T_1/(2T_0)}}{64},\qquad u=\frac{32}{63}.
\]
For any real `x>=0` and integer `R>=1`, `floor(Rx) >= R floor(x)`. Taking `T_0=floor(Ns)` and `T_1=floor(NRs)` gives `T_1/(2T_0) >= R/2` and ceiling `q_R = u^{R/2}/64`. Consequences:

1. **Factor 16 is minimal for integer exponent `>=8`:** `R=16` gives `q_16=u^8/64=2^34/63^8=6.9230179387639e-5 < c`, while `R=15` at `x=1` gives exponent `7.5<8`.
2. **Factor 15 is minimal for any ceiling `< c`:** `R=14` gives `u^7/64 > c` (exactly `128*32^7 > 63^7`), while `R=15` gives `u^{15/2}/64 = 9.71383545...e-5 < c` (exactly `16384*32^{15} < 63^{15}`).
3. **Factor 17 is non-sharp:** it actually gives exponent `>=17/2`, hence the strictly smaller ceiling `u^{17/2}/64 = q_16 sqrt(u) approx 4.937e-5`, not `q_16`.
4. **The additive strict margin is non-canonical:** for every integer `R>=16`, `q_R = u^{R/2}/64 -> 0` as `R -> infinity`. Thus for every `L0>0` there is an integer `R(L0)` such that the rescaled box at `R s` satisfies `q_T - log M_eff >= a_* + L0`; a fixed-`L0` strict-margin statement is only a rescaled restatement of the original `X_N(s)<=c` target and carries no quantitative obstruction. For example `R=32` gives `q_32 = u^16/64 < delta e^{-1}` (margin `>1` nat).

The unscaled weak-coupling statement
\[
\exists s>0\ \exists N_0\ \forall N\ge N_0:\quad
X_N(s)\le 1/8192
\iff \theta_N(s)\le e^{1/8192}-1
\iff q_{T,N}(s)-\log M_{\mathrm{eff},N}(s)\ge a_*
\]
remains `OPEN`.

## 3. Reproducibility

`checks.py` is pure Python 3 standard library (`fractions.Fraction` exact intervals; no file reads, no third-party packages). It certifies the 15-state multiplicities, the Bessel enclosures for `c_0(1),c_1(1)`, `Q`, `e^{-6}`, the lower bound `X_1 > 23/8192`, the rational sharpness witness, and the exact integer comparisons for the pinning factors `14,15,16,17,32`. It exits `0` only on all PASS; the logged run is `30 PASS / 0 FAIL`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
