# report - E2 Exploit-Bridge, Opening 25: Nonlocal spin-network/loop gas and global sign

**Slot:** report (E2 Exploit-Bridge) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `AUDIT`, `QUOTE`, `OPEN`. Finite-torus/algebra statements are distinguished from actual 4D SU(2) Wilson claims throughout. **No breakthrough claim is made; Clay problem remains OPEN.**

---

## 0. Verdict at a glance

1. **Orientation conventions resolved (`AUDIT`/`PROVED`).** The earlier working reports/report pairing-loop evaluator (`spin_amp_multi` / `seamlib.amp_fundamental`) is orientation-buggy; report's `sn_v3` is the corrected evaluator. Independently, earlier working reports's `eval_multi_fast` is **also orientation-aware**: it stores `pair_orient=+1/-1` per directed slot and accumulates signed `q`. It reproduces `direct_contract`, `sn_v3`, and exact Racah moments on every tested support, including the first legacy-difference support at weight 14 (`direct = sn_v3 = eval_multi_fast = 1/2048`; legacy `sn_fast = 43/55296`) and a weight-16 support (`1/32768`). **Consequence:** report's β¹⁴ orbit tables (`fund_orbit_amps14.json`, `mixed_orbit_amps14.json`) are **not** contaminated by the legacy orientation bug; earlier working reports/report legacy values at mixed spins or seam-heavy weights ≥14 must not be used without `sn_v3` re-evaluation.
2. **`-1/2` is not a 6j here (`PROVED` exact).** In the standard Racah convention the small negative 6j entries are `-1/3`: `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3`, positive control `{1/2 1/2 1; 1/2 1/2 1} = 1/6`; among twice-spins `1..4`, `180/363` nonzero 6j are negative and exactly `16` equal `-1/3`. An exhaustive exact squared-value scan for twice-spins `1..6` finds **no 6j equal to `-1/2` (or `+1/2`)**. The values `-1/2` and `-1/3` in report's abstract `F=2` support census are closed-support **amplitudes** (e.g. support `((0,4),(1,6),(2,3,5,7))`: true direct `-1/2`, legacy `+1/2`), not single 6j symbols. Those abstract negative supports are non-lattice-embeddable (every pair of plaquettes shares `≥3` links, whereas distinct lattice plaquettes share at most `2` links on `2^4` and at most `1` for `L≥3`).
3. **Spin-channel/seam positivity and block gluing (`PROVED`).** Exact `SU(2)` seam tensor identities hold entrywise on `2^8` tuples:
   `T = (1/6)(P12+P13+P14) = P0⊗P0 + (1/3) P1⊗P1`, with all three strand-pairing weights `+1/6` and both channel weights positive; `P12 ∉ span(P13,P14)` (rank `3` vs `2`). The real sign obstruction is signed loop closure `tr(J^q)=2(-1)^{q/2}`. **Transferable block lemma:** a seam block with one external boundary link has constant block integral (endpoint gauge invariance); gluing gives weight-8 seam `Amp_{j,k}=min(d_j,d_k)/(d_j^4 d_k^4)>0`, two-cube seam `d_j^{-4}d_k^{-4}>0`, and weight-10 class `(4,6)` `Amp_{a,b}=d_a^{-4}d_b^{-4}>0` **for all spins**. This upgrades the weight-10 class `(4,6)` grid check to an all-spin `PROVED` formula. For weight-10 class `(10,)` (one degree-4 link, all other 18 links degree-2, connected through degree-2 links), degree-2 Schur freezing proves uniform spin and off-diagonal amplitudes `=0`; diagonal `Amp(a,a)=d_a^{-10}` is exact for `a=1,2,3` (`1/1024, 1/59049, 1/1048576`), general-`a` proof is `PROOF SKETCH WITH GAPS` (formula `d_a^{-10}>0`).
