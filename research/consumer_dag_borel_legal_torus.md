# Consumer-DAG cut theorem for the exact series, Borel and legal-torus results to actual-Wilson H2, O4c and mass-gap route/II

## Integrator card

- **Exact claims / labels:**
  - `PROVED` (finite graph/DAG theorem; pure stdlib exact audit, 65 PASS / 0 FAIL): the consumer support DAG on 36 nodes is acyclic, and **no support path from any finite/proved series/Borel/legal-torus result reaches any actual-Wilson target** without passing through named `OPEN` hypothesis nodes. The minimal open frontier separating the series/Borel/legal-torus sources from all actual-Wilson targets is `{H_B0_B3, H_BR, H_C1, H_C2, H_SCW, H_H1, H_EXIST, H_FTW, H_O4C, H_HIST, H_EXO, H_WI_OTHER}`.
  - `PROVED` (exact finite algebra/arithmetic): corrected cost≤16 series and Borel jet; corrected-partial cost≤18 jet excluding cost-18 even-spin insertions; corrected cost≤16 Borel leading-log numerator `10,477,264` and Stokes leading magnitude `20,954,528`; area-18 `A18=41081/16384`; cost-20 mixed families `C=35/216`, `D=27/1024`; `c_*=3π²/11=2.691710291206…`; `s=11 log2/(3π²)=0.257511806833…`; legal-torus finite exclusion constants; exact flat-cyclic boundary `D(1027)>2/137>D(1028)`.
  - `PROVED` (finite obstruction, termwise only): every known finite-support graph term through corrected cost 16 has `t=2` log numerator of one sign, total `K=10,477,264>0`; the termwise graph Borel series therefore has radius `2<c_*` and cannot by itself supply the dyadic `c_r>c_*` remainder. This does **not** refute actual `(H2)`.
  - `PROVED-CONDITIONAL` (quoted bridge algebra packaged with all hypotheses explicit): `(B0)+(B1)-(B3)+B-R+(C1*)+(C2*)` can give at most a Borel-transseries `(H2)_diag` tail on one tuned dyadic line; `SC-W*+(H1)` gives `(H2)_diag`; adding existence/regularity gives diagonal `BP` and the continuum gap; `FT-W*` plus `(H2)/BP_loc` gives mass-gap route `E`; `LOC2*` gives `(O4c)`.
  - `OPEN`: every actual 4D SU(2) Wilson target - legal-torus noncentral/complex `2∈V_crit(L)`, `(H2)_diag`, `BP_loc`, mass-gap route `E/FVC/(B*)`, principal-box inputs, `(O4c)`, `c2^∞=B_L`/`B_eff`, constructive existence, mass gap. No Clay statement is proved or refuted.
- **Scope:** exact finite strong-coupling graph/spin-network algebra on the fine 4D torus, formal `1/β` Borel algebra, finite-group/constrained pure-link separators, and a finite implication-graph theorem. None is an actual finite-β 4D SU(2) Wilson theorem.
- **Key constants:** corrected cost≤16 jet `(Q0,Q1,Q2)=(-10,477,264,-457,158,936,-4,768,567,617)`, `G0=342,938`, `G1=-8,234,652`, Stokes ratio `57,144,867/2,619,316`; corrected-partial cost≤18 `Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597`, `G0=1,000,234`, `G1=-25,981,644`, Stokes ratio `203,557,551/8,534,980`, leading magnitude `68,279,840`; corrected-partial β18 `-8,580,682,517/547,930,452,787,200`; `c_*=3π²/11`, `s=11 log2/(3π²)`, `2^{40(1-2/c_*)}=1242.5769…`.
- **Files:** `REPORT.md`; `checks.py` → `checks.log` (pure Python 3 stdlib, exact `Fraction`, deterministic, **65 PASS / 0 FAIL**).
- **One-line public summary:** The exact-series, Borel and legal-torus results leave every actual-Wilson target behind a named open hypothesis frontier; the only rigorous Borel consequence is a termwise `t=2<c_*` obstruction and a conditional tail route requiring six explicit missing inputs.
- **Opening exploited:** the corrected connected-odd series/jet audit (missing even-spin faces and its exact jet shifts), the character/planar Borel tower and legal-torus finite exclusions, and the repaired mass-gap route/II separator/conditional bridge chain, combined into one consumer DAG with exact constants.
- **Ledger item moved:** Borel/legal-torus consequences for actual-Wilson H2/O4c/mass-gap routeI moved from unspecified `OPEN` to a certified consumer-DAG cut verdict: exact finite obstructions and conditional bridges isolated; all actual-Wilson targets remain `OPEN` with the minimal missing-hypothesis frontier named.

