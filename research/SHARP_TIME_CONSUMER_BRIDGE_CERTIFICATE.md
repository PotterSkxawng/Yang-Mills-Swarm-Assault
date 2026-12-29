# Certified SHARP_TIME consumer bridge: exact shortest-chain enumeration, constants, and missing-hypothesis map

## Summary card

- **Exact claims and labels.**
  1. **PROVED (finite graph enumeration, exact).** A canonical 41-node acyclic AND-OR proof graph (29 open leaves, one imported printed input, one constructible parameter node, 10 derived nodes, 16 hyperrules, 43 support edges) is reconstructed and certified: exact minimal bundles, minimal blocking cuts, sufficiency/deletion-minimality and blocking/irredundancy. Spectra: `OS_BASE [5]/5`, `GAP_H2 [4]/4`, `E_PLUS [1,1,1,1,3,5]/15`, `E_HYP [1,1,1,1,1,3,5]/15`, `GAP_SEED [6,6,6,6,8,10]/20`, `BRIDGE_H2 [11]/11`, `E1_SCALAR [7,7,7,7,7,9,11]/21`, `WIGHTMAN_SCALAR [7,7,7,7,7,9,11]/21`, `E1_FRAME [10,10,10,10,10,12,14]/24`, `WIGHTMAN_ALL [11,11,11,11,11,13,15]/25`.
  2. **PROVED (canonical S-07R operator/contact split graph, exact).** The sharp-time leaf splits into `SHARP_TIME_OP` (individual sharp-time operator-valued fields on a common invariant domain containing the vacuum) and `CONTACT_EXT` (restriction across spatial coincidences / contact extension). The split graph has 44 nodes, 30 leaves, 2 base, 12 derived, 18 rules (acyclic):
     - `WIGHTMAN_STD ← E1_FRAME` only: standard distributional all-field Wightman reconstruction; 10 leaves, 7 bundles `[10,10,10,10,10,12,14]`, **24** cuts; neither `SHARP_TIME_OP` nor `CONTACT_EXT` mandatory or present.
     - `WIGHTMAN_CONTACT ← E1_FRAME ∧ CONTACT_EXT`: standard Wightman plus equal-time spatial-coincidence contact extension; 11 leaves, 5 bundles `[11,11,11,11,11,13,15]`, **25** cuts; `CONTACT_EXT` mandatory, `SHARP_TIME_OP` absent.
     - `WIGHTMAN_CONTACT_OP ← E1_FRAME ∧ CONTACT_EXT ∧ SHARP_TIME_OP`: additionally individual sharp-time operator fields; 12 leaves, 5 bundles `[12,12,12,12,12,14,16]`, **26** cuts; both split leaves mandatory.
     Deleting `SHARP_TIME_OP` kills `WIGHTMAN_CONTACT_OP` only (`WIGHTMAN_STD` and `WIGHTMAN_CONTACT` survive); deleting `CONTACT_EXT` kills `WIGHTMAN_CONTACT` and `WIGHTMAN_CONTACT_OP` (`WIGHTMAN_STD` survives). `SHARP_TIME_OP` is not a Wightman axiom; in the free-scalar model class it fails for composite Wick powers. The canonical unsplit `WIGHTMAN_ALL [11..]/25` corresponds to the contact-extension level; with no `CONTACT_EXT` requirement it is `E1_FRAME` (10/24), matching independent split re-derivations.
  3. **PROVED (consumer cone).** `SHARP_TIME` occurs in exactly one rule premise, `R_WALL: E1_FRAME ∧ SHARP_TIME → WIGHTMAN_ALL`; it is a singleton cut of `WIGHTMAN_ALL` and is absent from every bundle, cut and downstream cone of `OS_BASE`, Smith `E_PLUS`/`E_HYP`, `GAP_SEED`, `GAP_H2`, `BRIDGE_H2`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `E1_FRAME`; both split leaves are absent from those nine plus `WIGHTMAN_STD`. In the coarse legacy reproduction graph, the unique 8-leaf existence bundle includes `SHARP_TIME`; `GAP_TARGET` has 7 bundles/18 cuts, none containing `SHARP_TIME`.
  4. **PROVED (exact rational/interval sheet).** `C_exp ∈ (680041/10000, 6800419/100000)`, `q_exp = (2/137)C_exp < 1`, `1−q_exp > 0.007237`, `−log q_exp > 363/50000 = (93/20000)(242/155) > 93/20000 > 29/6250 > 23/5000 > log(3425/3416) ∈ (0.002631195,0.002631196)`; `δ_10^max > 1/8192 > δ_11^max`; MAC(2) `512/35072 = 2/137`; `Φ_*(1/8192) ∈ (2.794252e−5, 2.794253e−5) < 2/137`; `Φ_*(13/5000) = 0.0133898425… < 2/137`; `2.718281828459 < e < 2.718281828460`, `1/(32e²) ∈ (0.0042292,0.0042293) < 1/236`, `8/(625e²) ∈ (0.0017322,0.0017323) < 1/100`; `varpi = min(1/2,1/C_A)/Γ ≤ 1/2` (equality iff `C_A≤2, Γ=1`); `m_*^imp/m_* = 625/256`, `(625/256)(16/625)=1/16`.
  5. **COUNTEREXAMPLE (model class only, not actual Wilson).** Massive free 4D scalar `:φ²:` is a 4D tempered distribution with divergent sharp-time restriction: Fock norm lower bound `≥ (4π/3)R³/(m+R+1/4)² ≥ (π/3)R → ∞` using `4R³−R(R+c)² = R(R−c)(3R+c) ≥ 0` (`c=m+1/4`, `R≥c`), certified on 30 rational samples. Sharp-time operator fields therefore do not follow from OS/Wightman+E1+E4+unique vacuum in the free-scalar model class; this neither certifies the frame leaves for that model nor refutes actual Wilson.
  6. **PROVED-CONDITIONAL consumer bridge; OPEN actual-Wilson leaves.** `E1_SCALAR` is scalar O(4) covariance on the scalar Euclidean sector (tests away from coincidences); `WIGHTMAN_SCALAR` is scalar Wightman reconstruction on the zero-charge sector plus gap. `E_HYP` is an explicit exact frontier root and `E_PLUS ⇒ E_HYP` is one-way. `BP_LOC` is a quoted external import, not a canonical leaf; its coarse route is `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` and it carries the older gap constant `m_*`, whereas `m_*^imp` belongs to the diagonal `(H2)_diag+(H1)` route. Every missing hypothesis is named per consumer.
