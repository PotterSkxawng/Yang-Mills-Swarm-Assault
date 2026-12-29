# Independent Referee Replication of the Strongest Certification Cores

## Integrator card

- **Exact claims and labels:**
  1. **`PROVED` (independent exact-rational referee, 45 PASS / 0 FAIL).** A from-scratch pure-stdlib script reconstructs from the stated mathematical definitions, without importing author code: (a) the fractional Fano cover polytope `W_all = {w >= 0 on F_2^3\{0}: sum_{k: e.k=1} w_k >= 1/2 for all e != 0}` has **exactly 64 vertices** by exhaustive active-set enumeration (all C(14,7)=3432 systems solved over exact `Fraction`), split into 4 `GL(3,2)` orbits of sizes 1, 7, 28, 28 with weight patterns uniform `1/8` (sum `7/8`), 4-cap `1/4` (sum `1`), line-plus-point `{1/4,1/2}` (sum `5/4`), basis `1/2` (sum `3/2`); (b) all 127 nonempty twist subsets split into 9 `GL(3,2)` orbits with the exact `K_S` table (`3/2`:28 bases; `5/4`:28 line-containing 4-sets; `1`:7 caps + 21 5-sets + 7 6-sets; `7/8`:1 all-7; 35 non-spanning blind), and all 92 spanning subsets satisfy exact primal max = dual catalogue minimum (proved on 6 spanning orbit representatives by vertex enumeration and propagated by explicit contragredient GL transport); (c) 18 non-uniform defective primal-dual tests on all 6 spanning orbit representatives match exactly; (d) for every one of the 18 tests, scaling to the boundary `B = (delta_q - A)/(1 + delta_q)` at rational stand-in `delta_q = 122077763383771/10^18`, `A = delta_q/3`, gives a strictly positive, row-stochastic group-circulant kernel with exact twist ratios, positive entries, exact `Z = (1+A)/p_0 = 1+delta_q`, and scaling by `1001/1000` gives exact `Z > 1+delta_q`; (e) the non-uniform gain example is exact: `tau = 1e-5 < delta_q/(1+delta_q) < (7/8)*1e-2 = 8.75e-3`, ratio `875`. The same script independently certifies rational identities of the series/seam/Gram core: `beta^16` split `-4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`; area-16 sum `15007/4096` over `16568` supports; Borel cumulative numerators `-8350288` (area) and `-8372560` (cost<=16 total); seam `T_full(n)-16 R_cut(n) = 72n^2-200n+143 = 72(n-25/18)^2+37/9` on `n=0..29`; row values `(47,1535,7439,20831,44783)`; `R_cut(2)=1`, `R_cut(4)=65`, `16 R_cut(4)=1040`; Hamming-scheme Krawtchouk eigenvalues `(1535,-91,-25,5,-1)` with weighted multiplicities `(1535,-364,-150,20,-1)` and trace `1040`; sharp `/4` vs lossy `/16` Gram threshold (`1/2` vs `1/8`, exact factor 4); closure identity on a rational grid; six exact integer dilation certificates; exact constants `2c-1/4097=1/16781312`, `c-1/8194=1/33562624`; plus 5 mutation controls (mutated vertex count, split, seam value, exponent, eigenvalue all rejected).
  2. **`PROVED` (independent certified dyadic-interval referee, 33 PASS / 0 FAIL).** A second from-scratch engine with outward-rounded integer endpoints at scale `S=2^400`, Taylor/atanh remainder bounds, a certified `pi`, and monotone sign-invariant bisection reproduces the printed headline constants with strict rational brackets: `delta = exp(1/8192)-1`, `a_* = ln(1/delta)`, `r_min`, `M_inf = 1-e^{-2c}`, `sqrt(3)*pi`, `Phi_MAC(1/8192)`, `Phi_*(1/8192)`, `(2/137)/Phi_MAC(c)`, both distinct roots `x_crit` (`Phi_MAC`) and `x_*` (`Phi_*`), `x_B` root of `F(x)=delta`, `x_B-a_*`, `M_eff(x_B)-1`, `x_0` root of `F(x)=1`, `X(a_*)-c`, `s_* = sqrt(x_B/2)`, `Omega_crit` at `beta=0.21,1,10` with strict monotone ordering over all 8 table betas, and all four FVC roots `t_i`; plus 3 mutation controls.
  3. **`PROVED` independent referee of the `theta3_iv` counterexample (6 PASS / 0 FAIL) and confirmation of the `x_B` display erratum.** With the same independent dyadic engine, `theta3(1/10000)` is certified inside width `< 1e-80` at `177.2453850905516027298167...` (bracket `[177.2453850905516027298..., ...]`). The seed `certlib.theta3_iv(1/10000)` returns upper endpoint `hi/S = 177.24538509029275159088...`, strictly below my independent lower bound by `2.58851e-10` (exact integer inequality `L*2^360 > hi_int*S`); the seed `theta_free_iv` upper endpoint is strictly below `(L^3-1)/2` by `1.2198072e-5`. This independently confirms the small-`x` counterexample: the seed `theta3_iv`/`theta_free_iv` truncation branch is unsound outside a domain guard. Separately, my independent `x_B` bracket is `9.010852611921107451523348491186337003556278852...` (50 digits, matching the value quoted in `certify.log` to all printed digits); the 34-decimal printed value `...3369` lies strictly below my bracket lower endpoint and correct 34-decimal rounding begins `...3370`, confirming the over-precision display erratum.
  4. **`PROVED` reruns of author core checks from fresh copies (7 logs, byte-identical where deterministic).** earlier report `multidefect.py` -> **49 PASS / 0 FAIL**, sha256 of stdout identical to committed `multidefect.log` (`bbc524f204c20ec8...`); earlier report `cleanroom_checks.py` -> **63 PASS / 0 FAIL**, sha256 identical (`880dacd77f678a0d...`); earlier report `audit.py` -> **138 PASS / 0 FAIL** in 7.2 s with `certificates.json` byte-identical and `audit.log` identical modulo the runtime string; earlier report `verify_exact.py` -> **79 PASS / 0 FAIL**, stdout byte-identical; earlier report `cert.py` -> **181 PASS / 0 FAIL**, log byte-identical (requires repository-relative path resolution for 5 earlier report artifact checks; in an isolated copy 176 PASS / 0 FAIL with those 5 SKIP); earlier report `exact_testbeds.py` -> **66 PASS / 0 FAIL**, log byte-identical.
  5. **`ERRATUM` / reproducibility drift (artifact dependence).** Rerunning earlier report `certify.py` today gives **13 PASS / 1 FAIL / 14 total** (`C6 ... val=None`) instead of the reported 15/15, because `certify.py` parses a line `x_B root F(x)=delta ... val=...` from the mutable upstream file `the working archive/earlier report/verify_constants.out`, which has since been reformatted; the mathematical claim of C6 (the `x_B` bisection value inside the certified earlier report bracket) is true and is independently confirmed by my `x_B` bracket above, and C7 (display erratum) passes. This is a parser/artifact-drift defect, not a counterexample; the script should not depend on a mutable upstream log line for a verdict.
  6. **Scope verdict.** All certified results above are finite-`N` algebra, exact rational arithmetic or certified finite real computation. **No actual 4D SU(2) Wilson theorem, mass gap, continuum limit, or Clay claim is proved, replicated as a theorem, or implied.** Lean kernel compilation was not re-executed by this referee (bounded-queue discipline); the declared Lean claims of earlier report/earlier report are accepted only at the level of their exact certificate scripts and logs, which were rerun. earlier report (constant census) and earlier report/earlier report (clean-room manifests) had no accepted final report at this referee cutoff, so the full-census and manifest layers remain `OPEN`; the seed 138-check audit survives inside the certified guard domain `x >= 1/999` (earlier report) and every call argument was listed there, but the seed engine's unconditional soundness statement is `COUNTEREXAMPLE`.
