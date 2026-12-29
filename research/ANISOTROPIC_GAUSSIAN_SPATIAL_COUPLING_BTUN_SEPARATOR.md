# An anisotropic local Gaussian spatial-coupling separator for the tuned-box criterion

## Summary

We construct an explicit anisotropic 4D local Gaussian transfer family with nearest-neighbour spatial coupling in all three spatial directions, reflection positivity, an entrywise strictly positive transfer kernel, a unique vacuum, and a uniform positive physical edge gap between `1/2` and `1`. For the same family we prove that the tuned-box trace criterion `X(T) <= 1/8192` fails at every fixed `t_0 > 0`: for all sufficiently large `N` and all integer `3 <= T <= N t_0`, `X_{N,T} > 1/8192`. The mechanism is an extensive ultraviolet spectral degeneracy: all `(2T)^3` spatial momentum modes have physical energies in a fixed `O(1)` window, so the effective multiplicity at any fixed physical time grows like `N^3`. Thus locality, reflection positivity, strict positivity, a unique vacuum, a uniform positive physical gap, and genuine all-direction spatial coupling do not force the tuned-box criterion.

## 1. Model and exact transfer spectrum

Fix integers `N >= 2` and `T >= 3`, put `L = 2T`, and let `Lambda_L = (Z/LZ)^3`. For fields `phi_t : Lambda_L -> R` with periodic time `t in Z/TZ`, define the 4D Gaussian action
\[
S_N(\phi) = \sum_{t\in\mathbb Z/T\mathbb Z}\left[
\frac{N^2}{2}\sum_{x\in\Lambda_L}(\phi_{t+1,x}-\phi_{t,x})^2
+\frac12\sum_{x\in\Lambda_L}\Bigl(\phi_{t,x}^2+\sum_{i=1}^3(\phi_{t,x+e_i}-\phi_{t,x})^2\Bigr)
\right].
\]
Every spatial edge in all three directions has coupling coefficient `1/2`, independent of `N`; the temporal coupling is `N^2/2`. The model is finite-range local, translation invariant, and cubic-space-rotation invariant, but anisotropic between time and space.

