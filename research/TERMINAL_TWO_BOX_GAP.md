# Certified two-box gap brackets, terminal keeping, and corrected one-step RG-map marginal

## Integrator card

- **Exact claims / labels.**
  1. **Sharp two-box gap-bracket theorem (`PROVED`, positive trace-class transfer algebra).** For a positive trace-class transfer operator with normalized top eigenvalue `1`, time-`T0` excited weights `a_i=r_i^{T0}` (`s=sum a_i=e^X-1`, `q=sum a_i^2=e^Y-1`, `a_max=max a_i`) and thermal gap `gamma=-(1/T0)log a_max`,
     `q/s <= a_max <= sqrt(q)`, hence
     `-(1/(2T0)) log q <= gamma <= -(1/T0) log(q/s)`.
     The bracket width is exactly `(1/(2T0)) log(s^2/q) = (1/(2T0)) log m_eff`, with `m_eff=s^2/q>=1`; the endpoints are sharp in the closure of positive spectra. The exact worst-case gap-certification criteria are:
     - one box (`X` alone): `gamma>=b` for all spectra with given `s` iff `s <= e^{-bT0}`, i.e. `b <= b_X(X):=-(1/T0) log(e^X-1)`;
     - two boxes (`X,Y`): `gamma>=b` for all spectra with given `q` iff `q <= e^{-2bT0}`, i.e. `b <= b_two(Y):=-(1/(2T0)) log(e^Y-1)`.
     Since `q<=s^2`, `b_two-b_X=(1/(2T0))log(s^2/q)=` bracket width `>=0`, strictly positive whenever `m_eff>1`. Both criteria are sharp: violating the threshold permits an explicit spectrum with `gamma<b`.
  2. **Exact constants (`PROVED` certified intervals).** At the terminal trace threshold `X=c=1/8192`, the one-box maximal gap is `b_max(c)=-(1/T0)log(e^c-1)`, certified as `9.010852311502.../T0`; for `T0=2`, `b_max(c)=4.505426155751...`.
  3. **Certified 2D SU(2) Wilson torus two-box/gap computation (`PROVED` interval certificates; 2D model class only).** At `beta=69923/50000=1.39846`, `T0=2`, outward-rounded rational intervals certify
     `X in [1.220554879443810e-4, 1.220554879443810e-4] < 1/8192`,
     `Y=log(1+q) in [1.489917053670381e-8, 1.489917053670381e-8]`,
     `psi in [2.440960767182253e-4, 2.440960767182253e-4] > 1/4097`,
     `gamma_exact=-(1/T0)log a_max in [4.505490071703, 4.505490071703]`,
     enclosed by the two-box bracket `[4.505490071693, 4.505493258862]` of width `3.187e-6`, with `m_eff in [1.000012748756, 1.000012748756]`. A rational target `b=9010977/2000000=4.5054885` lies strictly between `b_X` and `b_two`: the one-box `X` criterion fails there while the two-box `q` criterion passes (`q_hi=1.489917064770e-8 < e^{-4b}=1.489926e-8`), giving a certified strict two-box-only gap certificate. A `T0=1..4` table at `beta=7/5` certifies all exact gaps inside their two-box brackets, all width identities, and `b_two>=b_X`. Certified sign-change brackets give `X<c, psi<1/4097` at `beta=1.39` and `X>c, psi>1/4096` at `beta=1.4`. No actual four-dimensional Wilson statement is made.
  4. **Exact one-step `b=2` RG-map marginal `E_c1` series reconciliation (`PROVED` exact `Fraction` arithmetic).** Independently recomputing the Bessel-ratio power series from the explicit connected-support monomial list through degree 22 reproduces the old mainline coefficients and the missing even-spin corrections:
     `beta^10: 509/1105920 -> 1153/2211840`, `beta^12: -165277/849346560 -> -185797/849346560`, `beta^14: 1515833/11890851840 -> 1692667/11890851840`, `beta^16: -3427667/11415217766400 -> +51396613/11415217766400` (sign flip), cost<=16 `beta^18: -2733896513/136982613196800 -> -3455397773/136982613196800`; Borel leading-log cost<=16 numerator `K: 8,372,560 -> 10,477,264` (missing `2,104,704`). The inherited `beta^8` mismatch arithmetic (`a_2=1/110592`, predicted `1/32768`, ratio `8/27`, mismatch `19/884736`) is exact and untouched by the `beta^10+` corrections. Partial cost<=16 `beta^20` values are recorded but are not full `beta^20` coefficients.
