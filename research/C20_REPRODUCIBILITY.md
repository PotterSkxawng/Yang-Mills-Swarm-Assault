# report - F2 Independent Reproducibility Package and Certified Rerun for C20 (Dilation Defect / UPT / Towers)

**Slot:** report (Campaign C20, Formalization/Reproducibility 2) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM` is an audit flag.

---

## 0. Verdict at a glance

1. **Clean independent rerun delivered.** `checks.py` is a from-scratch, pure-Python-3-stdlib (`fractions`, `decimal`, `math`), deterministic, no-file-read checker: **853 PASS / 0 FAIL** (`checks.log`). It does not import or execute any prior slot's code and recomputes all C20/Opening-31 key identities, constants, towers, separations, and rational enclosures independently. `MANIFEST.md` gives dependencies, hashes, commands, and source crosswalk.
2. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No actual-Wilson `(R_p)` (`p<4`), `(R_p^D)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA*)`, fixed-box seed `E`, mass gap, or Clay claim is made; 0 top-tier / a candidate result. All tower/counterexample statements live in the explicit abstract positive-partition or two-state model class.
3. **New exact theorem (all-exponent log-loss norm; `PROVED`).** For every real `b>1`, not merely the previously checked integer pairs, the cross-weight inverse norm at `p=4` is exactly
   \[
   \|T^{-1}\|_{X_{w^{(b)}}\to X_{w^{(b-1)}}}=\frac{\zeta(b)}{16},\qquad w^{(b)}_j=\frac{16^j}{(j+1)^b},
   \tag{0.1}
   \]
   attained at `g=w^{(b)}`. Proof: the row factor is the left Riemann sum `f(N)=N^{b-1}\sum_{n\ge N}n^{-b}=(1/N)\sum_{m\ge0}(1+m/N)^{-b}` of the convex decreasing function `g(t)=(1+t)^{-b}`; dyadic refinement of a convex decreasing left Riemann sum is decreasing, so `f` decreases to `1/(b-1)` and its supremum is at `N=1`, equal to `\zeta(b)`. This upgrades report's `NUMERICAL` `\gamma=2` monotonicity and report's listed-pairs-only `PROVED` statement to a single `PROVED` theorem for all `b>1`. Checker: C1 (rational `\zeta(2),\zeta(3),\zeta(4)` brackets), C2 (`N=1..120` for `b=2,3,4`; `b=2` through `N=499`), C6 positive pair.
4. **`ERRATUM` in report Eq. (3.3), propagated to public `research/DILATION_DEFECT_WEIGHT_LOG_LOSS.md` §0 item 3.** With `\Delta(1)=\log\cosh1-1\in(-0.566220,-0.566219)`, the dyadic tower `G_r(2^k)=\Delta(1)\mathbf 1_{k\ge r}` has `\rho=\Delta(1)` on `K\le k<N`, hence `D_N(2^k)-D_K(2^k)=16\rho_k-\rho_{k+1}` equals
   `-\Delta(1)=|\Delta(1)|\approx+0.566219` at `k=K-1`, `+15\Delta(1)=-15|\Delta(1)|\approx-8.493288` for `K\le k\le N-2`, and `+16\Delta(1)=-16|\Delta(1)|\approx-9.059507` at `k=N-1`. The reports display `\Delta(1),-15\Delta(1),-16\Delta(1)` - **all three nonzero signs are negated**. All absolute-value conclusions (`(R_4)` with `C_4=10`, sharp `16|\Delta|`, `(R_p)` failure) are unaffected. Checker D9-D10 certifies the corrected signs and flags the discrepancy.
5. **Independent tower certifications.** (i) Repaired dyadic-ray critical tower (`L=3,a=2,\upsilon=1/10,s_{\max}(4)=59/40,K=40t,S_K=3^{19t},x_K=3^{-76t}`): `S_K^4x_K=1`, unit defect `=1`, `(R_4)` constant `1/16`, `(R_4^D)` constant `1`, all `p<4` ratios `(1/16)3^{(76-19p)t}`, log-improved violation `>5.6\times10^5` at `t=100`, `K=40t` integrality. (ii) report positive tower (`L=9,s=3/2,S_K=3^K`): exact `C_p^{\min}(K)=3^{(4-p)K}`, `(UPT)` response ratio `3^{4K}`, `(V2_4)` ratio `3^{4(K-k)}\le1`, compatibility `x_K/(3^{-19K/5})=R3^{-K/5}<1`. (iii) report two-state tower `Z_r=2\cosh(x_rS^4)`, `x_r=3^{-19r/10}`: `(R_4)` `C=1`, `(R_4^D)` `C=32`, `\rho\to1-\log\cosh1=0.566219169516972\ldots`, all `p<4` ratios grow. Checker D1-D19.
6. **Sharpened two-state tower defect constant (`NUMERICAL`).** Writing `y=x_KS^4`, `r=x_N/x_K\in(0,1)`, `g(y)=\log(1+e^{-2y})`, `h(y)=16g(y)-g(16y)`, one has `\delta D=h(ry)-h(y)` and `h` is strictly decreasing from `15\log2` to `0` (`h'(y)=16[g'(y)-g'(16y)]<0`). Hence the exact sharp constant of this tower is `C_D^{**}=\sup_{y>0}(15\log2-h(y))/y`, computed here as `11.324910` at `y\approx0.300815` (checker D20), strictly improving the `PROVED` triangle constant `32` (which remains valid and is all that is needed for `(R_4^D)`). The `11.3249` value is `NUMERICAL`; `C_D\le32` is `PROVED`.
7. **Bridge and separation arithmetic re-verified.** `2/137=0.01459854...`, `1/8192<2/137`, `1/4097<2/137`, `\log2>2/137`; `(R_0)\nRightarrow E` (`D=\log2`), `E+(R_3)\nRightarrow(R_0)` witnesses `K=3,5,7,16` for `C_0=1,10,10^2,10^6`, `(CB_0)` box sides `\{1,2\}` disjoint from `\{3^K\}`; threshold table `s_{\max}(p)=29/10,39/20,49/30,59/40` for `p=1,2,3,4`; direct defect transfer factor is `1`, not the lossy residual round-trip `17/15`. Labels: `PROVED` abstract separations / `PROVED-CONDITIONAL` implications (`(UPT)\Rightarrow(R_0)\Rightarrow E`) / actual Wilson `OPEN`.
8. **Artifact audit.** Working tree `research/` lacks `DILATION_DEFECT_INVERSE.md` (present in read-only `the public repository/research/`); public `DILATION_DEFECT_WEIGHT_LOG_LOSS.md` carries the §0 sign erratum above. No non-stdlib package is required; no missing input blocks the rerun; all prior slot reports are cited read-only and no files were copied from unlicensed sources.