---

## 1. Consumer verdict at a glance

| Accepted finite/model result | Exact constant / statement | Label | Consumer target | Missing hypothesis / verdict |
|---|---|---|---|---|
| Corrected connected-odd series through cost 16 | β10 `1153/2211840`, β12 `-185797/849346560`, β14 `1692667/11890851840`, β16 `51396613/11415217766400`; partial β18 (cost≤16 only) `-3455397773/136982613196800` | `PROVED-CONDITIONAL` on connected-odd enumeration + stated disconnected-component caveat | finite strong-coupling/truncation data only | No mass-gap route/II edge; cost-18 even-spin insertions and all-area sum missing |
| Corrected-partial cost≤18 series | β18 `-8,580,682,517/547,930,452,787,200` (old full + known missing cost≤16 correction; excludes cost-18 even-spin insertions) | `PROVED` finite partial; full β18 `OPEN` | finite series datasets | Cost-18 even-spin sector unenumerated |
| Corrected cost≤16 Borel jet | `Q0=-10,477,264`, `Q1=-457,158,936`, `Q2=-4,768,567,617`, `G0=342,938`, `G1=-8,234,652`, `E_u/(2C_log)=57,144,867/2,619,316` | `PROVED` finite formal Borel algebra | Borel route to `(H2)_diag` | Only termwise/known-order; actual Borel transform `OPEN` |
| Corrected-partial cost≤18 jet | `Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597`, `G0=1,000,234`, `G1=-25,981,644`, Stokes ratio `203,557,551/8,534,980`, magnitude `68,279,840` | `PROVED` finite partial; "complete cost≤18" old-support label is `ERRATUM`; full corrected jet `OPEN` | Borel/Stokes ledger | Cost-18 even-spin insertions missing |
| Area-18 all-half census | `A18=41081/16384`, 101,616 supports; 128 nonorientable Möbius supports `-1/262144` (total `-1/2048`); `K18=23,662,656` (`-4,608` from negatives) | `PROVED` finite | C08 worldsheet/positivity tests | Closed-support positivity and all-area sign theorem `OPEN`; through cost≤16 sign-aligned `K>0` survives correction (`10,477,264`) |
| Cost-20 mixed families (old-support series) | `C=35/216`, `D=27/1024`; `K_C=483,840`, `K_D=497,664`; old-support partial β20 `57,453,578,057/21,917,218,111,488,000 + A20/2^20`; threshold `A20>-412709/524288` | `PROVED` finite for old-support families; corrected-series priority `OPEN` | next-order series diagnostic | `A20` `OPEN`; old-support baseline requires recomputation against corrected series before consumer use |
| Character/planar Borel tower | Exact character `t=2`; one planar block `t=1/2`; iterated `t_j=2/4^j→0`; no tower-uniform positive `c_r` | `PROVED` formal/model series | Borel route to `(H2)` | Nonperturbative instanton-scale remainder uniform in volume/cube/`f` `OPEN` |
| Legal-torus finite exclusions | `{0,π}` real critical values min nonzero action 12; constant nonflat action `≥2L⁴=8192` at `L=8`; abelian flux action `>19.7`; nonlegal `(2,2,1,1)` lift `2L3L4=128`; level sets at every `a` unbounded | `PROVED` finite exclusions / counterexample to compact-fiber route | legal-torus `2∈V_crit(L)` | Noncentral real/complex critical value 2 and pinch/asymptotic-critical sense `OPEN` |
| Constrained pure-link separators and exact phase boundary | `D(G)≥45 log2=31.1916…>2/137`; cyclic boundary `q=1/(e^{2/2055}-1)∈(1027,1028)`, `D(1027)>2/137>D(1028)`; repaired nonflat separator; tower erratum | `PROVED` finite-group/model class | mass-gap route/II bridge logic | Not actual Wilson; `SC-W*`, `FT-W*`, physical `BP_loc`/RP/thermal inputs `OPEN` |
| Consumer-DAG cut theorem | 36 nodes, acyclic; open frontier of 12 hypothesis nodes separates all finite sources from all actual-Wilson targets | `PROVED` finite graph theorem | consumer map | Every actual target `OPEN`; listed frontier is exact |

