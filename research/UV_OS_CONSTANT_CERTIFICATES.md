# Certified constant certificates for the Smith/Balaban UV-transfer and one-loop chain (Campaign C18, E2)

**Role:** this report - Computation/Certification 2, Campaign C18 (UV-OS transfer, constructive continuum, Balaban/Smith print locks).
**Date:** 2026-12-23. **Check suite:** `certify_c18.py` → `certify_c18.log`, pure Python 3 stdlib, deterministic, no file reads, **48 PASS / 0 FAIL**.
**Scope warning (stated once):** every `PROVED` item below is an exact rational/interval inequality or a conditional implication from explicitly named Smith/Balaban inputs. Nothing here is a proof of 4D SU(2) Wilson existence or of a mass gap; those remain `OPEN`.

---

## 0. Bottom line

1. **UV-transfer constant feasibility is non-vacuous and has an exact closed admissible region.** For Smith's Prop. 4.30 conditions (4.28) with `D' = (3/2)A_L + 2E`, `β_B ∈ (0,1/7]` and `γ > 0`, the two comparison hypotheses hold exactly when
   \[
   0<\gamma\le \gamma_{\max}(\beta_B):=\min\!\left(\sqrt{\frac{(1+\beta_B)^2-1}{D'}},\ \sqrt{\frac{1-(1+\beta_B)^{-2}}{2E}}\right),
   \]
   and `γ_max(β_B)>0` iff `β_B>0`. At `β_B=0`, `γ_max=0`, so the first condition `D'γ²≤0` fails for every `γ>0` (matching Smith's final proof); `β_B>0` is sharp. The two branches cross exactly at `E/A_L = 3/[4((1+\beta_B)^2−1)]` (`49/20 = 2.45` at `β_B=1/7`). `PROVED`.
2. **All printed constants in the UV-transfer / defect / twist chain check out** with exact rational arithmetic and certified rational enclosures of `π`, `log`, `exp`, `sqrt`: `β_B=1/7` thresholds `15/49`, `15/64`; `30/2055=2/137`; `3416/3425=(1708/25)(2/137)<1`; `log(3425/3416)=0.002631195787…`; `0.87e^{-7.5}=4.811834…e-4<4.82e-4<1/2055`; `ν_s/2≈1/10959`; `(e^{1/4}−1)(1+e^{1/2})=0.752304…<0.76`; twist radii `0.998631386…`, `0.998175181…`; `8log(20000/19801)=0.079998656…>199/2500>2/137`; SU(3) square roots `0.98136268…`, `0.97507684…`. No erratum found. `PROVED`.
3. **Power-sum threshold sharpening.** The Smith Prop. 4.30 power-sum bound `Σ_{j≤n}g_j^ν ≤ g_n^ν + C_ν g_n^{ν−2}` holds exactly for `ν>2` (`C_ν=2^{ν/2+1}/(A_L(ν−2))`); `ν=2` diverges (harmonic). Smith's `κ_*>6` is needed only to match Balaban's printed summation target `g_n^{κ_0−6}` with `κ_0≥7`, not for the power-sum inequality itself. `PROVED`.
4. **Bessel heat-kernel constants (Smith Lemma 4.21, SU(2) fundamental).** Exact rational series verify `I_0−I_2=I_1/s` and `m_0−m_2=m_1/s`, `−m_0'=2(m_0−m_1)` through order 50. A short rigorous estimate gives `C_k≤241/3=80.333…` for `0<s≤1`, improving the printed `(16/3)a_ρ+8‖C_ρ‖=274/3=91.333…`. Pointwise certified intervals at `s=1,2,3,4,8,16,32,50` give `s|k_1(s)−c_G|<0.09994` (max at `s=1`, decreasing to `0.06165` at `s=50`), with `c_G=11/(3π²)=0.371511006688…` certified. `PROVED`/certified interval.
5. **Consumer position.** The certificate removes constant-chain doubt from Smith §4.2/§4.8 and §10 seed/twist algebra; it does not touch `(I1)`, `(I2)`, seed `E`, Balaban `(B2)`/(3.132), Remark 4.7 print status, or the `0<β_B` formal/Lean lock.

