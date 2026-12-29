# Independent Replication and Referee Report - Exact Series, Borel Jet, Refined Orbit Tables, Möbius Amplitudes, and Closed-Support Negativity

## Integrator card

- **Claims and labels:**
  - `PROVED` (independent exact finite computation, pure stdlib): from-scratch replication of the area≤18 spin-network tables: 122,029 supports with area histogram `{4:1,8:16,10:96,12:308,14:3424,16:16568,18:101616}`, 2,197 orbits (433 area≤16 + 1,764 area-18), 2,197/2,197 exact orbit amplitudes re-evaluated independently with 0 mismatches, area sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`, area-16 weighted distribution `7160/32768 + 3136/8192 + 6272/2048`, area-18 positive-only sum `41089/16384`, negative contribution `-1/2048`; 576 edge-manifold orbit representatives = 572 positive orientable + 4 negative nonorientable, 0 sign/orientability mismatches; 4 negative Möbius orbits × size 32 = 128 supports with amplitude `-1/262144`, `V=22, E=40, F=18`, link profile `{1:8,2:32}`, nonorientable; flat-disk caps all `+1/65536`.
  - `COUNTEREXAMPLE` (independently replicated): 128 closed connected lattice-embeddable area-32 supports (two disjoint size-64 symmetry orbits, XORs of negative Möbius pairs), each with empty mod-2 boundary, `V=32, E=63, F=32, chi=1`, link profile `{2:62,4:1}`, exact all-fundamental amplitude `-2^-31 = -1/2147483648`; all 128 re-evaluated independently with 0 mismatches. Thus closed-support positivity is false at area 32. Pair-orbit count 181 confirmed; independent scan resolved 177 positive + 2 negative (both `-2^-31`, generating exactly the 128 supports) + 2 heavy positive pair orbits timed out at 3 s (nonnegative in the seed cached scan; see scope note).
  - `PROVED` (independent exact finite algebra): cost≤16 missing-even-spin sector 106 orbits / 4,408 supports / 9 monomial sums matching `1/8, 1/32, 9/32, 2/81, 1/144, 7/48, 349/256, 1/108, 2/81`; cost-18 393 connected pair orbits / 20,528 supports plus 4 disconnected cube-bubble orbits / 144 supports = 397 orbits / 20,672 supports, five monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512`; disconnected cube contributions `1/216` on `ρ_{1/2}^{10}ρ_1^4` and `0` on `ρ_{1/2}^{16}ρ_1`.
  - `PROVED` (independent exact formal series/Borel algebra): full corrected connected-odd `β^18 = -7963164917/547930452787200`; corrected `β^10..β^16 = 1153/2211840, -185797/849346560, 1692667/11890851840, 51396613/11415217766400`; old full `β^18 = -5694677477/547930452787200`; cost≤16 partial corrected `β^18 = -3455397773/136982613196800`; partial cost≤18 `-8580682517/547930452787200`; new cost-18 leading `36757/32614907904`; recovery of the connected-only partial computation with `S=10/243` plus disconnected cube `1/(216·2^22)`.
  - `PROVED` (independent Borel jet replication): full corrected `Q0..Q3 = (-38000400, -1831151992, -21234143413, -629276828575/6)`; new cost-18 shift `(-3860480, -202691584, -2556370816, -41130808256/3)`; old cost≤18 `(-32035216, -1531579704, -17612915901, -172458078429/2)`; missing cost≤16 `(-2104704, -96880704, -1064856696, -4940162796)`; corrected cost≤16 `(-10477264, -457158936, -4768567617, -42041037681/2)`; partial cost≤18 `(-34139920, -1628460408, -18677772597, -182338404021/2)`. Analytic large-β jet `G0,G1` old cost≤18 `(923338,-24063276)`, missing cost≤16 `(76896,-1918368)`, new cost-18 `(124512,-3517312)`, full cost≤18 `(1124746,-29498956)`. Full Stokes ratio `E_u/(2C_log)=228893999/9500100`, leading magnitude `2|Q0|=76000800`; all Q0..Q3 strictly negative; quadratic discriminants negative; corrected cost≤16 ratio `57144867/2619316`, partial cost≤18 ratio `203557551/8534980`; full descendants `log(1+G)`, `G/(1+G)`, `2G/(1+G)^2` exact fractions match. Byproduct: full `Q4 = -53376077905147/192 < 0`.
  - `OPEN` (scope): all actual 4D SU(2) Wilson H2/O4c/Wall-II/existence/mass-gap/continuum claims remain OPEN. Every replicated result is finite exact strong-coupling spin-network/formal Borel algebra on the lattice `8^4` or its wrapping-free bulk sector. No toy/finite/conditional result is lifted to actual-Wilson.