4. **Global sign census extended to weight 14 (`PROVED` finite exact).** Using the report orientation-aware orbit tables (2⁴ torus): **575/575 fundamental orbits are strictly positive**, counts by weight `(4,6,8,10,12,14) = (1,1,7,10,135,421)`; **243 mixed orbits have 193 positive, 50 zero, 0 negative**. These cover all parity-allowed spin-labelled patterns of cost `≤14` on `2^4`. This extends the verified positive frontier from report's weight `≤10` census to complete weight `≤14` fundamental + cost-`≤14` mixed amplitude positivity. **No negative lattice-realizable spin amplitude or `I(A;β)<0` was found.** Additional random search over `65` connected closed even supports on `2^4` and `521` on `3^4` (weights 10-20, matching-cost bounded) found **0 negatives** (`NUMERICAL`). Global `I(A)≥0` remains `OPEN`.
5. **Canonical signed gas and constant budget (`PROVED` algebra + `NUMERICAL` root).** With `hβ(U)=wβ(U)/c0(β)-1`, the exact support gas is
   `Z({u})=∑_{link-disjoint families F} ∏_{A∈F} u_A I(A)`, `I(A)=∫∏_{p∈A}hβ(U_p)dU`; link-connected components factor, and a positive connected-support gas exists **iff** `I(A)≥0` for every link-connected closed support. For the canonical positive gas, the crude Kotecký-Preiss window `20 e² h_max(β)<1`, with `h_max(β)=β e^β/(2 I_1(β))-1`, is `β<β_KP=0.006749667119…` (`NUMERICAL` root, exact equation). This is far below the R12 strong-coupling frontier (`β_W≤0.3637` conditional / `0.539` hybrid) and continuum tuning (`β_k≈0.2575k`), so even a proof of global positivity moves no Wall-I/R12 target via this crude gas.
6. **Bridge verdict.** The transferable output to downstream targets is: (i) corrected orientation-aware evaluator conventions and a clean `6j`-vs-amplitude separation; (ii) exact block-gluing/single-boundary-link and degree-2 spin-freezing lemmas that turn several seam positivity checks into all-spin proofs; (iii) the complete weight-≤14 finite sign census; (iv) the exact necessary-and-sufficient `I(A)≥0` characterization and explicit KP constant budget `β_KP≈0.00675`. **What does not move:** no actual-Wilson `(BL)`, `(X_avg)`, `(H2)`, or mass-gap target is proved or refuted unconditionally; a positive connected-support gas (even if global positivity holds) has no local FK/FKG/domain-Markov structure and cannot supply uniform-in-`L` absolute `(BL)` (report no-go, report ceiling) or reach tuning.

---

## 1. Orientation audit: which evaluators are safe?

### 1.1 Legacy defect and corrected evaluator (`AUDIT`/`PROVED`)
Convention: at a link with `m=2n` fundamental slots, perfect matchings carry weight `1/(n+1)!`; an `ε=1` (`J`) edge is antisymmetric, so traversing it backwards contributes `-1` to the loop exponent `q`; a loop with `q` even contributes `tr(J^q)=2(-1)^{q/2}`, and `0` for `q` odd. The legacy pairing-loop walk counted `|ε|` without direction. Exact checks (`logs/bridge_checks.log`; report `logs/checks.log`):

| test | corrected (`sn_v3`/`direct`) | legacy (`sn_fast`/`seamlib`) |
|---|---:|---:|
| single plaquette `m=2,4,6` | `1, 2, 5` | `1, 86/27, 145/9` |
| 4-plaq plane with one spin-3/2 | `0` (Schur) | `2/27` |
| abstract `F=2` support `((0,4),(1,6),(2,3,5,7))` | `-1/2` | `+1/2` |
| weight-14 cycle `(0,12,13,37,48,52,60,61,63,64,65,69,85,89)` | `1/2048` | `43/55296` |
| weight-16 support `(4,10,16,21,22,23,28,39,40,45,47,54,66,67,69,91)` | `1/32768` | (not quoted) |
| all 4888 connected supports weight `≤10` on `2^4` | `1/2048`-type agreement with legacy: `0` diffs | same |