---

## 1. Sources and locators

- A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 Nov 2026; unrefereed preprint, Zenodo 24094979). Checked TeX locators: `sec03.tex` Theorem 4.8 and constants (lines 603-699, 3995-4010), Lemma 4.25 band (2495-2517), Prop. 4.30/UV stability (2673-2730), Lemma 4.21 heat kernel (1778-2024), Prop. 4.30 proof (2709-2730), Cor. 4.35/4.37/4.39 (3587-3633, 3751-3793), §10 seed remark (3931-3966).
- Balaban primary inputs as audited in `research/BALABAN_INPUT_VERIFY.md` (CMP 98, 99, 102, 109, 116, 119, 122 I-II OCR/primary text): `(B1)-(B3)`, `β_0>0` at CMP 119 p.255, `β_0=1/7` at LF2 p.389, Remark 4.7 as a proof reading (not a printed theorem), `(B2)`/(3.132) gap bypassed by Lemma 4.22(O1).
- Prior audits reused, not re-derived: `research/SMITH_45_AUDIT.md` (§4.5 line audit; `c_G=11/(3π²)`, Bessel formula, printed constants), `research/SMITH_RG_CLOSURE_AUDIT.md` and `SMITH_RG_CLOSURE_ROUND2.md` (Prop. 4.30 logic, `β_B>0`), `research/OS_TRANSFER_GAP.md` (defect/twist/gap dictionary, `D=16log Z(S)−log Z(2S)`).

---

## 2. Exact UV-transfer feasible region (Theorem 1)

**Setting.** Histories admitted through `n` satisfy (`s03:lem:band`, `s03:eq:band`) for `0≤m<n`:
\[
u_m\le u_n+D'(n-m),\qquad u_m-u_n\ge -2E,
\]
with `u_k=1/g_k²`, `0<g_k≤γ`, `D'=(3/2)A_L+2E`, `A_L=c_G\log L`. Prop. 4.30 assumes (`s03:eq:gammaUV`)
\[
D'\gamma^2\le (1+\beta_B)^2-1,\qquad 2E\gamma^2\le 1-(1+\beta_B)^{-2},\qquad (\gamma^2+C_{\kappa_*})\gamma^4\le\theta_B.
\]

**Theorem 1 (`PROVED`).** Fix `E>0`, `L≥13`, `D'=(3/2)A_L+2E`, and `β_B>0`.
(i) The first two inequalities of (4.28) admit a positive `γ` iff `β_B>0`; the exact solution set is `0<γ≤γ_max(β_B)` above.
(ii) For every integer `k=n−m≥1`, every rational `r∈[0,(1+\beta_B)^2−1]` satisfies `1+rk≤(1+\beta_B)^2k`, and every `s∈[0,1−(1+\beta_B)^{-2}]` satisfies `(1−s)^{-1}≤(1+\beta_B)^2`. Hence `g_n≤(1+\beta_B)√k g_m` and `g_m≤(1+\beta_B)g_n`.
(iii) The two upper bounds in `γ_max` coincide iff `E/A_L = 3/[4((1+\beta_B)^2−1)]`; at `β_B=1/7` this is `E/A_L=49/20=2.45`. For `E<2.45A_L` the `D'` branch is binding; for `E>2.45A_L` the `2E` branch is binding.
(iv) The Smith condition `4Eγ²≤1` is redundant under the second inequality of (4.28) on `β_B≤1/7`: `2Eγ²≤1−(1+\beta_B)^{-2}≤15/64`, so `4Eγ²≤15/32<1`.
(v) The `(n−m)` factor in `1+D'γ²(n−m)≤(1+\beta_B)^2(n−m)` is load-bearing: with `D'γ²=(1+\beta_B)^2−1` and `k=2`, `1+D'γ²k=79/49>64/49=(1+\beta_B)^2` at `β_B=1/7`; dropping the factor fails.
(vi) Concrete rational witness: `E=1`, `L=13`, `A_L∈(0.95290691789574098852, 0.95290691789574098852)` (certified), `D'=3.4293603768…`, `γ=10^{-5}` satisfies `D'γ²<15/49`, `2Eγ²<15/64`, and `(γ²+C_7)γ⁴<1` (`C_7=2^{9/2}/(5A_L)`).

