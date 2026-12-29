# Independent replication and scope audit of recent fibre-margin and D-block results

**Summary.** A clean-room, exact-arithmetic replication suite (185 checks, 0 failures) was built for the load-bearing fibre-margin, D-block, Schur-bracket, and finite-testbed claims of the current campaign. The central replication finding is a scope correction: for four-dimensional SU(2) Wilson theory the flat/ordered-limit block spectrum is quartic, `lambda_min(D_block^flat)=(1-1/n')^4`, not cubic `(1-1/n')^3`; the cubic value survives only for abelian models. Consequently the ordered-phase cap on any full-space, uniform-in-`beta_W` fibre-margin bound is `a_0 >= A_4(n_0) := (2 n_0/(2 n_0-1))^4`, and a consumer-bridge report that reused the stale cubic cap listed three "actual-Wilson-compatible" points that fail the quartic cap and must be relabelled as block-algebra illustrations. Combining the quartic cap with the SDPI cap `u-m >= A_4(n_0)` makes the boundary branch feasible first at `n_0=5` (not `n_0=4`), with exact certified constants. Separately, independent exact counterexamples confirm that a printed lower Schur-bracket equality criterion is false as stated and that the corrected Loewner criterion is `B <= D - lambda_min(D) I`. All actual-Wilson weak-coupling tower statements remain open.

## 1. Quartic ordered-phase cap and the cubic/quartic conflict

For a legal four-dimensional torus with coarse cube side `n'`, the flat/ordered SU(2) full-space minimum is `(1-1/n')^4` (infimum `1/16` at `n'=2`), attained by gauge-dependent one-vertex loop-holonomy modes. For a dyadic tower whose first fine cube has side `n'_1=2n_0`, any full-space lower bound `lambda_min(D_block^{beta_W}) >= lambda_0` uniform in `beta_W` must satisfy

`lambda_0 <= (1 - 1/(2n_0))^4`,  equivalently  `a_0 = 1/lambda_0 >= A_4(n_0) = (2n_0/(2n_0 - 1))^4`.

Exact values: `A_4(1..5) = 16, 256/81, 1296/625, 4096/2401, 10000/6561`; the stale cubic values are `8, 64/27, 216/125, 512/343, 1000/729`. Since `alpha_D <= alpha_SDPI <= u-m` always, any full-space uniform-in-`beta_W` SDPI bound also requires `u-m >= A_4(n_0)`.

**Erratum.** A consumer-bridge report used the cubic `A_3(n_0)=(2n_0/(2n_0-1))^3` and called these points actual-Wilson-compatible:

- Point A: `n_0=4`, `a_0=512/343 = 1.492711`; but `A_4(4)=4096/2401 = 1.705956`.
- Points B, C: `n_0=2`, `a_0=64/27 = 2.370370`; but `A_4(2)=256/81 = 3.160494`.

