# Sharp-time fields in the Wilson reconstruction chain: source map, five ranked attacks, and external no-transfer register

## Summary

The open `SHARP_TIME` leaf of the current constructive Wilson reconstruction graph is the input that feeds `WIGHTMAN_ALL <- {E1_FRAME, SHARP_TIME}`. This note line-locks its exact content in the primary source (Smith, Theorem 11.5, sec. 10: equal-time values away from spatial coincidences by time smoothing; explicit disclaimer that this proves neither restriction across spatial coincidences nor individual sharp-time operator fields), records the accepted scope split `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`, and lists five concrete, credited attacks. No external artifact closes the actual 4D SU(2) Wilson case; every actual-Wilson target remains open.

## 1. Exact leaf position and split

- **Graph position.** In the canonical 41-node/16-rule consumer graph, `WIGHTMAN_ALL` has seven minimal bundles of sizes `[11,11,11,11,11,13,15]` and 25 minimal cuts; the shortest bundle is the five-leaf OS base `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}` plus one E-route leaf, `I2`, and `{AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`. The shortest OS-plus-gap chain has six leaves and does not contain `SHARP_TIME`. The leaf is therefore load-bearing for full-field Wightman content, not for the numerical gap predicate.
- **Statement-locked bundle.** The statement-locked full-Wightman bundle has 11 open leaves `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`; it uses the terminal clustering hypothesis `E_HYP`, not the finite-box seed `E_WILSON`.
- **Source lock.** The reconstruction theorem proves equal-time values away from spatial coincidences and explicitly disclaims spatial-coincidence restriction and individual sharp-time operator fields. The sufficient extra hypothesis is an equal-time extension across spatial coincidences plus a time-restriction/domain estimate.
- **S-07R split.** `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`: individual sharp-time operator fields for dictionary fields (not a Wightman axiom; false for composites in the model class) and equal-time/spatial-coincidence contact extension plus time-zero domain/compactness estimate (the genuine actual-Wilson residual). Both remain open for actual Wilson.

## 2. Top five concrete attacks

1. **Exact theorem, quantifiers and `O_s` sharp-time obstruction.** Keep the exact actual-Wilson theorem statement and quantifier ledger, the distributional Wightman transfer from covariance/OS inputs, and the actual-Wilson scalar curvature density equal-time scaling-degree obstruction (`|x-y|^{-8}` non-integrable, contact ambiguity); isolate the quantifier-swap gap and the failing contact/dimension lemmas. Credits: Smith sec. 10; earlier report (checks 69/0), earlier report (checks 57/0).
2. **Transfer-matrix boundary-vector criterion and missing estimate `(ST-B)`.** On the finite lattice, time-zero gauge-invariant loop fields are bounded multiplication operators on `L^2(mu_0)`, the OS form is positive, and the transfer matrix has a simple vacuum and positive finite-volume gap. A sharp-time vector exists iff time-smeared vectors converge in the OS Hilbert space iff the boundary norm is finite. The missing continuum input `(ST-B)` is a uniform time-zero boundary compactness / `L^2(mu_0)` bound along the scaling sequence. Credits: earlier report.
3. **Sharp-time threshold for composite Wick powers and generalized free fields.** For the massive free 4D scalar, `:phi^k:` (`k>=2`) and `:pi^2:`, `T_00` have infinite sharp-time Fock norm for every nonzero spatial test function; the model satisfies the OS/Wightman axioms, O(4) covariance, clustering and a unique vacuum, so there is no reflection-positivity violation, only a domain loss. The corrected exact certificate is the identity `4R^3 - R(R+c)^2 = R(R-c)(3R+c) >= 0` for `R >= c = m+1/4`, giving inner integral at least `(pi/3)R -> infinity`. (A previously circulated card mis-bound the massless E4 witness `1/2323240 > 6/13997521` from a different lemma to this sharp-time claim; that erratum is corrected.) For 4D generalized free fields with spectral weight `(s-m^2)^(-alpha) theta(s-m^2)`, sharp-time fields exist iff `1/2 < alpha < 1`, with sharp logarithmic divergence at `alpha=1/2`. Credits: earlier report; earlier report (checks 45/0); earlier report (checks 221/0); earlier report (checks 56/0); earlier report erratum.
4. **Finite-lattice reflection-positivity/transfer testbed and formal core.** Exact rational small-lattice testbeds (Z2 transfer matrix, direct-enumeration reflection-positive Gram matrices, gap brackets, rational spatial-coincidence kernel tables), plus a machine-checked finite core of the two consumer graphs, the singleton-cut/load-bearing theorems and the rational obstruction algebra. Credits: earlier report, earlier report (checks 105/0, 16/16 corruption controls), earlier report (Lean core compiles, 45 theorems, standard axioms).
5. **External source-fidelity and no-transfer audit.** Line-lock the Wightman/OS statements of external packages against the sharp-time/contact question, and record exact pins, licences and unmet hypotheses of all transfer/reflection-positivity comparators. None supplies an actual-Wilson 4D SU(2) sharp-time, contact-extension or transfer-gap input.

## 3. External claims: context only

All items below are claimed/unrefereed or scoped comparators; none closes an actual 4D SU(2) Wilson leaf.

| Item | Claim | Scope / reason not transferable |
|---|---|---|
| Brandon Yates Zenodo 25556022 | Gauge-invariant log-Sobolev inequality in 4D SU(2) Wilson at `beta < 3/16` | Fixed-spacing strong coupling; sharp Hessian constant `16`; no sharp-time or continuum/mass gap |
| Yates 25585664, 25585853, 25582742, 25585508, 25582717 | 2D transfer-matrix norm; finite-volume block-joining lower bound; planar transfer spectrum; 2D electric-flux bound; heat-bath gap factor | 2D/planar/finite-volume comparators only; no 4D continuum or sharp-time fields |
| Hexagon 2612.05597 | 4D SU(N) weak-coupling axial real-trace plaquette correlation-length divergence | Weak-coupling real-trace observable only; not a mass gap, continuum or sharp-time result |
| Hexagon 2612.00919v3, 2612.03348v2 | 3D SU(2) transfer-matrix gap and area law | 3D only; unrefereed |
| Hexagon 2612.05612 | 4D Z2 heat-bath Knabe gap bounds | Z2 heat-bath gap only; not SU(2) physical/transfer gap |
| an external public claim October package | Wightman QFT from Wilson lattice for every simple compact group | Subsequential; no unique infinite-volume limit, no mass gap; no sharp-time claim |
| Alpoge-Sussman | SU(2) subsequential OS/Wightman, one renormalized Lagrangian density | No licence (cite-only); one observable; no gap; no sharp-time/contact theorem |
| rStation paper 17 | Free-wall counterexample to a static-string gap in 3D Kogut-Susskind Hamiltonian | 3D fixed-spacing free-boundary charged sector; not 4D Wilson/transfer/continuum |
| Yi Yu Zenodo 25530047 | SU(3) plaquette interval at fixed coupling; reflection-positivity proof audit | SU(3), fixed spacing; no continuum/gap |
| 4Y-M conditional package | Conditional mass gap from one pressure bound | Conditional; no sharp-time content |

## 4. Scope

All actual 4D SU(2) Wilson targets - `SHARP_TIME`, `SHARP_TIME_OP`, `CONTACT_EXT`, `WIGHTMAN_ALL`, continuum reflection-positive reconstruction, the mass gap and the Clay problem - remain OPEN. No model-class, finite-volume, adjacent-dimension or conditional result is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
