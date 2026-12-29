# Hostile Yang-Mills External Triage Refresh: Five Concrete Attacks

**Status labels:** external claim triage and primary-source verification (`PROVED` as line-locked audit, not a new theorem); actual 4D SU(2) Wilson existence, mass gap and the Clay problem remain `OPEN`. No finite-volume, model-class, conditional, or lower-dimensional result below is promoted to an actual Wilson theorem.

**One-line summary:** Newest external proof claims remain conditional above coupling 0.3626, while fresh Hessian/LSI identities, an exact finite-volume certificate transfer template, and two sharp obstruction audits yield five concrete falsification targets with exact credits and constants.

## 1. What changed in the newest sources

- The constructive-QFT chain for the 4D SU(2) Wilson mass gap still reduces to the named failing estimate `(UG-W)`: a volume- and cutoff-uniform rescaled transfer gap `Delta_{N,s} = N gamma_{N,s} >= c > 0` along principal weak-coupling tuning. A one-box trace bound `X <= c` gives only `E_1 >= a_*/s`, which decays with box scale `s` and is not volume-uniform.
- Exact single-link decimation of the actual 4D SU(2) Wilson weight on a torus of side `L >= 4` generates fifteen six-link loop characters with leading coefficient `beta^2/8` (`x = beta/2`) in `log W_beta`; Wilson-only exact-RG closure is false for every sufficiently small nonzero coupling.
- The finite-volume linkwise Bakry-Emery curvature ceiling is exact: `(Ric + Hess V_beta)(X,X) >= (2 - 6 beta)|X|^2` for a single link, threshold `beta = 1/3`, attained by one link `-I` with all others `I`; a global Hessian bound gives full `CD(2 - 30 beta, infinity)` for `beta < 1/15`. This is an actual finite-volume SU(2) Wilson obstruction, not a continuum or mass-gap theorem.
- The consumer contract isolates six open leaves: `E`/`(B_*)`/FVC; `(H2)_diag`; the diagonal limit/nontriviality; uniform `Z`/AC regularity; the constructive existence stack; and the OS/Wightman extras. `E` is not equivalent to a mass gap.
- New external material since the previous scout pass: (i) a fresh static audit of the MIT Lean repository for the finite-torus mass-gap claim; (ii) a single-author, AI-assisted, unrefereed Zenodo series of lattice Hessian/log-Sobolev papers, all CC-BY-4.0; (iii) a line-locked audit of the analytic transfer layer behind the certified SU(3) fixed-coupling plaquette bounds. The prior "no new Zenodo Yang-Mills records after 04:05Z" statement was wrong: a 403-record creator cohort was posted 07:17Z-12:39Z and missed by title-only queries.

## 2. Top-five concrete attacks

### A1. Fresh finite-torus Lean audit: force the two analytic hypotheses and the open coupling strip

**External credit:** D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, I. J. Sessford and S. Singha Roy, *Proof of the Yang-Mills Mass Gap from Finite Tori*, Preprints 202611.1282 v5 (unrefereed; version 4 DOI `10.20944/preprints202611.1282.v4`, CC-BY-4.0); repository `anaxia-research/4Y-M`, MIT licence, commit `6cc48089cedaf719cde2911d0058bbf42b922460`.

**Verified vs claimed:** the Lean tree is statically clean: 106 files, 104 modules, 23,086 lines, 1,744 source theorem/lemma declarations, 693 axiom prints, 3,036 audited theorem constants (README figures 100/1591/20,200/2,749 are stale). Exact rational arithmetic passes: `starBound(1/3,1012,575769/500000) = A/15003/q^504` with `A = 3855517133398885537833564700672`, value `3.354706e-5 < 1/28684 = 3.486264e-5`; and `x* = log(2/(1+exp(-1/14341))) = 3.4864464384070782e-5 > 1/28684`. However, `StarCert.certificate_third` is an abstract implication from `hE3: X <= psi` and `hstar: psi <= starBound`; it is never instantiated for Wilson pressure, and `OneBox.onebox_bound` assumes the box certificate. The orbit bound is proved only to `beta_W = 0.3626`, with the strip above `0.3626` open. The local kernel build was not replayed; CI success is external claimed evidence.

