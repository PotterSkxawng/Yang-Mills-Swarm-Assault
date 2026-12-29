# Legal-torus action-2 exclusion, support rigidity, and truncated Stokes-prefactor classification through order 32

## What is proved

1. **Legal-torus target and isolated failing lemma (conditional theorem).** On every four-dimensional periodic torus with all side lengths at least 8, the target statement is: every critical point of the SU(2) Wilson action has action different from 2. This statement is reduced to one open lemma: the general noncentral-curvature critical sector. The sectors with plaquette trace at most 1/2, finite-subgroup links, projective-flat curvature, common maximal-torus links on cubic tori, and constant flux on legal anisotropic tori are all excluded. No uniform positive gap around 2 can exist: an explicit periodic layered critical family on legal anisotropic tori attains actions straddling 2 and tending to 0.
2. **Action-2 support rigidity (proved, SU(2)).** If an SU(2) configuration on a torus with all sides at least 3 has Wilson action exactly 2, then no plaquette is minus the identity, the noncentral plaquette set is nonempty with at least six elements, each noncentral contribution is positive and sums to 2, and the mean trace weight is at least 2/3. A single-link defect with weight 2/3 attains action 2 but is not critical (exact gradient component 2 times the square root of 5), showing why criticality is the essential missing input.
3. **Exact Stokes-prefactor classification through order 32 (proved, finite formal algebra).** Using the exact 23-monomial cost-at-most-18 coefficient ledger, exact rational arithmetic gives new coefficients Q_25 through Q_32. The sign pattern persists: Q_0 through Q_14 negative, Q_15 positive, and Q_r has sign (−1)^(r+1) for 15 at most r at most 32; all coefficients through order 32 are nonzero. Exact Sturm sequences show every truncated lateral-jump prefactor P_N for 1 at most N at most 32 is squarefree, with exactly one positive real root for N in {1,3,5,7,9,11,13} and zero positive real roots for every even N from 2 to 32 and every odd N from 15 to 31. Consequently the truncated prefactor is strictly negative for all positive inverse coupling in those zero-root cases, while at odd orders 1 through 13 it changes sign at a positive value of the inverse coupling.

## Scope

All results are exact finite-lattice statements or exact rational formal-Borel algebra for the finite lattice one-step coarse-plaquette activity. They are not theorems about the continuum four-dimensional SU(2) Wilson theory. Actual-Wilson existence, mass gap, and the (H2)/H1/BP_loc/O4c/Wall-II targets remain open; the missing hypotheses are listed in the report.

## Reproducibility

Pure Python 3 standard library, deterministic, no network. The exact rational jet computation, exact Sturm root counting, and sixteen passing corruption-control checks run from the companion scripts; the check log ends with sixteen passes and zero failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
