# Certified interval, PSD/Lyapunov, and Sturm/spectral certificates for the moving-CFN constants and transient/saturated model class

## Integrator card

- **Exact claims / labels:**
  1. **CERTIFIED (exact rational interval computation):** rigorous directed-rational enclosures of `A_L(3)`, `B_L(3)`, `A_L(13)`, `B_L(13)`, `B_L/A_L = 17/(11*pi^2)`, and the weighted-summability factor `P = exp(B/(U_* h)+B/A^2)` at `(L,U_*,h)=(3,5,50)` and `(13,5,50)`; widths `< 10^-30` (`pi` width `< 10^-80`), with exact published-decimal checks.
  2. **CERTIFIED (exact rational arithmetic) + ERRATUM:** at the normalized test tuple `A=2/5, B=1/16, C_c=13/80, C_a=1/10, C_r=C_theta=0, M=0`, the displayed moving-CFN constant evaluates to `C_v=478/675`, strictly below the inherited `317/100` (ratio `8559/1912 = 4.476464...`), and the threshold/margin inequalities hold at `U_*=6/5` (`margin=127/480 >= A/2=1/5`). The displayed derivation step `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}` is a false inequality implication (witness `u=1/2,v=1`: `4 > 16/9`); the final constant is nevertheless valid because the true comparability `u_k >= (4/5)v_k` gives `u_k^{-2} <= (25/16)v_k^{-2}` and `16/9 > 25/16`. Replacing `16/9` by the sharp factor `25/16` gives the certified bound `C_v'=239/384 < 478/675` at the same test tuple (sharpness witnessed at `u=1,v=5/4,U_*=1,C_a=1/4,A=1/3`).
  3. **CERTIFIED (exact PSD/Lyapunov certificate, model class):** rational matrix `M=[[1/2,0,0],[1/4,1/2,0],[0,1/4,1/2]]` admits an exact rational symmetric `P` with `P - M^T P M = I`, `P>0`, and `I - (1/2)P>0` verified by exact pivoted `LDL^T`; hence `F(delta)=M delta` satisfies the tail-contraction hypothesis `Lip_P(F) <= rho = sqrt(1/2) < 1` with certified enclosure. Model-class certificate only.
  4. **CERTIFIED (exact Sturm/spectral certificate, model class):** rational companion matrix `M0=[[0,0,-1/2],[1,0,1],[0,1,1/2]]` has exact characteristic polynomial `x^3 - (1/2)x^2 - x + 1/2 = (1/2)(2x-1)(x^2-1)`; an exact Sturm chain counts one real root in each of `(-2,-1/2]`, `(-1/2,3/4]`, `(3/4,3/2]` (total 3 roots, spectral radius 1, neutral eigenvalues `-1` and `1`, remaining `1/2`). The exact neutral eigenvector `v=(1,-3,2)` (`M0 v=-v`) certifies `v^T(P-M0^T P M0)v=0` for every symmetric `P`, so no strict Lyapunov certificate exists for the neutral period-2 model. Model-class certificate only.
  5. **CERTIFIED (exact rational/geometric, model class):** saturated transient offsets `2^{1-k}` have exact partial sums `sum_{k<N}2^{1-k}=4(1-2^{-N})<4` (`N=1..64` verified and symbolic geometric identity), exact minimax `inf_B sup_{k>=0}|offset_k-B|=1` attained at `B=1` including the limit `0`, and averaged bound `4/h` (`4/1467` at `h=1467`). Interval certificate for the transient-layer threshold `T32=(1+log 2)^32`: `T32 in [20808020.9399082637684088..., 20808020.9399082637684090...]`, so `C_{a,1}/C_r <= T32/200 ≈ 104040.1047` with `U_*>=2, M=32, u_0=200` implies numerator `<=0` and `k_*=0`.
  6. **Independent verifier + corruption tests:** `verify_certificates.py` re-validates every rational certificate from `certificates.json` (0 errors) and rejects all 10 corrupted variants.
