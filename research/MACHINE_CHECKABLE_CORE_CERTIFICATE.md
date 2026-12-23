# report - F1 Formalization/Reproducibility: Machine-Checkable Core Certificate for Non-KP Polymer Positivity (Campaign C07)

**Role:** F1 Formalization/Reproducibility. **Scope:** exact finite/rational core of the fixed-coupling 4D SU(2) strong-coupling polymer/sheet expansion. **No actual 4D SU(2) Wilson mass-gap, uniqueness, or continuum theorem is claimed; Clay remains OPEN.** Labels are stated once at the end.

## 1. Deliverables (all in this slot)

- `src/certify_core.py` → `logs/certify_core.log`, `tables/certificate.json`: pure-stdlib, exact integer/`Fraction`, file-independent certificate generator/checker. **58 PASS / 0 FAIL in 26.2 s** (Python 3.9). It re-derives from scratch:
  1. **Cube compatibility graph:** 78 neighbours, 1062 edges, degree histogram `{22:12,24:48,34:6,42:12}`, shared-link histogram `{1:60,4:18}`, exact independence polynomial `P_78(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (total 532,956 independent sets).
  2. **Sturm/rational core:** exact squarefree Sturm chain for `Q(x)=P_78(-x)`; 8 simple positive roots isolated in rational brackets; nearest modulus bracket `[0.024190252493510478, 0.024190252493511366]`.
  3. **Exact Bessel enclosures (positive series + geometric tail) and thresholds:** cube-KP bracket `[1.40259554,1.40259555]` (using rational `e` bracket), Shearer zero-free bracket `[1.40434814,1.40434815]`, local-zero bracket `[1.96162046,1.96162047]`; at `β=2.2`, `w_cube>r_min` and `P_78(w_cube)∈(8.786,8.787)`.
  4. **Exact link matching:** `L(k)=2^m/(m+1)!·nadm(k)` with exact `nadm` recursion; checks `L(1,1)=1, L(2,2)=4/3, L(3,3)=2, L(4,4)=16/5, L(2,2,2)=8/3`; degree-2 `L(k,k)=2^k/(k+1)` collides with loose Catalan `C_k`.
  5. **Multi-sheet family identities:** doubled-cube `N_2=49152>3·5^5=9375`; tripled-cube counterexample B `12·(6·3·2^5)·6^12=15,045,919,506,432>3·5^17`; all-`k`-cycle family `N_k=12(k!)^12((k-1)!)^6` satisfies `N_4=20,446,719,959,719,867,318,272>3·5^23` and `N_7>3·5^41`, and beats `3·5^{6k-1}` for `k=4..7`. Exact weighted cube-family bound: `8.485433e-10` at `β=0.539`, `8.676288e-10` at `β=0.54` (k=2..12).
  6. **Profile-row exact arithmetic:** published `β=0.553` parity feasible row (dedup counts) gives total `0.015213459813 < 0.01544`, margin `2.265e-4`; `β=0.539` parity even-tail row gives total `0.009228331923 < 61/4000`, margin `6.022e-3`. These certify the arithmetic of the named formal profiles only (see labels).
- `lean/W38_117_Core.lean` → `logs/lean_check.log`: core-Lean 4 formalization (no Mathlib imports, no `sorry`) of the finite arithmetic core: `decide`/`native_decide` theorems for doubled/tripled cube counts, `N_4`, `N_{5,6,7}` inequalities, degree-2 `L(k,k)` values (`k=1..4`), and `F=6k` even. Checked with the pinned toolchain `leanprover/lean4:v4.37.0-rc2` via the direct toolchain binary; **EXIT=0**. `#print axioms` audit: `doubled_cube_counterexample` and `Ldeg2_values` depend on no axioms; the three `native_decide` theorems depend only on their local generated `native_decide.ax_1_1` compiler-trust axioms; `cubeFamily_F_even` (proved by `omega`) depends only on `[propext, Classical.choice, Quot.sound]`. No `sorryAx` appears.

## 2. Statement-fidelity / axiom / constant audit

- **No `sorry`, no extra axioms, no Mathlib import:** Python certificate is self-contained; Lean file uses only core Lean (`Init`) and contains no axiom declarations. `decide` theorems add no axioms; `native_decide` adds only the standard native-evaluation trust (recorded here; a fully axiom-free replay can replace it by `decide` at higher runtime cost).
- **`N_k` vs counterexample B:** the all-`k`-cycle formula gives `N_3=12·6^12·2^6=1,671,768,834,048`; the `15,045,919,506,432` count is the distinct report counterexample B (one transposition + five 3-cycles). The divergence theorem is unaffected (all-`k`-cycle family already exceeds `3·5^{6k-1}` for every `k≥4`, with growth `N_k^{1/(6k)}→∞`). This distinction should be kept in public text.
- **Parity lemma:** `H_2(Z^4;Z_2)=0` (every finite mod-2 2-cycle bounds a finite 3-chain; each 3-cube has 6 faces); odd-`k` plaquettes form a mod-2 cycle, hence `F=Σk_p` is even. Quoted as `PROVED` from the campaign's source; our finite certificate verifies the `F=6k` evenness on the all-`k`-cycle family.
- **Labels preserved:** the `0.539`, `0.5398`, `0.5402` hybrid certificates remain `PROOF SKETCH WITH GAPS` (the old `3·5^{F-1}` tail count is refuted; `(FC≤16)` completeness is open; a weighted seam/mixed-`k` all-order tail is missing). The `β=0.553`/`0.556` parity-profile rows are `PROVED` arithmetic only for the named formal profile; `0.556` additionally depends on quoted embedded-shell counts. Old `0.539` arithmetic is reproduced but not promoted. `(FC≤16)`, shells `F=18..22`, growth `μ≤4.47`, weighted seam tail, crossover `2.2`, and actual 4D SU(2) Wilson all remain `OPEN`.

## 3. Consumer bridge

This package is the reuse-ready finite/rational core for Campaign C07: downstream certificates can cite `tables/certificate.json` and the 58 exact checks instead of re-running graph/Sturm/Bessel/link-match arithmetic. It supports the campaign's `PROVED` local-graph/Sturm/link-matching/multi-sheet-family results and its parity-profile ceiling arithmetic; it does **not** close the weighted seam tail, `(FC≤16)`, or any actual-Wilson input.

## 4. Reproduction

```sh
python3 src/certify_core.py            # 58 PASS / 0 FAIL, writes tables/certificate.json
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean lean/W38_117_Core.lean
```

**Final labels:** finite graph/Sturm/root brackets, Bessel threshold brackets, exact link-matching values, multi-sheet family identities/divergence, weighted cube-family bound, `0.553`/`0.539` profile-row arithmetic, Lean finite core: `PROVED` (native Lean checks flagged); `0.539-0.5402` hybrid certificates: `PROOF SKETCH WITH GAPS`; weighted multi-sheet tail, `(FC≤16)`, shells through 22, growth `μ≤4.47`, actual 4D SU(2) Wilson/Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
