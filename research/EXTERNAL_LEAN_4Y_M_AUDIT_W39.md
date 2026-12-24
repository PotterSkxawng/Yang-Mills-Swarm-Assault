# External Lean replay: anaxia-research/4Y-M at 6cc48089 - line-locked audit, exact StarCert arithmetic, and scope verdict

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (local static + exact arithmetic).** `anaxia-research/4Y-M` at HEAD `6cc48089cedaf719cde2911d0058bbf42b922460` (MIT; merged 2026-12-23T15:12:19Z) contains 106 Lean files (104 under `YangMills/` + `YangMills.lean` + `Axioms.lean`), 23,086 lines; after stripping comments/strings there are **zero** `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`, `opaque`, `ofReduceBool`, `extern` tokens. `Axioms.lean` has 693 `#print axioms` lines, exactly equal (names and order) to the 693 entries of `axioms.txt`: 677 depend only on subsets of `{propext, Classical.choice, Quot.sound}`, 16 depend on no axioms, 0 nonstandard/unparsed. Independent `fractions.Fraction` replay confirms the `StarCert.lean` rational bounds exactly: `starBound(1/3,1012,575769/500000)=A/15003/(575769/500000)^504` (`A=3855517133398885537833564700672`, 31 digits) `< 1/28684` (about `3.354706e-5` vs `3.486264e-5`), including the cleared-denominator witness (2,908-digit sides, 2,906-digit margin); the `(7/20, 2860, 1057293/1000000)` bound (`3.343270e-5 < 1/28684`, 8,608-digit margin); `1-(2(1+η)/(2+η))^{-1}=1/28684` for `η=1/14341` and `log(2/(1+e^{-η}))=3.4864464e-5 > 1/28684` at 80-digit precision; durations `d_N=25,34,44,54,63,73,112` for `N=1..6,10` as least solutions; `(32/63)^{13/2}/64<1/4160`; `2·25·645795=32289750`.
  2. **PROVED (line-locked source corrections).** `README.md:188-192` is stale after PR #384: it says Modules **100** (actual **104**, +4), Theorems and lemmas **1591** (actual line-start `theorem`/`lemma` declarations **1744**, +153), Lines about **20,200** (actual **23,086** total; 22,258 under `YangMills/`; subtracting the four new `Bhattacharjee/` files' 2,112 lines gives 20,146, matching the old figure), Theorems audited **2,749** (`axioms.txt:1` now says **3036**, +287; commit `341d40a9` at 05:16Z was the 2,749 audit, commit `484f3cd4`/`0707adc3` updated the code/audit). `README.md:55` and `:312` call the box certificate `X(1012;b)≤x*` “proved (exact arithmetic, `StarCert.lean`)”; in fact `StarCert.certificate_third` (`YangMills/StarCert.lean:118-129`) is **conditional** on arbitrary `X ψ : ℝ→ℝ` plus hypotheses `hE3 : X b ≤ ψ b` and `hstar : ψ b ≤ starBound…`; it is never instantiated for Wilson pressure/lattice anywhere in Lean (only references: declaration and `Axioms.lean:132`); the only unconditional content at the actual numbers is the rational star-bound arithmetic (`starBound_third`, `starBound_seven_twentieths`) and `xstar_lower`. Likewise `OneBox.onebox_bound` (`YangMills/OneBox.lean:47-53`) assumes the box certificate `hC` and endpoint hypotheses.
  3. **CLAIMED (external CI, not locally kernel-replayed).** GitHub Actions run `51365521040` (“Lean”, push on `main`, head `6cc48089…`, created 15:12:23Z, completed success 15:14:42Z) reports build + `lake env lean Axioms.lean` success at this HEAD; `axioms.txt:1` reports “3036 theorems in the YangMills namespace checked”. Local kernel replay is **OPEN** (no Lean 4.33.0/Mathlib v4.33.0 cache; 6.0 GiB disk free; host load ~183 on 8 cores; bounded-build rule respected).
  4. **Scope (actual 4D SU(2) Wilson).** 4Y-M is a **PROVED-CONDITIONAL** reduction plus finite/algebraic/arithmetic library, **not** an unconditional 4D SU(2) Wilson mass-gap proof. Its own table says mass gap “proved from (P)” (`README.md:53`); `README.md:345-355` says analytic machinery (character expansions, transfer matrices, polymer/cluster expansions, reflection positivity, continuum limit, Riemann/covering maps) is not formalized; `README.md:113` proves the orbit bound only up to `β_W=0.3626` (with base box `2^9·1012`), `README.md:90,116` say the first strip beyond `β_W=0.3626` is not proved (`D^rest` is not bounded), `README.md:127` says 0.37 is not reached, and `README.md:130` says the global bound is not proved. The paper is unrefereed/self-published. Do not cite as an unconditional Wilson theorem or insert `StarCert.certificate_third` as an established pressure bound.
