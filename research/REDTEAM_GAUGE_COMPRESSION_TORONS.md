# report - R1 Red-Team, Opening 26: Gauge compression, physical torons and testbeds

**Slot:** report · **Role:** R1 Red-Team · **Opening 26:** Gauge compression / physical torons and testbeds
**Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive`

---

## 0. Verdict at a glance

1. **No actual 4D SU(2) Wilson proof or refutation is produced; all actual-Wilson H2/BL/X_avg/mass-gap targets remain `OPEN`.** Gauge compression is an exact orthogonal reduction on the gauge-invariant algebra `\mathcal A'` (`PROVED`), but the stronger claims that the full-space H2/BL/X_avg frontiers are unchanged are false as stated; the report errata stand and are re-certified here.
2. **NEW exact positive-β counterexample to full-space vs invariant H2 equivalence in a local Wilson gauge model (`COUNTEREXAMPLE`, 2D Z2 toy, not 4D).** On fine `4×2 →` coarse `2×1` Z2 gauge with Wilson weight, the full-space single-link character `f=(-1)^{U_e}` (non-path vertical link) has `E[f|c]=0` and `T_c f=0`, so full-space H2 requires `C_A ≥ 1/E'(f)`. This equals `1` at `β=0`, `1.121762` at `β=0.5`, `1.509455` at `β=1`, `1.982427` at `β=2`, and tends to `2` as `β→∞`. On the exact 512-dimensional gauge-invariant algebra `\mathcal A'`, matrix-free generalized power iteration gives `sup_{f∈A'} ⟨f,Pf⟩/⟨f,L'f⟩ = 1.0000000` at `β=0,1,2` (`NUMERICAL`, exact orbit operators, double precision). Thus the invariant frontier has `C_A^{min}=1` while the full-space frontier has `C_A^{min}>1` for every `β>0` (and `≥2` at large `β`). This upgrades the β_W=0 4D endpoint counterexample to a positive-β local gauge measure.
3. **Toron-sector definitions resolved (`PROVED` algebra + exact finite checks).** The straight-path block map doubles the raw holonomy angle `θ_μ→2θ_μ`, which is 2-to-1 on raw `R/2π`; however gauge equivalence includes periodic large gauge shifts `θ_μ~θ_μ+2π/M`, under which the gauge-invariant flat moduli are `θ_μ mod 2π/M` and coarse length-`L` winding holonomy equals fine length-`2L` holonomy. Hence `c` is bijective on gauge-invariant flat torons and `Q=I` on the flat-connection law; the exact flat law is singular/measure-zero and implies nothing uniform about near-flat Wilson fluctuations. Physical flat torons are retained by gauge projection and are fatal to the one-box trace `(B°)` at `β_eff>0.0247291` in the rotor model (report) but benign for exact flat-law H2.
4. **Gauge-invariant 1D/2D/3D testbeds have a strict hierarchy; none substitutes for 4D.** 1D pure gauge: `A'` is 2-dimensional (holonomy), `c` preserves/reconstructs it, `Q=I`, `P=0`, H2 is vacuous. 2D Z2 gauge: exactly solvable; 512 physical orbits on `4×2` = `4 torons × 2^7 fluxes`; exact partition identity verified; reduced 2×2 transfer matrix eigenvalue ratio `(tanh β)^{L_y}`, string tension `σ=-log tanh β`; not an unsolved H2 testbed. 3D Z2 gauge has a finite-β deconfinement transition (textbook `β_c≈0.7614`, 3D Ising universality; not re-derived here), so its transfer gap closes there and it cannot model an all-coupling uniform 3D SU(2) gap.
5. **External comparators integrated with explicit limitations (`CLAIMED`, unrefereed unless noted).** Francescato's 3D SU(2) transfer-gap/area-law claims are 3D, β≤1.80, dyadic-volume, AI-generated, conditional on arithmetic/implementation certificates - not 4D. Misumi's `R²×T²` unit-'t Hooft-flux result is in a fixed nonzero-flux sector of a compactified 2-torus, fixed compact N, weak coupling, with center symmetry broken by the twist; it does not give the zero-flux torus/`R⁴` gap. report confirms no external input closes `E`, `(H1)`, `(H2)` or `P`. All credit/licences are in §4.

