# report - R2 Referee/Replication: Opening 21 (Higher-chaos SDPI exact blocks)

**Slot:** report (R2 Referee/Replication, Opening 21) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `QUOTE` for source assertions.

---

## 0. Verdict card (at a glance)

1. **Actual 4D SU(2) Wilson target remains `OPEN`.** No proof and no counterexample of the all-chaos SDPI / H2 split inequality, the compressed Schur leakage bound `κ≤K/n'^2`, or its direct-M2/`(W)` equivalents for actual Wilson or intermediate non-Wilson tower laws exists in the audited inputs. Every exact result below is finite-dimensional Gaussian (product/massive/alias), abstract `2×2` block, or a finite non-Gaussian reflection-positive (RP) toy; none is an actual-Wilson theorem or counterexample. This confirms the scope labels of report, report and report.
2. **Independent replication passed: 62/62 exact checks** (`src/replicate_exact.py`, log `logs/replicate_exact.log`), with no code imported from sibling slots. Replicated exactly:
   - Product-Gaussian all-chaos sector theorem: `α=1`; at `L=4,n=2` individual maxima `m=1: (β,δ²,ε_D,ℓ; ||S||,ε_X)=(1,0,0,0;1,1/5)`, `m=2: (15/14,1/100,1/16,1/48;1,1/7)`, `m=3: (29/28,29/3675,1/32,7/384;3/4,3/28)`; at `L=8,n=2,m=2`: `(β,δ²,ε_D,ℓ;S,ε_X)=(29/28,1/100,1/32,1/48;2,1/5)`, with `ε_D=1/16` only at `m=4`;
   - binary gap formulas `ε_D=r_n/(8B)`, `max ε_D=⌊L/n⌋/(8L)`, `ε_X≤1/(2n+1)` on all binary supports `n≤3, L≤7`; `m=2` exact `δ²,ℓ` formulas for `n=3..6`; `m≤4` never exceeds `m=2` for `δ²,ℓ` on `n≤3,L≤6`; exact `m=4` tie `ℓ=1/48` at `L=8,n=2`;
   - mode-resolved Gram lemma examples: `(8,1,8)/(1,4,4)` at `C_A=16,24`, blow-up family at `C_A=11, 10.01, 10.001` (ratios `1.82×, 90.91×, 900.91×`), multirank strictness `4/3<3/2<2`, orthogonal-range block, exact `R_max(θ)` values `2,7/4,3/2,4/3,5/4`;
   - `Block2` identities `β=β₀/(1−κ)`, `δ²=αβκ`, exact frontier = Gram in `2×2` blocks; sharp conditional closure `C_B*` formula (`77/60,253/180,3016/2475,34/27,3/2`) and exact rational extremizers; Lean constant `≥C_B*` with the reported slacks;
   - RP-Gaussian reduced block at `ρ=1/16`: `(A,D,C²,E)=(47/1472,77/1472,675/1472²,1/31)`, `S=2/77`, `α=47/2`, `β₀=1472/1457`, `κ=675/3619`, `β=77/62`, `δ²=675/124=αβκ`; general `rpKappa(ρ)=(1−r)²/((1+r)(5+r))`, `r=ρ/(3−2ρ)` at `ρ=1/16,1/8,1/4,1/3,2/5`; frontier values at `C_A=24,25,30,47,50,100,1000` all exact `=Gram`; `L*=C²/A=675/69184`, `D−C²/A=2/47`, `(77/62)^10≈8.7295>8`;
   - compressed κ exact product-Gaussian flat-face `3×3` block: `κ=1/(2n'+1)²`, `L*=1/[2n'(2n'+1)]` for `n'=4,8,16,64,256`; 1D adjacent-pair `κ=1/(2n'²+8n'+7)` at `n'=4,6,8`.
