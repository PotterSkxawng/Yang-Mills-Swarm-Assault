# Reflection-Positivity/Curvature Audit and Sharp Obstruction for the 4D SU(2) Wilson Log-Sobolev Route

**Theme:** existence / mass-gap alternate frameworks (reflection positivity, Bakry-Emery, curvature).
**Scope:** actual 4D SU(2) lattice Wilson gauge theory on finite periodic tori at strong coupling; exact finite-lattice computations on `L^4` tori. No continuum limit, mass gap, or Clay-problem theorem is claimed.

## Main results

For the SU(2) Wilson action `S = sum_p (1/2) Tr W_p` on a periodic `L^4` torus, with the unit-sphere metric on `SU(2) = S^3` (so `Ric = 2`):

1. **Sharp Hessian constant (exact finite-lattice theorem).** At the flat connection, the Hessian in a Fourier mode `k` is `-4 [sum_mu sin^2(pi k_mu/L)] |Y|^2`, so `Hess S[Y,Y] <= 4d |Y|^2`, with equality iff `L` is even and `k_mu = L/2` for all `mu` (`4d = 16` in four dimensions). At the checkerboard configuration `U^*(x,mu) = (-1)^{x_1+...+x_{mu-1}}` on `L=4` (all `6 L^4 = 1536` plaquettes equal `-I`) and the rational tangent `Y(x,mu) = sigma(x) a_mu`, `sigma(x) = (-1)^{x_1+...+x_4}`, `a = (e_1, -e_1, e_2, -e_2)` (unit imaginary quaternions), one has `D^*Y = 0` (Gauss law) and `Hess S[Y,Y] = 16 |Y|^2 = 16384` exactly (`|Y|^2 = 1024`).
2. **Exact curvature bound tensor.** For the same pair, `sum_v D_v = 16|Y|^2`, `|H_G|^2 = (4/d)|Y|^2 = 1024`, and `Ric(grad,grad) = 2|Y|^2 = 2048`. Hence the termwise Bakry-Emery curvature bound is `(|H_G|^2 + Ric - beta Hess S) = (3 - 16 beta) * 1024`, vanishing exactly at `beta = 3/16` and negative for `beta > 3/16`.
3. **Audit of the gauge-invariant LSI theorem.** We audited the proof chain of Brandon Yates, *A local identity for the Hessian of gauge-invariant functions and log-Sobolev inequalities in lattice gauge theory* (Zenodo record 25556022, DOI `10.5281/zenodo.25556022`, 22 Dec 2026, CC-BY-4.0, AI-assisted, unrefereed): the local Hessian identity `||Hess f||^2 = ||H_G||^2 + ||Hess f - H_G||^2`, the curvature inequality `Gamma_2(f) >= (1 + 4/d)|grad f|^2 - beta Hess S(grad f, grad f)` for gauge-invariant `f`, the bound `Hess S <= 4d`, and the Bakry-Emery integration-by-parts argument. The constants are consistent: for `0 <= beta < (d+2)/(2d^2)`, `rho = 2 + 4/d - 4d beta > 0` gives an actual-Wilson finite-torus logarithmic Sobolev inequality uniformly in the torus volume,
   `Var(f) <= rho^{-1} E|grad f|^2`, `Ent(f^2) <= 2 rho^{-1} E|grad f|^2`.
   In four dimensions `rho = 3 - 16 beta` and the range is `beta < 3/16` (`d=2: 1/2`, `d=3: 5/18`). No gap or erratum was found in this chain.
4. **Sharp obstruction to mass-gap/continuum use.** (i) The curvature range `beta < 3/16` is sharp for this pointwise bound: `Hess S <= 4d` cannot be improved, and the forced term `|H_G|^2 = (4/d)|Y|^2` is attained at the explicit checkerboard pair. At `beta >= 3/16` the coefficient `rho = 3 - 16 beta` is nonpositive. (This concerns the curvature criterion, not a failure of the LSI itself at larger `beta`.) (ii) For a Wilson loop `f = (1/2)Tr U_gamma` of `ell` links, the LSI gives only `Var(f) <= ell/(ell + rho)`: at `beta = 0`, `4/7` for a plaquette (true Haar variance `1/4`), increasing to `1` as `ell -> infinity`. It gives no exponential clustering, area law, string tension, coherence bound, or mass gap. (iii) The theorem is fixed-spacing strong coupling; the continuum limit requires `beta -> infinity`, so it supplies no weak-coupling/continuum input.

## Relation to earlier reflection-positivity results

Earlier work excludes reflection positivity plus Gaussian domination alone via massless free-scalar witnesses, excludes reflection-positive Gaussian shortcuts to the sharp 1D compressed-SDPI constant (leakage `kappa(1/16,1) = 675/3619 > 1/71`), and establishes product-Gaussian coherence `R_coh <= n'^3` with sharp `C* = 1` only in the non-gauge testbed. The present results add the actual-Wilson strong-coupling side: a genuine finite-torus gauge-invariant LSI with explicit sharp constants, whose curvature range terminates at `beta = 3/16` and which yields no mass-gap or continuum estimate.

## Reproducibility

All finite-lattice results are checked by a pure Python 3 standard-library script using exact rational arithmetic (`fractions.Fraction`), deterministic and reading no files or network. It checks the SU(2) commutator and Ricci constants, thresholds and comparator chain, the 1536-plaquette checkerboard configuration, Gauss law at every vertex, exact Hessian values `+16384` (checkerboard) and `-16384` (flat), the termwise curvature bound at `beta = 0, 1/16, 1/15, 3/16, 19/100`, rational flat-symbol maxima for `L = 3,4,6`, and the Wilson-loop bound. It reports `52 PASS / 0 FAIL` in about five seconds.

**Credit:** the LSI theorem and its proof are due to Brandon Yates (Zenodo records 25556022 and 25558250, CC-BY-4.0); the exact finite-lattice quaternion computations, symbol derivation, and sharpness obstruction above are independent. **Open:** actual 4D SU(2) Wilson mass gap, continuum limit, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
