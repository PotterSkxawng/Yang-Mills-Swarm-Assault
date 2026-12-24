# earlier report - Exact adjudication of the product-Gaussian coherence table and certified residual-group bounds

## 0. Bottom line

1. **Exact adjudication (`PROVED` / `COUNTEREXAMPLE`).** The earlier report engine explicitly assumes distinct cut-set blocks are orthogonal (`coh_engine.py`: "Distinct A blocks orthogonal"). That assumption is false (cross-`A` inner product `+1/8` for `alpha=(1,1)`). Consequently its "PROVED sign-Gram C=1" headline is invalid and its finite-`n'` values for every overlapping-cut geometry are wrong.
2. **Independent exact correction (`PROVED`, pure stdlib brute-force torus enumeration).** For the 4D `b=2` straight-path product-Gaussian testbed at `n'=4`:
   - aligned transverse pair `alpha=(1,1),(2,2),(1,2),(3,3)` gives `R_coh/n'^3 = 1/11, 55/111, 11/35, 73/137` (not the stale `1/11, 13/37, 1/5, 415/959`);
   - perpendicular same-base pair `(1,1)` gives `99/140` (not `131/140`); collinear adjacent pair still gives exactly `1`;
   - positive 4-star `m=1` gives `1044495/1049536`; cross 8-star (both signs of all four axes) gives exactly `1`, realized by 8 orthogonal singleton states each of count `n'^3`.
3. **Certified residual search (`PROVED` finite exact computations; no counterexample).** Isolated parallel same-longitudinal-base groups (the only residual class of the earlier report Fourier reduction) have `R_coh/n'^3 < 1` throughout: 2-point adjacent chain `55/111, 92/189, 143/282` at `n'=4,6,8` for `m=2`; 3-, 4-, 5-point transverse chains and 2x2 grids at `n'=4,6,8,10`; full parallel `LxT` arrays `L,T<=4` reach at most `19/22=0.863636` (`n'=4,m=1`).
4. **Sharp constant status (`OPEN`).** Product-Gaussian sharp constant remains `1 <= C_* <= 2` (earlier report/156/166/170); `C=2` and `10/9` remain refuted. All exact configurations tested are consistent with `C_*=1`; the earlier report residual parallel-slice lemma (PS) remains the single unproved step. Actual 4D SU(2) Wilson all-`g` coherence, weighted `(W)`, fibre margin `alpha_D`, and M2 remain `OPEN`.

## 1. Files

- `engine.py` - independent exact `Fraction` full-Gram engine (brute-force and compressed torus counts).
- `check_conflict.py`, `star_compare.py`, `parallel.py`, `cells.py`, `search_residual.py`, `search_full.py`, `search_arrays.py` - adjudication and search scripts.
- `checks.py` → `checks.log`: **24 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
