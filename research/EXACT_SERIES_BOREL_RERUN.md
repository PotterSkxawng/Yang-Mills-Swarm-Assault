# Independent exact-arithmetic rerun package for the exact-series, Borel-Stokes jet, cost-20 mixed-family, and legal-torus constants

## Integrator card

- **Claim / labels:** `PROVED` (exact finite rational replication). A standalone pure-stdlib exact engine reproduces from scratch the boundary-support strong-coupling series through beta^18 and the known partial beta^20, the cost<=18 Borel-Stokes jet Q0,Q1,Q2 and G0,G1 at t=2, all composition descendants and Stokes ratios, the cost-20 mixed-family amplitudes/numerators, and the finite combinatorial/rational constants (60/60 checks). A hash-pinned runnable manifest verifies 36 seed inputs by SHA-256 and reruns the seed checks read-only in a clean scratch directory.
- **Exact constants (replicated):** boundary-support E_c1 beta^10..beta^20 as listed below; partial beta^20 = 57453578057/21917218111488000 + A20/2^20 with A20 `OPEN`; jet cost<=18: Q0 = -32035216, Q1 = -1531579704, Q2 = -17612915901 (all over pi), G0 = 923338, G1 = -24063276; cost<=16: Q0 = -8372560, Q1 = -360278232, Q2 = -3703710921, G0 = 266042, G1 = -6316284; cost<=18 Stokes ratio E_u/(2C_log) = 191447463/8008804; families A,B,C,D = 10/81, 3/256, 35/216, 27/1024 with Borel numerators -11520, -10752, -483840, -497664; available cumulative cost<=20 numerator -33016720 and threshold A20 > -412709/524288.
- **Baseline subtlety / label:** `PROVED` (exact arithmetic) + `ERRATUM`-class scope note: the connected-odd corrected series matches its report at beta^4..beta^16 and at beta^18 only on the old cost<=16-only baseline (-3455397773/136982613196800); on the full old beta^18 baseline (which includes the area-18 all-half contribution) the same missing-sector shift gives -8580682517/547930452787200. Missing cost-18 insertions remain `OPEN`.
- **New auxiliary exact values:** corrected connected-odd cost<=16 jet (adding the nine missing monomials to the old cost<=16 jet): Q0 = -10477264, Q1 = -457158936, Q2 = -4768567617, G0 = 342938, G1 = -8234652; available corrected cost<=18 leading-log numerator -34139920 (missing cost-18 insertions `OPEN`).
- **Scope:** exact finite strong-coupling graph/spin-network series algebra, formal Borel jet, and finite combinatorial/rational checks only. No actual 4D SU(2) Wilson existence, H2, mass-gap, continuum, or all-order Borel-cancellation theorem is claimed; A20, missing cost-18 insertions, and all-order cancellation are `OPEN`.
- **Files (slot-local):** `src/independent_rerun.py` (standalone engine), `src/run_rerun.py` (runner), `src/build_manifest.py`, `manifest.json` (36 pinned inputs, 10 steps), `logs/rerun_summary.json`, `logs/rerun_summary.log`, `logs/independent_rerun.log`, `logs/step_*.log`, `REPORT.md`.
- **One-line public summary:** An independent pure-stdlib exact-arithmetic rerun package reproduces the exact-series, Borel-Stokes jet, cost-20 mixed-family, and combinatorial constants with a hash-pinned runnable manifest, and flags a beta^18 baseline-scope subtlety in the corrected connected-odd series.
- **Opening exploited:** the prior exact-series chain (boundary-support beta^16 ledger; connected-odd missing even-spin sector; cost<=18 Borel-Stokes jet, descendants and Mobius supports; cost-20 mixed families C,D and partial beta^20; exact rational boundary-layer checks), forced into a clean independent rerun package with exact dependency list and machine-readable PASS verdict.
- **Ledger item moved:** C17-L6 (exact rational engine and independent replication of constants), with replication support to the cost-18 series and Borel-jet items.

## 1. What was packaged and how to run it

The package lives only in this slot and never writes to seed directories. Seeds are read-only inputs pinned by SHA-256 in `manifest.json`.