- **Scope:** independent replication/refereeing of finite exact rational cores, certified interval constants, seed core reruns, and scope labels; actual Wilson dynamics untouched and `OPEN`.
- **Constants:** `c=1/8192`; `delta=1.22077763383771076503519670405316965187570e-4`; `a_*=9.01085231150215730609079738967591757391476`; `r_min=0.9997558742755549`; `M_inf=2.441108251027834869e-4`; `Phi_MAC(c)=2.301490971685012296e-4`; `Phi_*(c)=2.794252352322494794e-5`; `(2/137)/Phi_MAC(c)=63.430794756`; `x_crit=9.544279026589619467e-4`; `x_*=0.002711571818314234894`; `x_B=9.010852611921107451523348491186337003556...` (correct 34-dp rounding `...3370`, printed `...3369` is an over-precision erratum); `x_B-a_*=3.004189501454325511e-7`; `M_eff(x_B)-1=3.004189952712e-7`; `x_0=0.486569500586318051125`; `X(a_*)-c=3.667002078876753477318e-11`; `s_*=2.12259895080548688`; `Omega_crit(0.21)=9.509613594394557188`, `Omega_crit(1)=12.09153731056198721`, `Omega_crit(10)=15.56740900837235909`; FVC `t_0..t_3 = 0.000913242517134, 0.001828157641943, 0.003663036489346, 0.007353207196357`; `theta3(1/10000) in [177.2453850905516027298..., ...]` vs seed `theta3_iv` hi `177.24538509029275159088...`; `K_S` distribution `{3/2:28, 5/4:28, 1:35, 7/8:1}`, 64 vertices, orbit sizes `1,7,28,28`; `45 ln 5 = 72.424706059534516` (printed `72.412725` in one separator table is rejected; correct value confirmed).
- **Files:** `CLAIM.md`; `referee_exact.py` -> `referee_exact.log` (45/0); `dyadic_referee.py` -> `dyadic_referee.log` (33/0); `counterexample_referee.py` -> `counterexample_referee.log` (6/0); `rerun/w39-061/multidefect_rerun.log`, `rerun/w39-078/cleanroom_rerun.log`, `rerun/w38-393/{audit.log,certificates.json}`, `rerun/w51-443/verify_rerun.out`, `rerun/w51-450/cert.log`, `rerun/w51-451/exact_testbeds.log`; `rerun/w51-444/certify.log` (drift finding).
- **One-line public summary:** An independent exact-rational and certified-interval referee re-derives the 64-vertex multi-defect twist frontier, the headline constants and series identities, confirms the small-`x` `theta3_iv` counterexample and the `x_B` display erratum, and byte-reproduces the primary seed and report core check logs, while flagging one path-dependent rerun failure.
- **Opening exploited:** the Chief certification cut marked the referee lane inadmissible because its first script crashed on Python 3.9 (`int.bit_count`); the seed exact cores (earlier report fractional Fano cover, earlier report clean-room suite, earlier report exact interval audit) and the landed report exact cores (earlier report, earlier report, earlier report, earlier report) had not yet been independently replicated from their statements and rerun from fresh copies.
- **Ledger item moved:** **C23-L1** from "PARTIALLY CLOSED with referee evidence blocked by crash and full replay pending" to "independently corroborated for the exact core and headline constants" (45/0 exact + 33/0 dyadic + core reruns); **C23-L7** gains (a) closure of the Python-3.9 referee crash, (b) independent confirmation of the `theta3_iv` counterexample, (c) new artifact-drift finding on earlier report `certify.py`; **C23-L2** corroborated at the exact-certificate/log-replay level (181/0 and 79/0); **C23-L8** referee input: PASS with finite-scope only, actual Wilson rows unchanged and `OPEN`.

