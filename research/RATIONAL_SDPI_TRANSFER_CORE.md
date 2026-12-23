# report - Rational SDPI/transfer core: Lean-proved margin-scale optimizer and tower-summability factor

**Slot:** report (B1 Breach-Direct, Opening 39: existence-side theorem package and Lean formalization) · **Wave:** report · **Snapshot:** 2026-12-23
**Labels:** `PROVED` = Lean kernel-checked here or exact rational identity re-derived here; `PROVED-CONDITIONAL` = holds on explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`; external facts not replayed are `CLAIMED`/`FACT` from the verified report survey.

---

## 0. Verdict

1. **No 4D pure SU(2) Wilson existence-plus-mass-gap theorem is proved or claimed here.** mass-gap route / mass-gap routeI inputs (`M1`-`M3`, diagonal `(H2)`, `(BL)`, `(X_avg)`, `E`) and the Clay problem remain `OPEN`.
2. **New rational SDPI/transfer Lean core delivered and kernel-checked (`PROVED`).** `lean/YM/report/RationalSDPITransfer.lean` (477 lines, 31 theorems, 6 defs, `import Init` only, no Mathlib) compiles with Lean 4.37.0-rc2 (exit 0). All **31/31** `#print axioms` entries are standard `[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, or `unsafe`.
3. **Key exact result formalized (`PROVED`):** the margin-scale optimizer algebra of report New Theorem 2 (consumer of `SDPI_GRAM_CLOSE` Prop. 3):
   - derivative-numerator identity `c/m^2 - 1/(u0+m) = -g(m)/((u0+m)m^2)` with `g(m) = m^2 - c(m+u0)`, `c = 8 u0 K1/n0`;
   - exact boundary threshold equivalence `g(1-a) >= 0 ↔ K1 <= K1* := n0 (1-a)^2 / (16(1+a))` (`n0>0`, `a>=0`);
   - boundary regime `K1 <= K1*` (`0<=a<1`): `g(m) >= 0` for all `m >= 1-a` (objective nonincreasing on `u>=2`; optimum `u=2`, `m=1-a`);
   - interior regime: at any positive root `r` of `g`, `g(m) = (m-r)(m+c u0/r)` with sign `-` below `r` and `+` above `r` (unique positive root; optimum `u=u0+r`);
   - exact rational bracket for `K1=1, n0=2, a=0`: `1207/250 < r < 4829/1000` (`g` signs exact), `K(1207/250)=8242/1207`;
   - **display erratum confirmed and fixed:** at boundary `K = K0 + 2K1 + 8K1/(1-a)`, so at `a=0` it is `K0 + 10 K1` (not `K0 + 6 K1`); threshold row gives `K = K0 + 5/4`.
