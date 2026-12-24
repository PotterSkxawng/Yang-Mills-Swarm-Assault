# Sharp R9 Gram closure in pure Lean, corrected `/4` threshold, and public statement-fidelity audit

**Theme:** formalization / certified scalar rational core / statement-fidelity erratum.
**Labels:** `PROVED` (kernel-checked scalar rational theorems), `ERRATUM` (existing Lean core and docs), `COUNTEREXAMPLE` (old `/16` threshold sharpness), `OPEN` (actual 4D SU(2) Wilson inputs; general Hilbert-block Lean formalization; Mathlib-dependent statement-fidelity replay).

---

## 0. Bottom line

1. **New kernel-checked Lean core (`PROVED`, 19 theorems).** `lean/YM/W38_378/SharpCore.lean`, `ThresholdCore.lean`, `Extremizer.lean` formalize the sharp R9 scalar Gram closure and corrected margin-scale threshold in exact `Rat` arithmetic on top of the existing rational Gram core. All 19 theorems compile under Lean `4.37.0-rc2` with only `Init` transitively, zero `sorry`/`axiom`/`native_decide`, and `#print axioms` reports only `[propext, Classical.choice, Quot.sound]`. `compile.log` ends `LEAN_OK`; `axiom_audit.log` has 19 standard-axiom lines.
2. **Exact erratum to the existing Lean core (`ERRATUM`).** `lean/YM/W37_377/Core.lean` (sha256 `4f6cfc29…`) still exposes the superseded `/16` threshold `K1star n0 a = n0(1-a)^2/(16(1+a))` and the matching lossy optimizer `optK` / `optDerivNum`. The sharp R9 theorem gives `K1star = n0(1-a)^2/(4(1+a))` (exactly `4×` the existing value) and the sharper closure `sharpCB K0 K1 r n = (1+K0/n)(1 + r K1/(n-K1))`, valid for `n > K1`. Kernel-checked theorems include `sharpK1star_eq_four_mul_old`, `sharp_threshold_iff`, `threshold_calibration_2_0`, `old_threshold_not_sharp`, `sharpCB_le_oldLeanCB`, `sharp_tail_identity`.
3. **Sharpness counterexample (`COUNTEREXAMPLE`, exact rationals).** At `n0=2, a=0, K1=1/4`: existing `optDerivNum = +2` (predicts beyond its `/16` threshold `1/8`, interior optimum), while the sharp boundary numerator `sharpDerivNum = -1` (inside the `/4` threshold `1/2`, boundary optimum). At `(K0,K1,r,n)=(0,1/2,2,4)`, `sharpCB = 9/7 < 9/4 = oldLeanCB`.
4. **Sharp scalar Gram step and attaining extremizer (`PROVED`).** `sharp_gram_step` proves from `B.alpha ≤ u-m` (`m>0`), `B.beta0 ≤ 1+K0/n`, `B.kappa ≤ K1/n`, `n > K1`, that `B.gramCB ≤ sharpCB K0 K1 (u/m) n` and `B.gramPSD` holds at that `C_B`. At the scalar extremizer `[[9/100,1/10],[1/10,10/9]]`, `Bc=99/1000`, the theorem applies with `u=3, m=2, K0=K1=1, n=10` and yields exactly `gramCB = sharpCB = 77/60` and `gramPSD` at `77/60` (`sharp_gram_step_extremizer`), showing the sharp bound is attained in the scalar class.
5. **Public tree / statement-fidelity audit.** Independent scan (`3533 PASS / 0 FAIL`, pure stdlib, deterministic): 101 public Lean files; code forbidden-token hits are only the 3 declared `sorry`s (`YM/ChallengeV02/YMChallengeV02.lean` line 625; `YM/report/Target.lean` lines 57,75), zero code `axiom`/`admit`/`native_decide`/`unsafe`/`implemented_by`/`extern`/`opaque`. Existing public docs still cite the superseded `/16` optimizer: `research/W37_LEAN_GRAM_CORE.md` lines 14,67,77 and `research/TRACE_MULTIPLICITY_BUDGET.md` lines 61,160 (old `1.857e-4` rate; the sharp value at `K1=1` is `0.0757393`). Prior Mathlib-dependent statement defects remain: `lean/YM/report/Target.lean:29-30` (`HasLimitBridge` trivially inhabited) and `lean/YM/report/SpectralCertificate.lean:171-175` (`DeltaPerp` via `sSup` on an unbounded set returns 0, making `Theorem_10_18_statement` false). They are not newly kernel-replayed here because a Mathlib build is unavailable in this offline environment.