---

## 1. Inherited audit targets and exact corrections

The report Opening 26 target is the report Opening 23 target under a new label; primary claims audited are report `PURE_GAUGE_MODES.md` Theorem 2.1 and §3-4, report `GAUGE_ELIM.md`, and report `TORON_ZERO_MODES.md`. The report red-team findings are independently confirmed from the source texts and are restated here with exact labels (full logs in `the working archive*.log`; our own positive-β checks in §2.1):

| Claim (source) | Verdict | Correction / exact witness |
|---|---|---|
| `c(g·U)=ρ(g)·c(U)`, `A'=U A^c ⊕ H_⊥`; `P'_x,Q,L',T_c,M_x,D_x,S,A` commute with gauge averages | `PROVED` | Re-derived; exact reducing decomposition; no pure-gauge coordinate in either summand |
| H2 on `A'` is equivalent to full-space H2 on all `L²(μ')`; full-space Pareto frontier unchanged (report Thm 2.1(2), report Lemma 1(2)) | `COUNTEREXAMPLE` | 4D product-Haar `β_W=0`: single-link mean-zero class function `h` has `E[h|c]=0` and `E'_{n'}(h)=‖h‖²`, requiring `C_A≥1` on full space; on `A'`, report proves `C_A^{min}=n/(n+1)=n'/(n'+2)<1`, `C_B=1`. New: positive-β 2D Z2 Wilson counterexample, §2.1 |
| `‖S‖_{L²}=‖S|_{A^c_0}‖` and same optimal `ε_X` on `A^c_0` and full `L²` (report Thm 2.1(3)) | `COUNTEREXAMPLE` (to `ε_X` equality); norm equality unproved by splitting, not disproved | Exact 2D Z2 4×2→2×1 mixture `μ_ε=ε Haar +(1-ε)Unif(orbit)`: at `ε=0.1`, `ε_X^{full}=0.54719460` vs `ε_X(inv)=0.31342512` (ratio 1.746; same at 0.01,0.001); `D_x` nonzero on complement for `β>0`; `‖S‖` equality held numerically in tested examples to 8 digits, but the stated splitting proof is invalid |
| `B_c^*C_c(K_*)B_c=(2/(8+m²))I_3 ≥ (1/4)I_3 (m²≥0)` (report (3.6), report summary) | `COUNTEREXAMPLE` to displayed inequality; physical conclusion survives | Correct: `=(2/(8+m²))I_3`, `=1/4` at `m²=0`, `2/9` at `m²=1`, `1/9` at `m²=10`, positive for fixed `m²`, `≤1/4` for `m²≥0`; no uniform `1/4` lower bound; report corner mode `w=½·1` is pure gauge |
| `ker d_1=3(V-1)+12`; `ker B=180L^4=45L^4+135L^4` (report §3.2) | `PROVED` dimensions (GF(2) rank check; char-2 caveat for toron injection) | Independent 4D `M=4→L=2` ranks `255,765,64,15,15`; over R torons map injectively (`B A=2A≠0`) |
| Low-K projected free-Maxwell covariance table `λ_min=1.9430→104.0758` for `L=8→64`, `λ_min/L²→0.02540913` vs `1/(4π²)=0.02533030` | `NUMERICAL` replicated | Correct linearized transverse-photon propagator `C~1/K²`; see §2.4 for scope |
| Flat-connection law: `Q=I`, `S(1,1)` holds; physical torons retained; exact flat law benign | `PROVED` for exact flat holonomy law only; near-flat uniform control `OPEN` | §2.2; singular law, H2 vacuous; physical torons kill `(B°)` at `β_eff>0.0247291` (report) |
| Actual 4D SU(2) Wilson H2/BL/X_avg/H1/mass gap | `OPEN` | No breakthrough claim is made |

