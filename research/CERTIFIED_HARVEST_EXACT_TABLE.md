# Exact certified harvest table for C18-L1 hot-opening constants and stale-claim adjudication

## Integrator card

- **Exact claims / labels:** `PROVED` (finite exact rational arithmetic, certified outward-rounded exp/pi bounds, and exact finite enumeration; pure Python 3 stdlib, deterministic, seed hashes logged). (i) Independent recomputation of the K=210/K=238 toron Ritz trace ratios from the stored earlier report/earlier report/earlier report cluster certificates: a=1, K=210 even-only fresh X=1 bracket `680.711433 < B210/delta < 680.711773`; K=238 a=1 `(692.795200, 692.795547)`, a=21/20 `(694.443767102, 694.444114324)` (printed 6-dp `694.444114` inward-rounded), a=6/5 `684.829187` (K=238; earlier report `684.827802` conservative) / `671.584847` (K=210 even; earlier report `671.583488`); all reproduced by an independently written trace bound. (ii) K=238 a=21/20 thresholds `beta >= 441/5000` (ratio `1.000682334`), `beta >= 127/500` with `Omega <= 27/8` (ratio `1.000936791`), gap `lambda_1 + 27/8 = 8.1795939 < 9.01085231 < a_*`, gap thresholds `19/125`, `31/50`, escape factors `f_0`, `f_U`, dyadic `l_0` factors, all certified with exact rational endpoints. (iii) Exact restricted-flat `1027/1028` boundary: `1027 < q=1/(exp(2/2055)-1) < 1028` (true `q=1027.0000811029995...`), `D(1027) > 2/137 > D(1028)` with certified margins; true excess `1.1522974029e-9`. (iv) Product-Gaussian coherence testbed exact enumeration: corrected 4-star full-Gram formulas (old earlier report numerator refuted at `n'=4`: `1048591/1572608` vs true `1044495/1572608`), 8-edge star `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)` so Lemma L is false for `n'>8` and `K_W >= 2` (supremum), aligned transverse pair `1/11, 4/21, 9/34`, verified directly. `ERRATUM` / `STALE` adjudications: (a) report C03 checkpoint-1 dossier still cites K=210 a=1 `680.315562` as current; it is the conservative `X=10001/10000` lower bound, superseded by the certified `X=1` bracket `[680.711433, 680.711773]`; (b) earlier report/earlier report unqualified full `beta^18 = -5694677477/547930452787200` and Borel cost<=18 `K=32,035,216` are old-support values, superseded for the connected-odd activity by `beta^18 = -7963164917/547930452787200` and `K=38,000,400` (exact identity verified); (c) earlier report authoritative table still prints `lambda_83 < 15.159950`; exact rational max of `U84_a1.json` is `9474969/625000 = 15.1599504`, so `< 15.159951` is the valid literal bound; (d) earlier report blanket certificate precision `<2^-350` is false literally: only 14/32 stored brackets satisfy it, widest `2^-81.00` (all 32 remain valid outward brackets); (e) earlier report prints `7.5637 delta` for the odd O28 ground contribution `e^{-6.987485897}/delta = 7.5637448...`, a dimensionless multiple of delta, non-material unit slip. `OPEN`: all actual 4D SU(2) Wilson targets, Clay.
- **Scope:** all positive results are exact finite algebra/rational certificates, finite enumeration, or certified interval enclosures of named constants. Toron/K=210/K=238 results are reduced constant-mode local-chart model certificates only; `1027/1028` is a restricted-flat finite-group boundary only; coherence/weighted results are non-gauge product-Gaussian straight-path testbed theorems only. None is an actual 4D SU(2) Wilson proof or conditional Wilson theorem.
- **Constants:** `delta = exp(1/8192)-1 = 1.220777633837710765035...e-4` (exact rational bracket width `1.52e-71`); `c_1 = 11/(3 pi^2) in (0.371511005172, 0.371511007538)`; K=210 a=1 `[680.711433, 680.711773]`; K=238 a=1 `[692.795200283, 692.795546681]`; a=21/20 `[694.443767102, 694.444114324]`; a=6/5 K=238 `684.829187` (earlier report tighter; earlier report `684.827802` conservative), K=210 even `671.584847` (`671.583488` on earlier report brackets); thresholds `441/5000`, `127/500`, `19/125`, `31/50`; `f_0 in (0.7886687759,0.7886687771)`, `f_U in (0.5047487911,0.5047487933)`; `l_0` factors `3.8509217612e-4`, `2.4645937136e-4`; `q=1027.0000811029995...`; `D(1027)-2/137=1.1522974029e-9`, `2/137-D(1028)=1.4192861898e-5`; 8-star `L=2/(n'+8)`, `R_w=2n'/(n'+8)`; 4-star n'=4 `R_w=1044495/1572608`; old-support `beta^18=-5694677477/547930452787200`; connected-odd full `beta^18=-7963164917/547930452787200`; connected-odd Borel `K=38,000,400`; `U84` max `9474969/625000`.
- **Files:** `CLAIM.md`; `checks.py` -> `checks.log` (**65 PASS / 0 FAIL**, pure stdlib, exact `Fraction` + fixed-point integer exp/pi bounds, reads read-only seed JSONs, prints SHA-256 seed hashes); `REPORT.md`.
- **One-line public summary:** Independent pure-stdlib exact recomputation reconciles the K=210/K=238 toron trace certificates, the 1027/1028 boundary, and corrected product-Gaussian weighted coherence, and adjudicates five stale/erroneous headline citations with exact corrections.
- **Opening exploited:** earlier working reports hot-opening certified engines and harvest package: earlier report/467, earlier report/341 K=210/K=238 Ritz certificates, earlier report/earlier report exact 1027/1028 boundary, earlier report/earlier report/earlier report product-Gaussian coherence and weighted-coherence counterexamples, earlier report connected-odd series completion, and the earlier report/393/401/403/405/406/420/462 certified-engine suites.
- **Ledger item moved:** C18-L1 (exact certified harvest table; K=210 Ritz improvement and stale-value correction; coherence/weighted exact reconciliation; 1027/1028 confirmation) and C18-L5 (certified-engine reruns plus stale/erroneous claim register), with actual 4D SU(2) Wilson targets unchanged `OPEN`.

