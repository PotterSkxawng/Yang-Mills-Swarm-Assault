# SU(2) Griffiths and Beta-Monotonicity Counterexamples on Finite Tori: Exact Tanaka-Loop Moment, Möbius Filling Census, and Scope Audit

## Summary

We study finite-volume four-dimensional SU(2) pure Wilson lattice gauge theory at fixed coupling in the strong-coupling Taylor regime, and settle the SU(2) status of the 62-link counterexample geometry introduced by T. Tanaka for SU(3) (Hexagon `2612.04204v1`, CC BY 4.0).

**Main exact result.** On Tanaka's explicit simple 62-link loop γ ⊂ [0,4]×[0,6]×[0,2]×[0,2], the unique minimal mod-2 filling is a 56-plaquette embedded non-orientable Möbius band T0 (V=87, E=143, F=56, χ=0), with every link occurring exactly twice in the loop-plus-surface diagram. Its exact SU(2) Haar integral is

  I(T0) = ∫_{SU(2)} u(U_γ) ∏_{P∈T0} u(U_P) dU = −2^−113 = −2^87 / 2^200 = −(1/2)(1/4)^56.

Consequently, on every periodic four-dimensional torus (Z/MZ)^4 with M ≥ 63, there exists ε_M > 0 such that for 0 < β < ε_M,

- E_β[u(U_γ)] = −2^−113 β^56 + O_M(β^57) < 0,
- Cov_β(u(U_γ), u(U_Q)) = −2^−113 β^55 + O_M(β^56) < 0 for every plaquette Q ∈ T0,
- d/dβ E_β[u(U_γ)] = −7·2^−110 β^55 + O_M(β^56) < 0.

The leading coefficient −2^−113 is independent of the torus size for all M ≥ 63. This is a counterexample to SU(2) Griffiths I, Griffiths II, and beta-monotonicity at fixed-coupling finite-torus strong-coupling scope.

**Contrast with SU(3).** Tanaka's 56-plaquette three-sheeted Z_3 spanning chain Σ_4 has exact SU(2) sewing moment 0, because each of its 16 seam links occurs three times (odd) and −I_2 is a central element of SU(2); equivalently ∫_{SU(2)} Tr(g)Tr(g²)dg = 0, whereas ∫_{SU(3)} Tr(g)Tr(g²)dg = −1 and −I_3 ∉ SU(3). Thus the SU(3) mechanism (leading coefficient −β^56/(9·18^56)) does not transfer to SU(2) through Σ_4; the SU(2) negative coefficient is carried instead by a different, non-orientable minimal filling T0.

**Corpus audit.** A mechanical audit of the prior theoretical corpus finds that every affirmative use of Griffiths/GKS/Kelly-Sherman/Ginibre/beta-monotonicity is either a ferromagnetic Z2 or abelian/cone/planar inequality, a SU(3)-only comparator or guard record, or generic analytic monotonicity unrelated to correlation inequalities. No load-bearing nonabelian SU(2) Griffiths or beta-monotonicity step survives in a live proof chain.

**Scope.** Finite periodic tori, fixed coupling, strong-coupling β→0+ only. No crossover, weak-coupling, infinite-volume Gibbs-state, continuum, mass-gap, or Clay claim is made; no actual-Wilson leaf or Clay target is closed or promoted. The threshold ε_M is supplied by finite-torus analyticity and is not explicit or claimed uniform in M.

## 1. Setup

Let Λ_M = (Z/MZ)^4 be the four-dimensional periodic torus, with SU(2) link variables U_l and normalized Haar measure. For u(U) = (1/2)Tr U (real on SU(2)) and Wilson action S = Σ_P β_P u(U_P), define E_β[F] = Z(β)^−1 ∫ F(U) e^{S(U;β)} ∏_l dU_l with H = Σ_P u(U_P). The three inequalities under test are E_β[u(U_C)] ≥ 0 (Griffiths I), Cov_β(u(U_C), u(U_Q)) = ∂_{β_Q} E_β[u(U_C)] ≥ 0 for every plaquette Q (Griffiths II), and d/dβ E_β[u(U_C)] ≥ 0 at uniform coupling (beta-monotonicity).

The loop γ = C_4^(3) and the 56-plaquette oriented surface Σ_4 are given in Tables 1-2 of T. Tanaka, *Disproof of Non-Abelian Griffiths' First and Second Inequalities in 4D SU(3) Lattice Yang-Mills Theory*, Hexagon `2612.04204v1` (19 Dec 2026, CC BY 4.0, cite-only; geometry parsed independently, no external code copied). Related SU(2) Möbius-band geometry is credited to L. Eriksson, AIRR `ARR-2026-1F8QB3DZFZ8HEVF9` v1 (CC BY 4.0, cite-only); the non-asymptotic remainder constants, infinite-volume claims and Lean artifact of that work are not audited or used here.