---

## 2. New exact results and red-team checks

### 2.1 Positive-β separation of full-space and gauge-invariant H2 (`COUNTEREXAMPLE`, 2D Z2 Wilson toy)

**Model.** Fine torus `4×2`, coarse torus `2×1` (`b=2` straight-path), fine cube `n'=2`, coarse cube `n=1`; Z2 gauge field on links; Wilson weight `w(U)=exp(-2β·#\{negative plaquettes\})` (constant factor dropped). The gauge group has 128 distinct transformations (rank 7), giving 512 fine gauge orbits of size 128; the gauge-invariant algebra `A'` has dimension 512. The coarse map uses 8 of the 16 fine links (`c`-path links `[0,1,3,4,8,9,11,12]`); link `e=5` (vertical, base `(1,0)`, `μ=1`) is non-path.

**Full-space witness `f=(-1)^{U_e}`.** Exact enumeration over all `2^{16}` fine configurations gives `E[f|c]=0` (so `Qf=0`, `Pf=f`, `a=‖Pf‖²=1`) and `⟨f,T_c f⟩=0` (to `10^{-34}`). The fine-cube Dirichlet form is `E'(f)=(1/n'^2)∑_{x∈Λ'} E[Var(f|F'_x)]` (sum over all 8 anchors, `n'^2=4`). Full-space H2 `(1/C_A)⟨Pf,f⟩+(1/C_B)⟨T_cf,f⟩≤E'(f)` therefore forces `C_A ≥ 1/E'(f)` for every finite `C_B>0`. Exact values (`check_full_vs_inv.py`):

| `β` | `E'(f)` | `C_A^{full} ≥ 1/E'` |
|---:|---:|---:|
| 0.00 | 1.000000000 | 1.000000 |
| 0.25 | 0.969994911 | 1.030933 |
| 0.50 | 0.891454832 | 1.121762 |
| 1.00 | 0.662490682 | 1.509455 |
| 1.50 | 0.530950641 | 1.883414 |
| 2.00 | 0.504432188 | 1.982427 |
| 3.00 | 0.500081909 | 1.999672 |
| 4.00 | 0.500001500 | 1.999994 |
| 6.00 | 0.500000001 | 2.000000 |

`E'(f)→1/2` because among the four fine cubes containing `e`, two admit an internal gauge transformation fixing the cube exterior and flipping `e` (conditional mean exactly 0, variance 1), while in the other two the conditional variance vanishes exponentially as `β→∞`; `E'<1` for every `β>0`. This is a genuine local gauge-invariant positive measure at `β>0`, unlike the `β_W=0` product-Haar endpoint of report.

**Gauge-invariant side.** For `f∈A'`, build the exact operators on the 512 orbits: `P=I-Q` (`Q` conditional expectation on `c`), `L'=(1/4)∑_{x}(I-P'_x)`, `T_c=U L_c U^*`. Matrix-free generalized power iteration (CG in the weighted `L²(μ)` inner product) for `sup_{f∈A'_0}⟨f,Pf⟩/⟨f,L'f⟩` converges monotonically from below to `0.99999999` at `β=0.0`, `β=1.0` and `β=2.0` (`inv_opt_b0/b1/b2.log`), i.e. the invariant `P`-frontier is `C_A^{min}=1` (to numerical precision). Thus at every tested `β>0` the gauge-invariant H2 problem is strictly easier than the full-space H2 problem: `C_A^{inv}=1 < 1/E'(β) ≤ C_A^{full}` for the `P`-only frontier (and hence for large finite `C_B`). **Not 4D SU(2); no a breakthrough claim.** It rigorously refutes any general theorem asserting equality of full-space and invariant H2 frontiers for local gauge-invariant positive measures.

