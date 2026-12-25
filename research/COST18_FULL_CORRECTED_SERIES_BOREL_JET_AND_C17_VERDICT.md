# Campaign C17 Chief Adjudication - Full Corrected Cost-18 Series, Borel-Stokes Jet, and Verdict Card

## Integrator card

- **One-line public summary:** The full corrected connected-odd cost-18 series and Borel-Stokes jet are now fixed exactly: `β¹⁸ = −7963164917/547930452787200`, `Q₀ = −38,000,400`, `Q₁ = −1,831,151,992`, `Q₂ = −21,234,143,413`, `G₀ = 1,124,746`, `G₁ = −29,498,956`, with no finite-order cancellation and a nonzero Stokes jump; actual 4D SU(2) Wilson consequences remain open.
- **Exact claims / labels:**
  1. `PROVED` (exact finite computer-assisted enumeration + exact rational algebra; conditional on the companion cost-18 census tables, independently reconstructed row-by-row here): the full corrected connected-odd cost≤18 inventory has **397 orbits / 20,672 supports** (393 connected-odd orbits / 20,528 supports plus 4 disconnected-odd cube-bridge orbits / 144 supports), with exact cost-18 monomial amplitudes `ρ_{1/2}⁸ρ_1⁵: 10/243` (448), `ρ_{1/2}¹⁰ρ_1⁴: 29/1296` (240), `ρ_{1/2}¹²ρ_1³: 7/1152` (112), `ρ_{1/2}¹⁴ρ_1²: 3/32` (2,304), `ρ_{1/2}¹⁶ρ_1: 275/512` (17,568). The full corrected series is `β⁴=1/128`, `β⁶=−1/768`, `β⁸=1/1536`, `β¹⁰=1153/2211840`, `β¹²=−185797/849346560`, `β¹⁴=1692667/11890851840`, `β¹⁶=51396613/11415217766400`, **`β¹⁸=−7963164917/547930452787200`**.
  2. `PROVED` (exact rational Borel algebra, conditional on the same census; independent companion engine through `N=6`): corrected cost≤18 Borel jet at `t=2`, `u=1−t/2`, `Q_N=πA_N`: **`Q₀=−38,000,400`, `Q₁=−1,831,151,992`, `Q₂=−21,234,143,413`**, `Q₃=−629,276,828,575/6`, `Q₄=−53,376,077,905,147/192`, `Q₅=−859,725,939,503,989/1920`, `Q₆=−7,265,311,502,233,307/15360`; all strictly negative (no finite-order cancellation). `G₀=1,124,746`, `G₁=−29,498,956`. Cost-18 shift: `ΔQ₀=−3,860,480`, `ΔQ₁=−202,691,584`, `ΔQ₂=−2,556,370,816`. Exact Stokes ratio `E_u/(2C_log)=228,893,999/9,500,100=24.0938515384…`; leading jump magnitude `2π|C_log|=76,000,800`; exact nonzero lateral jump with coefficients `c₀=−38,000,400`, `c₁=915,575,996`, `c₂=−21,234,143,413/2`, …; `2.6917102912<c_*=3π²/11<2.6917102913`, so `t=2<c_*`.
  3. `ERRATUM` / Chief adjudication: the 393-orbit intermediate `β¹⁸=−7963769717/547930452787200`, `K=37,992,720` is **connected-odd only** and omits the four disconnected-odd cube-bridge orbits (`+1/216` on `ρ_{1/2}^{10}ρ_1⁴`, `K+7,680`, `β¹⁸+604800/547930452787200`). It is not the full connected-odd value. Old boundary-support constants (`β¹⁸=−5694677477/547930452787200`, `Q₀=−32,035,216`, `Q₁=−1,531,579,704`, `Q₂=−17,612,915,901`) remain superseded for the connected-odd activity; the public cost-18 "completeness" theorem is already refuted by the cost-10 monomial `(1/8)ρ_{1/2}⁸ρ_1`.
  4. `PROVED` finite model-class results accepted from companion campaign lanes: exact 2D SU(2) strip transfer/character identity and exact effective-action/nonclosure series with parity selection rule (82 checks, 0 FAIL); finite-subgroup noncentral-plaquette action-2 exclusion on tori with all sides `≥3` (reported finite census; general SU(2) remains open); refined area-16/18 orbit tables and Möbius negative amplitudes (`128` supports at `−1/262144`); closed-support positivity is `COUNTEREXAMPLE` at area 32 (`128` closed supports of amplitude `−2⁻³¹`).
  5. `OPEN`: general legal-torus noncentral/complex `2∈V_crit(L)`, geometric closed-support positivity/minimal-area classification, all-order/non-termwise Borel cancellation, area-20 `A20`, exact public errata propagation, and all actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/existence/mass-gap statements.
