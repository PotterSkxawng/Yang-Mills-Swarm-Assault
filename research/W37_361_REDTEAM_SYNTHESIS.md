# W37 Red-Team Synthesis: Dead Routes, Repaired Constants, Next-Wave Lemmas

**Slot:** report (R1 Red-Team, Opening 40) · **Date:** 2026-12-23
**Scope:** hostile cross-opening audit of the report swarm's landed reports (openings 1-40) and integration of the verified external survey report; no claim below is an actual 4D SU(2) Wilson mass-gap theorem. Reproducible checks: `checks.py` → `checks.log` (**79 PASS / 0 FAIL**, pure Python 3 stdlib). Full ledger in the private slot report `[internal archive]`.

## Verdict

All actual 4D SU(2) Wilson targets remain **OPEN**: `E`, `(B°)`, `(B_tun)`, `(CTL)_s`, `(P)`, `(FV-LIM)`, `FVC`, `(H1)`, `(H2)`, `BP_loc`, `(X_avg)`, `(BL)`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(O4c)` print-only, `(I1)`, `(I2)`, `(L10)`, `c₂^∞=B_L`, `(GC*)`, and the Clay mass gap. report produced **0 top-tier / 0 a breakthrough** actual-Wilson results. Its yield is sharp model-class algebra, exact finite-lattice/testbed results, and a substantial errata/retirement list. The verified external survey finds no external 4D weak-coupling estimate closing any of these; Clay remains "Unsolved".

## Dead routes retired or reconfirmed (all `COUNTEREXAMPLE`/`PROVED` at model/exact level)

1. **Edge-modulus/zero-free-only ⇒ `B°`**: refuted as a uniform sufficient criterion. For a `d`-state positive transfer spectrum the sharp edge threshold is `a_* + log(d−1)` with `a_*=log(1/δ)=9.0108523115…`, `δ=e^{1/8192}−1`; the proposed `a_*+ε` fails for every `0<ε<log(d−1)` (explicit 3-state and exact rational d=3, N=22, r=13/20 counterexamples), growing dimension `d_N=2^N` defeats every uniform ε, zero-free strips are logically independent, and necessity fails for strictly positive primitive matrices with a negative second eigenvalue. Live target: exact excited-trace entropy criterion `S_T=Σ_{j≥1}r_j^T≤δ`, equivalently `q_T≥a_*+log M_eff+ε`.
2. **Product-`N_e` dual face-spin / bare-dual positivity**: refuted (exact six-face cube spin network `1/16 ≠ 1`).
3. **Local strand-pairing positive loop-gas majorant**: refuted (coefficients `−1/6`; 6j `−1/3`; 180/363 negative); only global `I(A)≥0` on lattice-embeddable supports remains open.
4. **Single-plaquette coarse action / single-Wilson reference at terminal landing**: a connected two-coarse-plaquette coupling appears at `β^10` with mismatch `3β^10/524288` (after the `β^8` `8/27` mismatch); multi-plaquette terms are required in any `(CB1)` reference.
5. **Bare single-plaquette reference and bare-dual fusion at crossover**: fail (`20 e u≈40.2`; fusion threshold `β_fus≈0.6977`).
6. **Zero-free strip width as substitute for gap×volume/entropy**: maximal `π/2` strip still allows `A_N=a_*+ε` with `B°` failing.
7. **Geometry-fixed positive weights for Smith's `(I1')_varpi`**: finite-state admissibility is exactly `w_i≤Cν(A_i)`, unique maximal weight `w_*=ν(A)`; no coarse-history weight survives refinement, `p_j` is a strict supermartingale (not martingale), and Smith's `w_geo=∏varpi` fails the floor because `P(large-field)/varpi→0`.
8. **Parity `w≥7` replacing `d_C≤5` subtraction**: channel power law `σ=7−min(w,d)` shows unremoved `d=4` gives `σ=3` and `d=5` gives `σ=2`; parity only removes the critical `d_C=6` logarithm. Exact coincident subtraction remains open.
9. **Fixed-box weak-coupling witness for `B°`**: fails (`liminf X≥log2` at fixed box; free-gluon trace `2.9541≫c`).
10. **Averaged winding-loop / linear-Gaussian / product-Haar witnesses for `(GC*_1)`**: product Haar has exact `E_n(f)≥Var(f)` for all f (`BP(n,1)` sharp); additive linear Gaussian statistics obey `E_n/Var≥m/M>0`; SU(2) gauge-invariant first-chaos linear functionals vanish identically.
11. **Literal `(UCA)` without a common compatible family**: fails (`D=2.547≫2/137`); the repaired `(UCA*)` implies `E` conditional on standard Kotecký-Preiss.
12. **Literal `FT-W`**: false; explicit positive-transfer counterexamples give `D≈7.49-29.95` vs `2/137`; repaired total-trace + full-gap + multiplicity budget `FT-W*` is valid.
13. **Abelian/U(1) Borel-log transfer to SU(2)**: on constrained worldsheets a 2-dimensional `S²` conjugacy orbit produces a pole `(1−t/a)^{-1}` rather than a log.
14. **Raw `R_coh≤C n'^2`, odd-`L` block restriction, `2√3π` holonomy chart, first-chaos upper bound, finite `W_n` rigidity** - all reconfirmed dead/repaired.

## Repaired constants and stale values (public-relevant)

- **report invariant ring / toron:** SO(3)-invariants of three vectors include the pseudoscalar `det V`; adding the odd block raises `B_34/δ` from `71.656` to `79.958`. Period-`π` Weyl cell gives `√3π=5.441398093`, harmonic crossings `0.053345/0.213381`, `Ω_1l=2.066494150942`, `osc V_nz=3.374903942`; flat-chart constant-mode failure for all `β≥0.21`. Glueball ratio `m_g/Λ=6.9091` (not `2.09`); corrected budget sum `4.41874` (not `6.58645`); window `9.837231-12.091537`.
- **Anisotropic one-loop:** global extremum theorem for every shape/time (`PROVED` heat-kernel/theta proof); `U_{cλ}=U_λ/c`; thin-torus `π²/(24r³)+C` with parity-restricted `C=0.50832…` (not `1.43475`); report linear `Ω_allow` scaling false; shape narrative for report corrected.
- **R4 truncation:** `N_pos(β)=α_*β+O(logβ)` (`PROVED`), refined `β_fail(N)=a_*N+b logN+c_parity+O(1/N)` with `b=−0.1450504921`, `c_even=1.24022829`, `c_odd=0.79730737`; `N_pos(50)=112` (not 110), `N_pos(20)=44` (not 36); `N_tail−N_pos` can be 3; positivity nonmonotone at β=40.
- **Series:** β^16 mixed amplitudes `1/648` and `1/2048`; full coarse coefficient `−3427667/11415217766400`; area-16 support mismatch 1976 (not 8).
- **R9 Gram margin:** boundary formula `K_bdy=K0+2K1+8K1/(1−a)` (`K0+10K1` at a=0; `K0+18K1` at a=1/2), not printed `K0+6K1`/`K0+14K1`; validity `n≥max(4,K0+2K1)`; key row `K*=4+2√2`, `u*=3+2√2`, `ϖ_max=1.857378478e-4`, `8.182297×` naive.
- **Seams:** actual fixed-cube row sum `W_actual(n')=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831`), not raw union `(2n'−1)^4−(2n'−4)^4` (`81,2145,10545,29889`); `R_w=4n'^3−18n'^2+28n'−15` (`65` at n'=4). Product-Gaussian exact `||S_w||≤4L⁴/n'`, `||S||≤64L⁴/n'=64Λ⁴n'^3` sharp, `Θ(Λ⁴n'^3)` at bounded aspect; no aspect-uniform `C_∂`.
- **Higher chaos:** first-chaos truncation is not an upper bound; massive Gaussian `m=2` exact rational intervals give `α_2∈[0.9618628683,0.96186287] > α_1=110/117`, with exact finite-degree `α_9>α_1`.
- **Rigidity:** `W_n(r)=0` for all n plus probability/decay (`r_n→0`) forces Wilson/Haar; centre mixtures `μ_p` give exact non-Wilson solutions; finite truncations never isolate Wilson; rung-1 defect `19β^8/1769472>0`.
- **Dilation defect:** `T` bijective iff `K(w)<∞`; `p=4` is the unique non-surjective monomial case and loses exactly one log; `p>4` is surjective non-injective; critical tower repaired with full dyadic rays.
- **O4c/cascade:** printed RG2 already contains complex-B holomorphy; sharp Cauchy-min `M/(2r)` (old `M/r` has factor-2 slack, `F=∅` excluded); `F_2=O(N_b)` expectation sharp vs pointwise `N_b³` (`D²/15`); 23 pairings / 463 monomials (not 437), weighted 271; `Q` rank-one `(19/128)^2=(1/8)(361/2048)`; finite jets do not decide `B_eff−B_L`; `c_2(0)` scheme-dependent.
- **Thresholds:** `X_T≤1/8192` does not imply `ψ_T≤1/4097`; best universal `ψ_T<1/4096`. On positive transfer spectra `X≤P≤2X` for `P(t)=2logZ(t)−logZ(2t)`, so the external number `0.058=475.136c=237.568(2c)` cannot be a `B°` trace threshold at the same box; George's `1/4096=2c` is a different functional.
- **Statement fidelity:** WP0 draft misses F1-F8 items; report `CompactSimpleGroup` admits U(1)/finite; report `HasLimitBridge` is trivially inhabited; report `Theorem_10_18` false via `sSup`; public `OPEN_PROBLEMS` items 8 and 19 and `FORMALIZATION.md` wording need patching (integrator action).

## Next-wave minimal missing lemmas (ranked)

1. **Excited-trace/entropy bound:** prove `S_T=Σr_j^T≤δ` (or `log M_eff≤ε`) at one tuned box for actual 4D SU(2) Wilson - the core wall.
2. **CTL compactness:** uniform small-`t` density-of-states bound `sup_N L_N(t)<∞` at one `t>0` plus convergence at one point in a half-plane (Vitali) or left-neighborhood analyticity.
3. **4D `1^3` slice certificate:** outward-rounded interval quadrature for truncated entries + sector trace-tail tightening of `Δ_flux^lo`; target `T_cert(2)≤30` with `nmax=5/6`.
4. **Gram/SDPI chain:** prove `(M1) β0≤1+K0/n`, `(M2) κ≤K1/n`, uniform fibre margin `α≤1+a`, and intermediate-law uniformity; optimized margin `1.8574e-4`.
5. **Seam orthogonality / fibre margin:** actual-Wilson boundary orthogonality giving `||S||≤W_actual`, and uniform `λ_min(D)≥1/α0`.
6. **Recoupling sign:** decide lattice-embeddable `I(A)≥0` vs explicit negative support; explicit KP norm for `(CF)_SN` with controlled reference.
7. **Terminal landing:** quantitative KP class for the exact non-Wilson coarse action at `β_eff=O(1)` and multi-plaquette `(CB1)` residual budget.
8. **Exact coincident subtraction** of all `d_C≤5` channels with no contact residual and dictionary closure; floor-loss exponent `κ<1`.
9. **Existence O4c:** print-only `(LOC2*)⇒(O4c)` under named readings; `c₂≤B_L` identification.
10. **UV-wing witness:** non-product, non-linear-Gaussian fine/fibre gauge-invariant observable with `λ_n→0`, or proof `λ_n≥ϖ`.
11. **Tail attractor:** all-history total contraction `Σc_j→∞` plus scheme-invariant `B_eff−B_L` control.
12. **Borel `t=2`:** legal-torus complex `a=2` saddle classification (SU(2) `S²` orbit gives pole).
13. **Statement fidelity/Lean:** freeze WP0 with F1-F8; fix earlier working reports/report; replay licensed external Lean (Goldstein-Guevara `qed3-mass-gap` and `balaban-lean`, bharathsrivats) with axiom audit; external `0.058` bootstrap crosswalk.

## External survey integration (report, verified snapshot)

Clay is "Unsolved"; KITP 3rd/4th statements validate existence only ("not an endorsement"; no uniqueness, no mass gap). Verified primary items: **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2) and #11 (V-5); **OpenAI October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; no unique limit, no gap); **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only; SU(2), subsequential, one observable); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0, free-field control); `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0); **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs full Lean, not 4D YM; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0); **Francescato** Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, 3D SU(2)); Aronow-Lopatto `2610.00512v1` (CC-BY-4.0); Smith Zenodo 24094979 (CC-BY-4.0, `2/137`); One Cube `2610.00341v7` (CC-BY-4.0); v4 six-author Preprints 10.20944/preprints202611.1282.v4; da Silva Zenodo 25508176 (MIT, `0.058` seed open); SYLforge (4D gap open); arhancanli/yang-mills-mass-gap (WIP, no licence, cite only, "mass gap NOT proved"); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Rémondière Zenodo 24287758 (CC-BY-4.0); OpenAI Haldane gap + Grover arXiv:2611.07400; rStation AI preprints #2/#4/#10/#11/#20 (no explicit licence, cite only, unrefereed, strong-coupling/fixed-spacing); Yi Yu Zenodo 25530047 (no licence, cite only, certified SU(3) plaquette bounds, no gap); Cohen "One phase or many?" (Zenodo 24614275 v1, CC-BY-4.0); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; bharathsrivats `fisher-lorentz-formalization` (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0); `math-commons/sym` (no licence, draft); lead-list triage in `[internal archive]`. All external claims are `CLAIMED` unless marked verified metadata; no external result is used as an estimate for `E/(H1)/(H2)/P`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
