# Certified exact arithmetic and interval table for six bridge constants: zero-coupling plaquette anchors, strong-coupling margin, moving-CFN polylog factors, and C15/C20/C01 thresholds

## Integrator card

- **Exact claims and labels:**
  1. **`PROVED` / certified exact finite computation (actual 4D SU(2) Wilson at `beta_W=0` only).** Independent 4D-torus brute force at `n=2,3,4,5`, `L=2n+4` gives plaquette 3-link-base anchor counts `32,135,384,875 = n^3(n+2)` and the miscounted 4-vertex-corner counts `36,144,400,900 = n^2(n+1)^2`; exact ratios `1+2/n < (1+1/n)^2` with gap `1/n^2`. At `n=2`, `E_2(f)/Var=2<9/4` is the explicit counterexample; `1+2/n` is sharp, and all-tori zero-coupling `varpi_0=1+2/n_0` is retained with `1<varpi_0<(1+1/n_0)^2` for finite `n_0>=2`. Cross-checks: 1D interval-union counts `n+1` for `n=1..12`; T-eigenvalue `1+2/n'` at `(M,n')=(4,2),(8,2),(8,4),(16,8)`.
  2. **`PROVED` / certified exact rational arithmetic + Bessel interval envelope (strong-coupling conditional certificate, not actual-Wilson positive coupling).** Exact decimal-arithmetic version chain: v1 `1.009310013e-6`; v2 exact `1.007758617055e-6` (total `0.014998992241382945`); v3 `1.007628277e-6`; canonical v4 `1.007627279593e-6` (exact decimal `1.007627280e-6`, total `0.014998992372720`). Independent Bessel enclosures give `R_n11 = 4x^12*4800 + 4x^16*39321600 = 7.281583584293e-6` (width `<3e-50`). The stale margin `8.289342201e-6` is killed; canonical window is `1.007627279593e-6 > 0` (conditional on the late shell magnitudes inherited from the referee/source chain, not re-derived here).
  3. **`PROVED` exact polynomial identity + certified rational interval values (abstract bridge).** `P_M(t)=sum_{k=0}^M (M!/k!)t^k` satisfies `P_M'(t)-P_M(t)=-t^M` identically (coefficient arrays checked `M=0..9,20,32,40`); `P_0=1`; `P_M(t)>1` for `M>=1,t>1`. Certified: `log10 P_20(1+ln 10^16.123753) in (31.9258712123078, 31.9258712123079)`, `log10 P_32(1+ln 10^29.793447) in (59.2223787354730, 59.2223787354731)`, `log10(P_32/2) ~ 58.92134874`; currency gap `13.669694` decades.
  4. **`PROVED` exact rational + certified log interval (C15/C20 constants).** `delta_10^max = (25/1708)(3416/3425)^1024 = 9.892662648327e-4 = 8.104069 c > c`; repaired `delta_11^max = 6.686121378e-5 = 0.547727 c < c`; `ln(3425/3416)` certified in `(0.0026311957878651825, 0.0026311957878651827)`; one-sided witness `D=-1` passes `D<2/137` but fails `|D|<2/137`; `delta_10^max < x_*` certified bracket.
  5. **`PROVED` certified intervals (C10/C15 constants).** `delta=e^{1/8192}-1` enclosed to width `2.25e-51`; `eps_c=ln(1+delta^2) in (1.490298020173458, 1.490298020173459)e-8`; `slack=(2c-eps_c)-1/4097 = 4.468711621027e-8 > 0`; `budget=2/8192-1/4097=1/16781312`; `q=1/(e^{2/2055}-1) in (1027.000081102, 1027.000081104)`; `15 ln(1028/1027)-2/137 in (1.1522974029e-9, 1.1522974030e-9) >0`; `2/137-15 ln(1029/1028) in (1.419286189e-5, 1.419286190e-5) >0`; rank-2 margin `201277441/4504149265747968 = 4.468711606221e-8` matches certified slack to `1.48e-16`; `a_*=9.0108523115021573`, `Phi_*(1/8192)=2.794252352322495e-5 < 2/137`, certified root bracket `x_* in (0.002711571818314233, 0.002711571818314237)`, and `8(32/63)^(19/2)/(2/137)=0.878962<1`.
  6. **`PROVED` independent rational-interval replay of a fixed-slice actual-Wilson certificate:** `x_1(19/100) in [0.051775247888999412, 0.051775247889001445]`, `X_1 > 403.26 c`; `x_2(1/6) ~ 0.000706229086006315`, `X_2 > 5.781 c`; global `T>=3` two-sided certificate-class no-go bounds all `<delta_lo`; PSD witness `Tr/lambda_max=5/4`; beta=1 `Q=2.13602683409403976`; multiplicities `1,3,6,5` total `15`.
