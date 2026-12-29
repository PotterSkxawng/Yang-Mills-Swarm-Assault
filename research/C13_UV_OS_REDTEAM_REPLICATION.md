# Independent replication and scope referee for the UV-OS transfer, constructive continuum, and Balaban/Smith locks campaign

## Integrator card

- **Role:** Adversarial/Red-Team 2 (X2), independent clean-room replication and scope referee.
- **Claims and labels:**
  - **Replicated within stated scope (`PROVED` band-class algebra / `PROVED-CONDITIONAL` chain):** sharp band comparison criterion (replace Smith's two comparison conditions by the single sharp condition `D' gamma^2 <= (1+beta_B)^2 - 1`), critical exponent `nu > 2` power-sum bound, sharp window threshold `n_0 = ceil(8E/A_L)`, exact `E_pm` extensive no-go, model-separator counterexamples, conditional existence/UV-OS chain with exact premise frontiers, 36-node acyclic consumer DAG, exact rational table for Smith Lemma 10.75, sharpened dyadic constant `C_new = 426149/6250`, `R2(1/1000)` erratum, and the Lean rational core (recompiled from source, exit 0, standard axioms only).
  - **Errata and scope corrections (`ERRATUM` / counterexample):** literal Theorem B needs the standing smallness hypothesis `4E gamma^2 <= 1` (counterexample without it); the all-pairs terminal-`h` comparison is false from the band alone and valid only at the terminal time or under step-invariance; Theorem C equality at `m = n_0` holds only when `8E/A_L` is an integer; Theorem A prose swaps a ratio/first-second label; the sharpened-constant report has two decimal typos; the two-point `(0.1)` obstruction report has a wrong ratio/defect factor; one consumer check is duplicated. None changes the surviving theorem or the scope verdict.
  - **Scope (`OPEN`):** actual 4D SU(2) Wilson existence, mass gap, Hypothesis 10.16 (`E`), `(I1)`, `(I2)`, the `E_+/E_-` continuum measure, the Remark 4.7 source reading, all-field/frame E1, sharp-time fields, contacts, and uniqueness are not discharged by any seed result. Clay Yang-Mills remains `OPEN`.
- **Constants:** `D' = 3A_L/2 + 2E`, `R1(beta) = (1+beta)^2 - 1`, `R2(beta) = 1 - (1+beta)^{-2}`, `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R2(1/1000)=2001/1002001`; `s_* = 2/137`, `C_* = 1708/25`, `C_* s_* = 3416/3425`; `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`; `0.0026311 < log(3425/3416) < 0.0026312`; `E_pm` endpoint interval `[-512, 512]` at `S=2, E_+=E_-=1`, ratio to `2/137` equals `35072`, displayed-endpoint factor `> 1.7e13`.
- **Files:** independent verifier `verify.py` (`verify.log`, 61 PASS / 0 FAIL); independent DAG verifier `verify_dag.py` (`verify_dag.log`, 57 PASS / 0 FAIL); independent source checks `source_checks.py` (`source_checks.log`, 19 PASS / 0 FAIL); Lean replay `run_lean.py` (`run_lean.log`, compile exit 0, 10 declarations standard axioms); seed rerun logs `rerun_synthesis_checks.log`, `rerun_synthesis_source_audit.log`, `rerun_trajectory_sharp_checks.log`, `rerun_step_invariance_checks.log`, `rerun_sharpened_constant_certify.log`, `rerun_band_criterion_checks.log`, `rerun_consumer_certificate.log`, `rerun_tex_anchors.log`, `rerun_rational_certificate.log`, `rerun_snapshot_audit.log`, `rerun_full_b4_checks.log`; slot errata note with exact archive locators.
- **One-line public summary:** Independent clean-room replay confirms the band-class sharp UV-transfer theorem, conditional existence chain, consumer DAG, exact constants, and Lean core, while recording exact hypothesis and wording errata; actual 4D Wilson existence and mass gap remain open.
- **Opening exploited:** the C18 UV-OS transfer synthesis (Theorems A-C, `E_pm` no-go, conditional existence chain), trajectory-sharp UV stability, the consumer-DAG certificate, the sharpened dyadic constant certificate, the formalization rational core/Lean audit, and the sharp band-criterion witness/refutation reports.
- **Ledger item moved:** C13-L1 (conditional UV-OS/existence chain replicated, unconditional status unchanged); C13-L2 (step-invariance conditional closure replicated; band-only all-pairs overclaim refuted; theorem hypotheses corrected); C13-L3 (constants, print locks, `E_pm` no-go replicated with errata); C13-L4 (`nu > 2`, `n_0`, trajectory thresholds replicated with corrected hypotheses); C13-L5/L7 scope verdict (no actual-Wilson or `E_+/E_-` continuum discharge).

## 1. Opening and method

The campaign's strongest seed results are exact rational/algebraic statements about an admitted band history, a conditional exact-shooting existence chain, a proof-dependency DAG, and a small Lean rational core. This lane is an independent replication and adversarial scope referee, not a new proof lane. It (i) reran every seed check suite from its own directory, redirecting stdout into this lane; (ii) wrote a new pure-stdlib verifier from scratch using `fractions.Fraction` and a fixed RNG seed, with no seed code reuse; (iii) independently parsed and rechecked the 36-node consumer DAG; (iv) independently re-read the cited Smith TeX/Lean/OCR locators; (v) recompiled the Lean rational core with the pinned Lean 4.37.0-rc2 binary; and (vi) audited every seed report for quantifier, hypothesis, uniformity, normalization, and scope errors.

## 2. Seed-suite replay totals

All seed suites were rerun untouched from their own slots; exact logs are in this lane.

| Seed component | Claimed | Independent rerun |
|---|---|---|
| C18 synthesis exact checks | 73 PASS / 0 FAIL | 73 PASS / 0 FAIL |
| C18 synthesis source/locator audit | 40 PASS / 0 FAIL | 40 PASS / 0 FAIL |
| Trajectory-sharp UV stability checks | 28 PASS / 0 FAIL | 28 PASS / 0 FAIL |
| Step-invariance closure checks | 188 PASS / 0 FAIL | 188 PASS / 0 FAIL |
| Sharp band-criterion red-team checks | 17 PASS / 0 FAIL | 17 PASS / 0 FAIL |
| Consumer-DAG certificate | 135 PASS / 0 FAIL | 135 PASS / 0 FAIL (one duplicate check noted below) |
| Smith TeX anchor audit | 47 PASS / 0 FAIL | 47 PASS / 0 FAIL from repository root |
| Formalization rational certificate | 314 checks PASS | 314 checks PASS |
| Smith snapshot static audit | 42 checks PASS | 42 checks PASS |
| Sharpened dyadic constant certificate | ALL PASS | ALL PASS |
| Full-B4 separator checks | 64 PASS / 0 FAIL | 64 PASS / 0 FAIL |
| Lean rational core | compile exit 0; 10 declarations standard axioms | compile exit 0; identical standard axioms, source SHA-256 matched |

Reproduction note: the TeX anchor audit resolves its paths relative to the repository root; launched from its own slot directory it reports 0 PASS / 55 FAIL on missing files. This is a working-directory caveat, not a mathematical failure. The snapshot audit confirms the deposited Lean snapshot is not self-contained (18 unresolved modules imported by 10 files); only the small rational core is compiled here, not the full snapshot.

## 3. Clean-room independent verifier

`verify.py` (pure stdlib, deterministic seed 253) passes 61 exact checks / 0 failures:

- **Band algebra and witnesses.** Exact `R1/R2` identities and thresholds; the `R2(1/1000)` erratum (`2001/1002001` vs inherited `2001000/1002001 > 1`); the valid report witness at `A=1, E=2, beta=3/10, gamma=1/3`; the exact terminal-`h` band witness `(31, 51/2, 29)` at `A=1, E=2, beta=1/10, gamma=1/5` (all band inequalities and admissibility hold, terminal conditions hold, but `g_1^2/g_0^2 = 62/51 > 121/100`, refuting the all-pairs band-only reading); both `(C1)/(C2)` necessity witnesses; and Theorem A sufficiency over 150 random exact rational band histories satisfying the criterion.
- **Theorem A sharpness.** The one-step witness correctly gives `g_1^2/g_0^2 = u_0/u_1 = 1 + D' gamma^2 > (1+beta)^2`; the seed prose ratio typo and label swap are recorded.
- **Theorem B.** Exact rational sum bounds for `nu = 4, 6, 8, 10` on an admissible lower-band history with `4E gamma^2 <= 1`; exact second-display bound; `C_6 = 4/A_L` so `kappa_* = 6` suffices algebraically. A literal counterexample without `4E gamma^2 <= 1`: `A=1, E=100, gamma=1/2`, constant history `u_j = 4`, `nu=6`, `N=30` gives sum `31/64 > 17/64 = RHS`. The intended theorem is true once the standing Smith smallness hypothesis is added.
- **Theorem C.** Exact sharp-window witness `u=(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)`, failures for `m=1..7`, equality at `m=8`, negative terminal increment `-3/2`. General `n_0 = ceil(8E/A_L)` test at noninteger `8E/A_L = 16/5` gives `n_0=4`, failure for `m<4`, and strict inequality at `m=4` (`6 > 29/5`), so "equality at `m=n_0`" requires integrality.
- **Step-invariance and last-window.** Increments in `[A_L/2, 3A_L/2]` imply all-window two-sided bounds and `u_k >= h + (A_L/2)(N-k)`; constant `b != A_L` eventually violates `|B_n - nA_L| <= E`; the last-window witness `A=E=1, b=(1^8,2,-1), h=20, gamma=1/4` has `u_9 - u_10 = -1` and violates the step-invariance interval.
- **`E_pm` no-go and model separators.** Exact defect interval `[-16(E_++E_-)S^4, +16(E_++E_-)S^4]`; `S=2` endpoints `±512`, ratio `35072` to `2/137`; a rational Taylor lower bound for `e^20` certifies the displayed endpoint factor `>1.7e13`; equal-Euclidean-norm exponent mismatch for `C_m(t,x)=exp(-m(|t|+|x|_1))`, full `B4` invariance, nonzero rotational Ward factor, coordinate clustering, massless-scalar E4 failure via `e^32 > 4*10*32^2*10^6`, and the anisotropic torus Gaussian difference `0.01124`.
- **Exact constants.** Full Smith Lemma 10.75 rational table and all printed differences; `D(v)` identity for all 24 permutations; independent alternating-series enclosure of `log(3425/3416)` at `N=80`; the sharpened certificate `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`, and trace improvement from `j >= 2`; independent exact rational series enclosure `-log(q_new) in (0.0046261, 0.0046262)`; corrected two-point density ratio.

`verify_dag.py` independently parses the declared node/edge lists and passes 57/57: 36 unique nodes, topological order 36/36, exact source frontiers for all 10 consumer conclusions, existence ancestry free of `I1/I2/E/Epm`/frame/toy/external nodes, `Epm` reaches only `F14`, external/toy nodes reach only comparison/independence notes, all open inputs labelled `OPEN`, all conditional conclusions labelled `PROVED-CONDITIONAL`, and no node claims an unconditional Wilson `PROVED`.

`source_checks.py` passes 19/19: `sec03.tex` SHA-256, standing smallness `4E gamma^2 <= 1` at line 609, `u_n >= gamma^{-2} >= 4E` at line 2514, literal B4 block without `beta_B`, `beta_B` range at 2673, `kappa_* > 6` at 2674, absence of `kappa_* >= 7` in TeX, gamma-before-beta order, Remark 4.7 reading/not-printed wording, Prop 4.30 and Lemma 10.75 anchors, `sec01` I1/I2 scope, CRE/LF2 OCR counts and quotes, 13 `0 <= beta_B` sites in 11 Lean files, absence of `beta_B <= 1/7`, the three positive `0 < beta_B` sites (`MGw_8:123`, `Main10_1:184`, `Main10_1:238`), and the 3 files with `7 <= kappa_s`.

## 4. Adversarial findings and exact errata

| # | Finding | Evidence and exact correction | Label / effect |
|---|---|---|---|
| E1 | **Theorem B missing standing hypothesis.** The statement says "for every band history" with only band + `u_j >= gamma^{-2}`. | The proof silently uses `u_n >= 4E`, which follows from Smith's standing smallness `4E gamma^2 <= 1` (Smith `sec03.tex:609`, used at `:2514`). Without it: `A=1, E=100, gamma=1/2, u_j=4`, `nu=6, N=30` gives sum `31/64 > 17/64 = g_n^6 + C_6 g_n^4` (and same vs second display). | `ERRATUM`: add `4E gamma^2 <= 1` (or `u_n >= 4E`) to Theorem B. Intended result remains `PROVED` under Smith's standing assumptions. |
| E2 | **All-pairs terminal-`h` criterion overclaimed from band alone.** The trajectory-sharp report states the condition `D'/h <= R1, rho/h <= R2` for all `0 <= m < n <= N`, with proof "put `u_n = h`". | `u_n = h` only at `n=N`. Witness `(u_0,u_1,u_2)=(31, 51/2, 29)` at `A=1,E=2,beta=1/10,gamma=1/5,h=29` satisfies all band/admissibility and terminal-`h` conditions yet fails at `(m,n)=(0,1)`. Valid at `n=N`, or for all `n <= N` under the step-invariance/increment bound `u_n >= h`; the consumer-DAG report already adjudicates this correctly. | `COUNTEREXAMPLE` to band-only all-pairs reading; `PROVED` at terminal `n=N`; `PROVED-CONDITIONAL` for all pairs under step-invariance. |
| E3 | **Theorem C equality clause.** "with equality at `m=n_0`". | Equality holds iff `8E/A_L` is an integer. Counterexample `A=1, E=2/5, n_0=4`: at `m=4`, `u=6 > 29/5 = h + A_L m/4`. Failures for `m<n_0` and sharp-threshold non-improvability are unchanged. | `ERRATUM` wording; sharpness conclusion unaffected. |
| E4 | **Theorem A prose ratio and label swap.** Line 29 writes `g_0^2/g_1^2 = u_1/u_0 = 1+D' gamma^2 > (1+beta)^2` and calls it the "first inequality"; (A2) lists `g_m <= (1+beta)g_n` first while the proof calls the `g_n` bound "first comparison". | Correct failing ratio is `g_1^2/g_0^2 = u_0/u_1 = 1+D' gamma^2`. The actual check script and proof use the correct inequality; labels/order need alignment. | `ERRATUM` textual only; theorem `PROVED`. |
| E5 | **Sharpened-constant decimal typos.** Report says `q_new approx 0.995397`; certificate script log says actual `-log q_new approx 0.004632`; docstring says `C_new = 68.18344`. | Exact `q_new = 426149/428125 = 0.9953845255`; exact `-log(q_new) = 0.00462616...`; exact `C_new = 68.18384`. The rational certificate itself is correct and unchanged. | `ERRATUM` numerical prose; exact result `PROVED`. |
| E6 | **Two-point `(0.1)` obstruction arithmetic.** Report says `Z_0/Z_1 = 2^N/2^{-N} = 4^N` and defect `2N log 2` for densities `(2^N,1)` and `(2^{-N},1)`; second pair `(2^N,1)` vs `(1,1)` ratio `2^N`. | Exact `Z_0/Z_1 = (2^N+1)/(2^{-N}+1) = 2^N`, defect `N log 2`; second pair ratio `(2^N+1)/2` (for `N=1`, `3/2`). Conclusion survives: `N log 2 >= log 2 > 2/3 > 2/137`, for every `N >= 1`. Lean theorem on `2^N >= 2` is unaffected. | `ERRATUM` report prose; scope obstruction `COUNTEREXAMPLE` survives. |
| E7 | **Duplicate consumer check.** Consumer certificate lines 158-159 test the same inequality `1 - q_new > 23/5000` twice, once under each label. | `135` total includes one duplicate; all checked inequalities remain true and the DAG/constant claims are unaffected. | Minor audit note; no claim change. |

## 5. Scope verdict by ledger item

- **C13-L1 (actual-Wilson UV-OS transfer and constructive continuum proof):** the conditional chain is internally consistent and replicated with exact frontiers. `OS_BASE` needs `{BAL, R47}`; `OPE` adds `I1`; `STRESS` adds `I2`; `GAP`/`E4_COORD` add `E`; `E1_SCALAR`, scalar Wightman, and scalar clustering need `{BAL, R47, E, I2}`; frame E1 adds the three open frame inputs; all-field Wightman adds `SHARP_TIME`; `F14` uses `Epm` only. No seed supplies `BAL`, `R47`, `I1`, `I2`, or `E` for actual Wilson. The unconditional actual-Wilson UV-OS theorem remains `OPEN`.
- **C13-L2 (step invariance / band constants):** the band-only sharp criterion `D' gamma^2 <= R1` and its witness arithmetic are `PROVED`; the step-invariance corollary `b_j = A_L`, increments in `[A_L/2, 3A_L/2]`, and all-window lower bound are `PROVED-CONDITIONAL` on the canonical unit-lattice identification in Smith's definitions. The exact band-only negative-increment witness and the terminal-`h` refutation `(31, 51/2, 29)` are `COUNTEREXAMPLE`s to the stronger band-only readings. The load-bearing step-invariance premise is not proved unconditionally here; source-level step invariance remains `OPEN`.
- **C13-L3 (B4/beta_B/E_pm/kappa/print locks):** exact rational locks, `R1/R2(1/7)=15/49,15/64`, the `R2(1/1000)` erratum, the `beta_B=0` obstruction, `kappa_* > 6` vs `kappa_* >= 7` mismatch, and the Lean `0 <= beta_B` / `0 < beta_B` audit are replicated (`PROVED` finite/formal statements); the `E_pm` extensive no-go is `PROVED` in the model class. Print locks and OCR/source locators are confirmed at the recorded text level; the page-image audit remains not done.
- **C13-L4 (critical exponent, `n_0`, trajectory thresholds):** the `nu > 2` power-sum theorem (with the missing `4E gamma^2 <= 1` hypothesis restored), the sharp `n_0 = ceil(8E/A_L)` witness (with the integrality qualifier), and the trajectory thresholds are replicated. The conditional closure of the last-`n_0` lower window under step-invariance is `PROVED-CONDITIONAL`. Actual-Wilson instantiation of `E` and the mass gap remains `OPEN`.
- **C13-L5/L7 (source/OCR verification and `E_+/E_-` UV stability/continuum measure):** source locators and OCR counts replicate; the `E_+/E_-` bound is only an extensive-density statement and cannot yield the finite-box defect seed (exact interval `±512` at `S=2`, ratio `35072`, factor `>1.7e13`). No seed constructs the `E_+/E_-` continuum measure or proves actual-Wilson `E_+/E_-` UV stability. Both items remain `OPEN` at actual-Wilson scope.

**Final label of this lane:** independent replication `PASS` within the above scope; four textual/hypothesis errata and one already-adjudicated band-only overclaim recorded; no unconditional 4D SU(2) Wilson existence, mass gap, or continuum-measure theorem is proved. Clay Yang-Mills remains `OPEN`.

## 6. Reproduction

```sh
python3 verify.py            # 61 PASS / 0 FAIL
python3 verify_dag.py        # 57 PASS / 0 FAIL
python3 source_checks.py     # 19 PASS / 0 FAIL
python3 run_lean.py          # Lean 4.37.0-rc2 core compile + axiom audit
```

Seed reruns and logs are listed in the integrator card. All code is pure Python 3 standard library except the pinned Lean replay. No external code was copied. Credits: T. Balaban, Comm. Math. Phys. 98/99/102/109/116/119/122 (OCR text extracts, cite-only); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), including the TeX/Lean deposit; the deposited Lean companion is audited statically and only its small rational core is compiled.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
