# Sectorwise PSD-Index Trace Certificate on the 4D SU(2) Wilson `(1,1,1)` Slice: `T_cert(3/2)=16`, `T_cert(2)=27`, and the Sharp `mu*` Threshold for `T=26`

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite-dimensional operator algebra): sectorwise PSD-index trace-power bound. For a positive self-adjoint transfer operator `T=D^{1/2}KD^{1/2}`, `B=PTP`, the Weyl/compression inequality `lambda_k(T) <= lambda_k(B) + ||QTQ||` holds for every eigenvalue index `k>=1` with multiplicities (zeros padded), together with `lambda_0(T) >= lambda_0(B)` and `sum_{k>=dim P} lambda_k(T) <= Tr(QTQ)`. This yields an all-`T` upper bound on `theta_T=sum_{j>=1}(lambda_j(T)/lambda_0(T))^T` using the per-index shift `mu_e` instead of the total-sector trace tail `delta_e` or the gap exponential.
  2. `PROVED-CONDITIONAL` (exact rational arithmetic; conditional on stored floating quadrature eigenvalues of `P_4TP_4` at `beta=1.5,2.0`, q6 grid): applying (1) to the earlier report q6 `nmax=4` spectra with exact rational Bessel/`exp` tail intervals gives
     - `beta=3/2`: `theta_15^up=1.96294847e-4 > delta`, `theta_16^up=1.03265172e-4 < delta`, hence **`T_cert(3/2)=16`** (was `17`; equals the numerical `T_min=16`; margin `15.4%`).
     - `beta=2`: `theta_26^up=1.71409467e-4 > delta`, `theta_27^up=1.17716428e-4 < delta`, hence **`T_cert(2)=27`** (was `30`; numerical `T_min=26`; margin `3.6%`). Independent q5-grid cross-check (earlier report normalized q5 spectrum, earlier report q5 `lambda_0^P=122.979397`): `theta_26^up=1.60140e-4>delta`, `theta_27^up=1.09690e-4<delta`; `T_cert(2)=27` on both grids.
  3. `PROVED-CONDITIONAL` / sharpened bottleneck: at `beta=2`, `nmax=4`, the top three flux eigenvalues alone make `theta_26^up<=delta` fail iff `mu_flux` exceeds the sharp threshold `mu*=0.507840`; the certified `nmax=4` value is `mu_flux=1.633337788` (3.2x too large). The parity-resolved `nmax=5` value is exactly `e^6 max(c_7c_0^2,c_6c_1c_0)=0.0993139` (matching earlier report's `0.0993139`), a factor `5.1` below `mu*`; `T_cert(2)=26` follows at `nmax=5` provided the retained ratio satisfies `lambda_flux^P(5)/lambda_0^P(5) <= 0.677061` (current `nmax=4` ratio `0.673805`; headroom `0.48%`). `T=25` is unreachable from this bound (threshold ratio `0.666600`). No `nmax=5` raw spectrum was computed.
  4. `PROVED` audit: the `"O(864)"` norm-only ceiling quoted in the report lane brief does not occur in any of the ten C01 seed artifacts (`0` hits); the proved norm-only ceiling is `delta_N^sharp=e^{3 beta}c_0^3 sqrt(r_N)/(2-sqrt(r_N))=delta_N^{report}/(4-r_N)` sharp in `0<=K<=M I` (earlier report Thm 1 / earlier report Thm 2.1). This report does not weaken that sharpness theorem; its PSD-index bound is a different inequality valid for the actual Wilson slice.
- **Scope:** all non-algebra numbers are the fixed spatial `(1,1,1)` torus at `beta=3/2,2`, `nmax=4`, conditional on stored double-precision quadrature eigenvalues (not interval-certified in the quadrature). Exact interval-certified `P_4TP_4` entries, `nmax=5` spectrum, the moving principal tuned box, actual 4D SU(2) Wilson `X_N(s)<=1/8192`, `(B_tun)`, `(P)`, Smith `E`, and mass gap remain **OPEN**.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4` (exact rational bracket, width `<1e-55`); `mu_flux(N=4)=1.633337788`, `mu_0(N=4)=0.229294905`; `mu_flux(N=5)=0.0993139`; `mu*=0.507840`; `T_cert(3/2)=16`, `T_cert(2)=27`.
- **Files (all under `the working archive report/`):** `CLAIM.md`; `tcert_psd.py` -> `tcert_psd.log` (exact rational/outward-rounded certificate run, exit 0); `checks.py` -> `checks.log` (**15 PASS / 0 FAIL**, exit 0); this `REPORT.md`.
- **One-line public summary:** A sectorwise PSD-index trace-power bound with exact rational tail intervals lowers the certified all-time trace threshold on the 4D SU(2) Wilson `1^3` slice to `T_cert(3/2)=16=T_min` and `T_cert(2)=27`, and pins the precise `nmax=4` bottleneck `mu*>0.507840` for reaching `T=26`.
- **Opening exploited:** earlier report Lemma 1.1 (PSD compression bound `lambda_k(T)<=lambda_k(PTP)+||QTQ||`) and its q6 `nmax=4` spectrum at `beta=1.5,2.0`; earlier report Thm 1 / earlier report Thm 2.1 sharp norm-only ceiling; earlier report/earlier report sector trace-tail and convex all-`T` certificates.
- **Ledger item moved:** **C01-L4** primary (sectorwise PSD-index certification theorem + sharpened certified thresholds `T_cert(3/2):17->16`, `T_cert(2):30->27`, q5/q6 agreement, `nmax=5` quantitative criterion); **C01-L5** secondary (`O(864)` audit; exact norm-only sharp constant reaffirmed; Wilson-specific/`nmax=5` bottleneck isolated to `mu_flux>0.507840`); feeds **C01-L1** (finite-slice trace/gap data only; actual-Wilson target unchanged OPEN).

---

## 1. Opening exploited -> result -> ledger status change

earlier report introduced the sharp PSD compression lemma `lambda_k(T) <= lambda_k(P_4TP_4) + ||Q_4TQ_4||` and, on the stored q6 raw `nmax=4` transfer eigenvalues (`q6` grid `(6,6,12,6)`), obtained `Delta_flux^lo(2)=0.375680604 >= 0.35` and `T_cert(2)=30`, `T_cert(1.5)=17`, still above the numerical `T_min=26,16`; its `T_cert` routine only used `k in {1,2}` trace bounds `theta_T <= theta_k^hi e^{-(T-k)d_min^lo}`. earlier report's convex power-sum allocation had also reached `T_cert(2)=30` on q5.

**Exploitation.** Instead of bounding `sum_{q>=1}(lambda_j^F)^T` relative to a gap, apply the PSD compression bound index-by-index to every retained eigenvalue and bound the omitted block by the trace tail:

- For each sector `e`, `lambda_k(T_e) <= lambda_k(P_eT_eP_e) + mu_e` for all `k>=0`, where `mu_e = e^{3 beta} max_{a in Q_e} D_a`; zeros are padded beyond `dim P_e`.
- `lambda_0(T_e) >= lambda_0(P_eT_eP_e)` (Cauchy interlacing), so the denominator is bounded below by the retained vacuum top `lambda_0^P`.
- Beyond `dim P_e`, `sum_k lambda_k(T_e) <= Tr(Q_eT_eQ_e) <= e^{3 beta}Tr(Q_eD) = delta_e`, and each omitted eigenvalue is `<= mu_e`, so the omitted tail of `theta_T` is at most `mu_e^{T-1} delta_e`, astronomically small at the `T` values of interest.

Because the dominant `theta_T` terms are the three single-wrap flux tops, replacing `lambda_k^P + delta_e` (greedy convex power allocation; `delta_e=4.588`) or `e^{-(T-2)d_min^lo}theta_2^hi` (gap exponential) by `(lambda_k^P+mu_e)^T` (`mu_e=1.633`) lowers the threshold at `T=27` and closes `T=16` at `beta=3/2`.

**Ledger status change.** `C01-L4` moves from `OPEN` with earlier report's `PROVED-CONDITIONAL T_cert=17/30` to a proved sectorwise PSD-index certificate with sharpened certified values `T_cert(3/2)=16=T_min`, `T_cert(2)=27` (q5 and q6 agree), and a precise falsifiable `nmax=5` pass criterion. Exact quadrature certification and actual 4D Wilson principal-box target remain `OPEN`.

---

## 2. Theorem: sectorwise PSD-index all-`T` bound (`PROVED`)

Let `T=T_e >= 0` be the sector-`e` part of the `(1,1,1)` Wilson transfer operator `T=D^{1/2}KD^{1/2}`, with `B=PTP`, `Q=1-P`, `P` the character-cutoff projection (`nmax=4`) in sector `e`; `0<=K<=e^{3 beta}I`, `D` diagonal with positive entries `D_a=prod_i c_{n_i}(beta)`.

**Lemma 1 (index-wise PSD compression).** For every `k>=1`,
  `lambda_k(T) <= lambda_k(B) + ||QTQ|| <= lambda_k(B) + mu_e`,   `mu_e = e^{3 beta} max_{a in Q} D_a`.
*Proof.* `T = T^{1/2}PT^{1/2} + T^{1/2}QT^{1/2} =: A + C`, both positive. Nonzero spectra of `T^{1/2}PT^{1/2}` and `PTP` coincide (standard `AA*`/`A*A` identity), and `||C||=||QTQ||`. Weyl's inequality gives `lambda_k(A+C) <= lambda_k(A)+lambda_1(C)`. Finally `||QTQ|| = ||(D^{1/2}Q)^*K(D^{1/2}Q)|| <= ||K|| max_{a in Q} D_a`. ∎

**Lemma 2 (compression and trace tail).** `lambda_k(T) >= lambda_k(B)` for all `k` (Cauchy interlacing), `lambda_max(T)>=lambda_max(B)`, and `sum_{k>dim P} lambda_k(T) <= Tr(T)-Tr(B) = Tr(QTQ) <= e^{3 beta} Tr(QD) =: delta_e`. ∎

**Theorem 1 (sectorwise PSD-index `theta_T` bound).** Put `j_0=1` for the vacuum sector (exclude the Perron eigenvalue) and `j_e=0` for flux sectors `e!=0`, `d_e=dim P_e`. Suppose exact enclosures `lambda_k(P_eT_eP_e) <= lambda_k^{P,hi}`, `lambda_0(P_0TP_0) >= lambda_0^{P,lo}`, `mu_e <= mu_e^{hi}`, and `delta_e <= delta_e^{hi}`. Then for every integer `T>=1`,
  `theta_T := sum_{j>=1} (lambda_j(T_full)/lambda_0(T_full))^T <= (lambda_0^{P,lo})^{-T} * [ sum_e sum_{k=j_e}^{d_e-1} (lambda_k^{P,hi}+mu_e^{hi})^T + sum_e delta_e^{hi} (mu_e^{hi})^{T-1} ]`.
*Proof.* Apply Lemma 1 to every `k<d_e`; for `k>=d_e` use `lambda_k(T)^T <= mu_e^{T-1} lambda_k(T)` and Lemma 2's trace bound; bound the denominator by Lemma 2's `lambda_0(T_full)>=lambda_0^P`. Sum over sectors. ∎

The theorem is exact finite-dimensional algebra. The only conditional inputs in Section 3 are the stored `lambda_k^{P}` enclosures (floats padded by `1e-10` relative). Exact rational enclosures of `c_n(beta)=2I_{n+1}(beta)/beta`, `e^{3 beta}`, `delta=e^c-1`, `mu_e`, `delta_e` are computed in `tcert_psd.py` using positive-term Bessel series with geometric tails and outward rounding at `Q=10^60`.

---

## 3. Certified numbers (`tcert_psd.py` -> `tcert_psd.log`; `PROVED-CONDITIONAL` on stored q6 eigenvalues)

Input: `the working archive report/tables/n4_q6_b15_b20_raw.csv` (all raw eigenvalues per sector, `nmax=4`, q6 grid). Bessel rational enclosures: `NTOP=32`, tail remainder `<1e-12` relative; stored eigenvalue padding `(1+/-1e-10)`.

Sector maxima (`beta=2`, `nmax=4`): `mu_flux=1.633337788` (three single-wrap sectors), `mu_(1,1,0)=0.707443393`, `mu_(1,1,1)=0.306413136`, `mu_0=0.229294905`; trace tails `delta_e = 1.583145, 4.587803 (x3), 6.210874 (x3), 7.815942`; `lambda_0^P in [125.485210335,125.485210360]`. At `beta=1.5`: `mu_flux=0.055059186`, `mu_0=0.005840980`, `lambda_0^P in [21.900743937,21.900743941]`.

| `beta` | method | `theta_T^up` at `T-1` | `theta_T^up` at `T_cert` | `T_cert` | numerical `T_min` |
|---:|---|---:|---:|---:|---:|
| 3/2 | earlier report baseline `k in {1,2}` gap bound | `1.52e-4` at 16 | `8.01e-5` at 17 | 17 | 16 |
| 3/2 | **new PSD-index (this report)** | `1.96294847e-4` at 15 (`>delta`) | `1.03265172e-4` at 16 (`<delta`, margin `15.4%`) | **16** | 16 |
| 2 | earlier report baseline `k in {1,2}` gap bound | `1.233e-4` at 29 | `8.62e-5` at 30 | 30 | 26 |
| 2 | **new PSD-index (this report)** | `1.71409467e-4` at 26 (`>delta`) | `1.17716428e-4` at 27 (`<delta`, margin `3.6%`) | **27** | 26 |

Baseline reproduction is exact to printed precision (`checks.log`): `beta=1.5`: `theta1_hi=4.779550`, `theta2_hi=1.222983`, `dmin_lo=0.642275990`, `T_cert=17`; `beta=2`: `theta1_hi=8.900262`, `theta2_hi=3.188458`, `dmin_lo=0.375680604`, `T_cert=30`. The new bound is strictly sharper at both couplings. At `beta=2` the q5-grid cross-check (`the working archive report/data/n4_q55105_scan_spec.csv`, earlier report q5 `lambda_0^P=122.979397`) gives `theta_26=1.60140e-4>delta` and `theta_27=1.09690e-4<delta`, so `T_cert(2)=27` is stable across the q5/q6 grids (the earlier ceiling conflict is confined to q5/q6 absolute eigenvalues, not this threshold).

**Why `T=26` fails at `nmax=4`.** The top three single-wrap flux eigenvalues already contribute `3((84.552623457+mu)/125.485210335)^26`; setting this equal to `delta` gives the sharp threshold `mu*=0.507840`. At `nmax=4`, `mu_flux=1.633337788` gives `1.718e-4 > delta=1.2208e-4`; the complete bound (all eigenvalues plus trace tails) is `1.7141e-4`. Thus reaching `T=26` at `nmax=4` requires either a Wilson-specific bound reducing the effective `||Q_4TQ_4||` by a factor `>=3.22` or raising the cutoff.

**`nmax=5` quantitative target (`PROVED` arithmetic, no spectrum claimed).** For `nmax=5`, the state space has dimension `3633` with centre-sector dimensions `285, 3x375, 3x508, 699` (enumeration in `checks.log`). The parity-resolved single-wrap sector `(1,0,0)` gives
`mu_flux(5) = e^6 max(c_7 c_0^2, c_6 c_1 c_0) = e^6 c_6 c_1 c_0 = 0.0993139` (exact rational Bessel intervals `[0.0993139...,0.0993139...]`; this agrees with earlier report's conservative `mu_(1,0,0)=0.0993139`; the `c_7c_0^2` branch is only `0.0282735`). Since `0.0993139 = mu*/5.11`, the PSD-index bound at `nmax=5` will certify `T=26` provided the retained top ratio satisfies
`lambda_flux^P(5)/lambda_0^P(5) <= (delta/3)^{1/26} - mu_flux(5)/lambda_0^P(4) = 0.677061`,
while the `nmax=4` ratio is `0.673805` (headroom `0.48%`). For `T=25` the corresponding threshold is `0.666600 < 0.673805`, so `T_cert(2)=26=T_min` is the optimal value reachable from the PSD-index bound at `nmax=5`. Computing the `nmax=5` quadratic-form entries is the remaining computational task; no `nmax=5` raw spectrum is stored in the seeds.

---

## 4. Audit of the `"O(864)"` norm-only ceiling and labels (`PROVED` / line-locked audit)

- Regex `O\(864\)|\b864\b` over the ten C01 seed artifacts (`campaigns/report/C{01,02,03,05}/DOSSIER.md`, `the working archive{018,025,069,081,086,097}/REPORT.md`) has `0` hits (independently confirmed in `checks.py`; agrees with earlier report's independent audit). The phrase is unsourced and must not enter any public or ledger statement.
- The actual proved norm-only ceiling is `delta_N^sharp(beta)=e^{3 beta} c_0(beta)^3 sqrt(r_N)/(2-sqrt(r_N)) = delta_N^{report}/(4-r_N)`, `r_N=I_{N+2}/I_1`, sharp in the class `0<=K<=M I` by earlier report Theorem 1 / earlier report Theorem 2.1 and the explicit two-state rank-one extremizer; the trace tail `M Tr(D_Q)` is sharp in the same class (Corollary 1). At `beta=2, N=4`, `delta_4^sharp=26.16318217` (earlier report refines this slightly to `26.16310309` using `W>0`).
- Consistency: this report's PSD-index bound uses `lambda_k^P+mu_e`, not a claimed improvement of `delta_N^sharp` in the norm-only class, so it neither conflicts with earlier report sharpness nor relies on the unsourced constant. It also differs from earlier report's `T_cert(2)=32` (trace-tail only) and earlier report's `T_cert(2)=30` (gap exponential `k in {1,2}`): both are superseded here for the fixed `nmax=4` q6 certificate, while earlier report's `Delta_flux^lo=0.375680604 >= 0.35` is reproduced.

---

## 5. Ledger, consumers, and remaining opens

- **C01-L4 (primary):** moves from "no PSD-index certification; `T_cert(1.5)=17`, `T_cert(2)=30`" to the proved sectorwise PSD-index theorem (Section 2) with exact-rational `T_cert(1.5)=16` (equals numerical `T_min=16`) and `T_cert(2)=27` (from `30`; q5/q6 stable), plus the sharp `T=26` threshold `mu*=0.507840` and `nmax=5` pass criterion. Scope guard: fixed `(1,1,1)` slice, conditional on stored q6 eigenvalues; exact interval-certified quadrature entries remain **OPEN**.
- **C01-L5 (secondary):** independent `O(864)` audit (0/10 seed hits) and sharp norm-only constant reaffirmed; at `nmax=4` the residual obstruction to `T=26` is quantitatively `mu_flux=1.6333 > mu*=0.50784`, so a Wilson-specific effective tail improvement of factor `>=3.22` (or the `nmax=5` cutoff) is necessary and sufficient. Actual-Wilson `K` sharpness remains **OPEN** (other lanes).
- **C01-L1:** actual 4D SU(2) Wilson `X_N(s)<=1/8192` at a pinned tuned principal box remains **OPEN**; the `(1,1,1)` fixed slice at `beta=3/2,2` is a finite-lattice testbed, not a continuum/principal-box witness.
- **Consumers:** C04/report flux-sector top/trace data may reuse the sector table; C06 adaptive truncation should combine the PSD-index bound with trace-tail budgets; C02/report fixed-box certificate can replace its `T_cert(2)=30` q6 entry by `27` and `T_cert(1.5)` by `16` with the q6 caveat retained.

---

## 6. Reproducibility and file manifest

Pure Python 3 standard library; no third-party packages, no network, no seed imports in `checks.py`.

- `tcert_psd.py` reads `the working archive report/tables/n4_q6_b15_b20_raw.csv` (read-only) and writes the tables printed to `tcert_psd.log`. It computes exact rational Bessel enclosures (`I_n` positive series + geometric tail, `<1e-40` term cutoff + tail), rational `exp(3 beta)` enclosures, `Q=10^60` outward-rounded integer arithmetic for `mu_e`, `delta_e`, and `theta_T^up`, and baseline earlier report `theta1/theta2/dmin/T_cert` reproductions. Reproduce from `[redacted]/yang-mills`: `python3 the working archive report/tcert_psd.py > the working archive report/tcert_psd.log` (≈2 min on the loaded campaign host).
- `checks.py` runs in ≈12 s and exits 0 only on `15 PASS / 0 FAIL`: exact `delta` interval; 120 randomized PSD/projection tests of Lemma 1 (using a pure-Python symmetric Jacobi eigensolver); parsing of `tcert_psd.log` for both baselines and both new thresholds; the sharp `mu*` bisection and top-three excess check; exact `nmax=5` Bessel prediction `0.0993139`, conditional ratio criterion, and `T=25` unreachability; `nmax=5` dimension enumeration (`3633`, `[285,375x3,508x3,699]`); q5-grid cross-check (`T_cert=27`); and the `O(864)` 0-hit audit over all ten seeds.
- Negative/corruption control: `checks.py` fails if the parsed log loses the critical passing/failing pairs or if the `mu*`/ratio inequalities reverse; the q5 cross-check would fail for a wrong `T_cert`.

**Labels summary:** Theorem 1 and Lemmas 1-2 (PSD-index compression, trace tail, sectorwise `theta_T` bound), exact rational Bessel/`exp` enclosures and the `O(864)` audit: **`PROVED`**. Numeric `T_cert(3/2)=16`, `T_cert(2)=27`, `theta_T^up`, thresholds, q5 cross-check: **`PROVED-CONDITIONAL`** on the stored q6/q5 floating truncated eigenvalues (exact tail/trace half; quadrature entries not interval-certified). `nmax=5` value is `PROVED` arithmetic and its spectrum is **`OPEN`**. Actual 4D SU(2) Wilson `X_N(s)<=1/8192` at the tuned principal box, `(B_tun)`, `(P)`, Smith `E`, mass gap: **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