### 1.2 `eval_multi_fast` (earlier working reports) is orientation-aware (`PROVED`)
Inspection of `the working archive` shows it stores `pair_orient[u]=1`, `pair_orient[v]=-1` for every `J`/`ε` pair and accumulates `q += e * pair_orient[cur]` around each cycle, multiplying `sgn`; this is the same signed orientation convention as `sn_v3`/`direct_contract`. Exact tests:
- weight-14 cycle: `direct_amp = sn_v3 = eval_multi_fast = 1/2048`;
- weight-16 support: `direct_amp = sn_v3 = eval_multi_fast = 1/32768` (report orbit check covers all 575 fundamental orbit reps with `eval_multi_fast`; no negatives).
- Plaquette ordering between `seamlib.build_torus((2,2,2,2))` and report `lattice.build((2,2,2,2))` is identical (`base`/`dirs` check passes).

**Impact statement:** report `fund_orbit_amps14.json` and `mixed_orbit_amps14.json` are valid corrected-orientation data; the legacy orientation defect does **not** invalidate them. Conversely, any earlier working reports/report legacy fundamental/mixed table at seam-heavy weights where the legacy loop can differ (first at weight 14) must be treated as unverified until recomputed with `sn_v3`/`direct_contract`/`eval_multi_fast`. report's weight-≤10 one-seam weight-12 values are in the verified agreement range per report, but its higher-weight sheet-pairing values should not be mixed with seam-heavy tables without this audit.

---

## 2. Exact 6j negatives vs closed-support amplitudes (`PROVED`)

Using exact Racah sums (squared values in `Fraction`, sign from Racah sum) on twice-spin labels:
- `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3`; positive control `{1/2 1/2 1; 1/2 1/2 1} = +1/6`.
- Twice-spins `1..4`: `363` nonzero, `180` negative, `16` equal `-1/3`. `sixj_scan.py` (log `logs/sixj_scan.log`): twice-spins `1..4`: nonzero `363`, negative `180`; `1..5`: `1121/580`; `1..6`: `2843/1403`; **no 6j has squared magnitude `1/4`** for labels `1..6`, i.e. no 6j equals `-1/2` (or `+1/2`) in this range.
- report abstract `F=2` seam census: `238` supports, `12` negative amplitudes (`8×-1/2`, `4×-1/3`), `16` zero, `153` changed legacy values; exact example `((0,4),(1,6),(2,3,5,7))`: direct `-1/2`, legacy `+1/2` (independent quaternion MC `-0.50085±0.00164` in report). These amplitudes arise from a closed contraction of four link tensors (multiple 6j sums), not from a single 6j entry; no lattice-embeddable support realizes them (incidence obstruction: lattice plaquettes share at most `1` link for `L≥3` and at most `2` on `2^4`).

**Convention resolution:** the task phrase “exact 6j negative entries `-1/3` and `-1/2`” mixes two objects. Correct statement: negative local 6j entries include `-1/3` (and `180/363` of small nonzero 6j are negative); `-1/2` is the all-fundamental amplitude of an abstract non-embeddable `F=2` support, not a 6j. Both originate in the same signed `ε`/recoupling structure, but only the former is a local recoupling coefficient.

---

## 3. Spin-channel decomposition, seam positivity, weight-8/10 amplitudes

### 3.1 Exact local identities (`PROVED`, 256/256)
With `P12=δ_{ae}δ_{cg}δ_{bf}δ_{dh}`, `P13=δ_{ag}δ_{ce}δ_{bf}δ_{dh}`, `P14=δ_{ag}δ_{ce}δ_{bh}δ_{df}` (or equivalently the three strand pairings), exact quaternion/quaternion-moment contraction gives
`T = (1/6)(P12+P13+P14)` entrywise; all three pairing weights are `+1/6>0`; `P12 ∉ span(P13,P14)` (verified rank `3` vs `2`). In the channel basis `P0,P1`:
`T = P0⊗P0 + (1/3) P1⊗P1`, both positive. Thus the negative four-structure coefficients `(1/3,-1/6,-1/6,1/3)` are pairing-basis artifacts; the genuine sign is the signed loop closure `tr(J^q)=2(-1)^{q/2}` (negative for `q≡2 mod 4`) or recoupling 6j signs.