**Proof.** (i)-(iii) are exact algebra: `D'γ²≤(1+\beta)^2−1` and `2Eγ²≤1−(1+\beta)^{-2}` rearrange to the two bounds; both right sides are positive iff `β_B>0`; equality of bounds is `((1+\beta)^2−1)/D'=(1−(1+\beta)^{-2})/(2E)`; using `1−(1+\beta)^{-2}=t/(1+t)` with `t=(1+\beta)^2−1` gives `D'=2E(1+t)` and `(3/2)A_L=2Et`. (iv) elementary monotonicity. (v)-(vi) exact rational substitution. All assertions are re-checked in `certify_c18.py` §C. `PROVED`.

---

## 3. Prop. 4.30 implication certificate and power-sum threshold (Theorem 2)

**Theorem 2 (`PROVED`).**
(a) Under Theorem 1(ii) and `g_n≤γ≤e^{-10}`, for every admitted history and `ν>2`:
\[
\sum_{j=0}^n g_j^\nu \le g_n^\nu+\frac{2^{\nu/2+1}}{A_L(\nu-2)}g_n^{\nu-2},
\]
and hence for `κ_*>6`, `∑_{j≤n} g_j^{κ_*} ≤ (γ²+C_{κ_*})γ⁴ g_n^{κ_*−6}` with `C_{κ_*}=2^{κ_*/2+1}/(A_L(κ_*−2))`. `ν=2` fails: with `u_n=1`, `A_L=1`, `u_j=½(u_n+A_L(n−j))`, `∑_{j<n}g_j²=2∑_{i=1}^n(1+i)^{-1}=2(H_{n+1}−1)→∞`, while any bound of the form `g_n²+C g_n^0` is constant. Thus `ν>2` is sharp for the power sum.
(b) If `β_B∈(0,1/7]` and `0<γ≤min(γ_max(β_B), e^{-10})` and `(γ²+C_7)γ⁴≤θ_B`, then all Smith Prop. 4.30 conclusions `(s03:eq:compare)` and `(s03:eq:oldR)` hold with `κ_*=7`.
(c) No contradiction exists among the smallness conditions `(s03:eq:gamma)`, `(s03:eq:gammaUV)` and `(γ²+C_{κ_*})γ⁴≤θ_B` for any fixed positive `(C_1,E,θ_B)` and `β_B∈(0,1/7]`: each condition is of the form `γ≤γ_*` with `γ_*>0`, or `γ≤e^{-10}`, so a positive `γ` exists.

**Proof.** (a) By `u_j≥½(u_n+A_L(n−j))`, `g_j^ν≤f(n−j)` with `f(y)=(½u_n+½A_L y)^{-ν/2}` decreasing; `f(i)≤∫_{i−1}^i f` and `∑_{j<n}g_j^ν≤∫_0^∞f(y)dy=2^{ν/2+1}/(A_L(ν−2))u_n^{1−ν/2}=C_ν g_n^{ν−2}`; add the `j=n` term. The displayed `g_n^{κ_*−6}` rewrite is `g_n^{κ_*−6}(g_n^6+C g_n^4)≤g_n^{κ_*−6}(γ²+C)γ⁴`. The `ν=2` counterexample is exact. (b) is Prop. 4.30 with `κ_*=7>6`, using `(1+\beta_B)^2(n−m)` and `(1+\beta_B)^2` comparisons from Theorem 1(ii). (c) positive right sides; choose `γ` successively smaller. Certified in `certify_c18.py` §C (C1-C11). `PROVED`.