### 2.2 Toron sectors, flat-law `Q=I`, and quotient definitions (`PROVED`/`NUMERICAL` algebra)

- **Raw doubling is not injective.** Constant diagonal SU(2) links `U_μ=exp(iθ_μτ_3)` have all plaquettes `I`. Blocking gives coarse `V_μ=U_μ²=exp(2iθ_μτ_3)`, so `c: θ↦2θ mod 2π`, a 2-to-1 map per direction with kernel `{0,π}`; it is not injective on raw angle space.
- **Gauge-invariant flat moduli make it bijective.** On an `M`-site torus, periodic large gauge transformations `g_x=exp(-i(2π/M)x_μτ_3)` shift `θ_μ→θ_μ+2π/M` and leave all holonomies unchanged. Flat connections modulo gauge are therefore `θ_μ mod 2π/M` (up to Weyl `θ→-θ`). The coarse length-`L` winding holonomy (`M=2L`) is `(U²)^L=U^{2L}`, identical to the fine length-`2L` holonomy; exact complex checks at `θ=0.13,0.71,1.9,3.0` give `|Tr coarse hol−Tr fine hol|≤2.22e-16`, and shift `2π/M` changes the holonomy by `≤6.5e-16` (`check_testbeds.log` §C). Hence `c` is bijective on gauge-invariant flat torons and `Q=I` on the flat-connection law (`PROVED` algebra; consistent with report §3.4 / v7 Prop. 132(iii)).
- **Finite 2D Z2 check.** On `4×2` Z2 gauge: 512 orbits = `4` flat toron orbits × `2^7` flux configurations; flat sector has exactly 4 orbits; `c` maps the 4 fine flat orbits bijectively to the 4 coarse flat orbits of the `2×1` torus; `c` preserves holonomy on all `2^4` ring configs in the 1D check.
- **Scope caveat (`OPEN`).** The exact flat law is singular/measure-zero; `Q=I` and `0≤0` H2 there do not bound near-flat Wilson fluctuations or uniform constants. Physical flat torons are retained by gauge projection (not pure gauge): in the constant-holonomy rotor reduction report (`TORON_ZERO_MODES.md`), the free toron rotor violates the one-box trace `(B°)` for every `β_eff>0.0247291` (and zero-flux for `>0.0989`), with `θ_tor(ℓ_0/32)~(2^{i/2}/2)(64πβ)^{3/2}`; fixed continuous lifting potentials cannot cure this (`PROVED` model / `PROVED-CONDITIONAL` actual Wilson). Thus H2 and `(B°)` are different functionals of the same physical torons.

### 2.3 Gauge-invariant 1D/2D/3D testbeds and why none replaces 4D (`PROVED` toy facts; external claims `CLAIMED`)

