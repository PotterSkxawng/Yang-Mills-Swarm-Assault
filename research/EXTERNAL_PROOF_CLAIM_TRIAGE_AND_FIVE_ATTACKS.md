# External Proof-Claim Triage and Five Concrete Attacks for the Hostile Yang-Mills Program

**Status labels:** external claim triage and primary-source verification (`PROVED` as line-locked audit, not a new theorem); actual 4D SU(2) Wilson existence, mass gap and the Clay problem remain `OPEN`. No model-class, finite-volume or conditional result below is promoted to an actual Wilson theorem.

**One-line summary:** The newest finite-torus proof claim is conditional above coupling 0.3626 in its own sources, and five concrete external results can be turned into falsification tests with exact pins, licences and constants.

## 1. What was checked

- The latest synthesis dossier (946 exact checks) still has every actual-Wilson root open: existence/thermodynamic-limit input, volume-uniform gap, uniform OPE, coherence/fibre/SDPI bounds, and all strong-coupling windows.
- The newest hostile-proof reports reduce the constructive-QFT chain to one explicit failing estimate, `(UG-W)`: a volume- and cutoff-uniform rescaled transfer gap `Delta_{N,s}=N gamma_{N,s} >= c > 0` along principal weak-coupling tuning. A one-box trace bound `X <= c` gives only `E_1 >= a_*/s`, which decays with box scale `s` and is not volume-uniform.
- A local no-go shows that exact single-link decimation of the actual 4D SU(2) Wilson weight on a torus of side `L >= 4` generates fifteen (`C(6,2)`) six-link loop characters with leading coefficient `beta^2/8 = x^2/2` (`x=beta/2`) in `log W_beta`, so the marginal is not a single-plaquette Wilson weight for any sufficiently small nonzero coupling. This kills Wilson-only exact-RG closure, not general-action RG.
- Finite trace and loop-moment data are sharp: `K` traces underdetermine the gap at minimal dimension `K+1`, and `ceil((N+1)/2)` atoms are necessary and sufficient to match `W_1..W_N`; infinite winding data determine Haar uniquely. These are model-class cutoff obstructions, not actual-Wilson bottlenecks.

## 2. Top-five concrete attacks

### A1. The finite-torus mass-gap claim is conditional above coupling 0.3626

**External credit:** D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, I. J. Sessford and S. Singha Roy, *Proof of the Yang-Mills Mass Gap from Finite Tori*, Preprints 202611.1282 v5, companion repository `anaxia-research/4Y-M` at commit `3cd8b6b54b` (MIT). Version 4, DOI `10.20944/preprints202611.1282.v4`, is registered in Crossref (posted 2026-12-08, CC-BY-4.0); the v5 DOI returned no Crossref record at the time of checking.

**Verified primary-source status:** the v5 README states the mass gap is "proved from (P)" and that `(P)` is obtained from the orbit bound `(A)`; the same table says `(A)` is proved only up to `beta = 0.3484` (base box `2^9 * 1012`: up to `beta = 0.3626`), and that `D^rest` is not bounded, so "the first strip beyond beta = 0.3626 is not proved". The registered v4 abstract states "the inequality above beta_W = 0.3626 remains open, and from beta_W = 1.205 the local criterion fails." Several analytic inputs are explicitly proved in the paper but not formalized.

**Internal target:** the failing estimate `(UG-W)` above and the separate continuum-limit existence leaf. The claimed box certificate `X(1012;b) <= x*` on a `2024^3 x 1012` lattice for `0 <= b <= 1/3` and its one-box reduction do not by themselves give a volume-uniform rescaled gap; the open orbit strip is exactly the missing input.

**Attack action:** map every step of the claimed reduction from `(P)` to `Delta_{N,s}`. Demand an unconditional proof of the orbit bound above `0.3626` or a counterexample to the claimed reduction. A box trace bound alone gives only `E_1 >= a_*/s`, not `c > 0`.

**Kill criterion:** the claim is not an unconditional Clay proof while the open strip or `(A)` is an unproved input. If a revision closes it for all couplings along tuning, re-audit the exact certificate and constant.

### A2. SO(3)/adjoint log-8 plateau and GF(2) sector count: insert q=8 into sector budgets

**External credit:** `arhancanli/yang-mills-mass-gap` at commit `f81981ce12` (23 December 2026; no licence file, cite only), `leads/referee_s/REPORT.md` and `count.py/log` (self-labelled not refereed); step-b release Lean package, 43 files and 121 main theorems, internal AI referees only. README states "the mass gap is NOT proved"; thresholds quoted are `1/46`, `0.058`, `0.030`.

