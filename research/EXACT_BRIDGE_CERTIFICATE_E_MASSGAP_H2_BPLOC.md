# Exact bridge certificate from reproducibility, statement fidelity and errata to Smith E, the mass gap, (H2), (H1) and BP_loc

**Scope.** This note is an exact rational/interval/enumeration certificate, a clean-room replay record, and a finite consumer-contract bridge graph. It does not prove or refute any actual 4D SU(2) Wilson estimate, continuum limit, mass gap or Clay problem. The reproducibility, statement-fidelity and errata layer is audit-layer (META/S0) support: it certifies constants, corrects stale constants and enforces scope labels, and supplies no mathematical premise toward any target. Actual 4D SU(2) Wilson `E`, `(H2)_diag`, `(H1)` along tuning, `BP_loc`, mass gap and Clay remain **OPEN**.

**One-line summary.** An exact clean-room-replayable certificate checks 134 arithmetic, enumeration and bridge-graph claims, extracts the minimal OPEN hypotheses separating the audit/errata layer from Smith `E`, the mass gap, `(H2)`/`(H1)` and `BP_loc`, and records stale public claims that still persist at the snapshot.

## 1. Exact certificate (134 PASS / 0 FAIL)

The pure Python 3 standard-library certificate (`research/code/c23_exact_bridge_certificate.py`) is deterministic, reads no data files (single self-hash read), and decides every check by exact rational/integer arithmetic or exact finite enumeration: no floating point decides a PASS.

| Block | Checks | Content |
|---|---:|---|
| R | 28 | reproducibility/errata constants and exact threshold-function sign certificates |
| E | 50 | Smith `E` layer: exhaustive subset LP, `r_k` thresholds, uniform-route arithmetic, dyadic repair, greedy optimal constant |
| H2 | 18 | `(H2)`/`(H1)`/`BP_loc` corrected constants and model separations |
| MG | 6 | mass-gap route constants and ceilings |
| BRIDGE | 21 | bridge DAG closure, exact bundles/cuts/shortest chains, policy controls |
| CTRL | 10 | deliberately falsified claims must fail and do fail |
| DEPS | 1 | stdlib-only import list |

**Clean-room replay.** A single-file clean-room stage under `python3 -E -s -B` with minimal environment ran twice: both runs report `SUMMARY PASS=134 FAIL=0`, exit 0, empty stderr, no side files, and byte-identical normalized stdout (SHA-256 `ca9e49dcf97274217769da5b8e357663bb892b846254995af906813e78fb4519`). Dependency AST audit: imports exactly `collections, fractions, hashlib, json, math, sys`; one call `open(__file__,"rb")` for the self-hash; no third-party, network or process calls. Five corruption controls are all caught: `D_*` 2/137→2/138 (12 checks fail), `delta_10` inequality flipped (1 fail), `C_*` denominator 25→26 (1 fail), H2 bridge rule silently dropping the OPEN leaf `H2_DIAG_IR` (11 fails), injected missing dependency (`ModuleNotFoundError`).

## 2. Key certified exact values