---

## 1. Formalized theorem chain

### 1.1 Sharp closure (`sharp_gram_step`, `PROVED`)

Let `B=[[A,C],[C,D]]` be the rational scalar block of `YM.report.Block2`, `S=A-C^2/D>0`, `D>0`, `Bc≥0`, with `alpha=A/(D S)`, `beta0=Bc/A`, `beta=Bc/S`, `kappa=C^2/(A D)`, `deltaSq=Bc C^2/(D^2 S^2)`. Existing identities give `deltaSq = alpha*beta*kappa` and `gramPSD Bc CA CB ↔ beta + deltaSq/(CA-alpha) ≤ CB` for `CA > alpha`, `CB > 0`.

Fix `u,m,K0,K1,n` with `m>0, n>0, K0,K1≥0, K1<n`, `r=u/m`, and margins `alpha ≤ u-m`, `beta0 ≤ 1+K0/n`, `kappa ≤ K1/n`. Since `alpha>0`, `u>m`, so `r>1`. Then
`beta = beta0/(1-kappa) ≤ (1+K0/n)/(1-kappa)`,
`deltaSq/(u-alpha) ≤ alpha*beta*kappa/m ≤ (r-1)*beta*kappa`,
hence `gramCB ≤ beta*(1+(r-1)kappa) ≤ (1+K0/n)*(1 + r*kappa/(1-kappa))`.
Since `kappa/(1-kappa) ≤ K1/(n-K1)` (`kappa_ratio_le`), `gramCB ≤ sharpCB K0 K1 r n`, and `gramPSD` follows at `C_B = sharpCB`. The proof is completely kernel-checked in `SharpCore.lean` (`sharp_gram_step`, `kappa_ratio_le`). The general Hilbert-block operator lemma `delta^2 ≤ alpha*beta*kappa` used in the analytic proof is not formalized in Lean; scalar blocks satisfy the exact identity already proved in `YM.report`.

### 1.2 Tail identity and dominance over the old closure (`PROVED`)

`sharp_tail_identity`: for `0<n`, `K1<n`,
`n*(sharpCB K0 K1 r n - 1) = K_inf + r*(K0+K1)*K1/(n-K1)`, where `K_inf = K0 + r K1`.

`sharpCB_le_oldLeanCB`: if additionally `K0,K1≥0, r≥1, K0+2K1≤n`, then
`sharpCB K0 K1 r n ≤ 1 + (K0 + (2+4r)K1)/n = oldLeanCB K0 K1 r n`.
Concrete strict witness: `sharpCB 0 (1/2) 2 4 = 9/7 < 9/4 = oldLeanCB 0 (1/2) 2 4`.

### 1.3 Corrected margin-scale threshold (`PROVED`)

The sharp objective `min(1/2,1/(1+a+m)) exp(-2 K_inf/n0)` with `K_inf = K0 + (1+(1+a)/m)K1` has boundary derivative numerator
`sharpDerivNum n0 K1 (1+a)(1-a) = 4(1+a)K1 - n0(1-a)^2`.
Therefore (`sharp_threshold_iff`):
`sharpDerivNum n0 K1 (1+a)(1-a) ≤ 0 ↔ K1 ≤ sharpK1star n0 a = n0(1-a)^2/(4(1+a))`.
By comparison (`sharpK1star_eq_four_mul_old`): `sharpK1star = 4 * YM.W37_377.K1star`.

### 1.4 Attaining extremizer (`PROVED`)

