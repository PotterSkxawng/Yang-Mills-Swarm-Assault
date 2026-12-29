# Certified compact-quotient holonomy window for the canonical lift and exact chart-gluing constants

**Scope.** Reduced constant-holonomy (commuting) one-loop torus model on the compact quotient `SU(2)^3/SO(3)_Ad` with the canonical bounded centre- and `SO(3)`-invariant lift `W_c(V)=sum_{i<j} sin^2 r_i sin^2 r_j sin^2 gamma_ij in [0,3]`, together with exact rational chart-gluing constants on the exponential chart. No actual four-dimensional `SU(2)` Wilson-lattice `(B°)`/`(B_tun)`/`E`, flux-gap, nonperturbative effective-potential, or continuum mass-gap statement is claimed; those remain open.

**Setup and theorem.** Let `H_free(beta)=-(4 beta)^{-1} Delta` on `M=SU(2)^3/SO(3)_Ad` (unit-radius product metric). Its Peter-Weyl eigenvalues are
`E_n(beta)=E(n)/beta`, `n=(n_1,n_2,n_3) in Z_{>=0}^3`,
`E(n)=(n_1(n_1+2)+n_2(n_2+2)+n_3(n_3+2))/4`, with multiplicity
`d(n)=dim End_{SU(2)}(V_{n_1/2} tensor V_{n_2/2} tensor V_{n_3/2})`.
The ground state is `n=0` with `E=0`, `d(0)=1`. Put
`Theta(beta)=sum_{n != 0} d(n) exp(-E(n)/beta)` and `theta(H)=sum_{j>=1} exp(-(E_j(H)-E_0(H)))`.
For `H(beta)=H_free(beta)+beta W_c+U`, with `U` bounded, `SO(3)`-invariant and oscillation `Omega=sup U-inf U`, Weyl's inequalities give
`theta(H(beta)) >= exp(-(3 beta+Omega)) Theta(beta)`.
Hence `(B°)` (`theta<=delta`) fails whenever `Omega < Omega_c(beta) := log(Theta(beta)/delta)-3 beta`. Since every excited energy satisfies `E(n)>=3/4`, `Omega_c'(beta)=<E>_beta/beta^2-3 >= 3/(4 beta^2)-3 > 0` on `(0,1/2)`, so `Omega_c` is strictly increasing on `(0,1/2]`.

**Certified results (exact rational arithmetic).** With `delta=e^{1/8192}-1=1.2207776338377108e-4...` and explicit Taylor-series enclosures for `exp(-E(n)/beta)` (dropping only positive terms), exact rational inequalities establish:
- `Omega_c(19/250)>0` (numerical `0.013145249`), `Omega_c(441/5000)>1.34` (numerical `1.341867543`), `Omega_c(21/100)>5.9` (numerical `5.966731639`), `Omega_c(1/2)>7.1` (numerical `7.653397283`), and `Omega_c(1)>7.79` (cross-check; certified trace lower bound `5.98568647023...`).
- By monotonicity, `Omega_c(beta)>0` for all `beta in [19/250,1/2]=[0.076,0.5]`: with `U=0`, `(B°)` fails throughout this interval, extending the compact-model failure threshold from `beta=1` down to `0.076`.
- By monotonicity, `Omega_c(beta)>1.34` for all `beta in [441/5000,1/2]=[0.0882,0.5]`, in particular on `[0.0882,0.21]`: every bounded `SO(3)`-invariant added potential with oscillation `Omega<1.34` still violates `(B°)` uniformly on that window.

**Consequence for compact transfer.** The flat-chart Ritz operator with the unbounded flat potential `W(V)=sum_{i<j}|v_i x v_j|^2` does not define a compact-quotient Hamiltonian: flat `W` is neither centre-invariant nor continuous at the collapsed boundary `|v_i|=pi`, and the flat Laplacian differs from the compact Laplace-Beltrami operator by the unbounded radial drift `2(cot r-1/r) -> -2/(pi-r)`. The direct compact-quotient Weyl-plus-Peter-Weyl bound above settles the compact-model `(B°)` question on `[0.0882,0.21]` (and `[0.076,0.5]` at zero added potential) for the canonical compact lift `W_c` without requiring any flat-chart Ritz transfer.

**Exact chart-gluing constants.** In exact rational arithmetic: per `SU(2)` factor on `r<=pi/2`, `(sin r/r)^2 >= 4/pi^2 in (0.40528,0.40529)`; chart-normalized triple lower bound `64/pi^6 in (0.066570,0.066571)` and literal unnormalized density lower bound `8/pi^12 in (8.655e-6,8.656e-6)`; radial drift `2(cot r-1/r)|_{r=pi/2}=-4/pi in (-1.273240,-1.273239)`; and the exact collar bound `2(cot r-1/r) < -7/(4(pi-r))` for `0<pi-r<=1/2`, proving unboundedness at the collapsed boundary. Exponential boundary collapse `exp(i pi n.sigma)=-I` is the exact identity `cos pi=-1`, `sin pi=0`.

**Global flat-chart sign (cited certified input).** An independent outward-rounded interval Hessian certificate (1742 dyadic leaf boxes, minimum diagonal-dominance margin `0.004129656282791474819862673854>0`, 15/15 verification checks including 12 rejected corruptions) proves `V_nz(d)<0` for every nonzero `d in [-1/2,1/2]^3` with `V_nz(0)=0` and exact range `[-Omega_nz,0]`, `Omega_nz=sqrt(3)pi-Omega_1l=3.374903941761...`.

**Reproducibility.** All certificates use pure Python 3 standard-library exact rational arithmetic, deterministic and self-contained; the compact-window verifier passes 16/16 checks (including 15 rejected corruptions) and the chart-gluing verifier passes 14/14 (including 13 rejected corruptions).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