---

## 1. Opening -> result -> ledger status change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| Chief final cut says referee script crashes on Python 3.9 and is inadmissible; core claims rest on author logs and one self-audit | Referee scripts fixed and written from scratch (`referee_exact.py`, `dyadic_referee.py`, `counterexample_referee.py`): 45/0, 33/0, 6/0 PASS. Independent reconstruction of the 64-vertex catalogue, primal=dual, sharp kernels; independent dyadic certification of all printed headline constants; independent confirmation of the `theta3_iv` counterexample and `x_B` erratum | C23-L1 evidence unblocked and corroborated; C23-L7 exposures confirmed with independent integer inequalities |
| Seed core logs self-reported: earlier report 49/0, earlier report cleanroom 63/0, earlier report 138/0 | Fresh-copy reruns: 49/0, 63/0, 138/0 with byte-identical stdout/certificates (earlier report log identical modulo runtime) | C23-L1/C23-L5 seed layer replicated without author-trust |
| Landed report lane claims: earlier report 79/0, earlier report cert 181/0, earlier report testbeds 66/0, earlier report certify 15/15 | Reruns: 79/0 (byte-identical), 181/0 (byte-identical after repository-root resolution; isolated copy 176/0 + 5 path SKIP), 66/0 (byte-identical); earlier report rerun 13/1 due to upstream earlier report log reformat (C6 `val=None`; C7 passes) | C23-L2 exact-certificate layer corroborated; C23-L7 new drift finding; C23-L1 constants corroborated |
| earlier report counterexample claim: seed `theta3_iv` upper endpoint below true `theta3(1/10000)` by `2.265e-10` | Independent bracket `theta3(1/10000) = 177.2453850905516027298...` vs seed hi `177.24538509029275159088...`: gap `2.58851e-10 > 0`; `theta_free` gap `1.2198072e-5`; exact integer inequalities pass; mutation control flips | C23-L7 counterexample independently `PROVED`; seed Theorem A remains `COUNTEREXAMPLE` without domain guard |
| earlier report `x_B` display erratum and earlier report/451 `45 ln 5` erratum | Independent `x_B` bracket confirms printed 34-dp `...3369` lies below bracket and correct rounding is `...3370`; independent `45 ln 5 = 72.424706059534516` rejects printed `72.412725` | C23-L6 errata corroborated at line level |