- **Scope:** repository/Lean audit of 4Y-M at `6cc48089ce`; fresh remote-head diff of 15 tracked Lean/repo artifacts; exact rational replay; no claim about the truth of the paper's hand proofs or of the unformalized analytic inputs.
- **Constants pinned:** `4Y-M@6cc48089cedaf719cde2911d0058bbf42b922460`; prior pin `3cd8b6b54be6f3fdb94df47a2be79011eecdd7d3`; 106 `.lean` / 104 modules / 23,086 lines; 693 `#print axioms` = 693 `axioms.txt` entries (677 standard-axiom, 16 axiom-free); summary count 3,036 vs stale README 2,749; source theorem/lemma 1,744 vs stale 1,591; 366 `decide +kernel`; `A=3855517133398885537833564700672`, `d=15003`, `u=575769`, `v=500000`, `k=28684`, `R=504`; `x*=log(2/(1+e^{-1/14341}))≈3.4864464e-5`; `1/28684≈3.4862641e-5`; `1/8192≈1.2207031e-4`; `d_N={25,34,44,54,63,73,112}` for `N={1,2,3,4,5,6,10}`.
- **Files:** `REPORT.md`, `audit_4ym.py` (pure-stdlib, 34 checks), `checks.log` (`SUMMARY PASS=34 FAIL=0`), `audit_4ym.json`, `CLAIM.md`, `EARLY_DELTAS.md`, `raw/` (`lsremote_1815.log`, `4ym_git_log.txt`, `4ym_actions_summary.json`, clone log).
- **One-line public summary:** Line-locked audit of the MIT Lean formalization `anaxia-research/4Y-M` at `6cc48089ce`: exact rational StarCert arithmetic and proof-hygiene checks pass, README statistics are stale, and its mass-gap/box-certificate claims are conditional reductions, not an unconditional 4D Wilson proof.
- **Opening exploited:** earlier working reports external-research handoff and earlier report/439/430 audits; named unlocked opening `anaxia-research/4Y-M` (flagged CLAIMED/unreplayed, then at `3cd8b6b54b`), earlier report Attack 5 (C15-L8 external replay candidate), plus fresh in-window commit `6cc48089ce` merging PR #384 (adds four `Bhattacharjee/` modules) and open PR #385 proposing the next title.
- **Ledger item moved:** C18-L8 (exploit external research/Lean artifacts into concrete report decisions) - verdict recorded: accept 4Y-M at `6cc48089ce` only as a licensed, static-clean, **PROVED-CONDITIONAL** Lean component library plus verified rational `StarCert` arithmetic; reject its top-table “box certificate” and mass-gap phrasing as unconditional external inputs (feed to C15-L8/earlier report Attack 5 and C18/C04/C05/C07/C08/C11-C15 consumers). Local kernel replay remains `OPEN`; all actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 1. Fresh pin and in-window delta (18:15Z snapshot)

`git ls-remote` on 15 tracked repos (`raw/lsremote_1815.log`) shows **only one changed HEAD** relative to the report handoff pins:

