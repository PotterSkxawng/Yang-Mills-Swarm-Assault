# Clean-Room Reproducibility Bundle for Alternate-Framework Yang-Mills Certificates

**Label:** `PROVED` (exact rational/finite certificates, independent clean rerun: **13,553 PASS / 0 FAIL**). **Scope:** Every certificate in this bundle is an exact model-class, finite-dimensional, single-plaquette, 2D, or product-Gaussian result. **None is an actual 4D SU(2) Wilson lattice existence or mass-gap proof; the Clay problem remains `OPEN`.**

## Summary

We packaged ten deterministic pure-standard-library certificates from the alternate-framework Yang-Mills moonshot into a manifest-driven clean-room rerun bundle. Every certificate was copied into an immutable bundle, SHA-256 pinned, and re-executed in a fresh empty temporary directory containing only the script, under `python3 -I -B`, a minimal locale/timezone environment, stdin from `/dev/null`, and no network or external data files. All ten reproduced their checked-in logs with exact expected pass counts and zero failures (**13,553 PASS / 0 FAIL**, total wall time about 36 s on the reference host).

## Certificates reproduced

| Certificate | Mathematical content | Exact checks |
|---|---|---:|
| Transfer-matrix trace counterexample, 2D exact RG, loop moments, heat-bath gap | Thue-Morse trace-only bootstrap non-identifiability (first trace difference `(-1)^(K+1)(K+1)! 2^{(K+1)K/2}`); strictly positive rational 4x4 pair with spectra `{0,3,5,6}` vs `{1,2,4,7}`, traces `14,70,368` vs `14,70,416`, gaps `log(6/5)` vs `log(7/4)`; 2D SU(2) two-plaquette decimation mismatch `-x^4/24` (j=1) and `-x^6/72` (j=3/2); single-plaquette loop moments `W_1..W_5` equal Haar and `W_6(nu)-W_6(Haar)=+1/2`; heat-bath gap brackets `0.566872573278` at `x=1` and `0.759806276130` at `x=1/2` | 141 |
| 1D product-Gaussian compressed-SDPI constant | Sharp finite-`n` bound `kappa <= 1/[8(n+1)^2-1] = 1/[2(n'+2)^2-1]` with equality iff two adjacent single-quantum blocks; exhaustive exact sector enumerations; reflection-positive Gaussian leakage `675/3619` exceeding `1/71` | 12,701 |
| Spin-network seam and K5 obstruction | Seam tensor `T=P0xP0+(1/3)P1xP1`; nonorientable K5 amplitude `-1/256` and `I(K5;beta)=-beta^5/8192+O(beta^7)`; finite cubical positivity counts | 30 |
| All-`N` exact-RG single-plaquette closure no-go | `mu_n=[z^n] log _0F_3(;2,2,2;z)` is nonzero with sign `(-1)^{n+1}` for all `n`; `mu_1=1/8, mu_2=-19/3456, mu_3=31/82944, mu_4=-43339/1492992000`; unique zero in `|z|<50` via exact Routh/Rouché certificates; exact recurrence through `mu_40` | 24 |
| Product-Gaussian sharp coherence | `R_coh(g) <= n'^3` with sharp `C=1`; `m`-occurrence variance lemma; mixed cut-set kernel `1/8`; finite star/collinear/transverse constants | 84 |
| Tensor-network Schmidt-rank obstruction | Leading blocked coefficients `b_n=c_n/(n+1)>0` force flattening rank `S_N=sum_{n=0}^N (n+1)^2=(N+1)(N+2)(2N+3)/6`; bond dimension `D<S_N` cannot match through level `N`; thresholds `D=S_N-1` vs `D=S_N` checked | 38 |
| One-plaquette Gibbs resampling and convolution gap table | Actual single-link Gibbs heat-bath update has gauge-invariant mean-zero gap exactly `1` (scope correction); certified rational Bessel brackets for the convolution random-walk gap `1-I_2(2x)/I_1(2x)` at ten points with widths `<=1e-60`; 13/13 corruption tests rejected | 32 |
| Independent referee reimplementation | From-scratch reimplementation of the seed constants without importing seed scripts; exact errata and scope verdicts | 141 |
| Consumer-DAG exact arithmetic | mass-gap route/II and constructive-existence edge constants (`2/137`, `3416/3425`, `1708/25`, unique root `x_*`, sharp SDPI constants, RG mismatches, `mu_n`, K5, loop moment, gap values) and non-promotion scope assertions | 219 |
| Finite algebraic core certificate | Independent rational certificate for Thue-Morse power sums `m=1..8`, rational positive transfer pair and `H^T H=I`, exact RG series through degree 20, loop moments `W_1..W_6`, Bessel brackets | 143 |

