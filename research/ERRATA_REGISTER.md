# report Errata Register and Primary Verification (report)

**Role:** Coordinator Errata (cross-wave support) · **Snapshot:** 2026-12-23 (report active)
**Scope:** maintain the report errata register; independently re-check reported corrections; propose precise public errata entries for the integrator. Read-only outside this slot; no the public repository edits; all public candidates go through `the release process/submit_public.py --wave report --slot report` to integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.

**Labels:** `PROVED` = exact finite algebra/arithmetic re-derived here in `checks.py`; `PROVED-CONDITIONAL` = depends on named author-reported finite enumeration or external input; `NUMERICAL` = floating/grid evidence; `OPEN` = unresolved; `COUNTEREXAMPLE` = explicit finite/model refutation; `QUOTE` = stated in a source report. No entry is a 4D SU(2) Wilson theorem or a Clay claim; all actual-Wilson targets remain `OPEN`.

**Artifacts:** `checks.py` → `checks.log` (pure Python 3 stdlib, no files read, deterministic); `scan.py`/`scan.json`, `extract.py`/`extract2.py`, `pubscan.py` (inventory/digest tools); `REPORT.md` (summary). This register is the primary deliverable.

---

## 0. Summary

- **report errata confirmed:** 12 register entries (E37-01..E37-12), of which **6 are public-facing stale claims still present in `the public repository/research/` and not yet in `ERRATA.md`** (E37-01..E37-06 below).
- **No change to the campaign bottom line:** actual 4D SU(2) Wilson `E`, `(B_tun)`/`B°`, `(H1)`, `(H2)`, `(P)`, weighted coherence, and the mass gap remain `OPEN`. All corrections are to displayed formulas, validity thresholds, conventions, arithmetic constants, or non-Wilson model claims. None closes or refutes an actual-Wilson step.
- **All arithmetic checks pass:** see `checks.log` final line (`PASS`/`FAIL`); 12 sections, covering each entry's exact rational/float identities.

---

## 1. Public-facing errata (proposed `ERRATA.md` additions)

### E37-01 - Anisotropic non-adiabatic scaling `Ω_allow(shape)=κ Ω_allow(iso)` is false (`PROVED` / `COUNTEREXAMPLE`)

- **Primary:** report §3.3 (exact K=2 counterexample, K=7 table, K=84 consequences); consistent with report original and earlier working reports Weyl-cell adjudication.
- **What is wrong:** report (eq. (0.6), Table 4.2) inferred from the spectral identity `H_aniso ≃ κ H_iso(β)` that the allowed oscillation scales linearly, `Ω_allow(K,shape;β)=κ Ω_allow(K,iso;β)`. The trace/Ritz bound is nonlinear:
  `Ω_allow^aniso(K,β) = log(Σ_{j=1}^{K-1} e^{-κ λ_j(β)} / δ)`, `δ=e^{1/8192}-1`.
- **Exact check (`checks.py` §E37-01):** with `λ_1=5.77982`, `Ω_iso(K=2)=3.231032`; at `κ=4` exact is `-14.1084` (vacuous) vs linear `+12.9241`; at `κ=1/16` exact is `8.6496` vs linear `0.2019`. The quoted K=7 six-excited-eigenvalue table reproduces all seven values `10.25088,...,-11.99840` to `<2e-5`; at `κ=1` gives `3.96820`, not the linear values.
- **Public text affected:** `research/TORON_TOWER_SCALING.md` lines 58, 188 (quotes linear rule, Table 4.2 ratios 0.53-0.24, 0.011-0.024, and crossover `T/ℓ=0.881364`).
- **Proposed errata entry:** withdraw the linear scaling rule and the `T/ℓ=0.881364` crossover; keep the anisotropic spectral identity, anisotropic one-loop prefactor `r_*=0.3439955`, Weyl-cell adjudication `√3π=5.441398`, and the qualitative conclusion that the free-rotor bound dominates at principal time `T=ℓ/2` (must be re-evaluated with the log-sum formula at `T=ℓ/32` and `T=2ℓ`; the K=84 `T=2ℓ` ratios `>1` are wrong).
- **Status:** `PROVED` finite arithmetic; underlying reduced-model calculation `NUMERICAL` (quoted Ritz eigenvalues), independent of actual Wilson.