**Nuance (`PROVED`).** `κ_*>6` is stronger than needed for the power-sum inequality; it matches Balaban's printed `κ_0≥7` and the summation exponent `κ_0−6`. For `κ_*∈(2,6]` the inequality `Σ g_j^{κ_*}≤(γ²+C)γ⁴g_n^{κ_*−6}` remains true when `g_n≤γ` (its right side is even larger), but gives no decay in `g_n`.

---

## 4. Certified transcendental/enclosure table (Proposition 3)

All numbers are computed by rational Taylor/atanh/Machin/Newton-bracket arithmetic; every decision is an exact `Fraction` comparison. `certify_c18.py` §A-B, PASS entries.

| Quantity | Certified rational statement | Value |
|---|---|---|
| `π` | `3.141592653589793 < π < 3.141592653589794`, width `<10^{-30}` | `3.14159265358979323846…` |
| `c_G=11/(3π²)` | `0.371511006688 < c_G < 0.371511006689` | `0.37151100668857182863…` |
| `A_L=c_G log 13` | `0.9529 < A_L < 0.9530` | `0.95290691789574098852…` |
| `log(3425/3416)` | `0.0026311 < · < 0.0026312` | `0.002631195787865182408…` |
| `0.87 e^{-7.5}` | `<4.82e-4<1/2055` | `0.0004811834020286…`; `1/2055=0.000486618004…` |
| `ν_s=e^{1/5480}−1` | `0.00018249<ν_s<0.00018250` | `0.0001824984026324…`; `ν_s/2≈9.1249201316e-5` vs `1/10959=9.1249201569e-5` |
| `(e^{1/4}−1)(1+e^{1/2})` | `<0.76` | `0.752304162600288…` |
| `sqrt(2e^{-3/2192}−1)` | `>0.99863` | `0.998631386433…` |
| `sqrt(2e^{-1/548}−1)` | `>0.99817` | `0.998175181467…` |
| `8 log(20000/19801)` | `>199/2500>2/137` | `0.079998656626…` |
| SU(3) twist radii | `>0.98136`, `>0.97507` | `0.98136268…`, `0.97507684…` |

Exact rational identities also checked: `2Σ_{i=0}^3 2^{3−i}=30`, `30/2055=2/137`, `(1+1/7)^2−1=15/49`, `1−(1+1/7)^{-2}=15/64`, `(1708/25)(2/137)=3416/3425<1`, `2·3/1096=3/548≤3/274`, `15·2^{-16}<3/1096`, `15·(3/10)^8<3/1096`, `199·137=27263>5000`, and the telescoping identity `Σ_{i=0}^3 2^{3−i}(2a_i−a_{i+1})=16a_0−a_4` (zero intermediate coefficients). `PROVED`.

---

## 5. Certified Bessel heat-kernel data (Proposition 4)

For `SU(2)` fundamental (`N_ρ=2`, `T_ρ=1/2`, `C_A=2`, `a_ρ=16`, `b_ρ(H_0)=3/4`, `‖C_ρ‖=3/4`), `m_ν(s)=e^{-2s}I_ν(2s)`, and Smith's `k_1(s)` (`s03:eq:k1`).

1. **Exact series identities (`PROVED`, order 50 rational coefficients):** `I_0(2s)−I_2(2s)=I_1(2s)/s`; multiplying by `e^{-2s}`, `m_0−m_2=m_1/s` and `−m_0'=2(m_0−m_1)`.
2. **Small-`s` constant (`PROVED`):** for `0≤s≤1`, `m_0(s)≤1` (since `s^{2k}/(k!)²≤(2s)^k/k!`) and `0≤m_1(s)≤s` (since `s^{2k+1}/(k!(k+1)!)≤s(2s)^k/(k+1)!` and `∑(2s)^k/(k+1)!≤e^{2s}`). Inserting into `k_1(s)` gives
   \[
   |k_1(s)|\le C_k s,\qquad C_k=\frac{16}{2}+16\cdot4+\frac{16}{3}+3=\frac{241}{3}=80.333\ldots,
   \]
   improving Smith's printed `C_k=(16/3)a_ρ+8‖C_ρ‖=274/3=91.333…`.