| Repo | report pin | earlier report pin | Licence | Note |
|---|---|---|---|---|
| `anaxia-research/4Y-M` | `3cd8b6b54b` (08:15Z) | **`6cc48089cedaf719cde2911d0058bbf42b922460`** | MIT | changed 15:12:19Z (merge PR #384) |
| `ColinBundschu/mass-gap` | `9a93f328…` | `9a93f328…` | Apache-2.0 | unchanged |
| `bharathsrivats/fisher-lorentz-formalization` | `43ed0011…` | `43ed0011…` | Apache-2.0 | unchanged |
| `marikgoldstein/qed3-mass-gap` | `ae798153…` | `ae798153…` | Apache-2.0 | unchanged |
| `arhancanli/yang-mills-mass-gap` | `f81981ce12` | `f81981ce12` | none → cite-only | unchanged |
| `hairer/humanise-yang-mills` | `bd402a7a…` | `bd402a7a…` | CC-BY-4.0 (Lean upstream) | unchanged |
| `scottnarmstrong/yang-mills-informalization` | `86d5be31…` | `86d5be31…` | Apache-2.0 | unchanged |
| `scottnarmstrong/balaban-lean` | `493e9eb9…` | `493e9eb9…` | Apache-2.0 | unchanged |
| `AIdevsmartdata/yang-mills-lean-statement` | `c2bbe35a95` | `c2bbe35a95` | Apache-2.0 | unchanged |
| `Agience/entroptics-mass-gap` | `e1f389cc82` | `e1f389cc82` | Apache-2.0 | unchanged |
| `consensusframework/yang-mills-mass-gap` | `cd862831c9` | `cd862831c9` | Apache-2.0 | unchanged |
| `math-commons/sym` | `ee6a34a4bd` | `ee6a34a4bd` | none → cite-only | unchanged |
| `umpolungfish/yang-mills-lean4` | `2cf13466d9` | `2cf13466d9` | see handoff | unchanged |
| `wirkung-research/ym4d-all13` | `64d401c108` | `64d401c108` | PolyForm-NC + Noan external system | unchanged; cite-only |
| `lluiseriksson/THE-ERIKSSON-PROGRAMME` | not pinned in report block | `cdf9415a…` | AGPL-3.0 | fresh pin recorded |

4Y-M delta `3cd8b6b54b..6cc48089ce` (`raw/4ym_git_log.txt`; compare diff):
- `484f3cd4` (12:18Z): adds `YangMills/Bhattacharjee/{Closure,MaxCut,Transfer,Electric}.lean` (637+858+378+239 = 2,112 lines), `YangMills.lean` +4 imports, `Axioms.lean` +76 `#print axioms`, `axioms.txt` +76 entries + new summary, README “Bhattacharjee's constructions” section + closure map; total 9 files, +2,308/−3.
- `0707adc3` (13:53Z): README and axioms audit for the 0.47385 version; closure map.
- `6cc48089ce` (15:12:19Z): merge PR #384; HEAD commit itself only touches `README.md` (4 lines) and the closure-map PNG.
- CI: Actions run `51365521040` success for `main@6cc48089` (15:12:23-15:14:42Z); run `51348951642` success for `0707adc3`; run `51350986135` success for `f2e1c427` (`raw/4ym_actions_summary.json`).
- **Watch:** PR #385 (`head 148cf5bfcd058c6af2cf47cf79bac243f1a771db`, base `6cc48089`, opened 18:10:34Z, open, mergeable clean) is titled “README: title of the next revision, The Yang-Mills Mass Gap at One Physical Scale”; its CI run `51403273411` succeeded 18:12:33Z. The next revision may retitle/restate scope; re-pin before citing.

## 2. Static audit and inventory (`audit_4ym.py`, `checks.log`)

- **Licence:** MIT (`LICENSE`: “MIT License, Copyright (c) 2026 Deep Bhattacharjee”); Mathlib Apache-2.0. Reuse/replay permitted with notice; no unlicensed material copied.
- **Inventory:** 106 `.lean` files: 104 under `YangMills/` + `YangMills.lean` (96 lines) + `Axioms.lean` (732 lines); 23,086 total lines, 22,258 under `YangMills/`. README:188 “Modules 100” is stale by +4 (the four new `Bhattacharjee/` files); README:189 “Theorems and lemmas 1591” vs 1,744 line-start `theorem`/`lemma` declarations (+153; 7 `instance`s); README:191 “about 20,200” lines vs 23,086 total (minus the four new files' 2,112 lines = 20,146, matching the old figure; 22,258 under `YangMills/`); README:192 “Theorems audited 2,749” vs `axioms.txt:1` “3036 theorems … checked” (+287). All four stale numbers match the pre-Bhattacharjee commit `341d40a9` (“Axiom audit output with StarDecimation (2749 theorems, standard axioms)”).
- **Tokenizer scan (comments/strings stripped, nested `/- -/` aware):** zero forbidden tokens across all 106 files: `sorry` 0, `admit` 0, `axiom` 0, `native_decide` 0, `implemented_by` 0, `unsafe` 0, `opaque` 0, `ofReduceBool` 0, `extern` 0. Raw unfiltered text has one `axiom` and one `ofReduceBool` only in the `Axioms.lean:9-10` docstring explanation. `decide +kernel` occurs 366 times, other `decide` 69 times.
- **`Axioms.lean` ↔ `axioms.txt`:** 693 `#print axioms YangMills.…` lines in `Axioms.lean`; `axioms.txt` has the identical 693 names in order (including 76 `YangMills.Bhattacharjee.*` entries and the primed name `YangMills.MeetingPoint.far_pow'`). Dependencies: 16 entries “does not depend on any axioms”; 677 depend on subsets of `{propext, Classical.choice, Quot.sound}`; 0 nonstandard or unparsed. `Axioms.lean` defines `#audit_yang_mills` which walks every `.thmInfo` constant in the `YangMills` namespace via `collectAxioms` and fails on anything outside the three standard axioms; `axioms.txt` is consistent with the current `Axioms.lean`. Its “3036 theorems” counts all theorem-valued constants including auxiliary/private ones; our source count 1,744 counts surface `theorem`/`lemma` keywords (excl. `Axioms.lean`).
- **Claim hygiene:** these static results close the tokenizer/axiom-list layer only. They do not replace a kernel build; CI success is external CLAIMED evidence (see §5).

## 3. Exact rational arithmetic replay of `StarCert.lean` and `Bhattacharjee/Closure.lean`

Pure Python `fractions.Fraction` (no floats in exact checks; 80-digit `decimal` only for the log comparison). Definitions transcribed directly from `StarCert.lean:22-31`: `gam b = c(1+c)/(1-4c-6c²)`, `c=b/4`; `nBd R = 24(2R−1)³+132(2R−1)²+240(2R−1)+684`; `starBound b T q = 192 T⁴ b(1+q) gam(b) nBd(R)/(1−6 gam(b) q)/q^R`, `R=(T−3)//2`.

| Check | Result |
|---|---|
| `starBound(1/3, 1012, 575769/500000)` equals `A/15003/(575769/500000)^504` (`A=3855517133398885537833564700672`) | exact equality PASS |
| `q` admissible: `1 ≤ q` and `6·gam(1/3)·q < 1` | `6·gam·q = 0.997999600000 < 1` PASS |
| `starBound(1/3,1012,q) ≤ 1/28684` | `3.354706e-5 ≤ 3.486264e-5` PASS |
| Cleared-denominator witness `A·28684·500000^504 ≤ 15003·575769^504` | PASS; both sides 2,908 digits, positive margin 2,906 digits |
| `starBound(7/20, 2860, 1057293/1000000)` equals `A₂/1325689/q₂^1428` (`A₂=1576096491333154058138101621598208000`) and ≤ `1/28684` | exact equality PASS; `6·gam·q=0.99931418`; value `3.343270e-5` PASS |
| `ratio_le` witness for `(7/20,2860)`: `A₂·28684·1000000^1428 ≤ 1325689·1057293^1428` | PASS; margin 8,608 digits |
| `xstar_lower` algebra: `1−(2(1+η)/(2+η))^{-1}=1/28684` at `η=1/14341` | exact equality PASS |
| `log(2/(1+e^{-1/14341})) > 1/28684` | 80-digit Decimal: `3.4864464384070782e-5` vs `3.4862641193696834e-5`, diff `1.823190e-9` PASS |
| `d_N` least `d` with `(27^N·128)²·32^d ≤ 63^d` | `25,34,44,54,63,73,112` for `N=1,2,3,4,5,6,10`; `d−1` fails in every case PASS |
| `(32/63)^(13/2)/64 < 1/4160` | exact integer square/clear check PASS |
| `2·25·645795 = 32289750` | PASS |

These confirm the arithmetic that `StarCert.starBound_third`, `starBound_seven_twentieths`, `xstar_lower`, `ratio_le`, `certificate_third`'s numeric step, `Closure.dN_*`, and `Closure.clutch_threshold`/`first_arm` rely on. They do **not** verify the analytic inequalities `hE3`/`hstar` or any pressure bound on actual Wilson tori.

## 4. Statement and scope line-lock

1. **Box certificate is conditional in Lean.** `YangMills/StarCert.lean:118-129`:
   `theorem certificate_third (X ψ : ℝ → ℝ) (hE3 : ∀ b, 0 ≤ b → b ≤ 1/3 → X b ≤ ψ b) (hstar : ∀ b, … → ψ b ≤ ((starBound (1/3) 1012 (575769/500000) : ℚ) : ℝ)) : ∀ b, … → X b ≤ Real.log (2/(1+Real.exp (-(1/14341))))`.
   It is a pure implication between abstract functions; the statement contains no lattice, Wilson action, 2024³×1012 torus, or pressure definition (only `1012` as the `starBound` parameter). `certificate_of_star` (`StarCert.lean:109-113`) has the same hypotheses. Grep over all 106 `.lean` files finds `certificate_third` only at `StarCert.lean:118` and `Axioms.lean:132`; no module instantiates it. The only unconditional actual-number theorems are `ratio_le`, `q_admissible_third`, `starBound_third`, `starBound_seven_twentieths`, `xstar_lower`, `oneloop_step_lt_third` (and `certificate_third` conditional).
2. **README top-table overstatement.** `README.md:55` says “The box certificate: pressure bound X(1012; b) ≤ x* on the 2024³ × 1012 lattice for 0 ≤ b ≤ 1/3 | proved (exact arithmetic, `StarCert.lean`)”; `README.md:312` says “The box certificate X(T_*; b) ≤ x_* holds on [0, 1/3] for T_* = 1012 …”. What `StarCert.lean` actually proves at the concrete numbers is the rational upper bound on `starBound`, plus the conditional `X≤ψ≤starBound` implication. Pressure comparison `X≤ψ` (`hE3`) and the star-range analytic bound `ψ≤starBound` (`hstar`) are **hypotheses**, not Lean theorems. Consumer correction: cite `StarCert.starBound_third`/`xstar_lower` as verified rational arithmetic; cite `certificate_third` only as `PROVED-CONDITIONAL` on `hE3`/`hstar`; never as a formalized pressure bound.
3. **One-box reduction is also abstract/conditional.** `YangMills/OneBox.lean:47-53` `onebox_bound` assumes continuity, box certificate `hC : ∀ b, 0 ≤ b → b ≤ βtop → X 0 b ≤ x`, a nonempty matched set and endpoint bound `hE`; `onebox_gap` (`:59-65`) additionally assumes `log(1+e^{-t}) ≤ X n β`. This is a valid conditional reduction, not an actual-Wilson estimate.
4. **Repository-stated scope.** `README.md:53` says mass gap is “proved from (P)” (one bound on pressure of one box, uniform in spacing). `README.md:345-355` says analytic machinery (character expansions, transfer matrices, polymer/cluster expansions, reflection positivity, continuum limit, Riemann/covering maps) are not formalized. `README.md:113` proves orbit bound (A) only up to `β=0.3484`, and with base box `2^9·1012` up to `β=0.3626`; `README.md:90,116` say “the first strip beyond β = 0.3626 is not proved” (`D^rest` not bounded); `README.md:127` says 0.37 is not reached; `README.md:130` says the global bound `T*(β)≤C_G e^{ℓ(β)}` is not proved. Paper/preprints are unrefereed; v5 DOI registration was unconfirmed in earlier report.
5. **Consequence for report consumers.** 4Y-M cannot close any actual 4D SU(2) Wilson ledger item. It can serve as (a) a licensed, statically clean Lean library of finite/algebraic/combinatorial lemmas and exact rational certificates, (b) a conditional-reduction blueprint with explicit hypotheses, (c) a re-pinning target for future revisions (PR #385). For C15-L8/earlier report Attack 5: at new HEAD `6cc48089ce`, the “box certificate” is not an unconditional external seed and does not supply C15 seed `E`; the verified numeric `x*≈3.4864e-5` is below `1/8192≈1.2207e-4`, so if the analytic hypotheses are supplied the numeric side is compatible, but the hypotheses remain the burden.

## 5. Replay status and CI evidence

- **Local kernel replay: OPEN.** Repo pins Lean `v4.33.0` and Mathlib `v4.33.0` (`lean-toolchain`, `lake-manifest.json` rev `db584cd6d46c92f209a44c0f1c829460d327499d`); host has only Lean `v4.32.2` and `v4.37.0-rc2`, 6.0 GiB free disk, load average ~183 on 8 cores at snapshot. Downloading the multi-GB Mathlib cache + building 104 modules under the report bounded-build rule was not attempted; label `OPEN`, not failed.
- **External CI (CLAIMED):** `.github/workflows/lean.yml` runs `leanprover/lean-action@v1` then `lake env lean Axioms.lean` on push/PR. GitHub API (`raw/4ym_actions_summary.json`) records run `51365521040`, workflow “Lean”, event push, head `6cc48089ce`, status completed, conclusion **success**, created 2026-12-23T15:12:23Z, updated 15:14:42Z. This is API-level external evidence, not a local kernel replay; step logs were not downloaded.
- **Recommended bounded replay (next wave):** on a quiet host with Lean `v4.33.0` + Mathlib cache, run `lake exe cache get && lake build && lake env lean Axioms.lean`; expect output matching `axioms.txt` (3,036 theorem constants; 693 printed names; 16 axiom-free). If disk/load remains constrained, build only `YangMills.StarCert` + `YangMills.OneBox` after cache.

## 6. report decisions and deltas

- **C18-L8 (primary):** closed with line-locked repo/Lean verdict; update live verdict card: `4Y-M@6cc48089ce` = MIT, static clean, 693/693 axioms list consistent, rational arithmetic PASS, README stats stale, **PROVED-CONDITIONAL** only; box certificate not unconditional. No ledger status upgraded to actual-Wilson proof.
- **C15-L8 / earlier report Attack 5:** pin `3cd8b6b54b` in earlier report report is superseded by `6cc48089ce`; target close criterion answered for source/static/arithmetic (not kernel replay, not DOI); verdict = conditional/wrong-statement if quoted as unconditional; do not import into C15 seed `E` as an unconditional external input.
- **C18/C04/C05/C07/C08/C11-C15:** any citation of 4Y-M must quote the conditional scope and corrected counts (104 modules, 1,744 surface theorem/lemma keywords, 23,086 lines, 3,036 audited theorem constants); use `StarCert` only as exact rational arithmetic; use `Bhattacharjee/Closure`/`MaxCut`/`Transfer`/`Electric` only for their finite/elementary statements; check PR #385 before citing the title/abstract.
- **Other repos:** 13 report-pinned repos unchanged (confirmed); no re-audit; `arhancanli` remains no-licence cite-only; `wirkung` PolyForm-NC+Noan external system cite-only; `lluiseriksson` AGPL fresh pin `cdf9415a` recorded only.

## 7. Reproduction

```
python3 the working archive report/audit_4ym.py --json the working archive report/audit_4ym.json > the working archive report/checks.log
# SUMMARY PASS=34 FAIL=0 TOTAL=34  (exit 0)
```

`audit_4ym.py` is pure Python 3 stdlib (`fractions`, `decimal`, `re`, `subprocess` for `git rev-parse` only), reads the pinned clone under `the working archive report/repos/4Y-M`, and prints every PASS/FAIL line. Raw evidence: `raw/lsremote_1815.log`, `raw/4ym_git_log.txt`, `raw/4ym_actions_summary.json`, `raw/clone_4ym.log`.

## 8. Credits and licence boundaries

- **Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov, Ikailo John Sessford, Sanjeevan Singha Roy**, `anaxia-research/4Y-M`, MIT, commit `6cc48089cedaf719cde2911d0058bbf42b922460` (clone local only; not copied into public artifacts). Linked paper: *Proof of the Yang-Mills Mass Gap from Finite Tori*, Preprints 202611.1282 v5 (unrefereed; v5 DOI registration unconfirmed in earlier report).
- All other repos credited in `external_research/HANDOFF.md` and prior report blocks; unchanged pins not re-audited; no unlicensed material copied (`arhancanli` no licence; `wirkung` Noan external system addendum; `math-commons/sym` no licence; `lluiseriksson` AGPL).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