- **Scope:** pure model-class / abstract difference-equation and finite-dimensional computations. **No actual 4D SU(2) Wilson `(SI+)`, `(E1)`, L10, `B_eff<=B_L`/`=B_L`, or mass-gap claim is made or discharged; all actual-Wilson inputs remain OPEN.**
- **Constants:** `pi` certified to `<10^-96`; `A_L(3)=0.4081465573235253041295040426481326...`, `B_L(3)=0.0639105608080547644704415134585343...`, `A_L(13)=0.9529069178957409885215579496135277...`, `B_L(13)=0.1492131059978967011003996300530606...`, `B_L/A_L=0.1565872838108856467769046249604881...`; `P(3;5,50)=1.4680135968503794117557379370732621...`, `P(13;5,50)=1.1793020131481997810448170939891735...`; `C_v=478/675`, corrected `C_v'=239/384`, inherited `317/100`; Lyapunov `rho=sqrt(1/2)`; `T32=20808020.9399082637684089...`.
- **Files:** `REPORT.md`; `certlib.py` (exact-rational interval arithmetic, exact PSD/LDL^T, exact Sturm/polynomial helpers); `checks.py`; `checks.log` (51 PASS / 0 FAIL); `certificates.json`; `verify_certificates.py`; `verify.log` (11 PASS / 0 FAIL).
- **One-line public summary:** exact-rational interval, PSD/Lyapunov, Sturm/spectral, and transient certificates verify and sharpen the moving-CFN constants, expose a non-load-bearing inequality-direction erratum in the `C_v` derivation (corrected factor `25/16`, `C_v'=239/384`), and certify both a strict contraction model and an obstructed neutral period-2 model, with a corruption-tested independent verifier.
- **Opening exploited:** inherited constants and model witnesses (`A_L`, `B_L`, `C_v`, `P`, saturated offsets `2^{1-k}`, minimax `1`, averaged `4/h`, transient layer `k_*`) were available only as decimal/float checks with no directed-rounding enclosures, no PSD/Lyapunov or Sturm certificates, and no independent machine-checkable verifier.
- **Ledger item moved:** computational certification component of the moving-CFN exact-`C_v`/uniqueness and transient/saturated-`B_eff` target advances from decimal checks to an exact-rational certificate pack (model/abstract scope); the theoretical proof of any sharpened constant is complementary and no actual-Wilson status changes.

---

## 1. Exact-rational interval engine (`certlib.py`)

All interval endpoints are `fractions.Fraction`; no floating point enters any certificate. Operations are monotone endpoint evaluations (`+,-,*,/`, integer powers) with outward rounding to dyadic endpoints (`2^-B`) to keep operands bounded. Primitives:

- `pi_iv`: Machin formula `pi=16 atan(1/5)-4 atan(1/239)` with alternating-series rational brackets (`S_N < atan(1/m) < S_{N-1}` for even `N`).
- `sqrt_iv(r,k)`: exact integer `isqrt` dyadic bracket `n/2^k <= sqrt(r) < (n+1)/2^k`, checked by `lo^2<=r<=hi^2`.
- `log_point(r)`: 4 successive square roots and `log r = 32*atanh((r^(1/16)-1)/(r^(1/16)+1))`; positive-term `atanh` series with exact geometric tail `z^(2N+1)/((2N+1)(1-z^2))`.
- `exp_point(r)`: argument scaling `r/64`, positive Taylor series with exact tail bound `term_{N+1}/(1-y/(N+2))`, then 6 outward-rounded interval squarings; monotone hull for negative/interval arguments.

Sanity checks (S0) certify `pi` against 40 published digits, `355/113 > pi > 333/106`, `sqrt(2)^2` brackets 2, `exp(1)` against 40 digits, `log(2)` against 40 digits, and `exp(log 2)` brackets 2.

## 2. Constants and weighted-summability factor (S1)

