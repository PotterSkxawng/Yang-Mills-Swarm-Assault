# report - E3 Exploit-Computation: Opening 25 (Nonlocal spin-network/loop gas and global sign)

**Slot:** report · **Role:** E3 Exploit-Computation · **Date:** 2026-12-23
**Inputs:** report corrected evaluator and code (local copies of `sn_v3.py`, `seamlib.py`, `cone.py`, `check_links.py`, `link_check.py`, `direct_contract.py`, `sn_fast.py`, `spin_amp_multi.py`, `w9_formula.py`, `random_search.py`; attribution preserved); report/186/189/190 reports; earlier working reports/report reports; report external survey; report referee audit. No external claims were relied on for any proof; only copied campaign code listed here.
**Labels:** `PROVED` = exact finite arithmetic/computation certified here; `AUDIT` = exact erratum; `NUMERICAL` = bounded non-exhaustive search; `COUNTEREXAMPLE`; `OPEN`. Actual-Wilson implications remain `OPEN` throughout; no top-tier/a candidate result/Clay claim.

---

## 0. Verdict at a glance

1. **Orientation convention resolved (`PROVED` finite / `AUDIT`).** The legacy pairing-loop evaluator (`seamlib.amp_fundamental`, `sn_fast.SpinNet`, `spin_amp_multi.amp_spin_labels`) adds `ε`-edge signs without traversal direction. Corrected `sn_v3.py` (rollback union-find with `Z_4` potentials) matches exact quaternion `S³` moments and independent `2×2` matrix contraction (`direct_contract.py`):
   - single-plaquette moments `∫χ_{1/2}^{m}=1,2,5` for `m=2,4,6`; legacy `86/27`, `145/9`;
   - 4-plaquette plane with one spin-3/2 plaquette: true `0` (Schur), legacy `2/27`;
   - abstract `F=2` seam support `((0,4),(1,6),(2,3,5,7))`: true `-1/2` (`sn_v3` = independent direct contraction); legacy `+1/2`;
   - `2^4` weight-14 cycle `(0,12,13,37,48,52,60,61,63,64,65,69,85,89)`: corrected `1/2048`, legacy `43/55296`;
   - **new:** first on-lattice difference found at **weight 12** (not 14): support `(25,37,41,47,73,74,80,85,86,89,92,95)` has corrected `1/2048` (= direct contraction) vs legacy `43/55296`;
   - on `2^4`, legacy and corrected agree on **all 4888** connected closed supports of weight `≤10` (0 differences).

2. **Two report claims are refuted (`COUNTEREXAMPLE` / `AUDIT`; confirms report).**
   - **S8 spin amplitude:** with corrected `sn_v3`, `Amp_{S8}(j1=1,j2=1/2) = 1/648` (also `(1/2,1)=1/648`, `(1/2,1/2)=1/128`), supporting the earlier working reports/report closed form `(min(2j1,2j2)+1)/((2j1+1)^4(2j2+1)^4)` at these points. report's `98/6561` is an artifact of its `abstract_mult.py` line 123, which adds `eps[eid]` without traversal direction.
   - **All-fundamental "parity theorem":** false in the abstract closed-support class. For `((0,4),(1,6),(2,3,5,7))`, the three matching terms are `(-2)·(1/24)=-1/12`, `(-8)·(1/24)=-1/3`, `(-2)·(1/24)=-1/12`, total `-1/2`. Every matching has `4` `J`-edges (even) yet a closed loop has directed exponent `q ≡ 2 (mod 4)`, contributing `-2`. Even `#J` does not force all loop exponents `0 mod 4`.

3. **Exact 6j negative entries (`PROVED`, Racah convention, twice-spin labels `(a,b,c;d,e,f)`).**
   - `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3`; positive control `{1/2 1/2 1; 1/2 1/2 1} = 1/6`.
   - Scan labels `1..4`: `363` nonzero, `180` negative; `16` ordered entries equal `-1/3`; **no** entry equals `-1/2`.
   - `-1/2` entries require a spin-0 label (`0..3` scan: `181` nonzero, `97` negative, exactly `7` ordered `-1/2` entries, e.g. `{0 1/2 1/2; 0 1/2 1/2} = -1/2`, `{0 0 0; 3/2 3/2 3/2} = -1/2`, all containing a `0`). `-1/2` is zero-spin trivial recoupling, not a nonzero-spin recoupling sign; genuine nonzero-spin recoupling negatives begin with `-1/3`.

