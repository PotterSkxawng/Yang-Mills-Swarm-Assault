# report (C08 F2) - Independent reproducibility package for Constructive RG, `(CF)_SN`, spin-network positivity, and terminal landing

**Slot:** report (Campaign C08, Formalization/Reproducibility 2) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** `rerun.py` (independent pure-stdlib implementation, no imports of earlier working reports code), `checks.log` (**62 PASS / 0 FAIL**, exit 0, ~2.6 s), `manifest.json` (hashes, dependencies, expected summary, caveats), `make_manifest.py`, `verify_manifest.py`, this `REPORT.md`.
**Reproduce:** `cd [redacted]/yang-mills && python3 the working archive` (verifies hashes and byte-identical deterministic rerun; `MANIFEST_VERIFY PASS`).

---

## 0. Rerun result in one screen

This slot is an **independent rerun and packaging** of the C08 key computations/checks. I reimplemented the arithmetic from definitions rather than importing or copying sibling scripts: my own `Fraction` power-series engine, my own exact Racah `6j` evaluator, my own exact fundamental SU(2) spin-network contraction with link Haar projectors `P_2`/`P_4` and variable elimination, my own `Decimal` Bessel ratios and threshold searches. Every one of the inherited headline numbers below reproduced exactly (62/62 checks).

| Block | What was rerun | Result | Label |
|---|---|---|---|
| A | Bessel series `r1=I2/I1`, `r2=I3/I1`, `t=2r1`; exact `e1=E[chi_1]` through `β^14`; `a2=3r2^4`; Newton `β_eff`; Wilson mismatch; bent-loop residual; report errata item 6 | All exact `Fraction` coefficients match: `e1=β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840`; `a2[β^8]=1/110592`; `β_eff=β^4/64−β^6/384+β^8/768`; `3r2(β_eff)=β^8/32768`; ratio `8/27`, mismatch `19/884736`; bent residual `6r1^10=3β^10/524288`; `6(1/2)^10=3/512=1024·3/524288` | `PROVED` exact series/algebra |
| B | Exact 2D SU(2) torus normalization and landing | `Z_1=(e^β−I_0)/β` series `1+β/4+β²/6+5β³/192+β⁴/120+11β⁵/11520`; report toy `1+β/8+5β²/36+3β³/256+89β⁴/14400+11β⁵/27648`; `D_1` exact `0.999040` vs toy `0.504510`; 2D landing `X(0.3626,2)=4.365e−9`, `X(1,2)=1.108e−5`, `X(2.2,3)=1.012e−6` all `<1/8192`, with `T_0−1` failing in all three | `PROVED` formula; `NUMERICAL` Decimal values |
| C | Reference-smallness at `β=2.2`; bare-reference KP thresholds | `Z_p=c0=1.740086`, `u=0.740086`, `20eu=40.235`; face sum `Σ a_m/a_0=1.610927`; `e^2.2−1=8.025>1/(4e)=0.09197`; single-face KP thresholds `0.534215` (`t_m`), `1.009400` (`b_m`), `1.983351` (`r_m=b_m/(m+1)`); all margins positive at 2.2 | `NUMERICAL`/`PROVED` rational bounds |
| D | Exact `6j` symbols; 4-fundamental link tensor | `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}={0 1 1;1 1 1}=−1/3`; controls `+1/6`; exact orthogonality; counts `272/566` negative/nonzero on doubled spins `0..4`, `180/363` on twice-spins `1..4`; `T=P0⊗P0+(1/3)P1⊗P1` and pairing-basis coefficients `(+1/3,+1/3,−1/6,−1/6)` verified on all 256 tuples | `PROVED` finite exact |
| E | Independent exact fundamental spin-network contraction; product-`N_e` and fusion | plane `2×2` `=1/16`; cube `=1/16`; two-cube single-seam `=1/256`; three-cube chain (18 faces, 34 links) `=1/4096`; abstract 4-plaquette non-lattice support `=−1/8`; mixed-spin values `1/81, 1/1296, 1/20736` checked arithmetically; cube exact `1/16≠∏N_e=1`; `N_e(m^6)=((m+2)^4−m^4)/16` via fusion DP for `m≤8`; `β_fus=0.6977261331...`; `R_1(2.2)=401.66`, `R_2(2.2)=521.62`; `max_m R_m(32)=5.656e12` at `m=9` | `PROVED` finite exact; `COUNTEREXAMPLE` to `∏N_e`; `NUMERICAL` ratios |
| F | `(UCA*)` quantifier counterexample, wrapping repair, pressure ceiling, spectral calibration, constants | literal `(UCA)` counterexample `D=256 ln(1.01)=2.5472847>2/137` with rational certificate `1592/625`; common activity `D=0`; wrapping `16+16/16=17` under `e^{−can}≤1/16`, universal `32`; `n_crit(17)=19`, `n_crit(32)=20`; `max(a/4)e^{−a}=1/(4e)`; `(3/2)`-toy `log=0.405465>1/(4e)` and `1/(2e)`; rank-2 certificates `50311169/1125899856515072>0` and sharp `201277441/4504149265747968>0`; `g(1/8192)>1/4097>g(1/8194)`; `x_spec=0.00012204796621382701...` root of `g=1/4097`; `2/8192−1/4097=1/16781312`; `4093/274945015808`; `C_*=1708/25`, `q=3416/3425`; `x_B=0.002711571818314...` root of `Φ_*=2/137`; `s_*=0.002715251454`; `δ_10^max=0.0009892662648<x_*`; 463 monomials; `c_G²γ_2=c_*` | `PROVED` exact arithmetic; `COUNTEREXAMPLE`/`NUMERICAL` labelled |
| G | report finite-group `Z_7` separation arithmetic | Legendre `h=[0,1,1,−1,1,−1,−1]`; exact cyclotomic Gauss norm `|Σ h(x)ζ^{−kx}|²=7` for `k=1..6`; `f_±=1±(1/20)h` positive normalized; `L=log(21/19)>1/10`; `L·6/√7>3/(5√7)>1/(2e)` (`9/175>25/729`); budget `e/20<7/50≤1/4` | `PROVED` finite arithmetic; supports report `COUNTEREXAMPLE` in `Z_7` model class |