### E37-02 - Odd-`L` restriction in straight-path block-spin equivariance is unnecessary (`PROVED`)

- **Primary:** report §0 item 5 / §2; report §2 (Proposition 2.1); report.
- **What is wrong:** `CTL_RG` (report) §1.2 and `CTL_LIMIT` (report) §2.1 restricted Theorem 1.1(3)/eq. (2.3) to **odd** block factor `L`, arguing that pulling back a coarse centre twist multiplies holonomy by `L`. Correct geometry: coarse plane twist at `y_μ=c` pulls back to the aligned fine plane twist at `x_μ=Lc`, flipping exactly the first fine factor of each coarse link in that plane; it works for **every** `L≥2`.
- **Exact check (`checks.py` §E37-02):** exhaustive 1D `Z_2` cycles for `(L,S)=(2,2),(2,3),(3,2),(3,3),(4,2),(4,3)` verify `Q_b(C_f(Lc)U)=C_c Q_b(U)`; 2D `Z_2` twisted trace identity `1-(tanhβ)^{LS·LM}=1-(tanhβ_c)^{SM}` with `tanhβ_c=(tanhβ)^{L²}` holds for `L=2,3,4` (float, error `<1e-12`).
- **Public text affected:** `research/CTL_RG.md` lines 9, 21, 45, 100, 286 (odd-`L` restrictions); Remark line 96 already notes even-`L` total-trace identity but still claims odd-`L` convention is needed for sector labels. Update to all `L≥2` for the straight-path map; retain caveat that other gauge-covariant block maps with averages need an aligned-plane intertwining hypothesis.
- **Status:** `PROVED` finite model and algebra; no change to actual-Wilson `(CTL)_s`/`(RG-LIM)_s` `OPEN` status.

### E37-03 - SDPI Gram-closure validity threshold `n≥max(4,K0+2K1)` and boundary `K` display (`PROVED`)

- **Primary:** report §0/§2/§4; report §2.4 (ERRATUM 1/2); report §D; report §2; consistent with report.
- **What is wrong:**
  1. Public `research/SDPI_GRAM_CLOSE.md` line 103 states Proposition 3 holds for `n≥max(4,2K1)` (and `β≤2`). But `β≤(1+K0/n)/(1−K1/n)≤2` requires `n≥K0+2K1`; the correct sufficient threshold is `n≥max(4,K0+2K1)`. For `K0=10,K1=1`: `n=8<12` fails `β≤2`, `n=16≥12` passes.
  2. report's displayed boundary formula `K=K0+2K1+4K1(1+a)/(1−a)` / "`K0+6K1` at `a=0`" omitted the `+4K1` in `u=1+a+m`. Correct (Prop. 3 with `C_A^0=u=2`, `m=1−a`): `K=K0+2K1+8K1/(1−a)`, i.e. `K0+10K1` at `a=0`, `K0+18K1` at `a=1/2`. report's numerical table/code used the correct `K(m)`; only displayed formula/validity were stale.
- **Exact check (`checks.py` §E37-03):** exact rational values for `a=0` (`K=1` vs printed `0.6` at `K1=0.1`), `a=1/2` (`K=0.18` vs `0.14` at `K1=0.01`); threshold equivalence scan; `ϖ=½e^{-1}=0.18394` vs `½e^{-0.6}=0.27441`; `K0=K1=1,m=1` gives `K=11` not `7`.
- **Public text affected:** `research/SDPI_GRAM_CLOSE.md` line 103 (`n≥max(4,2K1)` → `n≥max(4,K0+2K1)`; line 101 formula is already correct). If any archived report report is exported, patch its display formula/`K0+6K1` sentence.
- **Status:** `PROVED` exact rational arithmetic; conditional Gram-closure implication itself unchanged (`PROVED-CONDITIONAL` on open `(M1)-(M3)`).