- **Scope.** Exact arithmetic/interval and finite combinatorics only. Claim 1 is an actual 4D SU(2) Wilson statement **at `beta_W=0` product Haar only**. Claim 2 is a fixed-strong-coupling conditional certificate. Claims 3-5 are algebra/constants supporting conditional chains. The fixed-slice replay is fixed-slice actual Wilson only (not moving box). All positive-coupling actual-Wilson targets - moving-box trace bound, principal-box limits, existence, `(H2)`, mass gap, continuum, Clay - remain `OPEN`.
- **Constants.** `n=2` anchors `32` vs `36`, ratio `2<9/4`; `R_n11=7.281583584293e-6`; margins v1..v4 `1.009310013e-6 / 1.007758617e-6 / 1.007628277e-6 / 1.007627279593e-6`; `log10P20=31.9258712123078`, `log10P32=59.2223787354730`; `d10=9.892662648327e-4=8.104069c`, `d11=6.686121378e-5=0.547727c`, `ln(3425/3416)=0.0026311957878651826`; `eps_c=1.4902980201734589e-8`, `slack=4.468711621027e-8`, `budget=1/16781312`, `q=1027.000081103`; `a_*=9.0108523115021573`, `Phi_*=2.794252352322495e-5`, `x_* in [0.002711571818314233,0.002711571818314237]`, `8(32/63)^(19/2)/(2/137)=0.878962`.
- **One-line summary:** An independent exact-rational interval certifier confirms the zero-coupling `1+2/n` plaquette-anchor counterexample, the canonical strong-coupling v4 margin and Bessel `R_n11` envelope, the `P_M` polylog identity and factors, the C15/C20/C01 thresholds, and fixed-slice Wilson ceilings, with four minor errata and 19 corruption controls.
- **Opening exploited.** Exact-table lane assignment for six load-bearing constants; prior arithmetic, fixed-slice certificate and version-chain currency conflict.
- **Result delivered.** Complete certified exact table with deterministic logs and corruption controls.

---

## 1. Method (certified interval arithmetic, no floating point in any inequality)

Every endpoint is an exact rational; all interval operations round **outward** to the decimal grid `10^-70` so composed Horner/Taylor expressions keep bounded denominators while preserving enclosures. Floats appear only in printed diagnostics.

- **`ln`:** range-reduce to `[1,2)` by exact powers of 2; `2 atanh((y-1)/(y+1))` positive term series with explicit remainder `<= 2 y^{2j+3}/((2j+3)(1-y^2))` until `<10^-45`.
- **`exp`:** positive Taylor sum with monotone lower/upper evaluation and tail `t_k r/(1-r)`; negative exponents via reciprocal.
- **Bessel:** `I_nu(beta)=sum (beta/2)^{nu+2k}/(k!(nu+k)!)`; positive-term interval enclosure with geometric tail, relative tail `<10^-45`.
- **`S_T/x_T`:** exact finite `dim_3(n)` multiplicities through `N=8` plus certified product tail `A_T^3 - A_{T,fin}^3` with `A_T` geometric tail; factor `e^{-6 beta T}` interval.
- **Combinatorics:** 4D brute force enumerates all cube starts hitting a support set; 1D coordinate-union counts verify the `n+1` factor.

## 2. Certified results

### 2.1 Plaquette anchor counterexample and corrected constant (zero coupling)

| `n` | `L=2n+4` | 3-base anchors `n^3(n+2)` | 4-corner anchors `n^2(n+1)^2` | `1+2/n` | `(1+1/n)^2` | gap |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 8 | 32 | 36 | 2 | 9/4 | 1/4 |
| 3 | 10 | 135 | 144 | 5/3 | 16/9 | 1/9 |
| 4 | 12 | 384 | 400 | 3/2 | 25/16 | 1/16 |
| 5 | 14 | 875 | 900 | 7/5 | 36/25 | 1/25 |

`f=Re Tr U_p` has `Var=1`; `E_n(f)/Var=N_3(n)/n^4=1+2/n`; at `n=2`, `2<9/4`. T-eigenvalues reproduce `1+2/n'` (`32,32,384,5120` hits at `(4,2),(8,2),(8,4),(16,8)`). For all finite `n_0>=2`, `1<1+2/n_0<(1+1/n_0)^2`; both limits are `1`; `varpi_0=1` is not attained at finite `n_0`.

### 2.2 Strong-coupling margin version chain (conditional)

Exact decimal arithmetic: v2 exact `0.014991710657798652 + 0.000007281583584292996 = 0.014998992241382945`, margin `1.007758617055e-6`; v3 margin `1.007628277e-6`; v4 canonical total `0.014998992372720`, exact decimal margin `1.007627280e-6` (quoted `1.007627279593e-6`); `v3-v2=1.303401e-10`; `v4-v3=9.97e-13`; exact `v2-v1=1.551395945e-9` = caps16/18 total. Independent Bessel envelope gives `R_n11=7.281583584293e-6` width `2.59e-50`; with `1e-12` rounding headroom margin `1.007757416e-6>0`. Canonical kill radius v4 `1.007627279593e-6`; `stale/v4=8.226596`.

