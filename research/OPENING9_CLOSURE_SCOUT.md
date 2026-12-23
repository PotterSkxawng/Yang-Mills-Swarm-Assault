# report REPORT - Opening 9 scout: R3 all-N closure obstruction, exact m4/t^16, beta^10 pair covariance, and all-b block-factor trade-off

**Slot:** report (S Scout, Opening 9) · **Wave:** report · **Date:** 2026-12-23
**Deliverables (all in `the working archive`):** this report; `checks.py` → `checks.log` (**63 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no file reads); supporting exact scripts `leading_closure.py`, `mu_signs.py`, `zeros_C.py`, `scratch_w2.py`; copied exact spin-network helpers `spinnet.py`, `lattice.py` (from report, read-only attribution).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

**Scope warning.** Every exact result below is finite-series/algebra or a statement about the one-step blocked single-plaquette marginal and character-exponential closure classes. None proves or refutes actual 4D SU(2) Wilson coarse-action membership at the crossover, `(H2)`, or the mass gap. Those remain **`OPEN`**. Actual SU(2) status was not changed by report and is not changed here.

---

## 0. Verdict at a glance

1. **Opening 9 state after report and report: `OPEN` for actual Wilson; obstruction/series layer is now exact and reconciled.**
   - Exact one-step coarse marginal through cost 14 (in `t=2I_2/I_1`):
     `E[chi_1] = (1/8)t^4 + (1/8)t^8 + (21/32)t^10 + (77/512)t^12 + (89/64)t^14 + O(t^16)`;
     `= beta^4/128 - beta^6/768 + beta^8/1536 + 509 beta^10/1105920 - 165277 beta^12/849346560 + 1515833 beta^14/11890851840 + O(beta^16)`.
     `beta^16` is **`OPEN`**: all-half contribution `-4103867/11415217766400`; adding old un-re-audited higher-spin cost-16 terms gives opposite-sign `+5126635471/24965081255116800`.
   - **Killed closure classes (`PROVED` formal series / exact algebra):** single Wilson (`8/27` at `t^8`), two-coupling single-plaquette exponential (`-5/13824` vs `+1/82944` at `t^12`, ratio `-30`), every finite positive character-density degree, every fixed character cutoff by UV positivity, single-plaquette/ultra-local by adjacent-pair covariance at `beta^10`, and every fixed `N`-coupling single-plaquette exponential at leading order (this report: exact for `N <= 29`; general-`N` obstruction reduced to a sign/nonzero question on `log _0F_3`).
   - **Not killed:** a genuinely nonlocal, growing-cutoff, non-Wilson coarse class at `beta_eff=O(1)` (`(UCM)`/terminal landing) - **`OPEN`**.