**What this certifies:** the inherited C08 exact finite/rational/Decimal core is independently reproducible from definitions with zero third-party dependencies, deterministic output, and hashed inputs/outputs. **What it does not certify:** no actual 4D SU(2) Wilson theorem is established or re-verified; `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, spin-network global sign, and Smith seed `E` remain `OPEN` for actual Wilson.

---

## 1. Independent-implementation details (why this is not a wrapper)

- `rerun.py` reads **no files** and imports only `math`, `fractions`, `decimal`, `itertools` (Python 3.9.6; compatibility `>=3.8`). It never imports earlier working reports sibling code.
- **Series:** `I_n(β)=Σ_k (β/2)^{2k+n}/(k!(k+n)!)`; ratios via truncated `Fraction` division; composition/Newton inversion implemented directly. The `e1(t)` expansion from the exact one-step marginal is used as the inherited input, then independently expanded and cross-checked against `2r1^4+32r1^8` and the full `β^10` coefficient.
- **Recoupling:** exact Racah sum `S·√D` in `Fraction`; counters over doubled spins `0..4` (`5^6` tuples) and `1..4` (`4^6`); link-tensor identity exhaustive over `2^8` bit tuples.
- **Spin networks:** trace loops give corner variables; each link occurrence is expanded via `U^{-1}_{ab}=(−1)^{a+b}U_{1−b,1−a}`; link Haar integrals use `P_2(r;c)=ε_{r1r2}ε_{c1c2}/2` and `P_4` in the two-pairing Gram-inverse form `(+1/3,−1/6,−1/6,+1/3)`; factors are contracted by min-fill variable elimination. Cubes are generated as oriented 4D 3-cube boundaries; `C_1=[0,1]^3×{0}`, `C_2={0}×[1,2]×[0,1]^2`, `C_3={0}×[2,3]×[1,2]×[0,1]` reproduce the single-seam and chain geometries.
- **Thresholds/Decimal:** 70-digit `Decimal` Bessel ratios; ternary search for `min_a [Σ ratio_m e^{am}−a]`; bisection for `β_fus`, `x_spec`, `x_B`.
- Manifest `manifest.json` records SHA-256 of `rerun.py`, `checks.log`, helper scripts, and read-only hashes of the earlier working reports cross-reference reports/scripts audited; `verify_manifest.py` re-runs `rerun.py` and requires stdout byte-identical to `checks.log`.

---

## 2. Inherited-constant audit and flags

1. **Wrapping factor `17` vs `32` (confirmed, `PROVED` arithmetic).** `17C n_0^4 e^{−ca n_0}` is valid only under `e^{−ca n_0}≤1/16`; the universal bound is `32C n_0^4 e^{−ca n_0}`. Our rerun checks both `16+16/16=17` and `16+16=32`, and `n_crit` values `19` vs `20` at `C=c=a=1`. Recommendation: put `e^{−can_0}≤1/16` into `n_0^crit` or state `32C` (report/133 already adopt this).
2. **Errata-queue item 6 false alarm (confirmed).** `r_1=I_2/I_1=β/4+…`, while `t=2r_1=β/2+…`; hence `6r_1^10=3β^10/524288` is correct and the reported factor `1024` arose from `6(β/2)^10=3β^10/512`. No correction to report is warranted.
3. **Notation collision `r_m` (flagged).** report series sections use `r_m=I_{m+1}/I_1`; KP-threshold sections use `r_m=I_{m+1}/((m+1)I_1)` (toy-normalized). This rerun uses unambiguous `b_m=I_{m+1}/I_1`, `t_m=(m+1)b_m` (actual character ratio `a_m/a_0`), `r_m^{KP}=b_m/(m+1)`. Public consumers should avoid bare `r_m`.
4. **`X` vs `ψ` thresholds (confirmed, calibrated).** `X≤1/8192` does **not** imply `ψ≤1/4097`: rank-2 spectrum at `X=1/8192` gives `ψ=g(1/8192)=2.4412572202×10^{−4}>1/4097=2.4408103490×10^{−4}` (both `50311169/1125899856515072` and the sharper chief bound `201277441/4504149265747968` are positive exact rationals). Correct universal implications: `X≤1/8194⇒ψ<1/4097`; `ψ≤1/4097⇒X≤x_spec=1.2204796621382701×10^{−4}`. `x_spec` is distinct from `x_B=0.002711571818…` (the `E⇔(B_*)` consumer root). Any `(CB1)` statement using `X≤1/8192⇒ψ≤1/4097` needs the rank/1/8194 repair.
5. **`(CF)_SN⇒(UCA*)` direction only.** report's `Z_7` model-class counterexample shows unweighted character-basis `(CF)_SN` is strictly stronger than `(UCA*)`; the safe consumer chain is `(REF)_KP+(CF)_SN⇒(UCA*)⇒E` (conditional on standard KP), not equivalence. My rerun independently reproduces the arithmetic behind that separation.
6. **Mixed-spin seam values (caveat).** The independent contraction here exactly evaluates all-fundamental plane/cube/seam/chain and abstract `−1/8`; mixed-spin values `1/81, 1/1296, 1/20736` are checked as exact `d^{-4}`-product arithmetic and against sibling finite evaluations (earlier working reports/report), not recomputed by a higher-spin contraction in this slot.
7. **Missing/interrupted artifacts.** (i) report `enum12.py` weight-12 `2^4`-torus spin-network enumeration was interrupted (partial `enum12.log`, not a claim); report's weight-11/12 odd-cohort negative scan is explicitly partial (timed out at 1200). (ii) No Lean replay in this F2 slot (F1 report provides kernel-checked core, 34 theorems, standard axioms only). (iii) No non-stdlib requirements exist for this rerun; internal-only citations are hashed in `manifest.json`.

---

## 3. Files and reproduction manifest

- `rerun.py` - independent 62-check suite (sections A-G).
- `checks.log` - captured stdout, `SUMMARY: PASS=62 FAIL=0`, exit 0.
- `manifest.json` - hashed files, read-only references, Python/dependency metadata, expected summary, caveat list.
- `make_manifest.py`, `verify_manifest.py` - rebuild/verify manifest and deterministic rerun.
- Standard library only (`math`, `fractions`, `decimal`, `itertools`); no file reads by `rerun.py`, no network, no external packages.

Reproduce from `[redacted]/yang-mills`:
```sh
python3 the working archive > the working archive
python3 the working archive
python3 the working archive
```

**Labels (final):** all finite/rational/Decimal reproductions above are `PROVED` exact arithmetic/finite computation or `NUMERICAL` where Decimal values are used; literal-`(UCA)` failure, the abstract pressure tower `E⇏(UCA*)`, product-`N_e`, the rank-2 `X/ψ` counterexample, the non-lattice `−1/8` support, and the `Z_7` norm separation are `COUNTEREXAMPLE` in their stated (finite/abstract/model) classes; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, spin-network global sign, `E`, and the mass gap are `OPEN`. No actual-Wilson breakthrough is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