### 3.2 Transferable block-gluing lemma and all-spin formulas (`PROVED`)
**Lemma (single-boundary-link constancy).** Let a block `B` of spin-`j` plaquettes have exactly one external link variable `U` (with its two endpoints appearing only in the block and `U`), all other links integrated. Gauge transformations `U↦g_a U g_b^{-1}` at the two endpoints leave the block integral invariant; hence `T_B(U)` is constant on `SU(2)`. Its value is the closed-block amplitude at `U=1`, i.e. `d_j^{V_B-E_B}` for a closed manifold block (`d_j=2j+1`). For two blocks glued along one link, `Amp=T_B T_{B'}` (normalized Haar integral of constants).

Applications:
- **Plane/torus block** (`4` plaquettes, `V=4,E=8,V-E=-4`): `T_j^plane(U)=d_j^{-4}`; gluing two planes along a link gives weight-10 class `(4,6)` with cube block `d_b^{-4}`: `Amp_{a,b}=d_a^{-4}d_b^{-4}` for all spins `a,b`. Exact grid in `logs/bridge_checks.log` matches `(1,1),(1,2),(2,1),(2,2)` (`1/256,1/1296,1/1296,1/6561`), and report log `w10_4_6.log` matches through `a,b≤3`.
- **Cube block** (`6` plaquettes, `V=8,E=12,V-E=-4`): `T_j^cube(U)=d_j^{-4}`; two-cube seam `Amp=d_j^{-4}d_k^{-4}>0` all spins.
- **Weight-8 `2^4` torus seam** (two 2-tori sharing two seam links) has exact all-spin formula `Amp_{j,k}=\min(d_j,d_k)/(d_j^4 d_k^4)>0` (report block derivation using `T_j^torus(V)=d_j^{-4}χ_j(V)^2` and character orthonormality; table `1/128,1/648,1/2187,...`).
- **Weight-10 class `(10,)`**: support `(0,1,3,12,27,37,39,49,61,63)` has profile `18` degree-2 links + one degree-4 link, and all plaquettes connected through degree-2 links. Every degree-2 link has Schur orthogonality `∫D^a(U)⊗D^b(U^{±1})∝δ_{ab}`, forcing uniform spin `a` on all 10 plaquettes; hence all off-diagonal spin amplitudes vanish (`PROVED`; checked mixed sample `=0`) and diagonal exact values are `1/1024,1/59049,1/1048576` for `a=1,2,3`. General-`a` closed form `Amp(a,a)=d_a^{-10}` is `PROOF SKETCH WITH GAPS` (exact for `a≤3`; not needed for the finite positivity claim below except for higher-spin tail).
- **Weight-8/10 all-spin status:** weight-8 embedded/planes/cubes and weight-8 seam supports have all-spin positivity `PROVED`; weight-10 even-degree supports split `576` embedded all-degree-2 (`PROVED` all spins) + `768` class `(4,6)` (`PROVED` all spins here) + `768` class `(10,)` (all-spin positivity follows if `d_a^{-10}` formula holds; exact a=1,2,3 and spin-freezing offdiag; label `PROVED-CONDITIONAL` on general-a identity / `PROOF SKETCH`). Thus **all weight ≤8 supports and 1344/2112 weight-10 even supports have all-spin positivity PROVED**, and all 2112 weight-10 even supports pass all-spin checks on computed grids; odd-degree weight-10 families `(1,1,4,4)`, `(2,2,6)`, `(2,4,4)` have positive leading mixed amplitudes as in report (`1/256`, `1/2304`, `1/2304`) but no exhaustive all-spin proof here.

---

## 4. Weight-8/10/12/14 amplitudes and global sign census