## 2. Geometry and the SU(2) centre obstruction

Independent exact parsing of Tables 1-2 gives:

- γ traverses 62 consecutive unit edges, closes into a single walk, and has 62 distinct start vertices and 62 distinct undirected links.
- Σ_4 has 56 distinct oriented plaquettes; its boundary satisfies ∂Σ_4 + γ = 0 (mod 3) on every link.
- The 224 plaque-link incidences split as 62 boundary links (once, opposite to γ), 57 interior links (twice with opposite orientations), and 16 seam links (three times with identical orientation). The 16 seam links are the boundary w0 of the 4×4 planar rectangle [0,4]×[1,5]×{1}×{1}.
- Over F2, the support boundary of Σ_4 is γ XOR w0 (78 links), not γ.

For any multiset of trace words on SU(2), if some link occurs an odd total number of times, the integral vanishes: the measure-preserving change U_e ↦ −U_e (with −I_2 ∈ Z(SU(2))) multiplies the integrand by −1. In loop + Σ_4, every one of the 16 seam links occurs 1+... with total multiplicity 3; hence every ordering of the 56 Σ_4 plaquettes integrates to 0. The single-link identity is ∫_{SU(2)} Tr(g)Tr(g²) dg = 0 because Tr(g²)=Tr(g)²−2 and the SU(2) trace moments m_k = ∫(Tr g)^k dg are 1,0,1,0,2,0,5,0,14 for k=0..8 (all odd moments vanish), while in SU(3) the adjugate identity gives ∫ Tr(g)Tr(g²) dg = −1. The SU(2) representation ring has no cubic invariant; the SU(3) centre Z_3 permits the three-sheeted seam and its epsilon singlet.

## 3. Unique minimal mod-2 filling and exact moment

The box B44 = [0,4]×[0,6]×[0,2]×[0,2] has 1052 plaquettes, 942 links, 520 three-cells and 96 four-cells; over F2, rank d2 = 628 and dim ker d2 = 424 = rank d3 on the 520 three-cells, so H_2(B44; F2) = 0. (A parameterization by 96 four-cube face sets is invalid for ker d2 because the 24 square faces of a four-cube have boundary 3×edges ≠ 0 mod 2.)

Encoding each link parity of a 2-chain S as a clause family (forbidding all incident-plaquette assignments whose parity differs from γ) and imposing a cardinality bound via a totalizer CNF gives:

- AtMost-55: UNSAT (no 2-chain S ⊂ B44 with ∂_{F2}S = γ of area ≤ 55; verified by independent SAT solvers).
- AtMost-56: exactly ONE model T0 (blocking the model yields UNSAT; verified by independent solvers, and independently by z3 optimization with minimum 56).

T0 has 56 distinct plaquettes in B44, boundary exactly γ, and edge multiplicities {1:62, 2:81}. Together with the loop, all 143 distinct links have total occurrence exactly 2. Its cell complex is connected with V=87, E=143, F=56, χ=0; edge-consistent orientation propagation finds a contradiction, so T0 is non-orientable, hence an embedded Möbius band with boundary γ. The symmetric difference T0 △ Σ_4 has 32 plaquettes with boundary w0; S0 = Σ_4 △ R0 (R0 the 16-plaquette rectangle) is a valid but non-minimal 72-plaquette filling (its exact integral is not used below).

For I(T0), each of the 57 trace words contributes a factor 1/2 and each of the 143 link contractions contributes 1/2, giving denominator 2^200. The 286-variable δ/ε index diagram decomposes into 87 closed index cycles, each of value ±2; the product is −2^87. Hence I(T0) = −2^87/2^200 = −2^−113. The result was reproduced by several independent exact evaluators (index-cycle walks, tensor/bucket elimination with 4-valent link tensors, and direct factor elimination), with controls: single plaquette +1/4, oriented 1×2 rectangle +1/16, reversal invariance, and corruption (dropping a plaquette gives an odd-degree link and integral 0).

## 4. Torus confinement and strong-coupling expansion

Let S be any mod-2 filling of γ of area ≤ 56 on a periodic torus Λ_M, M ≥ 63, and K the connected component of S containing γ. A connected complex of F plaquettes touches at most F+1 integer hyperplanes in each coordinate (a first plaquette touches at most 2 slices per coordinate; each edge-adjacent plaquette adds at most 1). Thus K touches at most 57 < 63 slices in each coordinate, so an untouched hyperplane exists in every coordinate direction; cutting along these lifts K isometrically to Z^4. The coordinate clamp ρ: Z^4 → B44 sends every halo plaquette to 0 or a single B44 plaquette (9450 halo plaquettes checked, no exceptions). If K left B44, ρ_*(K) would be a mod-2 filling of γ inside B44 of strictly smaller area than 56, contradicting minimality. Hence K = T0; any additional closed component would increase the area beyond 56, so S = T0. The area-≤56 filling of γ is therefore uniquely T0 on every torus M ≥ 63.

