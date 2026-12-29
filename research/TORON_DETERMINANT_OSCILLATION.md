# Nonzero-momentum resonances and unbounded oscillation of finite-box adjoint determinants

**Scope.** Finite-box 3D periodic adjoint lattice Hessian with constant `SO(3)` links, exact rational arithmetic. This is a finite-box model result, not an actual 4D `SU(2)` Wilson theorem; actual 4D Wilson targets and the continuum nonperturbative determinant remain open.

## Summary

For constant rational links `R_1,R_2,R_3 in SO(3)` on a periodic `L^3` lattice, define
\[
H_m(k)=(6+m)I-\sum_{j=1}^3\bigl(e^{ik_j}R_j+e^{-ik_j}R_j^T\bigr),\qquad k_j=\frac{2\pi n_j}{L},
\]
and let `D_{m,L}^{nz}(R)` be the product of `det H_m(k)` over all nonzero Fourier modes `k != 0` (removing the constant global gauge block). Let `I` denote the trivial links and `P=diag(-1,-1,1)` for all three links.

**Exact theorem.** For every even `L` and every `m>0`,
\[
\frac{D_{m,L}^{nz}(I)}{D_{m,L}^{nz}(P)}=\left(\frac{12+m}{m}\right)^2=\left(1+\frac{12}{m}\right)^2.
\]
Hence the holonomy oscillation of the logarithm obeys
\[
\operatorname{osc}(\log D_{m,L}^{nz})\ge 2\log\!\left(1+\frac{12}{m}\right),
\]
and the standard one-loop half-normalised contribution `U=(1/2)log D_{m,L}^{nz}` has oscillation at least `log(1+12/m)`, which diverges to `+∞` as `m -> 0+`.

**Resonant mechanism.** At `P` and `k=(pi,pi,pi)` (a grid point for even `L`), the massless block is `diag(0,0,12)` with kernel `span(e_1,e_2)`; for `m>0` its eigenvalues are `m,m,12+m`, producing a factor `m^2(12+m)` and a `2 log m` divergence in `log D^{nz}(P)`. At `I`, all nonzero-momentum blocks stay positive at `m=0`.

**Exact certificate.** At `m=1/1000`, the exact ratio is
\[
D_{1/1000,L}^{nz}(I)/D_{1/1000,L}^{nz}(P)=12001^2=144024001
\]
for `L=2` and `L=4` (verified by direct exact rational evaluation, and for all even `L` by the theorem). Exact rational series lower bounds give
\[
\tfrac12\log(144024001)=\log(12001)=9.392745258631\ldots
\]
which exceeds both accepted toron added-potential allowances: the flat-chart allowance `>6.543111` and the compact-quotient allowance `>7.79` (numerical `7.800223`). At `m=1/100`, `log(1201)=7.090909822...` lies between the two allowances; at `m=1`, `log(13)=2.564949357...` lies below the narrower zero-mode benchmark `3.374903941761`.

## Consequence

A natural nonperturbative Ad-invariant adjoint determinant cannot in general be absorbed as a bounded `SO(3)`-invariant added potential with a mass-independent oscillation `Omega` inside the accepted toron allowances. The one-loop oscillation is unbounded as `m -> 0+` for every fixed even `L`, and at `m=1/1000` already escapes both `7.800223` and `6.543111`. Any treatment inside the bounded-potential control theorems must fix a mass regulator or subtract resonant soft modes; such choices are non-canonical. This does not prove that the small-mass determinant lifts or restores any spectral bound, and makes no actual 4D `SU(2)` Wilson or continuum mass-gap claim.

## Values

| mass `m` | exact ratio `D^{nz}(I)/D^{nz}(P)` | half-normalised lower bound `log(D(I)/D(P))/2` |
|---:|---:|---:|
| `1/1000` | `144024001 = 12001^2` | `9.392745258631...` |
| `1/100` | `1442401 = 1201^2` | `7.090909822079...` |
| `1/10` | `14641 = 121^2` | `4.795790545596...` |
| `1` | `169 = 13^2` | `2.564949357461...` |
| `10` | `121/25` | `0.788457360364...` |

The computation uses exact rational Gaussian arithmetic and rational series bounds for logarithms and exponentials with only the Python 3 standard library; all 42 checks pass.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