- **Scope.** Positive trace-class spectral algebra and exact terminal-gap criteria; certified rational-interval computation for the 2D SU(2) Wilson torus model class; exact finite strong-coupling series algebra for the one-step coarse marginal. **Actual 4D SU(2) Wilson `A_K`, `(CB0)`, `(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap and Clay remain `OPEN`.**
- **Constants.** `c=1/8192`; `tau=1/4097`; `2c-tau=1/16781312`; `c-tau/2=1/33562624`; `b_max(c)=9.010852311502.../T0`; witness `beta=69923/50000`, `T0=2`: `X=1.220554879443810e-4`, `Y=1.489917053670381e-8`, `psi=2.440960767182253e-4`, `gamma=4.505490071703`, `b_X=4.505486884524`, `b_two=4.505490071693`, width `3.187e-6`, `m_eff=1.000012748756`, strict two-box target `9010977/2000000`.
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log`, `certificate.json`.
- **Verification.** `checks.py` -> `checks.log`: **42 PASS / 0 FAIL** (exit 0), including section-by-section exact identities, interval containment, sharpness witnesses, series checks, and corruption/negative controls E1-E7.
- **One-line public summary.** The two terminal boxes sharpen the thermal-gap certificate from `-(1/T0)log(e^X-1)` to `-(1/(2T0))log(e^Y-1)` with exact sharp bracket width `(1/(2T0))log(s^2/q)`, certified on the 2D SU(2) Wilson torus, and the one-step coarse-marginal series is reconciled with the missing even-spin sector.
- **Opening exploited -> result -> ledger change.** Previous-wave work resolved the sharp two-box `(X,Y)` frontier for the `X` and `psi` targets and proved the abstract `(CB1)` obstruction, but left the "or has gap `>=b`" clause with only the one-box `X` threshold; the exact two-box gap frontier was never extracted, and an exact one-step marginal series erratum beyond `beta^8` had no independent reconciliation. Here: (i) the sharp two-box gap-bracket theorem and sharp one-/two-box criteria are proved and memory-checked; (ii) outward-rounded interval certificates evaluate the two boxes, gap bracket and strict two-box improvement on the 2D SU(2) Wilson torus; (iii) the corrected one-step marginal series through cost<=16 is independently recomputed. **Ledger change:** the constructive-RG terminal-landing item (`RG map A_K and terminal landing (CB0)/(CB1)`) gains the exact gap clause and a certified two-box gap certificate replacing the one-box-only gap threshold; the `A_K` one-step marginal series is pinned to its corrected values for terminal reference budgets. Actual-Wilson `A_K/(CB0)/(CB1)` remains `OPEN`.

---

## 1. Two-box gap-bracket theorem

### 1.1 Setup and statement

Let `A_f` be a positive gauge action on a four-dimensional torus with exact block pushforward `B` at block scale `L>=2`, `A_r=B^r A_f`, `A_K=B^K A_f`. Fix a terminal coarse time `T0>=1` and the two terminal boxes
`Lambda_1=(2T0)^3 x T0`, `Lambda_2=(2T0)^4`.
For a positive trace-class transfer operator on spatial side `2T0` with simple top eigenvalue normalized to `1` and excited transfer eigenvalues `r_i in (0,1)`, define time-`T0` excited weights `a_i=r_i^{T0}` and
`s := sum_i a_i`, `q := sum_i a_i^2`, `a_max := max_i a_i`, `gamma := -(1/T0) log a_max = -log r_2`.
The terminal two-box observables are
`X := log(1+s) = log Z_{Lambda_1} - T0 log lambda_1`,
`Y := log(1+q) = log Z_{Lambda_2} - 2T0 log lambda_1`,
`psi := 2X-Y`.