The symmetric row-to-row transfer kernel is
\[
K_N(\phi,\phi') = C_N \exp\!\left[-\frac{N^2}{2}\|\phi'-\phi\|_2^2-\frac14\bigl(Q(\phi)+Q(\phi')\bigr)\right],
\qquad
Q(\phi)=\sum_{x\in\Lambda_L}\Bigl(\phi_x^2+\sum_{i=1}^3(\phi_{x+e_i}-\phi_x)^2\Bigr).
\]
It is symmetric, finite-range local, and entrywise strictly positive. Since `Q >= 0`, `K_N` is positive semidefinite as an integral operator, giving reflection positivity by the standard Osterwalder-Schrader criterion for a nearest-neighbour time action with symmetric positive-definite transfer kernel.

On Fourier modes `k in Lambda_L^* = (2pi/L) Z_L^3`, `Q` has eigenvalues `q_k = 1 + ell(k)`, where
\[
\ell(k)=4\sum_{i=1}^3\sin^2(k_i/2)\in[0,12],\qquad q_k\in[1,13].
\]
Writing the single-mode kernel as `K_k(x,y) = exp[-1/2(A(x^2+y^2)-2Bxy)]` with `A=N^2+q_k/2` and `B=N^2`, Mehler's formula gives eigenvalues proportional to `e^{-(n+1/2) omega_k}` (`n=0,1,2,...`) with
\[
\cosh\omega_k = 1+\frac{q_k}{2N^2},\qquad
e^{-\omega_k}=\frac{B}{A+\sqrt{A^2-B^2}}\in(0,1).
\]
After normalizing `R_{N,T}=K_N/\lambda_{\max}(K_N)`, the spectrum is the set of products `prod_k e^{-n_k\omega_k}`, with simple top eigenvalue `1` at all `n_k=0` (unique vacuum), and the exact normalized trace is
\[
X_{N,T}:=\log\operatorname{Tr} R_{N,T}^T
=\sum_{k\in\Lambda_L^*}-\log\bigl(1-e^{-T\omega_k}\bigr).
\]
The lowest non-top eigenvalue is `e^{-omega_0}` (since `q_k` is uniquely minimized at `k=0` with `q_0=1`), so the physical edge gap is
\[
E_1^{\rm phys}:= -N\log(e^{-\omega_0})=N\omega_0.
\]
For all `N>=2` one has
\[
\frac{1}{2N}\le\omega_0\le\omega_k\le\frac{4}{N},\qquad
\frac12\le N\omega_0\le 1,\qquad \lim_{N\to\infty}N\omega_0=1.
\]
Indeed, `cosh y <= 1+y^2` for `0<=y<=1` gives `omega_0 >= 1/(2N)`; `q_k>=1` gives `omega_k>=omega_0`; and `1+13/(2N^2) < 1+8/N^2 <= cosh(4/N)` gives `omega_k<=4/N`.

## 2. Failure of the tuned-box criterion

Recall `(B_tun)`: there exist `t_0>0` and `N_0` such that every `N>=N_0` admits an integer `3<=T_0<=N t_0` with `X_{N,T_0}<=c`, where `c=1/8192`.

Fix any `t_0>0`. Let `V=(2T)^3` be the number of spatial modes.

**Case A: `3 <= T <= N/8`.** Every mode has `x_k := T omega_k <= (N/8)(4/N)=1/2`. Since `1-e^{-x}<=x<=1/2`, we get `-log(1-e^{-x_k}) >= -log x_k >= log 2`. Hence
\[
X_{N,T}\ge V\log 2=(2T)^3\log 2\ge 216\log 2>108>c.
\]

**Case B: `N/8 < T <= N t_0`.** Every mode has `x_k = T omega_k <= N t_0 (4/N)=4t_0`. The positive decreasing function `g(x)=-log(1-e^{-x})` satisfies `g(x_k)>=g(4t_0)=:q(t_0)>0`, so
\[
X_{N,T}\ge Vq(t_0)=(2T)^3 q(t_0)>\left(\frac N4\right)^3 q(t_0).
\]
For fixed `t_0>0`, the right-hand side tends to `+infty` as `N -> infty`.

Combining the two cases proves that for every fixed `t_0>0`, all sufficiently large `N`, and all integers `3<=T<=N t_0`, `X_{N,T}>c`. Hence `(B_tun)` fails. Quantitatively, on the whole Brillouin zone
\[
N\omega_k=\sqrt{1+\ell(k)}+O(N^{-2})\in[1,\sqrt{13}],
\]
so at physical time `t=T/N` all `(2T)^3` momentum modes contribute at one fixed physical energy scale; the effective multiplicity is `Theta(N^3)` instead of `O(1)`.

## 3. Not a symmetric torus system: exact determinant witness

The model is anisotropic between time and space, so it does not have the permutation symmetry `Z(n)=Z(\pi n)` required of a positive symmetric torus system (PSTS). This can be verified exactly at `N=2`. For a 4D torus `(n_1,n_2,n_3,n_4)` with the anisotropic action above, the Gaussian partition function is `Z(n)=(2pi)^{V/2}/sqrt(det Q_2(n))` up to a universal normalization, where `M=2Q_2` is the integer matrix with diagonal `4N^2+14`, time-bond off-diagonal `-2N^2`, and spatial-bond off-diagonal `-2`. Deterministic modular elimination modulo `p=1000000007` gives
\[
\det Q_2(3,3,3,4)\equiv 404466317,\qquad
\det Q_2(4,3,3,3)\equiv 803832171\pmod{1000000007},
\]
so swapping the time side `4` with a spatial side `3` changes the partition function. As a positive control, the pure spatial swap `(4,3,3,3) vs (3,4,3,3)` gives equal determinants (`803832171` both).

## 4. Verification

A deterministic pure-Python standard-library checker (exact `Fraction` arithmetic, exact Taylor certificates, exact finite arithmetic, and labelled high-precision diagnostics for the trace samples) records `49 PASS / 0 FAIL` and exit code `0`. It certifies:

- exact constants and elementary inequalities (`c=1/8192`, `log 2>1/2`, `216 log 2>108>c`);
- exact Mehler algebra `A=N^2+q/2`, `B=N^2`, `A/B=1+q/(2N^2)` and positive discriminant;
- exact rational verification of `1/(2N)<=omega_0<=omega_k<=4/N` over sample `N`, and `N omega_0 in [1/2,1]`;
- exact finite geometric-series and two-mode trace identities;
- trace samples `X_{10,3}=137.024455`, `X_{20,3}=248.569680`, `X_{10,6}=438.755767`, `X_{20,6}=1093.675642`, `X_{40,10}=6062.676548`, `X_{100,13}=22301.9435`, all `>c`;
- an exhaustive finite scan `N in {4,8,12}`, `3<=T<=N` (`18` cases), minimum `X=37.640820>c`;
- exact modular determinant witnesses for failure of time-space exchange, with a spatial-swap positive control.

## 5. Scope

This is a result about an explicit anisotropic local Gaussian transfer family, not a gauge theory, not a symmetric torus system, and not actual four-dimensional `SU(2)` Yang-Mills theory. Whether a local isotropic symmetric torus system with a uniform positive physical gap forces the tuned-box criterion remains open; the missing input in the present construction is a uniform bound on the number of low-energy modes in a fixed physical energy window (or an equivalent linear-dispersion/spectral-density condition). No claim is made about the actual Wilson tuned-box criterion, mass gap, or any Clay-level statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