- **Scope verdict:** PASS on all checked constants, amplitudes, orbit tables, exact series, Borel jets, derivatives, and closed-support counterexample. No erratum found in the inspected strongest claims. Completeness caveat: we independently re-audited every reported orbit representative, fusion validity, symmetry orbit size, exact amplitude and aggregate, but did not re-run from scratch the exhaustive C search that generated the 397 cost-18 orbits; that completeness is inherited and audited at output/reconciliation level. Two of the 181 Mobius-pair orbits (positive non-manifold 36-face cases) exceeded our 3 s referee timeout; the negative pair orbits and all 128 negative closed supports were fully re-evaluated.
- **Key constants:** `122,029 / 2,197 / 15007/4096 / 41081/16384`; `128 × (-1/262144)`; `572+/4-` edge-manifold; `128 × (-2^-31)` closed negative supports; `397 / 20,672`; `10/243, 29/1296, 7/1152, 3/32, 275/512`; `β^18=-7963164917/547930452787200`; `K=38,000,400`; full `Q0..Q3=-38000400, -1831151992, -21234143413, -629276828575/6`; `G0,G1=1124746,-29498956`; `E_u/(2C_log)=228893999/9500100`; `2|Q0|=76000800`.
- **Files:** independent package: `src/x2_eval.py` (from-scratch geometry, 64-symmetry group, exact spin-network evaluator with analytic two-link reduction and binary parity/sign rollback DSU, exact Bessel/Borel engine), `src/x2_audit.py` → `logs/audit.log` (74 PASS / 0 FAIL), `src/x2_closed.py` → `logs/closed_support_audit.log` (14 PASS / 0 FAIL), `src/test_core.py`, `src/test_reduce.py`.
- **One-line public summary:** A from-scratch pure-stdlib replication confirms the exact finite area≤18 spin-network tables, cost≤18 spin-network amplitudes and full corrected Borel-Stokes jet through `u^3 log u`, and independently re-verifies the 128 closed area-32 supports of amplitude `-2^-31` that refute closed-support positivity, with all actual-Wilson conclusions remaining open.
- **Opening exploited → result → ledger change:** exploited the strongest inherited and current campaign claims - the full `β^18`/cost-18 extension, the corrected cost-16 spin-network series audit, the refined area-16/18 and Möbius/closed-support audits, the old and corrected Borel-jet reports, and the campaign chief's new full cost-18 jet/Stokes/descendant reconciliation. Result: independent evaluator reproduces every one of 2,197 orbit amplitudes, all 106+393+4 pair-orbit amplitudes and aggregates, all series/jet/ratio/descendant constants, and the 128-support closed-support counterexample. Ledger change: exact replication evidence supplied for full `β^18`/area-18/cost-18 amplitudes, full cost≤18 Borel jet, refined area-16/18 tables, Möbius amplitudes, and the closed-support `COUNTEREXAMPLE`; no new overclaim.

---

## 1. Independence and method

The replication code in `src/x2_eval.py` imports no seed evaluator, no seed series engine, and no seed orbit code. It implements:

1. **Geometry and symmetry.** Faces are coordinate plaquettes on `Z_8^4` encoded as `site*6+pair`. The 64-element boundary stabilizer is constructed algebraically as D4 on the base 2×2 block coordinates `(x0,x1)` times signed swaps of the transverse coordinates `(x2,x3)`; group closure, face bijectivity (all 24,576 faces), and agreement with the vertex-set definition are checked. Boundary `B0` is computed as the mod-2 XOR of the coarse 2×2 block faces `(0,384,3072,3456)`, giving 8 links matching the oriented boundary loop.
2. **Exact SU(2) spin-network evaluator.** Characters `χ_{twoj/2}` are expanded via Chebyshev recursion in the fundamental character. Fundamental Haar integrals are evaluated by summing link perfect matchings with weight `1/(n+1)!` and contracting the resulting δ/ε index graph using a fresh rollback union-find that tracks binary parity and ε-sign offsets; no code is shared with the seed evaluators. Basic checks: `∫χ_{1/2}^2=1`, `∫χ_{1/2}^4=2`, area-4 support `=1/8`, and agreement with brute-force index summation on small multi-occurrence link networks (`src/test_core.py`, `src/debug_ref.py`).
3. **Analytic two-link reduction.** To evaluate high-multiplicity mixed-spin orbits efficiently, links occurring in exactly two loop slots are eliminated with the exact SU(2) identities `∫χ_j(U A)χ_j(U^{-1}B)dU=χ_j(AB)/(2j+1)` and `∫χ_j(U A U^{-1}B)dU=χ_j(A)χ_j(B)/(2j+1)`; zero spin mismatch returns 0. The reduced loops are then evaluated by the same fundamental pairing evaluator. The reduction was cross-checked against the unreduced evaluator on all area-16 orbit samples, all 2,197 all-half orbit amplitudes by the unreduced evaluator, and all pair-orbit aggregates.
4. **Exact series and Borel engine.** Separate exact `Fraction` engines reproduce (a) the β-series `ρ_{n/2}=(n+1) I_{n+1}/I_1` with `I_m(β)/β` coefficients at `β^{2k+m-1}`, and (b) the Borel jets `Q_N` via `S_ν` hypergeometric log coefficients and the all-order product rule. Closed-form `Q0,Q1` per monomial is independently cross-checked for old, missing, new and full sectors.

## 2. Area≤18 support, orbit, topology and amplitude audit

Commands and full log: `src/x2_audit.py` → `logs/audit.log`.

- Three area≤18 support lists (from independent seed enumerations) are set-equal: 122,029 supports with histogram `{4:1,8:16,10:96,12:308,14:3424,16:16568,18:101616}`; all 122,029 have mod-2 boundary exactly `B0` (0 failures).
- Orbit table has 2,197 rows; counts by area `{4:1,8:1,10:4,12:12,14:76,16:339,18:1764}`; every representative is canonical, every listed orbit size equals the number of distinct images under the independent 64-group, and expanding all orbits yields exactly the 122,029-support set. All 2,197 representatives are face-connected.
- Amplitude table: 433 area≤16 + 1,764 area-18 rows match orbit reps/sizes. Weighted sums reproduce `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`. Area-16 weighted distribution `{1/32768:7160, 1/8192:3136, 1/2048:6272}`. Area-18 distribution `{-1/262144: 4 orbits/128 supports, 1/524288: 1/32, 1/131072: 465/26880, 1/32768: 1271/73696, 1/16384: 23/880}`; positive-only `41089/16384`, negative contribution `-1/2048`.
- **Independent re-evaluation of all 2,197 orbit amplitudes by the unreduced evaluator: 0 mismatches (2.0 s).**
- Negative Möbius sector: exactly 4 negative orbits × size 32 = 128 supports with amplitude `-1/262144`. All four have `V=22,E=40,F=18`, link profile `{1:8,2:32}`, nonorientable; direct evaluation confirms each. Capping each by the flat coarse disk gives `+1/65536` for all four.
- Edge-manifold scan: 576 orbit representatives; 572 positive, 4 negative, 0 sign/orientability mismatches.
- Area-16 corrected sum is `15007/4096` (not stale `137023/36864`); all old-support β coefficients through `β^16` match the corrected table in the next section.

## 3. Cost≤16 / cost-18 pair-orbit amplification audit

Log: `logs/audit.log` sections C-D.