### 4.1 Complete weight≤14 orbit census on `2^4` (`PROVED` finite, read from report orientation-aware data)
`fund_orbit_amps14.json`: `575` fundamental orbit representatives (covering all parity-even connected closed supports with root-containing orbits through weight `14`), weights `(4,6,8,10,12,14)` counts `(1,1,7,10,135,421)`, **all amplitudes `>0`** (none zero, none negative). `mixed_orbit_amps14.json`: `243` mixed-spin orbit reps (all parity-allowed patch-uniform labels of cost `≤14`): `193` positive, `50` zero, **`0` negative**. Together with report's:
- weight `9` odd supports: fundamental amplitude `0` by parity; living families `(1,3,5)` and `(1,8)` have exact positive mixed amplitudes and `I_β(A)>0` for all `β>0` (exact factorization);
- weight `10` odd families `(1,1,4,4)`, `(2,2,6)`, `(2,4,4)`: leading mixed amplitudes `1/256`, `1/2304`, `1/2304` positive;
- weight `14` first orientation-difference cycle: corrected `1/2048>0`; weight-16 support `1/32768>0`;
the finite exact sign census now has **no negative spin-labelled amplitude for any support on `2^4` of weight `≤14` and any allowed label of cost `≤14`**, and no negative fundamental amplitude for all parity-even supports through weight `14`.

### 4.2 Search beyond weight 14 / larger torus (`NUMERICAL`, `OPEN`)
`code/search_negative.py` samples connected closed even-degree supports as XORs of cube boundaries/coordinate tori and evaluates exact fundamental amplitudes with `direct_contract` (matching-cost capped at `300`):
- L=2 seed 2: `65` evaluated supports of weights `10..20` (including `w14:8,w16:15,w18:21,w20:9`), `0` negatives; exploratory first run added `3` supports (weights 10,16,30), `0` negatives;
- L=3 seeds 3,4: `521` evaluated supports of weights `10..20`, `0` negatives.
Combined with report's `3590` random/homology cycles (weight≤26) and exhaustive `2^4` weight≤14, **no lattice-realizable negative activity is known**. `OPEN`: existence of a lattice-embeddable connected support with `I(A;β)<0` for some `β>0` (or negative leading spin amplitude).

---

## 5. Canonical signed gas, equivalence, and constant budget

### 5.1 Exact support gas and equivalence (`PROVED`)
With `wβ(U)=e^{(β/2)ReTr U}=c0(β)(1+hβ(U))`, `c0(β)=2I1(β)/β`, `hβ(U)=Σ_{j>0} t_j χ_j(U)`, `t_j=(2j+1)I_{2j+1}(β)/I1(β)>0`:
```
Z_Λ({u}) = ∫∏_{p∈Λ}(1+u_p hβ(U_p)) dU = Σ_{A⊂Λ} u_A I(A),
I(A) = ∫∏_{p∈A} hβ(U_p) dU = Σ_{spin labels} (∏_p t_{j_p}) Amp_A({j_p}).
```
If `A=A1⊔A2` with no shared link, `I(A)=I(A1)I(A2)` (checked exact on disjoint planes). Therefore
```
Z_Λ({u}) = Σ_{families F of pairwise link-disjoint link-connected closed supports} ∏_{B∈F} u_B I(B)
```
is an exact gas with nonlocal weights `I(B)`. **Positive connected-support gas exists iff `I(B)≥0` for every link-connected closed support `B`** (necessity by coefficient extraction; sufficiency by the displayed expansion). This upgrades “necessary sign test” to exact characterization.

### 5.2 Kotecký-Preiss constant budget (`NUMERICAL` root; exact algebra)
At each plaquette there are `4` links and at most `5` other incident plaquettes per link in 4D, so at most `20` continuations; with maximum activity `h_max(β)=e^β/c0(β)-1=β e^β/(2 I1(β))-1`, the standard KP tree/graph condition `20 e² h_max(β)<1` gives a convergent positive cluster expansion for the canonical gas. Solving `20 e² h_max(β)=1` gives
`β_KP = 0.006749667119…` (`h_max(β_KP)=6.766764161831×10^{-3}`).
This is a valid explicit window for the canonical positive gas (conditional on all `I(B)≥0`), but it is **~`54×` below the R12 conditional frontier `0.3637`** and **~`80×` below the hybrid `(G2-rest)` frontier `0.539`**, and far below tuned `β~2.2`. The budget is therefore transferable only as a crude existence/uniqueness window, not as a route to Wall-I/R12 targets.