**Internal target:** the failing estimate `(UG-W)` and the separate continuum-limit existence leaf. The box bound `X(1012;b) <= x*` alone gives only `E_1 >= a_*/s`, not a volume-uniform `c > 0`.

**Attack action:** map the claimed `(P) -> one-box -> gap` reduction line-by-line onto the `Delta_{N,s}` quantifier. Demand a Lean/Wilson discharge of `hE3` and `hstar` along principal tuning, which requires closing the orbit strip above `0.3626`, or a counterexample to the reduction.

**Kill criterion:** not an unconditional Clay proof while `hE3`/`hstar`/the orbit strip are unproved. If a revision closes them, re-audit the exact certificate and constant.

### A2. Yates Hessian/Bochner/LSI package versus the curvature ceiling

**External credit:** Brandon Yates, Zenodo DOIs `10.5281/zenodo.25556022` (gauge-invariant log-Sobolev/Poincare), `10.5281/zenodo.25564836` (Hessian as covariant lattice Laplacian), `10.5281/zenodo.25561414` (exact SU(2) Weitzenbock identity), and `10.5281/zenodo.25558363` (single-plaquette trace curvature threshold and local minimum), 23 December 2026, CC-BY-4.0, single-author AI-assisted, unrefereed.

**Verified vs claimed:** independent constant checks pass. In 4D, gauge-invariant LSI/Poincare is claimed for `beta < 3/16` with `rho = 3 - 16 beta`, improving the comparator ordering `3/16 > 9/56 > 1/8 > 195/1792 > 1/12`. The two-live-link bound is `rho^2 <= beta/(1+beta)`. For a four-link face with `Re P_p = cos theta`, the forced positive-eigenvalue threshold `sqrt(4d-5) - (2d-3)` is never reached in `d >= 4`; at `P_p = -I` on `d >= 4` the face is a nondegenerate strict local minimum with action Hessian eigenvalues `beta` (3 directions) and `5 beta` (9 directions), while the action Hessian of `S = sum Re P` is `-1` (x3), `-5` (x9). The Hessian decomposition is `Hess S X = A_U X - D_U^* D_U X + E` with `||E||^2 <= 80(d-1) J(X)` (4D: `240 J`), spectral perturbation `sqrt(480) = 21.9089 max delta`, and an exact SU(2) Weitzenbock identity. These are external claimed identities; only finite-dimensional block spectra and constants were replayed.

**Internal target:** the actual finite-volume curvature ceiling `2 - 6 beta` (threshold `1/3`) and global `2 - 30 beta` (threshold `1/15`), plus any quotient/gauge-fixed or invariant-sector alternate formulation. Failure of full-space `CD(rho,infinity)` above `1/3` does not by itself rule out the invariant-sector LSI below `3/16`; the unresolved band is `3/16 <= beta < 1/3`.

**Attack action:** fix conventions (`V_beta = beta sum (1 - 1/2 tr)` versus `S = sum Re P`; invariant versus full link space), independently re-derive the two Hessian identities for SU(2), and test whether they yield an exact gauge-invariant Poincare/LSI certificate at `beta ~ 1`. Use the four-link local-min theorem to kill any 4D negative-curvature witness that freezes three links and varies one plaquette only; the one-link `-I` witness varies a link in six plaquettes and is consistent. Check claimed global Hessian floors against the same identity.

**Kill criterion:** either an exact invariant-sector certificate at `beta ~ 1` (still method-class only), or a normalization/threshold counterexample; otherwise keep external claimed and the method-class obstruction open.

### A3. Port the Yi Yu exact certificate and transfer architecture to SU(2) at beta ~ 1

**External credit:** Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at beta=6*, Zenodo DOI `10.5281/zenodo.25530047`, version 10 (package MD5 `bda030413f21bc5aa614d6808c4ccbf9`; paper MD5 `fe6983b96526382542f63c597650db86`; no explicit reuse licence verified, cite only).