- Pair-orbit metadata: 109 cost≤16 orbits (106 with `∂E≠0`, 4,488 supports including 3 old-support `∂E=0` orbits / 80 supports); 393 cost-18 connected pair orbits (20,528 supports, all `∂E≠0`). All 502 representatives match monomial/cost/area metadata, satisfy link fusion with boundary spin 1/2, and have orbit size equal to distinct images under the independent 64-group.
- **Independent re-evaluation** of all 106 missing cost≤16 orbits gives exactly the nine published missing-sector monomial sums:
  `ρ_{1/2}^8ρ_1:1/8`, `ρ_{1/2}^{10}ρ_1^2:1/32`, `ρ_{1/2}^{12}ρ_1:9/32`, `ρ_{1/2}^4ρ_1^5:2/81`, `ρ_{1/2}^{10}ρ_1^3:1/144`, `ρ_{1/2}^{12}ρ_1^2:7/48`, `ρ_{1/2}^{14}ρ_1:349/256`, `ρ_{1/2}^8ρ_1^4:1/108`, `ρ_{1/2}^3ρ_1^5ρ_{3/2}:2/81`. The 3 `∂E=0` old-support orbits aggregate to `ρ_{1/2}^4ρ_1^6:10/81`.
- All 393 cost-18 connected pair orbits aggregated independently:
  `(1^8,2^5):10/243` (448 supports), `(1^10,2^4):23/1296` (192), `(1^12,2^3):7/1152` (112), `(1^14,2^2):3/32` (2,304), `(1^16,2^1):275/512` (17,472).
- Four disconnected cube-bubble orbits: independent amplitudes `1/10368` (two size-32/16 orbits) and `0` (two orbits), aggregate `((1^10,2^4)):1/216`, `((1^16,2^1)):0`; combined full cost-18 inventory 397 orbits / 20,672 supports with sums `10/243, 29/1296, 7/1152, 3/32, 275/512`.
- Connected-only partial reconciliation: `-7966457717/547930452787200 + (10/243)/2^23` plus disconnected cube `1/(216·2^22) = 36/32614907904` equals full `β^18` exactly.

## 4. Exact series and Borel-Stokes jet

All checks in `logs/audit.log` section D (independent code; 0 failures among 74 total checks).

- β-series: old `β^4..β^16` match `1/128, -1/768, 1/1536, 509/1105920, -165277/849346560, 1515833/11890851840, -3427667/11415217766400`; old partial cost≤16 `β^18=-2733896513/136982613196800`; old full `β^18=-5694677477/547930452787200`. Missing-tail `β^18=-12025021/2283043553280`; new cost-18 lead `36757/32614907904`. Corrected `β^4..β^16`: `1/128, -1/768, 1/1536, 1153/2211840, -185797/849346560, 1692667/11890851840, 51396613/11415217766400`; corrected cost≤16 partial `β^18=-3455397773/136982613196800`; partial cost≤18 `-8580682517/547930452787200`; full corrected connected-odd `β^18=-7963164917/547930452787200`.
- Leading Borel numerator: new cost-18 `K=3,860,480`; missing cost≤16 `K=2,104,704`; old full `K=32,035,216`; total `K=38,000,400`, i.e. `Q0=-38,000,400`.
- Exact Borel jet `Q0..Q3` (all independently reproduced, and cross-checked by closed-form monomial `Q0,Q1` formulas):
  - old cost≤18: `(-32035216, -1531579704, -17612915901, -172458078429/2)`;
  - missing cost≤16: `(-2104704, -96880704, -1064856696, -4940162796)`;
  - new cost-18: `(-3860480, -202691584, -2556370816, -41130808256/3)`;
  - corrected cost≤16: `(-10477264, -457158936, -4768567617, -42041037681/2)`;
  - partial cost≤18: `(-34139920, -1628460408, -18677772597, -182338404021/2)`;
  - **full corrected cost≤18: `(-38000400, -1831151992, -21234143413, -629276828575/6)`**.
