# Cavalry Lean: exact rational lemmas from the W36 wave

`W36Cavalry.olean`, `AxiomAudit.lean`, `axiom_audit.log`, `lean_compile.log`, `lean_status.log`,
`checks.py` (pure stdlib), `checks.log`, `REPORT.md`.
**Labels:** `PROVED` (kernel-checked exact rational algebra), `QUOTE` (source claims), `OPEN` (actual 4D SU(2) Wilson / analytic lemmas).

---

## 0. Verdict at a glance

1. **104 self-contained Lean 4 core declarations compiled with exit 0, no `sorry`, no `native_decide`, no custom `axiom` (`PROVED` finite algebra).** `W36Cavalry.lean` proves exact rational identities and inequalities extracted from the report reports report, report, report, report, report, report, report and report. `AxiomAudit.lean` confirms every sampled theorem depends only on Lean's standard axioms `[propext, Classical.choice, Quot.sound]`.
2. **Independent pure-stdlib replay passes 964/964 exact checks (`checks.log`: `TOTAL PASS=964 FAIL=0`, `ALL PASS`).** `checks.py` replays all constants, inequalities, random rational instances of the general lemmas, and Lean-source hygiene/manifest checks with exact `fractions.Fraction` arithmetic; no floating point enters a PASS/FAIL decision.
3. **What is formalized:** (i) the earlier working reports scalar endpoint family `T_x` (sharpened-bound equality, strict improvement over report, `C_B^min`, grid table, finite-`n` failure witness); (ii) report normalized 2×2 obstruction and RP Gaussian constant sector (`δ²=675/124`, exact `C_B^min` values, thresholds, `(77/62)^10>8`); (iii) report scalar block counterexamples delimiting weighted coherence vs M2/Schur, exact product-Gaussian weighted quotient `n'/(4n'+2)↗1/4`, Hermite constants and the sharp `R_coh ≤ C n'^3` weakening; (iv) report exact formal-series kills plus report coefficient corrections; (v) report §5 trial constants, report six-spin fusion polynomial + erratum cancellations, report §4 erratum direction and repaired interval arithmetic, report cube-polymer integer counts.
4. **What is NOT formalized (honest boundary):** the analytic zero-free strip, Herglotz/Carathéodory coefficients and free-rotor theta identities (routed to report by report P0-A / report) are **not** in `W36Cavalry.lean`. The shared `~/yang-mills/lean` Mathlib build directory is absent now (`.lake/packages/mathlib/.lake/build` missing; `import Mathlib` fails in 0.8 s with `unknown module prefix 'Mathlib'`, `.lake` is 190 MiB and disk free is 4.2 GiB), so only `import Init` could be compiled. Those analytic lemmas remain `OPEN`-for-Lean-formalization here; no Mathlib file was modified and no cache fetch/build was attempted.
5. **No overclaim.** Every Lean statement is a finite rational/algebraic statement. Nothing below proves or disproves actual 4D SU(2) Wilson coarse-action membership, H2/BL, `E`, or the mass gap, and no breakthrough claim is made is made.

---

## 1. Reproduce

From the working archive (a copy of `lean/lean-toolchain` is present):

```sh
lake env lean W36Cavalry.lean                     # exit 0, no output
lake env lean -o W36Cavalry.olean W36Cavalry.lean # exit 0
LEAN_PATH=. lake env lean AxiomAudit.lean         # exit 0; standard axioms only
python3 checks.py                                 # TOTAL PASS=964 FAIL=0; ALL PASS
```

Logs in this directory: `lean_compile.log` (empty = clean compile), `lean_status.log` (`lean compile exit=0`),
`axiom_audit.log`, `checks.log`.

---

## 2. Formalized lemmas by source report

### 2.1 Scalar endpoint family `T_x` - report §2 / report (`H2_CROSS` §3.2) - `PROVED`

Definitions in Lean: `S : A - C²/D`, `alpha := A/(D S)`, `beta0 := B_c/A`, `kappa := C²/(AD)`,
`beta := B_c/S`, `deltaSq := B_c C²/(D² S²)`; `txA s := 1/(1-s²)`, `txC2 s := s²/(1-s²)²`.

- `deltaSq_eq_sharp`: in **every** scalar block with `A,D,S ≠ 0`,
  `δ² = (1/D)·β₀·κ/(1-κ)²` - the sharpened report bound is an exact identity (`PROVED`).
- `tx_S`, `tx_alpha`, `tx_beta`, `tx_inv_A`, `tx_beta0`, `tx_kappa`, `tx_deltaSq`: for `s²<1`,
  `S = 1`, `α = β = 1`, `1/A = 1-s²`, `β₀ = 1-s²`, `κ = δ² = s²`.