### E37-04 - Wilson `V_2` single-plaquette denominator and weighted quotient: `A0→1`, quotient `→1/64` (`PROVED`)

- **Primary:** report §3B/§5; report §4; report §5; report §2/§5; supersedes report Wilson numbers.
- **What is wrong:** report quoted `A(g)→1/4` and weighted quotient `WQ/n'^6A→1/16` for the Wilson single-plaquette `V_2` channel. Correct: `A0(g)=(n'+1)(n'+3)/n'^2→1`; `N_2=n'^4((n'−1)^2+n'^2)/128`, `D_2=n'^2(2n'−1)/128`, `R_coh^{(2)}=n'^2((n'−1)^2+n'^2)/(2n'−1)`; weighted quotient
  `Q = N_2/(n'^6 A0) = (2n'^2−2n'+1)/(128(n'+1)(n'+3)) → 1/64`.
  The error is a **factor 4** in the quotient and factor 4 in `A0`; `N_2/n'^6→1/64` was right.
- **Exact check (`checks.py` §E37-04):** `A0(4,6,8)=(35/16,7/4,99/64)`; `Q(4)=5/896`; `Q(16)=0.011634`; `Q(4096)≈0.01562`; `R_coh/n'^3→1`; exhaustive anchor count `n'^2(n'+1)(n'+3)=560` at `n'=4` out of `16^4=65536` (matches report enumeration and report/134).
- **Public text affected:** `research/WEIGHTED_COHERENCE_REDTEAM.md` lines 46, 60, 182, 236, 238 (state `A→1/4`, quotient `1/16`); also `research/report.txt` lines 70-77 (historical output file, archive note only) and `research/report.py` line 195 comment "at A->1/4". Correct public prose to `A0→1`, quotient `→1/64`; do not mix with product-Gaussian testbed where `||g||²=2`, `A=2+1/n'→2`, quotient `→1/4` (those report numbers are correct).
- **Status:** `PROVED` exact rational arithmetic plus finite anchor count; all-`g` all-order Wilson inequality remains `OPEN`.

### E37-05 - Gauge-invariant corner covariance: `2/(8+m²)·I_3 ≤ (1/4)I_3`, not `≥` (`PROVED`)

- **Primary:** report S2 (exact rational `P0=I−J/4`, `P0^2=P0`, `tr=3`, `P0·1=0`, eigenvalues `1/4,2/9,1/9`); confirms report.
- **What is wrong:** earlier working reports corner inequality wrote `B_c^* C_c(K_*) B_c ≥ (1/4)I_3`; exact value is `=(2/(8+m²))I_3 ≤ (1/4)I_3`, strict for `m²>0` (at `m²=0,1,10`: `1/4,2/9,1/9`). Null vector `(1/2,...,1/2)` is coarse longitudinal pure gauge.
- **Exact check (`checks.py` §E37-05):** exact Fraction verification of `P0` projection/rank and eigenvalues; the claimed `≥1/4` is false for every `m²>0`.
- **Public text affected:** `research/LOWDIM_RECONCILIATION.md` lines 88, 126 still display gauge-invariant compression `(1/4)I_3` as the corner value at `K_*`. Qualify as `m²=0` value; for massive Gaussian use `2/(8+m²)`; the valid straight-path Maxwell obstruction (`C_A^min~0.79002 L²`, `C_B^∞>1`) is unchanged.
- **Status:** `PROVED` finite rational algebra; actual-Wilson H2 remains `OPEN`.

### E37-06 - Positivity thresholds and transfer-trial scope clarifications (`PROVED`/`NUMERICAL`)