---

## 1. Independent exact computations (`PROVED`, finite/certified)

### 1.1 Trace ratios from stored Ritz cluster certificates

`checks.py` loads the stored cluster endpoints as exact rationals, verifies each block partitions its full index range (even 210, odd 28), and bounds each excited Ritz term using an independently written fixed-point alternating-Taylor `exp(-y)` enclosure at scale `Q=10^60` (101/100 terms after binary halving; lower uses odd truncation + floor squaring, upper uses even truncation + ceiling squaring). It computes `B_lb/delta_ub` and `B_ub/delta_lb` with an exact rational `delta` bracket obtained from a 14-term Taylor expansion of `exp(1/8192)-1` plus geometric remainder.

| certificate | object | independent bracket | reproduced / note |
|---|---|---|---|
| earlier report `cert238_a1.json` | K=238 a=1 all | `(692.795200, 692.795547)` | matches earlier report |
| earlier report `cert238_a1.json` | K=210 a=1 even-only, fresh X=1 | `680.711433 < B/delta < 680.711773` | improves earlier report conservative `680.315562` |
| earlier report `cert238_a21_20.json` | K=238 a=21/20 all | `(694.443767102, 694.444114324)` | printed `694.444114` is inward-rounded; report C03 chief erratum confirmed exactly (valid 6-dp bracket `(694.443767, 694.444115)`) |
| earlier report `cert238_a6_5.json` | K=238 a=6/5 all | `684.829187` (K=238), `671.584847` (K=210 even) | tighter than earlier report's 3e-7 brackets (`684.827802`, `671.583488`); no error |
| earlier report `k210_cert.json` | K=238 / K=210 even a=6/5 | `684.827802`, `671.583488` | both reproduced by our trace bound |
| earlier report `cert210.json` | K=210 a=1 states | `680.315562` at X=10001/10000; `680.711501` at X=1 | confirms earlier report's X=10001/10000 was conservative (X=1 is valid at beta=1) |

Labels: `PROVED` (certified computation, reduced constant-mode local-chart model only).

### 1.2 K=238 a=21/20 thresholds and escape factors