3. **Re-ran report's read-only float engine** (not our independent code; `NUMERICAL`): product `L=4,n=2,m=2` gave `α=1, β=15/14, δ²=1/100, ε_D=1/16, ℓ=1/48`, and massive `m²=1,L=4,n=2` gave `m=1: (α,β,δ²,ε_D,ℓ)=(110/117,880/741,0.00291424,139/880,0.00291477)` and `m=2: (0.96186287,1.16202792,0.01974501,0.13359915,0.02794573)`. Thus the chaos-2+ defect labelling (`δ²` jumps `6.78×`, `ℓ` `9.59×`, `α` rises toward `1`, first chaos not an upper bound for `δ²,ℓ,α`) is reproduced, not merely quoted.
4. **New exact non-Gaussian RP testbed computed** (`src/ising_rp_sdpi.py`, log `logs/ising_rp_sdpi.log`): 4-spin ferromagnetic Ising ring (`β≥0`, RP), block-products `c_y=s_{2y}s_{2y+1}`, cubes `n'=2,n=1,L=2`; at rational `q=e^{2β}∈{1,2,3,4,9}` all weights are exact rationals and the RP PSD matrix passes exactly (`PROVED` exact arithmetic). `C_F^{opt}=1+q²` (`5,10,17,82`) diverges, the coarse law is genuinely non-Gaussian/correlated (`E[c_0c_1]=0,9/41,8/17,225/353,800/881`), yet the compressed Schur leakage stays bounded: `κ=0,0.01622,0.03077,0.03872,0.04947`; `α=0.5`, `β=1`, `β₀=1`, `δ²=0→0.00840→0.01128→0.01059→0.00648`, `ε_D=0.25→0.2851→0.3354→0.3692→0.4203`, `ℓ=0→0.02228→0.03855→0.04582→0.05369` (matrices exact rational; eigenvalues double precision, `NUMERICAL`). This is a finite non-Gaussian RP toy where fibre Poincaré diverges while leakage does not-contrasting with the all-to-all Gaussian RP model (`κ=675/3619` persistent). Caveat: this product-block map at `q=1` is not a product-Haar baseline (`ε_D=1/4>0`); it is a leakage/method testbed, not an actual-Wilson comparator.
5. **Compressed SDPI bounds:** the abstract Gram/defect-leakage criteria and the conditional block closure (`(B1)+(B2)+(α-margin)` and the sharpened `C_B*`) are `PROVED`/`PROVED-CONDITIONAL` algebra; the finite-block mode-resolved and product-Hermite evaluations are `PROVED`/`NUMERICAL` as labelled. They do **not** yield an unconditional SDPI/`(H2)` bound for actual SU(2) Wilson; the missing all-`f`, all-chaos, all-tower bounds remain `OPEN`. No counterexample to actual Wilson SDPI/H2 is constructed.

---

## 1. Sources audited (read-only)