For `extremizerBlock = {A=9/100, C=1/10, D=10/9}`, `Bc=99/1000`, the kernel proves `alpha=1`, `beta0=11/10`, `kappa=1/10`, `gramCB(3)=77/60`, `sharpCB 1 1 (3/2) 10 = 77/60`, and `gramPSD(3,77/60)` via `sharp_gram_step`.

---

## 2. Counterexample to the `/16` threshold sharpness

Existing `lean/YM/W37_377/Core.lean` defines `K1star = n0(1-a)^2/(16(1+a))`, `optK = K0+2K1+4(u0+m)K1/m`, `optDerivNum = 8u0K1(u0+m)-n0m^2` and proves `opt_threshold_iff`, `example_K1star : K1star 2 0 = 1/8`. Counterexample at `n0=2, a=0, K1=1/4` (`old_threshold_not_sharp`, kernel-checked):

| quantity | existing `/16` core | sharp `/4` core |
|---|---:|---:|
| threshold `K1*` | `1/8` | `1/2` |
| boundary derivative numerator at `K1=1/4` | `+2` | `-1` |
| classification | beyond threshold, interior optimum | inside threshold, boundary optimum |

Both the old formula's internal theorem and the new corrected theorem are valid for their respective definitions; only `/4` is sharp.

---

## 3. Verification logs and reproducibility

- Lean build: copies existing pure-Lean baseline modules `YM/report/SDPIGram.lean`, `YM/report/SDPIGramUpgrades.lean`, `YM/W37_377/Core.lean` into a local sandbox, compiles them and the three new modules with Lean `4.37.0-rc2` (no Mathlib), then runs `AxiomAudit.lean`. All steps `exit=0`, `LEAN_OK`; 19 `#print axioms` lines, all `[propext, Classical.choice, Quot.sound]`.
- Exact Python checks: **3533 PASS / 0 FAIL**, pure stdlib, deterministic. Covers exact rational identities for all Lean theorems, 300 random admissible scalar-block instances of `sharp_gram_step` (including direct PSD determinant checks), 200 random old-vs-sharp closure comparisons, threshold grid, extremizer exact values, public Lean token scan, and stale public-doc detection.

---

## 4. Red-team audit and scope limits

- **No hidden assumptions:** all scalars are `Rat`; `sharp_gram_step` explicitly assumes `m>0`, `n>0`, `K0,K1≥0`, `K1<n`, and the three margins; `r>1` is derived. `#print axioms` has no `sorryAx` and no custom axioms.
- **Not formalized in Lean:** (i) general Hilbert-block operator inequality `delta^2 ≤ alpha*beta*kappa` (analytic proof only; scalar identity in `YM.report`); (ii) irrational interior root `m*` and real exponential objective (only the exact rational boundary-threshold equivalence is formalized); (iii) Mathlib-dependent statement-fidelity defects (`HasLimitBridge` vacuity, `DeltaPerp` `sSup` false statement) remain textual/prior-audit findings.
- **Not 4D Wilson:** all results are exact conditional/algebraic statements about Gram margins; actual Wilson inputs remain `OPEN`; the 4D SU(2) mass-gap problem remains `OPEN`.

---

## 5. Consumer bridge / integration

1. Add `lean/YM/W38_378/{SharpCore,ThresholdCore,Extremizer,AxiomAudit}.lean` to `lean/` and this report to `research/`.
2. Mark `lean/YM/W37_377/Core.lean`'s `K1star`, `optK`, `optDerivNum` and `research/W37_LEAN_GRAM_CORE.md` margin-scale optimizer section as **superseded `/16` lossy constants**; point to `YM.W38_378.sharpK1star`, `sharpCB`, `sharp_threshold_iff` for sharp `/4`.
3. Update `research/TRACE_MULTIPLICITY_BUDGET.md` lines 61,160: replace `/16` threshold and old `1.857e-4` rate with `/4` threshold and the sharp `0.0757393` rate at `K1=1`.
4. Gram-margin consumers: use `sharpCB` for the `n>K1`-only closure and `sharpK1star` for margin optimization; retain the old closure only as a conservative bound when `n≥K0+2K1`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
