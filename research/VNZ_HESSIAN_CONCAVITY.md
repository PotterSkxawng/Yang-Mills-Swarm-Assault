# Concavity and exact Weyl-cell range of the constant-mode holonomy potential V_nz

**Labels:** `PROVED` (analytic concavity theorem + certified outward-rounded interval Hessian certificate; inherited exact chart-gluing facts); `PROOF SKETCH WITH GAPS` / `OPEN` (compact-quotient analytic transfer below beta=0.21); `OPEN` (actual 4D SU(2) Wilson Yang-Mills (B°)/(B_tun)/E, flux/twist spectra, mass gap). All results concern the reduced continuum one-loop holonomy potential on the fundamental Voronoi cube of the centre lattice. No actual 4D SU(2) Wilson theorem and no continuum mass-gap statement is claimed.

**Summary.** We prove that `V_nz(d)=U_1l(d)-2*pi*|d|` is strictly negative on the punctured fundamental Voronoi cube `[-1/2,1/2]^3\\{0}` and vanishes at `0`. The proof combines an exact Ewald/heat-kernel identity, which cancels the linear cusp at the origin and displays `V_nz` as smooth on the whole cube, with an analytic Hessian and a certified negative-definiteness proof on the Weyl alcove `0<=z<=y<=x<=1/2`. The certified Hessian negative definiteness is obtained by strict diagonal dominance of `-Hessian(V_nz)` in outward-rounded 35-digit Decimal interval arithmetic over a finite dyadic cover (`1742` leaf boxes, certified minimum diagonal-dominance row margin `0.004129656282791474819862673854 >0`, zero failures), with explicit geometric tail bounds (`0.00817` and `0.11626` per Hessian entry), exact Machin pi bounds, a machine-readable certificate, and 12/12 deliberate corruption tests rejected (verification summary `15 PASS / 0 FAIL`). Concavity plus `V_nz(0)=0`, `grad V_nz(0)=0` yields `V_nz(d)<0` for all `d!=0`, upgrading the previously numerical Weyl-cell range `[-3.374903942,0]` to the proved exact range `[-Omega_nz,0]` with `Omega_nz=sqrt(3)*pi-2.066494150941561742...=3.374903941761...`.

## 1. Ewald identity and Hessian

With `U_1l(d)=pi^{-2} sum_{m!=0} (1-cos(2*pi*m.d))/|m|^4`, splitting the heat-kernel integral at `s=pi` and using Poisson summation for `s<pi` gives the exact identity

`V_nz(d)=t1(d)-h(pi|d|^2)+sum_{n!=0}[g(pi|n|^2)-g(pi|n+d|^2)]`,

where `t1(d)=pi^{-2} sum_m (1-cos(2*pi*m.d)) e^{-pi M}(1+pi M)/M^2`, `M=|m|^2`; `g(z)=2e^{-z}-2sqrt(pi z)erfc(sqrt z)`; `h(z)=2(e^{-z}-1)+4zE(z)` with `E(z)=int_0^1 e^{-z t^2}dt`. The `n=0` term combines with `-2*pi*|d|` into `-h(pi|d|^2)`, which is smooth at `d=0`; `V_nz` is smooth on the cube, `V_nz(0)=0`, `grad V_nz(0)=0`.

Differentiating gives
`H_t1[i,j]=4 sum_m m_i m_j cos(2*pi*m.d) e^{-pi M}(1+pi M)/M^2`,
`H_h[i,j]=4*pi^2 h''(pi|d|^2)d_i d_j+2*pi h'(pi|d|^2)delta_ij`,
`H_img[i,j]=sum_{n!=0}[4*pi^2 g''(pi|x|^2)x_i x_j+2*pi g'(pi|x|^2)delta_ij]`, `x=n+d`,
and `Hessian(V_nz)=H_t1-H_h-H_img`. Using `g'(z)=-2 int_1^infty e^{-zt^2}dt`, endpoint monotone enclosures and the erfc asymptotic remainder bound, together with explicit tails `|H_t1 tail|<=0.0081687621990363016`, `|H_img tail|<=0.11625766228246660` per entry, make every Hessian interval rigorous.

## 2. Certified global concavity

`V_nz` is invariant under signed coordinate permutations (`B_3`, order 48), so Hessian inertia is determined on the Weyl alcove `T={0<=z<=y<=x<=1/2}`. On each axis-aligned dyadic box in `T`, interval arithmetic encloses all Hessian entries. If
`margin(B)=min_i(-H_ii^upper - sum_{j!=i} max|H_ij|)>0`
then `-Hessian(V_nz)` is strictly diagonally dominant with positive diagonal on `B`, hence positive definite, so `Hessian(V_nz)` is negative definite on `B`. An adaptive dyadic cover certifies strictly positive margin on every leaf intersecting `T` (`1742` leaves, zero failures, minimum margin `0.004129656282791474819862673854 >0`). The certificate is independently recomputed and its constants, dyadic cover, and margins are checked; deliberate tampering with boxes, constants, pi bounds, precision, criterion, or counts is rejected (`15 PASS / 0 FAIL` in verification, including all 12 corruption tests).

Therefore `V_nz` is strictly concave on `[-1/2,1/2]^3`. Since `V_nz(0)=0` and `grad V_nz(0)=0`, `V_nz(d)<0` for every nonzero `d` in the cube. The exact minimum is at the corner `d=(1/2,1/2,1/2)`: `V_nz(1/2,1/2,1/2)=Omega_1l-sqrt(3)*pi=-Omega_nz`, `Omega_1l=2.066494150941561742...`, `Omega_nz=3.374903941761...`.

## 3. Chart gluing and compact transfer

Exponential coordinates identify the open chart `||v_i||<pi` with `SU(2)^3` minus the `-I` strata, and the boundary sphere `||v_i||=pi` collapses to `-I` since `exp(i*pi*n.sigma)=-I` for every unit `n`. On `|v_i|<=pi/2` the Haar-to-flat density ratio per SU(2) factor is `(sin r/r)^2>=4/pi^2`, so the triple ratio is `>=64/pi^6` (certified in `(0.0664,0.0666)`). These chart-gluing facts are `PROVED` (inherited and re-checked). The flat-chart Laplacian is not the Laplace-Beltrami operator of the glued compact quotient; an explicit-constant analytic compact-quotient transfer below beta=0.21 remains `PROOF SKETCH WITH GAPS / OPEN` and is not claimed here.

## 4. Scope and reproducibility

All statements apply to the reduced continuum one-loop zero-mode holonomy potential `V_nz` on the fundamental Voronoi cube. They do **not** establish actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, nonperturbative `V_eff`, flux/twist gaps, or a continuum mass gap, which remain `OPEN`.

The certificate is generated and verified by pure Python 3 standard-library, deterministic code using outward Decimal interval arithmetic; the accompanying JSON records precision 35, exact Machin pi bounds `[3.1415926535897932384626433832795028, 3.1415926535897932384626433832795029]`, truncation `R_T1=1, N_IMG=1`, explicit tails `0.0081687621990363016` / `0.11625766228246660`, criterion, maximum depth, and every leaf box.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