- **Scope:** exact finite `8⁴`-torus strong-coupling graph/spin-network expansion and formal Borel algebra for the one-step `b=2` coarse-plaquette activity `E_c1`, plus finite-torus/2D model classes where named. **Not** an actual 4D SU(2) Wilson theorem; no continuum, mass-gap, H2, O4c or mass-gap routeI claim.
- **Key constants:** full corrected `β¹⁸=−7963164917/547930452787200`; cost-18 leading contribution `36757/32614907904` (`36721/32614907904` connected-393 + `604800/547930452787200` cube-bridge); corrected cost≤18 `Q=(−38000400,−1831151992,−21234143413,−629276828575/6,−53376077905147/192,−859725939503989/1920,−7265311502233307/15360)`; `G₀=1124746`, `G₁=−29498956`; cumulative leading-log numerator `K=38,000,400=32,035,216+2,104,704+3,860,480`; `E_u/(2C_log)=228893999/9500100`; leading Stokes magnitude `76000800`.
- **Files:** `checks.py` → `checks.log` (pure-stdlib exact `Fraction` audit, **42 assertions, 0 FAIL**); `src/analyze_disc_other.py` → `logs/analyze_disc_other.log`, `data/e_disc_other.txt`, `data/disc_other_pair_orbits.json` (independent execution and analysis of the 132 previously unsearched other-bubble outputs; all 132 nonconnected, 0 new orbits).
- **Opening exploited:** the unreported cost-18 connected-odd census artifacts plus the unexecuted other-bubble search, confronted with the partial corrected cost≤18 jet and the circulating 393-vs-397 constant conflict.
- **Ledger item moved:** **C17-L1** from `OPEN` to `PROVED` finite exact computation (full corrected `β¹⁸` and cost-18 inventory audited); **C17-L2** from `OPEN` to `PROVED` finite exact algebra for the rational jet through `u⁶log u` and nonzero Stokes jump (all-order cancellation remains `OPEN`); **C17-L6** replicated; **C17-L5/L4/L3/L7/L8** carry finite/model-scoped verdicts with actual-Wilson `OPEN`.

---

## 1. Adjudication of the live cost-18 conflict

Two values were circulating in the campaign: `−7963164917/547930452787200` with `K=38,000,400` and `−7963769717/547930452787200` with `K=37,992,720`. The exact difference is `604800/547930452787200 = 1/905969664` in `β¹⁸` and `7,680` in `K`. The inventory audit (`checks.py`, `checks.log`) resolves this completely:

- The connected-odd census `pair_orbits` has 502 total pair orbits; by cost: `{10:1, 14:18, 16:90, 18:393}`. The 393 cost-18 orbits have 20,528 supports and all satisfy `∂E≠0`. Their amplitude table has 393 rows: 376 filled by exact `spin_reduce` and 17 filled by degree-2 reduction plus exact DSU fallback (cross-checked on orbit 0 at `1/10368` by full DSU).
- Connected-393 monomial sums: `(1,8)(2,5): 10/243` over 448; `(1,10)(2,4): 23/1296` over 192; `(1,12)(2,3): 7/1152` over 112; `(1,14)(2,2): 3/32` over 2304; `(1,16)(2,1): 275/512` over 17,472.
- The disconnected-odd cube-bubble sector contributes 4 additional connected orbits / 144 supports: two orbits on `(1,10)(2,4)` each of amplitude `1/10368` (total `+1/216`, 48 supports) and two on `(1,16)(2,1)` of amplitude `0` (96 supports). These are not in `pair_orbits`, nor in its 393-orbit aggregate.
- The remaining disconnected-odd bubble families (area-10 boxes, area-12 edge-sharing pairs, two-cube bubbles) were generated but their search outputs were not present in the earlier aggregate. We executed that search: 1,674 configurations, 132 raw valid `E` outputs, 132 distinct full-config orbits, **132/132 nonconnected, 0 connected orbits, 0 new contributions**. This closes the generated-but-unsearched gap negatively.
- Combined cost-18 inventory: **397 orbits / 20,672 supports**, with monomial sums `(1,8)(2,5): 10/243` (448), `(1,10)(2,4): 29/1296` (240), `(1,12)(2,3): 7/1152` (112), `(1,14)(2,2): 3/32` (2304), `(1,16)(2,1): 275/512` (17,568).

Therefore the canonical full connected-odd values are **`β¹⁸=−7963164917/547930452787200`** and **`K=38,000,400`**; the 393-orbit constants are the connected-393 intermediate stage only. The public old-support value and old jet remain historical boundary-support results, not connected-odd values.

## 2. Exact full series and corrected Borel-Stokes jet