- **Scope:** exact finite-graph/enumeration and exact rational-interval arithmetic plus scope-enforced consumer statements; all actual 4D SU(2) Wilson targets (`SHARP_TIME`, `SHARP_TIME_OP`, `CONTACT_EXT`, `E+`, `E_HYP`, `I2`, frame inputs, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, existence, mass gap, Clay) remain OPEN.
- **Constants:** `C_exp ∈ (680041/10000, 6800419/100000)`; `−log q_exp > 363/50000`; `93/20000`; `242/155`; `log(3425/3416) ∈ (0.002631195,0.002631196)`; `δ_10^max > 1/8192 > δ_11^max`; `Φ_*(1/8192) ∈ (2.794252,2.794253)e−5`; `Φ_*(13/5000) = 0.0133898425…`; `625/256`; `1/(32e²) ∈ (0.0042292,0.0042293)`; `8/(625e²) ∈ (0.0017322,0.0017323)`; `:φ²:` factorization `4R³−R(R+c)² = R(R−c)(3R+c)`.
- **Reproducibility:** pure standard-library deterministic script, exact Fractions with outward-rounded 10^−60 fixed-point intervals, 91 checks, **0 failures**, plus corruption-control rejections.
- **Erratum E-151-1:** an earlier revision of this card inverted the split labels (calling the 11-leaf contact target `WIGHTMAN_STD` and assigning `SHARP_TIME_OP` to it, with a 12-leaf `WIGHTMAN_EXT`). That revision is withdrawn; the canonical split above is the corrected binding statement. No bundle spectrum or rational constant changes.
- **One-line public summary:** An exact finite-graph and rational-interval certificate fixes the sharp-time consumer bridge: standard distributional all-field Wightman reconstruction needs neither sharp-time operator fields nor contact extension; those enter successively in `WIGHTMAN_CONTACT` and `WIGHTMAN_CONTACT_OP`, and never affect Smith E, the mass gap, or (H2)/H1/BP_loc; every missing hypothesis, constant and model-class limit is named and audited.

## 1. Consumer map: what SHARP_TIME does and does not feed