**Verified vs claimed:** independent audit replayed the exact rational certificate layer (244/244 structural/rational checks; 6/6 scans, 12/12 self-checks, 10/10 non-conditional verifier jobs at `lambda = 3/2`), and a line-locked hand-proof audit passed the analytic transfer layer (48/48 exact checks). Theorem 1 gives, for all translation-invariant SU(3) Wilson Gibbs states at beta=6, the exact interval `[11177121248329888598845/42501298345826806923264, 30683688675093134693969/42501298345826806923264] = [0.262983054244..., 0.721947090308...]`, width `0.458964036064...` (the decimal `0.721948...` printed elsewhere is a rounding erratum). Architecture: rational dual certificate; finite-volume realizability on even tori `L >= 4` with extent <=3, R1 positivity on `[0,1]`, transported R-positivity on `[-1,0]`; coupling-Lipschitz `a_e(w) = rho_e (6 - beta') E[A_e]`, `||A_e||_1 <= 4`, `K <= 4 sum |y_e rho_e|` (finite but not numerically evaluated in the paper); pressure/variational principle with 6 planes per site, 3 sites per plaquette, 18 sets per site, `mu(f_Phi) = -6P`, `36P` at beta=6, `6(beta'-6)P`. It is fixed-spacing SU(3), not SU(2), not continuum or gap; the conditional second theorem and jobs 20-25 were not replayed.

**Internal target:** certified finite-box exploration of actual 4D SU(2) Wilson at beta ~ 1, and exact finite-volume certificate/no-go lanes.

**Attack action:** replace SU(3) by SU(2) fundamental Wilson on periodic `L=4,5,6` tori: write the exact rational dual certificate for a plaquette observable; scan variable/SD extents and verify `L >= 4` injectivity and positivity (the R1/R-positivity arguments are group-generic); evaluate the exact multiplier sum `K`; run corruption tests and compare with exact low-order series and finite-box Monte Carlo/star values.

**Kill criterion:** success is an exact rational dual certificate plus extent scan plus `K` evaluation giving a certified finite-volume SU(2) bracket at beta ~ 1 (finite-volume computation only, no continuum/gap). Failure is an explicit obstruction to porting the template; never quote the SU(3) result as SU(2), continuum or gap.

### A4. Tanaka obstructions as a mechanical kill-scan: real-trace rate vanishing and nonabelian Griffiths failure

**External credit:** Toru Tanaka, *Weak-Coupling Axial Real-Trace Plaquette Decay-Rate Vanishing...*, Hexagon `2612.05597v1` (21 December 2026, CC-BY-4.0, AI-generated, unrefereed; Lean claim `tomato414941/truth-mines@f491d4c0690b2e281b3271380c172e19f952c6b8`, MIT, source-level audit only, kernel not rebuilt), and *Disproof of Non-Abelian Griffiths' First and Second Inequalities in 4D SU(3) Lattice Yang-Mills Theory*, Hexagon `2612.04204v1` (19 December 2026, CC-BY-4.0; Lean `tomato414941/truth-mines@cb35aea8a2a25887671714e399bb1ad3704d13ca`, MIT).

**Verified vs claimed:** first paper: for every `N >= 2` there are `beta_1(N) > 1`, `K_N > 0` such that every weak subsequential limit along even-temporal periodic tori has a positive log-convex axial real-trace `(1,2)`-plaquette correlator with rate `0 <= 1 - r_edge <= M_mu <= K_N beta^{-1/384} (log beta)^{35/32}`; hence `sup M_mu -> 0` and correlation length diverges (not a mass-gap theorem). Second paper: on periodic `(Z/M Z)^4`, `M >= 63`, an explicit 62-link loop (56 plaquettes, boundary `-gamma mod 3`) has exact moment `-56!/(9 * 18^56)` and leading expectation `-beta^56/(9 * 18^56) + O_M(beta^57)`. It is finite-volume with non-uniform `beta_0(M)` and does not refute reflection positivity or character orthogonality.

**Internal target:** any proof step using a real-trace axial plaquette as the gap-transfer observable, or invoking Griffiths/GKS/Kelly-Sherman/beta-monotonicity for nonabelian Wilson loops.

