# report - C24 F2: Certified computation, interval arithmetic, and independent replication engine

**Slot:** report (Campaign C24, Formalization/Reproducibility 2) · **Wave:** report · **Snapshot:** 2026-12-23 12:02Z (live wave; counts point-in-time; latest in `audit_summary.json`)
**Labels:** `PROVED` (exact finite algebra / certified rational interval arithmetic / formal series identity), `NUMERICAL` (decimal displays only), `COUNTEREXAMPLE` (finite-group / model-class / proof-gap certificates), `OPEN` (actual 4D SU(2) Wilson and all continuum targets). Audit flags `ERRATUM` mark reproducibility/artifact defects.

---

## 0. Result card

1. **Independent certified engine (`PROVED`; pure Python 3 stdlib).** `certiv.py` is a from-scratch outward-rounded rational interval implementation: `Fraction` endpoints, `IV` arithmetic, `exp/log/sqrt` enclosed by explicit positive series with rational geometric-tail remainders, and adaptive precision. `replicate.py` reads no files, imports only `fractions/sys/certiv`, and recomputes **61 exact/interval checks from definitions: PASS=61, FAIL=0** (`replicate.log`). `run_all.py` is the runnable manifest driver; `MANIFEST.json` records SHA-256 hashes, commands, Python 3.9.6, and exact stdlib dependency lists.
2. **Fresh exact formal-series recomputation through β¹⁸ (`PROVED`).** An independent truncated-Bessel / exact-`Fraction` power-series engine recomputes `ρ_{1/2}, ρ_1, ρ_{3/2}` and the one-step coarse activity `E_c1` through β¹⁸. It reproduces β⁴…β¹⁴, total β¹⁶ `−3427667/11415217766400`, the all-half β¹⁶ `−4103867/11415217766400`, mixed cost-16 `161/2717908992`, known cost≤16 β¹⁸ `−2733896513/136982613196800`, and the area-18 closure `−5694677477/547930452787200 = −2733896513/136982613196800 + 41081/2³²` (plus the decomposition into all-half and mixed A/B pieces). No floating point is used in any equality.
3. **Independent finite-group counterexample check (`COUNTEREXAMPLE`, model class).** For the `G=Z_7` single-site two-parity family `f_±=1±h/20`, the engine certifies `sum h=0`, flat Fourier magnitude `|hat h(k)|²=7` (so `Σ_{k=1}^6|hat h(k)|=6/√7`), `e/20<7/50≤1/4`, `log(21/19)>1/10`, and `36e²>175`; hence `(UCA*)` cannot imply character-basis `(CF)_SN` for the standard unweighted norm. This is not actual Wilson; both remain `OPEN` there.
4. **Exact product-Gaussian Gram and seam algebra (`PROVED` / gap certificate).** The cross-`A` Gram formula is recomputed and certifies `<W_{e,+},W_{ef,(+,+)}>=1/8` and `<W_{e,+},W_{ef,(-,-)}>=-1/8` for `α=(1,1)`: nested overlapping cut sets are **not** orthogonal, so the claimed `A≠A'`-orthogonality step in the earlier sign-Gram proof of `R_coh≤n'³` is a proof gap (concurring with report). Within-`A` sign-Gram entries (`1/4,−1/4` and `3/16,−1/16`), aligned-pair values `1/11,4/21,9/34→2/3`, Wilson `V_2` ratios `25/28,113/120,2095105/2096128`, and seam rows `64n'³−216n'²+248n'−97 = 47,1535,7439,20831,44783` are recomputed exactly.
5. **Spectral, LP, and trace-collision certificates (`PROVED` / `NUMERICAL` brackets).** Certified intervals verify `g(1/8192)>1/4097` (rank-2 `X=1/8192` violates `ψ≤1/4097`), the exact rational certificate `1/16781312−1/67092481=50311169/1125899856515072>0`, `1/8194<x_spec<1/8192`, and the exact LP dual table `K_S=(3/2,1,1,5/4,7/8)` with `λ·d≥p` coefficientwise and `Σλ_i=K_S`. PTE(4,3) exact traces agree for `t=1,2,3` and differ at `t=4` by `720/13⁴=720/28561`. Interval Bessel sums at β=5 bracket `I_1(5)` and the `r_n=I_{n+1}/I_1` tail (`Σ_{n>14}(n+1)r_n=1.241098…e−7`).
6. **Isolated cross-campaign replay: 25/25 entries ALL_PASS, 5211 PASS / 0 FAIL.** `replay.py` copies a representative slot per campaign C01-C23 (plus the C10-F2 and C14-F2 drivers) into a temporary sandbox with repo-relative read-only symlinks and runs its `checks.py`/repro script under a timeout. Every selected slot reproduces its recorded PASS summary (`replay_summary.json`, `replay_logs/`). an earlier working report requires the repo-relative symlink tree (its `checks.py` reads `../../working archive/report/tables/n11_caps.json` via `__file__`); otherwise all selected slots are self-contained stdlib.
7. **Cross-campaign artifact/dependency audit (`audit.py` → `audit_table.csv`, `audit_summary.json`).** At the 12:02Z snapshot the scan sees 500 `report-*` directories (campaign + support/reserve): 439 reports, 263 `checks.py`, 261 `checks.log`, 292 all-pass logs (1 stale-log anomaly: report `run1.log`). Flags: 6 slots import/inspect non-stdlib names (`report,343,346,361,416,460`; only 343 numpy, 346 numpy/scipy, 460 numpy-from-local-pylibs are computation dependencies; 361/416 are environment probes); 18 slots have truly missing local helper modules and 32 have cross-slot bare imports (full lists in `audit_summary.json`); 19 slots have `checks.py` without `checks.log`.

