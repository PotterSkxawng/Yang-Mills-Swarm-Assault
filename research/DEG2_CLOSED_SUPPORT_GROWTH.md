# Repair of the degree-2 closed-support growth bound and exact `B_deg2` certificate

**One-line summary.** A canonical boundary-link completion proof repairs the degree-2 closed-support growth bound `N_n <= 6*5^{n-1}` used by the embedded strong-coupling multi-sheet tail, restoring the exact `B_deg2 <= 1.538812106e-5` certificate at `beta = 0.539` while the unrestricted support count remains false.

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, restricted to the embedded all-degree-2 closed-support sector. No actual 4D SU(2) Wilson weak-coupling, crossover, mass-gap, continuum, or Clay claim is made; no seam/mixed-`k` or mixed-degree all-order tail is claimed.

## Opening and result

A previous exact count claimed that the number of connected plaquette supports of size `n` through a fixed lattice link in `Z^4` is at most `6*5^{n-1}`. A red-team enumeration showed this literal statement is false: unrestricted connected supports number `6, 105, 2282, 53928` for `n=1..4` versus claimed bounds `6, 30, 150, 750`, leaving the degree-2 weighted-tail derivation without a valid support-growth step.

The needed class is smaller: connected supports whose every lattice link is contained in exactly two plaquettes of the support (all-degree-2 closed supports). For this class the bound is true and provable.

**Theorem (restricted closed-support growth).** Let `N_n` be the number of connected `n`-plaquette supports through a fixed lattice link in `Z^4` whose every lattice link lies in exactly two plaquettes of the support. Then for every `n >= 6`,
\[
N_n \le 6\cdot 5^{n-1},
\]
and moreover `N_n = 0` for `1 <= n <= 5`, while `N_6 = 12`.

**Proof sketch.** Root the support at one of the 6 plaquettes containing the fixed link. Repeatedly choose a deterministic boundary link (a link of current incidence degree 1) and add the unique second incident face from the final support. Because a lattice link lies in exactly 6 unit plaquettes, there are at most 5 candidates for the added face at each step. This preserves inclusion in the final support and degree <= 2; it reaches the full support in `n-1` steps. The choice sequence reconstructs the support uniquely, giving `N_n <= 6*5^{n-1}`. Exhaustive deterministic branching certifies `N_1=...=N_5=0` and `N_6=12` (the 12 unit-cube boundaries through the fixed link).

**Why the unrestricted counterexample stands.** The `6,105,2282,53928` enumeration concerns unrestricted connected supports (two plaquettes sharing an edge already leave boundary links of degree 1), not the all-degree-2 closed class. The literal unrestricted support-count statement remains false and is not used here.

## Exact degree-2 tail certificate

For a connected all-degree-2 closed support of `n` plaquettes, all plaquettes share one sheet number `k >= 2` and the summed multi-sheet weight is bounded by `4 h_k^n`, with
\[
h_k = \rho(k)\left(\frac{2^k}{k+1}\right)^2,\qquad
\rho(k)=(k+1)\frac{I_{k+1}}{I_1}\frac{(2k-1)!!}{k!\,2^k}.
\]
Using the repaired support count and summing over `n >= 6` gives
\[
B_{\mathrm{deg2}}(\beta)
\le \frac{24}{5}\sum_{k\ge 2}\frac{(5h_k)^6}{1-5h_k},
\qquad 5h_k<1.
\]

Exact rational Bessel enclosures (outward bounds, 24 explicit `k`-terms plus a geometric tail for `k >= 25`) certify at `beta = 539/1000`:

- `sum_{k=2}^{24} h_k = 0.028462241012315` (outward upper; exact rational in the machine certificate),
- `5 * sum h_k = 0.142311205061575 < 1`,
- `B_deg2 <= 1.538812106141575e-05` (exact rational upper; tail `<= 1.404e-148`, `k=2` contributes `0.9999799096` of the bound),
- hence `B_deg2 < 1.539e-5` and `B_deg2 < 4.29354e-4` (the quoted `0.539` old-row margin).

Informational exact upper bounds at consumer couplings: `B_deg2 <= 2.2374363045e-05` at `beta = 556/1000`, and `<= 2.2447251381e-05` at `beta = 55615/100000`.

## What changes and what remains open

- **Restored:** the embedded all-degree-2 multi-sheet weighted-tail bound at `beta = 539/1000` is again proved, with the same numerical constant as in the original theorem; the degree-2 closed-support growth step is now valid.
- **Unchanged:** the unrestricted `6*5^{n-1}` support-count claim remains a counterexample; any argument needing unrestricted support counts still fails.
- **Still open:** full strong-coupling certificate rows at `beta = 0.539-0.5402` retain other open inputs (finite-shell completeness, quoted higher shells, weighted seam/mixed-`k` tail); weighted seam/mixed-`k`/mixed-degree all-order tails, crossover, and all actual 4D SU(2) Wilson targets remain open.

## Reproducibility

An accompanying pure Python 3 standard-library script uses exact integers and `fractions.Fraction` only. It certifies the canonical boundary-link enumeration (`N_1..N_5=0`, `N_6=12`), reproduces the unrestricted counterexample counts `(6,105,2282,53928)`, verifies small degree-2 link weights, computes the exact `B_deg2` Bessel certificate at `beta = 539/1000` and the informational consumer-coupling bounds, and audits scope labels.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
