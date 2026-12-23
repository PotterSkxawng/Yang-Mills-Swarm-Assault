# report - E2 Exploit-Bridge: Opening 9 (R3 all-N closure impossibility and block-factor trade-off)

**Slot:** report (E2 Exploit-Bridge, Opening 9) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No mass-gap or actual-4D-Wilson closure is claimed; all kills are of stated finite-dimensional single-plaquette closure classes.

---

## 0. Verdict at a glance

1. **All-`N` closure impossibility - finite exact kills through `N=15`, plus general-`N` entire-order theorem (`PROVED` finite exact; general theorem `PROVED-CONDITIONAL` on the standard small-`β` connected-animal convergence bound).** Write the exact one-step single-plaquette marginal as `q_β(x)=Σ_{n≥0} m_n(t) χ_n(x)`, `x=cosθ`, `t=t_{1/2}=2I_2/I_1`, integer label `n=2j`. At leading order `m_n(t)=c_n t^{4n}+O(t^{4n+2})` with `c_n=(n+1)/((n+1)!)^4` (planar `2×2` disk: spin-`n/2` boundary forces all four faces to spin `n/2`, amplitude `(n+1)^{-3}`, and `t_{n/2}~t^n/n!`). The leading log-character coefficients `λ_n^{lead}=[z^n χ_n] log(1+Σ_{k≥1} c_k z^k χ_k)` (`z=t^4`) are nonzero and alternate in sign for every `n=1..16` (exact `Fraction`s in `checks.log`). If an `(n−1)`-coupling exponential `q_λ∝exp(Σ_{k=1}^{n−1}λ_kχ_k)` matches the leading moments `m_1..m_{n−1}`, its predicted leading `m_n` coefficient is `c_n−λ_n^{lead}`; hence exact/predicted ratios are `8/27` (`N=1`), `−1/30` (`N=2`), **`36/43375` (`N=3`, new)**, `−2/215855` (`N=4`), … down to `81/865145515642635748479598199398865839990258` (`N=15`). For general `N`: at fixed sufficiently small `β>0`, `q_β(x)=Σ m_n χ_n(x)` is entire in `x` of order `≤1/4` (the boundary loop has 8 links; each link forces `n≤Σ_{f∋ℓ} 2j_f`, each face touches at most 2 boundary links; hence total face label `M≥4n` and convexity/Stirling gives `∏(2j_f)! ≥ exp(4n log(n/5)−O(n))`, so `|m_n|≤C^n(n!)^{-4}`), whereas `exp(P_N(x))/Z` with `deg P_N=N≥1` is entire of order `N≥1`. No finite `N` matches the exact marginal. This does **not** obstruct terminal landing (in solvable 2D the exact blocked marginal has the same order-1/4 decay and still lands); it kills only fixed-`N` exponential ansatz classes.

2. **Exact `m_4/t^16` and `β^10` two-plaquette coefficient (`PROVED` exact).** `[t^16]m_4(t)=c_4=1/41472000` (spin-2 planar block `5 r_2^4`, `r_2=I_5/I_1~t^4/120`). With it `λ_4^{lead}=−43339/1492992000`, predicted `N=3` `m_4` coefficient `c_4−λ_4^{lead}=347/11943936=43375/1492992000` versus exact `1/41472000` (exact/pred `36/43375`, pred/exact `43375/36=1204.861…`); verified by direct truncated exponential-family expansion. **Flag §4.6 of report resolved:** `r_1=I_2/I_1=β/4−β^3/96+…` (not `β/2`), so `6r_1^{10}=3β^{10}/524288+…` is correct; the bent-pair connected difference `E_fine[χ_{1/2}(W_{∂P_1+∂P_2})]−½a_1²=6r_1^{10}+O(β^{12})=3β^{10}/524288+O(β^{12})`. Ordinary adjacent/diagonal `χ_{1/2}χ_{1/2}` covariance remains zero through `t^{12}` (first connected term `≥cost 14`, `OPEN`).