- **Smith `E` arithmetic:** `D_*=2/137`; `C_*=1708/25`; `q_max=C_*D_*=3416/3425`, `1-q_max=9/3425`; MAC(2) linear bridge `512*(1/35072)=2/137`; `log(3425/3416) in (2631195/10^9, 2631196/10^9)`; `8/(625e^2) < 61407/23338112 < log(3425/3416) < 1/(32e^2)`.
- **Two distinct threshold functions:** `Phi_MAC` (coefficients 8,16,32,64) has its `2/137` root in `(0.0009544, 0.0009545)`; `Phi_*` (coefficients 1,3,9,27) has its root `x_W1` in `(0.00271157, 0.00271158)`. At `1/1000` and at `0.00271157`, `Phi_MAC > 2/137 > Phi_*`. Rational certificate: `Phi_*(13/5000) <= 4510755686051960411795948830/315434892055266535668205698961 < 2/137`. Hence `x_crit = 9.544279...e-4` (the `Phi_MAC` root) must not denote the `2.711571818...e-3` threshold, which is `x_*`/`x_W1`.
- **Dyadic j=11 repair:** with `delta_j=(25/1708)(3416/3425)^{2^j}`, exact arithmetic gives `delta_10=9.8926626483e-4 > 1/8192` and `delta_11=6.6861213783e-5 < 1/8192 < 1/4097`; `delta_9>0.00271158`, `delta_10<13/5000`. The first dyadic level below `1/8192` is `j=11`; the old `j=10` coverage of `1/8192` is false.
- **Greedy optimal constant:** exact rational recursion at seed `2/137` gives `C_opt in (681822091741/10^10, 681822091742/10^10)`, `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`, log-majorants `x+x^2/2>29/6250`, `x+x^2/2+x^3/3>93/20000`; self-consistent threshold `s_opt in (0.014658165750861829, 0.014658165750861830)`.
- **Exhaustive 127-subset LP:** all nonempty subsets of `Z_2^3\{0}` solved by exact rational simplex: 92 spanning and 35 blind subsets; sharp constant `K_S` distribution `3/2` on 28 subsets, `5/4` on 28, `1` on 35, `7/8` on 1 (full 7-set). At `c=1/8192`, the closed-form thresholds order `r_min < r_all < r_13 < r_23 < r_1c < 1` with values `0.999755874, 0.999860499, 0.999877937, 0.999902349, 0.999918624`. Uniform four-torus arithmetic: `30c=15/4096<2/137`, ratio `2055/8192`, `30/2055=2/137`, `eta_*=e^{1/2055}-1=4.8673642261e-4`, `c0=1-e^{-1/2055}=4.8649962553e-4`.
- **Mass gap / H2:** `m_*=16 varpi/(625e^2 ell)` (valid for arbitrary `n_k`); `m_*^imp=varpi/(16e^2 ell)` only if `n_k -> infinity`; ratio `625/256`; `varpi=min(1/2,1/C_A)/Gamma <= 1/2`; ceilings `m_* ell <= 8/(625e^2) < 61407/23338112 < log(3425/3416) < 1/(32e^2) <= 1/(32e^2)`. Zero-coupling sharp margin `1+2/n` takes `2,5/3,3/2,5/4,6/5,9/8` at `n=2,3,4,8,10,16`; anchor overcount is exactly `n^2`, relative `1/(n(n+2))`; single-link coefficient corrected to `3/(16n')` (stale `3/(4n'^4)` differs by `n'^3/4`); weak-coupling `limsup ((n'-1)/n')^3 = 1/8, 8/27, 27/64`; rates `63/64, 15/16, 323/324` (not `127/128, 511/512`); W floors `2/3, 6/7, 5963867/5900463, 273/269`; partial-twist gap-blindness witness `r_k(1)=1875/1976`, `r_k(2)=15625000/15635001`; model separators `45 ln2>30>2/137`, `15 ln2/(2/137) in (712,713)`, `15*(128/137)-14=2/137`.
- **Errata arithmetic:** `45 ln 5 = 72.424706059535...` (not `72.412725`); `N_touch=n'^2(n'+1)(n'+3)` gives `60,216,560,1200,2268` for `n'=2..6` (stale `n'^2(n'+2)^2` gives `64,225,576,1225,2304`, difference exactly `n'^2`); `L/beta_W^2(4)=1/80` (not `7/576`); `W/beta_W^2(4)=3/224` (not `5/384`); `W(6)=65/9072` (not `65/9216`); rate coefficients under `L<=1` are `3alpha_D/(4n^2)` BASE and `5alpha_D/(4n^2)` SITE (not eighths); `R_coh^(1)(4)=120/7`, limits `7/5, 5/16, 7/16`.

## 3. Bridge graph: exact bundles, cuts and shortest chains

The finite consumer graph has 13 closed/audit leaves, 11 OPEN leaves and 13 rules, and is acyclic. Every rule carries at least one audit/reproducibility reference; the closed audit/reproducibility/errata layer alone derives **none** of the six targets; supplying all OPEN leaves derives all targets; every OPEN leaf is load-bearing for at least one target or route.