```sh
# 1. rebuild manifest (optional; hashes the 36 pinned inputs and 10 steps)
python3 src/build_manifest.py

# 2. verify hashes, run the standalone engine in a fresh scratch directory,
#    then rerun the read-only seed checks from the repository root
python3 src/run_rerun.py
```

Outputs: `logs/rerun_summary.json` (machine-readable step verdicts, hash checks, elapsed times), `logs/rerun_summary.log` (short text summary), `logs/independent_rerun.log`, and one `logs/step_<name>.log` per seed rerun. Exit status is 0 iff all hashes match and every step exits 0 with its expected marker.

**Exact dependency list.** Python 3.9+ standard library only (`fractions`, `math`, `csv`, `json`, `hashlib`, `subprocess`, `tempfile`, `shutil`, `platform`, `argparse`, `os`, `sys`, `time`, `datetime`). No third-party packages, no network, no compiler needed for this rerun. The C enumerators from the seed campaign are pinned by hash but intentionally not recompiled or re-executed here; the 122,029-entry certified support lists they produced are read-only pinned inputs checked by the seed audit rerun.

**Independence.** `src/independent_rerun.py` imports no seed module and reads no repository file; `run_rerun.py` copies it into a fresh temporary directory and runs it there. It recomputes the Bessel ratios from the defining small-beta powers of I_m, the Borel jet from the hypergeometric log coefficients and the all-order product rule, and the cost-20 family arithmetic directly from the amplitudes. Seed scripts are then rerun separately as a second, distinct evidence path.

## 2. Replicated exact constants (60/60 independent checks)

### 2.1 Boundary-support strong-coupling series E_c1(beta)

With rho_{n/2} = (n+1) I_{n+1}/I_1 and all-half amplitude sums through area 18 (1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384) plus mixed A = (10/81) rho_{1/2}^4 rho_1^6 and B = (3/256) rho_{1/2}^13 rho_{3/2}, exact Fraction recomputation gives:

| power | coefficient |
|---|---|
| beta^4 | 1/128 |
| beta^6 | -1/768 |
| beta^8 | 1/1536 |
| beta^10 | 509/1105920 |
| beta^12 | -165277/849346560 |
| beta^14 | 1515833/11890851840 |
| beta^16 | -3427667/11415217766400 |
| beta^18 | -5694677477/547930452787200 |
| beta^20 | 57453578057/21917218111488000 + A20/2^20 (A20 `OPEN`) |

The beta^20 known part decomposes exactly as area<=18 all-half Bessel corrections 57060613457/21917218111488000 + mixed A 641/130459631616 + mixed B 413/64424509440 + new mixed C 35/14495514624 + new mixed D 9/2147483648 = 57453578057/21917218111488000.

### 2.2 Connected-odd corrected series (missing even-spin monomials)

Adding the nine exact missing-monomial sums (area/cost <=16: 1/8, 1/32, 9/32, 2/81, 1/144, 7/48, 349/256, 1/108, 2/81) to the boundary-support series gives:

| power | corrected coefficient |
|---|---|
| beta^4..beta^8 | 1/128, -1/768, 1/1536 (unchanged) |
| beta^10 | 1153/2211840 |
| beta^12 | -185797/849346560 |
| beta^14 | 1692667/11890851840 |
| beta^16 | 51396613/11415217766400 |
| beta^18 (reported cost<=16 baseline) | -3455397773/136982613196800 |
| beta^18 (full old beta^18 baseline) | -8580682517/547930452787200 |

All beta^4..beta^16 values match the connected-odd report. The beta^18 row of that report uses the old cost<=16-only baseline (-2733896513/136982613196800); the missing-sector shift -12025021/2283043553280 is baseline-independent. Adding it to the full old beta^18 coefficient -5694677477/547930452787200 gives -8580682517/547930452787200. Missing cost-18 insertions have not been enumerated and remain `OPEN`.

### 2.3 Borel-Stokes jet at t=2

With z = 1/beta, u = 1 - t/2, B f(t) = sum_N A_N u^N log u + analytic, and Q_N = pi A_N:

| ledger | Q0 | Q1 | Q2 | G0 | G1 |
|---|---|---|---|---|---|
| boundary-support cost<=16 | -8372560 | -360278232 | -3703710921 | 266042 | -6316284 |
| boundary-support cost<=18 | -32035216 | -1531579704 | -17612915901 | 923338 | -24063276 |
| connected-odd corrected cost<=16 | -10477264 | -457158936 | -4768567617 | 342938 | -8234652 |

The cost<=18 Q0 also equals the independent monomial leading-log formula evaluated on all nine boundary-support terms. Composition descendants (cost<=18, exact; phi'(G0), phi''(G0) chain rule):

| Phi(G) | pi C_Phi | pi E_{u,Phi} |
|---|---|---|
| log(1+G) | -32035216/923339 | 1170433177464/7821604669 |
| G/(1+G) | -32035216/852554908921 | 15314878027512/7221992633469791 |
| 2G/(1+G)^2 | 59158600471584/787197197048207219 | -28281530488798294896/6668347456195363352149 |

Cost<=16 descendants reduce exactly to -8372560/266043 and 3305810619368/23592959283 for log(1+G), and -8372560/70778877849 and 38561455130728/6276741666527169 for G/(1+G). Stokes lateral-jump ratios E_u/(2C_log) are 45034779/2093140 at cost<=16 (21.5154165512...) and 191447463/8008804 at cost<=18 (23.9046258343...). Cost-20 families C = 35/216 rho_{1/2}^8 rho_1^6 and D = 27/1024 rho_{1/2}^17 rho_{3/2} give Borel numerators -483840 and -497664; cumulative available cost<=20 numerator is -33016720, with no-flip condition A20 > -412709/524288. Corrected connected-odd available cost<=18 numerator is -34139920 (missing cost-18 insertions `OPEN`).

### 2.4 Combinatorial and rational checks

Independent checks reproduce W_actual = 47,1535,7439,20831 and R_w = 1,65,369,1105 at n' = 2,4,6,8; the area-16 distribution 7160/32768 + 3136/8192 + 6272/2048 = 15007/4096 over 16,568 supports; support-count total 122,029 for areas 4..18; 128 Mobius supports times -1/262144 = -1/2048; area-18 Q0 identity -2*18*2^18*(41081/16384) = -23662656; family sums A-D; and exact rational bounds 1/1028 < exp(2/2055)-1 < 1/1027 with D(1027) > 2/137 > D(1028).

## 3. Clean seed reruns

The manifest lists 10 steps: the standalone scratch-copied independent engine (60/60 checks PASS) plus nine read-only seed reruns covering exact series/Borel ledger, legal-torus cube parity and constrained C_m critical values, 224 combinatorial checks (224 PASS / 0 FAIL), cost<=18 jet/descendants, negative Mobius supports, the 2,197-orbit edge-manifold sign scan (576 edge-manifold, 572 positive, 4 negative, 0 sign mismatches, 3 documented vertex-pinched formula exceptions), the 23-check cost-20 mixed audit (23 PASS / 0 FAIL), 7 finite PSD/parity checks (ALL PASS), and 51 exact rational boundary-layer checks (51 PASS / 0 FAIL). All nine seed reruns exited 0 and matched every expected marker in the full clean run (per-step logs retain their timestamps, exit codes, and elapsed times). After correcting one expected-marker string in the runner for the independent step, the final summary run freshly executed the independent engine in a new scratch directory and revalidated the passed seed step logs with `--resume`; `logs/rerun_summary.json` records `reused_log: true` for those nine steps, the 36 SHA-256 checks (`hash_ok: true`), and `overall_pass: true`; `logs/rerun_summary.log` ends with `OVERALL: PASS`.

## 4. Final labels

`PROVED` (exact finite rational replication and clean rerun): all constants in sections 2.1-2.4 and the 60-check independent engine; the baseline scope note in section 2.2 is a proved arithmetic relation between the two beta^18 baselines, not a refutation of any finite amplitude. `OPEN`: area-20 all-half amplitude sum A20 and full beta^20; missing cost-18 connected-odd insertions; all-order Borel-Stokes cancellation; legal-torus general action-2 membership; actual 4D SU(2) Wilson existence, H2, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