3. **Certified pointwise values (`PROVED` interval evaluation; table is pointwise, not a global `C'_k`):** using positive-series tail bounds for `I_0,I_1` and rational bounds for `e^{-2s}`, with `c_G∈[0.371511006688,0.371511006689]`:

| `s` | `k_1(s)` enclosure | certified upper bound for `s|k_1(s)−c_G|` |
|---:|---|---:|
| 1 | `[0.471447141628, 0.471447141629]` | `0.099936134940` |
| 2 | `[0.411504896722, 0.411504896723]` | `0.079987780067` |
| 3 | `[0.395976518941, 0.395976518942]` | `0.073396536758` |
| 4 | `[0.389148822947, 0.389148822948]` | `0.070551265033` |
| 8 | `[0.379800883753, 0.379800883754]` | `0.066319016522` |
| 16 | `[0.375503567486, 0.375503567487]` | `0.063880972770` |
| 32 | `[0.373459314441, 0.373459314442]` | `0.062345848095` |
| 50 | `[0.372744005054, 0.372744005055]` | `0.061649918286` |

4. **Exact continuum coefficient and heat-log algebra (`PROVED`):** `a_ρ·(11/3)·∫_{\mathbb R^4}e^{-s|k|²}dk/(2π)^4=a_ρ·11/(48π²)=11/(3π²)=c_G`; the scaling `k_η(t)=k_1(t/η²)` gives
   `½∫_0^{η^{-2}}k_1(s)ds/s = ½∫_0^1k_1(s)ds/s + ½∫_1^{η^{-2}}(k_1(s)−c_G)ds/s + c_G log(1/η)`, with `log(1/η)=n log L` at `η=L^{-n}`, and the error terms are bounded by `½C_k+½C'_k(1−η²)≤½(C_k+C'_k)`. Smith's printed `C'_k` existence proof (locality/heat-kernel argument, `sec03.tex:2004-2015`) is not re-proved globally here; the table above certifies pointwise values only.

---

## 6. Machine-checkable suite, boundary witnesses, corruption tests

- **Files:** `certify_c18.py` (self-contained; `from fractions import Fraction`, `math.isqrt` only), `certify_c18.log` (`PASS=48 FAIL=0`). Re-run: `python3 certify_c18.py`. No floats enter any PASS/FAIL decision (the only `float` is a printed detail string in C10).
- **Sections:** A exact rational identities (12 checks); B certified enclosures of transcendental constants (15 checks); C UV-transfer algebra, branch crossover, tightness, witness, corruption and power-sum checks (11 checks); D Bessel series identities, rigorous `C_k`, pointwise intervals, `c_G`, heat-log algebra (10 checks; D4 carries the 8-row table).
- **Boundary witnesses:** `β_B=0` makes `(4.28)` infeasible for every `γ>0`; equality at `r=15/49,k=1` and `s=15/64` gives the exact worst ratios `g_n/g_m=(8/7)√k`, `g_m/g_n=8/7`; `ν=2` harmonic divergence witnesses sharpness of `ν>2`.
- **Corruption tests:** (i) dropping the `(n−m)` factor in `(2.6)` fails at `k=2`, `r=15/49` (`79/49>64/49`); (ii) using `ν=2` in the power-sum bound fails as `H_{1001}→∞`; (iii) replacing the interval endpoints by truncated decimal witnesses outside the certified bracket fails containment tests B1-B4/B7 (so the tests are not vacuous); (iv) the previous draft's coefficient index error in `I_0−I_2=I_1/s` and top-order derivative truncation were caught by D1/D2 and fixed.
- **Limitations:** exact rational certificates apply only to the named algebraic/interval statements; Bessel large-`s` global `C'_k` remains a quoted analytic bound (not re-proved); Balaban printed-text inputs are not re-audited (see `BALABAN_INPUT_VERIFY`); Smith TeX is unrefereed.