No actual-Wilson item moves; all actual-Wilson statements remain `OPEN`.

## 2. Independent exact-rational referee (`referee_exact.py`, 45 PASS / 0 FAIL)

The script imports only `fractions`, `itertools`, `math`, `sys`; it reads no author file. Core results:

- **Section A (2 PASS):** Walsh dictionary identities `d_k = 1-r_k = 2 sum_{e:k.e=1} p_e`, `p_flux = (1/8) sum_{k!=0} d_k`, inverse transform `p_e = (1/8) sum_k chi_e(k) r_k` on 5 deterministic rational probability vectors; equivalence `Z=(1+z)/(1-p_flux)` and `Z<=1+delta <=> z+phi<=delta`.
- **Section B (3 PASS):** exhaustive enumeration of all 3432 7-row active sets of the 14 inequalities (`7` cover rows + `7` nonnegativity rows) yields exactly **64** feasible nondegenerate vertices; every vertex satisfies all covering inequalities; each has 7 independent active constraints.
- **Section C (8 PASS):** `|GL(3,2)|=168`; vertex orbits sizes `[1,7,28,28]`; weight patterns uniform `1/8` (sum `7/8`), cap `1/4` (sum `1`), line-plus-point `{1/4,1/2}` (sum `5/4`), basis `1/2` (sum `3/2`); 127 subsets in 9 orbits; 35 non-spanning; exact `K_S` distribution `{3: 3/2 x28; 4: 1 x7, 5/4 x28; 5: 1 x21; 6: 1 x7; 7: 7/8 x1}`; `K_S` constant on each orbit.
- **Section D (3 PASS):** uniform primal LP (`max sum p_e`, `2 sum_{e:k.e=1} p_e <= 1`, `p>=0`) solved by exact vertex enumeration at all 6 spanning orbit representatives; primal value equals dual catalogue `K_S` at every representative; explicit contragredient transport `dot(perm[k], q[e]) = dot(k,e)` certifies a second subset per orbit; all 92 spanning subsets match (and all 35 non-spanning have a hidden flux direction `e in S^perp`).
- **Section E (3 PASS):** 18 non-uniform defect patterns (3 per spanning orbit representative) all satisfy exact primal max = dual min (`Fraction` identity).
- **Section F (3 PASS):** all 18 boundary kernels at rational stand-in `delta_q` are strictly positive, row-stochastic, have exact twist ratios, exact `Z=1+delta_q`; scaled `1001/1000` gives exact `Z>1+delta_q`; non-uniform gain example exact `tau=1e-5 < delta_q/(1+delta_q) < 8.75e-3`, ratio 875.
- **Section G (19 PASS):** exact rational identities listed in the Integrator card (beta^16 split, area-16, Borel sums, seam polynomial identity on 30 integers, row table, Krawtchouk eigenvalues/trace, threshold factor 4, closure identity on rational grid, six integer dilation certificates, FVC weight/order checks).
- **Section H (5 PASS):** mutation controls reject altered vertex count, altered split, altered seam value, doubled-exponent dilation, altered Krawtchouk eigenvalue.