Expanding the numerator N_γ(β) = ∫ u(U_γ) e^{βH} dU: parity requires ∂_{F2}S_odd = γ, so the total degree is at least 56; equality occurs only for the unique area-56 filling T0 with each plaquette multiplicity 1, giving [β^56]N_γ = I(T0) = −2^−113. Since Z(0)=1 and N_γ, Z are entire on a finite torus, E_β[u(U_γ)] = N_γ/Z = −2^−113 β^56 + O_M(β^57). Differentiating with respect to a plaquette coupling β_Q for Q ∈ T0 gives the covariance −2^−113 β^55 + O_M(β^56); summing over the 56 plaquettes gives the uniform-coupling derivative 56·(−2^−113) β^55 + O_M(β^56) = −7·2^−110 β^55 + O_M(β^56). By finite-torus analyticity there is ε_M > 0 such that all three quantities are strictly negative for 0 < β < ε_M on every torus M ≥ 63.

## 5. The earlier 32-link counterexample and the prior-corpus audit

The earlier finite-torus SU(2) counterexample on a 32-link embedded loop C2 is independently reproduced: a 16-plaquette non-orientable Möbius band with four minimal fillings of area 16 (exhaustive 2^24 = 16,777,216 cube-subset census), each with exact integral −2^−33, giving E[u(U_C2)] = −2^−31 β^16 + O(β^17), core covariance −2^−31 β^15 and uniform derivative −2^−27 β^15 on every torus M ≥ 24. A minor hyperplane-count clarification (the sharper connected-slice bound F+1 = 17 gives M ≥ 18 sufficient; the printed M ≥ 24 conclusion and all constants are unchanged) is recorded.

Mechanical scans of the prior theoretical reports and scripts (thousands of files; explicit Griffiths/GKS/Kelly-Sherman/Ginibre/beta-monotonicity lines manually triaged) find:

- every affirmative correlation-inequality use is ferromagnetic Z2 (including conditional Z2 Gibbs laws and 2D Z2 GKS checks) or abelian/cone/planar, and therefore SOUND;
- all SU(2)-tagged nonabelian mentions are guards, SU(3)-only comparators, attack specifications, or generic analytic monotonicity unrelated to correlation inequalities;
- zero REFUTED and zero UNSUPPORTED-REPLACE uses; no load-bearing nonabelian SU(2) Griffiths or beta-monotonicity step survives in a live proof chain.

## 6. Reproducibility, formalization, and scope firewall

An independent pure-stdlib verifier reproduces the finite 32-link counterexample certificate (geometry, ranks, 2^24 census, two independent SU(2) index-contraction evaluators, controls). A clean-room isolated rerun of the pinned 43-check script reproduces byte-identical certificate and summary outputs from a pinned 10-artifact manifest (SHA256 pins, stdlib-only dependency audit, hash-seed determinism, and five detected corruption controls including a forged-pass test). A Lean 4.37.0-rc2 core with no Mathlib and no sorry machine-checks the integer coefficient identities, the centre-parity zero, and the finite geometry/index contraction (finite checks use `native_decide` with trust axioms explicitly disclosed; integer theorems are axiom-free; the sign-transfer lemma uses only standard axioms).

For the downstream proof-chain firewall: the scope-audit statement has no derivation edge into any Smith-existence, mass-gap, (H2), (H1), BP_loc, UV-OS or Clay target; those targets remain OPEN with all missing hypotheses unchanged. It supplies only a guard forbidding nonabelian SU(2) Griffiths I/II and beta-monotonicity imports outside abelian/Z2/exact-cone settings.

## 7. Limitations and open problems

- The thresholds ε_M arise from finite-torus analyticity; no explicit numerical or volume-uniform ε is proved. The exact leading coefficients are volume-uniform for all M ≥ 63.
- Finite-volume only: no infinite-volume Gibbs state, crossover or weak-coupling statement is made.
- Actual four-dimensional SU(2) Wilson UV-OS existence, uniqueness, continuum mass gap, diagonal (H2), all-tori (H1), BP_loc, and the Clay problem remain OPEN.
- A non-minimal 72-plaquette filling has a disputed exact integral between two internal evaluators; this is non-load-bearing and excluded from every claim above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
