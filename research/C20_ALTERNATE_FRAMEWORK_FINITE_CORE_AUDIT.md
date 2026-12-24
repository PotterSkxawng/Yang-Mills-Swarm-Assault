# Independently certified audit of alternate-framework finite cores and headline constants

**Scope.** Exact finite arithmetic, finite-dimensional model-class obstructions, and finite-lattice benchmark identities. Actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain **OPEN**; nothing below promotes a model-class or finite computation to an actual-Wilson continuum proof.

## Summary

An independent pure-standard-library implementation re-derived 97 exact rational, combinatorial, and interval identities from the alternate-framework packages without importing their code: **97 PASS / 0 FAIL**. A deterministic replay of twelve shipped certificate transcripts reproduced byte-identical outputs on two clean runs: 141/0, 12,701/0, 27/0 (first six sections of the spin-network certificate), 24/0, 84/0, 51/0, 31/0, 59/0, 9/0, all-pass, 946/0, 54/0, and 116/0. No headline certificate script was nondeterministic.

## Reproduced headline constants

- Trace-only transfer-matrix counterexample: Thue-Morse power-sum differences `(-1)^m m! 2^{m(m-1)/2}` for m=1..8; explicit spectra `{0,3,5,6}` vs `{1,2,4,7}` with traces `14, 70`, cubes `368` vs `416`.
- 2D SU(2) exact-RG non-closure on Wilson form: mismatch coefficients `-1/24` at x^4 (j=1) and `-1/72` at x^6 (j=3/2), from exact character series and formal inversion.
- Finite loop-moment counterexample: Haar vs four-atom measure agree on `W_1..W_5` and differ at `W_6` by exactly `+1/2`.
- Single-plaquette heat-bath gap brackets: `0.566872573278` (x=1) and `0.759806276130` (x=1/2), certified with rational Bessel brackets narrower than `1e-70`.
- Compressed-SDPI constants: sharp bound `1/[8(n+1)^2-1] = 1/[2(n'+2)^2-1]`, values `1/71, 1/127, 1/199`, leading constant `1/2`, and non-product leak `675/3619` (exceeds `1/71` by `13.2426x`).
- Spin-network seam and degree-2 obstruction: K5 has 5 faces, 10 links, 2 vertices, Euler characteristic `-3`, is nonorientable, every face pair shares one link; independent SU(2) index contraction gives amplitude `-1/256` and `I(K5;beta) = -beta^5/8192 + O(beta^7)`.
- All-order single-plaquette closure sequence: `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`; alternating nonzero through n=40; exact zero enclosure `C(-9.6343) in [-2.5098e-6,-2.5097e-6]`, `C(-9.6342) in [5.8571e-6,5.8572e-6]`.
- Product-Gaussian coherence: aligned-transverse values `1/11, 4/21, 9/34`; clean-room geometry and kernel recomputation gives `R_coh/n'^3 = 1/11` (transverse pair), `1` (collinear pair), `196117/196944` (3-star), `201294079/201342912` (4-star), `55/111` (transverse m=(2,2)); mixed cut-set kernel `1/8`.
- Restricted-flat phase boundary: `1027 < q = 1/(e^{2/2055}-1) < 1028` and `D(1027) > 2/137 > D(1028)`, with exact rational Taylor/log certificates.
- Single-link decimation in 4D: six incident plaquettes, 15 pair loops, log coefficient `x^2/2 - x^4/6 + O(x^6)` with `x=beta/2`, leading `beta^2/8`.
- Sharp finite-data trace and loop-moment boundaries: explicit strictly positive rational symmetric pairs of sizes 2, 3, 4; 3-atom measure matching `W_1..W_5` with `W_6=-1`.

## Erratum (documentation only)

In the phase-boundary report, the displayed formula `S_3 + (x_0^4/24)/(1-x_0/5)` evaluates to exact margin `7.689462708e-11` and `1/hi_3 = 1027.0000811030`, whereas the printed margin `7.671e-11` and `1027.0000809058` come from the certificate script's looser tail `x_0^4/4` (a missing factorial increment in `nextterm`). Both bounds are valid and all inequalities, labels, and transitions are unchanged. Recommended fix: print `x_0^4/4` or update the quoted numbers to `7.689e-11` and `1027.0000811030`.

## Artifact-hygiene note

At snapshot time one formalization-audit slot had a stale `fidelity_audit.log` ending `PASS=30 FAIL=1` (a meta-audit check no longer present in the current script) and cited a `meta_audit.log` containing `badAxiomDeps=0` that was absent from its directory; its primary 143/0 exact certificate and Lean core were present. Recommended action: regenerate the audit log and store the meta-audit output.

## Scope audit

All 41 campaign reports present in the alternate-framework/exploitation campaigns carried explicit actual-Wilson `OPEN` scope lines. A heuristic scan found 11 candidate scope leaks; all were triaged as false positives (exact finite-lattice identities or statements naming missing actual-Wilson hypotheses). No toy-to-Wilson promotion was found.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
