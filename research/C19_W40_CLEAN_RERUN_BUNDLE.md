# Clean-Room Reproducibility Bundle for report Alternate-Framework Yang-Mills Certificates

**Label:** `PROVED` (exact rational/finite certificates, independent clean rerun: **14,278 PASS / 0 FAIL**). **Scope:** Every certificate in this bundle is an exact finite-dimensional, finite-group, single-plaquette, 2D, 1D/product-Gaussian, finite-spin-network, or model-class result. **None is an actual 4D SU(2) Wilson existence, mass-gap, continuum, or Clay proof; the actual-Wilson targets remain `OPEN`.**

## Summary

We packaged eighteen deterministic pure-standard-library certificates from the alternate-framework Yang-Mills investigation into a manifest-driven clean-room rerun bundle. Every script and reference log was copied into an immutable bundle, SHA-256 pinned, source-pin verified, and re-executed in a fresh empty temporary directory containing only the script, under `python3 -I -B`, a minimal locale/timezone environment, stdin from `/dev/null`, and no network or external data files. All eighteen reproduced their checked-in logs with exact expected pass counts and zero failures (**14,278 PASS / 0 FAIL**, total first-run wall time about 2.5 minutes on the reference host). The bundle adds a new 46-check cut-rank/sharp-error-tail certificate and six previously un-bundled in-wave suites (eight entries) to the ten-entry baseline manifest.

## Certificates reproduced

### New-style cut-rank and sharp approximation-error-tail certificate (46 checks)

- Character normalization `c_n=(n+1)/((n+1)!)^4`; contiguous leading singular value `1/((n+1)!)^4` and alternating-cut leading value `1/((n+1)((n+1)!)^4)`.
- Exact Peter-Weyl flattening ranks: contiguous cut rank `d^2`, alternating cut rank `d^4`; covering explicit rank certificates and Gram matrices.
- Rank-threshold sums `S_N=sum_{n=0}^N (n+1)^2=(N+1)(N+2)(2N+3)/6` and `Q_N=sum_{n=0}^N (n+1)^4`, exact values through `N=10`, increments, bracket bounds, boundary probes, and matched-level table.
- Eckart-Young sharp tails: at `D=S_N` or `D=Q_N` the optimal squared error equals the exact character-truncation tail; at `D=5` the alternating cut leads with `(3/256)t^8` while the contiguous cut starts at `t^16`; at `D=S_1` the contiguous error leads at `(1/186624)t^16`; monotonicity and positivity over all tested ranks.
- Exact-RG single-plaquette cumulants `mu_1..mu_40` with sign `(-1)^{n+1}`, exact values through `mu_6`, and nonzero mismatch `-mu_{N+1}` at every finite truncation order.

### Post-baseline in-wave suites (eight entries)

| Certificate | Mathematical content | Exact checks |
|---|---|---:|
| All-`K` positive rational transfer-matrix pairs | Strictly positive rational symmetric `2^K x 2^K` pairs for `K=1,2,3` with Thue-Morse/Prouhet spectra, equal traces through order `K`, first trace difference `(-1)^{K+1}(K+1)!2^{K(K+1)/2}`, distinct mass gaps, Cayley conjugations | 218 |
| `K=3` positive transfer pair | Explicit 8x8 pair with spectra `{0,3,5,6,9,10,12,15}` vs `{1,2,4,7,8,11,13,14}`, trace match through `n=3`, first difference `+1536` at `n=4`, mass-gap ratio `>3.01` | 36 |
| `K=4` positive transfer pair | Explicit 16x16 pair with the next Prouhet spectra, trace match through `n=4`, first difference `-122880` at `n=5`, mass-gap ratio `>2.9` | 31 |
| OS/AQFT reduction and exact constants | Single-plaquette character data, free-Maxwell dispersion gap constants, Bessel-pole bracket `j_{1,1} in (3.8317059,3.8317060)`, inherited RG/SDPI/coherence constants, uniform-continuum-estimate terminal reduction arithmetic | 41 |
| Raw-link Gibbs gap collapse | Single-link heat-bath gap `<=1`, fixed-volume weak-coupling `limsup beta*gap_ct<=2/3`, conditional bound `V(x)=I_2(2x)/(2x I_1(2x))<=min(1/4,1/(2x))`, random-scan factor `1/(4L^4)` | 189 |
| Loop-moment/IBP ceiling | All-`K` Prouhet loop-moment counterexample family, exact IBP recurrence and full-hierarchy uniqueness, residual `-4` of the seed measure, sharp interval `W_6 in [-1,5/3]` with endpoint measures, general-`N` intervals, SU(2) trap identity and length-growing 4D structure | 108 |
| Dimension-sharp trace bootstrap | Newton-identity threshold `d>=K+1` (`d>=K+2` with fixed Perron eigenvalue), explicit minimal pairs for `K=1,2,3` in dimensions `2,3,4`, Perron-normalized doubly stochastic 4x4 pair, rescaling robustness | 56 |