| Dimension/model | Exact fact / check | Consequence for Opening 26 |
|---|---|---|
| 1D Z2 ring (4→2) | 16 configs, 2 gauge orbits (holonomy `h∈Z2`); `c` preserves and determines `h`; every `f∈A'` is `c`-measurable, so `Q=I, P=0` | H2 is vacuous; cannot test constants, low-K, toron fluctuations or BL |
| 2D Z2 gauge (4×2) | 512 orbits; exact partition identity `Z_{orb}=4·½[(e^β+e^-β)^{N_p}+(e^β-e^-β)^{N_p}]e^{-βN_p}` verified to `≤7.3e-14` for β=0,0.5,1,2; flat sector 4 torons | Exact solvable toy useful for compression/toron bookkeeping; not an open analytic testbed |
| 2D Z2 reduced transfer matrix (circumference `L_y`) | 2×2 eigenvalues ratio `λ_1/λ_0=(tanh β)^{L_y}`; per-slice gap `L_y·(-log tanh β)`; exact values β=0.5,1,2 match to 10 digits | String tension `σ=-log tanh β→0` as `β→∞`; gap strongly β-dependent and slice-dependent; not a model of a uniform all-coupling 4D gap |
| 3D Z2 gauge | `2×2×2` torus: GF(2) gauge rank 7, physical dim `2^{24-7}=131072`; has a finite-β deconfinement transition (`β_c≈0.7614`, 3D Ising universality; textbook external fact, not re-derived) | Transfer gap closes at β_c; cannot serve as an all-coupling analogue of a uniform 3D SU(2) gap |
| 3D SU(2) Wilson (Francescato, Hexagon 2612.00919v3/2612.03348v2) | External `CLAIMED`, AI-generated, unrefereed: transfer gap uniform in volume and unique periodic limit in dyadic windows for `0<β≤1.80`, directional purity/seed certificates, gap `>0.3913` on slices both sides `≥8`, conditioned on arithmetic/implementation hypotheses | 3D only, fixed β window, not 4D; method/calibration template at most; not verified independently here |
| 4D SU(2) on `R²×T²`, unit 't Hooft flux (Misumi arXiv:2612.00849) | External `CLAIMED`: fixed nonzero flux sector, fixed compact `N` of `T²`, weak coupling `g_0→0`; vacuum, clustering, area-law upper bound, gap `→ω_0`, glueball bound state | Nonzero 't Hooft flux breaks center symmetry and removes toron degeneracy; this is a different superselection sector from zero-flux periodic `T⁴`; cannot sum/infer `R⁴` mass gap. Keep quotient and sector definitions explicit (`T²` period, flux `m∈Z2`, boundary twist) |
| 3D abelian Higgs / scalar QED3 (Goldstein-Guevara) | External `CLAIMED` with full Lean (`marikgoldstein/qed3-mass-gap`, Apache-2.0; 396 files, standard axioms, no sorry): 3D abelian Higgs, small-coupling Higgs-phase window; not pure YM, not 4D | Method/Lean template only; no `E/H1/H2/P` input |

### 2.4 Physical low-K covariance: replicated but gauge-variant (`NUMERICAL` + scope `OPEN`)

