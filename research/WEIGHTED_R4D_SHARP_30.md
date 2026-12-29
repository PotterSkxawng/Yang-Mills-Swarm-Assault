# earlier report - Campaign C21 Computation/Certification 2 (E2): Weighted two-level `(R_4^D)` constant is 30, not 11.3249

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) **`COUNTEREXAMPLE` / `ERRATUM` (abstract positive-partition class):** the constant `C_D^*=11.324910344148...` is the sharp `(R_4^D)` constant only for the restricted equal-weight two-state family `Z_r(S)=e^{(F_0+x_r)S^4}2cosh(x_rS^4)`; it is **not** a universal two-level/tower `(R_4^D)` constant. Allowing the positive spectral weight `A>0` in `Z_r(S)=e^{(F_0+x_r)S^4}+A e^{(F_0-x_r)S^4}`, the explicit rational witness `A=2,y=1` gives limit ratio `C(2,1)=12.646468070471518...>11.324910344148098` (certified rational interval). (2) **`PROVED` (two-level weighted towers, abstract positive-partition class):** the exact sharp `(R_4^D)` constant over all weighted two-level towers is `30`. Upper bound: for every `A>0,y>0`, `|C(A,y)|<30`; lower bound: the admissible sequence `A=15e^t, y=t/2` has `C=30+2(15log15-16log16)/t+o(1/t)->30`. Thus `11.3249...` is replaced by `30` as the sharp constant for the weighted two-level class (the crude universal triangle bound `32` is not sharp). (3) **`CERTIFIED` rational interval computation:** `A=1` at `y=300818152089899/10^15` gives `C in [11.324910344148058...,11.324910344148058...]`, overlapping the certified bracket `[11.324910344148021,11.324910344148098]` of the equal-weight family; `C(1,1)=8.366359531711632...` reproduces the exact inherited fixed-lag defect limit `J+g(16)` (consistency check). (`checks.log`: **8 PASS / 0 FAIL**; `corrupt.log`: **15 PASS / 0 FAIL**.) |
| **Scope** | Exact finite-dimensional/sequence algebra in the abstract positive-partition class: `Z_r>0`, `F_r=lim_{S->inf}S^{-4}\log Z_r`, `G_r=\log Z_r-F_rS^4=o(S^4)`, `rho_{N,K}=G_N-G_K`, `D_r=16\log Z_r(S)-\log Z_r(2S)`, `(R_4^D)` ratio `sup_{N>=K,S>0}|D_N(S)-D_K(S)|/(S^4x_K)`. Every new result is abstract/model-class only; **actual 4D SU(2) Wilson `(R_p)` p<4, log-defect bounds, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, mass gap and Clay remain `OPEN`.** No actual-Wilson theorem or counterexample is claimed. |
| **Exact constants** | `C_D^*=11.3249103441480587...` (equal-weight `A=1` family; earlier report/earlier report); bracket `[11324910344148021/10^15, 11324910344148098/10^15]`; counterexample `C(2,1)=12.6464680704715186...`; certified table `C(3,1)>15`, `C(8,1)>21`, `C(100,1)>26`, `C(2226,5/2)>28`; sharp weighted two-level constant `30`; `15log15-16log16=-3.7406...<0`; `C(1,1)=8.3663595317116323...=J+g(16)`; `y*=300818152089899/10^15`. |
| **Files** | `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py` (pure stdlib fixed-point rational interval arithmetic, deterministic), `checks.log` (`SUMMARY: PASS=8 FAIL=0`), `corrupt.py`, `corrupt.log` (`CORRUPTION SUMMARY: PASS=15 FAIL=0 total=15`). |
| **One-line public summary** | The `11.3249...` two-state `(R_4^D)` constant is only the equal-weight case; the exact sharp constant over weighted two-level positive towers is `30`, with an explicit rational witness `A=2,y=1` giving `12.6464...>11.3249...`, machine-checkable rational interval certificates, and 15/15 corruption tests rejected. |
| **Opening exploited** | report C15 repair-chain benchmark `C_D^*=11.324910344148...` (earlier report Thm 2(3), repeated in earlier report/288/292 and the C15 dossier) is computed for the equal-weight `2cosh` family only. The abstract positive-partition class of the bridge admits arbitrary positive weight `A`; the missing parameter changes the sharp `(R_4^D)` constant from `11.3249...` to `30`. |
| **Ledger item moved** | **C21-L2** (primary per mission/LANES): explicit counterexample to the universal reading of the inherited `C_D^*=11.3249...` bridge constant and exact sharp weighted two-level replacement `30` with certified certificates/corruption tests; also relevant to **C21-L6** (defect-bridge constant sweep, since `LEDGER.md` row C21-L6 prints lane earlier report while LANES assigns C21-L2). Actual-Wilson targets remain `OPEN`. |

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** The report C15 repair chain distributes the "sharp two-state `(R_4^D)` constant `C_D^*=11.324910344148...`" (earlier report Theorem 2(3), verified to 15 digits by earlier report's rational root certificate) as a load-bearing `(R_0)/(R_4^D)` bridge benchmark. That computation sets `c=x_N/x_K in [0,1]` and maximizes over `y>0` for the equal-weight family
`Z_r(S)=e^{(F_0+x_r)S^4}2cosh(x_rS^4)`, equivalently `G_r(S)=log(1+e^{-2x_rS^4})` after correcting the pressure to `F_r=F_0+x_r` (earlier report E1). The value `11.3249...` is correct inside that restricted family, but the abstract positive-partition class used by the bridge (`Z_r>0`, pressure exists, `G_r=o(S^4)`) admits a general positive spectral weight `A>0` between the two levels.

**Result (counterexample).** For the weighted two-level positive tower
\[
Z_r(S)=\exp\!\big((F_0+x_r)S^4\big)+A\exp\!\big((F_0-x_r)S^4\big),\qquad A>0,\ x_r\downarrow0,
\]
we have `F_r=F_0+x_r` and `G_r(S)=log(1+A e^{-2x_rS^4})`. With `y=x_K S^4`, taking `N->infinity` (`c=x_N/x_K->0`) gives the exact `(R_4^D)` ratio
\[
C(A,y):=\frac{15\log(1+A)-16\log(1+A e^{-2y})+\log(1+A e^{-32y})}{y}.
\]
At `A=2,y=1`, certified rational interval arithmetic gives `C(2,1) in [12.646468070471518, 12.646468070471519]`, strictly above the upper endpoint `11.324910344148098` of the inherited bracket. Thus `C_D^*=11.3249...` is not a valid universal `(R_4^D)` constant even for positive towers with only two spectral levels. The explicit tower `Z_r(S)=e^{x_rS^4}+2e^{-x_rS^4}` (with say `x_r=3^{-r}`, `K` fixed, `S=(1/x_K)^{1/4}`) attains this ratio as `N->infinity`.

**Result (sharp replacement 30).** Over all weighted two-level towers the exact sharp `(R_4^D)` constant is **30** (Section 3): `|C(A,y)|<30` for every `A>0,y>0`, and `sup_{A>0,y>0}C(A,y)=30` approached by `A=15e^t, y=t/2` as `t->infinity`. The inherited crude universal bound `32` (earlier report) is therefore not sharp; the true weighted two-level value is `30`.

**Ledger status change.** C21-L2 moves from an open sweep target to: `COUNTEREXAMPLE`/`ERRATUM` delivered against the universal reading of `C_D^*=11.3249...`, plus `PROVED` exact sharp weighted two-level constant `30`, plus certified rational interval log (`8 PASS/0 FAIL`) and corruption test log (`15 PASS/0 FAIL`). The equal-weight `A=1` theorem of earlier report/earlier report stands unchanged in its exact scope. Actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 2. Weighted two-level towers and exact `(R_4^D)` response

Let `Z_r(S)>0` be a positive canonical partition family with pressure `F_r=lim_{S->inf}S^{-4}\log Z_r` and `G_r(S)=\log Z_r(S)-F_rS^4=o(S^4)`. For `q=2` (`S->2S`),
`D_r(S)=16\log Z_r(S)-\log Z_r(2S)=16G_r(S)-G_r(2S)` because `16F_rS^4-F_r(2S)^4=0`.
For `N>=K`, `rho_{N,K}=G_N-G_K`, and `D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S)`.
The `(R_4^D)` constant of a tower is `sup_{N>=K,S>0}|D_N(S)-D_K(S)|/(S^4x_K)`.

Take `Z_r(S)=e^{(F_0+x_r)S^4}+A e^{(F_0-x_r)S^4}` with `A>0` fixed independent of `r` and `x_r>0`, `x_r\downarrow0`. Then
\[
\log Z_r(S)=(F_0+x_r)S^4+\log\!\big(1+A e^{-2x_rS^4}\big),
\]
so `F_r=F_0+x_r` (since `x_r>0` and the logarithm is bounded) and `G_r(S)=\log(1+A e^{-2x_rS^4})`.
For fixed `K` and `S` with `y=x_KS^4>0`, as `N->infinity`, `x_N->0` and `c=x_N/x_K->0`, hence `G_N(S)->log(1+A)` and `G_N(2S)->log(1+A)`. Therefore
\[
\lim_{N\to\infty}\frac{D_N(S)-D_K(S)}{S^4x_K}
=\frac{16[\log(1+A)-\log(1+Ae^{-2y})]-[\log(1+A)-\log(1+Ae^{-32y})]}{y}
=C(A,y).
\]
For any `A>0` and any `y>0` we can select `S=(y/x_K)^{1/4}`, so the tower's `(R_4^D)` constant is at least `|C(A,y)|` (and for `A=2,y=1`, `C(2,1)>0`). This proves the explicit counterexample and also reduces the exact weighted two-level sharp constant to `sup_{A,y>0}|C(A,y)|`.

---

## 3. Exact sharp weighted two-level constant 30

Put `t=2y>0`, `s=\log A`, `f(u)=\log(1+e^u)`. Then `f'(u)=e^u/(1+e^u)\in(0,1)` and `f` is strictly increasing, and
\[
C(A,y)=\frac{2}{t}\,F(s,t),\qquad
F(s,t)=15f(s)-16f(s-t)+f(s-16t)
=15[f(s)-f(s-t)]+\big[f(s-16t)-f(s-t)\big].
\]

**Upper bound (`PROVED`).** The first bracket satisfies `0<f(s)-f(s-t)<t` because `0<f'<1`; the second satisfies `-15t<f(s-16t)-f(s-t)<0` because `f` is increasing and `0<f'<1` over an interval of length `15t`. Hence `-15t<F(s,t)<15t` for every `s in R`, `t>0`, so `|C(A,y)|<30`.

**Sharpness (`PROVED`).** Take the admissible sequence `A=15e^t` (i.e. `s=t+\log15`) and `y=t/2` with `t->infinity`. Then `s-t=\log15` and `s-16t=\log15-15t`, so
\[
C(15e^t,t/2)=\frac{2}{t}\big[15\log(1+15e^t)-16\log16+\log(1+15e^{-15t})\big]
=30+\frac{2(15\log15-16\log16)}{t}+o(1/t)\longrightarrow 30,
\]
since `15\log15-16\log16=-3.7406...<0` (approach from below, no attainment at finite `A,y`). Thus `sup_{A>0,y>0}C(A,y)=30` and the exact sharp `(R_4^D)` constant for weighted two-level towers is `30`.

**Consistency with the inherited equal-weight theorem (`CERTIFIED`).** Setting `A=1` gives `C(1,y)=[15\log2-16\log(1+e^{-2y})+\log(1+e^{-32y})]/y`, exactly the earlier report `c=0` objective `N(y)/y`. At `y=300818152089899/10^15` our rational interval computation gives `C(1,y) in [11.324910344148058,11.324910344148058]` (70-digit fixed point, printed to 18 decimals), which overlaps earlier report's certified bracket `[11.324910344148021,11.324910344148098]`. Also `C(1,1)=8.366359531711632...` matches the inherited fixed-lag defect limit `J+g(16)=8.366359531711632...` (earlier report §2.4). The equal-weight `A=1` value `11.3249...` therefore survives as the `A=1` member only; it is not the sharp constant over weighted two-level towers.

---

## 4. Certified computation and corruption tests

All arithmetic in `checks.py` uses deterministic 70-decimal fixed-point integer intervals (`SCALE=10^70`) with outward floor/ceil rounding. `exp` uses nonnegative Taylor series with geometric tail bound; `log(1+u)` uses `log(1+u)=log w` via binary reduction `w=2^k r`, `r in [1,2)`, and the all-positive `2 atanh((r-1)/(r+1))` series with geometric tail; `log2=2 atanh(1/3)` is certified once. No floating-point value enters any comparison.

`checks.py` builds and re-verifies 8 certificates:

| # | certificate | result |
|---|---|---|
| 1 | equal-weight `A=1`, `y=300818152089899/10^15`, overlaps earlier report bracket | `PASS` |
| 2 | counterexample `A=2,y=1`: `C=12.646468070471518... > 11.324910344148098` | `PASS` |
| 3 | witness `A=3,y=1`: `C=15.342368154188298... > 15` | `PASS` |
| 4 | witness `A=8,y=1`: `C=21.219862838177377... > 21` | `PASS` |
| 5 | witness `A=100,y=1`: `C=26.403475298819220... > 26` | `PASS` |
| 6 | witness `A=2226,y=5/2`: `C=28.506428195335717... > 28` | `PASS` |
| 7 | sharp upper bound 30 on 7 rational grid points: all upper endpoints `<30`; one witness `>28` | `PASS` |
| 8 | control `A=1,y=1`: `C=8.366359531711632... > 8` (matches `J+g(16)`) | `PASS` |

`checks.log`: `SUMMARY: PASS=8 FAIL=0`.

`corrupt.py` applies 15 one-at-a-time mutations: perturbed stored lower/upper endpoints, impossible threshold, criterion overclaim, `A=1` at `y=1` or at `y*` claimed above `11.3249...`, zero weight/zero `y`, sharp constant mislabelled 31 or 29, too few grid witnesses, tampered grid endpoints, equal-weight certificate with `A=2`, and unknown certificate type. All 15 mutants are rejected by `verify_cert`; `corrupt.log`: `CORRUPTION SUMMARY: PASS=15 FAIL=0 total=15`.

---

## 5. Scope, errata/adjudications, consumers, open leaves

- **Standing inherited result:** earlier report Theorem 2(3) and earlier report's rational bracket for the **equal-weight** two-state family `Z_r=e^{(F_0+x_r)S^4}2cosh(x_rS^4)` (`A=1`) are correct; our computation reproduces the bracket and the `J+g(16)` control value.
- **Erratum / qualification (abstract positive-partition class):** statements that call `C_D^*=11.324910344148...` the "sharp two-state `(R_4^D)` constant" without restricting to `A=1` are false when read over all positive two-level towers. The missing weight parameter `A>0` changes the sharp value to `30`; the explicit witness `A=2,y=1` gives `12.646468...>11.3249...`. Any consumer using `11.3249...` as a universal `(R_4^D)` benchmark should use `30` for the weighted two-level class (and retain `32` only as the non-sharp generic triangle bound unless a larger multi-level/multi-state universal constant is proved).
- **Open leaf:** whether general positive towers with three or more spectral levels (or arbitrary non-two-level `G_r`) can exceed `30` remains `OPEN`; `30` is exact for weighted two-level towers. Actual 4D SU(2) Wilson `(R_p)` p<4, log-defect bounds, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, mass gap and Clay remain `OPEN`.
- **Consumers:** earlier report Chief (C21 verdict card), earlier report Deputy, C21-L2/C21-L6 ledger, C15 `(R_4^D)` bridge users, report live ledger; public research note.

---

## 6. Reproduce

From `[redacted]/yang-mills`:

```sh
python3 the working archive report/checks.py > the working archive report/checks.log
python3 the working archive report/corrupt.py > the working archive report/corrupt.log
```

Final status line: universal reading of equal-weight `C_D^*=11.324910344148...` is **COUNTEREXAMINED** (`C(2,1)=12.646468...`); exact sharp constant for weighted two-level towers is **PROVED = 30**; the equal-weight `A=1` theorem stands; actual 4D SU(2) Wilson remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