With `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `A_L=c_G log L`, `B_L=c_* log L`, the certificate stores exact rational intervals for `pi`, `c_G`, `c_*`, `A_L(3)`, `B_L(3)`, `A_L(13)`, `B_L(13)`, `B_L/A_L`, and `17/(11 pi^2)`, plus `P=exp(B/(U_* h)+B/A^2)`:

| Quantity | Certified midpoint decimal (first 34 digits) | Published |
|---|---|---|
| `A_L(3)` | `0.4081465573235253041295040426481326` | `0.408146557323525` |
| `B_L(3)` | `0.0639105608080547644704415134585343` | `0.063910560808055` |
| `A_L(13)` | `0.9529069178957409885215579496135277` | `0.952906917895741` |
| `B_L(13)` | `0.1492131059978967011003996300530606` | `0.149213105997897` |
| `P(L=3,U_*=5,h=50)` | `1.4680135968503794117557379370732621` | `1.468013597` |
| `P(L=13,U_*=5,h=50)` | `1.1793020131481997810448170939891735` | `1.179302013` |

Every enclosure has width `< 10^-30` (`pi < 10^-80`) and passes the published-decimal tolerance. Exact rational identities `c_*/c_G^2 = 51/121` are checked in rational arithmetic.

## 3. Moving-CFN `C_v` certificate and erratum (S2)

Exact test tuple `A=2/5`, `B=1/16`, `C_c=13/80`, `C_a=1/10`, `C_r=C_theta=0`, `M=0`:

```
bracket = 2^M(C_r+2C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a = 239/600.
C_v(old)  = (16/9)*(239/600) = 478/675 = 0.708148...  < 317/100 = 3.17.
C_v(corr) = (25/16)*(239/600) = 239/384 = 0.622395... < 478/675.
```

Threshold check: `U_* = max(3A,4C_a,1) = 6/5`, step margin `A - C_c/U_* - C_r/U_*^2 = 127/480 >= A/2 = 1/5`.

**Erratum (non-load-bearing for the final constant).** The inherited derivation writes `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}`. The implication is false: `u <= (4/3)v` implies the reverse inequality for inverses. Explicit rational witness `u=1/2, v=1` satisfies `u <= (4/3)v` but `u^{-2}=4 > (16/9)v^{-2}=16/9`. On the tube `v_k = u_k + a_k/u_k` with `|a_k|<=C_a`, `u_k>=U_*>=max(4C_a,1)`, one has `C_a/u_k <= u_k/4`, hence `(3/4)u_k <= v_k <= (5/4)u_k`, i.e. `(4/5)v_k <= u_k <= (4/3)v_k`. Therefore the valid bound is `u_k^{-2} <= (25/16)v_k^{-2}`, not `(16/9)v_k^{-2}`. The old constant survives only because `16/9 > 25/16`. The exact sharpness witness `U_*=1, A=1/3, C_a=1/4, u=1, v=1+1/4=5/4` attains `u^{-2}=(25/16)v^{-2}=1`. At the test tuple the data-specific factor is even smaller: `C_a/U_*^2=5/72`, giving `u >= (1-5/72)v` and factor `(72/67)^2 = 4489/5184` (recorded as `5184/4489` for the inverse-square amplification `(1-C_a/U_*^2)^{-2}`).

This erratum is certified in exact rational arithmetic; deriving the sharpest possible theorem constant under full moving hypotheses is left to the complementary proof lane.

## 4. Exact PSD/Lyapunov contraction certificate (S3)

For the rational linear tail map `delta_{k+1}=M delta_k` (model-class instance of hypothesis `(L2)` with `F_k=M`, `Psi_k=0`),

```
M = [[1/2, 0,   0  ],
     [1/4, 1/2, 0  ],
     [0,   1/4, 1/2]]
```

solving `P - M^T P M = I` exactly over `Q` gives

```
P = [[503/324, 5/18, 1/27],
     [5/18,    41/27, 2/9 ],
     [1/27,    2/9,   4/3 ]].
```

Exact symmetric pivoted `LDL^T` yields positive pivots `[503/324, 19948/13581, 58384/44883]` for `P` and `[1, 1, 1]` for `Q=I`; residual is identically zero. With `delta=1/2`, `Q - delta P = I - P/2` is positive definite, so `M^T P M <= (1-delta)P` and `||M||_P <= rho = sqrt(1-delta) = sqrt(1/2) = 0.70710678... < 1`; the verifier checks the certified rational enclosure of `rho`. This is a machine-checkable PSD/Lyapunov certificate, not an actual-Wilson transfer map.

## 5. Exact Sturm/spectral neutral period-2 certificate (S4)

Companion matrix

```
M0 = [[0, 0, -1/2],
      [1, 0,  1  ],
      [0, 1,  1/2]]