3. **All-`b` block-factor trade-off settled (`PROVED` algebra/formal series).** For every `b≥2`, `a_2^{exact}/a_2^{Wilson}=(2/3)^{b²−1}(1+O(β²))`, worsening superexponentially in `b²` (`b=2: 8/27=0.2963`, `b=3: 256/6561=0.03902`, `b=4: 0.002284`, `b=8: 8.06×10^{-12}`). Exact multi-step pushforward depends only on total scale `S=b^m`, so factorization offers no terminal-box advantage; if single-Wilson matching is attempted per step, cumulative mismatch exponent is `m(b²−1)=((b²−1)/ln b)\ln S` with `f(b)=(b²−1)/ln b` strictly increasing for `b≥2` (`f(2)=4.3281 < f(3)=7.2819 < f(4)=10.8202 < …`), and exact 2D/one-loop UV cost also grows with `b²`. **No `b≥3` helps; `b=2` is optimal.**

4. **report vs earlier working reports reconciled (`PROVED` exact arithmetic).** Feeding report's old amplitude sums (`area 12: 235/1536`, `area 14: 1651/1152`, `area 16: 137023/36864`, plus its two old higher-spin terms) into exact Bessel composition reproduces all its printed `β^{12}=−164737/849346560`, `β^{14}=1542923/11890851840`, `β^{16}=−10111943129/24965081255116800`; corrected earlier working reports amplitude sums (`77/512`, `89/64`, `15007/4096`, mixed `10/81`, `3/256`) give `β^{12}=−165277/849346560`, `β^{14}=1515833/11890851840`, full `β^{16}=−3427667/11415217766400` (all-half-only `−4103867/11415217766400`). report's evaluator bug (`∫χ^4=86/27`) propagated exact wrong values; earlier working reports/earlier working reports provide independent exact re-evaluations. β16 mixed-spin amplitudes are MC-verified in report; independent Gram re-eval remains `OPEN` per report, so `β^{16}` full is conditional on those two amplitudes.