**Verified content:** the adjoint/SO(3) plaquette weight `exp(b chi_1(U_p))` is a counterexample to the response bound `(S)`; the claimed physical plateau `P_T(b) -> log 8` is a model statement relying on unproved confinement/dilute-monopole input. The finite GF(2) count `log(|H^2||H^0|/|H^1|) = log 8` in 4D (`log 2` in 3D, `0` in 2D) is independently replayed by two pure-stdlib scripts (11/11 and 8/8 checks) and by an anisotropic-torus rank computation here: `2 k1 - k2 = 3` bits in 4D.

**Internal target:** principal-box volume-uniform gap arguments, toron/twist sector budgets, and any bridge using a centre-blind response bound. The SO(3) counterexample kills `(S)` without centre sensitivity; for SU(2) fundamental Wilson the log-8 factor must be inserted explicitly or excluded by a centre-sensitive argument.

**Attack action:** multiply sector budgets by `q=8`; check every box inequality for a hidden adjoint/SO(3) assumption; prove whether centre sensitivity excludes the plateau in the fundamental Wilson class.

**Kill criterion:** a centre-sensitive SU(2) Wilson estimate that survives the `q=8` budget, or a proof that the plateau cannot occur in the fundamental class. Do not cite the model plateau as a Wilson counterexample.

### A3. Weak-coupling axial real-trace plaquette decay-rate vanishing

**External credit:** Toru Tanaka, *Weak-Coupling Axial Real-Trace Plaquette Decay-Rate Vanishing and Extended-Real Correlation-Length Divergence in Periodic 4D SU(N) Lattice Gauge Theory*, Hexagon `2612.05597v1` (21 December 2026, CC-BY-4.0, 20 pp.; AI-generated, no human verification claimed). Lean closure claimed at `tomato414941/truth-mines` commit `f491d4c0690b2e281b3271380c172e19f952c6b8` (MIT; 15 modules and 1,806 shared lines), source-level audit only, kernel not rebuilt.

**Claimed content:** for every `N >= 2` there are `beta_1(N) > 1` and `K_N > 0` such that for every `beta >= beta_1(N)` and every subsequential weak infinite-volume limit along periodic tori with even temporal extent, the connected axial real-trace `(1,2)`-plaquette correlator is positive and log-convex with rate `0 <= 1 - r_edge <= M_mu <= K_N beta^{-1/384} (log beta)^{35/32}`; hence `sup_mu M_mu -> 0` and the correlation length diverges. It is not a mass-gap or full clustering theorem.

**Internal target:** the Laplace-gap and cutoff-scaling transfer theorems need a dense family of local observables whose exponential decay rate stays `>= c > 0`. If the test observable is a periodic axial real-trace plaquette correlator, its rate vanishes instead.

**Attack action:** list the exact local observables used in any gap transfer. If any is an axial real-trace plaquette (or dominated by it), quote `sup M_mu -> 0` as an obstruction; force a different operator (smeared glueball, twisted sector) or a genuine transfer-matrix gap uniform in volume.

**Kill criterion:** if the proof uses an operator not covered by the theorem, record the exclusion. Keep the Lean claim as `CLAIMED` until kernel-rebuilt.

### A4. Non-Abelian Griffiths inequalities and beta-monotonicity are false in 4D SU(3)

**External credit:** Toru Tanaka, *Disproof of Non-Abelian Griffiths' First and Second Inequalities in 4D SU(3) Lattice Yang-Mills Theory*, Hexagon `2612.04204v1` (19 December 2026, CC-BY-4.0, 20 pp.); Lean source-level audit at `tomato414941/truth-mines` commit `cb35aea8a2a25887671714e399bb1ad3704d13ca` (MIT; 8 files, 6,672 lines, zero syntactic `sorry`/`axiom`/`admit`, kernel not rebuilt). Prior SU(2)/Sp(N) disproof credited to Eriksson, AIRR `ARR-2026-1F8QB3DZFZ8HEVF9` (unverified).

**Verified content:** on every periodic torus `(Z/M Z)^4`, `M >= 63`, an explicit 62-link simple loop has exact moment `integral u(U_gamma) H^56 = -56!/(9*18^56)` and leading expectation `-beta^56/(9*18^56) + O_M(beta^57)`. An independent geometry replay confirms 62 distinct links, 56 distinct plaquettes and boundary `-gamma mod 3`. The counterexample is finite-volume with non-uniform `beta_0(M)`.

**Internal target:** any proof step invoking Griffiths, GKS/Kelly-Sherman, or beta-monotonicity for nonabelian Wilson loops. Only Z2/abelian restricted uses survive (for example a ferromagnetic Z2 lemma).

**Attack action:** literal scan of every live report for Griffiths/GKS/Kelly/monotonicity; classify by group and cone; replace nonabelian uses by reflection positivity or character expansion.

**Kill criterion:** any nonabelian GKS or beta-monotonicity step is invalid; proofs using only reflection positivity or exact character orthogonality survive.

### A5. Z2 heat-bath Knabe bounds and obstructions bound the stochastic/curvature route