Full log: `the working archive/earlier report/referee_exact.log`; sha256 prefix `7bf12d58448f1c3b`.

## 3. Independent certified dyadic-interval referee (`dyadic_referee.py`, 33 PASS / 0 FAIL)

Engine: scale `S=2^400`, outward-rounded integer interval operations, `exp` by halving + Taylor with geometric tail, `ln` by `atanh` series with explicit tail, `pi` by Machin's formula with alternating remainder intervals, `sqrt` by `isqrt`, monotone sign-certified bisection. Every PASS compares the certified rational bracket against the printed decimal string allowing only last-digit truncation/rounding slack (default 3 ulps); mutation controls use strict bracket rejection.

| Constant | Certified bracket agrees with printed value |
|---|---|
| `delta=exp(1/8192)-1` | `1.22077763383771076503519670405316965187570e-4` (PASS) |
| `a_*=ln(1/delta)` | `9.01085231150215730609079738967591757391476` (PASS) |
| `r_min=(1-delta)/(1+delta)` | `0.9997558742755549` (PASS) |
| `M_inf=1-e^{-2c}` | `2.441108251027834869e-4` (PASS) |
| `sqrt(3) pi` | `5.441398092702653551` (PASS) |
| `Phi_MAC(c)` | `2.301490971685012296e-4` (PASS) |
| `Phi_*(c)` | `2.794252352322494794e-5` (PASS) |
| `(2/137)/Phi_MAC(c)` | `63.430794756` (PASS) |
| root `x_crit` (`Phi_MAC=2/137`) | `9.544279026589619467e-4` (PASS) |
| root `x_*` (`Phi_*=2/137`) | `0.002711571818314234894` (PASS) |
| `x_B` (`F(x)=delta`) | `9.010852611921107451523348491186337003556...` reported `...3369` (PASS with display erratum noted; see §4) |
| `x_B-a_*` | `3.004189501454325511e-7` (PASS) |
| `M_eff(x_B)-1` | `3.004189952712e-7` (PASS) |
| `x_0` (`F(x)=1`) | `0.486569500586318051125` (PASS) |
| `X(a_*)-c` | `3.667002078876753477318e-11` (PASS) |
| `s_*=sqrt(x_B/2)` | `2.12259895080548688` (PASS) |
| `Omega_crit(0.21,1,10)` | `9.509613594394557188`, `12.09153731056198721`, `15.56740900837235909` (PASS); all 8 table arguments strictly increasing by interval-disjointness (PASS) |
| FVC `t_0..t_3` | `0.000913242517134`, `0.001828157641943`, `0.003663036489346`, `0.007353207196357` (PASS) |

Log: `the working archive/earlier report/dyadic_referee.log`; sha256 prefix `f93b98caed508d74`.

## 4. Counterexample and `x_B` erratum referee (`counterexample_referee.py`, 6 PASS / 0 FAIL)

- Own certified `theta3(1/10000)` bracket: width `< 1e-80`, value `177.245385090551602729816748334...`.
- Seed `certlib.theta3_iv(F(1,10000), nmax=500)` returns `lo_int` and `hi_int` exactly matching the earlier report report (`hi_int = 416268334484698810430068832114780074330915000491450139241204979114589330307247711064337175280629471247414587742` at `2^360`), `hi/S = 177.24538509029275159088...`.
- Exact integer inequality `L * 2^360 > hi_int * 2^400` holds: `L - hi/S = 2.58851e-10 > 0` (my lower bound is stronger than the earlier report `L`; both refute the seed endpoint).
- `theta_free`: exact `(L^3 - 1)/2 > tf.hi` with gap `1.2198072e-5`.
- Corruption control: inflating seed `hi` by `ceil(2^360/10^9)` flips the inequality (non-vacuous).
- `x_B` erratum: printed 34-decimal value `9.0108526119211074515233484911863369` is strictly below my bracket lower endpoint `9.010852611921107451523348491186337003556278852...` (difference ~`3.556e-35`); floor at 34 decimals is `...3370` with next digits `.03556...`, so correct rounding is `...3370`; the root and all earlier digits survive. My bracket matches the 50-digit bisection value quoted in earlier report `certify.log` to all printed digits.
- Additional spot-check: independent `45 ln 5 = 72.424706059534516`; printed `72.412725` rejected, confirming the separator-table erratum reported by earlier report.