### 5.3 What downstream target moves?
| Downstream target / opening | Exact implication from this slot | Limit / verdict |
|---|---|---|
| R6 `(CF)_SN`, positive dual spin-network gas | Orientation-safe `sn_v3`/`eval_multi_fast` + block lemmas + weight≤14 census show finite positivity of all tested connected activities; if `I(B)≥0` everywhere, absolute-value and signed KP norms coincide and the canonical gas is positive. | Global `I(B)≥0` is `OPEN`; even then no local FK/FKG/domain-Markov, no uniform-in-`L` absolute `(BL)` (report no-go), no tuning coverage. `(CF)_SN` remains `OPEN` as a quantitative recoupling bound. |
| mass-gap routeI `(BL)/(X_avg)/(H2)` | None unconditionally. Positive gas only yields nonlocal support-gas cluster expansion / exponential decay at `β<β_KP≈0.00675`; relative `(X_avg)` needs boundary/slab/cross-term inputs not supplied by sign positivity. | Actual-Wilson `(BL)`, `(X_avg)`, `(H2)` remain `OPEN`; no a candidate result. |
| R12 non-KP/strong-coupling frontier | Supplies exact all-spin positivity certificates for weight≤10 even families (class (4,6) upgraded to `PROVED`) and finite sign census through weight14. | Crude KP gas window `0.00675` adds nothing to `β_W≤0.3637/0.539` frontier. |
| Opening 25 global sign test | Weight≤14 complete fundamental + cost≤14 mixed amplitude census positive; abstract `F=2` negatives non-embeddable; exact 6j/amplitude distinction and orientation audit. | No lattice negative `I(A)β<0` found → global positivity still `OPEN`. |

---

## 6. Reproducible checks and files

Run from `[redacted]/yang-mills`:
```
python3 the working archive | tee the working archive
# -> 22 PASS / 0 FAIL
python3 the working archive | tee the working archive
python3 the working archive 3 4 50000 25 | tee the working archive
```
Files in this slot:
- `REPORT.md` - this report.
- `code/bridge_checks.py` - 22 exact checks (orientation, seam identities, 6j, abstract F2, report census, weight-10 block formulas, KP root); `logs/bridge_checks.log`.
- `code/sixj_scan.py` - exact 6j sign/squared-value scan through twice-spins 6; `logs/sixj_scan.log`.
- `code/struct_w10.py`, `code/w10_grid.py`, `code/test_amps.py`, `code/test_evalmulti.py`, `code/inspect_w3299.py` - structural/data audit helpers used in §1-§4.
- `code/search_negative.py` - bounded random closed-support sign search; logs under `logs/`.

**Credit/lineage:** internal campaign work only: report corrected orientation evaluator and sign census; report/184/185/186/187/188/189/190 opening-21 reconciliation and block formulas; report graph enumeration through area 14 (data reused read-only, orientation-aware evaluator confirmed here); report `eval_multi_fast`/lattice conventions; earlier working reports/report consumer-chain ceilings quoted as prior results. No external new result is claimed; no unlicensed external files copied. Public text should cite report, report, report and this report under campaign provenance.

## 7. OPEN / blockers
1. **Global sign test:** prove `I(A;β)≥0` for all link-connected closed supports on `Z^4`/small tori, or exhibit a lattice-embeddable connected support with `I(A;β)<0` (negative basic or mixed amplitude / all-spin sum). All tested through weight14 and random up to weight20 are nonnegative.
2. **All-spin closure for weight-10 class `(10,)`** (general-`a` proof of `d_a^{-10}`) and odd-degree weight-10/12 families; mixed-spin exhaustive tails beyond cost 14.
3. **No actual 4D SU(2) Wilson theorem** follows: `(CF)_SN`, uniform/relative `(BL)`, `(X_avg)`, `(H2)`, mass gap all remain `OPEN`; Clay problem `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