```

has exact characteristic polynomial `p(x)=x^3 - x^2/2 - x + 1/2 = (1/2)(2x-1)(x^2-1)`, certified by exact Faddeev-LeVerrier computation and exact polynomial factorization `(2x-1)(x^2-1)=2p(x)`. The exact Sturm chain of `2p(x)=2x^3-x^2-2x+1` has 4 polynomials; sign-variation differences give exactly one root in each of `(-2,-1/2]`, `(-1/2,3/4]`, `(3/4,3/2]`, total 3 real roots. Exact evaluations give roots `-1, 1/2, 1`; hence spectral radius `1` with neutral eigenvalues `-1` and `1` and one contractive mode `1/2`.

Neutral obstruction: `v=(1,-3,2)` satisfies `M0 v = -v` exactly. For every symmetric `P`, `v^T(P-M0^T P M0)v = v^T P v - (M0 v)^T P (M0 v) = 0`; the verifier checks this identity on a basis of all symmetric 3x3 matrices. Hence no `P>0` can satisfy `P - M0^T P M0 > 0`: the period-2 neutral model is a machine-checkable separator between a bounded/periodic orbit and a strict Lyapunov contraction certificate.

## 6. Saturated transient and threshold certificates (S5-S6)

Offsets `d_k=2^{1-k}` (`c_{2,k}=B_L-d_k`, `B_eff=B_L` as `k->infinity`):

- exact partial sums `sum_{k<N}d_k = 4(1-2^{-N}) < 4`, verified exactly for `N=1..64` and by the geometric identity; averaged bound `(4/h)` and `4/1467` recorded;
- exact minimax `inf_B sup_{k>=0}|d_k-B| = 1` with minimizer `B=1` (the set includes `0,1,2`, so `max(|B|,|B-2|)>=1` and `B=1` attains `sup=1`); literal fixed-`B` pointwise `(E1)` fails for every `B` in this exact model class, while centering at `k=0` restores it;
- transient-layer threshold: `T32=(1+log 2)^32 in [20808020.9399082637684088..., 20808020.9399082637684090...]` (width `<10^-20`); `T32/200 ≈ 104040.1046995413188`. Since `log(C_{a,1}u_0)-log C_r-32 log(1+log U_*) <= 0` whenever `C_{a,1}/C_r <= T32/200` at `u_0=200, U_*>=2`, the ceiling argument is `<=0` and `k_*=0`.

## 7. Reproducibility and corruption tests

From the report directory (pure Python 3 stdlib, deterministic, no network):

```
python3 checks.py > checks.log 2>&1        # SUMMARY PASS=51 FAIL=0
python3 verify_certificates.py > verify.log 2>&1  # SUMMARY PASS=11 FAIL=0
```

`verify_certificates.py` loads only `certificates.json` and re-derives: all constant intervals from `pi/log/exp` rational enclosures; the `C_v` bracket and orderings; residual/symmetry/PD/delta/rho for the Lyapunov certificate; characteristic polynomial, factorization, Sturm chain, root counts, exact roots, neutral eigenvector, and the symmetric-basis obstruction; transient sums/minimax/averaged constant; and the `T32` threshold enclosure. Corruption tests mutate, one at a time: `pi` upper endpoint below lower; `C_v` `478/675 -> 479/675`; `P[0][0] + 1`; `delta=2`; Sturm chain coefficient `+1`; neutral eigenvector `(1,-3,2)->(1,-3,1)`; minimax `1->2`; averaged `4/1467->4/1468`; `T32` upper endpoint scaled by `9/10`; published `A_L(13)` altered. All ten corrupted packs are rejected with at least one exact-arithmetic error.

## 8. Limits, credits, and verdict

- **Unchanged OPEN:** every actual 4D SU(2) Wilson input (`(SI+)`, `(E1)`, L10, `B_eff<=B_L` / `=B_L`, transient centering for Wilson, named Smith/Balaban readings, `E`, `(I1)/(I2)`, UV transfer, mass gap). Nothing here is a Wilson theorem, counterexample, or top-tier/a candidate result.
- **Model/abstract scope:** the contraction/neutral matrices, saturated transient orbits, and test constants are finite-dimensional/scalar model-class objects certified exactly; they illustrate and test the hypotheses and constants, not actual Wilson dynamics.
- **Internal/external inputs:** seed reports on the moving-CFN equivalence, two-scale theorem, weighted forcing, scalar reduction, and errata; external credits are inherited unchanged (Smith Zenodo `24094979` CC-BY-4.0; Balaban DOIs; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal issues #8/#11; Alpoge-Sussman cite-only; others as listed in the seed reports). No unlicensed material was copied and no external source is used as proof input.
- **Verdict:** interval, PSD/Lyapunov, Sturm/spectral, and transient certificate components are **CERTIFIED** at exact-rational / model-class scope; the `C_v` displayed implication direction is an **ERRATUM** with corrected factor `25/16` and `C_v'=239/384` at the normalized test tuple; the certificate pack survives independent verification and all corruption tests; actual Wilson remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