From the a=21/20 clusters: `lambda_0 < 3.2683719`, `lambda_1 < 4.8045939`. With exact rational cube-root ceilings (`X^3 >= 1/beta`):
- `beta_0=441/5000`, `X=70203779469/31250000000`: `B_lb/delta_ub > 1` (`1.000682334`), so `(B^o)` fails for all `beta >= 441/5000` in the reduced model.
- `beta_U=127/500`, `X=315804821897/200000000000`: `e^{-27/8} B_lb/delta_ub > 1` (`1.000936791`).
- Gap: `lambda_1 + 27/8 = 8.1795939 < 9.01085231 < a_*`, allowance `a_* - lambda_1 > 4.2062`; gap thresholds `beta >= 19/125` (`Omega=0`) and `beta >= 31/50` (`Omega <= 27/8`).
- Escape factors: exact Machin `pi` interval and `c_1=11/(3pi^2)` bracket give `f_0 in (0.7886687759,0.7886687771)` and `f_U in (0.5047487911,0.5047487933)`, refining the 6-digit brackets `(0.788668,0.788669)` and `(0.504748,0.504749)`; dyadic `l_0` factors `f_0/2048 in (3.85e-4,3.86e-4)`, `f_U/2048 in (2.46e-4,2.47e-4)`; our tighter intervals are logged.