Replicating report eq. (3.8) (`the working archive`) confirms the projected free-Maxwell transverse covariance at `K=(2π/L,0,0,0)` has `λ_min=1.94300359→104.07578725` for `L=8→64`, `λ_min/L²→0.025409→1/(4π²)`. This is exactly the massless coarse transverse photon propagator `C~1/K²`: for `K=(2π/L,0,0,0)` the dominant fine alias `k=K/2=(π/L,0,0,0)` gives `C_{ii}≈|1+e^{ik_i}|²/(16|e^{ik_0}-1|²)≈L²/(4π²)` on transverse `i=1,2,3`. **Red-team correction to any stronger reading:** this field is the gauge-variant linearized transverse connection, not an element of the compact SU(2) gauge-invariant algebra `A'`; physical gauge-invariant operators start at field-strength/plaquette order, whose free-Maxwell covariance carries `K²·C~O(1)` as `L→∞`. Thus the `L²` growth is not by itself an `A'` H2 lower bound; the compact-`A'` low-K statement is `OPEN` (the tensor-square/Hodge transfer `(GI-LM)` of report/CONSTRUCTIVE_RG is explicitly open, and report's `C_A^{min}~0.79002L²` is a first-chaos linearized statement, not literally on compact-SU(2) `A'`).

---

## 3. Certification table

| Item | Label | Basis |
|---|---|---|
| Exact gauge compression on `A'`; pure-gauge modes cancel; `ker B` dimensions `180L^4=45L^4+135L^4` | `PROVED` | report F5 + source; GF(2) ranks, char-2 caveat |
| Full-space ⇔ invariant H2 equivalence / unchanged full-space frontier | `COUNTEREXAMPLE` | 4D β_W=0 endpoint (report vs single-link); NEW positive-β 2D Z2 Wilson toy §2.1 |
| Same optimal `ε_X` on full/invariant `X_avg`; splitting proof of `‖S‖` equality | `COUNTEREXAMPLE` (ε_X); `OPEN`/invalid proof (norm) | Exact 2D Z2 mixture 0.54719 vs 0.31343 (report) |
| Corner coefficient `2/(8+m²)≥1/4` | `COUNTEREXAMPLE` to inequality; corrected formula `2/(8+m²)` positive | `m²=0,1,10`; report body correct |
| Flat toron law `Q=I`, `S(1,1)` exact; `c` bijective on gauge-invariant flat holonomies | `PROVED` (exact flat law only) | §2.2; raw doubling 2-to-1 before quotient |
| Positive-β full-space `C_A^{min}>1`; invariant `C_A^{min}=1` in 2D Z2 toy | `COUNTEREXAMPLE` toy full-space; invariant value `NUMERICAL` (matrix-free power iteration to `0.99999999`) | `check_full_vs_inv.py`, `inv_opt.py`, `inv_opt_b*.log` |
| 1D/2D/3D Z2 testbed exact facts; 3D Z2 transition | `PROVED` toy algebra/enumeration; 3D transition textbook fact | `check_testbeds.py`; 3D transition not re-derived |
| Low-K `λ_min~L²/(4π²)`; physical field-strength covariance O(1) | `NUMERICAL` (replicated); scope correction | report `check_lowk.log`; Gaussian power counting |
| Actual compact-SU(2) `A'` low-K critical mode; near-flat toron control; actual Wilson H2/BL/X_avg/H1/gap | `OPEN` | No a candidate result; report F4.3, report |
| Francescato 3D SU(2) gap/area law; Misumi flux-sector gap; Goldstein-Guevara 3D abelian Higgs; rStation/arhancanli/Yi Yu etc. | `CLAIMED` external (unverified here) | report survey; not 4D inputs |

---

## 4. Integration of report external survey and credit ledger

report (`the working archive`, 97 PASS/0 FAIL checks) verified metadata/pages, not external proofs. Its relevance to Opening 26 is comparator/calibration only; no external theorem supplies `E`, `(H1)`, `(H2)`, `P`, or a 4D Wilson H2/BL estimate. Required credits (URLs/commits/licences):

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues **#8** (V-2 isolated rerun) and **#11** (V-5 Alpöge-Sussman build ~9h54m, standard axioms; SU(2), one observable, subsequential, no mass gap); "never say half solved", free-field control pattern.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from 4D Wilson lattice, no unique infinite-volume limit, no mass gap); **KITP** statements 3 (2026-11-09) and 4 (2026-11-25).
- **Alpöge-Sussman**, `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment`: cite only; **no licence file; do not copy files**.
- **Francescato**, 3D SU(2) Wilson, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed, conditional certificates; 3D only); **P. M. Aronow & P. Lopatto**, Hexagon `2610.00512v1` (CC-BY-4.0; 3D SU(2) continuum, not gap).
- **Misumi**, arXiv:2612.00849 (SU(2) on `R²×T²` with unit 't Hooft flux, fixed compact N, weak coupling; not `R⁴`).
- **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs/scalar QED3 Lean, 396 files, standard axioms; paper `mass_gap_abelian_higgs_3d.pdf`) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); Scott Armstrong `balaban-lean` (Apache-2.0). Not pure YM, not 4D.
- **Purity-bootstrap lineage:** an external public claim "The periodic spin-one Haldane gap" (Sept 24, 2026); T. Grover arXiv:2611.07400 (2026-11-05); rStation 20 AI-generated papers <https://rstation.ai/problems/yang_mills/papers> (no explicit licence found; cite only; unrefereed; #2/#4/#10/#11/#20 are strong-coupling/purity claims, not 4D weak coupling).
- **Conditional reductions / related:** arhancanli/yang-mills-mass-gap (WIP, no licence, cite only, "mass gap NOT proved", threshold 0.058, 1/46, small box b≤0.91, claimed obstructions - candidate cross-checks only); da Silva Jr Zenodo 25508176 (MIT); SYLforge; Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); J. G. George Zenodo 23227070 (CC-BY-4.0); Agience/entroptics-mass-gap (code Apache-2.0/paper CC-BY-4.0).
- **Other external:** Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds at β=6; no licence; cite only; fixed spacing, no gap); Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings); Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Cohen "One phase or many?"; Meurice arXiv:2612.06189; Pei Zenodo 24122261.
- **Reusable Lean/infrastructure:** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law/clustering, not weak-coupling gap); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0; PR #339 free-field control); `ColinBundschu/mass-gap` (Apache-2.0; in progress); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0; candidate statement, not proof).
- **Internal:** report (prior R1 opening 23, exact errata), report `PURE_GAUGE_MODES.md`, report `GAUGE_ELIM.md`, report `H2_REP.md` (`C_A^{min}=n/(n+1)`), report, report, report `TORON_ZERO_MODES.md`, report/291/294 wave syntheses.

