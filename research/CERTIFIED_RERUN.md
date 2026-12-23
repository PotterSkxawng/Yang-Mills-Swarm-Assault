# report - Campaign C02 F2: Independent certified rerun of fixed-box 3D SU(2), 2+1D Z2, and 4D (1,1,1) tail/truncation computations

**Slot:** report (Formalization/Reproducibility 2, Campaign C02)
**Labels (strict):** `PROVED`/`EXACT/CERTIFIED` = exact finite rational arithmetic or outward-rounded rational-interval certificates with complete inequalities; `PROVED` algebra = ceiling identity/threshold comparisons; actual 4D SU(2) Wilson fixed-box crossover `X_cont≤1/8192` remains `OPEN`. No actual-Wilson theorem is claimed.

## 0. Deliverable

A clean, self-contained, pure-stdlib rerun package in `the working archive` with runnable manifest (`manifest.json`), exact dependency list (Python 3.9.6 stdlib only: `fractions`, `decimal`, `math`, `json`, `multiprocessing` not used in final shards), reproducible generated tables, logs, and independent checks. The rerun independently regenerates the report exact CG tables from scratch (no copied table as input), independently recomputes the certified 3D SU(2) brackets, gives a **new direct gauge-orbit derivation** of the 2+1D Z2 transfer matrix, and independently recomputes the 4D `(1,1,1)` truncation-tail/ceiling data.

## 1. Independent exact 3D SU(2) CG tables and certified trace intervals (`EXACT/CERTIFIED`)

- `cg3d.py` implements exact SU(2) Clebsch-Gordan coefficients in the multiquadratic field (doubled-spin conventions, rational `Fraction` + squarefree prime masks) and the exact single-plaquette recoupling integral for `M_K`. It was written independently; exact rational entries are asserted (nonempty radical masks raise).
- From-scratch generation (N=2 in 4 independent shards): **N=1, K≤12: 77 nonzero entries; N=2, K≤10: 371 nonzero entries; 0 mismatches** against `the working archive` / `mk_N2_K10.json` (metadata and every entry; `verify_tables.py`). Exact structural identities all pass: `M_0=δ_{nn'}δ_{mm'}δ_{JJ'}(J+1)/((n+1)(m+1))`; vacuum `M_K((0,0,0),(0,0,0))=1/(K+1)`; selected values `M_0/M_1/M_2((1,1,0),(1,1,0))=1/4,1/4,1/6`, `M_{0,1,2}((1,1,2),(1,1,2))=3/4,11/12,3/4`, `M_1((1,1,0),(1,1,2))=1/12`.
- `cert3d.py` independently assembles outward rational intervals (grid `10^45`, exact Bessel/exp positive-term series with geometric tails, Decimal directed-rounding logs, integer-isqrt square roots) and certifies `X(1)=log Tr T−log λ_max(T)` via Rayleigh lower / Collatz-Wielandt upper. **All 12 report rows reproduce with overlapping intervals** (`logs/compare_cert.log`). Several N=2 lower bounds are strictly tightened:
  - N=2, β=1/10: `X∈[0.0469729,0.0520359]` vs report `[0.0158450,0.0520359]`;
  - N=2, β=1/5: `[0.0914262,0.1079369]` vs `[0.0899469,0.1079369]`;
  - N=2, β=1/2: `[0.2238456,0.2952683]` vs `[0.2170559,0.2952683]`.
- **New certified row:** N=2, β=2: `X∈[-1.7995010,1.3761307]` (`EXACT/CERTIFIED`; interval valid, not positivity; tail `δ=7.274` shows the truncation ceiling).
- Consequence (`PROVED` from the certified intervals): every listed N=1/N=2 row with β≤1 certifies `X(1)>0.0042>1/8192=1.220703125×10^{-4}`; in particular the 3D SU(2) `(1,1)` finite box fails the crossover target at β∈[0.05,1] with an exact margin.

## 2. Independent direct gauge-orbit 2+1D Z2 transfer matrix (`EXACT/CERTIFIED`)

**File:** `rerun/z2_spin.py` (no cycle-basis/FWHT input). Enumerates all `2^8` spatial link configurations on the `2×2` torus, quotients by the order-8 vertex gauge group to 32 orbit-sum states, and builds the exact rational transfer matrix `T_{μν}=|O_ν|^{-1} Σ_{σ∈O_μ,σ'∈O_ν} w(σ)∏_e e^{βσ_eσ'_e}` with `t=tanh(β/2)`, `e^β=(1+t)/(1-t)` rational. Exact Fraction traces and Collatz-Wielandt brackets give:
- `t=4/11` (β=0.762140): `X(1)∈[1.380372536351,1.380372536426]`, `X(2)∈[0.962934238187,0.962934238337]`;
- `t=1/10` (β=0.200671): `X(1)∈[0.174444885889,0.174444885891]`, `X(2)∈[0.006302849055,0.006302849059]`.