Labels: `PROVED` (certified computation, reduced constant-mode local-chart model; earlier report's `Omega <= 27/8` branch scope applies).

### 1.3 Exact restricted-flat 1027/1028 boundary

With `x_0=2/2055`, exact rational Taylor bounds give `x_0 < exp(x_0)-1 < 1/1027` (using `S_3 + x_0^4/24/(1-x_0/5) < 1/1027`, margin `7.671e-11`) and `x_0 > 1/1028`; hence `1027 < q=1/(exp(x_0)-1) < 1028`, true value `1027.00008110299953069977...`. Alternating log bounds certify `15 log(1028/1027) > 2/137` (4-term lower bound; true excess `1.1522974029375296e-9`; earlier report's printed `1.152295e-9` is a valid conservative lower bound) and `15 log(1029/1028) < 2/137` (3-term upper bound; true deficit `1.4192861897558584e-5`). Labels: `PROVED` (exact finite rational/finite-group restricted-flat class only).

### 1.4 Product-Gaussian coherence and weighted coherence

Direct exact cube-anchor enumeration (same definitions as the stated straight-path testbed, independently reimplemented in `checks.py`) certifies:
- 4-star `n'=4,6,8`: `D=n'^3+15/256`, `N=n'^6 - n'^3/4 + 15/256`, `B=n'^4+2n'^3-1/16`; at `n'=4`, `R_w=1044495/1572608` while earlier report's omitted-cross-term numerator gives `1048591/1572608` (refuted).
- 8-edge vertex star `n'=4,6,8` (plus exact 8-single-cut closed form at `n'=10,12`): `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)`; at `n'=10`, `L=1/9>1/10`, `R_w=10/9>1`; `R_w<2` for every finite `n'` and tends to `2`, so `K_W>=2` (supremum, not attained). Lemma L (`L<=1/n'`) is false for all `n'>8`.
- Aligned transverse pair `n'=4,6,8`: `R_coh/n'^3 = 1/11, 4/21, 9/34 = 2(n'-2)^2/[n'(3n'+10)]`, consistent with `C=1` and the earlier report table.

Labels: `PROVED` / `COUNTEREXAMPLE` in the product-Gaussian testbed only; actual Wilson coherence/weighted `(W)` remain `OPEN`.

## 2. Certified-engine reruns and stale/erroneous claim register

### 2.1 Engine suites rerun in this slot (pure stdlib, deterministic)

Observed during this slot's session: earlier report `audit.py` 62 PASS / 0 FAIL; earlier report `audit.py` 138 PASS / 0 FAIL; earlier report `checks.py` 222 PASS / 0 FAIL; earlier report `run_audit.py` 47 PASS / 0 FAIL; earlier report `verify_certificates.py` all 69 checks PASS (exit 0); earlier report `replicate.py` 100 PASS / 0 FAIL / 6 controls; earlier report `checks.py` ALL CHECKS PASSED; earlier report `checks.py` ALL CHECKS PASSED; earlier report `verify.py` 1095 PASS; earlier report `checks.py` 71 PASS / 0 FAIL; earlier report `checks.py` 270 PASS / 0 FAIL; earlier report `check_all.py` 29 PASS / 0 FAIL; earlier report `checks.py` 37 PASS / 0 FAIL; earlier report `checks.py` 30 PASS / 0 FAIL. earlier report `ritz84.py` was not rerun in this slot (its stored log remains).

### 2.2 Adjudication table (exact / reproduction in `checks.py` S5)

| # | Stale/erroneous statement | Source (as printed) | Exact adjudication | Label |
|---:|---|---|---|---|
| E-H-1 | K=210 a=1 certified ratio `680.315562`, `Omega>6.5225` | earlier report; report C03 checkpoint-1 dossier "inherited K=210 a=1 ratio 680.315562 conservative" | Valid conservative `X=10001/10000` bound; earlier report (accepted baseline) certifies fresh `X=1` bracket `680.711433 < B210/delta < 680.711773` and `Omega in (6.523138,6.523139)`, independently reproduced here. Cite `680.711433-680.711773` as current; do not quote `680.315562` as the certified value. | `STALE / SUPERSEDED` (no math error) |
| E-H-2 | "complete exact `beta^18 = -5694677477/547930452787200`", Borel cost<=18 `-32035216/pi` | earlier report §0/§4; earlier report synthesis | Old-support expansion value; earlier report connected-odd correction adds cost<=16 missing term `-12025021/2283043553280` plus new cost-18 `36757/32614907904` to give full `beta^18 = -7963164917/547930452787200` and `K=38,000,400` (`-38000400/pi`). Exact identity and numerator sum verified. Old-support value remains correct only under the old boundary-support definition. | `STALE` headline; `PROVED` exact identity |
| E-H-3 | `lambda_83 < 15.159950` | earlier report §0/§4 authoritative table; earlier report public text | Exact max of `U84_a1.json` (83 rationals) is `9474969/625000 = 15.1599504 > 15.159950`; corrected literal bound `< 15.159951` holds. | `ERRATUM` (non-material) |
| E-H-4 | "32 exact dyadic brackets ... resolution `<2^-350`" | earlier report report | All 32 brackets are valid outward brackets, but only 14/32 widths are `<2^-350`; widest is `2^-81.00` (`t_0..t_3`). Correct wording: widths `<2^-350` to `2^-81`. | `ERRATUM` precision claim |
| E-H-5 | "`e^{-6.987485897}/delta = 7.5637 delta`" | earlier report §0 item 3 | Exact ratio `e^{-6.987485897}/delta = 7.5637448...` is dimensionless; write `7.5637` (or `7.5637 x delta` relative contribution), not `7.5637 delta`. | `ERRATUM` unit slip (non-material) |
| E-H-6 | 4-star/overlapping weighted `R_coh`, `R_w` formulas omitting cross-A Gram | earlier report | Refuted by earlier report/081 and our exact enumeration; corrected 4-star n'=4 `R_w=1044495/1572608` (vs old `1048591/1572608`); qualitative `K_W>=2` survives. | `COUNTEREXAMPLE` (testbed) |
| E-H-7 | K=238 a=21/20 upper endpoint printed `694.444114` as outward bracket | earlier report; flagged in report C03 dossier | True upper endpoint `694.444114324`; 6-dp `694.444115` is outward; `Omega in (6.543111,6.543112)` unaffected. Our trace bound reproduces. | `ERRATUM` display rounding |

## 3. Consumer / ledger status

- **C18-L1:** exact harvest table delivered for the K=210/K=238 Ritz, restricted-flat 1027/1028, and product-Gaussian coherence/weighted openings; precise open leaves remain the reduced local-chart/constant-mode transfer to actual Wilson, compact-quotient transfer below `0.21`, nonzero-mode oscillation control, and actual-Wilson coherence/`(W)`/`alpha_D`/M2.
- **C18-L5:** certified-engine reruns all pass; stale/erroneous claim register E-H-1..7 gives exact corrections where applicable and no change to any engine PASS claim.
- **Actual 4D SU(2) Wilson:** `(B^o)`, `(B_tun)`, `E`, `(H2)`, coherence, mass gap, existence and Clay remain `OPEN`.

## 4. Reproduction

From the package directory (seed paths resolve relative to the repository root):

```sh
python3 checks.py > checks.log
```

Pure Python 3 stdlib, deterministic, ~19 s runtime; reads only the named seed JSON files (hashes printed at end of `checks.log`); no network; no `the public repository` edits. Observed final line: `=== SUMMARY: 65 PASS / 0 FAIL ===`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