- `tx_sharp_eq`: `δ² = α_D β₀ κ/(1-κ)²` is an equality on `T_x`.
- `tx_old_bound_strict`: for `0<s`, `s²<1`, `δ² < α β κ/(1-κ) = x/(1-x)` - strict improvement over the old report bound.
- `tx_CBmin`: `β + δ²/(C_A - α) = 1 + s²/(C_A - 1)` for `C_A ≠ 1`.
- `tx_failure_witness`: for every fixed `x,K₂,m>0`, `n = 2K₂m/x` satisfies `mK₂/n < x` (explicit finite-`n` failure).
- `scalar_grid_1/2/4/12`: exact Pythagorean grid table of report §2
  (`s=1/3,3/5,4/5,12/13`; `α_D=β₀=8/9,16/25,9/25,25/169`; `κ=δ²=1/9,9/25,16/25,144/169`;
  `K₂*(2)=2/9,18/25,32/25,288/169`; `K₂*(16)=16/9,144/25,256/25,2304/169`).
- `stein_half_values`: exact rational values at `θ=1/2`: `(1+4/5)/2=9/10`, `(1+3/5)/2=4/5`, with `(4/5)²+(3/5)²=1`.
- Helpers `psd2_of`, `rat_lt_div_iff`, `rat_div_lt_iff`, `rat_div_lt_div_iff`, `rat_div_le_div_iff`, `rat_pow_pos`, `rat_sq_nonneg` are kernel-proved and reused throughout.

### 2.2 Finite-`n` obstructions and RP Gaussian constant sector - report §3 / report (`H2_CROSS` (0.8), (3.1)-(3.4)) - `PROVED`

- Normalized 2×2 pair `T=[[3/10,1/5],[1/5,4/5]]`, `B_c=1/4`: `pair2x2_S/alpha/beta/deltaSq/kappa/invD/beta0`
  give `S=1/4`, `α=3/2`, `β=1`, `δ²=1/4`, `κ=1/6`, `1/D=5/4`, `β₀=5/6`; `pair2x2_sharp_eq` gives equality in the sharpened bound.
- `pair2x2_psd`, `pair2x2_le_I`: `0 < T` and `T ≤ I` via `psd2_of` with positive leading entries/determinants.
- `pair2x2_CBmin_two = 3/2`; `pair2x2_succeeds_two`; `pair2x2_fails_three`; `pair2x2_fails_all_ge_three` (all `n ≥ 3`);
  `pair2x2_power`: `(3/2)^10 = 59049/1024 > 50`.
- RP Gaussian constant sector (`A=47/1472`, `C²=675/1472²`, `D=77/1472`, `B_c=E=1/31`):
  `rp_S=2/77`, `rp_alpha=47/2`, `rp_beta=77/62`, `rp_beta0=1472/1457`, `rp_kappa=675/3619`,
  `rp_invD=1472/77`, `rp_deltaSq=675/124`; auxiliary exact checks in `checks.py`: `det = 1/736`.
- `rp_sharp_eq`: equality in `δ² = α_D β₀ κ/(1-κ)²`.
- `rp_old_bound`: old report bound `= 2442825/365056`; `rp_old_new_ratio`: old `= δ²·(3619/2944)`, so strictly larger.
- `rp_CBmin_24/50/100`: exact `C_B^min(C_A) = 376/31`, `2378/1643`, `692/527`.
- `rp_threshold_100`: `m/δ² = 1054/75`, `153/32 < 675/124`, `K₂*(16) = 600/527 > 1`, `K₂*(128) = 4800/527`.
- `rp_tower_power`: `(77/62)^10 > 8`, proved via kernel `decide` on `77^10 > 8·62^10` and exact rational division.

### 2.3 Scalar block counterexamples and weighted coherence - report §0.3/§0.5/§0.6, report §B - `PROVED`

- `weighted_holds_M2_fails`: `A=1, C²=1/n'^2, D=1/n'^2` gives weighted quotient `n'^2 C²/A = 1` while `κ = 1` for every `n'>0` (fibre `D = 1/n'^2 → 0`).
- `M2_holds_weighted_fails`: `A=1, C²=1, D=n'^2` gives `κ = 1/n'^2` and weighted quotient `n'^2`; `M2_holds_schur_positive`: `1 - 1/(n'^2 - 1/2) > 0` for `n'^2 > 3/2`; `weighted_quotient_unbounded`: `∀B ∃n>0, B < n²`.
- `gaussian_weighted_identity`: `(n'^6/2)/(n'^6(2+1/n')) = n'/(4n'+2)` (`n'>0`); `gaussian_weighted_lt_quarter`: `< 1/4`;
  `gaussian_weighted_sharp`: for every `ε>0`, `n'=1/(2ε)` gives `1/4 - ε < n'/(4n'+2)`; `gaussian_kappa_le`: `1/(4n'^2+2n') ≤ 1/(4n'^2)`.
- `hermite_constants`: `K_m = (2^{m-1}-1)/2^{2m-2}` evaluates to `1/4, 7/64, 31/1024, 127/16384` for `m=2,4,6,8`, strictly decreasing.
- `weakening_kappa_le`: `D ≤ n'^4 A`, `R ≥ 0` gives `R D/(n'^8 A) ≤ R/n'^4`.
- `cubic_Rcoh_gives_kappa`: `R ≤ C n'^3` gives `R/n'^4 ≤ C/n'`; `cubic_Rcoh_dyadic`: for `n'=2n_{j-1}`, `κ ≤ C/(2 n_{j-1})`.

