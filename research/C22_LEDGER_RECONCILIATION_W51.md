# Reconciling the shortest 4D SU(2) Wilson proof chain: exact leaf counts, constants, and open adjudications

## Summary card

- **Status labels.** Exact finite-graph and rational-arithmetic reconciliation: **PROVED** (finite graph/arithmetic layer only). All actual 4D SU(2) Wilson leaves and targets remain **OPEN**. Regime/model-class obstructions are labelled **OPEN (sharp obstruction)** with their true scope.
- **Scope.** Finite AND-OR graph algebra, exact rational/interval arithmetic, and artifact cross-certification across the campaign's consumer graphs. No analytic estimate, continuum limit, Wightman reconstruction, mass gap, or Clay theorem is proved or refuted.
- **Bottom line.** The competing shortest-chain lengths (9, 8, 7, 6, 11, 4) are not contradictory theorems: they are different granularity conventions of one nested hierarchy. Under the final canonical graph the shortest OS-plus-mass-gap chain needs **6 open leaves**, the full Wightman-field-plus-gap chain needs **11 open leaves**, and the independent block-averaging Wall-II gap needs **4 open leaves**. Every actual-Wilson input remains open.
- **Methods.** Independent pure-standard-library re-encoding of the published rule tables, exact minimal-bundle enumeration, minimal-hitting-set cut enumeration, acyclicity (Kahn) and cross-branch checks, exact `Fraction` and high-precision `Decimal` identities, and snapshot hashing of every sibling certificate log (156 checks, 0 failures).

## 1. Reconciled granularity hierarchy

| Presentation | Structure | Shortest existence/Clay frontier |
|---|---|---|
| Legacy 56-node abstract graph | 26 open + 21 accepted + 9 derived; 16 rules | 8-leaf pack + 1 gap leaf = **9**; Clay 7 bundles / 26 cuts; all-G 7/27 |
| Coarse repaired union graph (printed Balaban as one leaf, `E_WILSON`) | union of UV-OS / Wightman frontiers | `B_ex` **8** leaves (**7** if printed Balaban is accepted as base); Clay 1 bundle / 8 cuts (7/7); all-G 9/9 (8/8); gap 7 bundles / 18 cuts; Wall-II 6 bundles / 30 cuts |
| Fine graph (Balaban as base, C14 alternative included) | 46 nodes; E/H2/existence/Clay exact enumeration | existence/Clay 2 bundles sizes **[7, 10]**, 10 cuts (6 singletons + 4 pairs); `GAP_TARGET` 8 bundles, 18 cuts |
| Leaf-explicit statement-locked graph | Balaban printed package + 4 open reading leaves; gap-equivalent `E_HYP` vs seed `E_SEED` | `B_DIRECT` **11** leaves (`E_WILSON`) and `B_ex^SL` **11** leaves (`E_HYP`); C14 alternative **14** leaves; Clay **14 cuts** = 10 singleton common leaves + 4 pairs; all-G 12/15 leaves |
| Canonical 41-node graph | **29 open leaves** + 2 closed base nodes + 10 derived; **16 rules**; acyclic (41/41, 43 edges) | OS+gap **6**; full Wightman+gap **11**; `GAP_H2` **4**; `BRIDGE_H2` **11** |

Exact cross-presentation identities verified: coarse `B_ex − {printed Balaban}` = fine 7-leaf bundle; leaf-explicit `B_DIRECT` = fine 7 + four printed-Balaban reading leaves; canonical 11-leaf Wightman bundles include both the `E_SEED`-path and `E_HYP`-leaf variants; `GAP_H2` = coarse smallest Wall-II bundle + restored open `H1`; C14 `14 = 11 − 1 + 4`; legacy `26 = 8 + 18`, `27 = 26 + 1`, `9 = 8 + 1`. The legacy 8-leaf existence pack is insufficient on the finer union frontier: closing it leaves `OS_BASE` underivable; intersection with the coarse bundle is `{BALABAN_B1_B3, I2_STRESS}` (2), symmetric difference 12, Jaccard `1/7`.

## 2. Canonical shortest proof DAG (independent replay)

41 nodes = 29 open leaves + 2 base nodes + 10 derived; 16 AND-rules; 43 edges; acyclic; no target derivable from base nodes alone; `E_PLUS → E_HYP` one-way; no edge derives Wall-II from OS/E; `I1` is absent from scalar/all-field Wightman.

| Target | Bundles | Bundle sizes | Min cut | Cuts |
|---|---:|---|---:|---:|
| `OS_BASE` | 1 | `[5]` | 1 | 5 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 6 | 15 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 1 | 20 |
| `GAP_H2` | 1 | `[4]` | 1 | 4 |
| `BRIDGE_H2` | 1 | `[11]` | 1 | 11 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 1 | 21 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 1 | 25 |