Log: `the working archive/earlier report/counterexample_referee.log`; sha256 prefix `b4fe2f7aa8799b81`.

## 5. Rerun table (fresh copies inside this lane)

| Core | Command (in fresh copy) | Result | Log comparison |
|---|---|---|---|
| earlier report multi-defect frontier | `python3 multidefect.py` | **49 PASS / 0 FAIL**, exit 0, 36.9 s | stdout sha256 `bbc524f204c20ec8...` identical to committed `multidefect.log` |
| earlier report clean-room suite | `python3 cleanroom_checks.py` | **63 PASS / 0 FAIL**, exit 0, 17.5 s | stdout sha256 `880dacd77f678a0d...` identical to committed `cleanroom_checks.log` |
| earlier report exact interval audit | `python3 audit.py` | **138 PASS / 0 FAIL**, exit 0, 7.2 s | `certificates.json` byte-identical (sha256 `9c76c02d75404433...`); `audit.log` identical after masking `(7.2s)` runtime |
| earlier report exact replay | `python3 verify_exact.py` | **79 PASS / 0 FAIL**, exit 0 | stdout byte-identical (sha256 `f7527d270d5a663a...`) |
| earlier report exact certificate | `python3 cert.py` | **181 PASS / 0 FAIL**, exit 0, 0.2 s | `cert.log` byte-identical (sha256 `e09dd01be7f20e65...`); requires repository-relative path resolution for 5 earlier report artifact checks (isolated copy: 176 PASS / 0 FAIL, 5 SKIP) |
| earlier report exact testbeds | `python3 exact_testbeds.py` | **66 PASS / 0 FAIL**, exit 0, 0.3 s | log byte-identical (sha256 `996acfa6b4768949...`) |
| earlier report counterexample/erratum certificate | `python3 certify.py` | **13 PASS / 1 FAIL / 14 total**, exit 0? (FAIL C6 `val=None`) | See §6; math confirmed independently |

All pure Python 3.9.6 stdlib, deterministic; the earlier report and earlier report logs embed timestamps/runtime, so byte comparison excludes those fields.

## 6. Reproducibility drift finding (C23-L7)

`the working archive/earlier report/certify.py:261-276` obtains the earlier report `x_B` bisection value by scanning the mutable file `the working archive/earlier report/verify_constants.out` for a line containing `x_B root F(x)=delta` and regex `val=([0-9.]+)`. That file has since been revised (it now reports the erratum `E-X1-1` and no longer contains that line), so the rerun sets `wval=None` and `C6` fails. The underlying statement is true: my independent bracket puts the `x_B` root at `9.010852611921107451523348491186337003556...`, and both earlier report's certified bracket and my bracket contain that value; `C7` (display erratum) still passes. Recommendation: parse an immutable pinned snapshot or embed the expected earlier report value as an exact rational in the certificate, and treat a missing upstream line as SKIP/ERROR rather than FAIL. This is a minor artifact-coupling defect, not a mathematical counterexample.

## 7. Scope verdict table