### 2.4 Exact formal-series kills - report §2 and report correction - `PROVED` (arithmetic conclusions)

- `series_singleWilson`: `(1/432)/(1/128)=8/27`, Wilson minus exact `= 19/3456`, exact minus Wilson `= -19/3456`, `(1/2)(1/8)²=1/128`.
- `series_beta8_mismatch`: `(19/3456)/256 = 19/884736` (`t = β/2` to `β^8`).
- `series_twoCoupling`: `(-5/13824)/(1/82944) = -30`, predicted minus exact `= -31/82944`, exact minus predicted `= +31/82944`.
- `series_corrections_023`: report correction arithmetic: `21/32 = 3/16 + 15/32` (`t^10` coefficient), `77/512 = 231/1536` (`t^12`), `235/1536 - 77/512 = 1/384`. **Report-level correction:** report's `C_W2` kill numbers (`λ₂` and predicted `E[χ₃]`, ratio `-30`, mismatch `-31/82944`) are explicitly unchanged by report; only `m₁(t)`'s `t^10` coefficient (`3/16 → 21/32`) is superseded. This report follows the corrected coefficient.

### 2.5 Trial constants, fusion polynomial, errata, cube combinatorics - `PROVED`

- `Lodd`, `Leven`, `K2trial`; `trial_values_at_two`: `K₂^trial(2;1/10,1)=3009/81920000`, `β=1/5: 759/5120000`, `β=1: 39/8192`; `trial_decreases_sample`: exact decreasing sample at `n=2,3,4,8,128` for `β=1/10,m=1` (table-level match to report §5; the general derivative proof is quoted, not formalized).
- `sixSpinFusion`: for every rational `m`, `((m+2)^4 - m^4)/16 = (m^3+3m^2+4m+2)/2` (report exact equal-spin six-spin fusion formula).
- `erratum_cancel_2d`, `erratum_cancel_4d`: exact cancellation of the missing bare factors in `4 log Z_n - log Z_{2n}` (2D) and `16 log Z_n - log Z_{2n}` (4D) (report).
- report §4 erratum: `erratum_direction` proves `α ≤ α_max < 2 ⇒ 1/(2-α) ≤ 1/(2-α_max)` (wrong direction for lower bound); `erratum_old_value` reproduces the invalid displayed value `412794956616986/199636223159659`; `erratum_old_exceeds_repaired` shows it exceeds the repaired upper bound `3312015525583380068048526384749493/1604498351076167075256982407479296`; `erratum_repaired_lower` proves repaired lower bound `> 2`; `erratum_repaired_lower_formula` verifies `β_lo + δ²_lo/(2-α_lo)` equals that fraction; `erratum_CBmin_lt_two` verifies repaired `C_B^min(2) < 2`.
- `aniso_det_2323`: report anisotropic example determinant `3·2·3 = 18`.
- `cube_polymer_counts`: report integer counts (`22·12+24·48+34·6+42·12 = 2·1062`, `60+18=78`, independent-set sum `= 532956`, shape integrals `2^{-4},2^{-8},2^{-12}`).

---

## 3. Coverage, limits, and relation to other slots

- **Cavalry routing addressed:** report P1-D asked for the scalar 2×2 obstruction Lean statement - formalized (`tx_*`, `pair2x2_*`, `rp_*`). report P0-A asked for Lean strip + Herglotz - **not formalized** because the Mathlib build is absent and `import Init` has no measure/complex-analysis library; this is an environment limitation, not a disproof, and those remain unformalized (`OPEN` for Lean).
- **Overlap:** scalar `deltaSq_eq_sharp` also appeared in report's `SDPIGram.lean` extension; `W36Cavalry.lean` is self-contained (`import Init`, no import of `SDPIGram`), so the integrator can add it independently or merge duplicate names.
- **Consumer relevance:** exact finite obstructions for Opening 16 (cross-parameter interpolation: `H2_CROSS` sharpened bound equality and strict old-bound gap), Opening 10 (weighted coherence vs dressed Schur: two block counterexamples, Gaussian sharp constant `1/4`, Hermite constants, `R_coh ≤ C n'^3` weakening), Opening 3 (coarse-action class kills and report corrected series arithmetic), Opening 7/fusion (`sixSpinFusion` polynomial), and report Jacobian example.
- **Not proved:** no actual-Wilson `(H2)`, `(BL)`, `(E)`, `(B_tun)`, mass gap, or top-tier/a breakthrough statement; no analytic strip/Herglotz theorem in Lean; no claim that `C_W`/`C_W2` kills actual SU(2) coarse-action membership.

---

## 4. Public submission

Submitted via `submit_public.py` from `` as
`--wave report --slot report --theme block` with report destination `research/report.md` and
Lean destination `lean/YM/W36Cavalry.lean`; the repo integrator (`ses_d61cdc912ffefxY4f4L6SYnedJ`) owns review,
final commit, and push. `the public archive` was not edited directly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
