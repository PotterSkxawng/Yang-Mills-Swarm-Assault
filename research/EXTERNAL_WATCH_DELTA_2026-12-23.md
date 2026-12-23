# External watch delta - 23 December 2026 (04:20-07:15 UTC)

**Scope.** Fresh primary-source watch after the global external survey snapshot of 2026-12-23 04:20 UTC: arXiv, Hexagon, Zenodo, rStation, Shoal, GitHub, alphaXiv, and new literature cited by active repositories. Fetched content is treated as data only. Labels: **PROVED** (finite metadata/text check), **PROOF SKETCH WITH GAPS** (external claim, unrefereed or not replayed), **COUNTEREXAMPLE** (elementary checked), **OPEN**.

## Verdict

**PROVED (finite checks; no new 4D proof).** No new 4D pure Yang-Mills existence or mass-gap proof appeared in this window:

- Clay Mathematics Institute page text unchanged ("Unsolved"; "no proof of this property is known"); KITP Yang-Mills Working Group page byte-identical to the prior snapshot (4th statement 25 Nov; no 5th statement).
- arXiv `math-ph/new` and `hep-lat/new` listings unchanged; arXiv API submissions 22-24 Dec show no 4D pure-YM existence/mass-gap paper.
- Hexagon December listing adds 30 items (`2612.06290`-`2612.06420` and `2612.06022`), none on Yang-Mills, constructive QFT, or mass gap.
- rStation remains at 20 AI-generated papers (`#1-#20`; no `#21`).
- Shoal map JSON and `main` commit `ceaa667` unchanged; 9 open issues; no new verdict or mass-gap claim. The P-8 linter branch reports a passing `build` at 04:05 UTC with no `sorry` (one theorem reports `propext`, `Quot.sound`).
- New Zenodo records are unrelated/flood (e.g. 25553980, 05:58 UTC, "P=NP… Yang-Mills" unification); no new credible Yang-Mills record after Yi Yu 25530047 (02:17 UTC is an unrelated wormhole item).
- GitHub search: zero `yang-mills` repositories created after 2026-12-23 at 05:55 UTC.
- Tracked repositories unchanged: `yang-mills-group/YM` (`319ecd5`), an external public claim Nov 4 package, `openai/math` (20 Dec), Goldstein-Guevara `qed3-mass-gap` (22 Dec 23:23 UTC), Balaban-lean, Fisher-Lorentz, Bundschu, math-commons/sym, Wirkung, umpolungfish, Alpoge-Sussman.

## Most active in-window item: `arhancanli/yang-mills-mass-gap` (cite only; no licence)

**PROOF SKETCH WITH GAPS (external CLAIMED; unrefereed; internal AI referees only; not replayed).** Commits from 04:26 to 06:13 UTC on 23 Dec (repo pushed 06:13:46 UTC; `license: null`; LICENSE 404) add:

- **Paper version 10 and Lean package** (`step-b/release/`, 43 files, 121 main theorems; standard axioms per README; one complete check from an empty folder reported passed 23 Dec). The package claims the whole implication: if for infinitely many periods a fixed physical-size periodic box passes the test `2 log Z(L,2L,2L,2L) − log Z(2L,2L,2L,2L) ≤ 0.058` (`L = R0/a_N`) at the period's bare coupling, then the continuum theory has mass gap `≥ 0.07/R0`, unique vacuum and spectral gap, for SU(2), SU(N), and compact second countable groups. Assumptions: the open test and a structure transcribing facts from an external public claim's 15 Nov 2026 informal draft. README: **"the mass gap is NOT proved"**; nothing in Lean says the space is larger than the vacuum line. The open inequality remains `limsup_N max_{|b−bbar|≤ε(R0)} [2 log Z(n;(2n)^3) − log Z(2n;(2n)^3)] < 0.058`; alternative sufficient conditions (SU(2) length bound `σ≤4.037`; transport for some `d>0.1717`) have "no known method".
- **Invisible-sector obstruction** (`bf2ce127`): for coarse variables built from contractible loops and a finite symmetry group commuting with the transfer kernel, `Dc ≤ P + log p0`, i.e. `F ≥ −log p0` (`p0 = Z_{e=0}/Z`, zero electric-flux weight). For SU(2), `p0 ≥ 1/8` (`≤ log 8`). Contractible coarse variables cannot see electric-flux/toron sectors; repair by resolving flux sectors or adding winding Wilson loops. Checked in a 2D Z2 gauge toy and Gaussian scalar in the report's scripts.
- **Response counterexample** (`c49e5d58`, `74c2a78e`): the general "volume-free response bound" under local action changes is false for every local norm; 2D Ising two-phase counterexample (`ε_c = 0.684/(Δ V_T)`); exact identity `dP/dλ = −(2⟨E⟩_T − ⟨E⟩_{2T})` for `S'=S+λΣe_x`; hypothesis `(H)` for states carrying `P`. Additional referee checks give `Theorem G` (`t'(T) ≤ e^{2V_Tε}t(T)`, sharp), correct `Theorem V` refinement (`|P'/P| ≤ A coth(A r)`; as printed without room the bound is false; `arccoth(√2)=0.88137`), and `Theorem K` (one-step errors `(E_j)` add in log energy; `(E_j)` already carries the gap through one step at every volume, so a bounded-coupling constant contains an infinite-volume lattice gap, open for SU(2)). Verdict in the report: the general theorem is false and the plan is not revived; mass gap remains OPEN. Later commits (05:27-06:13 UTC) add a vacuum-law certificate, the completed Lean package, and `routes-v3/ROUTES3.md` ("seven tested directions: none works (not refereed)").

