# report - Opening 25: Nonlocal spin-network/loop gas, orientation audit, spin-channel seam positivity, and global sign

**Slot:** report (B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Reproduce:** `cd the working archive && python3 -u checks.py` → `report CHECKS: 126 PASS / 0 FAIL` exact (`logs/checks.log`, ~7-28 s depending on load). Additional bounded scripts: `tensor_conventions.py`, `link_check.py`, `cone.py`, `recompute_s8.py`, `search_E_sign.py`, `probe_calib.py`, `probe_w10.py`, `probe_weight10.py`, `probe_trivalent.py`, `probe_244.py`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `AUDIT`, `OPEN`. Finite exact checks are labeled finite; no actual-4D-Wilson `(BL)`, `(H2)`, mass-gap, or Clay claim is made.

---

## 0. Verdict at a glance

1. **`AUDIT`/`COUNTEREXAMPLE` - report's "S_8 erratum" (`98/6561`) is itself caused by the legacy orientation defect, and is withdrawn.** report's `code/abstract_mult.py` evaluates a closed loop by `q += eps[eid]` without the traversal-direction sign. On the one-plaquette model with four singleton link blocks it returns `86/27` (m=4) and `145/9` (m=6), exactly the legacy `sn_fast` values, instead of the correct Catalan values `2` and `5` (`sn_v3`). Its "direct report" check used the same legacy pairing evaluator. Recomputing the exact 16-pattern Chebyshev table with report's corrected orientation-aware `sn_v3` gives `E(S)=1/16` for every `|S|<=3` and `E(all4)=83/1296`, hence
   `Amp_{S_8}(1,1/2) = E0-4E1+6E2-4E3+E4 = -1/16 + 83/1296 = 1/648`.
   Legacy `abstract_mult.py` reproduces report's table (`97/1296` on four `|S|=2` patterns and all four `|S|=3`; `10721/104976` at `|S|=4`; sum `98/6561`). The report block-gluing formula `Amp_{S_8}(j,k)=min(d_j,d_k)/(d_j^4 d_k^4)` (`d_j=2j+1`) and its positivity for all spins are confirmed; report R11 is retracted.

2. **`AUDIT` - report R7/R10 (F=2/F=3 replication and the "all-fundamental parity theorem") are not valid as stated.** Its abstract F=2/F=3 scans used the same defective evaluator and reported `0` negatives; the corrected evaluator/direct matrix contraction give `-1/2` for the abstract F=2 support `((0,4),(1,6),(2,3,5,7))` (report; rechecked here). Therefore no general termwise `E(m)>=0` theorem for arbitrary square complexes holds. On actual 4D-lattice supports tested with `sn_v3` (2^4 supports weight `<=10`; bounded multiplicity patterns on planes/cubes/S8 in `logs/search_E_sign.log`: plane `m in {1,2}^4` has 2 positive, 14 zero, 0 negative; single plaquette `m=1..6 -> 0,1,0,2,0,5`; cube/S8 probes no negative) no negative `E(m)` was found, but all-order lattice positivity of arbitrary fundamental multiplicities remains `OPEN`.

3. **`PROVED` - exact 6j convention resolution including both `-1/3` and `-1/2`.** Standard Racah 6j on twice-spin labels:
   `{1/2 1/2 1;1 1 1/2}={1/2 1/2 1;1/2 3/2 1}=-1/3`;
   `{1/2 1/2 0;1/2 1/2 0}=-1/2` (the spin-0 channel explains the `-1/2` entry);
   `{1/2 1/2 0;1/2 1/2 1}={1/2 1/2 1;1/2 1/2 0}=+1/2`;
   `{1/2 1/2 1;1/2 1/2 1}=1/6`.
   The four-fundamental recoupling matrix in channels `e,f in {0,1}` is `[[-1/2,sqrt(3)/2],[sqrt(3)/2,1/2]]` (orthogonal/symmetric, `F^2=I`); signs are coupling-tree/basis-phase dependent while `|F_{ef}|^2` is not. Scan on twice labels `1..4` reproduces `363` nonzero / `180` negative exactly; including label `0`: `566` nonzero / `272` negative, `7` entries `-1/2`, `22` entries `-1/3` (all in `checks.py` §C; `sixj_scan.py`, `logs/sixj_scan.log`, `tables/6j_conventions.csv`). Loop weights: `tr(J^q)=2(-1)^{q/2}` for `J=[[0,1],[-1,0]]` (`q=2,4,6,8 -> -2,+2,-2,+2`).

4. **`PROVED` - spin-channel decomposition and all-spin seam positivity (`Ubar` convention made explicit).**
   - Link tensor `T_{abcd;efgh}=∫U_ab U_cd \bar U_ef \bar U_gh dU`. In the entrywise-conjugate convention `\bar U_ef=conj(U_ef)` (report `core_checks.py`), `T^{ew}=P0⊗P0+(1/3)P1⊗P1` (0/256 mismatches), `T^{ew}=(TA+TB+TC)/6` and `T^{ew}=A/3-B/6-C/6+D/3` (0/256 each), with value histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`. In the inverse-matrix convention `\bar U_ef=(U^{-1})_ef=conj(U_fe)` used by `link_check.py`/`sn_v3`, the same identities hold only after swapping barred indices `e<->f, g<->h`; the histogram is identical, and the unswapped report pairing formulas show 36/256 mismatches in that convention (`tensor_conventions.py`, `logs/tensor_conventions.log`, `checks.py` §F). Thus the local sign obstruction in the four-structure display is basis-qualified: `T` is positive in the spin-channel and three-strand-pairing bases, and the genuine sign is the loop sign `2(-1)^{q/2}` / signed 6j recoupling.
   - Torus block (two boundary links): `T_j^{torus}(V)=d_j^{-4} χ_j(V)^2 = d_j^{-4}∑_{s=0}^{2j} χ_s(V)` (all channel coefficients `+d_j^{-4}`); cube block (one boundary link): `T_j^{cube}=d_j^{-4}` constant; a torus block with one boundary link integrated is also `d_j^{-4}` constant (used for weight-10 `(4,6)`). Character identity `χ_j^2=∑_{s=0}^{2j}χ_s` is asserted for `j=0..3` in `checks.py` §C. Gluing two torus blocks along both seam links via `∫_{G^2} f(A1A0)=∫_G f(V)dV` and `∫χ_sχ_t=δ_st` yields
     `Amp_{S_8}(j,k)=d_j^{-4}d_k^{-4}∑_{s=0}^{min(2j,2k)}1 = min(d_j,d_k)/(d_j^4 d_k^4) > 0`
     for all spins. Exact values: `(1/2,1/2)->1/128`, `(1,1/2)->1/648`, `(1,1)->1/2187`, `(3/2,1/2)->1/2048`, `(2,1/2)->1/5000`.
   - Weight-10 single seam `(4,6)`: cube block × integrated-boundary torus block gives `Amp=d_j^{-4}d_k^{-4}>0`; all-fundamental exact `1/256` with `sn_v3`.
   - Weight-10 self-seam `(10,)`: all links degree 2 except one degree-4 link inside a connected support; degree-2 connectivity forces uniform spin `j`, amplitude `d_j^{V-E}>0` (`V-E=-10`), fundamental `d_{1/2}^{-10}=1/1024` (checked exactly). Same uniform-spin formula covers embedded all-degree-2 supports (weight 8: 768, weight 10: 576; plane weight 4 `d_j^-4`, cube weight 6 `d_j^-4`).
   - Weight-9/10 trivalent families: all-fundamental amplitude `0` by parity; recomputed positive mixed leading amplitudes: weight-10 `(2,2,6)` `(2,1,1)=(1,2,1)=1/2304`, `(1,1,2)=1/11664`; `(2,4,4)` `(2,1,1)=1/2304`; `(1,1,4,4)` `(2,2,1,1)=1/256`; weight-9 `(1,3,5)` `1/256,1/1296,1/1296`; `(1,8)` `1/256` (report values rechecked/spot-checked with corrected evaluator; `logs/probe_trivalent.log`, `logs/probe_w10.log`, `logs/probe_weight10.log`, `tables/weight8_10_amplitudes.csv`).

5. **`OPEN` - global sign test `I(A)>=0` for all connected closed supports/all spins/β.** No negative full-spin lattice amplitude was found in weight `<=10` families or probes. Exact finite positive fundamental census through weight 10 on `2^4` (`4888` supports; report corrected census, zero only for odd-degree parity cases) is retained, and report's random/homology search over 3590 mod-2 2-cycles (weight `<=26`) found no negative fundamental amplitude; no all-order lattice positivity proof exists (the report parity proof is invalid). A negative `I(A)` can only come from multi-seam/higher-spin networks (heuristic first candidate class weight `>=16`, e.g. trivalent `(1,5,5,5)`); not found. Even if proved, the positive connected-support gas has no FK/FKG local structure and does not yield uniform-in-`L` `(BL)` or the mass gap (earlier working reports ceilings stand). The report external survey adds no external spin-network/loop-gas input that changes this status.

---

## 1. Orientation-convention audit and retraction of report R7/R10/R11

The corrected evaluator `sn_v3` (report, copied to `code/sn_v3.py`) tracks signed J-edge traversal with a rollback union-find on `Z_4` potentials: traversing an edge backwards contributes `-1` to the loop exponent `q`, and each closed cycle contributes `tr(J^q)=2(-1)^{q/2}`. The legacy pairing loop (used by earlier working reports/report, and reproduced in report `abstract_mult.py`) counts undirected epsilon-edges without direction.

Exact checks (`code/checks.py` §A, §B, §F; `logs/checks.log`):
- one plaquette `m=2,4,6`: `sn_v3 = 1, 2, 5`; legacy `abstract_mult_189` (four singleton link blocks) `= 86/27, 145/9`; legacy `sn_fast` agrees (`86/27, 145/9`).
- abstract F=2 support `((0,4),(1,6),(2,3,5,7))`: direct matrix contraction `-1/2`; legacy pairing loop `+1/2`; corrected `sn_v3` `-1/2`.
- `S_8` 16-pattern Chebyshev table with `sn_v3`: `E(S)=1/16` for all 15 patterns `|S|<=3`, `E(all4)=83/1296`; exact signed sum `1/648`. Direct `amp_spin_labels` with `sn_v3`: `1/128` (all-fundamental), `1/648` at both `(1,1/2)` and `(1/2,1)` (`logs/probe_calib.log`, `tables/s8_16pattern.json`). Legacy table (`97/1296`, `10721/104976`) sums to `98/6561`, exactly report's reported value.
- report's claimed F=2/F=3 `0` negatives, `min=1/3/1/16`, and `918/762048` all-positive matching terms are therefore artifacts of the orientation bug; they must not be cited. report's corrected 12 negative abstract F=2 amplitudes (`8 x -1/2, 4 x -1/3`) and corrected single-plaquette moments `1,2,5` stand. report's parity "proof" of `E(m)>=0` is not a proof; the abstract F=2 counterexample refutes its unrestricted statement.

**Bounded lattice multiplicity test (`search_E_sign.py`, `logs/search_E_sign.log`):** single plaquette `m=1..6 -> [0,1,0,2,0,5]`; plane `2^4` `m in {1,2}^4`: 2 positive, 14 zero, 0 negative; plane one face `m=3`: 4 positive; cube up to two faces `m=2` (22 cases): 1 positive, 21 zero; S8 extra mixed patterns (6 cases): 5 positive, 1 zero; no negative lattice `E(m)` found. This is finite evidence, not an all-order theorem.

## 2. Exact 6j table and convention resolution

`code/sixj_scan.py` implements Racah's sum exactly with rational square roots; `code/checks.py` §C asserts all values below and scans.

| symbol (standard Racah `{a b c; d e f}`) | twice-spin labels | exact value |
|---|---|---:|
| `{1/2 1/2 1; 1 1 1/2}` | `(1,1,2,2,2,1)` | `-1/3` |
| `{1/2 1/2 1; 1/2 3/2 1}` | `(1,1,2,1,3,2)` | `-1/3` |
| `{1/2 1/2 0; 1/2 1/2 0}` | `(1,1,0,1,1,0)` | `-1/2` |
| `{1/2 1/2 0; 1/2 1/2 1}` | `(1,1,0,1,1,2)` | `+1/2` |
| `{1/2 1/2 1; 1/2 1/2 0}` | `(1,1,2,1,1,0)` | `+1/2` |
| `{1/2 1/2 1; 1/2 1/2 1}` | `(1,1,2,1,1,2)` | `+1/6` |

Recoupling matrix entries `F_{ef}=sqrt((2e+1)(2f+1)){1/2 1/2 e; 1/2 1/2 f}` for `e,f in {0,1}`: `F=[[-1/2,sqrt(3)/2],[sqrt(3)/2,1/2]]`, `F^T=F`, `F^2=I`. The sign of `F_{00}=-1/2` and of the `-1/3` entries depends on the coupling-tree/basis phase convention; magnitudes squared are invariant. The `-1/2` entry is not a third obstruction beyond `-1/3`: it is the spin-0 channel of the same 4-fundamental recoupling. Scan labels `1..4`: `363` nonzero, `180` negative (matches earlier working reports); labels `0..4`: `566` nonzero, `272` negative, `7` of value `-1/2`, `22` of value `-1/3`.

## 3. Spin-channel decomposition, seam positivity, weight-8/10 amplitudes

Exact link tensor check (`code/checks.py` §F, 256/256 entries; `tensor_conventions.py`, `link_check.py`, `logs/tensor_conventions.log`, `logs/link_check.log`): in the entrywise-conjugate convention (`bar = entrywise conjugate`) with `P0(a,c;e,g)=1/2 epsilon_ac epsilon_eg`, `P1=delta_ae delta_cg-P0`,
`T^{ew}_{abcd;efgh}=P0(a,c;e,g)P0(b,d;f,h)+(1/3)P1(a,c;e,g)P1(b,d;f,h)`, coefficients `+1,+1/3`; and `T^{ew}=(1/3)A-(1/6)B-(1/6)C+(1/3)D=(1/6)(TA+TB+TC)`, histogram `{-1/6:8,0:220,1/6:16,1/3:12}`. In the inverse-matrix convention `Ubar_ef=conj(U_fe)` used by `sn_v3`/`link_check`, `T^{inv}_{abcd;efgh}=T^{ew}_{abcd;f e h g}`, so the same decompositions hold with `e<->f, g<->h` swapped on the barred slots; the histogram is identical. Hence the local no-go is basis-qualified: the single-link spin-channel decomposition is positive, while global recoupling signs are `6j` basis-change signs (`-1/3,-1/2`) and closed-loop signs `tr(J^q)=2(-1)^{q/2}`.

**Torus-block spin-channel derivation (short proof):** gauge-fix the two boundary links of a `2x2` torus block to `A0=1, A1=V`; integrating the four interior link variables and using `∫chi_j(X)chi_j(XW)dX=chi_j(W)/d_j` and the class average `∫chi_j(V h E h^{-1})dh=chi_j(V)chi_j(E)/d_j` gives `T_j(V)=d_j^{-3}chi_j(V)∫dE chi_j(E)chi_j(EV^{-1})=d_j^{-4}chi_j(V)^2`. Since `chi_j^2=sum_{s=0}^{2j} chi_s`, all channel coefficients are `d_j^{-4}>0`. Gluing two blocks: `∫dA0 dA1 T_j(A1A0)T_k(A1A0)=∫_G T_j(V)T_k(V)dV` (Haar product is Haar) `=d_j^{-4}d_k^{-4}(min(2j,2k)+1)`. This proves all-spin positivity `Amp_{S_8}(j,k)=min(d_j,d_k)/(d_j^4 d_k^4)>0` and confirms `1/648` at `(1,1/2)`. Integrating one boundary link of a torus block gives `d_j^{-4}∫chi_j(X)^2 dX=d_j^{-4}` (constant), which gives the weight-10 `(4,6)` single-seam formula `d_j^{-4}d_k^{-4}>0`.

**Weight-8/10 support census (`2^4` closed connected supports; `classify_supports.py`, `checks.py` §D):** weight 4: 24 planes; weight 6: 64 cubes; weight 8: 96 torus seams + 768 embedded; weight 9: 384 `(1,3,5)` + 192 `(1,8)` trivalent books; weight 10: 96 `(1,1,4,4)` + 768 `(2,2,6)` + 384 `(2,4,4)` trivalent + 768 `(4,6)` single seam + 768 `(10,)` self-seam + 576 embedded = 3360; total 4888. Exact amplitude forms/values are in `tables/weight8_10_amplitudes.csv`; all listed values are positive. `(4,6)` exact fundamental `1/256` and `(10,)` `1/1024` recomputed with `sn_v3` (`checks.py` §D); `(2,2,6)` `(2,1,1)=(1,2,1)=1/2304`, `(1,1,2)=1/11664`; `(2,4,4)` `(2,1,1)=1/2304`; `(1,1,4,4)` `(2,2,1,1)=1/256` (corrected evaluator; `checks.py` §E checks the first four fast samples, `logs/probe_trivalent.log` records the 293 s `(1,1,2)=1/11664` run; heavy higher-spin runs are bounded and not rerun in `checks.py`).

**Global sign status:** `I(A)=sum_{spin} (prod t_j) Amp_A({j})` with `t_j(beta)>0` for beta>0. All exact all-fundamental lattice amplitudes through weight 10 on `2^4` are nonnegative (`4888` supports, report corrected census; zero only for odd-degree parity cases). Full-spin positivity is proved for weight 4, 6, all embedded, weight-8 torus seams, weight-10 `(4,6)` and `(10,)`; trivalent weight-9/10 families have positive checked leading/higher mixed amplitudes but no general all-spin proof. A negative full-spin lattice amplitude was not found. Global `I(A)>=0` remains `OPEN`; any counterexample must be multi-seam/higher-spin (heuristic candidate class weight `>=16`, e.g. `(1,5,5,5)`).

## 4. Files, logs, reproducibility

All under `the working archive`:
- `REPORT.md` (this report); `tables/weight8_10_amplitudes.csv`, `tables/6j_conventions.csv`, `tables/s8_16pattern.json`.
- `code/checks.py` → `logs/checks.log` (`report CHECKS: 126 PASS / 0 FAIL`, ~7 s); `code/sixj_scan.py`; `code/sn_v3.py`, `seamlib.py`, `sn_fast.py`, `link_check.py`, `cone.py`, `tensor_conventions.py`, `direct_contract.py` (corrected evaluation/audit; credit report); `code/abstract_mult_189.py` (copied report evaluator for audit counterexample).
- `code/recompute_s8.py` → `tables/s8_16pattern.json` (v3 and legacy 16-pattern table); `code/probe_calib.py` → `logs/probe_calib.log`; `code/probe_w10.py` → `logs/probe_w10.log`; `code/classify_supports.py`, `describe_support.py`, `high_links.py`, `probe_weight10.py`, `probe_trivalent.py`, `probe_244.py`, `search_E_sign.py`, `recompute_samples.py`, `dbg_F.py`, `dbg_tensor.py`, `run_desc.py`, `probe_small.py`.
- logs: `checks.log`, `sixj_scan.log`, `tensor_conventions.log`, `link_check.log`, `cone.log`, `search_E_sign.log`, `probe_weight10.log`, `probe_trivalent.log`, `probe_244.log`, `probe_calib.log`, `probe_w10.log`, `recompute_samples.log`.

## 5. Open items / blockers

- `OPEN`: all-order/all-spin global sign `I(A)>=0` for every connected closed support (or a certified negative full-spin lattice support); weight-9/10 trivalent all-spin positivity beyond checked assignments; multi-seam weight `>=16` negative-amplitude search.
- `OPEN` (unchanged): lattice fundamental multiplicity positivity `E(m)>=0` for all multiplicities/supports (abstract counterexamples exist).
- No actual-Wilson `(BL)/(X_avg)/(H2)` or mass-gap input produced; Opening 25 remains structural/classification, not a Clay route.

## 6. Credits / integrated context

- report corrected orientation-aware evaluator `sn_v3` and abstract F=2 counterexamples (primary basis); report torus/cube block-gluing formulas; report/190 basis and 6j audits; report code audited and corrected here (its `abstract_mult.py` legacy defect refuted; its entrywise-conjugate link-tensor convention reconciled with the inverse-matrix convention).
- report external survey: no new external rigorous spin-network/loop-gas/mass-gap input; constructive-RG/loop-gas/random-cluster analogies remain external context; all external 4D weak-coupling targets remain `OPEN` (no overclaim; conditional/AI/unrefereed items not used as proofs).
- License/credit constraints noted per report README; no external files copied, only internal report code with attribution.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
