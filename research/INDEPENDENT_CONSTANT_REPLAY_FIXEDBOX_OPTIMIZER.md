# Independent rational/interval replay of headline constants and exact computations in the fixed-box window and finite-horizon optimizer reports

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact rational/interval replay): 129 independent checks on 60+ headline constants and exact identities - base threshold constants `c=1/8192`, `delta=e^c-1`, `a_*=ln(1/delta)`, `pi`, `c_1=11/(3*pi^2)`, `Phi_MAC(c)`, `Phi_*(c)` and their `2/137` roots; flux-sector calibration `eta_*=e^(1/2055)-1`, `C_opt=1/eta_*`, `1/(e^(2/2055)-1)`; exact rational coherence/star/Krawtchouk identities; fixed-box threshold `V_T`, witnesses, exact `beta_crit(T)` root brackets for `T=3,4,5,10,100,1000`, and exact `T_max^sharp`, `T_max^report` integers for `beta=264,10^4,10^6,10^12,10^20,10^100`; finite-horizon `n^-2` optimizer exact values `Phi_1..Phi_4`, `Phi_5..Phi_10`, infinite limit/bracket, thresholds `K_1^(k,2)` for `k=1..10`, `K_1**` and `c_inf` brackets, `K_1=1/16` calibration exact values and limits, benchmark counterexample `K_1=11/5,k=2` (`q_2(1)=2684/2821`, `Phi_2(1)=621/5642`, exact gap `>1.15e-4`), and the benchmark `p=1` optimizer `m*=1.400063625...`, `Gamma=6.587885199773...`, `Phi=0.063245731872...`, consumer gaps. **`ERRATA` (display-only, 21 printed endpoints):** (E1) all six rounded `beta_crit` decimals in the fixed-box window report are float64 print artifacts outside the certified rational root brackets, with offsets from `1.94e-11` (`T=3`) to `0.484` (`T=1000`); (E2) 15 displayed consumer gap-bracket upper endpoints in the finite-horizon optimizer report are rounded down below the true values. No core algebraic/interval claim fails; internal exact certificates remain sound. |
| Scope | Exact finite rational/algebraic identities, outward-rounded interval enclosures, and report-display fidelity. Nothing here is an actual 4D SU(2) Wilson theorem; no finite/model/conditional result is promoted to actual Wilson dynamics. All actual-Wilson inputs and dynamical achievements remain `OPEN`. |
| Constants | See Sections 1-3. Representative certified values: `delta=1.22077763383771076503519670405316965187570e-4` (45 dp); `a_*=9.010852311502157306090797389675917573914758...`; `Phi_MAC(1/8192)=2.3014909716850122960007e-4`; `Phi_*(1/8192)=2.7942523523224947945489e-5`; `x_*=2.711571818314234894...e-3`; `V_T(3)=0.110199189671774943982...`; `T_max^sharp(10^100)=759341796013980761886214`; `Phi_inf=0.25390243553556413...` (benchmark); `K_1** in (2.08344886,2.08344887)`; `c_inf in (0.520862215,0.520862216)`. |
| Files | `REPORT.md` (this report), `replay.py` (pure Python 3 standard library, deterministic, reads no files, ~25 s), `replay.log` (`SUMMARY PASS=129 FAIL=0 ERRATA=21`). |
| One-line public summary | Clean-room exact-rational interval replay confirms the headline fixed-box and finite-horizon optimizer constants, and exposes two classes of display-rounding errata where printed decimals are not conservative copies of the certified brackets. |
| Opening exploited | Previously reported exact constants and bounds (sharp fixed-box window, flux-sector calibration, product-Gaussian/star coherence identities, finite-horizon `n^-2` optimizer and consumer constants) were checked mostly inside author scripts; no single independent shortest-chain replay compared printed decimals against re-derived certificates. |
| Ledger item moved | Independent verification lane for certification closure: every replayed core constant moves from author-asserted to independently certified (`PROVED`, exact rational/interval), and two concrete report-display errata classes are isolated with corrected outward digits and root causes. |

---

## 0. Verdict at a glance