4. **Dyadic tower geometric-sum core (`PROVED`):** exact `(1-q) * sum_{j<k} q^j = 1 - q^k`, bound `sum_{j<k} q^j <= 1/(1-q)` for `0<=q<1`, and `q=1/2` specializations `sum <= 2`, `sum = 2(1-2^{-k})`. This is the exact prefactor `1/(1-2^{-p})` of the report dyadic product bound.
5. **Independent kernel replay of the public rational SDPI upgrade** `YM/report/SDPIGramUpgrades.lean` (copied unmodified from `the public repository` into the slot) with its `YM/report/SDPIGram.lean` dependency: both compile, exit 0 (Upgrades: clean, no warnings; SDPIGram: 8 unused-variable warnings). **37/37** selected `#print axioms` entries are standard. This is in addition to report's SDPIGram replay.
6. **Exact rational checks: 39 PASS / 0 FAIL** (`verify_opt.py` → `logs/verify_opt.log`): optimizer algebra, all 11 rows of the report §3.2 table reproduced from the formulas (to published rounding), geometric sums, DAG acyclicity, fidelity JSON consistency.
7. **Audit protocol: PASS** (`audit_protocol.py` → `logs/audit.log`): negative-control self-tests; delivered files 0 banned tokens; manifest 3 files / 91,757 bytes verified; 68 axiom-log entries, 0 bad, 0 malformed. Informational campaign scan: 90 files, 26,260 lines, only 3 `sorry` tokens in 2 files (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`).
8. **Statement fidelity:** 11 sources × 8 WP0 items encoded in `statement_fidelity_wp0.json` and consistency-checked; **no source claims a 4D pure Yang-Mills existence+mass-gap proof**. Consumer DAG: 17 nodes, 19 edges, acyclic, no non-OPEN node claims an actual-Wilson closure.
9. **Public submission:** made via `the release process/submit_public.py --wave report --slot report` (report + Lean core; see §7). `the public repository` was not edited.

---

## 1. Formalized theorems (`PROVED`, Lean kernel)

File: `lean/YM/report/RationalSDPITransfer.lean` (public candidate `lean/YM/report/RationalSDPITransfer.lean`). Self-contained over core `Rat`; `import Init` only. Compile log `logs/kernel_w37d.log`; axiom log `logs/axioms_w37d.log` (31 entries, all standard).

**Definitions.** `u0 a = 1+a`; `cParam n0 u0 K1 = 8*u0*K1/n0`; `Kfun K0 K1 u0 m = K0 + 2*K1 + 4*(u0+m)*K1/m`; `gPoly c u0 m = m^2 - c*(m+u0)`; `K1star n0 a = n0*(1-a)^2/(16*(1+a))`.

**Margin-scale core.**
- `Kfun_const`: if `m ≠ 0`, `Kfun K0 K1 u0 m = K0 + 6*K1 + 4*K1*u0/m`.
- `Kfun_diff`: `Kfun ... m - Kfun ... r = 4*K1*u0*(1/m - 1/r)` (`m,r ≠ 0`).
- `derivative_identity`: `c/m^2 - 1/(u0+m) = - gPoly c u0 m / ((u0+m)*m^2)` (`m ≠ 0`, `u0+m ≠ 0`).
- `gPoly_boundary`: `gPoly (cParam ...) (u0 a) (1-a) = (1-a)^2 - 2*cParam ...`.
- `boundary_threshold_iff`: for `n0 > 0`, `a >= 0`, `0 <= gPoly (cParam n0 (u0 a) K1) (u0 a) (1-a) ↔ K1 <= K1star n0 a`.
- `gPoly_root_factor`: if `r ≠ 0` and `gPoly c u0 r = 0`, then `gPoly c u0 m = (m-r)*(m + c*u0/r)` for all `m`.
- `gPoly_second_factor_pos`: if `c,u0 >= 0`, `r > 0`, `g(r)=0`, then `0 <= c*u0/r`.
- `gPoly_sign_of_root`: under those hypotheses, `0<m<r -> g(m)<0` and `r<m -> g(m)>0`.
- `gPoly_nonneg_of_le_threshold`: for `0 <= a < 1`, `n0>0`, `K1>=0`, `K1 <= K1star n0 a`, and `m >= 1-a`: `0 <= gPoly (cParam n0 (u0 a) K1) (u0 a) m`.
- `interior_root_sandwich`: for `n0>0`, `a>=0`, `K1>=0`, `r>0`, `g(r)=0`: `g(m)<0` on `0<m<r` and `g(m)>0` on `m>r`.
- Calibrations: `K1star_a0_n2 : K1star 2 0 = 1/8`; `Kfun_boundary_a0 : Kfun K0 K1 1 1 = K0 + 10*K1`; `threshold_row_calibration : gPoly (cParam 2 1 (1/8)) 1 1 = 0 ∧ Kfun K0 (1/8) 1 1 = K0 + 5/4`; `interior_root_bracket : g(1207/250) < 0 ∧ 0 < g(4829/1000)`; `interior_root_bracket_K : Kfun 0 1 1 (1207/250) = 8242/1207`.

**Geometric-sum core.** `geomSum_succ`; `geomSum_mul : (1-q)*geomSum q k = 1 - q^k`; `geomSum_nonneg`; `geomSum_le_inv : 0<=q<1 -> geomSum q k <= 1/(1-q)`; `geomSum_half_le_two : geomSum (1/2) k <= 2`; `geomSum_half_identity : geomSum (1/2) k = 2*(1-(1/2)^k)`.

**Analytic bridge (`PROVED` on paper; not formalized in core Lean, which has no `Real.exp`/`Real.log`).** With `f(m) = -log(u0+m) - (2/n0)K(m) = log ϖ(m)` for `u = u0+m >= 2` (there `min(1/2,1/u)=1/u`), `f'(m) = (c/m^2) - 1/(u0+m) = -g(m)/((u0+m)m^2)` has the sign of `-g`. For `u < 2`, `min(1/2,1/u)=1/2` and `K(m)` strictly decreases in `m`, so `f` increases up to `m=1-a` when `a<1`. Hence:
- if `0<=a<1` and `K1<=K1*`: `f` increases to `m=1-a` then decreases (`g>=0` for `m>=1-a`), so global maximum at `u=2` (`m=1-a`), `K=K0+2K1+8K1/(1-a)`;
- if `K1>K1*` (or `a>=1`): `g(1-a)<0`, so the unique positive root `r>1-a` of `m^2=c(m+u0)` splits the sign (`g<0` below `r`, `g>0` above), and `f` strictly increases to `r` then decreases: global maximum at `u=u0+r`, with `K=K0+2K1+4K1(u0+r)/r`.
This is exactly the report optimizer with the load-bearing constants isolated: `c=8u0K1/n0`, `K1*=n0(1-a)^2/[16(1+a)]`, validity `n>=max(4,2K1)` (quoted from `SDPI_GRAM_CLOSE`; the validity threshold itself is not part of the algebraic core).

**Exact rational checks (`verify_opt.py`, 39 PASS / 0 FAIL).** Verifies derivative identity on rationals; threshold equivalence on 4 parameter sets; `K1*(2,0)=1/8`; boundary `K=K0+10K1` and `K=K0+5/4`; rational-root factor/sign sample; root bracket and `K` bracket `6.82<K(rhi)<K(rlo)<6.83`; nonnegativity grid for `K1<=K1*`; strict `g(1-a)<0` for `K1>K1*`; all 11 report §3.2 rows reproduced (`NUMERICAL` rounding check from exact formulas; boundary rows computed exactly); boundary formula consistency and `a=0` fix; geometric-sum identities for `q ∈ {1/2,1/4,1/8,3/4,9/10}` and `k<=20`; DAG and fidelity JSON consistency.

---

## 2. Independent kernel replay of public rational SDPI modules (`PROVED` finite)

In slot copies (unmodified from tracked sources; hashes in `logs/lean_manifest.json`):
- `lean/YM/report/SDPIGram.lean` (source `lean/YM/report/SDPIGram.lean`): compiled with `lean -o YM/report/SDPIGram.olean`, exit 0, 8 unused-variable warnings only. 15 selected axioms standard (`logs/axioms_sdpi.log`).
- `lean/YM/report/SDPIGramUpgrades.lean` (source `the public repository/lean/YM/report/SDPIGramUpgrades.lean`): compiled with `LEAN_PATH=. lean -o YM/report/SDPIGramUpgrades.olean`, exit 0, no output, no warnings. 22 selected upgrade axioms standard. Total in `logs/axioms_sdpi.log`: **37 entries, 0 bad, 0 malformed**.
- **Environment finding (`FACT`):** the local `lean/.lake` has no `build/` Mathlib artifacts (only `config` and `packages`), so Mathlib-dependent Lean files cannot be kernel-replayed on this machine without rebuilding/fetching a cache. Only Mathlib-free files (`Init`-only) were kernel-replayed here; all other local Lean results are static/axiom-log evidence, not fresh kernel replay.

This upgrades the verification status of the public SDPI/Gram upgrade module: before this slot only `SDPIGram.lean` had a logged single-file kernel replay; `SDPIGramUpgrades.lean` is now also kernel-replayed.

---

## 3. Statement fidelity vs WP0 checklist (`statement_fidelity_wp0.json`, checked)

WP0 items are the 8 items of `TARGET.md` §4. Scores are statement-fidelity assessments (`1` addressed/encoded in source scope as reported, `0` absent/not established), never proofs. Full matrix (11 sources × 8 items + credits + scope notes) is in `statement_fidelity_wp0.json`; `verify_opt.py` checks every row has 8 scores, a credit, and `claims_4d_pure_ym_gap=false` (PASS).

| Source | WP0 scores Q1..Q8 | Scope / credit |
|---|---|---|
| report `RationalSDPITransfer.lean` | `0 0 0 0 0 0 0 1` | conditional rational algebraic core only; kernel-proved; not a Clay statement |
| an external public claim Oct package (`yang-mills-group/YM` @ `319ecd5`, Apache-2.0) | `1 1 1 1 0 1 1 0` | existence for compact simple G per KITP 3rd/4th statements; no unique infinite-volume limit, no mass gap; KITP committee, Shoal #8/#11; `CLAIMED` |
| Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment` @ `3932084a`, no licence → cite only) | `1 1 1 1 0 1 1 0` | SU(2), subsequential, one observable, OS + asymptotic freedom, no gap; `CLAIMED`; no files copied |
| humanise PR #339 (CC-BY-4.0) | `0 1 0 0 0 0 0 0` | free-field control: `YangMills.JointExistence` follows from scalar generalized free field; public statement not YM-specific |
| Goldstein-Guevara qed3-mass-gap (Apache-2.0; papers CC-BY-4.0) | `0 0 0 1 1 1 1 1` | 3D abelian Higgs/scalar QED3, not 4D pure YM; subsequential continuum, reflection positivity, Hardy gap, non-free 4-point; Lean 396 files reported no sorry, standard axioms; uses `balaban-lean` (Apache-2.0); not replayed here |
| bharathsrivats/fisher-lorentz-formalization (Apache-2.0) | `0 0 0 0 0 0 0 0` | strong-coupling Wilson area law/exponential clustering, SU(N), d>=2, `4n|β_W|<1`; explicitly not Clay; template only |
| AIdevsmartdata ClayYM (Apache-2.0) | `1 1 1 1 1 1 1 0` | candidate statement with three guards + 32 mutation tests; definitions only, no proof |
| Cohen, One phase or many? (cite only) | `0 0 0 0 0 0 0 0` | report-level one-phase equivalences in an external public claim hierarchy; does not settle uniqueness/gap |
| Yi Yu Zenodo 25530047 (no licence → cite only) | `0 0 0 0 0 0 0 0` | fixed-spacing β=6 SU(3) plaquette rational certificates, two checkers; no continuum/gap/Lean |
| rStation #2/#4/#11 (no explicit licence → cite only) | `0 0 0 0 0 0 0 0` | AI-generated fixed-spacing strong-coupling LSI/purity constants; unrefereed; no 4D continuum proof |
| arhancanli WIP (no licence → cite only) | `0 0 0 0 0 0 0 0` | WIP conditional reduction; states mass gap NOT proved; internal AI referees only |

**Fidelity caveats (`QUOTE`/report-level from local audits, not re-proved here):** local `research/LEAN_FIDELITY_AUDIT.md` flags that the draft `CompactSimpleGroup` class does not enforce Lie simplicity/connectedness and leaves measurability of `wilsonAction` unproved, and `lean/YM/ChallengeV02/YMChallengeV02.lean` is a draft (has a third `sorry` at line 625 and an internal absolute path in its header, confirmed by our token scan). KITP's 4th statement notes the formal theorem was initially "a bit too weak" and release is "not an endorsement"; neither KITP nor Shoal claims uniqueness or mass gap. External source facts are integrated from the verified report survey (`the working archive`, 97 PASS / 0 FAIL) and treated as untrusted data.

---

## 4. Shoal-style verification protocol and audit results

Implemented in `audit_protocol.py` (pure stdlib; log `logs/audit.log`; manifest `logs/lean_manifest.json`):

1. **Statement freeze:** SHA-256 manifest of delivered Lean files; verified round-trip; tamper impossible without manifest mismatch.
2. **Comment/string-aware token scan:** nested `/- ... -/`, `--`, and string literals stripped preserving line numbers; bans `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`; `unsafe` reported separately. Built-in negative controls: comment/string tokens ignored; real `sorry`/`axiom` caught; `sorryAx` log rejected.
3. **Axiom-log gate:** parses single- and multi-line `depends on axioms: [...]`; allows only `{propext, Classical.choice, Quot.sound}`; delivered logs: `axioms_w37d.log` 31 entries, `axioms_sdpi.log` 37 entries, **0 bad, 0 malformed**.
4. **Separate routes / second party:** this slot independently replayed `SDPIGram` and `SDPIGramUpgrades` instead of trusting earlier reports; kernel replay logs saved.
5. **Scope/claim gate:** DAG and fidelity JSON checks enforce no non-OPEN node or source claims an actual-Wilson closure or 4D gap.
6. **Campaign-tree scan (`FACT`):** `lean/YM` 90 files, 26,260 lines; only **3 `sorry`** tokens in 2 files (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`); no code-level `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`. (Matches the state reported by report; independently reproduced.)
7. **Limit (`PROVED` method limit):** static scan + axiom-log parsing do not replace kernel elaboration; only the 3 Mathlib-free files above were kernel-elaborated here. External Lean claims are not replayed unless licensed and built in a separate job.