---

## 7. Red-team audit (hostile check of this report)

1. **No circularity:** Theorem 1 uses only the band inequalities as hypotheses and exact algebra; it does not assume Prop. 4.30. Theorem 2(a)'s integral bound is a complete calculus proof; the `ν=8` grid check is corroboration only (the PASS check C9 is redundant with the proof, not a substitute).
2. **Quantifier order:** `β_B` is fixed first in `(0,1/7]`, then `γ≤γ_max(β_B)`. `γ_max(β_B)∼√(2β_B/D')→0` as `β_B→0⁺`, so the two limits do not commute; this is exactly the printed `β_0`-before-`γ` order and explains why `β_B>0` is essential. `D'` depends on `E`; the crossover `E/A_L=49/20` is exact at `β_B=1/7` (not an estimate).
3. **No overclaim on `κ_*`:** the report explicitly separates the sharp `ν>2` threshold from Balaban's `κ_0≥7` printed target; `κ_*=7` is what the consumer uses.
4. **No overclaim on Bessel `C'_k`:** the table is labelled pointwise certified; the global large-`s` estimate is quoted from Smith's proof and not re-proved. `C_k=241/3` is rigorously proved for all `s∈(0,1]` from `m_0≤1`, `0≤m_1≤s`.
5. **No actual-Wilson claim:** conditional on `(B1)-(B3)`, a verified Remark 4.7 reading, `β_B>0` and the open `(B4)-(B6)`/`(I1)`/`(I2)`/`E` inputs, the results serve the existence chain only; they do not supply any of those open inputs.

---

## 8. Consumer bridge (Campaign C18 / the current campaign)

- **Smith §4 UV-transfer lock:** `β_B∈(0,1/7]` with explicit `γ_max(β_B)` certifies non-vacuity of Prop. 4.30 for every permitted `β_B` (in particular Balaban's `β_0=1/7`). It quantifies the informal statement "`β_B` can be chosen arbitrarily small if `g` is sufficiently small" (`γ=O(√β_B)`) and confirms the formal fix `0<β_B≤1/7` in Smith `B4`/Lean `B4C`/`RGIn`.
- **One-loop chain:** `C_k=241/3` and certified pointwise `k_1(s)` corroborate Lemma 4.21/Prop. 4.23; `c_G=11/(3π²)` matches Liu's independent `b_0` value for SU(2).
- **Defect/twist seed algebra:** exact `D_N` telescoping and the certified `2/137`, `2055`, `3425/3416`, twist-radius and `q(1+c²)<0.76` inequalities support the §10 seed reductions; no constant erratum was found.
- **Still `OPEN` for actual Wilson existence/mass gap:** seed `E`; `(I1)`; `(I2)`; Balaban Remark 4.7 line-by-line print check and `(B5)/(B6)` readings; `(B2)`/(3.132) patch; Lemma 4.22 full line audit; Lean `HeadInput.lh7`/`s03:lem:LH7` bridge; actual `E1`/`E4` and Wightman scope inputs.

---

## 9. Exact labels

- `PROVED`: Theorems 1-2 (exact algebra/interval inequalities), Proposition 3 enclosure table and exact identities, Proposition 4(1),(2),(4), all 48 PASS checks in `certify_c18.py`.
- `PROVED-CONDITIONAL`: application of these certificates to Smith Prop. 4.30/Lemma 4.21/§10 under the named Balaban inputs and the Remark 4.7 proof reading.
- `NUMERICAL` / certified interval: Proposition 4(3) pointwise `k_1(s)` table (each row is a certified rational interval, not an asymptotic theorem).
- `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, mass gap; seed `E`; `(I1)`; `(I2)`; Remark 4.7 print status; `(B5)/(B6)` readings; full §4.5 Lean verification.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