These overlap report/023/027 certified brackets and confirm the half-angle convention `s=tanh β=2t/(1+t²)` independently.

## 3. Independent 4D `(1,1,1)` slice tail/truncation recomputation (`EXACT/CERTIFIED` + `PROVED` algebra)

**File:** `rerun/fourd_tail.py`; log `logs/fourd_tail.log`.
- Multiplicity totals and parity-sector arrays exactly reproduce report/027: N=1..4 totals `15,99,421,1359` with sector tuples `(1,3×1,3×2,5)`, `(28,3×14,3×8,5)`, `(28,3×39,3×60,96)`, `(285,3×192,3×134,96)`.
- Exact rational-tail rows reproduce earlier working reports at all displayed digits (e.g. β=1/20,N=4: `η=3.6842e-6`, `δ=8.5648e-6`, rel `7.365e-6`, `Tr(DQ_N)≤4.297e-11`; β=1/2,N=4: `δ=1.1340e-2`, rel `2.305e-3`, `Tr(DQ_N)≤7.627e-6`). Minimal `N` for relative tail ≤`1e-4/1e-6/1e-8` at β=0.05..0.5 matches report `(4,5,7),(4,6,8),(5,7,8),(5,7,>8),(5,8,>8),(6,>8,>8)`.
- **Ceiling identity (`PROVED` algebra):** `δ_N / (e^{3β} c_0^3) = 2√r_N + r_N`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)`; verified symbolically from `η_N=√(c_{N+1}c_0²)`, `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`.

## 4. Consumer-bridge constants and audit flags (`PROVED` arithmetic; audit)

**File:** `rerun/bridge_check.py`; log `logs/bridge_check.log`. Exact outward checks: `c=1/8192=1.220703125e-4`; `1−e^{-2c}∈(0.0002441108250,0.0002441108252)<1/450`; `a_*=9.010852311502157…`; `D_69=log(69/68)>2/137=0.0145985401…`; `1−e^{-2/137}<1/69`; `Q∈[e^{-2c},e^{-c}]`.
- **Audit flag (minor, non-numeric):** report `cert3d.py` and `checks_4d.py` use `r=(β/2)^2/((n+2)(n+3))` in their Bessel tail majorant `cmaj`; the correct first series-ratio bound for `I_{n+1}` is `(β/2)^2/(n+2)`. The report certified rows are unaffected because the used term `cm[M+1]` is dominated by the exact `bessel_I_interval` upper bound; the report engine uses the correct ratio and reproduces/tightens all rows.
- **Missing artifacts flagged:** report's 4D Z2 `2×2×2` 131072-state trace table and report's 4×4 2+1D Z2 sector table were **not** independently rerun here (too heavy for this slot); they are logged as remaining independent-rerun gaps, not claimed verified. report's CG tables lacked checksums/provenance; report replaces them with self-generated SHA256-logged tables.

## 5. Reproduction, files, manifest

From `the working archive` (pure stdlib, Python 3.9.6):
```bash
python3 gen_tables.py 1 12                  # N=1 table, ~2 s
for i in 0 1 2 3; do python3 gen_tables.py 2 10 $i 4; done  # N=2 shards, ~15-65 s each
python3 merge_shards.py && python3 verify_tables.py
for i in 0 1 2 3; do python3 run_cert_rows.py $i 4; done && python3 merge_cert.py
python3 compare_cert.py
python3 z2_spin.py
python3 fourd_tail.py
python3 bridge_check.py
```
`manifest.json` records Python/deps, commands, outputs and SHA256 hashes. Exact files: `REPORT.md`, `manifest.json`, `rerun/{iv,cg3d,cert3d,z2_spin,fourd_tail,gen_tables,merge_shards,verify_tables,run_cert_rows,merge_cert,compare_cert,bridge_check}.py`, `rerun/tables/*.json`, `logs/*.log`.

## 6. Bottom line (labels once)

- `EXACT/CERTIFIED` / `PROVED`: independent regeneration of both exact 3D SU(2) CG tables (77+371 entries, 0 mismatches), all 12 report certified 3D intervals reproduced (several N=2 lower bounds strictly tightened), new N=2 β=2 interval, independent 2+1D Z2 orbit-transfer intervals at t=4/11 and 1/10, independent 4D `(1,1,1)` tail/ceiling table, ceiling identity, and consumer constants.
- `PROVED` algebra: `δ_N/||T||_upper=2√r_N+r_N`; purity/threshold dictionary checks.
- `OPEN`: actual 4D SU(2) Wilson fixed-box crossover bound `X_cont≤1/8192`; independent rerun gaps for earlier working reports large 4D Z2 tables.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