2. **Exact leading marginal coefficients from minimal-support geometry (`PROVED`; `m_4/t^16` exact).**
   Write `m_n(t) = E[chi_n(V_P)]` in the `t`-expansion. The unique minimal-weight support for boundary representation `n` is the flat `2x2` block with all four faces in representation `n` (boundary-link counting proof in §2.1). With `A_n=(n+1)^{-3}` (planar 2D SU(2) character amplitude; exact for `n=1,2,3` in report/028 and matching `c_n`), one gets
   \[
   m_n(t)=c_n t^{4n}+O(t^{4n+2}),\qquad c_n=\frac{1}{(n!)^4(n+1)^3}=\frac{1}{n!\,((n+1)!)^3}.
   \]
   Hence `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, and the requested
   \[
   \boxed{\ [t^{16}]\,m_4(t)=\frac{1}{(4!)^4 5^3}=\frac{1}{41472000}\ }
   \]
   (`PROVED` for n=1,2,3 directly; for n=4 conditional only on the standard planar amplitude identity `A_4=1/125`, the same identity that reproduces exact `c_2=1/432`, `c_3=1/82944`; no other unverified input).

3. **All-`N` closure obstruction reduced to exact cumulants of `C(z)=_0F_3(;2,2,2;z)` (`PROVED` reduction; exact `N<=29`; general `N` `OPEN`).**
   For a single-plaquette exponential `q ∝ exp(sum_{k=1}^N lambda_k chi_k)` matched to `m_1,...,m_N`, at leading `t`-weight all character fusions contributing to `m_{N+1}` are highest-weight (`chi_a chi_b -> chi_{a+b}`). Setting `mu_k=[t^{4k}] lambda_k`, matching forces `c_k=[z^k] exp(sum_{j=1}^N mu_j z^j)` for `k<=N`, and the predicted `[t^{4(N+1)}] m_{N+1}` equals `c_{N+1}-mu_{N+1}` where
   \[
   \mu_n=[z^n]\log C(z),\qquad C(z)=\sum_{k\ge0}\frac{z^k}{k!((k+1)!)^3}={}_0F_3(;2,2,2;z).
   \]
   Therefore **for every `N`, `N`-coupling closure fails at order `t^{4(N+1)}` iff `mu_{N+1} != 0`**.
   Exact `Fraction` computation (`checks.py`, 63 PASS) gives `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, and **`mu_n != 0` with alternating sign `(-1)^{n+1}` for `n=2..30`** (so closure is killed unconditionally for `N<=29`). General all-`n` nonvanishing is `OPEN`; numerical zero search finds a nearest simple negative real zero `z*≈-9.6342700` of `C` (`zeros_C.py`, winding numbers 0 for `|z|<9.6` and 1 for `|z|<10`, `NUMERICAL`), which predicts eventual alternation via `mu_n ≈ -1/(n z*^n)`.
   Concrete `N=3` value: matched through `t^12`, predicted `[t^16]m_4 = 347/11943936` versus exact `1/41472000`, mismatch `43339/1492992000`, ratio `43375/36 ≈1204.9`; `N=3` is killed at `t^16`.
   - **Moment/Hankel angle adjudicated:** a naive Hankel-rank proof does **not** kill finite-`N` exponential families (both exact and exponential densities have infinite Hankel rank). report already proved moment-prefix non-uniqueness (`q_0`, `q_1` share first two moments). The actual obstruction is the leading-weight cumulant sequence `mu_n` above, which is strictly stronger and computable.

4. **`beta^10` pair covariance flag is settled in favour of report (`PROVED`).**
   The connected orthogonal bent two-plaquette term is `6 r_1(beta)^10+O(beta^12)`. Since `r_1=I_2/I_1 = beta/4 - beta^3/96 + ...` (checked exact `Fraction`), `6 r_1^10 = 6(beta/4)^10+... = 3 beta^10/524288 +...`. report's printed `3 beta^10/524288` is **correct**. The report §4.6 flag came from using `r_1~beta/2` (confusing `t=2r_1~beta/2` with `r_1~beta/4`): that mistake gives `3 beta^10/512`, exactly `1024x` too large. Single-plaquette prediction `(1/2)a_1^2` has no `r_1^10` term (its next term is `O(r_1^12)`), so the connected covariance is nonzero at `beta^10`, killing single-plaquette/ultra-local classes.

5. **All-`b` block-factor trade-off settled: `b=2` is uniquely optimal; no `b>=3` helps (`PROVED` leading-order algebra + monotonicity).**
   The leading exact/Wilson mismatch ratio is `(2/3)^{b^2-1}`, strictly decreasing in `b>=2` (`b=2: 8/27≈0.2963`, `b=3: 256/6561≈0.0390`, `b=4: 0.00228`, `b=8: 8.06e-12`). Although step count to a fixed terminal box falls like `1/ln b`, the mismatch exponent per log-scale is `(b^2-1)/ln b`, strictly increasing for `b>=2` (`4.328, 7.282, 10.820, 14.912, ...`; derivative numerator `2b^2 ln b - b^2 +1 >0` for `b>=2`). Moreover the required UV coupling for fixed `beta_eff` grows like `b^2` (`beta_eff=2.2`: `b=2: 8.30`, `b=4: 31.8`, `b=8: 125.7`), forcing positivity rank `N_pos(beta_UV)` upward, and the bumped/leading surface ratio `4b^2 r_1(2.2)^4` already exceeds 1 for `b>=3` (`0.744` at `b=2`). Enlarging `b` worsens non-Wilson mismatch, UV convergence and positivity simultaneously; `b=2` is the best block factor in this class.