5. **External survey integration (report).** report finds no external proof/bound closing `E/H1/H2/P` or any 4D Wilson weak-coupling input; all external status remains `OPEN` (Clay unsolved; an external public claim Oct package `yang-mills-group/YM@319ecd5` existence only, no unique limit/gap; Alpöge-Sussman cite-only, no licence, no gap; Shoal issues #8/#11 verification only; Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Misumi R2×T2, rStation strong-coupling/purity claims are lower-dimensional/fixed-spacing and not transferable 4D inputs). Nothing from outside modifies Opening 9. Credits: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` cite only; report report `the working archive`.

---

## 1. Conventions and reconciled exact series

Integer label `n=2j≥0`, character `χ_n(cosθ)=U_n(cosθ)=sin((n+1)θ)/sinθ`, `χ_0=1`, `χ_1=2cosθ`; fusion `χ_aχ_b=Σ_{c=|a−b|,step 2}^{a+b}χ_c`. Fine single-plaquette normalized weight `p_β(U)=Σ_{n≥0} t_n(β)χ_n(U)`, `t_n=(n+1)I_{n+1}(β)/I_1(β)`, `t:=t_1=2I_2/I_1=β/2−β^3/48+β^5/768−…`, `t_2=3I_3/I_1=β²/8+…`, `t_3=4I_4/I_1=β³/48+…`. Exact one-step coarse marginal `m_n(t)=E_{A'_β}[χ_n]` (`χ_n` label `n`; `n=1` fundamental).

Exact connected support expansion (report eq. (1.1), report/307/339):
`E[χ_1]=Σ_{area A} I_A t^A + mixed-spin cost-16 terms`, with corrected amplitude sums
`I_4=1/8`, `I_8=1/8`, `I_10=21/32` (96 supports: `80×1/128+16×1/512`), `I_12=77/512` (308×`1/2048`), `I_14=89/64` (`800×1/8192+2600×1/2048+24×1/1024`), `I_16=15007/4096` (`7160×1/32768+3136×1/8192+6272×1/2048`). Exact Fraction composition (`checks.py` §1) gives:

| power | corrected coefficient |
|---:|---|
| β⁴ | `1/128` |
| β⁶ | `−1/768` |
| β⁸ | `1/1536` |
| β¹⁰ | `509/1105920` |
| β¹² | `−165277/849346560` |
| β¹⁴ | `1515833/11890851840` |
| β¹⁶ | `−3427667/11415217766400` (with report mixed `10/81`, `3/256`; all-half-only `−4103867/11415217766400`) |

report's old amplitudes reproduce its printed β-series exactly (`checks.py` PASS), including its wrong `β¹²`, `β¹⁴`, `β¹⁶`; differences are `−1/1572864` at β¹² etc. report's errors (area-10 count 36 vs 96, `t¹⁰: 3/16→21/32`, `β¹⁰: 11/4423680→509/1105920`, `β¹²: −3277/849346560→−165277/849346560`) and report's wrong β¹²/β¹⁴ are reconciled in §4.

---

## 2. All-`N` closure impossibility

### 2.1 Leading log-character coefficients (`PROVED` exact finite algebra)

At leading order in `t`, `q_exact=1+Σ_{n≥1} c_n t^{4n}χ_n+O(t^{4n+2})` with `c_n=(n+1)/((n+1)!)^4=1/((n+1)^3(n!)^4)` from the planar `2×2` disk (all four faces label `n`; see §3). Put `z=t^4`, `q_lead=1+Σ c_n z^n χ_n`. Define `λ_n^{lead}=[z^n χ_n]\log q_lead`; computed exactly by series inversion/derivative in the character ring (`checks.py` §2). Values (`n=1..8`; full `1..16` in `checks.log`):

| n | c_n | λ_n^{lead} | sign | (n−1)-coupling exact/pred |
|---:|---|---|---|---:|
| 1 | `1/8` | `1/8` | + | - |
| 2 | `1/432` | `−19/3456` | − | `8/27` (N=1) |
| 3 | `1/82944` | `31/82944` | + | `−1/30` (N=2) |
| 4 | `1/41472000` | `−43339/1492992000` | − | `36/43375` (N=3) |
| 5 | `1/44789760000` | `215857/89579520000` | + | `−2/215855` (N=4) |
| 6 | `1/92177326080000` | `−1106586611/5309413982208000` | − | `288/5532933343` (N=5) |
| 7 | `1/330363536670720000` | `11026439129/594654366007296000` | + | `−9/55132195636` (N=6) |
| 8 | `1/1926680145863639040000` | `−1448508891547/860125065117696000000` | − | `25/81116497926657` (N=7) |

Signs alternate `λ_n^{lead}=(−1)^{n+1}|·|` and are nonzero for all `n=1..16` (`checks.py` asserts exact). Proof of the exact/pred ratio formula: `q_exact=exp(Σ_k λ_k(t)χ_k)`; the coefficient of `χ_n` in `q_exact` at `t^{4n}` is `c_n=λ_n^{lead}+[χ_n](products of lower leading λ_k)`. An `(n−1)`-coupling exponential has `λ_n=0` and at leading `t^{4k}` has the same `λ_k^{lead}` for `k<n` (matching `m_1..m_{n−1}` fixes those leading coefficients because `∫χ_k²=1`), so its predicted `χ_n` coefficient is `c_n−λ_n^{lead}`. Linear response of `m_n` to higher-order adjustments of `λ_1..λ_{n−1}` vanishes at leading order by `∫χ_nχ_k=0` (`k≠n`). Direct expansion for `N=3` (`checks.py`) reproduces `a_1=c_1`, `a_2=λ_2^{lead}`, `a_3=λ_3^{lead}` and predicted `χ_4 z^4` coefficient `347/11943936`.

### 2.2 General-`N` theorem (`PROVED-CONDITIONAL` on standard small-β connected-animal convergence)

**Theorem (all-`N` exponential-closure obstruction).** For all sufficiently small `β>0`, no finite `N≥0` and real `λ_1,…,λ_N` satisfy `q_β(x)=Z^{-1}exp(Σ_{k=1}^N λ_kχ_k(x))` on `[-1,1]` for the exact one-step blocked single-plaquette marginal `q_β`.

**Proof sketch.**
1. *Exact marginal is entire of order `≤1/4` in `x`.* In the connected strong-coupling expansion (absolutely convergent for small `|β|`; standard exponential lattice-animal bound in the degree-≤20 plaquette-adjacency graph), a connected support `S` with boundary the 8-link coarse loop has faces labelled `n_f≥1`. At a boundary link `ℓ`, mod-2 boundary condition gives an odd number `s_ℓ≤5` of adjacent support faces (6 plaquettes per link; odd count), and Schur orthogonality on the link variable gives `n≤Σ_{f∋ℓ}n_f`. Summing over the 8 boundary links counts each face at most twice (`k_f≤2`, as any plaquette shares at most 2 links with the `2×2` boundary loop): `8n≤Σ_ℓΣ_{f∋ℓ}n_f=Σ_f k_f n_f≤2M`, `M:=Σ_f n_f`, so `M≥4n`. For each link, convexity of `m↦m\log m` gives `∏_{f∋ℓ}n_f! ≥ exp(−O(M_ℓ))exp(n\log(n/s_ℓ))≥exp(−O(M_ℓ))exp(n\log(n/5))`; multiplying over 8 links and taking the `½` power (`k_f≤2`) gives `∏_f n_f! ≥ exp(4n\log(n/5)−O(M))`. Since `I_{n+1}(β)≤(β/2)^{n+1}/(n+1)!e^{β²/4}`, the face activity obeys `t_n≤C_β(β/2)^n/n!`; with `|A_S|≤(n+1)∏(n_f+1)` and exponential support count, summing over `M≥4n` gives `|m_n(β)|≤C^n(n!)^{-4}` for small `β` (absorbing `5^{-4n},e^{O(n)}` into `C^n`).
2. *Taylor coefficients and order.* `U_n(x)` has coefficients bounded by `4^n`, so `q_β(x)=Σ a_jx^j` has `|a_j|≤Σ_{n≥j}|m_n|4^n≤C^j(j!)^{-4}` (tail dominated because `|m_{n+1}/m_n|=O(n^{-4})`). Thus `limsup j\log j/\log(1/|a_j|)≤1/4`: `q_β` is entire of order `≤1/4` (indeed non-polynomial, since `m_n≠0` for all `n` by the planar term `c_n t^{4n}`).
3. *Contradiction.* `exp(P_N(x))/Z` with `deg P_N=N≥1` is entire of order `N≥1`; with `N=0` it is constant, but `m_1(t)≠0`. Hence no finite `N`. ∎

The only external ingredient is the standard exponential growth bound for connected plaquette animals in `Z^4` (polynomial-growth graph); the quantitative radius of `β` is not optimized. Finite exact kills `N=1..15` do not rely on this theorem. Note: this is an entire-order/moment-growth obstruction, not a finite Hankel-rank no-go (positive densities have full-rank Hankel matrices).

---

## 3. Exact `m_4/t^16`, `β^10` two-plaquette term, and bridge

- **Planar leading coefficients (`PROVED`).** For boundary label `n` on the flat `2×2` block, independent face holonomies and Schur orthogonality force all four faces to label `n`; amplitude `(n+1)^{1−4}=(n+1)^{-3}`; with `t_{n/2}~t^n/n!`: `m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=(n+1)/((n+1)!)^4`. In particular `m_2=1/432 t^8+…`, `m_3=1/82944 t^{12}+…` (matches earlier working reports), and **`m_4=1/41472000 t^{16}+…`** (`5r_2^4`, `r_2=I_5/I_1=t^4/120+…`; `checks.py` asserts `c_1..c_6`). This feeds `λ_4^{lead}` and the new `N=3` kill.
- **`β^{10}` connected bent-pair term (`PROVED`; report flag #6 resolved).** `r_1=I_2/I_1=β/4−β^3/96+β^5/1536+…`, so `6r_1^{10}=6β^{10}/4^{10}+O(β^{12})=3β^{10}/524288+O(β^{12})`. Exact: `2r_1^8+6r_1^{10}=β^8/32768−7β^{10}/1572864+O(β^{12})`; `½a_1²=2r_1^8+64r_1^{12}+…` has no `r_1^{10}` term; hence `E_fine[χ_{1/2}(W_B)]−½a_1²=6r_1^{10}+O(β^{12})=3β^{10}/524288+O(β^{12})`. The report “factor 1024” concern came from misusing `r_1~β/2`; report's coefficient is correct.
- **Bridge / transferable lemma.** *(i)* Exponential-family non-closure is equivalent to non-polynomiality of `log q`; finite leading log-character obstructions `λ_n^{lead}` are computable exactly from planar disk coefficients `c_n` alone. *(ii)* The same order-1/4 argument applies to the exact 2D blocked marginal (`r_n→r_n^4`, coefficients `(n+1)r_n^4`), where terminal landing holds and the blocked law is single-plaquette: **finite-`N` exponential non-closure does not obstruct terminal landing or mass-gap route**, it only rules out finite-dimensional exponential ansatz classes. *(iii)* Downstream consumers: Opening 3/5 class taxonomy (`C_W`, `C_W2`, `C_W3` killed at `t^8,t^{12},t^{16}` with tracked ratios; fixed-`N` closure impossible for all `N`); R4 adaptive certified truncation (cutoff must grow with `β`; exact log-density has nonzero coefficients in every character channel); any coarse-action class must be genuinely infinite-dimensional/non-exponential.

---

## 4. All-`b` block-factor trade-off and report reconciliation

**General-`b` (`PROVED` formal germs; planar exact).** Planar `b×b` integral `d^{1−b²}`, bumped cube `1/16` planar with `4b²` placements: `a_1(β;b)=2r_1^{b²}+8b²r_1^{b²+4}+…`, `a_2(β;b)=3r_2^{b²}+…`. Matching `2r_1(β_eff)=a_1` gives `a_2^{exact}/a_2^{Wilson}=(2/3)^{b²−1}(1+O(β²))` (report; exact derivation in report). Table (`checks.py` §4):

| b | M=b² | exact/Wilson `(2/3)^{M−1}` | float | `f(b)=(M−1)/ln b` | `f(b)/f(2)` |
|---:|---:|---|---:|---:|---:|
| 2 | 4 | `8/27` | `2.963e−1` | 4.3281 | 1.000 |
| 3 | 9 | `256/6561` | `3.902e−2` | 7.2819 | 1.682 |
| 4 | 16 | `32768/14348907` | `2.284e−3` | 10.8202 | 2.500 |
| 8 | 64 | `(2/3)^{63}` | `8.06e−12` | 30.2966 | 7.000 |

`f'(b)=[2b²\ln b−b²+1]/[b(\ln b)²]>0` for `b≥2`, so `f` is strictly increasing; `b=2` minimizes cumulative exponent `m(b²−1)=f(b)\ln S` at fixed total scale `S=b^m`. Exact multi-step pushforward (earlier working reports) is zero-defect and depends only on `S`, so factorization gives no terminal-box gain; larger `b` also raises 2D/one-loop UV cost (~`b²`) and positivity rank. **Verdict: `b=2` optimal; no `b≥3` helps at fixed terminal box.**

**Reconciliation ledger (all exact Fraction checks in `checks.log`).** report old amplitudes → its printed β¹²/β¹⁴/β¹⁶ exactly (bug source `∫χ^4=86/27`; 52/433 mismatching orbits per report/339); corrected values from earlier working reports/026/028/045/307/339 match; report first-closure count 36→96 and β¹⁰/β¹² errors corrected; report `t^8/288` pair covariance retracted (zero through t¹²); report gap notation erratum `h_c=b h_f`, `E_c=E_f` (from report/028) noted but not re-audited here. β¹⁶ full depends on report mixed amplitudes (report MC support; report independent Gram re-eval `OPEN`).

---

## 5. Claims ledger, files, reproducibility

| Item | Label | Evidence |
|---|---|---|
| Corrected E[χ1] β⁴..β¹⁴; β¹⁶ conditional on mixed amplitudes | `PROVED` exact series / `PROVED-CONDITIONAL` β¹⁶ full | §1, `checks.py` §1, `checks.log` |
| report old values reproduced from its old amplitudes; corrections | `PROVED` exact arithmetic | `checks.py` §1; §4 |
| `λ_n^{lead}` nonzero/alternating `n=1..16`; kills `N=1..15` with ratios (incl. `N=3` `36/43375`) | `PROVED` exact finite algebra | §2.1, `checks.py` §2 |
| General-`N` no finite exponential closure (small β) | `PROVED-CONDITIONAL` (standard animal convergence) | §2.2 |
| `m_4` leading `t^16` coeff `1/41472000`; `N=3` pred `43375/36×` | `PROVED` | §3, `checks.py` §2-3 |
| `β^10` bent-pair connected coefficient `3/524288`; report flag resolved | `PROVED` | §3, `checks.py` §3 |
| All-`b` ratio `(2/3)^{b²−1}`, `f(b)` monotone, no `b≥3` help | `PROVED` algebra/formal germs | §4, `checks.py` §4 |
| Adjacent/diagonal `χχ` covariance first at cost `≥14` | `OPEN` | §3 |
| Actual 4D SU(2) Wilson `E/H1/H2/P`, mass gap | `OPEN` | not touched; report external survey confirms no external input |

Reproduce: `cd [redacted]/yang-mills/the working archive && python3 checks.py > checks.log` (ends `ALL CHECKS PASSED`, 49 PASS / 0 FAIL). Public submission: `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/R3_ALL_N_CLOSURE_W37.md` (integrator owns review/commit/push; no direct `the public repository` edit).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