report `REPORT.md` and `external_research/HANDOFF.md` (external state: Clay open; an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal issues #8/#11; Alpöge-Sussman no-licence cite only; no external 4D weak-coupling H2/SDPI estimate); report, report, report triage/scope; `research/SDPI_GRAM_VERDICT.md`, `SDPI_GRAM_CLOSE.md`, `SDPI_DELTA_SCALING.md`, `SDPI_H2.md`, `GAUSSIAN_ALLCHAOS_H2.md`, `GAUSSIAN_4D_ALLCHAOS.md`, `PROJECTOR_EXACT.md`, `report.md`, `report.md`, `report.md`, `report.md`, `report.md`, `report.md`, `report.md`, `H2_RP_CONDITION.md`, and report/114/116/118 summaries. All cited external work credited in §6; no unlicensed material copied.

---

## 2. Exact replicated block content (with labels)

### 2.1 Product-Gaussian all-chaos sector theorem (`PROVED`, re-derived and exact-checked)

In the product Gaussian `C=I_M` (`M=2L`, blocks `{2y,2y+1}`, cube `n'=2n`, coarse cube `n`, `a=L/n`), the chaos-`m` space splits by block degrees `ms=(m_0,…,m_{L-1})`, `Σm_y=m`. In the site-occupation basis `k_y∈{0,…,m_y}` with product-binomial law `P(k)=∏ C(m_y,k_y)2^{-m_y}`, `T_0` is diagonal with `t_0(k)=C(k)/M` (`C(k)`=# fine cubes meeting occupied sites), `T_B=t_BΠ` is rank-one with `t_B=B(ms)/L` (`B`=# coarse cubes meeting `supp ms`), and `T_A=I−Π`. Hence
`β=t_B E_P[1/t_0]`, `δ²=(t_B/a)Var_P(1/t_0)`, `ε_D=1−E_P[t_0]/t_B`, `ℓ=a Var_P(t_0)/t_B`, and `α=1` for all `L>n,m≥1` (single-block sector attains `λ*=n/L` at `k=0,m`; every sector has `t_0≥n/L`). Our independent engine in `src/replicate_exact.py` enumerates sectors from scratch and reproduces all quoted exact rationals (§0 item 2). Consequence (`PROVED`): **`α=1` saturates in every chaos degree**, so at `C_A^0=1` there is no uniform margin `α≤C_A^0−m`; any Gram/defect-leakage consumer needs `C_A^0>1` in this model even though the direct Gram inequality may hold.

Binary reduction (`PROVED` by coupling, and exact-checked): maxima of `β,ε_D,||S||,ε_X` are attained on binary support patterns; `||S||=⌊L/(n+1)⌋+¼·1_{L mod(n+1)=n}`, `ε_D=r_n/(8B)`, `max ε_D=⌊L/n⌋/(8L)≤1/(8n)` attained at degree `ceil(L/n)`, `ε_X=1/(2n+1)` already at `m=1`; `δ²,ℓ` have exact `m=2` maxima `δ²_max(n)=max{1/[4(2n+1)²],4n(n+1)Var(1/(2n+1),1/(2n+2),1/(2n+3))}`, `ℓ_max=1/[8n(n+1)]` on the verified grid (all-chaos extremality for `δ²,ℓ` beyond the grid is `NUMERICAL`/`CONJECTURE`, consistent with report §3.4).

### 2.2 Mode-resolved Gram (`PROVED` finite-dimensional lemma; exact examples checked)

If the H2 forms block-diagonalize across an orthogonal decomposition `H=⊕_K H_K` (e.g. translation-invariant alias momentum sectors), then `C_A^{-1}T_A+C_B^{-1}T_B≼T` is equivalent to the per-sector conditions, and
`C_B ≥ max_K (β_K + δ_K²/(C_A−α_K))` is sufficient (exact in scalar/rank-one sectors), while the mode-blind formula `β_max+δ_max²/(C_A−α_max)` can be arbitrarily larger near `C_A↓α_max`. Our exact checks reproduce the two-sector values (`64/15` vs global `5` at `C_A=16`; `96/23` vs `9/2` at `C_A=24`), the multirank strictness `4/3<3/2<2`, and the blow-up family ratios `1.82×, 90.91×, 900.91×`. Scope caveat: this is an abstract decomposition lemma, not a proof that any actual Wilson intermediate law has such a block decomposition; the 4D alias data quoted in report are first-chaos linearized Maxwell only (`NUMERICAL`), and their path `κ` decay `~n^{-0.9..-0.25}` does not support a universal `κ≤K/n²` on the path  (cube  `~n^{-3}` does).

### 2.3 Chaos-2+ defect (`PROVED` product exacts; `NUMERICAL` massive)

In the product Gaussian, higher chaos destroys first-chaos bounds for `||S||,β,ε_D` (`||S||~L/(n+1)`; `β,ε_D` maxima at degree `~L/n`), neutral for `ε_X,α`, and `δ²,ℓ` peak at `m=2` on the verified grid. For example, at `L=8,n=2`, `ε_D=1/32` at `m=2` but `1/16` at `m=4`; the report `D=2` stabilization at `L=4,n=2` is a small-torus artifact. In the massive `m²=1` Gaussian at `L=4,n=2`, re-running report gives `m=2` `δ²=0.01974501` vs `m=1` `0.00291424` (`6.78×`) and `ℓ=0.0279457` vs `0.0029148` (`9.59×`), `α` rising `0.94017→0.96186→0.97445` through `m=3` (quoted `m=3` from report; only `m=1,2` re-run here). First-chaos truncation is therefore not an upper bound for these SDPI constants.

### 2.4 Sharp block closure, RP Gaussian, and compressed κ (`PROVED` exact algebra)

- `Block2`: `β=β_0/(1−κ)`, `δ²=αβκ`, exact frontier `C_B^{min}(C_A)=β+δ²/(C_A−α)=B_c/(A−C²/(D−1/C_A))` checked on 25 deterministic rational blocks; `2×2` Gram is exact.
- Sharp closure: under `α≤C_A^0−m`, `β_0≤1+K_0/n`, `κ≤K_1/n`, `C_B*=[1+((C_A^0/m)−1)K_1/n](1+K_0/n)/(1−K_1/n)` is attained by the explicit rational extremizer `A=α_0κ_0(1−κ_0),C=κ_0,D=1/[α_0(1−κ_0)],B_c=(1+K_0/n)A`; it improves the Lean constant by factor `4-6` on the `κ` term and is tight.
- RP Gaussian reduced block: all invariants/frontier values reproduce exactly; `rpKappa(ρ)` formula verified at five rational `ρ`; `κ=675/3619` and `W=C²/A=Dκ=675/69184` are `n'`-independent positive constants, so neither `(W)` nor M2 follows from positivity/RP/coarse-law alone (`COUNTEREXAMPLE` in the non-Wilson all-to-all RP class). The coarse-only ratio `β_0=1472/1457>1`.
- Product-Gaussian flat-face compressed `3×3` block: `A=s=1+1/(2n')`, `|C|=u=1/(2n')`, `D=diag(s,1)`, hence `κ=u²/s²=1/(2n'+1)²` and `L*=u²/s=1/[2n'(2n'+1)]` (limit `1/(4n'^2)`); this is exactly the O(`1/n'^2`) target scale and shows `R_coh`-failure is compatible with direct M2. 1D adjacent-pair block `κ=1/(2n'²+8n'+7)` checked at `n'=4,6,8`. The corrected 4D constants `A=2+1/n'`, `N_touch=n'²(n'+1)(n'+3)` are from report/295 (not re-enumerated here); report's `1/(2n'−1)²`, `2−1/n'`, `n'^3(n'+4)` are erroneous per report and should not be cited.

### 2.5 Non-Gaussian RP leakage (`PROVED` exact RP/weights; `NUMERICAL` eigenvalues)

The 4-spin Ising ring table (`logs/ising_rp_sdpi.log`) is the new exact non-Gaussian RP testbed described in §0 item 4. Exact Fraction checks: `Z(q)` matches (`16, 41/2, 272/9, 353/8, 14096/81`), RP matrix PSD exact for all `q`, `C_F=1+q²`, `E[c_0c_1]` nonzero for `q>1`. Leakage `κ` increases but remains `<0.05` while `C_F` reaches `82`; `ε_D` stays `O(0.4)`, `δ²,ℓ` remain `<0.054`. So in this local non-Gaussian RP toy the runaway is fibre Poincaré, not leakage-consistent with report's numerical finding (`C_F` growth `~e^{4β}`, leakage diagnostics saturating), independently extended here to exact rational weights/eigen-data. This does not prove any generic non-Gaussian RP statement, and is not an actual-Wilson model.

---

## 3. Errata and statement-fidelity notes for audited sources

1. **report §2.2 / report:** "product cumulative constants stabilize at `D=2`" is `PROVED` only for `L=4,n=2`; for larger `L` the `β,ε_D,||S||` maxima require degree growing with `L` (`ceil(L/n)` / `L/(n+1)`), so fixed-`D` truncation is not uniformly sharp. report already states this; our checks confirm it (`L=8,n=2`: `ε_D=1/32` at `m=2`, `1/16` at `m=4`). No error in report; report's sentence should always carry the `L=4,n=2` qualifier.
2. **report:** the mode-resolved Gram lemma is exact abstract algebra; the 4D/2D/3D alias computations are first-chaos linearized Maxwell, and `mode-resolved Gram ≥ exact` can be strictly greater on multirank orbits (`PROVED` finite example: `4/3<3/2`). Do not quote mode-resolved Gram as an identity for all blocks or as an alive actual-Wilson theorem. The path-`κ` vs cube-`κ` dichotomy is `NUMERICAL`  only.
3. **report:** the `δ²,ℓ` statement "max at `m=2`" is `PROVED` at `m=2` and `NUMERICAL`/`CONJECTURE` for all `m` beyond the scanned grid; the `β≤7/6`, `n(β−1)≤1/6` bounds are `CONJECTURE` (verified grid), not `PROVED` all-`L,n,m`. The exact `α=1` proof and all-chaos sector theorem are `PROVED`.
4. **report / report / report:** retain corrected 4D flat-face constants (`κ=1/(2n'+1)²`, `A=2+1/n'`, `N_touch=n'²(n'+1)(n'+3)`); the old `2n'−1` formulas and `n'^3(n'+4)` are `ERROR` (minor for leading asymptotics, finite-`n'` wrong). First-order support constant `30n'^2` remains provisional; authoritative unconditional is `36n'^2`.
5. **earlier working reports:** no top-tier/a candidate result status changes; `(H2)`, `(BL)`, `(X_avg)`, direct M2, M1-M4, and the mass gap remain `OPEN`.
6. **report:** external survey confirms no external 4D weak-coupling H2/SDPI estimate; Cohen one-phase hierarchy is statement-equivalence context only, not a gap/estimate input. Credit lines in §6.

---

## 4. What is proved vs conditional vs open (Opening 21 summary)

| Item | Status | Evidence / locus |
|---|---|---|
| Product-Gaussian all-chaos sector theorem; `α=1`; exact sector formulas; binary gap formulas | `PROVED` | §2.1; `logs/replicate_exact.log` lines 2-16; 54+ checks |
| Product exact SDPI constants `L=4,n=2,m=1..3`; `L=8,n=2,m=2,4`; `δ²,ℓ` `m=2` formulas and `m≤4` grid bound | `PROVED` exact values / `NUMERICAL` beyond grid | `src/replicate_exact.py`, log |
| Massive Gaussian chaos-2+ defect (`m=2` vs `m=1`, `m=3` alpha) | `NUMERICAL` | report engine rerun; earlier working reports/114 tables |
| Mode-resolved Gram lemma + exact rational examples + `R_max(θ)` | `PROVED` abstract; `NUMERICAL` 4D aliases | §2.2; report; log lines 17-31 |
| `Block2` identities, sharp closure `C_B*`, extremizers, RP Gaussian reduced block/frontier/`rpKappa` | `PROVED` exact rational | §2.4; log lines 32-57 |
| Product-Gaussian flat-face `κ=1/(2n'+1)²`, `L*`; adjacent-pair `κ` | `PROVED` exact arithmetic | §2.4; log lines 58-66 |
| Non-Gaussian RP 4-spin Ising toy: RP, weights, `C_F=1+q²`, `E[c0c1]`; SDPI/`κ` values | exact model `PROVED`; eigen values `NUMERICAL` | `src/ising_rp_sdpi.py`, `logs/ising_rp_sdpi.log` |
| Compressed SDPI closure `(B1)+(B2)+(α-margin)` and SDPI Gram/DL criteria | `PROVED-CONDITIONAL` abstract | report, report, report; labels intact |
| Actual 4D SU(2) Wilson all-chaos SDPI/H2; M1-M4; `κ≤K/n'^2` (top step and intermediate laws) | `OPEN` | report, report/291, report; no new proof/refutation |
| Generic RP/positivity-only route to M2/`(W)` | `COUNTEREXAMPLE` (non-Wilson RP Gaussian) | `κ=675/3619`, `W=675/69184`; exact §2.4 |
| Product-Gaussian cube-dilation counting lemma in 4D (all-chaos) | `PROOF SKETCH WITH GAPS` | report; not closed here |
| Non-Gaussian local RP generic persistent-`κ` model | `OPEN` (our Ising toy bounded `κ≤0.05`; RP Gaussian nonlocal has persistent `κ`) | §2.5; not Wilson |

---

## 5. Reproducibility (all in this slot)

- `src/replicate_exact.py` - independent pure-stdlib Fraction engine: product all-chaos sector enumeration, binary formulas, `δ²,ℓ` checks, mode-resolved Gram examples, `Block2`/closure/RP-Gaussian/flat-face κ checks. Run: `python3 src/replicate_exact.py`; output `logs/replicate_exact.log` (**62 PASS / 0 FAIL**).
- `src/ising_rp_sdpi.py` - exact rational 4-spin Ising ring RP/non-Gaussian SDPI + compressed-κ testbed (float Jacobi eigenvalues after exact rational matrices). Run: `python3 src/ising_rp_sdpi.py`; output `logs/ising_rp_sdpi.log` (RP PSD exact `True` all `q`; table in §0).
- `logs/` - logs above; `src/massive_chaos2.py`, `src/debug_compare.py`, `src/check_compare.py` are exploratory scratch not used for claims (independent massive engine not validated; massive values in §0 are from re-running report read-only engine, labelled `NUMERICAL`).

---

## 6. Credit and source notes

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5) - cited per survey; no files copied.
- **an external public claim**, 2026 Yang-Mills Lean construction package in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), cited via report survey; no external estimate used.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; no files copied).
- **A. Cohen**, "One phase or many?" (statement-equivalence context only, via report survey); **rStation** AI preprints (unrefereed, no licence, cite only) via report; **Goldstein-Guevara** `qed3-mass-gap` (Apache-2.0), **Francescato** Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), **bharathsrivats** area-law Lean, **Armstrong** `yang-mills-informalization` (Apache-2.0) and other sources solely as credited in report §7-8; none used as an input here.
- Internal sources: report (`SDPI_H2`), report (`SDPI_DELTA_SCALING`), report (`SDPI_GRAM_VERDICT`), report (`SDPI_GRAM_CLOSE`), report-A/report (Gaussian all-chaos), report (`H2_RP_CONDITION`), report (`PROJECTOR_EXACT`), report, report, report, report/136/137/139/295, report/320, report.