---

## 1. Runnable manifest and exact dependencies

From `[redacted]/yang-mills/the working archive`:

```sh
python3 checks.py > checks.log 2>&1; echo RC=$?   # RC=0, SUMMARY: PASS=853 FAIL=0
shasum -a 256 checks.py checks.log
```

- **Files:** `checks.py` (853 checks), `checks.log` (raw output, final line `SUMMARY: PASS=853 FAIL=0`), `REPORT.md`, `MANIFEST.md`.
- **Determinism:** fixed loops/integers; Decimal precision fixed at 90; one `math` grid max for D20 (`NUMERICAL`). Rerun is byte-deterministic on CPython 3.
- **Inputs read (read-only):** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W38.md`, report synthesis/ledger `the working archive`, Opening-31 reports `the working archive`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, bridge report `the working archive`, background `the working archive`, and public files `the public repository/research/DILATION_DEFECT_WEIGHT_LOG_LOSS.md`, `OPENING31_WEIGHTED_DILATION_BRIDGE.md` (read-only; never edited).
- **Coverage map:** A finite-window `T_q` and sharp constants; B weight criterion `K(w)`, exact/oscillatory weights, modulation rigidity, curved-log boundary; C `p=4` log-loss, `\zeta` brackets, harmonic/telescoping, positive pair; D endpoint/critical/coexistence towers and sharp two-state defect constant; E bridge constants and separations; F inherited-constant/artifact audit.

---

## 2. New theorem and proof (all-exponent sharp `p=4` log loss)

> **Theorem (`PROVED`).** Let `T` be `(Tf)_j=16f_j-f_{j+1}` on sequences, `w^{(b)}_j=16^j(j+1)^{-b}`, and `X_{w^{(b)}}` the weighted sup space (`\|f\|=\sup_j|f_j|/w^{(b)}_j`). For every real `b>1`,
> `\|T^{-1}\|_{X_{w^{(b)}}\to X_{w^{(b-1)}}}=\zeta(b)/16`, attained by `g=w^{(b)}`; for `0<b\le1`, `w^{(b)}` has no canonical preimage and the cross-weight norm is infinite.

**Proof.** For `g=w^{(b)}`, the inverse series gives `(T^{-1}g)_j=(16^j/16)\sum_{m\ge0}(j+m+1)^{-b}`. Dividing by `w^{(b-1)}_j=16^j(j+1)^{1-b}` gives the row factor `C_j=(1/16)N^{b-1}\sum_{n\ge N}n^{-b}` with `N=j+1`. Writing `n=N+m`, `N^{b-1}\sum_{n\ge N}n^{-b}=(1/N)\sum_{m\ge0}g(m/N)` where `g(t)=(1+t)^{-b}`. For any convex decreasing `g`, the left Riemann sum `L_N=(1/N)\sum_{m\ge0}g(m/N)` dominates `\int_0^\infty g=1/(b-1)` and decreases under dyadic refinement: `L_{2N}=\frac{1}{2N}[2\sum_{k\ge0}g(2k/N)]` and `L_N=\frac{1}{2N}[\sum_{k\ge0}g(2k/N)+\sum_{k\ge0}g((2k+1)/N)]\le\frac{1}{2N}[2\sum_{k\ge0}g(2k/N)]` because convexity gives `g((2k+1)/N)\le\frac12(g(2k/N)+g((2k+2)/N))` and `g(0)>0`. Applying this at scales `N,2N,4N,\ldots` gives `L_N\le L_{N/2}`; hence `N\mapsto N^{b-1}\sum_{n\ge N}n^{-b}` is decreasing, its supremum is at `N=1` equal to `\zeta(b)`, and `\sup_jC_j=\zeta(b)/16`. The norm is attained by `g=w^{(b)}` (`\|g\|_{w^{(b)}}=1`, row supremum `\zeta(b)/16`). Conversely any `g\in X_{w^{(b)}}` is bounded termwise by the same row sum, proving the operator norm. For `b\le1`, the row sums diverge (harmonic at `b=1`); checker C3-C5 confirms exact harmonic growth and the failure of a canonical primitive at `b=1`. `\square`

**Numerical certificates (`PROVED` rational intervals via alternating eta remainder, `N=260,180,130`):** `\zeta(2)/16\in[0.102808086819,0.10280808682]`, `\zeta(3)/16\in[0.07512853,0.07512857]`, `\zeta(4)/16\in[0.06764520,0.06764521]` (C1; printed full intervals in `checks.log`). Checker C2 verifies the rational monotonicity inequality `N((N+1)^{b-1}-N^{b-1})\le(b-1)(N+1/2)^{b-1}` for `b=2,3,4`, `N=1..120` (the integral midpoint upper bound suffices there).

---

## 3. Independent rerun highlights and inherited erratum

- **Finite windows (A):** `T_J` inverse entries `q^{-4(\ell-j+1)}` exact for `q=2,3`, `J=0..6`; weighted row sums `(1-(2^p/16)^L)/(16-2^p)` and `L/16` at `p=4`; forward extremals attain `16+2^p`; inverse norm exact; `p>4` forward preimage verified through `J=8` with quotient bound `1/(2^p-16)` and kernel `16^j\in X_p`.
- **Weights (B):** factorial `K=e/16\approx0.169892614`, Gaussian `K=(1/16)\sum e^{-m^2}\approx0.086644913`, periodic-modulation weighted-average identity and strict inequality for nonconstant `L`, monotone `L_j=j+1` exact `K=16/225,4/49,1/9,1/4`, logarithmic diagonal divergence, curved-log `a=2,c=1` bound `K\le1/8`. The `p=4` boundary is `K(w)<\infty` iff uniform ratio summability, not polynomial exponent; `w=o(S^4)` alone is insufficient.
- **Towers (D):** all critical/canonical identities above verified in exact `Fraction`/`Decimal`; note the corrected report sign table (D9-D10).
- **Erratum (public-facing):** public `DILATION_DEFECT_WEIGHT_LOG_LOSS.md` §0 item 3 reproduces the report sign slip. Proposed correction: in the three displayed values replace `\Delta(1)`, `-15\Delta(1)`, `-16\Delta(1)` by `-\Delta(1)`, `15\Delta(1)`, `16\Delta(1)` (equivalently `|\Delta|,-15|\Delta|,-16|\Delta|`). No theorem statement or constant changes.

---

## 4. Labels and open blockers

| Item | Label |
|---|---|
| Weighted inverse criterion `K(w)<\infty`, exact norms `16+R(w)`, `K(w)`; finite-window identities; `p>4` surjective non-injective | `PROVED` |
| All-`b>1` log-loss norm `\zeta(b)/16`; `b\le1` no canonical primitive; positive partition pair | `PROVED` |
| Coexistence/critical/threshold towers and abstract separations `(R_0)\nRightarrow E`, `E+(R_3)\nRightarrow(R_0)`, `(CB_0)\nRightarrow(R_0)` | `PROVED` algebra / `COUNTEREXAMPLE` in abstract positive-partition class |
| `(UPT)\Rightarrow(R_0)\Rightarrow E`, `(UPT)\Rightarrow E` | `PROVED-CONDITIONAL` on named uniform KP/wrapping inputs; actual Wilson `OPEN` |
| Sharp two-state defect constant `C_D^{**}\approx11.324910`; `C_D\le32` | `C_D\le32` `PROVED`; sharp value `NUMERICAL` |
| Sign correction to report (3.3) and public `DILATION_DEFECT_WEIGHT_LOG_LOSS.md` §0 | `ERRATUM` |
| Actual 4D SU(2) Wilson `(R_p)`, `p<4`; `(T_p)`; `(UPT)`; `(CB0)/(CB1)`; `(UCA*)`; `E`; mass gap; Clay | `OPEN` |

**Blockers unchanged:** no actual-Wilson sub-quartic or logarithmic defect estimate; Smith/Balaban constants are volume-exponential; `(UPT)` is at least as strong as terminal landing; `(R_0)` supplies no seed; first-order coexistence models saturate `p=4` and violate every `p<4`, so a Wilson-specific uniqueness/analyticity input is indispensable.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