| Claim | Label | Referee verdict | Scope |
|---|---|---|---|
| 64-vertex fractional Fano cover catalogue, 4 orbits, `K_S` table, primal=dual on all 92 spanning subsets, 18 non-uniform tests, sharp kernels, 875x gain | `PROVED` finite-N | **PASS** (independent exact reconstruction, 45/0) | finite-N positive centre-graded algebra; not actual Wilson dynamics |
| `beta^16` split, area-16, Borel sums, seam polynomials, Krawtchouk trace, sharp `/4` threshold, integer dilation certificates | `PROVED` exact rational | **PASS** (independent exact arithmetic) | finite exact algebra |
| Headline transcendental constants and roots (`delta`, `a_*`, `r_min`, `M_inf`, `Phi_MAC`, `Phi_*`, `x_crit`, `x_*`, `x_B`, `x_0`, `s_*`, `Omega_crit`, FVC `t_i`) | `PROVED` certified computation | **PASS** (independent dyadic engine 33/0) | certified finite real computation only |
| Seed `theta3_iv` / `theta_free_iv` unconditional soundness | `COUNTEREXAMPLE` | **PASS (counterexample confirmed)** independent bracket exceeds seed hi by `2.5885e-10`; theta_free gap `1.2198e-5` | interval engine defect; 138-check audit survives inside guard domain `x>=1/999` |
| earlier report `x_B` printed 34-decimal `...3369` | `ERRATUM` | **PASS (confirmed)**: bracket says `...3370` | display precision only; root survives |
| earlier report / earlier report / earlier report / earlier report / earlier report / earlier report core logs | `PROVED` reproducible | **PASS** reruns 49/0, 63/0, 138/0, 79/0, 181/0, 66/0; logs byte-identical | finite/exact computation only |
| earlier report `certify.py` full rerun | `ERRATUM` artifact coupling | **FAIL C6 val=None** on rerun; C7 passes; math confirmed | reproducibility mechanics only |
| earlier report / earlier report Lean kernel axioms | `PROVED` per author logs | **NOT RE-EXECUTED** by referee (bounded queue discipline); exact certificate layers rerun PASS | kernel claims accepted only as logged; actual Wilson `OPEN` |
| earlier report / earlier report / earlier report statement-fidelity findings | `PROVED` static audit / `COUNTEREXAMPLE` interfaces | **SPOT-CHECKED**: distinct roots, `45 ln 5` erratum confirmed; full audit not re-derived here | public-statement layer only |
| earlier report constant census; earlier report / earlier report clean-room manifests | lanes in progress at cutoff | **OPEN** (no final accepted report at this referee cutoff) | residual C23-L1/C23-L5 evidence |
| Actual 4D SU(2) Wilson / mass gap / Clay | `OPEN` | **OPEN** | nothing here proves or promotes it |

## 8. Remaining OPEN leaves

1. **Actual 4D SU(2) Wilson dynamics:** all actual-Wilson values, gaps, twisted ratios, continuum transfers, and mass gap remain `OPEN`; this referee package addresses only finite exact algebra and certified computations.
2. **Lean kernel re-execution by referee:** not repeated here; relies on earlier report/earlier report logs and bounded-queue policy. Cross-checking those Lean builds under the queue remains with the Lean lanes.
3. **Full earlier working reports constant census:** earlier report had no final report at this cutoff; my replay covers the headline seed constants and the landed earlier report/444/450/451 checks, not every constant in every context.
4. **Clean-room manifests:** earlier report/earlier report were still running (`phase1_results.json`, `rerun.log` incomplete); no final manifest verdict is accepted here.
5. **earlier report `certify.py` parser:** fix immutable/embedded `x_B` value so C6 is deterministic against upstream log revisions.
6. **Seed `certlib.py` repair:** add explicit `x.lo >= 1/999` guard or post-loop raise in `theta3_iv` and `F2`; the 138 audit calls are inside the guard per earlier report, but the public claim should quote only the guarded theorem.

## 9. Reproduction

```sh
cd the working archive/earlier report
python3 referee_exact.py > referee_exact.log 2>&1        # 45 PASS / 0 FAIL, ~1 min
python3 dyadic_referee.py > dyadic_referee.log 2>&1      # 33 PASS / 0 FAIL, ~3-5 min
python3 counterexample_referee.py > counterexample_referee.log 2>&1  # 6 PASS / 0 FAIL, ~2 s
cd rerun/w39-061 && python3 multidefect.py > multidefect_rerun.log 2>&1
cd ../w39-078 && python3 cleanroom_checks.py > cleanroom_rerun.log 2>&1
cd ../w38-393 && python3 audit.py > audit_rerun.out 2>&1
```

All scripts are pure Python 3.9+ standard library, read-only with respect to seed artifacts, deterministic, no network, no git, no the public repository edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