---

## 2. Consumer-DAG cut theorem

### 2.1 Nodes and labels

The consumer graph has 36 nodes:
- **8 finite/model sources (`PROVED_FINITE`):** corrected series; area-18 census; cost-20 mixed data; Borel jet/obstruction; legal-torus finite package; character/planar tower; constrained pure-link bridges; and the finite algebra fed between them.
- **12 open hypothesis nodes (`OPEN_HYP`):** `H_B0_B3`, `H_BR`, `H_C1`, `H_C2`, `H_SCW`, `H_H1`, `H_EXIST`, `H_FTW`, `H_O4C`, `H_HIST`, `H_EXO`, `H_WI_OTHER`.
- **5 conditional-algebra nodes (`CONDITIONAL`):** Borel tail chain, `SC-W*` chain, gap chain, `FT-W*` chain, `LOC2*→O4c` chain.
- **11 actual-Wilson/consumer target nodes (`OPEN_TARGET`):** `T_LEGAL`, `T_H2_TAIL`, `T_WII_H2`, `T_WII_BP`, `T_GAP`, `T_WI_E`, `T_WI_OTHER`, `T_O4C`, `T_C2BEFF`, `T_EXO`, `T_CLAY`.

Edges are of two disjoint kinds. **Support edges** are positive implication/premise edges. **Obstruction/constraint edges** are explicitly negative (`OBSTRUCTION`, `CONSTRAINT`, or `PARTIAL ONLY`) and are never used as derivations.

### 2.2 Theorem (consumer-DAG cut)

*In the support-edge DAG, after deleting all `OPEN_HYP` and `CONDITIONAL` nodes, no `PROVED_FINITE` source can reach any `OPEN_TARGET` node. Every target's set of `OPEN_HYP` ancestors equals the exact frontier listed in §1; every named frontier node reaches at least one target. The full support+obstruction graph is acyclic.*

**Proof (finite enumeration, certified in `checks.py`).**
1. All 37 edges (31 support + 6 obstruction/constraint) reference declared nodes; Kahn topological sort visits all 36 nodes on support edges and on support+obstruction edges. ∎
2. Reachability from each of the 8 `PROVED_FINITE` sources is computed after blocking every `OPEN_HYP` and `CONDITIONAL` node. The resulting leak set to all `OPEN_TARGET` nodes is empty. (Blocking `CONDITIONAL` nodes is required: a conditional algebra node is not available until its premises are proved.) ∎
3. Backward ancestor sets for all targets are computed and compared with the consumer-card frontier:
   - `T_H2_TAIL ← {H_B0_B3,H_BR,H_C1,H_C2}`;
   - `T_WII_H2,T_WII_BP ← {H_SCW,H_H1}`;
   - `T_GAP ← {H_SCW,H_H1,H_EXIST}`;
   - `T_WI_E ← {H_SCW,H_H1,H_FTW}`;
   - `T_O4C ← {H_O4C}`; `T_C2BEFF ← {H_O4C,H_HIST}`;
   - `T_EXO ← {H_EXO}`; `T_CLAY ← {H_EXO,H_SCW,H_H1,H_EXIST}`;
   - `T_WI_OTHER ← {H_WI_OTHER}`; `T_LEGAL` is itself `OPEN_TARGET` with only a `PARTIAL ONLY` finite-exclusion edge from the legal-torus source (no support path). ∎
4. No support edge runs from a `PROVED_FINITE` node directly to an `OPEN_TARGET`; the specific no-path verdicts `series/Borel ↛ O4c`, `series/Borel ↛ existence`, `legal finite package ↛ legal-torus membership`, `Borel/tower obstruction ↛ full H2`, and `pure-link separators ↛ actual mass-gap route or II` all return false for path existence. ∎
5. Every named frontier node reaches at least one target, so the frontier is not padded with dead hypotheses. ∎

### 2.3 Signed bridge edges (what is actually claimed)