---

## 5. Reproducibility and files (all pure Python 3 stdlib, deterministic)

- `check_full_vs_inv.py` → `check_full_vs_inv.log`: exact 2D Z2 4×2→2×1 full-space single-link character stats (512 orbits, `a`, `b`, `E'`, lower bound table); uses exact enumeration over `2^{16}` configs.
- `invariant_2dz2.py`, `inv_opt.py` → `inv_opt_b0.log`, `inv_opt_b1.log`, `inv_opt_b2.log`: exact 512-orbit operator construction (`Q,P,T_c,L'`) and matrix-free generalized power iteration in weighted `L²(μ)`; reports `sup⟨f,Pf⟩/⟨f,L'f⟩→0.99999999` at β=0,1,2.
- `check_testbeds.py` → `check_testbeds.log`: 1D ring exact orbits/holonomy; 2D Z2 partition identity, 512 orbits/4 flat torons, c bijection on flat torons, reduced transfer eigenvalue ratio `(tanhβ)^{L_y}`; SU(2) toron holonomy algebra; 3D Z2 GF(2) rank.
- `run_logs.py`: runs the above and writes logs.
- Inherited logs (read-only, outside this slot): `the working archive`, `check_lowk.log`, `check_compression.log`, `check_xavg_ratio.log`, `check_orbit_measure.log`.
- `inv_pair.py`: exploratory check of finite-`C_B` pair frontier; not used for the certified claims above (CG conditioning near the `L'` kernel made late iterates numerically unstable; the `C_B=∞`/`P`-frontier result in `inv_opt.py` is the clean certified separation).

---

## 6. OPEN items / blockers

1. **Actual 4D SU(2) Wilson** `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, `P`, mass gap: `OPEN`; no external source in report closes them.
2. **Positive-β full-space vs invariant separation for actual 4D SU(2) Wilson**: `OPEN`; we have the exact β_W=0 4D endpoint and a positive-β local 2D Z2 Wilson toy, not a 4D β>0 theorem.
3. **Compact-`A'` low-K critical mode:** `OPEN`; existing `L²` growth is linearized/gauge-variant and requires `(GI-LM)`.
4. **Near-flat toron fluctuations and uniform H2/BL control around the flat stratum:** `OPEN`; exact flat law is vacuous for uniform constants.
5. **External comparison claims** (Francescato 3D SU(2), Misumi flux sectors, Goldstein-Guevara scalar QED3, rStation/arhancanli/Yi Yu): not verified/replayed here; all are non-4D or conditional and cannot be cited as 4D SU(2) Wilson proofs.
6. **Public submission:** pending via `the release process/submit_public.py --wave report --slot report` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