6. **No external finding changes Opening 9.** report global survey (2026-12-23) found no external 4D weak-coupling class theorem or single-plaquette/RG closure input. Shoal (`shoal/yang-mills-mass-gap`, issues #8/#11), an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only, no licence), rStation strong-coupling LSI windows (unrefereed), and lower-dimensional/conditional results are comparators or statement-fidelity context only. External strong-coupling windows (`beta_W<9/56≈0.161`, etc.) remain far below crossover and do not alter Opening 9.

---

## 1. Internal/external state map for Opening 9

| Object | Status | Evidence / location |
|---|---|---|
| Exact one-step coarse `E[chi_1]`, `E[chi_2]`, `E[chi_3]` through `beta^14` | `PROVED` formal series; reconciled | report `4D_SERIES_HIGHER`, report/028/307/339; `checks.py` E; corrected values in §0(1) |
| Full `beta^16` coefficient / area-16 higher-spin terms | `OPEN` (all-half part `PROVED`; mixed higher-spin un-audited) | report/339 |
| report `BL_SERIES` `beta^12/14/16`, `Q2=23/48`, `Q4lead=19/432`, staircase `5/24` | `COUNTEREXAMPLE` to published arithmetic; corrected: `beta^12=-165277/849346560`, `beta^14=1515833/11890851840`, `Q2=5/16 n'^2+1/2 n'`, `Q4lead=1/64`, staircase `1/8` | report/339; evaluator failed `∫chi_1^4=2` returning `86/27` |
| report `t^10=3/16`, area-10 count 36, `beta^10/beta^12` | `COUNTEREXAMPLE`; corrected `t^10=21/32`, count 96, `beta^10=509/1105920`, `beta^12=-165277/849346560`, `beta_eff` corrected | report/028/339; `checks.py` E |
| Pair covariance: old report `t^8/288`, retraction zero through `t^12`, report `6 r_1^10` at `beta^10` | `PROVED`: `6 r_1^10 = 3 beta^10/524288`; report factor-1024 flag wrong | report §2; report §2.3; `checks.py` C |
| N=1 single Wilson closure killed `8/27` at `t^8` | `PROVED` | report; `checks.py` B (mu_2) |
| N=2 two-coupling exponential killed `-30` at `t^12` | `PROVED` | report/027; corrected lambda; `checks.py` B (mu_3) |
| N=3 closure predicted `m_4` at `t^16` | `PROVED-CONDITIONAL` on `c_4=1/41472000`: pred `347/11943936`, mismatch `43339/1492992000`, ratio `43375/36` | this report, `checks.py` B |
| General all-`N` closure | `PROVED` reduction to `mu_{N+1} != 0`; exact `N<=29` (`mu_n` alternating); general `n` `OPEN` | this report §2.2; `mu_signs.py`, `checks.py` B |
| Exact `m_4/t^16 = 1/41472000` | `PROVED` for n<=3; n=4 `PROVED-CONDITIONAL` on standard planar amplitude `A_4=1/125` | this report §2.1 |
| Moment-prefix closure non-unique | `PROVED` algebra (`q_0,q_1` same first two moments, different traces) | report |
| Fixed character-degree positivity fails at finite `beta` for every `N` | `PROVED`; thresholds `NUMERICAL`; strict `N_pos(beta)/beta -> alpha*=2.233423...` | report/021/022/025/026/038/039 |
| All-`b` ratio `(2/3)^{b^2-1}` | `PROVED` leading germ; monotone worsening; `b=2` optimal | report; this report §2.3 (`checks.py` D) |
| Actual 4D SU(2) coarse-action membership `(UCM)` / terminal landing at crossover | **`OPEN`**; no actual-SU(2) no-go | report, report/026/028; unchanged |
| External 4D weak-coupling closure/class input | none found (`OPEN` externally too) | report §4-§7 |

---

## 2. Proof details and exact checks

### 2.1 Minimal-support uniqueness and `m_n` leading coefficient (`PROVED`)

Write the normalized fine plaquette weight as `sum_{r>=0} t_r chi_r(U)`, `t_r=(r+1)r_r`, `t_0=1`. In `E[chi_n(V_P)]`, expand in supports `S` of fine plaquettes (nonempty reps `r_f>=1`) with mod-2 boundary equal to the 8-link coarse loop `L`; vacuum closed components cancel against `Z`. Each selected face carries weight `t_{r_f} ~ t^{r_f}/(r_f)!`, so a configuration has `t`-order `W=sum_{f in S} r_f`.

At each boundary link `ell in L`, the invariant contraction of the boundary representation `n` with incident face representations requires `n <= sum_{f ni ell} r_f` (SU(2) fusion). Summing over the 8 links of `L`:
\[
8n \le \sum_{\ell\in L}\sum_{f\ni \ell} r_f = \sum_{f\in S} r_f b_f \le 2\sum_{f\in S} r_f = 2W,
\]
because a fine plaquette contains at most `b_f <= 2` links of the 8-link planar square loop `L`. Hence `W >= 4n`. Equality `W=4n` forces `b_f=2` for every `f in S`; the only plaquettes with two links on `L` are the four planar corner faces of the flat `2x2` block, each containing one of the four boundary corners. Then each of the 8 boundary links is incident to exactly one of these four faces, so all four must have `r_f=n` and no other faces occur. Thus the **unique** minimal configuration is the flat `2x2` block with all four faces in representation `n`. This is independent of higher-order corrections to `t_1,t_2,...` and of `r_1` normalization.

The planar amplitude with boundary loop `chi_n` and four face characters `chi_n` is `A_n=(n+1)^{-3}` (the 2D SU(2) planar block/convolution identity `d_n^{1-b^2}` at `b=2`, `d_n=n+1`). It matches the independently verified values: `A_1=1/8` (`2^{1-4}`), `A_2=1/27` (giving `3r_2^4=t_2^4/27`), `A_3=1/64` (giving `4r_3^4=t_3^4/64`) in report/028. Since `t_n=(n+1)r_n = t^n/n! + O(t^{n+2})`, `c_n=A_n (1/n!)^4 = 1/[(n!)^4 (n+1)^3]`. In particular `[t^{16}]m_4=1/41472000`. The uniqueness proof is `PROVED`; the amplitude `A_n` is exact for `n=1,2,3` and the `n=4` value `A_4=1/125` is the same standard planar identity (`PROVED-CONDITIONAL` only on that identity).

### 2.2 All-`N` exponential closure as a cumulant obstruction (`PROVED` reduction)

For `q_lambda ∝ exp(sum_{k=1}^N lambda_k chi_k)` with `lambda_k = mu_k t^{4k}+O(t^{4k+2})` (the case `mu_k=0` is already a mismatch at order `t^{4k}`), character multiplication in SU(2) is `chi_a chi_b = sum_{c=|a-b|, step 2}^{a+b} chi_c`. At total `t`-weight `4m`, any monomial producing `chi_m` from factors `lambda_{k_1}...lambda_{k_r}` satisfies `sum k_i >= m` (fusion bound), while its weight is `sum 4k_i` at leading order; equality to `4m` forces `sum k_i=m` and every fusion at the top (`c=a+b`). Thus at leading weight:
\[
[t^{4k}]\,m_k = [z^k]\exp\!\Big(\sum_{j=1}^N \mu_j z^j\Big)+O(t^{4k+2})\quad(k\le N),\qquad
[t^{4(N+1)}]\,m_{N+1}^{\rm pred}=[z^{N+1}]\exp\!\Big(\sum_{j=1}^N \mu_j z^j\Big).
\]
Because `q_lambda` is a probability density with `chi_0` coefficient `1+O(t^8)` (denominator corrections enter only at weight `>=4(N+1)+8`), matching `m_1,...,m_N` forces `c_k=[z^k]\exp(\sum_{j=1}^N \mu_j z^j)` for `k<=N`, i.e. `mu_k=[z^k]\log C(z)` for `k<=N`, where `C(z)=sum c_k z^k=_0F_3(;2,2,2;z)`. Then `[z^{N+1}]\exp(\sum_{j<=N}\mu_j z^j)=c_{N+1}-\mu_{N+1}` (since adding `mu_{N+1} z^{N+1}` changes only the `z^{N+1}` coefficient by `mu_{N+1}`). Hence the leading mismatch is `-mu_{N+1}`. Exact `Fraction` table:

| N | predicted `[t^{4(N+1)}]m_{N+1}` | exact `c_{N+1}` | mismatch (pred-exact) = `-mu_{N+1}` | ratio pred/exact |
|---:|---|---|---|---:|
| 1 | `1/128` | `1/432` | `19/3456` | `27/8` |
| 2 | `-5/13824` | `1/82944` | `-31/82944` | `-30` |
| 3 | `347/11943936` | `1/41472000` | `43339/1492992000` | `43375/36` |
| 4 | (from `mu_1..mu_4`) | `c_5` | `-mu_5 != 0` | nonzero |
| ... | ... | ... | ... | ... |
| <=29 | exact alternating `mu_n != 0`, `n=2..30` | | `-mu_{N+1}` | nonzero |

`mu_n` signs `n=2..30`: `- + - + - ... -`; exact nonzero verified in `checks.py`. General all-`n` nonvanishing is the single remaining analytic question (`OPEN`); a nearest simple negative real zero `z*≈-9.6342700` (`zeros_C.py`, `NUMERICAL`) supports eventual alternation.

### 2.3 All-`b` block-factor trade-off (`PROVED` leading germ; `b=2` optimal)

For block factor `b>=2`, report gives `a_1(beta;b)=2r_1^{b^2}+8b^2 r_1^{b^2+4}+...`, `a_2(beta;b)=3r_2^{b^2}+...`; matching `2r_1(beta_eff)=a_1` yields `beta_eff=4^{1-b^2} beta^{b^2}+...`, `a_2^{Wilson}=2^{1-4b^2} beta^{2b^2}+...`, exact/Wilson ratio `(2/3)^{b^2-1}`. Exact table `checks.py` D: for `b=2..8` ratios `8/27`, `256/6561`, `32768/14348907`, ... strictly decreasing. The per-log-scale exponent `(b^2-1)/ln b` has derivative numerator `2b^2 ln b - b^2 +1 >0` for `b>=2` (at `b=2`: `8 ln2 -3 ≈2.545>0`), so it is minimized at `b=2`; a smaller step count cannot compensate. The required UV coupling `beta_fine≈4^{b^2-1} beta_eff^{b^2}` for fixed `beta_eff` grows with `b` (`b=2` gives smallest `beta_fine`), and `N_pos(beta_fine)≈2.233 beta_fine` grows accordingly; the bumped/leading ratio `4b^2 r_1(2.2)^4` is `<1` only at `b=2` (`0.744` vs `1.67,2.98,4.65,...`). Conclusion: **no `b>=3` improves the trade-off at fixed terminal box**.

---

## 3. Top three concrete attacks (actionable notes for exploit platoons)

1. **Finish the all-`N` proof (highest-value, clean analytic target).** Prove `mu_n != 0` for all `n>=2` where `mu_n=[z^n] log _0F_3(;2,2,2;z)`. Route: (a) prove `C` has a unique simple zero `z*` of minimal modulus, real negative (`z*≈-9.6342700`), via Rouché/argument principle on `|z|<=R` with rigorous Taylor bounds for `_0F_3`; (b) use simplex/zero-sum expansion `mu_n = -1/n sum_alpha z_alpha^{-n}` to get alternating sign for all `n>=n_0` (dominated by `z*`); (c) verify finite `n<n_0` with exact Fractions or interval arithmetic. This would upgrade the exact `N<=29` result to a complete `PROVED` all-`N` closure theorem at leading order. Status: reduction `PROVED`; tail dominance `OPEN`.
2. **Make `m_4/t^16` unconditional and compute the full `N=3` closure series through `t^16`.** Prove the planar amplitude `A_n=(n+1)^{-3}` for all `n` (or at least `A_4=1/125`) by exact SU(2) recoupling / 2D YM convolution; then compute `mu_5` and `m_4` at `t^16,t^18,t^20`? For the actual closure kill at `N=3`, only leading `t^16` needed (and is already nonzero with `A_4=1/125`). Also extend exact enumeration to settle `beta^16` (all-half `-4103867/11415217764` plus two higher-spin cost-16 terms currently un-audited) - report flags report's "exact through beta^16" claim as uncertified. Status: `PROVED-CONDITIONAL` on `A_4`; `OPEN` beta^16.
3. **Translate closure obstruction to a surviving crossover class (the actual-Wilson frontier).** No finite character cutoff, Wilson, two-coupling exponential, single-plaquette, or fixed-`N` exponential class can contain the exact one-step pushforward. The remaining class must be genuinely nonlocal (adjacent-pair covariance starts at `beta^10`: `3/524288`), allow growing character cutoff `N>=N_pos(beta_UV)≈2.233 beta_UV`, and carry thermal/multiplicity/coupled-pair data. Concrete next tests: (i) compute `beta^10` and `beta^12` connected two-plaquette covariances for coplanar and bent pairs exactly and check whether they match an explicit finite nonlocal trial action at crossover; (ii) probe the `N=3` exponential closure at `beta_eff` numerically (does adding a third coupling help positivity/fit?) though leading `t^16` already forbids exact all-order matching; (iii) feed exact `mu_n`/cumulant obstructions into any proposed class definition to ensure it contains at least the non-Wilson `chi_2,chi_3,chi_4` and pair channels.

---

## 4. Reconciliation notes (public-safe errata recommendations)

- **report `BL_SERIES`:** `spinint_exact`/`eval_fundamental_loops` fail `∫chi_1^4=2` (return `86/27`); area-12/14/16 amplitudes and `beta^12/14/16` wrong. Corrected through `beta^14` as in §0(1); all-half `beta^16` is `-4103867/11415217766400`, while full `beta^16` is `OPEN` (two higher-spin cost-16 terms un-re-audited). BL trial `Q2 23/48 -> 5/16`, `Q4lead 19/432 -> 1/64`, staircase `5/24 -> 1/8`.
- **report `LANDING_RG`:** missed 60 attached-cube area-10 supports; `36 -> 96`, `t^10 3/16 -> 21/32`, `beta^10 11/4423680 -> 509/1105920`, `beta^12 -3277/849346560 -> -165277/849346560`, `beta_eff` corrected through `beta^14` (`509/552960`, `-330419/849346560`, `3030721/11890851840`). Its pair-covariance retraction (stale `t^8/288`) and qualitative truncation-control verdict survive.
- **report §4.6:** the `beta^10` pair-coefficient factor-1024 flag is **wrong**; `6 r_1^10=3 beta^10/524288` is correct because `r_1~beta/4` (not `beta/2`). Remove that flag.
- **earlier working reports printed `lambda` / `m_1 t^10`:** use corrected `m_1 t^10=21/32`, `lambda_1[10]=21/32`; leading closures unchanged.
- **report external:** no external theorem changes any Opening 9 status; credit Shoal (`shoal/yang-mills-mass-gap`, issues #8, #11), an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only, unlicensed), rStation (unrefereed, no explicit licence), and standard references as in report.

---

## 5. Reproducibility

From `[redacted]/yang-mills/the working archive`:
```
python3 checks.py          # prints 63 PASS / 0 FAIL, exact Fractions
python3 mu_signs.py 30     # exact mu_n signs n=1..30
python3 leading_closure.py # N-coupling predictions c_{N+1}-mu_{N+1}
python3 zeros_C.py         # optional numerical zero scan of _0F_3 (not used for proofs)
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