---

## 5. Consumer DAG (`consumer_dag.json`, checked acyclic)

17 nodes, 19 edges. Core branch:
`M1_alpha_margin, M2_beta0, M3_kappa` (all `OPEN`) → `gram_closure` (`PROVED-CONDITIONAL`, `YM.report.Block2.conditional_gram_closure`) → `CBBound` → `GammaBound` (uses `geomSum_le_inv`, `PROVED`, plus unformalized elementary `log(1+x)<=x`/exp step) → `Cor102_BP` → `gap_conditional` (`PROVED-CONDITIONAL` on `M1`-`M3` and wall bridges, `m_imp = ϖ/(16e^2ℓ)`).
Optimizer branch: `derivative_identity`, `threshold_equiv`, `opt_boundary` (`YM.report.gPoly_nonneg_of_le_threshold`), `opt_interior` (`YM.report.interior_root_sandwich`) → `CBBound`.
Leaf `H2_diag_actual` is `OPEN`; no edge enters it from a proved node. Kahn topological check visits all 17 nodes; JSON verify PASS.

---

## 6. External Lean replay plan and credit ledger

All external facts from report verified survey (snapshot 2026-12-23 04:20Z), not fetched again here. **No unlicensed files copied.** Replay status this slot:

| Source / pin / licence | Scope (as reported) | Replay plan / status |
|---|---|---|
| `yang-mills-group/YM` @ `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0 | 9,477 Lean files / 9,508 blobs; existence for every compact simple G; no uniqueness, no gap | Not replayed (97.5 MB blobs + toolchain; needs separate job + cache). Plan: checkout pin, retain LICENSE/NOTICE/THIRD_PARTY, `lake env lean` per reported theorem, `#print axioms`, hashes; compare statement to WP0. |
| `an external public claim-YM-20261028` @ `3456e5e`, Apache-2.0; `an external public claim-YM-20261104`, `an external public claim-QCD-20261104`, `an external public claim-chiral-20261115` | related packages; QCD/chiral not Millennium problem | Same plan; separate from pure YM; no conflation. |
| `ethanwsussman/Yang--Mills-LLM-experiment` @ `3932084a`, **no licence** | SU(2), subsequential, one observable, OS, asymptotic freedom; no gap | **Cite only; do not copy files.** Rely on Shoal #11 reported build; no local replay. |
| `marikgoldstein/qed3-mass-gap` (Apache-2.0) + `scottnarmstrong/balaban-lean` (Apache-2.0) | 3D abelian Higgs mass gap; 396 files ≈194,300 lines, Lean 4.35.0-rc2; no sorry/standard axioms reported | Not replayed here (size/toolchain). Plan: separate checkout, `lake build`, `#print axioms`, verify no hypotheses; credit Goldstein-Guevara, Armstrong, Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0). |
| `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) | strong-coupling area law/clustering, 664 theorems, zero sorry | Replay candidate (smaller); check axiom gate; credit B. G. Srivats; explicitly not Clay. |
| `ColinBundschu/mass-gap` (Apache-2.0, Zenodo 22018060) | finite truncation/rep-theory Lean, empty axioms reported; uniform gap/continuum incomplete | Replay core + AxiomCheck when toolchain available; cite Zenodo. |
| `scottnarmstrong/yang-mills-informalization` (Apache-2.0) + `hairer/humanise-yang-mills` (CC-BY-4.0) | existence map/278-pp draft; PR #339 free-field control | Document replay; use only for statement-fidelity/negative control, never as gap input; attribute. |
| `AIdevsmartdata/yang-mills-lean-statement` v1.1.0 (Apache-2.0) | candidate `ClayYM` statement + guards, 32 mutation tests | Inspect statement + mutation suite for WP0 comparator; definitions only. |
| rStation 20 papers / `verify.py` (no explicit licence) | AI-generated strong-coupling/LSI/purity claims | **Cite only; no code copying/replay unless licence clarified.** |
| `arhancanli/yang-mills-mass-gap`, Yi Yu Zenodo 25530047 (no licence) | WIP conditional reduction; fixed-β certificates | Cite only; no copying. |
| Shoal `shoal/yang-mills-mass-gap` issues #8/#11 | rerun protocol, 12,589-module Alpoge build (~9h54m), standard axioms, no gap; free-field control note | Protocol templates + statement tables; cite Shoal issues #8, #11. |

Required credit lines (public): Shoal issues #8/#11; an external public claim October package (`yang-mills-group/YM` @ `319ecd5...`, Apache-2.0) and `an external public claim-YM-20261028`; Alpöge-Sussman (cite only, no licence, no files copied); KITP statements 3/4; Goldstein-Guevara + `balaban-lean`; Srivats; Armstrong/informalization; Hairer humanise; AIdevsmartdata ClayYM; Cohen; rStation; Yi Yu; arhancanli; da Silva Jr; Rémondière; Maloney; George; Grover; an external public claim Haldane; Misumi; Shen; Piazza-Shen; Nissim (per report report).

---

## 7. Files and reproducibility

All under `the working archive`:
- `REPORT.md` (this file)
- `lean/YM/report/RationalSDPITransfer.lean` - new kernel-checked rational core (31 theorems)
- `lean/YM/report/SDPIGram.lean`, `lean/YM/report/SDPIGramUpgrades.lean` - unmodified replay copies
- `lean/CheckAxioms.lean`, `lean/CheckAxiomsSDPI.lean` - `#print axioms` drivers
- `lean/RationalSDPITransfer.lean` (root copy; same content), `lean/lean-toolchain`
- `verify_opt.py` → `logs/verify_opt.log` (39 PASS / 0 FAIL)
- `audit_protocol.py` → `logs/audit.log`, `logs/lean_manifest.json`
- `consumer_dag.json`, `statement_fidelity_wp0.json`
- `logs/kernel_w37d.log`, `logs/kernel_w32d_w36d.log`, `logs/axioms_w37d.log`, `logs/axioms_sdpi.log`