- **Positive, finite algebra:** corrected series/area-18/cost-20 data → Borel jet and termwise `K` non-cancellation.
- **Positive, conditional only:** `H_SCW+H_H1 → (H2)_diag → BP`, `+H_EXIST → gap`; `(H2)+BP_loc+H_FTW → E`; `H_O4C → (O4c) → (with H_HIST) c2^∞/B_eff`; `H_EXO → existence`; `existence+gap → Clay`.
- **Obstruction to the termwise Borel route:** finite graph series has radius `2<c_*` and cumulative `K>0`; character/planar tower has `t_j=2/4^j→0` and no uniform `c_r`. These are negative edges into the conditional Borel route, not refutations of actual `(H2)`.
- **Constraint from constrained pure-link bridges:** separators show `E+FVC+(H1)+RP/rank-one` cannot replace `SC-W*`, and `(H2)+BP_loc` cannot replace `FT-W*` in the constrained class; they do not speak to actual Wilson Gibbs measures.
- **No edge:** series/Borel/legal-torus to `(O4c)`, `c2^∞=B_L`, `B_eff`, constructive existence, or mass-gap route principal-box inputs.

---

## 3. Exact constants and arithmetic checks

### 3.1 Corrected series and Borel jet

The missing even-spin sector has nine cost≤16 monomials with positive amplitude sums (each `K = 2 C ∏(n_f+1) N_odd`):