- OS+gap shortest bundle (6): `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_SEED}`; three other size-6 bundles replace `E_SEED` by `CB0`, `CB1`, or `UPT`.
- Full Wightman+gap shortest bundle (11): the five-leaf OS cut + one singleton E-route leaf + `I2` + `{AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`; polymer route gives 13, O4 route 15.
- `GAP_H2` (4): `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `BRIDGE_H2` (11) = OS5 + `GAP_H2` + `{FB, RB}`.

## 3. Exact constants and final-wave checks

- `C* = 1708/25`; `q = 3416/3425`; `1−q = 9/3425`; `3/274 + 1/274 = 2/137`; `512/35072 = 2/137`; `1/35072 < 1/8192`.
- Dyadic erratum: `δ_10^max = 9.8926626483×10⁻⁴ > 1/8192 > δ_11^max = 6.6861213784×10⁻⁵`.
- Sharpened envelope: `C_exp(2/137) = 68.004180688439417…`; `q_exp = 0.992761761875028…`; `−log q_exp = 0.007264561269590… > 7264561/10⁹ = 0.007264561 > 363/50000 = 0.00726` (exact factor `7264561/7260000`); 40-decimal bracket for the root `x*` of `Φ_*(x)=2/137`; self-consistent root `s_opt_exp = 0.014692268…`; clean trace thresholds `17/6250 = 0.00272`, `x_sup = 0.00272001677…`.
- Wall-II: `varpi = min(1/2, 1/C_A)/Γ ≤ 1/2` (equality iff `C_A ≤ 2, Γ = 1`); `m*_imp = varpi/(16e²ℓ)`; `m* = 16varpi/(625e²ℓ)`; ratio `625/256`; `(625/256)(16/625) = 1/16`; ceilings `1/(32e²ℓ)` and `8/(625e²ℓ)`.
- UV feasibility: `R1(1/7)=15/49`, `R2(1/7)=15/64=1−(1+1/7)⁻²`; coarse one-bound recipe `0<γ²≤15/(49D')` is incomplete - witness `A=1,E=9,D'=39/2,γ²=10/637` gives `D'γ²=15/49` but `2Eγ²=180/637 > 15/64`; the `E=0` witness satisfies both, and the canonical constructible node uses the two-bound/η criterion, so `UV_FEAS` survives as an existential node.
- 2D Z₂ finite-model H2 testbed: exact coarse-sector ratio `(65025/66049)/(21675/23387) = 273/257 > 1`; route rate `varpi ≤ 257/546 < 1/2`; ceiling gap `8/273` (model class only).
- Other exact identities: `log(3425/3416) = 0.002631195787865…`; `x0 = 13/5000`; `1/16781312 = 2/8192 − 1/4097`; `1/4097 < 2/137`; `15·(2/2055) = 2/137`.

## 4. Adjudications and open items for final integration

- **Resolved:** the count conflicts are a granularity hierarchy; the earlier single-cubic/dyadic constants are valid; the legacy Clay 7-bundle/26-cut table is intra-legacy only; the repaired canonical Clay collapse is 1 bundle/8 cuts under the coarse convention; the coarse UV-feasibility one-bound recipe needs the second bound; the R47 actual-state-dependent threshold card is sharp (`2E+e_* < A` for the positive linear lower bound, `2E+e_* ≤ 3A/4` for the fixed bound); labels are normalized to `OPEN (sharp obstruction)`.
- **Open, high priority:** a later exact Taylor-order computation (including Ward source orders m=0,1,2) gives `σ_m = max(7−w−θ, 7−m−d+κ−θ)` and corrects the fixed-subtraction floor threshold to `κ < 2` with width-2 windows; the earlier `κ < 1` staircase is the order-dropped formula and over-removes on odd windows (witness at `m=1,w=6,d=6,κ=3/2`: corrected `σ=3/2<2` vs stale `5/2`). Removing `d_C=6` alone is power-neutral; raising the ceiling to `κ<4` requires removing both `d=6` and `d=7`. The final campaign card must use the corrected `κ<2` boundary.
- **Open wording:** the leaf-explicit statement-locked existence bundle is 11 leaves with `E_HYP` as the reconstruction input (`E_SEED`/`E_PLUS → E_HYP` one-way supplies the gap); the 8-leaf `E_WILSON` bundle is exact only under the coarse single-Balaban convention and must not be quoted as the final leaf-explicit count.
- **Open integration/hygiene:** sharpen the constant cards with the 7264561/10⁹ gap constant and 40-digit root; refresh final certification numbers to current snapshots; one public candidate duplicates its internal report (contains internal paths/labels) and needs a sanitized replacement; several lanes still need their public/submission artifacts recorded.

## 5. Final verdict

The actual 4D SU(2) Wilson theorem (existence plus mass gap) is **not proved**; every actual-Wilson target remains **OPEN**. The shortest rigorous proof chain supported by the accepted corpus has **6 open leaves** for the OS-plus-mass-gap formulation: `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_SEED}`. Full all-field Wightman reconstruction with gap requires **11 open leaves**: the five-leaf OS cut, one E-route leaf (preferably `E_HYP` or the seed route), `I2`, and `{AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`. The independent block-averaging Wall-II gap route requires **4 open leaves** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`. The canonical graph is acyclic, scope-sound, non-circular; no E↔H2 or C11 shortcut survives; no Clay theorem is proved or claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
