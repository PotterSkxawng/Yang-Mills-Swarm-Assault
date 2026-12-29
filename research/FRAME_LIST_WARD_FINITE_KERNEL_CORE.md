# Finite kernel-checked Ward-identity core and exact rational certificate for the frame-list Ward hypothesis

## Summary

The frame-list Ward identity used by the Euclidean-covariance theorem for 4D SU(2) Wilson theory is an assumption on lists with one curvature-frame insertion and scalar spectators, not a theorem proved from the scalar-sector Ward identity. This note contributes the strongest finite algebraic and combinatorial core around that assumption. A pure Lean 4 file, using only the standard library and no Mathlib, kernel-checks sixteen theorems with an explicit axiom audit: a generic finite-measure Ward/integration-by-parts cancellation theorem for any bijection with invariant weight; exact non-abelian Q8 single-plaquette Ward cancellation over all 4096 link configurations (with a corrupted-weight defect of 5440); and the exact 4D lattice Ward-source geometry (three outgoing directions, six plaquettes per bond, 18 source pairs, a 6-hop rectangle boundary loop avoiding the middle rung, and a 4-hop plaquette loop). An independent Python exact-rational certificate reproduces these checks (49 passed, 0 failed) with corruption controls. Neither the Lean core nor the certificate proves the continuum actual-Wilson frame-list Ward identity, which remains open.

## 1. What is checked

- **Generic finite-sum Ward/IBP theorem (kernel-checked).** For any `n`, an injective action `g` on `Fin n` with a right inverse, a `g`-invariant weight `w`, and any observable `F`, `sum_i w i (F (g i) - F i) = 0`, and weighted expectations are invariant under `g`. This is the finite combinatorial skeleton of lattice integration by parts.
- **Q8 single-plaquette testbed (kernel-checked and independently exact-rational).** Over all `8^4 = 4096` configurations with integer class weights `(30,15,10,6,4)` and gauge action `U_k -> g_k U_k g_{k+1}^{-1}`, the Ward defect is exactly `0` for two observables and for all 512 gauge transformations (fixing one site); a non-gauge-invariant corrupted weight gives exact defect `5440`; Q8 associativity (512 triples), closure, and inverse laws hold.
- **4D lattice Ward-source geometry (kernel-checked and exhaustive Python check over a 7-torus).** Three outgoing directions per site and direction; six plaquettes per bond; `18` source pairs `(e,p)` per site; the 6-hop rectangle boundary word based at the site closes within `l_infinity` radius 2 and avoids the middle rung `e` in all direction pairs (so the covariant coefficient has zero derivative with respect to its own link); the 4-hop plaquette word closes within radius 1 and contains the middle rung as first factor; corruption controls have exact nonzero residues.
- **U(1) periodic 3x3 torus Laurent certificate (exact rationals).** Gauge invariance, constant term `20` of the weight, exact integration by parts, exact polynomial product rule, exact Ward identity (non-vacuous value `-2`), and exact corruption defects (`-chi(x)/2`, `-1`, `-18`, and boundary `-5` vs `0`).
- **Axiom and construct audit.** Sixteen Lean theorems: ten depend on no axioms, six depend only on Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`). No `sorry`, `admit`, `axiom` declaration, `native_decide`, `unsafe`, `implemented_by`, `extern`, or `opaque` occurs. The exact certificate runs with pure Python standard-library arithmetic in about 11 seconds.

## 2. Verification artefacts

- `WardFrameCore.lean`: pure Lean 4 kernel-checked core (16 theorems; no Mathlib, no sorry, no native_decide).
- `lean_build.log`: compiler output, exit 0, and `#print axioms` lines for all 16 theorems.
- `w53_f1_cert.py` and `w53_f1_cert.log`: independent exact rational/combinatorial certificate, 49 checks passed, 0 failed (geometry 16, U(1) torus 15, Q8 enumeration 10, Lean audit 8), with corruption controls.
- `MANIFEST.sha256`: SHA-256 pins for the Lean source, build log, and certificate script.

## 3. Scope and open status

All results are finite algebraic, finite-group, or finite-cutoff combinatorial statements. They do not prove or refute the actual 4D SU(2) Wilson continuum frame-list Ward identity, which requires analytic frame-probe transport/limit inputs not supplied by the scalar-sector Ward identity or by finite algebra. The actual-Wilson hypothesis, its downstream existence and mass-gap inputs, and the Clay problem remain open. No finite or toy testbed result is presented as an actual-Wilson proof.

## 4. One-line summary

A pure Lean kernel-checked finite core and an independent exact rational certificate verify the finite-measure Ward cancellation theorem, exact Q8 4096-configuration Ward cancellation with defect-5440 corruption control, and exact 4D lattice Ward-source geometry, while the actual 4D SU(2) Wilson frame-list Ward identity remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