### 2.3 Moving-CFN polylog

`P_M'(t)-P_M(t)=-t^M` exact for `M=0..9,20,32,40`; `P_0=1`; `P_M(t)>1` for `M>=1,t>1`. `log10 P_20 in (31.9258712123078, 31.9258712123079)`; `log10 P_32 in (59.2223787354730, 59.2223787354731)`; `log10(P_32/2) in (58.9213487398090, 58.9213487398091)`.

### 2.4 C15/C20/C01 thresholds

`delta_10^max=(25/1708)(3416/3425)^1024=0.000989266264833...` (`8.104069c>c`, and `<x_*`); `delta_11^max=6.686121378e-5<c`; `ln(3425/3416) in (0.0026311957878651825,0.0026311957878651827)`; `D=-1` one-sided witness; `delta=e^{1/8192}-1` width `2.247e-51`; `eps_c=1.4902980201734589e-8`; `slack=4.468711621027e-8`; `budget=1/16781312`; `q=1027.000081103`; C15 margins `1.152297403e-9` and `1.41928619e-5` both positive; rank-2 margin `201277441/4504149265747968` matches slack to `1.48e-16`; C01 `a_*=9.0108523115021573`, `Phi_*=2.794252352322495e-5<2/137`, `x_*` bracket, `8(32/63)^(19/2)/(2/137)=0.878962`.

### 2.5 Independent fixed-slice Wilson replay

`x_1(19/100) in [0.051775247888999412,0.051775247889001445]`, `X_1 > 0.0492265319923783 > 403.26c`; `x_2(1/6) > 7/10000`, `X_2 > 0.000705730678474289 > 5.781c`; `T>=3` no-go range bounds `1/(2160 e^3)=2.304956869e-5`, `(U^3-1)/e^{9.36}=8.785276422e-5`, `4096/e^{36}=9.500765513e-13`, all `<delta_lo`; PSD witness `Tr/lambda_max=5/4`; `Q=2.13602683409403976`; multiplicities `1,3,6,5`.

## 3. Errata

| ID | Source | Printed | Certified correction | Impact |
|---|---|---|---|---|
| E1 | prior arithmetic report | `log(3425/3416)=0.002631195787865213` | certified `0.0026311957878651826...` (diff `3.06e-17`) | cosmetic rounding |
| E2a | fixed-slice certificate | `Q in (2.13602683409404, 2.13602683409405)` | true `Q=2.13602683409403975786`; certified `(2.13602683409403, 2.136026834094041)` | rounded lower endpoint misstated as strict bound |
| E2b | fixed-slice certificate Range I | intermediate `1/(216 e^3)` | should read `1/(2160 e^3)`; final bound `1/43200` stands | text typo only |
| E3 | strong-coupling margin report | margin `1.007758416e-6`; caps delta `1.551597e-9` | exact v2 margin `1.007758617e-6` (2.01e-13 rounded-input carry); exact `v2-v1=1.551395945e-9`; canonical v4 margin `1.007627279593e-6` | quote v4; stale kill unchanged |

## 4. Corruption controls (19/19 passed)

Confirmed rejection of: four-corner support swap (`32->36`, ratio `9/4`), n=2 old bound test, raised delta cutoff, Bessel truncation `N=0`, corrupted `beta=1/100`, swapped interval endpoints, stale<=corrected margin claim, shell equal to kill radius, wrong C15 log inequality, mutated `P_20` coefficient, `M=20` polynomial at `M=32` threshold, Range I typo `1/(216 e^3)`, one-sided `D=-1`, `q=1027` rounding, false Range I `>delta_lo`, printed 18-digit `ln` outside certified interval, `2c-eps_c<1/4096`, multiplicity `5->4` in Q, and corrupted margin target `2e-9`.

## 5. Scope

The certifier proves exact arithmetic/interval facts only; it does not reprove the underlying ANOVA/Poincare theorem, the strong-coupling polymer expansion or omitted-shell bounds, or the two-sided fixed-slice inequality (cited premises). The strong-coupling row remains conditional on named late shell magnitudes; the zero-coupling rows are valid at `beta_W=0` only; no positive-coupling 4D SU(2) Wilson theorem is claimed. All actual-Wilson positive-coupling targets remain `OPEN`.

## 6. Credits

Prior-wave arithmetic and kill/retain reports, product-Haar anchor computation, exact-Fraction margin replay, fixed-slice interval certifier, canonical version-chain referee triage; standard external mathematics only (Taylor/atanh series, modified Bessel positive series, ANOVA, Sylvester).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