- **Primary:** report §5.1; report §Errata; report/151/152/154 (as reconciled by report/320 and report).
- **What is wrong / stale:**
  - `N_pos(20,50,100)=(36,56,78)` are grid/tolerance (`1e-10`) values from earlier working reports; strict positivity gives **`(44,112,224)`** (`N_pos(30)=66` not 44; `N_pos(40)=88` not 44; `N_pos(75)=168`); asymptotic `N_pos(β)/β→α_*=2.233423063746...` with `sqrt(1+α²)−α asinh α=−1`.
  - Fixed-`N=32` strict positivity crossing is `β_fail(32)=15.0929` (not `17.10`/`17.09884`; the latter is tolerance-level).
  - `t^8/288` nearest-pair activity is withdrawn (already in `COARSE_ACTION_REFEREE.md` line 69); `LC4D` `K≤2.30` `M=1` trial pass is a truncation artifact and `K=2.30` is not `β`-uniform (`2.3123` at `β=50,n=2`).
- **Exact check (`checks.py` §E37-06):** bisection gives `α_*=2.233423063746` to `<1e-11`; `α_*·(20,50,100)=(44.668,111.671,223.342)`; old `(36,56,78)` are `>7` below asymptotic scale, strict `(44,112,224)` within 1. The `N_pos(20)` sign witness (`q_36(20)≤−1.36e-11`, `q_44(20)≈+4e-16`) is author-reported 60-digit Decimal (`NUMERICAL`), consistent with asymptotics.
- **Public text affected:** `research/COARSE_ACTION_REFEREE.md` line 52 lists grid values with a tolerance caveat; replace/augment with strict values `(44,112,224)`, `N=32` crossing `15.0929`, and explicit "do not cite `t^8/288` or `K≤2.30`" note (line 69 already retracts `t^8/288`). Add these to `ERRATA.md` to close the earlier tolerance-era values.
- **Status:** `PROVED` asymptotic identity + exact arithmetic; `NUMERICAL` finite-`β` minima; no actual-Wilson closure.

---

## 2. Internal / pre-public errata and reconciliations

### E37-07 - report `C_sec` geometry convention erratum (`PROVED`; no stale public text found)