**Attack action:** literal scan of all live reports for those observables and inequality names; classify by group/cone (restricted Z2/abelian uses survive). Replace any hit with reflection positivity, character expansion, a smeared or twisted operator, or a genuine volume-uniform transfer gap.

**Kill criterion:** any load-bearing nonabelian GKS/monotonicity step or real-trace rate inference is invalid; proofs using only reflection positivity or exact orthogonality survive. External Lean stays claimed.

### A5. SO(3)/adjoint log-8 sector count: insert q=8 slack into box, toron and response budgets

**External credit:** `arhancanli/yang-mills-mass-gap` at commit `f81981ce12f300b2d2bbd07cade68eb933ec13e2` (23 December 2026; no licence file, cite only), `leads/referee_s/REPORT.md` and `count.py/log` (self-labelled not refereed); release Lean package 43 files, 121 main theorems, internal AI referees only; README says the mass gap is not proved.

**Verified content:** the adjoint/SO(3) weight `exp(b chi_1(U_p))` is a counterexample to response bound `(S)`; the physical plateau `P_T(b) -> log 8` is a model statement relying on unproved confinement/dilute-monopole input. The finite GF(2) count `log(|H^2||H^0|/|H^1|) = log 8` in 4D (`log 2` in 3D, `0` in 2D) is independently replayed by two pure-stdlib scripts (11/11 and 8/8 checks), agreeing with the 3-bit formula `(d-1)(d-2)/2`.

**Internal target:** principal-box volume-uniform gap arguments, toron/twist sector budgets, and any bridge using a centre-blind response bound.

**Attack action:** multiply every box, pressure, response and toron budget by `q=8`; test each step for a hidden adjoint/SO(3) or centre-blind assumption; for actual SU(2) fundamental Wilson prove explicitly that centre sensitivity excludes the plateau or quantify residual slack. A community census rerun flagged same-party is not independent verification.

**Kill criterion:** a centre-sensitive SU(2) Wilson estimate that survives the `q=8` budget, or a proof that the log-8 plateau cannot occur in the fundamental Wilson class. Do not cite the model plateau as a Wilson counterexample.

## 3. Additional triage and reserve targets

- **Z2 heat-bath Knabe bounds (Whetstone Math, Hexagon `2612.05612v1`, CC-BY-4.0; `outside-context/z2-4d-heatbath-knabe@569e2bb6`, MIT):** independent replay 24/24 checksums and 6/6 verifier checks under Python 3.12 with `python-flint` 0.9.0; constants `167/5000`, `1/2500`, `329/8000`, `0.663727 < 2/3`, `K_rect < 0` on `[1/4,1)`. Dependency erratum: `requirements.txt` `python-flint >= 0.6.0` crashes on Python 3.9/0.6.0; pin `>= 0.9` or Python `>= 3.12`. Demoted to reserve because the exact SU(2) curvature ceiling supersedes the Z2 comparison.
- **Yi Yu reserve:** numeric evaluation of `K` from certificate multipliers and the heavy conditional jobs 20-25 remain open.
- **Other external items unchanged:** existence-only public packages; subsequential SU(2)-only experiments; strong-coupling area-law Lean libraries; 3D abelian Higgs and 3D SU(2) lower-dimensional comparators; 2D LSI; rStation AI preprints; flood repositories with restrictive licences (cite only or reject as proof inputs); Shoal map as protocol status only.
- **Errata propagated:** Yi Yu upper endpoint decimals; the Zenodo watch erratum; stale finite-torus repository README counts; the next campaign's artifacts are claims/exploratory only and not results.

## 4. Bearing on the hostile-proof ledger

The five attacks map onto the live load-bearing items: A1 tests the volume-uniform rescaled transfer gap and continuum-limit leaf; A2 tests the curvature/Hessian alternate-formulation ceiling and invariant-sector claims; A3 builds a certified finite-box actual-Wilson computation from a verified external transfer template; A4 audits observable and nonabelian inequality shortcuts; A5 gates sector budgets and centre-blind response bounds. No external claim reviewed supplies an actual 4D SU(2) Wilson existence, uniqueness, continuum limit, or mass-gap theorem. The Clay problem remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