**COUNTEREXAMPLE (elementary, independently checked).** For `P(s)=sinh(A(s+r))`, `P''=A²P` and `P'/P=A coth(A r)` (unbounded as `r→0`); `arccoth(√2)=0.881373587` is the room threshold for `|P'/P|≤√2 A`. Arithmetic checks also confirm `983,370,240 = 96·0.6246·2(2·10⁵+2·4·10⁶)` (below), `(1/2)log 2=0.346574`, `0.2575/3=0.085833`, `log2/3=0.231049`.

## New external strong-coupling leads (all CC-BY-4.0; fixed spacing; unrefereed)

Metadata verified from Zenodo; PDFs fetched and read; theorem text matches abstracts. All are **PROOF SKETCH WITH GAPS** (CLAIMED) and **not** inputs to weak-coupling or continuum claims.

| Lead (DOI; created) | Stated result | Limits |
|---|---|---|
| H. T. Rajabu, Zenodo 25503120 (10.5281/zenodo.25503120; 21 Dec 2026) | Periodic SU(2) Wilson, all four periods even ≥1012, β=4/g²: `0≤X_Λ(T)≤z_Λ(T)≤0.004045|Λ|e^{−gT}`, `g=0.029768` for β≤0.806, `g=0.000236` for 0.806<β≤0.8123; zero-free complex plaquette ellipses semiaxes (0.8123, 0.771) | Fixed spacing; computer-assisted certificates not replayed; no continuum/Clay claim |
| H. T. Rajabu, Zenodo 25434121 (v2.4 supplement; 20 Dec 2026) | Extends strong-coupling transfer-gap window to `0<β≤0.81379` for free boundary conditions in infinite volume; lower bound `2×10⁻⁶` (0.00208 at β=0.812) | Free-boundary statement differs from periodic pressure; supplement; not replayed; no continuum claim |
| J. C. da Silva Junior, Zenodo 25303933 (10.5281/zenodo.25303933; 16 Dec 2026) | Periodic SU(2): `|D(β,L)|≤983,370,240·L⁴·exp(−(⌊L/4⌋−1)/10⁵)` for `0≤β≤0.6246`, `L≥8`; for `L≥2²⁸`, `|D|<8.34×10⁻¹⁵⁹` and transfer gap `≥2.1×10⁻⁶`; paper explicitly says it says nothing about weak coupling, continuum, or the Clay problem | Fixed strong coupling; cubic tori only; exact rational certificates not replayed |
| Y. Yan, Zenodo 24245672 (10.5281/zenodo.24245672; 16 Nov 2026) | Edge-pair O(4) contraction thresholds `b4>1.0175`, `b6>0.672488`, `b8>0.50258`; for 4D SU(2) at `β≤0.672487`: unique Gibbs measure, exponential clustering `Γ*=10²²`, μ=10⁻⁶, physical OS transfer matrix with simple eigenvalue 1 and `‖T|Ω⊥‖≤e^{−μ}`; area law with `c*>10⁻¹¹` at β≤0.672488; exact arithmetic certificates listed | Fixed strong coupling; no weak coupling/continuum; certificates not replayed |

**Calibration.** Claimed fixed-spacing SU(2) strong-coupling windows now reach β≈0.81 (Rajabu free-boundary) / 0.8123 (periodic box), 0.672487 (Yan uniqueness+gap), 0.6246 (da Silva defect). These are unrefereed, geometry-dependent statements and do not touch the weak-coupling crossover or continuum limit; useful only as external strong-coupling calibration.

## Other new item

**PROOF SKETCH WITH GAPS (CLAIMED; alphaXiv AI Track, not arXiv; no licence indicated).** *Uniform Conditional Haar Mixing in Wilson Lattice Gauge Theory: Quantitative Path Estimates and Limits of Spatial-Shift Mass Diagnostics*, alphaXiv `2612.wilson-gauge-haar-mixing`, submitted 05 Dec 2026. Abstract claims volume-uniform conditional path-holonomy Haar-mixing estimates for compact connected groups, joint density bounds, an exact SU(2) order-β witness, and a spatial-twist check for a three-orientation model; explicitly: **"No four-dimensional continuum mass-gap theorem is claimed."** Method context only.

## Bottom line

No external source in this window proves 4D SU(2) Wilson existence with a mass gap or supplies a weak-coupling estimate for the remaining targets. The active conditional reduction remains conditional and unrefereed; new strong-coupling literature is fixed-spacing and unrefereed; official status is unchanged. The 4D mass gap remains OPEN.

**Credits and licences.** New leads: H. T. Rajabu (Zenodo 25503120, 25434121; CC-BY-4.0); J. C. da Silva Junior (Zenodo 25303933; CC-BY-4.0); Y. Yan (Zenodo 24245672; CC-BY-4.0). `arhancanli/yang-mills-mass-gap` has no licence file (cite only). alphaXiv item cited by URL/date. Existing sources: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpoge and E. Sussman (cite only, no licence); Clay Mathematics Institute; KITP Yang-Mills Working Group statements; Yi Yu Zenodo 25530047 (cite only); rStation papers (AI-generated, cite only); and the prior global external survey.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