1. **Core replay: `PROVED` (129 PASS / 0 FAIL).** An independently written pure-stdlib checker re-derives every audited headline constant from its defining formula using exact `Fraction` comparisons and outward-rounded fixed-point integer series (`exp`, `ln`, `pi`, `sqrt`, sign-certified bisection). No floating-point value decides any check.
2. **Fixed-box chain survives; display erratum E1.** The exact rational certificates behind `V_T(T)` (table of nine `T` values), the sharp witnesses `Delta_3=16/21` and `Delta_3=32/33`, the exact `T_max^sharp`/`T_max^report` integers at `beta=10^6,10^12,10^20,10^100`, and the exact `beta_crit(T)` roots all replay independently. However, the six rounded `beta_crit` decimals printed in the report table were produced via binary `float` formatting and are outside the true root brackets; the largest offset is `0.484` at `T=1000` where the double-precision unit is `~1`. The internal rational interval checks are not affected; corrected bracket digits are given in Section 3.1.
3. **Finite-horizon optimizer core survives; display erratum E2.** All exact rational values (`3/10, 9/34, 567/2210, 1701/6682`, calibration `63/130, 3213/6682, 255/514, 52173/105370`), the finite thresholds `K_1^(1,2)=4`, `K_1^(2,2)=2(sqrt(73)-5)/3`, the certified threshold brackets `k=3..10`, the infinite brackets `K_1** in (2.08344886,2.08344887)` and `c_inf in (0.520862215,0.520862216)`, the benchmark/infinite `Phi` and ratios, and the `K_1=11/5` counterexample replay exactly. The 15 displayed consumer gap-bracket upper endpoints listed in Section 3.2 are rounded down below the true values and are therefore not strict upper bounds as printed; the underlying formula and the internal outward-bracket routine remain valid. Outward replacements are supplied.
4. **Other headline constant families survive.** Base constants and both `Phi` functions/roots; flux-sector calibration `eta_*=e^(1/2055)-1=4.867364226148...e-4`, `C_opt=2054.5000405515...`, `1/(e^(2/2055)-1)=1027.000081102999...`; exact 4-star weighted/unweighted coherence values, collinear `n'=2` value, star8 sequence; product-Haar `N_hit=n'^3(n'+2)` and eigenvalue `1+2/n'`; and the benchmark `p=1` optimizer `m* in (1.400063625,1.400063626)`, `Gamma_inf(m*)=6.587885199773...`, `log Gamma=1.885232386507...`, `Phi=0.063245731872...`, `m_*^{Cor102}=1.09560052e-4`, `m_*^{imp}=2.67480595e-4` all pass.
5. **Scope discipline.** Every certified object here is a finite algebraic identity, a certified rational enclosure, or a statement-fidelity erratum about printed decimals. None supplies any actual 4D SU(2) Wilson estimate, mass-gap bound, or continuum existence input; those remain `OPEN`.

---

## 1. Shortest complete proof chains

### 1.1 Chain A - base threshold and scale constants

- Definition: `c=1/8192=2^-13`, `delta=e^c-1`, `a_*=ln(1/delta)`, `c_1=11/(3*pi^2)`.
- Certificate: `exp` via halved positive Taylor series with geometric tail; `ln` via fixed-point outward `2*atanh(z)` with `z=(m-1)/(m+1) in [0,1/3)` and rational tail; `pi` via Machin `16 atan(1/5)-4 atan(1/239)` alternating bracket; `sqrt` via integer `isqrt`.
- Replay: `delta` matches 45 decimal places, `a_*` matches 40 decimal places, `log(60/31)=0.6603573577369544...>c`, `186/2821=6/91` exact, `c_1` matches 18 truncated digits.
- Consequences: `Phi_MAC(c)=2*sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}c}-1)^2)=2.30149097168501229600...e-4` and `Phi_*(c)=2*sum_{i=0}^3 2^{3-i} log(1+(e^{3^i c}-1)^2)=2.79425235232249479455...e-5`; sign changes of both functions around `2/137` certify `x_crit(MAC)=9.544279026589619467e-4` and `x_*=2.711571818314234894e-3` within `1e-15`.
- Flux-sector calibration: `eta_*=e^(1/2055)-1=4.867364226148...e-4`; `C_opt=1/eta_*=2054.5000405515...`; `1/(e^(2/2055)-1)=1027.000081102999...`; `D_*=2/137`.

### 1.2 Chain B - sharp fixed-box window