---

## 1. Engine and reproducibility package

| File | Role | Result |
|---|---|---|
| `certiv.py` | outward-rounded `Fraction` interval class `IV`; adaptive Taylor/atanh series with rational tail bounds for `exp`, `log`, `sqrt`; `log2`, `fmt` | shared library, no file reads |
| `replicate.py` → `replicate.log` | independent 61-check exact/interval battery (§2-§4) | **PASS=61 FAIL=0** |
| `replay.py` → `replay_summary.json`, `replay_logs/` | isolated sandbox replay of 25 representative campaign check scripts | **25 ALL_PASS; 5211 PASS / 0 FAIL** |
| `audit.py` → `audit_table.csv`, `audit_summary.json`, `audit.log` | read-only inventory, import/SHA/status audit of all `report-*` slots | snapshot in §5 |
| `run_all.py` → `MANIFEST.json`, `run_all.log` | runnable manifest driver; hashes, commands, dependencies | exits 0 |
| `MANIFEST.json` | SHA-256 of package artifacts, Python 3.9.6, exact stdlib dependency list | regenerated |

**Exact dependencies.** Python 3.9.6 standard library only: `argparse, ast, csv, fractions, hashlib, json, math, os, platform, re, shutil, subprocess, sys, sysconfig, tempfile, time`. No numpy/scipy/sympy/mpmath; no network; no writes outside `working archive/report/`; replay copies slots to a temp directory and removes it.

Reproduce from the repository root:
```sh
python3 working archive/report/run_all.py            # replicate + audit + manifest (~10 s)
python3 working archive/report/run_all.py --replay   # + isolated 25-slot replay (~150 s)
python3 working archive/report/replicate.py          # standalone, no file reads (61 checks)
```

---

## 2. Independent exact/interval checks by campaign

### 2.1 Constants, threshold inequalities, and root-positivity (`PROVED`)

Using `c=1/8192` and outward-rounded intervals:
- `e∈(2.718281,2.718282)`, `e<68/25=2.72`, `e>27/10`;
- `δ=e^c−1` brackets the 22-digit value `0.0001220777633837710763…`, `P=δ/(1+δ)` brackets `1.2206286222255873e−4`, `r_min=(1−δ)/(1+δ)` brackets `0.9997558742755548…`, and `a_*=log(1/δ)` brackets `9.0108523115021573…`;
- `L=log(21/19)>1/10` (via `2atanh(1/20)=0.10008345855698…`);
- pure-`A` root threshold `log(3/δ)/log3∈(9.202,9.203)` with exact checks `δ<3⁻⁸` (T=9 positive) and `δ>3⁻⁹` (T=10 non-positive);
- exact identities `1/8192−1/8194=1/33562624`, `2/8192−1/4097=1/16781312`.

### 2.2 Coherence Gram, nested cross-`A` gap, seam rows (`PROVED`)

For `α=(1,1)` and `μ_A=2^{−Σ_{e∈A}m_e}` the exact inner product is
`α![μ_{A∪A'}·1{σ=σ' on A∩A'} − μ_A μ_{A'}]`; `replicate.py` checks:
`<W_{e,+},W_{ef,(+,+)}>=1/8`, `<W_{e,+},W_{ef,(-,-)}>=-1/8`, disjoint blocks `0`, within-`A` diagonals/offsets `1/4,−1/4` and `3/16,−1/16`.
Consequences: cross-`A` orthogonality fails already at `α=(1,1)`; the product-Gaussian `C=1` proof as written in report/117 has a gap (no claim here that `C=1` is false; actual Wilson `OPEN`). Also checked: aligned-pair `2(1−2/n')²/(3+10/n') = 1/11,4/21,9/34` and limit `2/3`; single-edge `He_2` ratio `2/3`; Wilson `V_2` ratio `n'²(2n'²−2n'+1)/(2n'−1)/n'³ = 25/28,113/120,2095105/2096128`; seam polynomial values and Hamming sum `65+336+594+432+108=1535`.