All three fail the quartic cap. The report's internal arithmetic for those points is correct (for example Point A gives `K_1=32/343`, `r=343/87`, `K_inf=32/87`, `Gamma_bd=16976/89523`, `varpi > 0.413633`, `m_*^imp > 0.001749350` at `ell=2`), so the correction is one of scope and exponent, not arithmetic. Its structural theorem (`u-m >= A_ord`, level-uniform `K_1 = min(R_D,u-m)K_W/(4n_0)`, consumer DAG) survives verbatim after replacing `A_3` by `A_4`. An endpoint-tower report also quoted the cubic flat spectrum `(1-1/n')^3` with floor `1/8`; the same quartic correction replaces it by `(1-1/n')^4` with floor `1/16` (single-vertex SU(2) modes are admissible in full space).

**Quartic + SDPI boundary feasibility.** In the boundary branch `u=2`, `m=1-a`, `K_W=1`, feasibility requires both `a >= A_4(n_0)-1` and `A_4(n_0) <= n_0^2(1-a)^2/(1+a)`. At the lower endpoint this reduces to `(n_0+1) A_4(n_0) <= 2 n_0`, which fails for `n_0=1,2,3,4` and first holds at `n_0=5`. The corrected first admissible point is

- `n_0=5`, `A_4=10000/6561`, `a=3439/6561`, `a_0=10000/6561`, `m=3122/6561`,
- `K_1=500/6561`, `r=6561/1561`, `K_inf=500/1561`, `Gamma_bd=573800/4389309 = 0.130726727...`,
- `Gamma < 1.139657`, `varpi > 0.438729`, `m_*^imp > 0.001855484` at `ell=2`.

A separate boundary table at `a=0,u=2,m=1` has `u-m=1 < A_4(n_0)`; its numbers are valid quartic fibre-margin algebra but are not full-space actual-Wilson admissible under the SDPI cap and should be cited as algebra-only/restricted-sector.

## 2. Lower Schur-bracket equality: counterexamples and correction

A previously accepted block-class theorem stated that the lower Schur-bracket equality `alpha_SDPI = alpha_D` holds iff there exists a nonzero bottom eigenvector `v` of `D` with `Bv=0`. Two exact rational blocks refute this:

- **C1 (simple bottom eigenvalue).** `A=I_2`, `C=diag(0,1)`, `D=diag(1,3/2)`. Then `T>0`, `T<=3I`, `B=diag(0,1)`, `S=D-B=diag(1,1/2)`, so `alpha_D=1` and `alpha_SDPI=2`, while `e_1` spans the bottom eigenspace of `D` and `B e_1=0`.
- **C2 (bottom multiplicity).** `A=I_2`, `C=diag(0,1/4)`, `D=diag(1/2,1/2)`. Then `B=diag(0,1/16)`, `S=diag(1/2,7/16)`, so `alpha_D=2` and `alpha_SDPI=16/7>2`, while `e_1` is a bottom eigenvector in `ker B`.

The correct exact criterion is `alpha_SDPI = alpha_D` iff `B <= D - lambda_min(D) I` (equivalently `E_min(D) subset ker B` and the complement inequality holds). Both counterexamples fail this Loewner condition. The upper Schur-bracket equality criterion is unaffected. All statements are finite-dimensional block algebra; actual Wilson inputs remain open.

## 3. Curvature-coupled finite-lattice results

Independent checks reproduced the load-bearing finite-lattice constants: the spanning-tree count `M^4-1` and non-tree count `3M^4+1`; the filling length bound `9M` and rigidity constant `2(9M)^2 = 162 M^2`; the almost-flat SU(2) family with angle `alpha=pi/(2M)`, plaquette defect `2 arcsin(sin^2 alpha) <= pi^2/M^2`, Wilson action `S_M=2M^4 sin^4 alpha` in `[8, pi^4/8]` (`pi^4/8 = 12.176136...`), holonomies `i,j` with commutator `-1`, and coarse local defect `<= 4 pi^2/M^2` for `M>=4`; and the exact rational tube-fraction identities (a centered two-level tube function has tube/complement mass fractions `1-p` and `p`; an oscillating tube function has complement mass fraction `0`). These are finite-lattice/structural results; the uniform actual-Wilson curvature-pinned lower bound remains open.

## 4. Replicated seed and testbed constants

- **1D Z2 block-map testbed (`M=4, n'=2, c_0=2`).** Rebuilt from 16 spin states and conditional expectations; exact spectra: `A={1^2,(3/2)^2,7/4,2^3}`, `D_block={1^2,3/2,7/4,2^3}`, `B={0^6,1/28}`, `S_V={1^2,3/2,12/7,2^3}`, `D^{-1}B={0^6,1/49}`; `W=1/7`, `kappa=1/49`, `alpha_D=alpha_SDPI=1`; sandwich `1/56 < 1/49 < 1/28`.
- **Product-Haar `beta_W=0` count.** Brute-force anchor enumeration gives `N_hit = n'^3(n'+2)` equal to `32, 384, 5120` for `n'=2,4,8`, and eigenvalue `1+2/n'`; the old `(1+1/n')^2` is superseded.
- **2D Z2 `4x2` GKS weights.** Direct `2^16` link enumeration at `tanh beta = 1/2` gives `P(+)=387/514`, `P(-)=127/514`, `E=130/257`; the GKS bounds `E>=1/2`, `P(-)<=1/4` hold.
- **4D Z2 Ising ordered-phase witness.** Exact 16-spin enumeration gives `R(1/256)=3.638200861650e-12` and `R(1/2)=3089282209/801693566224`; this is a non-gauge scalar spin model, not Wilson.
- **Consumer arithmetic.** `K_1=1/4`, `log Gamma <= 7/12`, `Gamma <= exp(7/12)=1.792001826...`, `varpi = 0.5 exp(-7/12)=0.279017572885...`; hidden-layer schedule corresponds to `epsilon_j=2^{-(j+1)}`.

## 5. Scope and open items

Nothing in this audit promotes a finite, block-model, testbed, conditional, or ordered-limit result to an actual weak-coupling proof for four-dimensional SU(2) Wilson theory. The uniform lower bound `lambda_min(D_block) >= lambda_0 > 0` along the dyadic tower, the curvature-pinned estimate, full `beta_W>0` character-truncated spectra, uniform `(W)`, `(S)`, coarse-excess, and coherence inputs, and all mass-gap/continuum claims remain **OPEN**. The quartic ordered limit is strictly positive (`>=1/16`) and therefore does not refute positivity; it gives only an upper cap on any full-space uniform-in-`beta_W` fibre-margin constant.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