---

## 7. OPEN items / blockers

- **Actual Wilson:** all weak-coupling/large-cube all-chaos SDPI constants (`α,β,δ,ε_D,ℓ`) for the top Wilson step and for every intermediate non-Wilson tower law; direct M2/`(W)` all-`g`; `(BL)/(X_avg)`; `(M1)-(M4)`. Nothing in this slot changes this.
- **Product 4D all-chaos:** prove the cube-dilation counting lemma `(1+2/n)N'≥16N^c` (or any explicit `K` bound) for all block-degree patterns; prove `β≤1+K/n` all-`m,L` (currently conjecture/grid); prove `δ²,ℓ` max at `m=2` all-`m` beyond grid.
- **Non-Gaussian RP:** our exact Ising toy has bounded `κ` while `C_F→∞`; whether any local non-Gaussian RP law gives persistent `κ`, or whether RP plus locality always forces `κ→0`, is `OPEN`; the only persistent witness remains all-to-all RP Gaussian.
- **Statement fidelity:** compressed SDPI/`(H2)` results must be cited as finite-block/abstract/conditional, never as actual 4D SU(2) Wilson proofs; mode-resolved Gram applies only under proven orthogonal block decomposition; product-Gaussian `α=1` precludes the literal fixed-margin Corollary at `C_A^0=1`.
- **Submission:** public submission attempted through `the release process/submit_public.py --wave report --slot report`; status in final reply / integrator queue.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