> **Theorem (sharp two-box gap bracket, `PROVED`).**
> (a) `q/s <= a_max <= sqrt(q)`.
> (b) Consequently `-(1/(2T0)) log q <= gamma <= -(1/T0) log(q/s)`. The bracket width is exactly
> `W := (1/(2T0)) log(s^2/q) = (1/(2T0)) log m_eff`, where `m_eff:=s^2/q>=1`.
> (c) The lower endpoint is approached by a spectrum with one weight `sqrt(q)` and dust of total weight tending to `0`; the upper endpoint is approached by `N` equal weights (`N->infinity`). Both inequalities are therefore sharp in the closure of positive spectra.
> (d) *(One-box gap criterion)* For fixed `s`, `gamma>=b` holds for every positive spectrum with this `s` iff `s<=e^{-bT0}`; equivalently the largest gap certifiable from box 1 alone is `b_X:=-(1/T0)log s = -(1/T0)log(e^X-1)`.
> *(Two-box gap criterion)* For fixed `q`, `gamma>=b` holds for every positive spectrum with this `q` iff `q<=e^{-2bT0}`; equivalently the largest gap certifiable from both boxes is `b_two:=-(1/(2T0))log q=-(1/(2T0))log(e^Y-1)`.
> (e) `b_two-b_X=(1/(2T0))log(s^2/q)=W>=0`, with strict inequality iff `m_eff>1`. At fixed `X`, when `q<=e^{-2bT0}` the two-box criterion allows `s` up to `sqrt(m_eff) e^{-bT0}` rather than `e^{-bT0}`.
> (f) For `X=c=1/8192`, `b_X(c)=-(1/T0)log(e^c-1)=9.010852311502.../T0`.

**Proof.** (a) Since `0<=a_i<=a_max`, `q=sum a_i^2 <= a_max sum a_i = a_max s`, so `q/s <= a_max`; and `a_max^2 <= sum a_i^2=q`, so `a_max <= sqrt(q)`. (b) Take `-(1/T0)log` of (a); since `log` is increasing and the negative factor reverses inequalities, `-(1/(2T0))log q <= -(1/T0)log a_max <= -(1/T0)log(q/s)`. The width is `-(1/T0)log(q/s)+(1/(2T0))log q = (1/(2T0))log(s^2/q)`. (c) For the lower endpoint take weights `(sqrt(q), epsilon_1,...)` with `sum epsilon ->0`; then `s->sqrt(q)` and `q/s->sqrt(q)=a_max`. For the upper endpoint take `N` equal weights; then `a_max=q/s=1/N` (and `sqrt(q)=1/sqrt(N)` is non-sharp there). (d) Sufficiency follows from `a_max<=s` (one box) and `a_max<=sqrt(q)` (two boxes). For sharpness of the one-box criterion: if `s>e^{-bT0}` and `s<=1`, take a single excited weight `a_1=s`; then `a_max=s>e^{-bT0}` so `gamma<b`. For sharpness of the two-box criterion: if `q>e^{-2bT0}` and `q<=1`, take one weight `sqrt(q)` plus dust of total weight `epsilon->0`; then `a_max=sqrt(q)>e^{-bT0}` so `gamma<b` while keeping `q` fixed. (e) Subtract the two threshold logarithms:
`b_two-b_X=-(1/(2T0))log q+(1/T0)log s=(1/(2T0))log(s^2/q)=W`. Since `q<=s^2`, `W>=0`, with equality iff `q=s^2` (one nonzero weight, `m_eff=1`). (f) Substitution `s=e^c-1`. QED.

### 1.2 Meaning for the `(CB0)/(CB1)` gap clause