| Consumer | Missing hypotheses (open leaves) | SHARP_TIME needed? |
|---|---|---|
| Smith `E_PLUS` | one of `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN,REF_KP,L7_TAIL_TRUNC}`, `{O4a,O4bplus,O4c,UNIF_C2,V4_P}` | no |
| `E_HYP` (exact frontier) | direct `{E_HYP}` or any `E_PLUS` route; `E_PLUS ⇒ E_HYP` one-way | no |
| Smith mass gap `GAP_SEED` | `OS_BASE` (`{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}`) + `{E_SEED}` (or `CB0/CB1/UPT`); gap `>363/(50000 ℓ0)` under `E_PLUS` | no |
| Wall-II gap `GAP_H2` | `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` (4; 3 if `H1` supplied on quoted Cor.166 range) | no |
| Existence + gap `BRIDGE_H2` | `OS_BASE` + `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC,FB,RB}` (11) | no |
| Scalar Wightman `WIGHTMAN_SCALAR` | `OS_BASE` + `I2` + one E-root (shortest 7) | no |
| Frame E1 `E1_FRAME` | `OS_BASE` + `E_HYP` + `I2` + `{SD_FRAME,WARD_FRAME,AN_FRAME}` (shortest 10) | no |
| Standard Wightman `WIGHTMAN_STD` | equals `E1_FRAME` (10 leaves, `[10,10,10,10,10,12,14]/24`) | no (neither split leaf) |
| Contact extension `WIGHTMAN_CONTACT` | `E1_FRAME` + `CONTACT_EXT` (11 leaves, `[11,11,11,11,11,13,15]/25`) | `CONTACT_EXT` only (`SHARP_TIME_OP` absent) |
| Contact + operators `WIGHTMAN_CONTACT_OP` | `E1_FRAME` + `CONTACT_EXT` + `SHARP_TIME_OP` (12 leaves, `[12,12,12,12,12,14,16]/26`) | both split leaves mandatory |
| Canonical unsplit `WIGHTMAN_ALL` | `E1_FRAME` + compound `SHARP_TIME` (11 leaves, `[11..]/25`, contact-extension level) | singleton cut |
| `BP_LOC` (quoted external) | coarse route `{BP_LOC_WILSON_TUNING,DEF44_LIMIT,REG_AC}`; `(H2)_diag+(H1)` yields `BP(n0,1/2)`, `BP(n_k,varpi)`; older constant `m_* = 16 varpi/(625 e² ℓ)`; global actual Wilson OPEN | no |

## 2. Exact graph certificate

Canonical graph: 41 nodes, 16 rules, 43 edges, acyclic (Kahn order 41/41). Minimal bundles and cuts:

| Target | Bundles | Sizes | Cuts |
|---|---:|---|---:|
| `OS_BASE` | 1 | `[5]` | 5 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 |
| `E_HYP` | 7 | `[1,1,1,1,1,3,5]` | 15 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 |
| `GAP_H2` | 1 | `[4]` | 4 |
| `BRIDGE_H2` | 1 | `[11]` | 11 |
| `E1_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 |
| `E1_FRAME` | 7 | `[10,10,10,10,10,12,14]` | 24 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 |

S-07R split graph: `WIGHTMAN_STD [10,10,10,10,10,12,14]/24`, `WIGHTMAN_CONTACT [11,11,11,11,11,13,15]/25`, `WIGHTMAN_CONTACT_OP [12,12,12,12,12,14,16]/26`. Coarse legacy graph: unique 8-leaf `B_ex` (incl. `SHARP_TIME`), `CLAY_SU2` 8 singleton cuts, `CLAY_ALL_G` 9/9; `GAP_TARGET` 7 bundles/18 cuts, none containing `SHARP_TIME`.

## 3. Limits and reproducibility

The certificate is finite-graph logic, exact rational/interval algebra, and source-locked consumer accounting. It proves no actual 4D SU(2) Wilson analytic estimate. All actual-Wilson leaves stay OPEN; the only counterexample is model-class free-scalar `:φ²:` sharp-time divergence. Deterministic script: 91 PASS / 0 FAIL, with corruption controls rejecting a spurious `SHARP_TIME→E_PLUS` edge, a spurious `SHARP_TIME_OP` requirement on `WIGHTMAN_STD`, deleted premise rules, a falsified gap rate, a swapped H2 constant ratio, and six mutated bridge-card fields.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