4. **Local seam tensor / spin-channel decomposition (`PROVED`, exact 256/256).**
   - Positive spin-channel decomposition `T = P0⊗P0 + (1/3) P1⊗P1` (orthogonal projectors of ranks `1,3`; both coefficients positive), in the `link_check.exact_T` slot convention `P0(a,c;f,h)P0(b,d;e,g)+...` (the entrywise-conjugate slot order swaps `(e,g)` and `(f,h)`; using the wrong pair order fails on 36/256 entries).
   - Three strand-pairing decomposition `T = (1/6)(TA+TB+TC)` (mapped convention; all coefficients `+1/6`).
   - Four-structure `δ/ε` expansion coefficients `(1/3,1/3,-1/6,-1/6)`; histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`; four `δ`-pairings linearly independent (rank 4).
   - report pairing cone `T=(1/6)(P12+P13+P14)`, all weights `+1/6`; `P12 ∉ span(P13,P14)` (rank 2 vs 3). Sign is in closed-loop weights `tr(J^q)=2(-1)^{q/2}` and recoupling 6j signs, not a basis-free negative local weight.

5. **Weight-8/10 amplitudes and global sign (`PROVED` finite; global `I(A)≥0` `OPEN`).**
   - `2^4` fundamental sign census weight `≤10`: `24` positive (w4), `64` (w6), `864` (w8), `576` zero (w9), `2112` positive / `1248` zero (w10); **no negative** fundamental amplitude.
   - weight-9 `(1,3,5)`: `F(1,2,1)=1/256`, `F(1,1,2)=F(2,1,1)=1/1296`, `F(1,4,1)=0`.
   - weight-10 odd leading mixed amplitudes: `(1,1,4,4)` `1/256`, `(2,2,6)` `1/2304`, `(2,4,4)` `1/2304`.
   - Negative activity exists in an abstract non-embeddable support (`-1/8`, report; `-1/2` `F=2` amplitude here); no negative lattice-realizable support found. Global `I(A)≥0` for all connected lattice supports remains `OPEN`. No positive nonlocal gas supplies FK/FKG/BL/X_avg; actual-Wilson targets remain `OPEN`.

---

## 1. Exact checks (all in `code/checks.py`, 34 PASS / 0 FAIL, 100.5 s; `logs/checks.log`)

| Section | Check | Result | Label |
|---|---|---|---|
| A | Quaternion `S³` moments → `T`; histogram | 256/256; `{-1/6:8,0:220,1/6:16,1/3:12}` | `PROVED` |
| A | Spin-channel `P0⊗P0+(1/3)P1⊗P1`; projectors ranks | 256/256; traces 1,3; `P0P1=0` | `PROVED` |
| A | Three strand pairings `T=(TA+TB+TC)/6` | 256/256; all `+1/6` | `PROVED` |
| A | Cone `T=(P12+P13+P14)/6`; rank test | 256/256; `rank(P13,P14)=2`, `rank(P12,P13,P14)=3` | `PROVED` |
| A | Four `δ` pairings `(1/3,-1/6,-1/6,1/3)`; rank 4; four-structure formula | 256/256 | `PROVED` |
| B | Racah 6j `-1/3` entries, positive control, scan `1..4`; `-1/2` zero-label entries | `-1/3`; 363/180; 16 `-1/3`; no `-1/2`; labels `0..3`: 181/97, 7 `-1/2` all with 0 | `PROVED` |
| C | `sn_v3` single-plaquette `m=2,4,6`; legacy `m=4,6` | `1,2,5`; `86/27,145/9` | `PROVED`/`AUDIT` |
| C | plane spin-3/2; abstract `F=2` support | `0` vs `2/27`; `-1/2` vs `+1/2` | `PROVED`/`AUDIT` |
| C | weight-14 cycle; all 4888 supports `≤10`; census | `1/2048` vs `43/55296`; 0 diffs; no negative | `PROVED` finite |
| D | S8 `(1/2,1/2),(1,1/2),(1/2,1)`; weight-9/10 leading mixed | `1/128,1/648,1/648`; `1/256,1/1296,1/2304` | `PROVED` finite |
| E | Term trace abstract `F=2` support | `(-1/12,-1/3,-1/12)` total `-1/2`; parity theorem false | `COUNTEREXAMPLE` |
| F | weight-12 on-lattice legacy/corrected difference | `sn_v3=direct=1/2048`, legacy `43/55296`; first difference at weight 12 | `PROVED`/`AUDIT` |

### 1.1 Non-exhaustive search log (`NUMERICAL`, `logs/search_negative.log`)
Random closed `mod-2` supports on `2^4` (XOR of random cube boundaries and coordinate tori, seed 225, 60 s): `400` evaluated supports of weight `11-24`, `400` positive, `0` negative, `124` legacy/corrected differences (all positive in both), `14` timeouts skipped. This is a bounded search, not a proof of global positivity; no negative lattice support was found.

### 1.2 Convention note on spin-channel index pairing
In `link_check.exact_T`, entries are ordered as `∫ U_ab U_cd \overline{U_{fe}}\,\overline{U_{hg}}` (entrywise-conjugate slot order). The positive spin-channel formula is
`T(a,b,c,d,e,f,g,h)=P0(a,c;f,h)P0(b,d;e,g)+(1/3)P1(a,c;f,h)P1(b,d;e,g)`.
Using the naive pairing `(a,c)↔(e,g)` fails on 36/256 index tuples, so any public restatement must state which conjugate indices are paired. The `δ/ε` four-structure formula and three-strand / cone pairings require the same mapping (all pass 256/256 after mapping in `checks.py`).

---

## 2. Reproductivity / files

All under `the working archive`:
- `REPORT.md` (this file)
- `code/checks.py` → `python3 code/checks.py` (34 PASS, 100.5 s; `logs/checks.log`)
- `code/sn_v3.py`, `seamlib.py`, `cone.py`, `check_links.py`, `link_check.py`, `direct_contract.py`, `sn_fast.py`, `spin_amp_multi.py`, `w9_formula.py`, `random_search.py` - copied earlier working reports reference helpers (attribution in headers)
- `code/sixj_scan.py`, `code/sixj_half_search.py` - Racah 6j scans (labels 1..5 and 0..6)
- `code/explore_s8.py`, `code/s8_spin_table.py`, `code/check_w12.py`, `code/search_negative.py`, `code/inspect_s8.py`, `code/probe_T*.py` - working probes
- `logs/checks.log`, `logs/search_negative.log`; `data/supports_2_4_k9.json`, `data/supports_2_4_k10.json` (copied report support lists)
- `tables/` - summary tables (`sixj_summary.csv`, `sign_census_2_4.csv`)

---

## 3. OPEN / blockers

- Global sign `I(A)≥0` for all connected `Z^4` lattice supports/spins/β: `OPEN`; no negative lattice-realizable support found (finite weight `≤10` exhaustive; random weight `11-24` positive).
- All-spin weight-12/14/16 amplitudes, multi-seam recoupling signs, and Z^4 weight-12 seam supports (report data) not re-evaluated here with `sn_v3`: `OPEN`.
- Legacy/corrected differences for weight `≥12` are nonzero (weight-12 example found); any prior earlier working reports/report weight `≥12` fundamental value computed with legacy code should be re-audited with `sn_v3` (`OPEN` audit item; weight `≤10` on `2^4` unaffected).
- Positive nonlocal gas -> coarse boundary PBC/`(B-dom)`/`(SLAB)`/actual-Wilson `(BL)`/`(X_avg)`/`(H2)`/gap: `OPEN`; no fine-to-coarse bridge; no a candidate result.

## 4. Credits

report (corrected `sn_v3.py` evaluator, cone/pairing checks, support data), earlier working reports/earlier working reports (seam/sign analyses), earlier working reports/report (earlier pairing/seam enumerations), report (referee audit confirming report orientation-artifact issues), report (external survey; no external result used as proof). External credit lines in the report README are unchanged; no external code or unlicensed files were copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