Reproduce in slot (`the working archive`):
```sh
/usr/bin/python3 verify_opt.py
/usr/bin/python3 audit_protocol.py
cd lean && LEAN_PATH=. /opt/homebrew/bin/lean -o YM/report/RationalSDPITransfer.olean YM/report/RationalSDPITransfer.lean
LEAN_PATH=. /opt/homebrew/bin/lean CheckAxioms.lean
LEAN_PATH=. /opt/homebrew/bin/lean CheckAxiomsSDPI.lean
```
(Lean toolchain `leanprover/lean4:v4.37.0-rc2`; `/opt/homebrew/bin/lean`; `lean/lean-toolchain` provided so no default toolchain is needed.)

**Public submission:** `python3 the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/W37_346_RATIONAL_SDPI_TRANSFER_CORE.md --lean the working archive:lean/YM/report/RationalSDPITransfer.lean` (status recorded in integrator inbox; `the public repository` untouched).

---

## 8. OPEN / blockers

- `OPEN`: `M1_alpha_margin`, `M2_beta0`, `M3_kappa`, diagonal `(H2)`, `(BL)`, `(X_avg)` and `E` for actual 4D SU(2) Wilson; Clay problem remains open. The optimizer is the exact best bound obtainable from the quoted Gram criterion; it does not improve the criterion or supply the missing inputs.
- `OPEN` (formalization gap): the `log(1+x)<=x`/`Real.exp`/`Real.log` analytic bridge from the rational sign lemmas to the real objective `ϖ(m)` is not Lean-formalized (no Mathlib build cache locally; core `Rat` only). The bridge is elementary real analysis and is written explicitly in §1.
- `OPEN`: the exp/log step in `GammaBound` (`prod (1+x_j) <= exp(sum x_j)`) is not kernel-formalized for the same reason; `geomSum_le_inv` gives the exact rational summation factor.
- `FACT` blocker: no Mathlib build artifacts present in `lean/.lake`, so external/campaign Mathlib Lean replay requires a separate provisioned job; external Lean packages not replayed here.
- report printed display typo `K=K0+6K1` at `a=0` (correct `K0+10K1`) is confirmed and recorded for the errata queue.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