### 2.3 Exact series through β¹⁸ (`PROVED`)

Formal series in `β` with exact `Fraction` coefficients:
- `ρ_{1/2}=2I_2/I_1=β/2−β³/48+β⁵/768−…`, `ρ_1=3I_3/I_1=β²/8−β⁴/128+β⁶/1920−…`, `ρ_{3/2}=4I_4/I_1=β³/48−β⁵/640+…`.
- All-half `E_c1 = Σ_a A_a ρ_{1/2}^a` with area amplitudes `A_4=1/8, A_8=1/8, A_10=21/32, A_12=77/512, A_14=89/64, A_16=15007/4096` (area 6 absent) gives exactly `β⁴/128 − β⁶/768 + β⁸/1536 + 509β¹⁰/1105920 − 165277β¹²/849346560 + 1515833β¹⁴/11890851840`; at β¹⁶ `−4103867/11415217766400`, at β¹⁸ `−2729195033/136982613196800`.
- Mixed cost-16 `10/81·[β¹⁶](ρ_{1/2}⁴ρ_1⁶)+3/256·[β¹⁶](ρ_{1/2}¹³ρ_{3/2}) = 161/2717908992`; total β¹⁶ `−3427667/11415217766400`.
- Expanding known cost≤16 monomials one order gives `−2733896513/136982613196800` at β¹⁸; area-18 all-half leading `A_18(β/2)¹⁸=41081/2³²`; sum `−5694677477/547930452787200` with identical mixed A/B decomposition. Borel cumulative `16+512+13440+14784+637952+7683584+11520+10752=8372560`.

### 2.4 Other exact certificates (`PROVED` / `NUMERICAL`)

- **Spectral `X/ψ`:** `g(1/8192)=2x−log(1+(e^x−1)²)>1/4097` by interval evaluation; exact rational certificate `1/16781312−1/67092481=50311169/1125899856515072>0`; root `x_spec∈(1/8194,1/8192)` since `g(1/8194)<2/8194=1/4097<g(1/8192)`; `2/8192−1/4097=1/16781312`.
- **Flux/twist LP:** cubic variables `d_1=2/3A+4/3B+2C`, `d_2=4/3(A+B)`, `d_3=2(A+C)`; all five dual vectors satisfy `λ·d≥A+B+C` coefficientwise and `Σλ_i∈{3/2,1,1,5/4,7/8}`; pure-`A` ratios `3/2,3/4,1/2`; `r_req(K=3/2)=1−(2/3)δ/(1+δ)∈(0.9999186,0.9999187)`.
- **PTE(4,3):** `A={1,5,8,12}`, `B={2,3,10,11}` have equal power sums for `t=1,2,3`, difference `720` at `t=4`, so rational traces `Σ(k/13)^t` agree through `t=3` and differ by `720/28561` at `t=4`.
- **Higher-chaos SDPI:** `κ_2(n)=1/(8n²+16n+7)` gives `κ_2(2)=1/71`, `κ_2(3)=1/127`, `κ_2(1)=1/31`; the exact value `1/71` at `n=2` confirms the report `1/127` parenthetical erratum.
- **Bessel at β=5:** positive-series intervals bracket `I_1(5)∈(24.335642142,24.335642143)`, `I_{15}/I_1` etc.; `Σ_{n>14}(n+1)r_n∈(1.240e−7,1.243e−7)` (note: this is our defined tail; earlier working reports define `S_14=Σ_{n>14}(n+1)^2c_n(5)` with character coefficients, a different quantity, so no conflict is asserted).

---

## 3. Isolated replay of campaign checks

Every entry below was run from a fresh temp copy with a 75 s timeout; `replay_summary.json` records return code, elapsed time, parsed PASS/FAIL and recorded original status.