- Definitions: `eps(c_p)=12(log c_p+5.42)/c_p`, `v=T^4 eps(beta/2)`, `Delta_T=32v/[T^2(1-16v/3)]`, `d_T=1-e^{-a_*/T}`, `V_T=(3/16)d_T/(d_T+6/T^2)`.
- Equivalence (`PROVED`): for `T>=3`, `16v<3`, `Delta_T<d_T` iff `v<V_T`; then `(1-Delta_T)^T>e^{-a_*}=delta`, so `X_T>=log(1+(1-Delta_T)^T)>c` and `-T log(1-Delta_T)<a_*`.
- Replay: all nine `V_T` table entries (`T=3,4,5,6,10,30,100,1000,10000`) match the 12-decimal prints inside exact brackets; `V_3/(3/512)=18.807328...`; fourth-root gain `2.082484...`; witnesses `v=1/10 -> Delta_3=16/21`, `(1-Delta_3)^3=125/9261>delta`, `3 log(21/5)<a_*`, `log(1+125/9261)>c`; `v=1/9 -> Delta_3=32/33`, `(1-Delta_3)^3=1/35937<delta`.
- `T_max` exact integer boundaries: exact sign certificates at `T` and `T+1` confirm `T_max^sharp(10^6)=4`, `T_max^sharp(10^12)=124`, `T_max^report(10^12)=52`, `T_max^sharp(10^20)=11137`, `T_max^report(10^20)=4682`, `T_max^sharp(10^100)=759341796013980761886214`, `T_max^report(10^100)=319263897110236884664603`; `T_max<3` at `beta=264,10^4` (sharp) and at `beta=10^6` (report).
- `beta_crit(T)`: exact sign-certified bisection of `T^4 eps(beta/2)=V_T` gives root brackets in Section 3.1; `T=3,4,5,10` printed decimals agree in leading digits but are outside the certified brackets at the `1e-11`-`1e-9` level (E1).

### 1.3 Chain C - finite-horizon `n^{-2}` optimizer

- Definitions: `x_j=K_1/(n_0^2 4^j)`, `Gamma_k^{(2)}(m)=prod_{j<k}(m+u_0 x_j)/[m(1-x_j)]`, `Phi_k^{(2)}(m)=min(1/2,1/(u_0+m))/Gamma_k^{(2)}(m)`, `q_k^{(2)}(m)=((u_0+m)/m) sum_j u_0 x_j/(m+u_0 x_j)`.
- Threshold equation at `m=1,a=0`: `sum_{j=0}^{k-1} c/(4^j+c)=1/2` with `c=K_1/n_0^2`.
- Replay: `K_1^(1,2)=4` exact; `K_1^(2,2)=2(sqrt(73)-5)/3 in (2.362669,2.362670)` via `sqrt(73)` bracket and the verified rational identity `S_2(c)-1/2=(3c^2+5c-4)/(2(1+c)(4+c))`; brackets `K_1^(k,2)` for `k=3..10` each have exact sign change at their endpoints; `K_1** in (2.08344886,2.08344887)` and `c_inf in (0.520862215,0.520862216)` certified by infinite-sum upper/lower bounds; ratio bracket `K_1**/K_1^{*,ex} in (3.506,3.507)`.
- Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, `Phi_4=1701/6682` exact; `Phi_5..Phi_10` match 12-decimal prints; `Phi_inf in (0.253902435535564,0.253902435535574)` by exact finite product plus geometric tail; ratios `Phi_k/Phi_inf` match.
- Calibration `K_1=1/16`: exact `Phi_1=63/130, 255/514`, `Phi_2=3213/6682, 52173/105370`; infinite limits `0.479593489345...` (`n_0=2`) and `0.494818679483...` (`n_0=4`) match.
- Counterexample `K_1=11/5,n_0=2,k=2`: `q_2(1)=2(11/31+11/91)=2684/2821<1`; `Phi_2(1)=621/5642`; `Phi_2(129/125)=... < Phi_2(1)` with exact gap `1.15992605...e-4 > 1.15e-4`; `q_inf(1)>1`, `q_inf(1.033)>1`, `q_inf(1.034)<1`.
- Consumer gaps: formulas `m_*^{Cor102}=16*Phi/(625 e^2 ell)` and `m_*^{imp}=Phi/(16 e^2 ell)=(625/256) m_*^{Cor102}` replay; true values agree with central digits of all printed brackets, but 15 printed upper endpoints are non-conservative (Section 3.2).

### 1.4 Chain D - exact combinatorics and benchmark `p=1` optimizer

