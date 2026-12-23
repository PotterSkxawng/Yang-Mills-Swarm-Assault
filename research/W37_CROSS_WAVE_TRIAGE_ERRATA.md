# report cross-wave triage and global errata ledger

**Role:** report Chief Referee B (cross-wave triage and errata) · **Snapshot:** 2026-12-23 07:30 UTC (revised live snapshot)

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson targets remain `OPEN`. No top-tier or a candidate result-eligible result was found.

## 1. Verdict

1. **Bottom line.** The report wave produced substantial exact finite-algebra, finite-lattice/finite-group spectral, formal-series and model-class results, plus a large errata queue, but **no theorem or counterexample closing an actual 4D SU(2) Wilson step**. mass-gap route (`E`, `(B°)`/`(B_tun)`, principal-box `(CTL)_s`/`(P)`/`(FV-LIM)`, Smith `E`, `(CF)_SN`, `(UCA*)`, `(O4c)`, `c_2^∞=B_L`, mass gap) and mass-gap routeI (`(H2)_diag`, `BP_loc`, `M2`, weighted coherence `(W)`, fibre margin `α_D`, seam orthogonality, common-mode elimination) remain `OPEN`. **top-tier: 0. a candidate result-eligible: 0. Clay problem: OPEN.**
2. **Coverage.** At 07:26 UTC the slot scanner classified 406 reports as substantive, 23 as skeletons, 2 absent and 1 without a report. All 406 substantive reports contain canonical labels, and a hostile overclaim scan over all of them found zero positive overclaims. Region referees for openings 1-27 and 32-35 independently reported no actual-Wilson closure and no top-tier/a candidate result candidate; the opening-40 red-team synthesis (168 checks) independently confirmed the C=1 coherence adjudication and the seam row-sum correction.
3. **One substantive mathematical conflict required referee adjudication:** the sharp product-Gaussian coherence constant (C=1 vs C=10/9 vs C=2). Independent exact cube-cut enumeration and the sign-Gram proof resolve it in favour of **C=1** (section 2). The C=10/9 and C=2 counterexamples are refuted. Actual Wilson coherence remains `OPEN`.
4. **Global errata ledger.** 28 report delta entries were confirmed and reconciled with the public `ERRATA.md` baseline and the 34 pending report entries. The report canonical register independently confirms 12 errata (six public-facing). All arithmetic checks passed (87 PASS, 0 FAIL), and the coherence adjudication was reproduced by exact rational/algebraic enumeration.

## 2. Exact adjudication: product-Gaussian coherence constant is C=1

**Conflict.** One sibling report claimed a full-space product-Gaussian theorem `R_coh(g) ≤ n'^3` with sharp C=1 via a sign-Gram argument. A second claimed sharp C=10/9 with the pair formula `[256+10(n'-2)^2]/[n'(9n'+174)]`. A third claimed sharp C=2 with `2(1-2/n')^2/(1+14/n')`. Later summaries quoted C=2 or marked the question open.

**Independent referee computation.** Using the exact 4D straight-path cube geometry, all cubes were enumerated by cut set and outside-sign vector for n'=4,6,8 (with the legal torus side L=2n'+4), and Hermite/conditional-expectation inner products were evaluated exactly in Q(sqrt 2). Results for `R_coh(He_a(c_e)He_b(c_f))/n'^3`:

| Pair geometry | Observable | n'=4 | n'=6 | n'=8 |
|---|---|---:|---:|---:|
| adjacent longitudinal | He1He1, He2He2, He1He2, He3He3 | 1 | 1 | 1 |
| transverse offset 1 | He1He1 | 1/11 | 4/21 | 9/34 |
| transverse offset 1 | He2He2 | 13/37 | 20/63 | 95/282 |
| transverse offset 1 | He1He2 | 1/5 | 16/63 | 31/98 |
| transverse offset 1 | He3He3 | 415/959 | 508/1533 | 663/2170 |