- **Primary:** report §2.1-2.2; report/096 conventions; report/147/193.
- **Finding:** report's product constants `C_sec→(2+6ρ)/(1−ρ)`, `B_dir→(2+6ξ)/(1−ξ)^4` use a closed-link/3-vertex path (`T=n'^4`, limit `10` at `ρ=1/2`). The faithful v7 base-in-cube geometry (`T=(n'+1)n'^{d-1}`) gives `C_sec→2(d+1−ρ)/(1−ρ)=2(5−ρ)/(1−ρ)` (`18` at `ρ=1/2`, finite `n'=4,8,16: 79/20,4019/576,730531/69632`) and corrected single-link conditional `B_dir^sl=2ξ²(5−ξ)/(1−ξ)^4` (`20.1380,76.6481,1224,1625.30,3911.19` at `β=1/10,1/8,1/6,0.17,64/357`). report's table matches v7; consumers must not mix conventions.
- **Exact check (`checks.py` §E37-07):** all rational finite-`n'` values, limits, and `B_dir^sl` decimals verified.
- **Public text:** no public file currently contains report's `(2+6ρ)` text (search of `the public repository` found no match); add a one-line `ERRATA.md` entry if any report/`XAVG` consumer is exported. Internal-only at this snapshot.

### E37-08 - report `W(n')` raw-union overcount and report `R_w` polynomial typo (`PROVED` arithmetic; independent enumerations reported)

- **Primary:** report §1.1/§5; report §3/§5; report §1; cross-confirms report E37-02.
- **Finding:** report's `W(n')=(2n'−1)^4−(2n'−4)^4=96n'^3−360n'^2+504n'−255` equals the raw union `D_e−D_e` (`81,2145,10545,29889` at `n'=2,4,6,8`), not the active cut-path intersection row sum; actual `W_actual=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831`), overcount `2145 vs 1535` (39.7%) at `n'=4`; leading constant `96→64`; the `O(n'^3)` bound and conclusions survive. report's printed `R_w=4n'^3−6n'^2+4n'−1` is a polynomial-expansion typo; correct `4n'^3−18n'^2+28n'−15` (and `R_w=(n'−1)^4−(n'−2)^4`); norm `n'^3` not `n'^3/2` already in public.
- **Exact check (`checks.py` §E37-08):** polynomial identities and values verified; `W_actual` enumeration itself is `PROVED-CONDITIONAL` on two independent slots' exact enumerations (report and report agree).
- **Public text:** `research/SEAM_GRAM_BOUND.md` uses the correct unexpanded `R_w=(n'−1)^4−(n'−2)^4` and per-offset `n'^3/16=n^3/2`, so **no patch needed** there; `H2_LINKED_CLUSTER.md`'s `N_ov=96n'^3−168n'^2+104n'−23` is a different cut-link shell object, not report's `W(n')`, do not conflate.

### E37-09 - Smith `sec07` weighted-order-6 parenthetical (`PROVED` arithmetic; internal)

- **Primary:** report §3.3/§6; report §0.5; report.
- **Finding:** Smith's parenthetical "if residual started at weighted order 6, same count gives `O(β_N)` at lattice scale and no margin" double-counts; consistent count `β_N a^{6−5} r^{d_C−10} s_j^4` gives per-step `β_N a s_j^{d_C−6}`; at `d_C=6` correct lattice total `β_N a N=β_N a log(1/a)/log L` (`wrong β_N L(1−a)/(L−1)`), still `O(β_N a log)` with power `σ=1<2`; `w≥7` removes only the critical log, not a power. report §3.2 `Q≥1` fails for `d_C>w` (`Q=7381/59049` at `L=3,N=5,w=7,d_C=9`; upper bound stays). report's martingale wording is a supermartingale (public `I1_I2_WEIGHTS.md` line 18 already states supermartingale correctly).
- **Exact check (`checks.py` §E37-09):** for `L=3,5,7`, `N≥2`, `a=L^{-N}`, `aN<L(1−a)/(L−1)`; geometric-sum identity verified.
- **Public text:** `I1_I2_WEIGHTS.md` already correct on supermartingale; no stale public prose for the Smith parenthetical found (only a quote locator in `report.py`); register as pre-public warning.

### E37-10 - report stale Wilson quotient (`PROVED` arithmetic; internal report)

- **Primary:** report E37-01; report §0 item 5 vs report/130/134/138.
- **Finding:** report quoted the superseded `WQ/n'^6A→1/16` (from report); correct `1/64` with `A0→1` (see E37-04). report's own `N_2/n'^6→1/64` and sharp Gaussian `R_coh/n'^3=1` are correct; conclusion unaffected. Fix before any public export of report.
- **Exact check (`checks.py` §E37-10):** exact rational identity `4·(1/64)=1/16`; boundary `K=11 vs 7`; `exp(11)=59874.1`, `Γ∞(5.5)=181.8264`, factor `329.3`.

### E37-11 - report `C14` / O4AB pointwise `N_b` extremal (`PROVED` algebra; internal/pre-public)

- **Primary:** report §5 (corrects report C14 and O4AB parenthetical), report.
- **Finding:** exact polydisc pointwise supremum `sup_{|B(b)|≤Ξ}|W_{A,n}| = N_b ε_1^{-n}((a/2)Ξ^{n+2}+a'Ξ^n)` (attained by explicit extremals); O4AB's displayed bound `C_0 N_b(Ξ^n+Ξ^{n+2})` is true via this sharp estimate, but the displayed derivation via `||B||≤sqrt(d_G N_b)Ξ` loses `N_b^{n/2}` and is not a valid derivation of the displayed bound. report's `C_0 N_b^{1+n/2}` is a valid non-sharp consequence of the norm bound.
- **Exact check (`checks.py` §E37-11):** numerical sharp vs `N_b^{1+n/2}` envelopes and `C_0`-weighted inequality verified for representative values; exact algebra taken from report.
- **Public text:** no stale public O4AB/report formula found in `research/` (search of an earlier working report, `N_b^{1+n/2}`, `C14` found none); register for pre-public use.

### E37-12 - report defect-transfer "17/15/3 improvement" (`PROVED`; public already consistent)