- Coherence 4-star at `n'=4`: `R_coh=(4^6-4^3/4+15/256)/(4^3+15/256)=1044495/16399` exact; `R_w=1044495/1572608` exact.
- Collinear `n'=2`: `R_coh=24/11=(3/11)n'^3`; star8 sequence `2n'/(n'+8)=(2/3,6/7,1,10/9)` at `n'=4,6,8,10`.
- Product Haar: `N_hit=n'^3(n'+2)` and eigenvalue `1+2/n'` for `n'=2,4,8`.
- Benchmark `p=1` optimizer: `q_inf(m)=((1+m)/m) sum_{j>=0}1/(m 2^{j+1}+1)` changes sign across `(1.400063625,1.400063626)`; product bracket at `m*` gives `Gamma=6.587885199773...`, `log Gamma=1.885232386507...`, `Phi=0.063245731872... in (0.063245731,0.063245733)`, `m_*^{Cor102}=1.09560052e-4`, `m_*^{imp}=2.67480595e-4`; `8/(625e^2)=... < 61407/23338112 < log(3425/3416)` exact.

---

## 2. Independent replay summary (`replay.py` -> `replay.log`)

**Result: 129 PASS / 0 FAIL / 21 ERRATA.** Sections:

- S0 Base constants, `Phi` functions/roots, flux-sector calibration, exact C05/C06 identities: 30 PASS.
- S1 Fixed-box `V_T` table (9), ratio/root (2), exact interval check, witnesses (8), exact `T_max` boundaries (11), arithmetic identities (2), `c_1/128`/coefficient checks (4): 33 PASS and 6 ERRATA (all `beta_crit` printed decimals).
- S2 Finite-horizon optimizer: exact rational table (4), decimal table (6), `Phi_inf`/ratios (7), thresholds and `sqrt(73)`/identity/sign (12), `K_1**`/`c_inf`/ratio (4), calibration exact/prints/limits (10), gap true-value checks (2 conservative PASS, 15 ERRATA, 6 ratios PASS), benchmark gaps (1 conservative PASS, 3 ERRATA): 49 PASS and 15 ERRATA.
- S3 Counterexample: 6 PASS.
- S4 Benchmark `p=1` optimizer: 11 PASS.

Method and soundness: all endpoints are exact Python integers/Fractions; `exp` uses halving to `[0,1/2]`, positive Taylor series, geometric tail, and monotone squaring; `ln` uses fixed-point outward `2 atanh((m-1)/(m+1))`; `pi` uses Machin alternating series; `sqrt` uses integer `isqrt`; roots use sign-certified bisection where every update requires a strict rational sign agreement. Strict inequalities are decided only by exact rational comparisons; no float or Decimal value enters a decision. `T_max` integer boundaries are checked by comparing outward enclosures of `T^4 eps(beta/2)` against outward enclosures of `V_T` at `T` and `T+1`.

---

## 3. Errata (display fidelity; core theorems unaffected)

### 3.1 E1 - rounded `beta_crit` decimals are float64 print artifacts

The fixed-box window report lists `beta_crit(T)` with 12 decimal digits and widths `6.13e-17` to `1.05e-6`, but those digits were produced from `float(b_lo)` at values `3e5`-`5e15`; binary64 spacing is `~6e-11` at `3e5`, `~6e-5` at `4e11`, and `~1` at `5e15`. Independent exact bisection gives:

| `T` | printed decimal | certified root bracket (independent exact bisection) | printed offset | corrected rounded display |
|---:|---|---|---:|---|
| 3 | 306225.092544122657 | [306225.092544122637590491, 306225.092544122637590491] | +1.94e-11 | 306225.092544122638 |
| 4 | 854919.198839227785 | [854919.198839227741927129, 854919.198839227741927129] | +4.31e-11 | 854919.198839227742 |
| 5 | 1980079.941150718136 | [1980079.941150718111393475, 1980079.941150718111393475] | +2.46e-11 | 1980079.941150718111 |
| 10 | 30970384.103472679853 | [30970384.103472678683209941, 30970384.103472678683209941] | +1.17e-9 | 30970384.103472678683 |
| 100 | 405428337536.425720214844 | [405428337536.425717050394544523, 405428337536.425717050394544528] | +3.16445e-6 | 405428337536.42571705 |
| 1000 | 5.241551139851429e15 | [5241551139851428.515937588118617895, 5241551139851428.515937588118731582] | +0.484062 | 5241551139851428.515938 |