| Campaign | Slot | Script | Fresh result | PASS | Time |
|---|---|---|---|---:|---:|
| C01 | report | checks.py | ALL_PASS | 28 | 1.4 s |
| C02 | report | checks.py | ALL_PASS | 43 | 32.7 s |
| C03 | report | checks.py | ALL_PASS | (unquantified) | 1.2 s |
| C04 | report | checks.py | ALL_PASS | 403 | 6.1 s |
| C05 | report | checks.py | ALL_PASS | 30 | 2.7 s |
| C06 | report | checks.py | ALL_PASS | 107 | 10.5 s |
| C07 | report | checks.py | ALL_PASS | 25 | 2.3 s |
| C08 | report | checks.py | ALL_PASS | 53 | 1.4 s |
| C09 | report | checks.py | ALL_PASS | 68 | 2.5 s |
| C10 | report | checks.py | ALL_PASS | 60 | 2.9 s |
| C10-F2 | report | src/reproduce.py | ALL_PASS | 65 | 1.3 s |
| C11 | report | checks.py | ALL_PASS | 157 | 0.8 s |
| C12 | report | checks.py | ALL_PASS | 178 | 3.9 s |
| C13 | report | checks.py | ALL_PASS | 133 | 12.1 s |
| C14 | report | checks.py | ALL_PASS | 66 | 6.2 s |
| C14-F2 | report | verify_c14.py | ALL_PASS | 135 | 14.1 s |
| C15 | report | checks.py | ALL_PASS | 34 | 13.7 s |
| C16 | report | checks.py | ALL_PASS | 102 | 1.6 s |
| C17 | report | checks.py | ALL_PASS | 126 | 2.4 s |
| C18 | report | checks.py | ALL_PASS | 188 | 0.9 s |
| C19 | report | checks.py | ALL_PASS | 2663 | 1.0 s |
| C20 | report | checks.py | ALL_PASS | 229 | 1.2 s |
| C21 | report | checks.py | ALL_PASS | 31 | 0.8 s |
| C22 | report | checks.py | ALL_PASS | 227 | 8.9 s |
| C23 | report | checks.py | ALL_PASS | 60 | 1.3 s |

Total: 25/25 ALL_PASS, 5211 reported PASS, 0 FAIL.

---

## 4. Errata, dependency, and missing-artifact flags

| ID | Type | Location | Finding / required action |
|---|---|---|---|
| R1 | `ERRATUM` (stale log) | `report/run1.log`, `run2.log` vs `replicate.log` | Draft logs assert `<W_{e,+},W_{ef,(+,-)}>=-1/8` and fail (155/1, 258/2); exact value is **+1/8** because the signs agree on the shared edge `e` (our `replicate.py` S2.1/S2.2). Final `replicate.log` is 271 PASS / 0 FAIL. Remove stale draft logs so audits do not misread them. |
| R2 | `ERRATUM` (check bug, fixed) | `report/checks.py` S0 pi check | At the 16:48Z snapshot `pi_ref=314159265358979323846264/10²³` was outside the 1e−35 pi bracket because `pi_ref` is a 23-digit truncation, not π; check failed (PASS=422 FAIL=1). By 17:24Z `checks.log` is 423/0. If retained, compare a correctly rounded π value or widen the reference tolerance. |
| R3 | Portability flag | `report/checks.py` | Pure stdlib, but reads `ROOT+'/working archive/report/tables/n11_caps.json'` with `ROOT=dirname(__file__)/../..`; it fails if the slot is copied alone outside a repo-shaped tree. Our replay uses a temp repo-root symlink tree. Other selected slots are self-contained. |
| R4 | Missing local modules | 18 slots (see `audit_summary.json`) | E.g. an earlier working report imports `certify_slice_fast`; `report/127/128/473` import `seamlib`; an earlier working report imports `reduced_eval`; an earlier working report imports `exact_eval`; an earlier working report imports 6 helper modules; an earlier working report imports 4. Their `checks.py` cannot run standalone from the slot as deposited; report/log claims were not independently replayable by our harness. Repair by depositing the helper files or removing the check dependency. |
| R5 | Cross-slot bare imports | 32 slots | Modules exist in another earlier working reports slot (`ritz_lib`, `vnz_scan`, `spin_integral_v185`, `sn_v3`, `z2_tube_exact`, etc.) but are imported without a path/vendoring; replay requires repo-wide `working archive/` on `sys.path` or an explicit path insertion. List in `audit_summary.json`. |
| R6 | Non-stdlib requirement | an earlier working report, an earlier working report, an earlier working report | Computational scripts require `numpy` (343), `numpy+scipy` (346), or `numpy` from a slot-local `pylibs` directory (460). `report/416` only probe numpy/scipy availability. These are the only non-stdlib campaign computations found in the scan. |
| R7 | Transient failing check (reserve) | `report/checks.log` | Mid-wave snapshot showed `PASS=65594 FAIL=4`: four ANOVA `d=2` checks (`linear x0`, `product x00*x11`, `product x00*x01`, `plaquette 00-10-01-11`) report `En`/`var`; the slot was subsequently rewritten and now logs `PASS=318 FAIL=0`. Kept as a live-audit example; refresh `audit.py` at integration time. |
| R8 | Coverage gap | 19 slots with `checks.py` no `checks.log`; 61 slots no report at snapshot | Live wave; unlanded/working slots predominate. Re-run `audit.py` at integration time for current counts. |

No actual 4D SU(2) Wilson theorem is claimed by this package. The independent exact computations certify finite algebra, finite-group/model-class counterexamples, formal series, and reproducibility status only; actual Wilson `(B°)/(B_tun)`, `(H2)`, `(CTL)_s`, SDPI, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