**Series.** From the monomial inventory and the Bessel-ratio expansion `ρ_{n/2}=(n+1)I_{n+1}/I_1`, exact `Fraction` arithmetic gives:

| power | old boundary-support | cost≤16 missing | cost-18 new | full corrected connected-odd |
|---|---:|---:|---:|---:|
| β⁴ | 1/128 | 0 | 0 | 1/128 |
| β⁶ | −1/768 | 0 | 0 | −1/768 |
| β⁸ | 1/1536 | 0 | 0 | 1/1536 |
| β¹⁰ | 509/1105920 | 1/16384 | 0 | **1153/2211840** |
| β¹² | −165277/849346560 | −19/786432 | 0 | **−185797/849346560** |
| β¹⁴ | 1515833/11890851840 | 12631/849346560 | 0 | **1692667/11890851840** |
| β¹⁶ | −3427667/11415217766400 | 65267/13589544960 | 0 | **51396613/11415217766400** |
| β¹⁸ | −5694677477/547930452787200 | −12025021/2283043553280 | 36757/32614907904 | **−7963164917/547930452787200** |

`checks.py` verifies these by two routes: the leading-monomial formula `Σ C∏(2ⁿn!)⁻¹` and an independent exact Bessel-`I` formal series through β²⁰. The cost-18 new leading contribution is `36757/32614907904`; change from the old full value is `−3150677/761014517760`.

**Borel jet.** With `B f(t)=Σ A_N u^N log u + analytic`, `u=1−t/2`, `Q_N=πA_N`, exact product-rule algebra (cross-checked by the independent companion engine through `N=6`) gives:

| jet | Q₀ | Q₁ | Q₂ | G₀ | G₁ |
|---|---:|---:|---:|---:|---:|
| old cost≤18 | −32,035,216 | −1,531,579,704 | −17,612,915,901 | 923,338 | −24,063,276 |
| cost≤16 missing | −2,104,704 | −96,880,704 | −1,064,856,696 | 76,896 | −1,918,368 |
| cost-18 new | −3,860,480 | −202,691,584 | −2,556,370,816 | 124,512 | −3,517,312 |
| **full corrected cost≤18** | **−38,000,400** | **−1,831,151,992** | **−21,234,143,413** | **1,124,746** | **−29,498,956** |

Higher terms from the companion certificate: `Q₃=−629,276,828,575/6`, `Q₄=−53,376,077,905,147/192`, `Q₅=−859,725,939,503,989/1920`, `Q₆=−7,265,311,502,233,307/15360`, all negative. There is **no finite-order cancellation through `u⁶ log u`**. The leading-log cumulative numerator is `K=38,000,400` (`C_log=−38,000,400/π`).

**Stokes jump and descendants.** The lateral Laplace jump is exact and nonzero:
`ΔG(β)=2i e^{−2β}[−38,000,400 + 915,575,996 β⁻¹ − (21,234,143,413/2) β⁻² + …]`, with leading magnitude `2π|C_log|=76,000,800` and exact ratio `E_u/(2C_log)=228,893,999/9,500,100=24.09385153840485889622…`. Exact descendant values (for `Φ(G)` with `Φ'=p₁`, `Φ''=p₂`): `πC_Φ=p₁Q₀`, `πE_{u,Φ}=p₁Q₁−2Q₀G₁p₂`; e.g. for `log(1+G)`: `πC=−38,000,400/1,124,747`, `πE_u=182,361,545,618,776/1,265,055,814,009`; for `G/(1+G)`: `πC=−38,000,400/1,265,055,814,009`, `πE_u=2,424,305,800,783,576/1,422,867,731,639,180,723`; for `2G/(1+G)²`: `πC=85,481,519,796,000/1,422,867,731,639,180,723`, `πE_u=−5,453,442,688,027,625,717,040/1,600,366,212,557,973,600,652,081`. Since `2<c_*=3π²/11=2.6917102912…`, the termwise graph Borel disk fails; only non-termwise/resummed cancellation could avoid the `t=2` obstruction. All-order cancellation remains `OPEN`.

## 3. Chief verdict card - C17 ledger items