The `X` box alone bounds `a_max` only through `s`: at `X=c` it certifies gap `<=9.0108523115.../T0` (attained in the worst case by one excited weight, since `(B_tun)` controls `X` not `m_eff`). The second box `Y` supplies `q`, giving the strictly better certificate `b_two` whenever the terminal spectrum has effective multiplicity `m_eff>1`. The two-box gain in certified gap is exactly half the log effective multiplicity per unit time, `W=(1/(2T0))log m_eff`. The theorem is purely spectral and does not supply the actual-Wilson coarse action, its class membership or its `T0`-uniform two-box bounds; those remain `OPEN`.

### 1.3 Machine-checked exact witnesses

`checks.py` §B verifies the bracket and width identity on exact rational spectra (T0=1,2), including:
- an earlier working report: weights `(1/4,1/8,1/8,1/8)`, `s=5/8`, `q=7/64`, `a_max=1/4`, exact `gamma=log4=1.386294361`, bracket `[1.106486467,1.742969305]`, width `0.636482837906`. At `b=1`, `s>e^{-1}` fails the one-box test while `q<e^{-2}` passes the two-box test.
- an earlier working report: weights `(3/8)`, `s=3/8>e^{-1}`, `gamma=0.980829253<1`: sharpness of the one-box criterion.
- an earlier working report: weights `(9/10,1/100,1/100)`, `q=0.8102>e^{-2}`, `a_max=0.9>e^{-1}`, `gamma=0.105360516<1`: sharpness of the two-box criterion.
- an earlier working report, an earlier working report: T0=2 witnesses verifying the bracket, width and containment of the exact interval `gamma`.

## 2. Certified 2D SU(2) Wilson torus computation

### 2.1 Exact torus formula and transfer weights

For 2D SU(2) Wilson theory on an `n x m` torus,
`Z_{n x m}(beta)=(2/beta)^{nm} sum_{d>=1} I_d(beta)^{nm}`.
Viewing `n=2T0` as the spatial ring and `m=T0` as time, the normalized transfer eigenvalues are `rho_d=(I_d(beta)/I_1(beta))^{2T0}`, and the excited time-`T0` weights are
`p_d=(I_{d+1}(beta)/I_1(beta))^{2T0^2}` (`d>=1`).
Hence `s=sum_{d>=1} p_d`, `q=sum_{d>=1} p_d^2`, `X=log(1+s)`, `Y=log(1+q)`, `psi=2X-Y`, `a_max=p_1`, `gamma_exact=-(1/T0)log a_max`. This is a 2D model class; it is not a 4D Wilson computation.

### 2.2 Interval method

`checks.py` implements exact-`Fraction` outward-rounded interval arithmetic at 200 bits (`down`/`up` to a fixed dyadic grid), interval `exp` by Taylor series with rigorous remainder, interval `log` by binary range reduction and atanh series, interval `sqrt` by integer square-root bracketing, and `I_n(beta)` by its positive Taylor series with rigorous geometric tail bound. For the omitted `d>D` Bessel modes, `I_m(beta) <= (beta/2)^m/m! exp((beta/2)^2)` gives a geometric majorant with ratio `(beta/2)/(D+3)`; at `D=14` the tails are `<1e-100` in all reported witness boxes. `checks.py` records `tail_s`, `tail_q` in `certificate.json`.

### 2.3 Witness at `beta=69923/50000`, `T0=2`

Certified enclosures (`checks.py` C1-C10):

| quantity | certified enclosure | consequence |
|---|---|---|
| `X` | `[1.220554879443810e-4, 1.220554879443810e-4]` | `< c=1/8192=1.220703125e-4` |
| `Y=log(1+q)` | `[1.489917053670381e-8, 1.489917053670381e-8]` | `q=e^Y-1` certified |
| `psi=2X-Y` | `[2.440960767182253e-4, 2.440960767182253e-4]` | `> tau=1/4097`, `<1/4096` |
| `gamma_exact` | `[4.505490071703, 4.505490071703]` | exact gap from `a_max=(I_2/I_1)^8` |
| two-box bracket | `[4.505490071693, 4.505493258862]` | contains exact gap; width `3.187e-6` |
| `b_X` (one-box) | `4.505486884524` | one-box max certifiable gap |
| `b_two` (two-box) | `4.505490071693` | two-box max certifiable gap |
| `m_eff=s^2/q` | `[1.000012748756, 1.000012748756]` | `b_two-b_X=(1/(2T0))log m_eff>0` |

