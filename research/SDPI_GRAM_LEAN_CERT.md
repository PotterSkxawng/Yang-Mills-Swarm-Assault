# report - Sharp SDPI Gram closure: Lean 4 kernel core and exact rational certificate

**Campaign C12 / Formalization-Reproducibility 1.** Public-safe report.
**Labels:** `PROVED` (Lean 4 kernel-checked rational algebra or exact `Fraction`
certificate), `PROVED-CONDITIONAL` (Gram→Cor. 102 consumer conditional on
named hypotheses), `OPEN`. **No actual 4D SU(2) Wilson theorem is claimed.**

## 0. Verdict

1. **New Lean 4 core (`PROVED`, kernel-checked, standard axioms only).**
   `YM.W38_202` imports only the public campaign baseline
   `YM.W37_377.Core` (transitively `Init`; no Mathlib) and proves the sharp
   rational scalar Gram closure and its `/4` optimizer algebra:
   - `sharp_gram_step`: for a rational `Block2` block with `D > 0`, `S > 0`,
     `Bc ≥ 0`, `m,n > 0`, `K0,K1 ≥ 0`, `K1 < n`, and
     `α ≤ u−m`, `β₀ ≤ 1+K0/n`, `κ ≤ K1/n`, one has
     `gramCB(u) ≤ C_B^* = (1+K0/n)(1+r K1/(n−K1))`, `r=u/m`, and
     `gramPSD(u, C_B^*)`.
   - `sharpCB_eq_form`, `sharpCB_first_order`:
     `n(C_B^*−1) = K0+rK1 + r(K0+K1)K1/(n−K1)` (first-order constant
     `K∞=K0+rK1`).
   - `sharpCB_le_affine`, `sharp_tower_prod_le`: no-`exp/log` rational
     dyadic product bound for the sharp schedule, with
     `K_eff=K0+2rK1+2rK0K1/n0` and explicit shifted
     `W37_377.dyadic_tower_prod_le_all` bound.
   - `Optimizer.lean`: exact stationarity
     `2u0K1(u0+m)=n0m²`, threshold equivalence
     `sharpDerivNum(1+a,1−a)≤0 ⇔ K1≤K1starSharp=n0(1−a)²/(4(1+a))`,
     boundary dominance for `m≥1−a`, uniqueness, and exact
     `K1starSharp = 4·K1star` where `K1star` is the old `/16` threshold of
     `W37_377`.
2. **Axiom/sorry audit (`PROVED`).** `axiom_audit.log` has 17 entries for all
   named theorems; every entry is
   `[propext, Classical.choice, Quot.sound]`; zero `sorry`, `admit`,
   `axiom` declarations, `native_decide`, `implemented_by`, or `extern` in
   the three core files (comment/string-aware scan). `compile_check.log`:
   `core_rc=0`, `optimizer_rc=0`, `tower_rc=0`, `audit_rc=0`.
3. **Exact rational certificate (`PROVED` finite computation).**
   `sdpi_cert.py` → `sdpi_cert.log`: **70 PASS / 0 FAIL**, pure Python
   `fractions.Fraction` only. It independently re-derives `sharpCB`
   identities and threshold values, checks the report extremizer
   `(A,C,D,Bc)=(9/100,1/10,10/9,99/1000)` (`α=1, β₀=11/10, κ=1/10,
   δ²=11/90, gramCB=77/60`, exact sharp identity
   `δ²=αβκ`, PSD at `77/60`, failure below), an admissible rational block
   grid, `sharpCB_le_affine` and `sharp_tower_prod_le`, and the Cor. 102
   gap ratio `625/256`.
4. **Certified benchmark margin (`PROVED` rational bounds).** At
   `(K0,K1,n0,a)=(0,1,2,0)` using the exact report tail bound
   `logΓ ≤ 2K∞/n0 + 8rK1²/(3n0²)` with rational `r ≤ 1618034/10^6` (`φ`
   upper bound) and a rational Taylor upper bound for `exp`,
   the certificate gives `varpi ≥ 0.025754472 > 0.0257`
   (`C4`, exact rational inequality), consistent with the report
   certified table and stronger than its displayed lower bound `0.02575`.
5. **Status of the analytic chain.** All actual 4D SU(2) Wilson inputs
   `(M1)-(M4)` of the Gram closure remain `OPEN`; this report formalizes
   only the rational consumer core and does not prove `(H1)`, `(H2)`,
   `BP`, existence, or a mass gap. The general Hilbert-block inequality
   `δ²≤αβκ` is `PROVED` in the report text (report/166/167) but is not
   formalized in Lean here; `Block2` is the scalar 2×2 specialization.