| Item | Status / label | Evidence and blocking leaf |
|---|---|---|
| C17-L1 | **PROVED** finite exact (computer-assisted; conditional on companion census) | 397 orbits/20,672 supports; full `β¹⁸=−7963164917/547930452787200`; area-18 table audited (122,029 supports, 2,197 orbits, 41,081/16,384); 393-orbit value adjudicated as intermediate. |
| C17-L2 | **PROVED** finite exact algebra | `Q₀..Q₆` all strictly negative; `G₀,G₁` exact; nonzero Stokes jump; Sturm/interval certificates on truncated prefactors. All-order/resummed cancellation `OPEN`; no actual-Wilson implication. |
| C17-L3 | Finite exclusions **PROVED**; general **OPEN** | Projective-flat/central sector and noncentral-paired plaquette exclusion (action floor 12; `H²≠0` floor 128), finite-subgroup action-2 censuses (`Q8`, `2T`: action-2 patterns all noncritical except single-`−I` defect). General noncentral/complex `2∈V_crit(L)` and nonlinear H2 collisions `OPEN`. |
| C17-L4 | Finite data **PROVED**; closed positivity **COUNTEREXAMPLE** at area 32; all-area **OPEN** | Area-16 433 orbits / 20,413 supports, corrected sum `15007/4096`; area-18 128 Möbius negative supports `−1/262144`; 128 closed negative supports `−2⁻³¹` at area 32; minimal negative area and area-20 `A20` `OPEN`; working public CSV stale. |
| C17-L5 | **PROVED** in 2D SU(2) strip model class | Exact transfer/character identity, torus series, annular mixed coefficients audited, parity selection rule, exact leading multi-coupling coefficients and all-`n` open-strip nonclosure; 82 checks PASS. General 4D/actual-Wilson `OPEN`. |
| C17-L6 | **PROVED** finite replication | Exact rational engine; 42 chief assertions PASS; independent companion certificates 89/90 checks PASS; 0 corruption escapes; clean-rerun manifest in progress. |
| C17-L7 | **PROVED-CONDITIONAL** route obstruction only; actual-Wilson **OPEN** | Termwise `t=2<c_*` obstruction persists with all `Q_N<0`; exact descendant/Stokes constants ready for consumers; no actual 4D SU(2) Wilson H2/O4c/mass-gap routeI consequence. |
| C17-L8 | Line-locked **COUNTEREXAMPLE/AUDIT** findings + scout map; propagation **OPEN** | Public archive still presents old-support "full/complete" cost-18 series and an even-spin-incomplete completeness theorem; no corrected constants in public files; working orbit CSV stale; no toy-to-Wilson theorem leak found. |

## 4. Errata and scope adjudications

1. **Cost-18 canonical constants:** use `β¹⁸=−7963164917/547930452787200`, `K=38,000,400`, and `Q₀=−38,000,400`. Retract `−7963769717/547930452787200` and `K=37,992,720` as full values (they are the connected-393 intermediate stage). Retract old-support `−5694677477/547930452787200` and old jet `(−32,035,216,−1,531,579,704,−17,612,915,901)` as connected-odd values.
2. **Public errata:** the public cost-18 completeness theorem is false as stated; the minimal cost-10 mixed-spin monomial `(1/8)ρ_{1/2}⁸ρ_1` refutes it. Add an authoritative even-spin/connected-odd erratum and banners to the affected public series, Borel, Lean statement-fidelity and results files.
3. **Scope:** every finite spin-network, strong-coupling, formal Borel, finite-torus and 2D strip result stays inside its model class. No toy, finite-group, constrained pure-link, or adjacent-dimension result is lifted to actual 4D SU(2) Wilson `(H2)`, O4c, mass-gap routeI, existence or mass gap; those remain `OPEN`.

## 5. Reproduction and credits

`python3 checks.py > checks.log` (pure Python 3 stdlib, exact `Fraction`) ends `ALL CHECKS PASS: 42 assertions`. It reconstructs every cost-18 orbit amplitude row, validates the four cube-bridge orbits, records our `o_disc_other` search (132 outputs, 0 connected), recomputes the series by two routes, recomputes `Q₀..Q₂` and `G₀,G₁` from the hypergeometric product rule, checks signs, Stokes ratio, and descendants. Companion artifacts used read-only: the cost-18 connected-odd census tables and logs, the independent cost≤18 Borel-Stokes certificate (89 PASS, `Q₀..Q₆`), the formalization certificate (90 PASS), the 2D strip transfer/character audit (82 PASS), the finite-subgroup critical censuses, the closed-negative-support counterexample at area 32, the public errata audit, and the scout reconciliation (18 PASS). No external unlicensed material was copied; all inputs are from the campaign archive.

**Final labels:** full cost-18 inventory, corrected `β¹⁸`, corrected `Q₀..Q₆`/`G₀,G₁` and nonzero Stokes jump: `PROVED` exact finite enumeration/algebra (conditional on the audited census table). 393-orbit intermediate value: `ERRATUM` (not full). Old boundary-support "full" series/jet and public mixed-spin completeness theorem: `ERRATUM`/`COUNTEREXAMPLE`. Closed-support positivity: `COUNTEREXAMPLE` at area 32, all-area classification `OPEN`. General legal-torus `2∈V_crit(L)`, all-order Borel cancellation, area-20 `A20`, public errata propagation, and all actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/existence/mass-gap statements: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