- **Primary:** report §1.4 (confirms report BUG-4), `research/DILATION_DEFECT_INVERSE.md` §1/§3.
- **Finding:** direct defect-to-defect transfer constant under `(R_p^D)` is `C_p^D` (factor 1); the residual-to-defect/inverse factors are `16+2^p` and `(16−2^p)^{-1}`; report's `(16+2^p)/(16−2^p)` "improvement" values `17/15,9/7,5/3,3` for `p=0,1,2,3` are not improvements over 1. Public `DILATION_DEFECT_INVERSE.md` already states the direct constant is `1` (Corollary 3) and sharp constants `16+2^p`, `1/(16−2^p)`; **no public patch required**.
- **Exact check (`checks.py` §E37-12):** exact Fraction values for `p=0..3` and `1<value`.

---

## 3. Items checked and found already clean / no action

| Item | Source | Check | Public status |
|---|---|---|---|
| earlier working reports seam first-chaos norm `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16` | report/196, public `SEAM_GRAM_BOUND.md` lines 327, 369 | Exact identity `(n'=2n)` `n'^3/16=n^3/2` | `VERIFIED`; no patch |
| report martingale wording | report/290; public `I1_I2_WEIGHTS.md` line 18 | Public text says supermartingale (`E[w*_{j+1}|F_j]≤w*_j`) | `VERIFIED`; no patch |
| earlier working reports constants | report; public `DILATION_DEFECT_INVERSE.md` | Direct constant 1 stated in public | `VERIFIED`; no patch |
| report `Z_h` exponent / sine typo (report E1/E2) | report §6 | Ratio `Z_actual/Z_W36-101=2^{4−m}`; no public report file found | Internal only; correct before export |
| report sign-convention / report `Q≥1` (report/290) | report §5 S5, report §3.1 | Exact rational/errata arithmetic | Internal; public `I1_I2_WEIGHTS.md` not affected found |
| report typo `9/4→5/4`, massive worst `m=1=139/880` | report §1.4 | No stale public text found | Internal only |
| report scheme-covariance formula vs `C2_UNIFORM` §2 | report §0 | Exact Laurent conjugation `C'=C+B c0−A c1` | Internal only; no public `C2_UNIFORM` file |
| report correction to report | report §5 | Exact extremal formula | Internal/pre-public (E37-11) |
| report report `C_sec` convention | report §2.1 | E37-07 | Internal/pre-public |
| External survey facts | report | v5 DOI 404, Jacobsen withdrawn, Shoal issues #8/#11 closed, Clay Unsolved | `VERIFIED` in report checks (97 PASS); no erratum needed |

---

## 4. Recommended integrator action (public-safe)

1. **Append E37-01..E37-06 to `ERRATA.md`** under "Core estimates and constants" / "Strong coupling" / "H2, SDPI, and Gaussian corrections"; the exact public corrections are in §1 above. Each is small-text and leaves all actual-Wilson targets `OPEN`.
2. **Patch the six public files** identified: `TORON_TOWER_SCALING.md` (lines 58,188), `CTL_RG.md` (odd-`L` lines), `SDPI_GRAM_CLOSE.md` (line 103), `WEIGHTED_COHERENCE_REDTEAM.md` (lines 46,60,182,236,238), `LOWDIM_RECONCILIATION.md` (lines 88,126), `COARSE_ACTION_REFEREE.md` (line 52 add strict values/notes). If a lighter touch is preferred, add `ERRATA.md` entries only; it takes precedence over report text by its own header.
3. **Do not export stale report** as-is; fix its inherited `1/16` quotient to `1/64` first (E37-10).
4. **Keep all claim labels:** these corrections are finite algebra/model facts; no entry changes the campaign bottom line (all 4D SU(2) Wilson targets `OPEN`).

---

## 5. Credit and rules

- All corrections originate in report slots and are credited in the entries above; no external code/files copied. External credits (Shoal issues #8/#11; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Alpöge-Sussman cite-only no licence; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0; rStation cite-only; and others) are unchanged from report §7 and are not needed for this errata register.
- No the public repository edits were made by this slot; submission is via `the release process/submit_public.py --wave report --slot report` for integrator review (`ses_d61cdc912ffefxY4f4L6SYnedJ`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
