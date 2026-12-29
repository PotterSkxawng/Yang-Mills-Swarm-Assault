# Finite spin-network sign, finite-group threshold, and 2D strip-decimation core: kernel-checked Lean 4 package and exact certificate

## Integrator card

- **Exact claims and labels.**
  1. **C10-L4 finite spin-network sign core** (`PROVED`, kernel-checked finite/rational exact): a pure-`Init` Lean 4 module proves (i) seam `S_8` amplitude `s8Amp d_j d_k = min(d_j,d_k)/(d_j^4 d_k^4)` is strictly positive for positive spin dimensions and equals `1/128, 1/648, 1/2187, 1/2048, 1/5000` on the five seed pairs; (ii) the exact Racah `6j` value `{1/2 1/2 0; 1/2 1/2 0}` has `S=-2`, `D2=1/16`, `S^2 D2=1/4`, `S<0`, hence `6j=-1/2` (completing the seed's `-1/3`, `+1/6`, `-3/70`, the first two already kernel-checked in the report formalization); (iii) the 4-fundamental link tensor equals `(1/3)Q1+(1/3)Q2-(1/6)Q3-(1/6)Q4` pointwise on all 256 tuples and the coefficient vector `(+1/3,+1/3,-1/6,-1/6)` is unique; (iv) the area-18 Möbius finite arithmetic: `V=22,E=40,F=18`, `chi=0`, `2^18=262144`, amplitude `-1/262144<0`, `4*32=128` negative supports, `572+4=576` edge-manifold audit, cap amplitude `+1/65536=2^{-16}`, six pair-XOR amplitudes `1/262144,1/4194304,1/65536,1/16777216,1/16777216,1/1024` all positive powers of two, `c_18=41081/16384>0`, `Q_0` area-18 value `23662656`, aggregate lowering `4608=128*2*18`.
  2. **C10-L4 finite lattice-embeddable Möbius certificate** (`PROVED` finite exact; `COUNTEREXAMPLE` to boundary-`B0` class positivity): an independent pure-stdlib exact certificate checks the four area-18 support orbits (`F=18,V=22,E=40,chi=0`, boundary exactly `B0` with 8 edges, link-degree profile `1:8,2:32`, connected, non-orientable, flat-disk overlap 2), their exact all-fundamental amplitudes `-1/262144=-2^{V-E}`, four closed caps `+1/65536`, and all six closed pair XORs positive (`1/262144` to `1/1024`). Two independent exact evaluators are used: an oriented Weingarten pairing DSU for all supports, and a variable-elimination `P_2/P_4` tensor contraction cross-check on small closed supports in the default run plus the 18-face Möbius supports under `--ve-all` (`logs/ve_crosscheck.log` records 1766 and 1853 at `-1/262144`; the remaining two were reached only as far as host-load time allowed in that log). Closed-support lattice positivity and all-area edge-manifold sign theorem remain `OPEN`.
  3. **C10-L5 finite-group thresholds and boundary counterexample** (`PROVED` finite exact; `COUNTEREXAMPLE` in the finite single-site model class): kernel-checked S3 vertex table (`C=4/3`, `c*=3/4`, `Sigma w^2=9/8>1`, normalized square `8/9<1`), Z3 cyclotomic norm table (max score `16`, six maximizers, `C^2=16/9`), Z4 squared-bound certificate for all 16 sign patterns (`2 sqrt(n1)+sqrt(n2)<=3/2`, attainner `(1,1,1,-1)`), Q8 one-hot weight `C=1` with `Sigma w^2=1`, and the rational core of the one-hot boundary counterexample (`eta=919/10000`, `1-eta=9081/10000>0`, `(68/25) eta<1/4`, `4*(27182/10000)*(eta+eta^3/3)>1`). Actual-Wilson `(UCA*)`/weighted `(CF)_SN` remain `OPEN`.
  4. **C10-L6 all-`n` strip-decimation nonclosure sign theorem** (`PROVED` algebraic, kernel-checked): for every `n>=2`, both leading mismatch coefficients `stripRes1 n = (((2/3)^(n-1)-1)/2^(2n-1))` and `stripRes3 n = (((1/3)^n-1/3)/2^(3n-2))` are strictly negative; the ten seed values for `n=2..6` are re-proved. This proves in Lean the general sign theorem that the inherited earlier report header claimed but that file only tabulated for `n=2..6`.
  5. **C10-L2/L7 supporting exact arithmetic** (`PROVED` exact finite arithmetic): `Z_1=(e^b-I_0(b))/b = 1+b/4+b^2/6+5b^3/192+b^4/120+11b^5/11520+...` re-derived from Bessel definitions in exact `Fraction` series; bent residual `6*(1/2)^10=3/512=1024*(3/524288)`; Wilson `beta^8` mismatch `19/884736`, ratio `8/27`; literal `(UCA)` rational certificate `1592/625>2/137`.
  6. **Inherited-artifact audit** (`PROVED` source/axiom audit): line-locked verdicts on the unfinished earlier report partial package and on the stale earlier report check-suite note; see §4.
- **Scope.** Finite rational, integer, finite-table, finite-group single-site model-class, and finite-support spin-network calculations only. Nothing here proves an actual 4D SU(2) Wilson theorem. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, closed-support lattice-embeddable positivity/negativity, the mass gap, and Clay remain `OPEN`.
- **Constants.** `1/128, 1/648, 1/2187, 1/2048, 1/5000` (S8); `-1/2` (`6j` S=-2, D2=1/16), `-1/3, +1/6, -3/70`; `+1/3,+1/3,-1/6,-1/6`; `V=22,E=40,F=18,chi=0`; `2^18=262144`; `-1/262144`; `4*32=128`; `572+4=576`; `+1/65536=2^{-16}`; pair XORs `1/262144,1/4194304,1/65536,1/16777216,1/16777216,1/1024` (`2^{-18},2^{-22},2^{-16},2^{-24},2^{-24},2^{-10}`); `c_18=41081/16384`; `Q_0` area-18 `=23662656`; lowering `4608=128*2*18`; `4/3`, `c*=3/4`, `9/8`, `8/9` (S3); Z3 score `16` (`C^2=16/9`); Z4 `3/2`; Q8 `eta=919/10000`, `9081/10000`, `(68/25)*eta<1/4`, `4*(27182/10000)*(eta+eta^3/3)>1`; strip values `-1/24,-5/288,-19/3456,-65/41472,-211/497664` and `-1/72,-1/432,-13/41472,-5/124416,-121/23887872`; `3/512`, `1024*3/524288`, `19/884736`, `8/27`, `1592/625`, `2/137`; `1+b/4+b^2/6+5b^3/192+b^4/120+11b^5/11520`.
- **Files.** `lean/C10Core.lean` (Init-only Lean core, 46 theorems / 40 definitions), `lean/AxiomAudit.lean` (46 `#print axioms` lines), `gen_axiom_audit.py`, `cert.py` (independent exact certificate, `PASS=116 FAIL=0`), `audit.py` (source/axiom/log/statement/scope audit, `PASS=32 FAIL=0`), `logs/c10core_compile.log` (empty), `logs/axiom_audit.log`, `logs/cert.log`, `logs/ve_crosscheck.log` (partial `--ve-all` second-method log), `logs/audit.log`, `REPORT.md`.
- **One-line public summary.** A kernel-checked pure-`Init` Lean 4 core and independent exact certificate for the campaign's finite spin-network sign ledger (seam `S_8`, exact `6j=-1/2`, unique pairing-basis coefficients, area-18 Möbius amplitude `-1/262144` and closed positive caps/pair XORs), finite-group thresholds and the Q8 one-hot boundary counterexample, and the all-`n` 2D strip-decimation residual sign theorem, with full axiom/sorry/statement-fidelity audit.
- **Opening exploited.** The unfinished earlier report formalization package (`lean/C10Core.lean` 431 lines, `cert.log PASS=125 FAIL=0`, but no `REPORT.md` and no axiom-audit artifact, and header line 44 claiming an "exact sign theorem for the general leading coefficients" while proving only `n=2..6` tables); the earlier report (50 theorems: Q8 `phi`, wrapping 17/32, envelope algebra) and earlier report (34 theorems: `beta^8` mismatch, Racah `-1/3,+1/6,-3/70`, spin-projector form) formalization templates; the finite sign ledger of earlier report/earlier report (area-18 Möbius negative supports, caps `+1/65536`, six pair XORs, `576=572+4`, `c_18=41081/16384`); earlier report/earlier report/earlier report finite-group tables and one-hot boundary counterexample; earlier report all-`n` strip formulas; earlier report/earlier report exact 2D torus series and fundamental contraction.
- **Ledger item moved.** Primary: **C10-L4** (finite spin-network sign/positivity core: seam `S_8`, exact `6j=-1/2`, pairing-basis coefficient uniqueness, area-18 Möbius finite arithmetic, and independent exact support certificate) moves from `OPEN` to finite-model-class `PROVED`/`COUNTEREXAMPLE` with all actual-Wilson/closed-support items still `OPEN`. Secondary: **C10-L5** (S3/Z3/Z4 tables, Q8 one-hot boundary rational core; stale earlier report check note corrected), **C10-L6** (all-`n` strip residual sign theorem repairs earlier report statement gap), **C10-L2/L7** supporting exact 2D torus/bent-residual checks.

---

## 1. What is new relative to the seeds

The seeds already contained `PROVED` analytic statements and several kernel-checked arithmetic cores: earlier report formalized `beta^8` terminal mismatch constants, the spin-projector form of the 4-fundamental link tensor, Racah `6j` values `-1/3`, `+1/6`, `-3/70`, and fusion rank; earlier report formalized Q8 `phi` character-norm `3/2`, weighted contraction `3/4`, the differential wrapping lemma `17` vs `32` with rational `n_0^crit` cores, and the finite-sum terminal envelope algebra; earlier report (partial, unaudited) formalized Q8 operator-norm tables `7/4, 7/8, 4/7`, mean-zero `3/2`, a tightened `eps=1/11` Q8 rational core, the rank-aware `(CB1)` quadratic, and strip residual tables `n=2..6`.

This package adds a new kernel-checked module, without importing or editing seed Lean files, and targets the parts that were either unformalized or overstated:

1. **Finite spin-network sign ledger (C10-L4).** None of the earlier Lean cores kernel-checked the seam `S_8` values, the third seed negative `6j` value `{1/2 1/2 0; 1/2 1/2 0}=-1/2`, or uniqueness of the pairing-basis coefficients `(+1/3,+1/3,-1/6,-1/6)`; the area-18 Möbius topology/amplitude/cap/pair-XOR arithmetic also had no Lean formalization. The new module proves the exact arithmetic core and our independent certificate re-evaluates the actual support amplitudes from the plaquette definitions.
2. **C10-L5 boundary core.** earlier report formalized a different Q8 tightened counterexample (`a=1, eps=1/11`, using `phi`) but not the earlier report S3/Z3/Z4 sharp constants or the exact one-hot Q8 counterexample to `Sigma w^2<=1` at `eta=919/10000`. All are now kernel-checked/rational-certified, and the earlier report check-suite status is resolved by rerun.
3. **C10-L6 statement repair.** earlier report's header promised a general leading-coefficient sign theorem, but its file proves only `stripRes1_table_neg` / `stripRes3_table_neg` for `n=2..6` (lines 404-429), with no theorem quantifying over all `n`. Our module proves `strip_res1_neg` and `strip_res3_neg` for every `n>=2`, closing that fidelity gap and implicitly superseding those tables.

## 2. Lean 4 kernel-checked core (`lean/C10Core.lean`)

### 2.1 Hygiene and axiom audit

- Imports are exactly `["Init"]`; no `sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, or `Mathlib`.
- Compiled with pinned `leanprover/lean4:v4.37.0-rc2` (`lean -o lean/C10Core.olean lean/C10Core.lean`); compile log is empty (`logs/c10core_compile.log`).
- `lean/AxiomAudit.lean` runs `#print axioms YM.earlier report.<name>` for all 46 theorems. Results (`logs/axiom_audit.log`): 38 depend on exactly `[propext, Classical.choice, Quot.sound]`; 3 depend on the subset `[propext, Classical.choice]`; 5 depend on no axioms (`mobius_negative_count`, `edge_manifold_audit`, `s3_vertex_max`, `s3_vertex_count`, `z4_attainer`). No `sorryAx`, no custom axiom, no nonstandard axiom.

### 2.2 C10-L4: seam `S_8` (`s8Amp`, `s8Amp_pos`, `s8_values`)

`def s8Amp (dj dk : Rat) := (if dj <= dk then dj else dk) / (dj^4 * dk^4)`. `s8Amp_pos` proves positivity for `dj,dk>0` from `Rat.pow_pos`, `Rat.mul_pos`, `rat_div_pos`. `s8_values` proves the five seed evaluations:
`S_8(1/2,1/2)=1/128`, `S_8(1,1/2)=1/648`, `S_8(1,1)=1/2187`, `S_8(3/2,1/2)=1/2048`, `S_8(2,1/2)=1/5000` (dimensions `d_j=2,3,3,4,5`).

### 2.3 C10-L4: exact Racah `6j` (`sixj_half_half_0_neg`)

The Racah definitions `fact`, `triOk`, `deltaSq`, `sgnRat`, `racahTerm`, `sumRacah`, `racahSum`, `sixjD2` follow earlier report (credited). The new theorem proves for doubled spins `(1,1,0,1,1,0)`:
`racahSum 1 1 0 1 1 0 = -2`, `sixjD2 1 1 0 1 1 0 = 1/16`, `(racahSum)^2 * sixjD2 = 1/4`, `racahSum < 0`. Since `6j = S sqrt(D2)` and `sqrt(1/16)=1/4`, this is exactly `{1/2 1/2 0; 1/2 1/2 0}=-1/2`; the square-root reading is checked in `cert.py`.

### 2.4 C10-L4: pairing-basis coefficients and uniqueness (`link_tensor_pairing_form`, `link_tensor_pairing_coeffs_unique`)

Over `Bool^8` in `Rat`, `T4Q = 2Q1+2Q2-Q3-Q4 = 6 T4` with `Q1=delta delta delta delta`, `Q2=eps eps eps eps`, `Q3=eps eps delta delta`, `Q4=delta delta eps eps`. `link_tensor_pairing_form` proves `T4Q/6 = (1/3)Q1+(1/3)Q2-(1/6)Q3-(1/6)Q4` for all 256 tuples. `link_tensor_pairing_coeffs_unique` proves: if any `c1..c4 : Rat` satisfy `T4Q/6 = c1 Q1 + c2 Q2 + c3 Q3 + c4 Q4` for all tuples, then `c1=1/3, c2=1/3, c3=-1/6, c4=-1/6`. The proof evaluates the identity at the four unimodular tuples `(00000000)`, `(00101000)`, `(00111001)`, `(00110110)` (evaluation determinant `±1`, verified in `cert.py`) and solves the four linear equations. This upgrades the seed's pointwise projector identity to a basis-coefficient uniqueness statement.

### 2.5 C10-L4: area-18 Möbius finite arithmetic

Kernel-checked identities: `22-40+18=0` (`mobius_euler`); `40-22=18` (`mobius_link_surplus`); `2^18=262144` (`mobius_amp_pow2`); `1/262144=1/2^18` and `-1/262144<0` (`mobius_amp_eq`, `mobius_amp_neg`); `4*32=128` (`mobius_negative_count`); `572+4=576` (`edge_manifold_audit`); `2^16=65536` and `0<1/65536` (`cap_amp_pow2`, `cap_amp_pos`); the six pair-XOR values are positive and equal `1/2^18,1/2^22,1/2^16,1/2^24,1/2^24,1/2^10` (`pair_xor_amps_pos`, `pair_xor_amps_pow2`); `c_18=41081/16384>0`; `2*18*2^18*c_18 = 23662656` (`q0_area18_value`); `23667264-23662656=4608=128*2*18` (`aggregate_lowering`). The existence/topology of the supports and the actual spin-network integrals are not encoded in Lean; they are certified exactly in `cert.py` (§3).

### 2.6 C10-L5: S3, Z3, Z4, Q8 one-hot rational core

- **S3.** `s3_vertex_max` proves the maximum of the 8-vertex nontrivial character numerator table over class weight-6 is `8`, i.e. `C=8/6=4/3`; `s3_threshold_identities` proves `(4/3)(3/4)=1`, `2(3/4)^2=9/8>1`; `s3_normalized_sq` proves `(4/3)^2/2=8/9<1`.
- **Z3.** `z3Score` encodes `9 * (sum_{k!=0}|hat f(k)|)^2 = 4(a^2-ab+b^2)` with `a=s0-s1`, `b=s2-s1`; `z3_max_score` proves max `16` and `z3_max_count` proves six maximizers; `z3_max_sq_value` gives `16/9=(4/3)^2`; `z3_threshold_sumsq` gives `9/8>1`.
- **Z4.** `z4_all_ok` checks all 16 sign patterns satisfy `R:=36+4A-B>=0` and `576A<=R^2` where `A=(s0-s2)^2+(s3-s1)^2`, `B=(s0-s1+s2-s3)^2`; this is exactly the squared-twice certificate for `2 sqrt(n1)+sqrt(n2)<=3/2` with `n1=A/16,n2=B/16`. `z4_attainer` checks `A=B=4` at `(1,1,1,-1)`, attaining `3/2`.
- **Q8 one-hot.** `q8_onehot_dual_max` proves the dual vertex maximum with weights `[1,0,0,0]` over Q8's 16 class-sign vertices is numerator `8` over order `8`, so `C=1`; `q8_onehot_sumw2` gives `1^2=1`. `etaOneHot=919/10000`, `atanhLb=eta+eta^3/3`: `q8_onehot_f_pos` proves `1-eta=9081/10000>0`; `q8_onehot_kp` proves `(68/25) eta<1/4`; `q8_onehot_atanh_margin` proves `4*(27182/10000)*atanhLb>1`; `q8_onehot_budget_contradiction` derives `2 atanhLb > 1/(2*(27182/10000))`. The final analytic inequalities `e<68/25`, `e>27182/10000`, `atanh(eta)>eta+eta^3/3` are certified from definitions in `cert.py` and stated in §4; Lean `Init` has no exp/log, so it formalizes the exact rational/series surrogate (same scope convention as earlier report/earlier report).

### 2.7 C10-L6: all-`n` strip residual sign theorem

`stripRes1 n = (((2/3)^(n-1)-1)/2^(2n-1))`; `stripRes3 n = (((1/3)^n-1/3)/2^(3n-2))`.
`rat_pow_lt_one` proves `0<=x<1` implies `x^n<1` for positive `n`. `strip_res1_neg` proves for all `n>=2`: `(2/3)^(n-1)<1`, denominator positive, numerator negative, hence `stripRes1 n<0` via `Rat.div_lt_iff`. `strip_res3_neg` decomposes `(1/3)^n=(1/3)^(n-1)*(1/3)`, shows it is `<1/3`, and concludes `stripRes3 n<0`. `strip_res1_table` and `strip_res3_table` re-prove the ten seed values `n=2..6` exactly.

### 2.8 Supporting identity

`bent_residual_identity`: `6*(1/2)^10=3/512` and `1024*(3/524288)=3/512`.

## 3. Independent exact certificate (`cert.py`)

`cert.py` is pure Python 3 stdlib (`fractions`, `itertools`, `collections`, `functools`, `math`), deterministic, reads no files, and exits nonzero on any failure. Current log: **`SUMMARY: PASS=116 FAIL=0`** (`logs/cert.log`).

- **Section A (rational e enclosures):** Taylor partial sums `e_lb=sum_{k<=10}1/k! > 27182/10000` and `e_ub=e_lb+1/(10!*10) < 272/100=68/25`, plus `e>27/10`. The tail bound for `e_ub` is the standard geometric domination `sum_{k>n}1/k! < 1/(n! n)`.
- **Section B1-B2:** `S_8` values/positivity; fresh Racah implementation reproduces `S=-2,D2=1/16,S^2D2=1/4,S<0` for `{1/2 1/2 0;1/2 1/2 0}` and the five seed `6j` values `-1/3,-1/3,+1/6,+1/6,-3/70`.
- **Section B3:** exhaustive 256-tuple pairing-form check; Gram matrix `[[16,4,8,8],[4,16,8,8],[8,8,16,4],[8,8,4,16]]`, determinant `20736`, `T4n dot basis = [24,24,12,12]`, unique solution `(1/3,1/3,-1/6,-1/6)`, evaluation matrix determinant `±1` at the four tuple witnesses.
- **Section B4 (area-18 Möbius certificate):** the four representative support ID lists (from the internal area-18 orbit table; 18 plaquettes each) are decoded from the `Z^4` plaquette encoding (`pid & 7` pair index, 6-bit coordinates offset 20) into oriented link loops. `info` verifies for each: `bd_edges=8`, boundary set exactly `B0`, link degree profile `{1:8, 2:32}`, `V=22,E=40,F=18,chi=0`, no non-manifold link, connected, non-orientable, flat-disk overlap 2. The amplitude is computed from definitions by an oriented Weingarten pairing DSU evaluator (four independent plaquette loops plus `B0`), giving exactly `-1/262144` for all four. The flat-disk cap XOR has 18 faces, no boundary, amplitude `+1/65536`; the four Möbius pair XORs are six closed supports with sizes/amplitudes `(20,1/262144)`, `(24,1/4194304)`, `(18,1/65536)`, `(26,1/16777216)`, `(26,1/16777216)`, `(12,1/1024)`, all positive. The variable-elimination evaluator (`P_2/P_4` link tensors, fresh implementation, min-fill elimination) is cross-checked on `pair 2102^2103 = 1/1024` and `cap 2102^FLAT = 1/65536` in the default run; under `--ve-all` it independently evaluates 18-face Möbius supports 1766 and 1853 to `-1/262144` (`logs/ve_crosscheck.log`; under the heavy concurrent host load the run completed those two before the remaining two; the default DSU already certifies all four).
- **Section C (finite-group thresholds):** fresh S3 table (`C=4/3`, thresholds, `9/8`, `8/9`); Z3 enumeration; Z4 16-pattern squared-bound check with 4 distinct `(A,B)` pairs; Q8 quaternion multiplication table on 8 elements (associativity over all 512 triples, identity, inverses, nonabelian), character orthogonality, one-hot `C=1`, unweighted `C=7/4`, and the rational one-hot boundary counterexample checks including `4*(27182/10000)*(eta+eta^3/3)>1`.
- **Section D (strip):** exact seed tables `n=2..6`; negativity for all `n=2..200`; decomposition checks for `n=2..50`.
- **Section E (2D/L7):** exact Bessel/exp power series through degree 8 gives `Z_1` coefficients `[1,1/4,1/6,5/192,1/120,11/11520]`; bent residual, `beta^8` mismatch/ratio, literal `(UCA)` rational certificate.
- **Section F (corruption controls):** corrupted `S8`, `6j` sign, pairing coefficient, strip sign, cap sign, `eta`, Z4 pair, and Q8 weight all rejected by the corresponding check.

## 4. Audit of inherited artifacts, axioms, and statement fidelity

### 4.1 Line-locked inherited source verdicts

| Artifact | Observed at audit | Verdict / action |
|---|---|---|
| earlier report Lean core | 34 theorems; Racah `-1/3,+1/6,-3/70`; spin-projector form; `beta^8` mismatch | Sound template; does not contain seam `S_8`, `6j=-1/2`, pairing-coefficient uniqueness, or Möbius arithmetic. No conflict. |
| earlier report Lean core | 50 theorems; Q8 `phi=3/2`, weighted `3/4`, wrapping 17/32, envelope algebra | Sound template; does not contain Q8 operator-norm `7/4`, S3/Z3/Z4 tables, or one-hot `eta=919/10000` core. No conflict. |
| earlier report partial package | `lean/C10Core.lean` 431 lines, 55 theorems; `cert.log` `PASS=125 FAIL=0`; olean present; **no `REPORT.md`**, **no `AxiomAudit.lean`/`logs/axiom_audit.log`**, no `logs/audit.log` | Unfinished/unaudited in report; not accepted into the report seed ledger. Source audit: header line 44 claims an "exact sign theorem for the general leading coefficients" but file only proves `strip_res1_table_neg` / `strip_res3_table_neg` for `n=2..6` (lines 404-429); no theorem names `strip_res1_neg`/`strip_res3_neg` or quantifies over all `n`. Our report module supersedes this gap by proving the all-`n` theorem. Its other declarations are consistent with our certificate and are not relied on for new claims here. |
| earlier report check suite | `checks.err` is 0 bytes; `python3 the working archive/earlier report/code/checks.py` rerun gives `SUMMARY: PASS=107 FAIL=0` (exit 0); `checks.log` already contains `PASS=107 FAIL=0` | **Corrigendum to seed dossier/live-ledger note:** the report dossier line 16 "pending earlier report check-suite repair: checks.err Z3 assertion failure; PASS=__" is stale. earlier report's check suite currently passes all 107 checks with an empty error log; no repair is needed. Its finite-group constants (`7/4`, `7/8`, `4/7`, S3 `4/3`, Z3 `4/3`, Z4 `3/2`, one-hot Q8 `C=1`, `eta=919/10000`) are independently reproduced in our `cert.py`. |
| earlier report negative supports | Four orbits, 128 supports, `V=22,E=40,F=18,chi=0`, amplitude `-1/262144`, caps/pairs as stated | Independently reproduced from definitions by our DSU evaluator and (all four) by variable elimination; no mismatch. |

### 4.2 Statement-fidelity table

| Claim | Formalized/certified content | Fidelity / residual gap |
|---|---|---|
| Seam `S_8` positivity/values | Lean `s8Amp_pos`, `s8_values`; cert exact values | Fully rational; no spin-network construction in Lean, finite formula matches seed. |
| Exact `6j=-1/2` | Lean Racah `S=-2,D2=1/16,S^2D2=1/4,S<0`; cert square-root reading | `sqrt` not in Lean `Init`; implication `6j=S sqrt(D2)=-1/2` verified in `cert.py`/report. |
| Pairing coefficients `(1/3,1/3,-1/6,-1/6)` | Lean pointwise identity on all 256 tuples + uniqueness via four unimodular tuples; cert Gram matrix/det | Fully rational; exact. |
| Area-18 Möbius arithmetic | Lean numeric identities; cert actual supports/topology/amplitudes | Support existence and spin-network integral are Python-certified from definitions, not Lean-encoded; label `PROVED` finite exact computation / `COUNTEREXAMPLE` in boundary class only. Closed-support positivity stays `OPEN`. |
| S3/Z3/Z4 tables | Lean finite integer tables + squared-bound certificate; cert full enumerations | Z3 cyclotomic norm and Z4 squared criterion are exact algebraic reductions; no real `sqrt` in Lean. |
| Q8 one-hot boundary counterexample | Lean rational surrogate `eta`, `(68/25)eta<1/4`, `4*(27182/10000)*atanhLb>1`; cert e-Taylor bounds | Final `exp/log/atanh` inequalities are certified in `cert.py`/report, not in Lean `Init`; scope finite single-site Q8 model class. |
| All-`n` strip residual negativity | Lean `strip_res1_neg`, `strip_res3_neg` for all `n>=2`; cert tables/samples | Fully algebraic; leading-coefficient derivation from strip decimation is quoted from earlier report and not re-derived in Lean; our theorem repairs earlier report's overclaim. |
| 2D torus `Z_1` series, bent residual, `beta^8` constants | `cert.py` exact `Fraction` series/identities; Lean bent residual identity | Exact finite arithmetic/computation; no continuum/4D claim. |
| Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, closed-support positivity, mass gap | Not claimed | `OPEN`; no theorem in this package refers to the actual Wilson measure. |

## 5. Reproduction

From the campaign workspace (pure `Init`, pinned toolchain `leanprover/lean4:v4.37.0-rc2`):

```sh
# Lean build and axiom audit (from the package directory, relative paths)
LEAN=~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$LEAN -o lean/C10Core.olean lean/C10Core.lean > logs/c10core_compile.log 2>&1
python3 gen_axiom_audit.py
LEAN_PATH=lean $LEAN lean/AxiomAudit.lean > logs/axiom_audit.log
python3 cert.py > logs/cert.log
python3 cert.py --ve-all > logs/ve_crosscheck.log
python3 audit.py > logs/audit.log
```

`cert.py` reads no files; `audit.py` reads only files under this package plus the read-only inherited earlier report log/source for the line-locked verdict above. The `--ve-all` run is the slower second-method cross-check; the default `cert.py` log is `PASS=116 FAIL=0`, and `audit.py` is `PASS=32 FAIL=0` (`logs/audit.log`).

## 6. Final labels

- **Kernel-checked Lean 4 theorems (46) and independent exact certificate (`PASS=116 FAIL=0`):** `PROVED` finite/rational/exact.
- **Q8 one-hot boundary counterexample:** `COUNTEREXAMPLE` in the finite single-site model class (not actual 4D SU(2) Wilson).
- **Area-18 Möbius negative supports:** `PROVED` finite exact / `COUNTEREXAMPLE` to boundary-`B0` positivity in the connected lattice-embeddable `E_{c1}` graph class; closed-support lattice positivity/negativity and all-area edge-manifold sign theorem: `OPEN`.
- **Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign, mass gap, Clay:** `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