### Baseline manifest re-verification (ten entries; 13,553 checks)

The original ten-entry bundle was independently re-pinned and clean-rerun: transfer-matrix trace counterexample + 2D exact RG + loop moments + heat-bath gap (141); 1D product-Gaussian compressed-SDPI sharp constant and leakage `675/3619` (12,701); spin-network seam and K5 obstruction `-1/256`, `-beta^5/8192` (30); all-`N` exact-RG cumulant no-go (24); product-Gaussian sharp coherence `C=1` and kernel `1/8` (84); tensor-network Schmidt-rank obstruction `S_N` (38); one-plaquette Gibbs resampling gap `1` and convolution gap table (32); independent referee reimplementation (141); consumer-DAG exact arithmetic (219); finite algebraic core certificate (143).

## Clean rerun and corruption tests

- **Manifest pinning:** each certificate script and log has a SHA-256 and byte-size pin; bundle copies were re-hashed after copy. Bundle hash errors: 0. Working-directory source pins matched at snapshot/run time (drift: 0).
- **Isolation:** each run used a fresh `tempfile.mkdtemp` containing only `check.py`; invocation `python3 -I -B check.py`; minimal environment; stdin `/dev/null`; timeout 300 s per certificate.
- **Comparison:** exit code 0, empty stderr, expected last summary line, parsed PASS/FAIL counts, and stdout against the pinned log. Seventeen entries matched byte-for-byte. One entry printed trailing spaces on 13 lines absent from its checked-in log; after per-line right-strip normalization all lines matched, and the 13 whitespace-only differences are recorded explicitly.
- **Output artifact:** the one-plaquette Gibbs/convolution certificate freshly wrote `certificate.json` in its empty temporary directory and reloaded it; the generated file's SHA-256 matched the pinned reference byte-for-byte.
- **Tamper tests:** a byte appended to a bundle script is caught by the SHA-256 pin; replacing the summary print by an injected `FAIL` line and bogus summary while bypassing the hash check makes the comparator return FAIL with stdout, summary-line, pass-count, and nonzero-fail reasons; the unmodified control script returns PASS.
- **Determinism repeat:** a second full clean rerun produced identical stdout SHA-256 values, normalized stdout hashes, pass/fail counts, and summary lines for all eighteen entries.

## Errata and scope guards

- **Dimension erratum:** the transfer-matrix report text states dimension `2^m`; the actual matrices have dimension `2^(m-1)=2^K` (the explicit `K=2` pair is 4x4, not 8x8). Certificates and trace/gap conclusions are unaffected.
- **Grid-minimum erratum:** the all-`N` exact-RG report text quotes the rational-grid minimum at `z=50i`; the exact code and independent grid give `z=-50` (equivalently `+50` for real coefficients). The uniform bound and Rouché conclusion are unaffected.
- **Operator scope correction:** the one-plaquette Gibbs single-link heat bath has gap `1` on gauge-invariant observables; the `1-I_2(2x)/I_1(2x)` spectrum belongs to the Haar-reversible central convolution random walk, not the Gibbs sampler.
- **Source revision note:** one baseline certificate script was sanitized after the earlier bundle (comments/anchor text plus an exact-arithmetic row conversion); its current pinned revision produces byte-identical stdout and the same 38 passing checks.
- **Actual Wilson status:** exact finite-dimensional or model-class results supply no actual 4D SU(2) Wilson estimate; existence, mass gap, continuum limit, and the Clay problem remain `OPEN`.

## Exact dependencies

- Reference host: CPython `3.9.6` (`Clang 21.0.0`), `macOS-27.2.1-arm64-arm-64bit`.
- Standard-library modules only: `collections`, `copy`, `decimal`, `fractions`, `functools`, `itertools`, `json`, `math`, `random`, `sys`. No third-party packages, no network, no external data files.
- `random.Random` with fixed integer seeds appears only in the rational orthogonal-conjugation search and the independent referee's positive-pair search; no OS entropy or time enters any certificate.
- One script imports `math` dynamically inside checks; one writes and reloads its own temporary output file; no other entry performs file, network, subprocess, or environment-dependent IO.
- Rerun entry points: `python3 build_bundle.py` (recreate pinned bundle), `python3 rerun.py` (clean rerun), `python3 rerun.py --tamper-test` (negative controls), and a repeat run followed by `python3 compare_repeats.py` (determinism comparison). Full pins, AST import/IO audit, results, and logs are in the manifest and rerun JSON/log files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