**External credit:** Whetstone Math, *Weighted Heat-Bath Knabe Bounds and Partial-Pinning Obstructions in Four-Dimensional Z2 Lattice Gauge Theory*, Hexagon `2612.05612v1` (21 December 2026, CC-BY-4.0, 14 pp.); repository `outside-context/z2-4d-heatbath-knabe` at commit `569e2bb6` (MIT).

**Verified content:** independent zero-float replay passed 24/24 checksums and 6/6 verifier checks in 165 s under Python 3.12 with `python-flint` 0.9.0. Constants: corrected rectangle functional `K_rect(a,b,c) = (3a+6b+12c-17)/4`; heat-bath gap `>= 167/5000 = 0.0334` on `t in [0,1/5]`, `>= 1/2500 = 0.0004` on `t in [0,0.206]`, `>= 329/8000 = 0.041125` at `t=1/5`; obstructions `K_rect < 0` for all `t in [1/4,1)` (sharp `t=1/4`: `<= -0.2636`) and a realizable partial-pinning boundary forces `gamma_cube(t) <= 0.663727 < 2/3`. Dependency erratum: `requirements.txt` `python-flint >= 0.6.0` crashes on Python 3.9/0.6.0; pin `>= 0.9` or Python `>= 3.12`. Analytical operator reductions were not independently line-audited.

**Internal target:** any stochastic/heat-bath or Bakry-Emery route that imports Z2 Knabe rectangle positivity, partial pinning, or confuses a heat-bath spectral gap with the physical OS mass gap. The obstructions kill rectangle-functional certificates at `t >= 1/4` and the tested pinning route.

**Attack action:** inspect the live stochastic/curvature report for Z2 positivity imports or gap conflation. Any SU(2) all-coupling extension must supply a new SU(2) functional/curvature certificate, not a Z2 lift. If the route uses exact SU(2) Bakry-Emery curvature without Knabe positivity, this paper bounds the comparison only.

**Kill criterion:** any Z2 Knabe/heat-bath positivity imported as SU(2) gap input is invalid; an independent SU(2) curvature certificate is required.

## 3. Additional external triage (not top-five)

- **Yi Yu, Zenodo 25530047 (v10), DOI `10.5281/zenodo.25530047`:** certified fixed-coupling SU(3) plaquette bounds at `beta=6`, `lambda=3/2`. Independent audit: 244/244 structural/rational checks; all ten non-conditional verifier jobs passed in replay; conditional jobs 20-25 not replayed; the analytic Lemma 10/11 hand proofs are not machine-checked. Exact interval `[11177121248329888598845/42501298345826806923264, 30683688675093134693969/42501298345826806923264]` = `[0.262983..., 0.721947...]` (the exact upper fraction is `0.721947090...`; quoted decimals `0.721948...` elsewhere are a rounding erratum) for all translation-invariant infinite-volume SU(3) Wilson Gibbs states. Not SU(2), not continuum/gap. No explicit reuse licence verified, cite only. Best template for a future certified SU(2) finite-box plaquette bracket.
- **an external public claim October package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0):** existence from Wilson lattice, explicitly no unique infinite-volume limit and no mass gap.
- **Alpoge-Sussman `Yang--Mills-LLM-experiment` (no licence, cite only):** SU(2), subsequential, one renormalized Lagrangian-density observable, no gap.
- **Goldstein-Guevara `marikgoldstein/qed3-mass-gap` commit `ae798153` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0):** 3D abelian Higgs/scalar QED3, not 4D pure Yang-Mills.
- **Lower-dimensional comparators:** Pei Hexagon 2612.05159v1 (2D LSI all couplings including U(1)/U(N), CC-BY-4.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (3D SU(2), CC-BY-4.0); Misumi arXiv:2612.00849 (R^2 x T^2 flux); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788.
- **Rejected as proof inputs:** rStation AI preprints (no explicit licence, unrefereed, fixed-spacing strong-coupling), `wirkung-research/ym4d-all13` (restrictive PolyForm-NC plus Noan external system addendum, full-claim flood), `lluiseriksson/THE-ERIKSSON-PROGRAMME` (AGPL-3.0 flood), `math-commons/sym` (draft), Shabir-Gunara-Faizal arXiv:2612.30552 (conditional). Cohen, *One phase or many?* (CC-BY-4.0) is statement-fidelity context only.

## 4. Bearing on the hostile-proof ledger

The five attacks map onto the live load-bearing items: A1 tests the volume-uniform rescaled transfer gap and the continuum-limit leaf; A2 tests toron/sector budgets and centre-blind box bounds; A3 constrains the observable used for the Laplace-gap step; A4 audits nonabelian correlation-inequality shortcuts; A5 gates stochastic/heat-bath routes. No external claim reviewed supplies an actual 4D SU(2) Wilson existence or mass-gap theorem. The Clay problem remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