## Clean rerun and corruption tests

- **Manifest pinning:** each certificate script and log has a SHA-256 and byte-size pin; bundle copies were re-hashed after copy. Bundle hash errors: 0. Working-directory source pins matched at snapshot time (drift: 0).
- **Isolation:** each run used a fresh `tempfile.mkdtemp` containing only `check.py`; invocation `python3 -I -B check.py`; minimal environment (`PATH`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`); stdin `/dev/null`; timeout 300 s per certificate.
- **Comparison:** exit code 0, empty stderr, expected last summary line, parsed PASS/FAIL counts, and stdout against the pinned log. Nine certificates matched the log byte-for-byte. One certificate printed trailing spaces on 13 lines absent from its checked-in log; after per-line right-strip normalization all lines matched, and the 13 whitespace-only differences are recorded explicitly.
- **Output artifact:** the Gibbs/convolution certificate freshly wrote `certificate.json` in its empty temporary directory and reloaded it; the generated file's SHA-256 matched the pinned reference byte-for-byte.
- **Tamper tests:** (T1) appending a byte to a bundle script is caught by the SHA-256 pin; (T2) replacing the summary print by an injected `FAIL` line and a bogus summary while bypassing the hash check makes the comparator return FAIL with stdout, summary-line, pass-count, and nonzero-fail reasons; (T3) the unmodified control script returns PASS.
- **Determinism repeat:** a second full clean rerun produced identical stdout SHA-256 values, normalized stdout hashes, pass/fail counts, and summary lines for all ten entries.

## Errata and scope guards

- **Dimension erratum:** the transfer-matrix report text states dimension `2^m`; the actual matrices `T_A,T_B` have dimension `2^(m-1)=2^K` (the explicit K=2 pair is 4x4, not 8x8). The exact certificates and all trace/gap conclusions are unaffected.
- **Grid-minimum erratum:** the all-`N` exact-RG report text quotes the rational-grid minimum of the Rouché bound as attained at `z=50i`; the exact code and independent grid give `z=-50` (equivalently `+50` for real coefficients). The uniform lower bound and Rouché conclusion are unaffected.
- **Operator scope correction:** the one-plaquette Gibbs single-link heat bath has gap `1` on gauge-invariant observables; the `1-I_2(2x)/I_1(2x)` spectrum belongs to the Haar-reversible central convolution random walk, not the Gibbs sampler. This is a one-plaquette model statement only.
- **Actual Wilson status:** the 2D exact-RG non-closure, trace-only transfer-matrix counterexample, finite loop-moment indeterminacy, 1D/product-Gaussian SDPI and coherence benchmarks, spin-network/abstract K5 obstruction, and single-plaquette dynamics results are exact finite/model-class statements. They supply no actual 4D SU(2) Wilson estimate; existence, mass gap, continuum limit, and the Clay problem remain `OPEN`.

## Exact dependencies

- Reference host: CPython `3.9.6` (`Clang 21.0.0`), `macOS-27.2.1-arm64-arm-64bit`.
- Standard-library modules only: `collections`, `copy`, `fractions`, `functools`, `itertools`, `json`, `math`, `random`, `sys`. No third-party packages, no network, no external data files.
- `random.Random` with fixed integer seeds appears only in the rational orthogonal-conjugation search and the independent referee's positive-pair search; no OS entropy or time enters any certificate.
- Rerun entry points: `python3 build_bundle.py` (recreate pinned bundle), `python3 rerun.py` (clean rerun), `python3 rerun.py --tamper-test` (negative controls), `python3 compare_repeats.py` (determinism comparison). Full pins, AST import/IO audit, results, and logs are in the manifest and rerun JSON/log files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