| Target | Minimal OPEN bundles | Minimal cuts | Shortest rule chain | Label |
|---|---|---:|---:|---|
| Smith `E` | `{ACTUAL_WITNESS_Z_R, P_SEC_AND_PINNING}` | 2 singletons | 1 | `PROVED-CONDITIONAL`; actual `E` OPEN |
| `(H2)_diag` | `{H2_DIAG_IR}` | 1 | 1 | restricted/separations PROVED; global `(H2)_diag` OPEN |
| `(H1)` | `{H1_ALL_TORI}` | 1 | 1 | Cor.166 window only; along tuning OPEN |
| `BP_loc` | `{H1_ALL_TORI, H2_DIAG_IR}` | 2 singletons | 3 | `PROVED-CONDITIONAL`; actual `BP_loc` OPEN |
| Mass gap | `{ACTUAL_WITNESS_Z_R, P_SEC_AND_PINNING, EXISTENCE_OS_I}` (3); `{H1_ALL_TORI, H2_DIAG_IR, DEF44_LIMIT, REG_AC}` (4) | 12 minimal 2-cuts | 2 | `PROVED-CONDITIONAL`; actual mass gap OPEN |
| Clay (SU(2)) | `{ACTUAL_WITNESS_Z_R, P_SEC_AND_PINNING, EXISTENCE_OS_I, ALL_G_LIFT}` (4); `{H1_ALL_TORI, H2_DIAG_IR, DEF44_LIMIT, REG_AC, EXISTENCE_OS_I, ALL_G_LIFT}` (6) | 10 (2 singletons `{EXISTENCE_OS_I}`, `{ALL_G_LIFT}` + 8 pairs) | 3 | OPEN |