Strict two-box-only certificate: at `b=9010977/2000000=4.5054885`, `b_X < b < b_two`; equivalently `s > e^{-bT0}=e^{-9.010977}` (one-box fails) while `q < e^{-2bT0}=e^{-18.021954}=1.489926e-8` (two-box passes, certified by `q_hi=1.489917064770e-8 < e^{-4b}=1.489926e-8`). Both the bracket theorem and this witness are in the 2D SU(2) torus model class only. The pair `X<c`, `psi>1/4097` independently reproduces the certified 2D model-class failure of the naive `X=>psi` threshold.

### 2.4 `T0=1..4` table at `beta=7/5`

All values are certified interval midpoints; each exact gap is enclosed by its two-box bracket and all width identities hold (`checks.py` C9):

| `T0` | `X` | `Y` | `psi` | `gamma_exact` | two-box bracket | `b_X` | width |
|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | `1.050530350e-1` | `1.106e-2` | `1.990492043e-1` | `2.250852097` | `[2.249585094,2.298866542]` | `2.200303647` | `4.93e-2` |
| 2 | `1.229831193e-4` | `1.513e-8` | `2.459511122e-4` | `4.501704194` | `[4.501704194,4.501707407]` | `4.501700980` | `3.21e-6` |
| 3 | `1.592964848e-9` | `2.538e-18` | `3.185929694e-9` | `6.752556291` | `[6.752556291,6.752556291]` | `6.752556291` | `6.93e-13` |
| 4 | `2.288114093e-16` | `5.235e-32` | `4.576228187e-16` | `9.003408387` | `[9.003408387,9.003408387]` | `9.003408387` | `4.26e-22` |

Certified sign-change brackets (`checks.py` C11): at `beta=1.39`, `X=1.170606e-4<c` and `psi=2.341075e-4<tau`; at `beta=1.4`, `X=1.229831e-4>c` and `psi=2.459511e-4>1/4096`.

## 3. Exact one-step `b=2` RG-map marginal `E_c1`

### 3.1 Formal series and checks

For the exact one-step block pushforward at block factor 2, the coarse fundamental-character marginal `E_c1` is expanded in the SU(2) character variables `rho_{n/2}=(n+1)I_{n+1}(beta)/I_1(beta)`. The old connected-support monomial list (`partial S=B0` only) is
`1/8 rho_{1/2}^4 + 1/8 rho_{1/2}^8 + 21/32 rho_{1/2}^{10} + 77/512 rho_{1/2}^{12} + 89/64 rho_{1/2}^{14} + 15007/4096 rho_{1/2}^{16} + 10/81 rho_{1/2}^4 rho_1^6 + 3/256 rho_{1/2}^{13} rho_{3/2}`.
The missing even-spin insertion sector contributes nine monomials:
`1/8 rho_{1/2}^8 rho_1 + 1/32 rho_{1/2}^{10} rho_1^2 + 9/32 rho_{1/2}^{12} rho_1 + 2/81 rho_{1/2}^4 rho_1^5 + 1/144 rho_{1/2}^{10} rho_1^3 + 7/48 rho_{1/2}^{12} rho_1^2 + 349/256 rho_{1/2}^{14} rho_1 + 1/108 rho_{1/2}^8 rho_1^4 + 2/81 rho_{1/2}^3 rho_1^5 rho_{3/2}`.

`checks.py` §D re-derives every `I_m(beta)/beta` series and quotient `rho_{n/2}` in exact `Fraction` arithmetic through degree 22 and verifies:

| power | old mainline | missing correction | corrected (connected universe) |
|---:|---|---|---|
| `beta^4` | `1/128` | `0` | `1/128` |
| `beta^6` | `-1/768` | `0` | `-1/768` |
| `beta^8` | `1/1536` | `0` | `1/1536` |
| `beta^10` | `509/1105920` | `+1/16384` | `1153/2211840` |
| `beta^12` | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| `beta^14` | `1515833/11890851840` | `+12631/849346560` | `1692667/11890851840` |
| `beta^16` | `-3427667/11415217766400` | `+65267/13589544960` | `+51396613/11415217766400` |
| `beta^18*` | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |

`*` cost<=16 contributions only; full `beta^18` also needs cost-18 insertions, and the recorded partial cost<=16 `beta^20` values in `certificate.json` are likewise not full coefficients. Borel leading-log numerator at cost<=16 is `K_old=8,372,560`, `K_missing=2,104,704`, `K_corrected=10,477,264`. The `beta^16` sign flip is certified (`old<0`, `corrected>0`).

### 3.2 Consequence for terminal reference budgets

The load-bearing `beta^8` mismatch `19/884736` (`a_2=1/110592`, Wilson-predicted `1/32768`, ratio `8/27`) uses only coefficients unaffected by the even-spin corrections and remains exact. All quantitative `beta^10+` terminal reference budgets must use the corrected connected-universe coefficients and the old `beta^18*`/Borel values must carry the cost<=16 qualifier; the old `beta^16<0` value is superseded. These are formal identities of analytic germs at `beta=0`; their radius of convergence and any actual 4D Wilson numerical consequence at crossover are not asserted.

## 4. Checks, corruption tests, and reproduction

Run from this directory with Python 3 (stdlib only):
```
python3 checks.py
```
It writes `checks.log` and `certificate.json`, prints every PASS/FAIL line, and exits 0 only if all pass. Captured result: **SUMMARY: PASS=42 FAIL=0 TOTAL=42**.

Check groups:
- **A (7 PASS):** exact terminal constants; interval `exp`/`log`/`sqrt` sanity; one-box gap threshold `b_max(c)=9.010852311502.../T0` at T0=1 and T0=2.
- **B (12 PASS):** exact rational bracket/sharpness witnesses report-report, width identity, one-box vs two-box strict improvement report, sharpness counterexamples earlier working reports, `m_eff` bound, `b_two-b_X=width`.
- **C (12 PASS):** 2D SU(2) Wilson torus witness boxes/bracket/m_eff, gap certificates at `b=4.5`, strict two-box-only witness at `b=9010977/2000000`, T0=1..4 table, sign-change brackets.
- **D (6 PASS):** old mainline series, missing corrections, corrected connected-universe series, sign flip, Borel `K`, inherited `beta^8` mismatch arithmetic.
- **E (7 PASS, corruption/negative controls):** tampered `psi<=1/4097` claim rejected; gap lower bound shifted by `+1e-6` fails exact-gap containment; dropping the Bessel tail shifts `X`/`psi` outside the certified enclosure; reversed criterion direction rejects report; sign-flipped `beta^10` correction fails corrected coefficient; dropping a missing monomial changes the correction series; wrong-beta `1.4` has `X>c` and `psi>1/4096`.

## 5. Ledger status change and remaining open frontier

- **Moved (terminal landing / RG map).** The two-box gap-bracket theorem and sharp one-/two-box gap criteria add the missing "or has gap `>=b`" computation to the two-box terminal frontier; the certified 2D SU(2) Wilson torus intervals supply explicit two-box/gap enclosures and a strict two-box-only witness; the exact one-step `b=2` marginal series is pinned to its corrected connected-universe values and Borel numerator.
- **Still `OPEN` for actual 4D SU(2) Wilson.** Actual-Wilson `A_K` class membership, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, the mass gap and Clay. The 2D SU(2) torus certificates do not imply four-dimensional statements; the one-step series is a formal strong-coupling germ, not a crossover estimate. Missing cost-18 insertions, disconnected closed odd components of area>=8, full `beta^20`/Borel cancellation and the actual terminal reference class remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