The bracket shown is our independent bracket (width determined by bisection depth, all much narrower than the report's claimed widths); the true values agree with the internal rational brackets used by the author's check script, whose exact sign checks passed. **Fix:** print rational bracket endpoints directly (or format with high-precision Decimal), never `float` of a `Fraction` near `1e11`-`1e15`. Root cause: binary64 rounding, not a mathematical error in `V_T`, `eps`, or the root equation. The table's claimed widths refer to the unprinted rational endpoints and are not widths of the printed decimals.

### 3.2 E2 - 15 consumer gap-bracket upper endpoints rounded below true values

The finite-horizon optimizer report displays gap brackets with 9-significant-digit endpoints. In every row below, the lower endpoint is conservative, but the displayed upper endpoint is strictly below the true value; the report's internal `gap_brackets` routine (with `E_HI=2.7182819`, `E_LO=sum_{k=0}^{30}1/k!`) is sound, and only the printed rounding loses conservatism. Certified true intervals from independent exact `e` and `Phi` brackets:

| row | displayed upper | true value (bracket upper) | outward upper >= |
|---|---:|---:|---:|
| cal `n0=2,k=1`, `m_*^{Cor102}` | 8.39495172e-4 | 8.394951723231e-4 | 8.39495173e-4 |
| cal `n0=2,k=1`, `m_*^{imp}` | 2.049548760e-3 | 2.0495487605544e-3 | 2.04954877e-3 |
| cal `n0=2,k=2`, `m_*^{Cor102}` | 8.32962135e-4 | 8.329621359626e-4 | 8.32962136e-4 |
| cal `n0=2,k=2`, `m_*^{imp}` | 2.033598964e-3 | 2.0335989647524e-3 | 2.03359897e-3 |
| cal `n0=4,k=1`, `m_*^{Cor102}` | 4.29702689e-4 | 4.297026891870e-4 | 4.29702690e-4 |
| cal `n0=4,k=1`, `m_*^{imp}` | 1.049078831e-3 | 1.0490788310231e-3 | 1.04907884e-3 |
| cal `n0=4,k=2`, `m_*^{Cor102}` | 4.28864244e-4 | 4.288642449154e-4 | 4.28864245e-4 |
| cal `n0=4,k=2`, `m_*^{imp}` | 1.047031847e-3 | 1.0470318479381e-3 | 1.04703185e-3 |
| cal `n0=2,k=inf`, `m_*^{Cor102}` | 8.30795785e-4 | 8.307957852023e-4 | 8.30795786e-4 |
| cal `n0=2,k=inf`, `m_*^{imp}` | 2.028310022e-3 | 2.0283100224667e-3 | 2.02831003e-3 |
| cal `n0=4,k=inf`, `m_*^{Cor102}` | 4.28585127e-4 | 4.285851272869e-4 | 4.28585128e-4 |
| cal `n0=4,k=inf`, `m_*^{imp}` | 1.046350408e-3 | 1.0463504084153e-3 | 1.04635041e-3 |
| benchmark `k=1`, `m_*^{imp}` | 1.26876828e-3 | 1.2687682803432e-3 | 1.26876829e-3 |
| benchmark `k=2`, `m_*^{Cor102}` | 4.58547783e-4 | 4.585477832017e-4 | 4.58547784e-4 |
| benchmark `k=2`, `m_*^{imp}` | 1.11950142e-3 | 1.1195014238322e-3 | 1.11950143e-3 |

The benchmark `k=1` `m_*^{Cor102}` upper endpoint `5.19687488e-4` is conservative and passes (true value `5.196874876286e-4`), as do all lower endpoints. **Fix:** apply ceiling (outward) rounding to every upper endpoint or print exact rational endpoints; do not use round-to-nearest/truncation for bracket displays.

No other source-constant error was found: all exact rational values, all `V_T`/witness checks, all `T_max` integer boundaries, all finite thresholds `k=1..10`, all infinite brackets, the counterexample values, the `p=1` benchmark optimizer, and the base/Phi/flux/coherence constants replay exactly.

---

## 4. Reproduction, credit, and labels

```sh
cd <work-dir>
python3 -u replay.py > replay.log 2>&1
# SUMMARY PASS=129 FAIL=0 ERRATA=21
```

- Pure Python 3 standard library (`fractions`, `math`, `decimal` for formatting only); deterministic; reads no files; no network; ~25 s.
- Credit: defining formulas and quoted values come from the public campaign reports on the sharp fixed-box window, the finite-horizon `n^{-2}` optimizer/consumer constants, the flux-sector calibration, product-Gaussian/star coherence, and the product-Haar small-torus count. All checker code here is original, clean-room, and stdlib-only; no external or unlicensed material was copied.
- Labels: `PROVED` - all 129 exact rational/interval replay and identity checks; `ERRATA` - the 21 printed endpoints in E1/E2 (display fidelity, with root cause and outward replacements); `OPEN` - all actual 4D SU(2) Wilson dynamical targets (mass gap, existence, continuum limits, tuned-box bounds). No toy, finite-model, or conditional result is presented as an actual-Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