**Shortest conditional proof skeleton.**
- **Smith `E`:** actual witness data `ACTUAL_WITNESS_Z_R` plus moving-box/pinning/trajectory alignment `P_SEC_AND_PINNING`, fed through the finite-`N` Walsh/LP or joint four-torus frontier and universal MAC(2) convex elongation, gives `(E)` at admissible side with gap `>= ell0^-1 log(3425/3416)`; the alternative principal-box `(T)` route yields only the level-`delta^2` hypercubic box `tilde B_N(s)`, not a principal box.
- **Mass gap:** Route E uses `E_SMITH + SMITH_QUOTED_CHAIN + EXISTENCE_OS_I`; Route H2 uses `(H1) + (H2)_diag + DEF44_LIMIT + REG_AC` with `varpi=min(1/2,1/C_A)/Gamma`, baseline `m_*` for arbitrary `n_k` and `m_*^imp` only when `n_k -> infinity`.
- **(H2)/H1/BP_loc:** global `(H2)_diag` (all `k>=12`, `0<=beta_k<=k+2`, diagonal even `L_{0,k}` in the quoted Cor.166 range, every split level and intermediate non-Wilson dyadic law, uniform `C_A<∞`, product `Gamma<∞`, four-block `W`/`K_g`/Schur uniformity, volume-uniform plane-(1,4) curvature coupling) is OPEN; `(H1)` is proved only inside the quoted strong-coupling window `k>=12`, `0<=beta_k<=k+2`, `2n_0+4<=L_{0,k}<=exp(2^k/(17k))` with `varpi_0=1/2`, and is OPEN along tuning; `BP_loc` needs both.
- **Clay:** `MG_CONTINUUM + EXISTENCE_OS_I + ALL_G_LIFT`; the repaired existence bundle is `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves, 8 singleton cuts; 7 leaves if `BALABAN_B1_B3` is printed-accepted). No audit/reproducibility leaf appears in any minimal bundle or cut.

## 4. What the audit / errata layer adds (and does not)

**Adds:** clean-room replay certification of accepted finite/modular cores; exact rational/interval/enumeration verification of every bridge-critical constant and threshold bracket; exact corrected constants for stale weighted-coherence, zero-coupling margin, H2 compression and threshold-name errors; scope-ceiling discipline (a closure containing any OPEN or non-actual leaf cannot be an unconditional uniform-lattice or continuum claim); a live statement-fidelity register. **Does not add:** any mathematical premise, any discharged actual-Wilson leaf, any scope promotion, or any actual-Wilson G-row closure.

## 5. Live source-pin and errata snapshot (2026-12-24T09:19:38Z)

A read-only pin of 34 seed/public files (0 missing; 10 claim groups) records the following still-live bridge-critical defects at the snapshot:

| Item | Observation | Required correction |
|---|---|---|
| `x_*` symbol collision | `RESULTS.md:181` uses `x_*=0.000486854994185` for the two-time root; `README.md:126`, `RESULTS.md:10`, `GLOSSARY.md:35` call `2.711571818e-3` `x_crit`; `ERRATA.md` has no entry | Rename the two-time root `t_*`/`x_nec` or `z_max(1)`; use `x_*`/`x_crit*` for the `Phi_*` root and reserve `x_crit=9.544279...e-4` for `Phi_MAC` |
| `Z_5` arithmetic | `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` prints `45 log 5 = 72.412725`; `ERRATA.md` has no entry | Replace by `72.424706` and add an entry to `ERRATA.md` |
| Legacy two-block H2 | `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)`, `C_B^{min,full}=C_B^{min,gi}` and stale `3/(4n'^4)` persist in `research/GAUGE_COMPRESSION_C15.md`, `research/GAUGE_COMPRESSION_FRONTIER.md`, `research/POSITIVE_BETA_H2_TWISTED_SECTORS.md`; the corrected four-block note exists; `ERRATA.md` has no entry | Replace with the four-block decomposition and `3/(16n')`; add an `ERRATA.md` entry |
| Factor-7 flux gap | `ERRATA.md:8-10` withdraws `log(7/t_i)` and `8.944419`; `research/FVC_THEOREM.md` still prints them as `PROVED` (10 lines); `research/RENORMALIZED_SPECTRUM.md` flags withdrawal; valid generic bound `log(m_f/t_i)` with `6.998509` at `i=0,m_f=1` | Qualify or remove the factor-7 lines in `FVC_THEOREM.md` |
| Zero-coupling margin | `(1+1/n')^2` baseline persists in `RESULTS.md:554` and `research/FIBRE_MARGIN_DBLOCK_M2.md` (4 lines); `RESULTS.md:387` notes the corrected `1+2/n`; `ERRATA.md` has no entry | Replace by `1+2/n` and add an `ERRATA.md` entry |
| Lean policy | `docs/FORMALIZATION.md:27,83` say sources avoid `sorry`/`native_decide`; the public root core has 5 raw `native_decide` tokens; raw `sorry` token counts are 4 and 6 in two target files (seed code-level audit found 3 and 3); `docs/FORMALIZATION.md:7` states 175 files/74 groups while 176 `.lean` files exist (175 under `lean/YM/`, 74 groups) | Replace the `native_decide` proofs or qualify the policy sentences; state the named placeholders and generated counts |
| Mass-gap wording | A public-candidate note calls `(E)<=>(B_*)` "mass-gap equivalence" and calls `m_*` superseded without the branch condition; a newer candidate uses "older constant" and records the dyadic branch | Retitle to "E-equivalence / torus contract"; quote `m_*^imp` only with `n_k -> infinity` |

No public document reviewed claims a Clay solution; all listed items are statement/policy/arity/wording fidelity or arithmetic defects.

## 6. Reproduction

- `python3 -E -s -B research/code/c23_exact_bridge_certificate.py` -> `SUMMARY PASS=134 FAIL=0`, exit 0 (pure Python 3 standard library, deterministic, no data reads).
- Clean-room replay and corruption controls: two isolated runs under `python3 -E -s -B` are byte-identical (`ca9e49dc...`) and all five injected tampers/missing-dependency controls are caught.
- Source pins are read-only SHA-256 records of the named seed/public files; the snapshot timestamp is `2026-12-24T09:19:38Z`.

**Credits.** Internal seed audits (clean-room replay bundle, scope-ceiling/stale-constant audit, statement-fidelity audit, consumer cards and repaired DAG) and the public repository files named above. No external code or unlicensed material was copied; no public repository file was edited by this certificate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