- All four Q's strictly negative; quadratic discriminants old `-2168132132522229312`, corrected cost≤16 `-190698041836627008`, partial cost≤18 `-2449377997494651456`, full `-3102129929005353536` are all negative, certifying no positive real zero at quadratic truncation. Machin rational interval certifies `2.69 < c_*=3π²/11 < 2.70`, hence `t=2 < c_*`.
- Stokes ratios: old `191447463/8008804`; corrected cost≤16 `57144867/2619316`; partial `203557551/8534980`; **full `228893999/9500100`**, leading lateral magnitude `2|Q0|=76,000,800`.
- Analytic large-β jet: `G0,G1` old cost≤18 `(923338,-24063276)`, missing `(76896,-1918368)`, new cost18 `(124512,-3517312)`, partial `(1000234,-25981644)`, **full `(1124746,-29498956)`**.
- Descendants under `Φ(G)` for full jet: `log(1+G)`: `πC=-38000400/1124747`, `πE=182361545618776/1265055814009`; `G/(1+G)`: `πC=-38000400/1265055814009`, `πE=2424305800783576/1422867731639180723`; `2G/(1+G)^2`: `πC=85481519796000/1422867731639180723`, `πE=-5453442688027625717040/1600366212557973600652081`. All exact.
- Byproduct at next order (not in the original campaign card): full corrected `Q4=-53376077905147/192`, strictly negative, so no finite-order cancellation appears at `u^4 log u` either.

## 5. Closed-support negativity counterexample

Log: `logs/closed_support_audit.log` (14 PASS / 0 FAIL).

- Plaquette-pair representatives from the two negative area-32 symmetry orbits each have 32 faces, empty mod-2 boundary, one face-connected component, `V=32, E=63, F=32, chi=1`, link profile `{2:62,4:1}`, and each decomposes as the XOR of two negative area-18 Möbius supports (two decompositions found per representative).
- Under the independent 64-group each representative has orbit size 64; the two orbits are disjoint, giving 128 distinct closed supports.
- All 128 distinct closed supports were independently constructed and evaluated with the reduced exact evaluator: every one has empty boundary, is connected, has topology `V=32, E=63, F=32`, `{2:62,4:1}`, and exact all-fundamental amplitude `-1/2147483648 = -2^-31` (0 mismatches). Hence closed-support positivity/nonnegative small-β activity is false in this finite lattice-embeddable spin-network expansion.
- Full unordered-pair-orbit count of the 128 Möbius supports under the independent group: **181** orbits. Independent scan: 2 negative orbits (each `-2^-31`, generating exactly the same 128 negative supports), 177 positive orbits, and 2 heavy positive non-manifold 36-face orbits that exceeded the 3 s referee timeout (both positive in the reference cached scan; see caveat). No zero or other sign was found among the 179 resolved orbits.

## 6. Scope verdicts and errata

- **PASS / no erratum:** area≤18 refined support/orbit/amplitude tables and area sums; Möbius 128 negative supports and topology; edge-manifold 576/572+/4- scan; missing cost≤16 nine monomial sums; cost-18 five monomial sums, full corrected `β^18` and `K`; full cost≤18 `Q0..Q3`, `G0,G1`, Stokes ratio, magnitude, descendants, and connected-only partial reconciliation; 128 closed negative supports amplitude `-2^-31`.
- **Caveats:** (i) the exhaustive search completeness for the 397 cost-18 orbits is inherited from the cited C enumerator and not re-run from scratch (all orbit outputs/amplitudes/aggregates were independently verified); (ii) 2 of 181 Mobius-pair orbits timed out in our 3 s scan; the explicit 128-support negative counterexample is fully verified independently. (iii) Our independent evaluator uses analytic two-link reduction for mixed-spin pair orbits; cross-checks against the unreduced evaluator and exact aggregate constants pass.
- **Actual-Wilson scope:** all results are finite 4D SU(2) strong-coupling graph/spin-network algebra on `8^4`/bulk Z^4 (formal Borel series at `t=2`). They do not prove actual 4D SU(2) Wilson existence, H2, O4c, mass gap, continuum, or Wall-II. The closed-support counterexample refutes a finite spin-network positivity statement only; it does not transfer to the actual Wilson Gibbs measure. No toy-to-Wilson leak was found in the inspected strongest claims. Actual-Wilson status remains `OPEN`.

## 7. Reproduction

Pure Python 3 stdlib; run from package root:

```
python3 src/x2_audit.py          # 74 PASS / 0 FAIL → logs/audit.log (~33 s)
python3 src/x2_closed.py         # 14 PASS / 0 FAIL → logs/closed_support_audit.log (~15 s)
python3 src/test_core.py         # evaluator/series smoke checks
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