## 1. Exact Lean statements and scope

**Files delivered:** `lean/YM/W38_202/Core.lean`,
`lean/YM/W38_202/Optimizer.lean`, `lean/YM/W38_202/Tower.lean`,
`lean/YM/W38_202/AxiomAudit.lean`.

`Core.lean` opens `YM.report`, `YM.report.Block2`, `YM.W37_377`; it uses the
existing public definitions `alpha`, `beta0`, `kappa`, `beta`, `deltaSq`,
`gramCB`, `gramPSD`, `gramPSD_iff_gramCB`, `beta_eq`,
`deltaSq_eq_alpha_beta_kappa`. No public file was imported from outside the
repository baseline and nothing was copied from external repositories.

**Statement fidelity audit.**
- `sharp_gram_step` matches the scalar `Block2` specialization of report
  §1-2 under `δ²=αβκ`; it is labeled as the rational scalar core, not as the
  arbitrary-Hilbert-block theorem.
- `K1starSharp` is the `/4` sharp threshold of report; `W37_377.K1star` is
  the older `/16` threshold. The theorem `K1starSharp_eq_four` records the
  exact 4× correction and supersedes any reading of the `/16` threshold as
  sharp.
- `sharpCB_first_order` matches report eq. (2.3); `sharpCB_le_affine` and
  `sharp_tower_prod_le` are rational no-`exp/log` sufficient bounds for
  finite products and are not asserted to be sharp.
- `Optimizer.lean` formalizes stationarity, threshold equivalence,
  uniqueness and boundary dominance of the leading objective numerator; it
  does not formalize calculus, `exp`, or the exact-product infinite-product
  optimizer (those remain `NUMERICAL`/analytic in report/176/177).
- The report certified finite-`n` product table and Cor. 102 conditional
  propagation are `PROVED-CONDITIONAL` on `(H1)` and `(M1)-(M4)`; none is
  proved here for actual Wilson or intermediate non-Wilson tower laws.

## 2. Certificate contents (`sdpi_cert.py`, 70 PASS / 0 FAIL)

Sections: **A** exact `sharpCB` identities, `/4` vs `/16`, stationarity,
threshold and boundary formulas; **B** rational 2×2 block invariants,
report extremizer and sharpness, admissible grid; **C** affine dyadic
bound, shifted finite product bound, exact rational `exp` upper bound and
certified `varpi` lower bound, 180-level finite product, Cor. 102 ratio
`625/256`; **D** comment-aware Lean token scan, theorem-count and axiom-log
audit (17 entries, all standard). The script is pure stdlib, deterministic,
reads only files in its own slot relative to its path, and does not edit
shared files.

## 3. Exact constants verified

| Quantity | Exact value / check |
|---|---|
| `K1starSharp(2,0)` | `1/2` (old `K1star(2,0)=1/8`) |
| `K1starSharp / old` | `= 4` identically in `n0,a` |
| boundary `K∞` at `u0=1+a,m=1−a` | `K0 + 2K1/(1−a)` |
| report extremizer | `α=1, β0=11/10, κ=1/10, δ²=11/90, gramCB=77/60` |
| exact identity | `δ² = α β κ` on scalar block |
| dyadic product bound | `2Keff < n0 2^m`, `Keff=K0+2rK1+2rK0K1/n0` |
| benchmark certified `varpi` | `≥ 0.025754472 > 0.0257` (rational exp bound) |
| Cor. 102 / repaired ratio | `625/256` |

## 4. Credits and reproducibility

Internal mathematical inputs (read-only): report (sharp block closure,
`C_B^*`, `/4` optimizer, certified table), report/167 (general-block
`δ²≤αβκ` and sandwich), report/177 (exact-product optimizers, tower
summability), report (referee verification/errata), report (public Lean
rational Gram core and old `/16` optimizer), report/360 (report ledger and
scope audits), and public baseline `YM/report/SDPIGram.lean`,
`YM/report/SDPIGramUpgrades.lean`, `YM/W37_377/Core.lean`. No external code
or unlicensed material was copied; external survey scope (report) remains
background only and supplies no 4D Wilson input.

**Reproduce:** from this directory run `python3 sdpi_cert.py` (expect
`SUMMARY PASS=70 FAIL=0`); compile the three Lean files against a local
copy of the public baseline oleans with Lean 4.37.0-rc2 and run
`AxiomAudit.lean` (expect 17 standard-axiom entries and zero `sorry`).
Public repository untouched; submission goes through
`submit_public.py --wave report --slot report` only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