| monomial | amplitude | cost | `K = -π C_log` |
|---|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1` | `1/8` | 10 | 1,536 |
| `ρ_{1/2}^{10} ρ_1^2` | `1/32` | 14 | 5,760 |
| `ρ_{1/2}^{12} ρ_1` | `9/32` | 14 | 82,944 |
| `ρ_{1/2}^4 ρ_1^5` | `2/81` | 14 | 768 |
| `ρ_{1/2}^{10} ρ_1^3` | `1/144` | 16 | 3,840 |
| `ρ_{1/2}^{12} ρ_1^2` | `7/48` | 16 | 129,024 |
| `ρ_{1/2}^{14} ρ_1` | `349/256` | 16 | 1,876,224 |
| `ρ_{1/2}^8 ρ_1^4` | `1/108` | 16 | 3,072 |
| `ρ_{1/2}^3 ρ_1^5 ρ_{3/2}` | `2/81` | 16 | 1,536 |

Sum `K_missing=2,104,704`; old-support cost≤16 `K=8,372,560`; corrected cost≤16 `K=10,477,264`; corrected Stokes leading magnitude `2K=20,954,528`. Jet shifts: `ΔQ0=-2,104,704`, `ΔQ1=-96,880,704`, `ΔQ2=-1,064,856,696`, `ΔG0=76,896`, `ΔG1=-1,918,368`. Corrected cost≤16 jet `(-10,477,264,-457,158,936,-4,768,567,617)` with `G0=342,938`, `G1=-8,234,652`, ratio `57,144,867/2,619,316`. Adding the same shift to the old-support cost≤18 jet gives the corrected-partial cost≤18 jet `(-34,139,920,-1,628,460,408,-18,677,772,597)` and `G0=1,000,234`, `G1=-25,981,644`; cost-18 even-spin insertions remain the single unenumerated input.

Area-18: `A18=41081/16384`, `K18=2·18·2^18·A18=23,662,656`; 128 negative supports contribute `-4,608` to `K`, so positives alone contribute `23,667,264`. Corrected-partial cost≤18 `K=10,477,264+23,662,656=34,139,920`.

### 3.2 Thresholds, tower, legal-torus and separator constants

- `π` bracketed by Machin alternating series; `c_*=3π²/11 ∈ (2.691710291206, 2.691710291207)` and `2<c_*<3`.
- `log2` bracketed by `2 atanh(1/3)`; `s=11 log2/(3π²) ∈ (0.25751180, 0.25751181)`; `s c_* = log2`.
- `2^{40(1-2/c_*)} ∈ (1242,1243)` (value `1242.576935…`), certified by rational `exp` bounds; this is the dyadic budget excess at `c_r=2`.
- Character/planar tower: `t=2` (character), `1/2` (one block), `t_j=2/4^j = 1/2,1/8,1/32,1/128,1/512,…`, limit `0`.
- Legal torus at `L=8`: nonlegal `(2,2,1,1)` lift `2·8·8=128`; constant nonflat lower bound `2·8⁴=8192`; abelian flux action `4096(1−cos(π/32))>19.723>19.7` by exact Taylor lower bound.
- Flat-cyclic boundary: `x0=2/2055`; exact rational `exp` bounds give `q=1/(e^{x0}−1) ∈ (1027.0000811030, 1027.0000811031)`, and alternating-log bounds give `D(1027)>2/137>D(1028)` (positive excess `1.1523×10⁻⁹`; deficit `1.4193×10⁻⁵`). Universal finite-group defect `45 log2 > 2/137` (factor `>2136`).
- The exact flat-cyclic witness is a constrained finite-group class and has only `PARTIAL ONLY` relation to actual mass-gap route; it does not supply `FT-W*` or `SC-W*`.

---

## 4. Missing hypotheses named for each consumer target

1. **Borel-transseries tail `T_H2_TAIL`:** `(B0)` zero-mode/log separation; `(B1)-(B3)` uniform Stokes/tail bounds giving analyticity of the summed nonlinear Borel expression on `|t|<c_r`, `c_r>c_*`; sectorial Borel-Laplace lemma `B-R` uniform in volume/cube/all gauge-invariant `f`, with `O(1/n)` large-cube quadratic-form bound; `(C1*)` no physical singularity/pushforward density at `a=2` in asymptotic-critical/vanishing-cycle sense; `(C2*)` full nonlinear analyticity near `2`, no convolution/zero accumulation. All `OPEN`.
2. **Full `(H2)_diag`:** `SC-W*` (level-uniform `α_j≤C_A^0−m`, `β≤1+K0/n`, `κ≤K1/n`, `K1<n0`), `(H1)`/coarse `BP(n0,varpi0)`, plus all intermediate non-Wilson tower laws. The Borel conditional chain reaches only a tuned-line tail, not full `(H2)_diag`.
3. **Diagonal `BP` and mass gap:** preceding plus `H_H1` and existence/Def.-44 diagonal limit/nontriviality/regularity `H_EXIST`. Gap formula `m_*=16 varpi/(625 e^2 ell)` is conditional.
4. **mass-gap route `E/FVC/(B*)`:** reverse chain requires `FT-W*` (full gap, total trace at `t*<l0`, multiplicity ceiling, sharp budget `≤2/137`) plus `(H2)/BP_loc`. Pure-link separators forbid dropping it.
5. **mass-gap route principal-box:** `(B_tun)/B°/(CTL)_s/(P)/(FV-LIM)` inputs remain `OPEN`; no C17 edge.
6. **`(O4c)` and `c2^∞=B_L`/`B_eff`:** `(LOC2*)` on named readings `(W),(H),(A),(TL),(B5')`/Lemma 5.19 and complex-B reading; `c2∞`/history/`B_eff` additionally require uniform tail contraction, history independence and the `B_eff` sign/value input. No series/Borel path.
7. **Constructive existence:** `(SI+)`, literal L10/UV-OS/Balaban inputs remain `OPEN`; no Borel/series transfer.
8. **Legal-torus `2∈V_crit(L)`:** noncentral real and complex critical-value membership, atypical/pinch sense, and H2-specific convolution/zero coincidences at `2` remain `OPEN`; finite exclusions do not decide them.

---

## 5. Scope, errata and non-transfer

- **Old-support series/jet are superseded:** the old "complete cost≤18 jet" is valid only for the boundary-support `∂S=B0` expansion. Its cost≤16 cumulative `8,372,560` and cost≤18 constants are not the connected-odd values; corrected cost≤16 and corrected-partial cost≤18 constants are as above. The old cost-20 partial β20/Borel threshold is also old-support based and must be recomputed before consumer use.
- **No toy-to-Wilson leak:** every finite spin-network identity, formal Borel coefficient, pure-link separator and exact phase boundary is labelled finite/model/constrained. The DAG cut theorem proves the absence of a support path to actual-Wilson targets without open hypotheses. Actual 4D SU(2) Wilson `(H2)`, `BP_loc`, mass-gap route, `(O4c)`, `c2^∞=B_L`, existence and mass gap remain `OPEN`; Clay remains unsolved.

## 6. Reproducibility

`checks.py` (pure Python 3 stdlib, `Fraction`, deterministic, no network/seed-code imports) → `checks.log`: **65 PASS / 0 FAIL**, covering rational `π`/`log2`/`exp`/`log` brackets, `c_*`, `s`, dyadic excess, old/corrected series and jet tables, area-18 and Möbius arithmetic, partial β20/A20 threshold, legal-torus bounds, flat-cyclic boundary and separators, planar tower, full DAG acyclicity, cut theorem, target ancestor sets and no-edge verdicts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