**Findings (`PROVED`/`COUNTEREXAMPLE`).**
- Adjacent longitudinal pairs attain `R_coh/n'^3=1` exactly, consistent with the sharp C=1 sign-Gram upper bound `N ≤ n'^3 D` (nonpositive off-diagonal sign Gram and `N(A,σ) ≤ n'^3`).
- Transverse first-chaos values `1/11, 4/21, 9/34` match the corrected formula `2(1-2/n')^2/(3+10/n')`, not the C=2 formula `2(1-2/n')^2/(1+14/n')` (which gives 1/9 at n'=4). The C=2 counterexample is wrong.
- Transverse He2He2 values `13/37, 20/63, 95/282` differ from the C=10/9 pair formula (37/105 at n'=4, limit 10/9>1). The sign-Gram theorem forbids any value above 1, so the C=10/9 counterexample is refuted.
- **Canonical verdict:** in the non-gauge product-Gaussian straight-path testbed, `R_coh(g) ≤ n'^3` for all mean-zero coarse g and all chaos orders, with sharp constant **C=1** (`PROVED`). Summaries that cite C≥2 or C=10/9 as sharp are stale. This is a model-class theorem; it does not prove actual Wilson all-`g` coherence, which remains `OPEN` (the leading Wilson V2 channel forces C≥1 asymptotically).

## 3. report results by area (all actual-Wilson targets `OPEN`)

- **Openings 1 and 4 (toron/principal box).** Reduced constant-mode Ritz/inertia certificates exclude `(B°)` for beta >= 0.102 (K=28) and beta >= 0.21 (K=10); period-pi V_nz oscillation 3.374904 lies below all allowances; global one-loop holonomy extrema proved for all shapes. Principal box: PTE(4,3)/Thue-Morse finite-sampling barrier, sharp rank-K Newton tightness, escape dichotomy, and all-L>=2 straight-path block-spin equivariance (removing the old odd-L restriction).
- **Opening 5 (flux/twist).** Exact finite-N master flux-vacuum-twist inequality, all-twist threshold `r_all(M,A)`, exact cubic orbit/tetrahedron calculus, piecewise one-twist LP, strict single-sector flux-vacuum splitting, exact 2D finite-group and SU(2) heat-kernel benchmarks, and a convention audit separating magnetic 't Hooft flux from principal-box electric twists.
- **Opening 6 (zero-free to B°).** Exact two-state iff; exact multi-state criterion `S_M <= delta iff q_M - log M_eff >= a_*`; sharp shift `log(d-1)`; the bare top-gap criterion is refuted for every epsilon>0 and for growing rank; zero-free strips or analyticity alone are insufficient; quantifier repair of earlier two-state toys.
- **Openings 9/10 (series and closure).** Exact cumulant recursion, beta^16 coefficient reconciled to -3427667/11415217766400 (conditional on two mixed-spin amplitudes), m4/t^16=1/41472000, kills through N<=29 with all-N reduction to _0F_3, support counts through area 16, and the beta^10 connected pair flag shown spurious (`3 beta^10/524288` correct).
- **Openings 11/12 (polymer and constructive RG).** Exact 78-neighbour cube independence polynomial with eight simple negative real roots (Sturm proof); formal profile ceiling raised to 0.554-0.600; prior R_tail bound refuted as written; 0.539 remains a sketch with gaps. Constructive RG: exact beta^10 connected residual 3/524288, repaired `(UCA*)` specification, rank-2 counterexample showing X_T<=1/8192 does not imply psi_T<=1/4097, and the 437->463 monomial correction.
- **Openings 13/15 (coherence and fibre).** Sharp C=1 product-Gaussian theorem adjudicated above; exact fibre-factor sandwich `W/c0 <= kappa <= alpha_D W`; exact compressed-operator criterion; persistent reflection-positive all-to-all Gaussian kappa=675/3619; sharp abstract S1/S2 blocks.
- **Openings 17-27.** Pinning replication and report errata; higher-chaos first-chaos failure with rational certificates; general-block delta^2<=alpha*beta*kappa and improved conditional Gram-closure constants; exact 16-offset seam overlap matrix and corrected actual row sum `64n'^3-216n'^2+248n'-97` (values 47,1535,7439,20831); boundary-only dichotomy; Wilson-rigidity classification (`W_n=0` gives the Wilson curve or exceptional centre-supported period-2 law; finite truncations never force Wilson; cyclic Z_q for q>=3 violate, Z_2 is the exceptional case); exact gauge-compression budget.
- **Openings 28-38.** Complex-B holomorphy and sharp N_b extremal; c2 neutral-mode classification and scheme-covariance erratum; dilation p>4 surjectivity repair; weighted `(I1')_varpi` exact admissibility/martingale/floor classification; channel power `sigma=7-min(d_C,w)` with minimal subtraction set {0,4,5}; repaired wall bridges and finite-group separators; Borel critical-manifold exponent rule (nonabelian S^2 orbit gives a pole, not a log).

## 4. Global errata ledger (summary)

**Public-facing stale claims confirmed (report register plus this audit):**
1. Anisotropic linear scaling `Omega_allow(shape)=kappa Omega_allow(iso)` is false; the correct nonlinear rule is `log(sum_j exp(-kappa lambda_j)/delta)` (K=2 counterexample: kappa=4 gives -14.1084, not +12.9241); the quoted crossover T/ell=0.881364 is an artifact.
2. The odd-L restriction in straight-path block-spin sector equivariance is unnecessary; the identity holds for all L>=2.
3. Gram-closure validity requires `n >= max(4, K0+2K1)`, not `max(4,2K1)`; the displayed boundary formula should read `K0+2K1+8K1/(1-a)` (`K0+10K1` at a=0), not `K0+6K1`.
4. Wilson single-plaquette V2 channel: `A0=(n'+1)(n'+3)/n'^2 -> 1` (not 1/4) and the weighted quotient tends to 1/64 (not 1/16). A later report still repeated the stale 1/16.
5. Gauge-invariant corner covariance is `2/(8+m^2) I3 <= (1/4) I3`, not >=.
6. Strict character-positivity values are `N_pos(20,50,100)=(44,112,224)` (not grid values 36,56,78), and the strict N=32 failure is 15.0929 (not 17.10).

**Internal/referee errata (highlights):**
- report listed multiplicity-weighted Krawtchouk sums as eigenvalues; true eigenvalues of the 16x16 overlap matrix are 1535, -91, -25, 5, -1 with trace 1040.
- report (C=10/9) and report (C=2) product-Gaussian counterexamples refuted; report/415 summaries stale (section 2).
- One report's item 9 was a false erratum against the thin-torus constant: the correct value is `Z_2(3/2)/(2 pi)=1.437745544888`, not 0.50832.
- A claimed counterexample to the toron Ritz value was a scaling-convention artifact; the two reports agree under the common dilation convention.
- Leading-order varpi formula overstates the certified bound; a stale check log contained 2 FAIL lines and must be regenerated.
- Checks-log issues in two Opening-32 slots (one SyntaxError; one 52 PASS/11 FAIL snapshot with a wrong pass-set count; exact enumeration gives four downward-closed pass sets, unique minimal {0,4,5}).
- Single-plaquette/zero-branch errata: angle-density wording has total mass 1/2; period-2 centre mixture is the correct positive law; zero-case branches include non-Haar families; one "no 6j=-1/2" claim misses the spin-0 entry -1/2.
- Prior-wave corrections confirmed in report: report boundary K/validity, report R_w polynomial typo, report raw-union vs actual row sum, report L=4 per-chaos limit 1/2 not 0, report eps_X typo, report cyclic Z2 exception, report p>4 surjectivity/tower defect/K_eta integrality, C2_UNIFORM covariance display, report E1-E4, report sigma_eff formula, report sequence-legality quantifier, report supermartingale wording, report detV/free-rotor roots, earlier working reports odd-L, report sharp N_b extremal.
- **Additional region-referee / red-team errata:** one Opening-15 public candidate has a wrong generalized reflection-positive parameter family (gamma kept fixed; false a=0 leakage 1/2209) and must be held; the earlier claimed long-correlation divergence ~3.3 sqrt(V) in Opening 16 is refuted with exact finite limit 22.5487056 at rho=1/2; report proves the all-d product-measure sector-covering/singleton-max theorem; report's citation of the old divergent witness is stale; report's rational witness values are r6=541/36 (N=1) and 961/64 (N=2); the claim that 2D SU(2) torus normalization was unresolved is stale (exact compact formula adjudicated; beta thresholds 1.02560/2.72511); report's reported SyntaxError was fixed/stale (current log 8395 PASS/0 FAIL); report prints stale rounding 9.010852311503 (true ...1502157306); report's description of the raw union 2145 as the actual seam row sum should read 1535.

**Public documentation and pipeline actions (integrator-owned):**
- `OPEN_PROBLEMS.md` item 8 still asks raw `R_coh <= C n'^2`; item 19 says windows stop near 0.36 and G2-rest unproved at 0.4/0.5, contradicting the conditional hybrid 0.539 in `STATUS.md`; `docs/FORMALIZATION.md` says source files avoid `sorry` while the draft ChallengeV02 contains one intentional target `sorry`; `TARGET.md` says no Lean challenge exists yet.
- Export sanitization over-replaces "an external public claim" with "an external public claim" and replaces Lean module labels such as earlier working reports with "report", damaging credit lines and module names; bare "the public repository" survives markdown sanitization; helper files and manifest metadata bypass sanitization; many inbox packages are byte-identical duplicates, and one destination is submitted by two slots.
- Integration queue snapshots showed a stall then resumption; 388 of 459 queued copies failed at least one gate as-is, only 71 copies (48 unique slots) passed. Three inbox directories lacked manifests. Disk pressure and host load were alerted earlier in the wave; public gates themselves passed at snapshots.

## 5. Tier-status screen

No report report closes or refutes a named actual-4D-SU(2)-Wilson step. The strongest results are exact model-class theorems or conditional algebra: product-Gaussian C=1 coherence (non-gauge), the Opening-6 B-degree classification (finite analytic Perron-Frobenius families), Opening-27 Wilson-curve rigidity (single-plaquette central measures), Opening-4 finite-sampling/rank-K/escape/all-L spectral algebra (abstract transfer operators), Opening-5 flux/twist polytope (finite-N algebra with actual Wilson sector data missing), and improved conditional Gram-closure constants (conditional on open M1-M3/kappa inputs). **top-tier: 0. a candidate result-eligible: 0.**

## 6. Open items and credits

- **Open:** all actual 4D SU(2) Wilson targets remain `OPEN`; residual skeleton slots at snapshot were still live and covered by region/support syntheses; no refunding of stale summaries (C=2/C=10/9, 1/16 quotient, 0.50832, raw-union 2145 row sum) should enter the public archive.
- **External credits (status unchanged through the report external survey):** Clay Mathematics Institute problem page (Unsolved); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the an external public claim October package in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit and no mass gap); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); KITP Yang-Mills Working Group statements 3 and 4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and Hexagon 2611.00321v2/2611.00369v2 (Apache-2.0/CC-BY-4.0; 3D abelian Higgs, not 4D pure YM); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0; 3D SU(2)); rStation papers (AI-generated, unrefereed, cite URLs only); Shoal/OAI Lean repos and other external items as detailed in `GLOBAL_EXTERNAL_SURVEY.md`. All external claims are comparators, not inputs to any actual-Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
