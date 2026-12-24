# report - Campaign C24 (P1): Exact-rational interval engine, soundness theorem, and 138-check independent replication audit

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson targets remain `OPEN`; no result below is an actual-Wilson theorem.

---

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | **Soundness theorem for an exact dyadic-rational interval engine (`certlib.py`).** All endpoints are integers scaled by `S=2^360`; arithmetic rounds outward in exact Python integer arithmetic (no float/Decimal decisions). `exp`, `ln`, `sqrt`, `pi`, modified Bessel `I_n`, `theta3`, `theta_free`, the 2D SU(2) tower `F`, and monotone bisection have explicit rational tail/remainder bounds and return certified inclusions (Theorem A). | `PROVED` |
| 2 | **Independent 138-check replication of landing-wave constants.** Reproduces report/031/046/025/070/137/155/408 and report/108 constants, exact series, roots, spectra, collisions and certificates; all 138 checks pass with exact rational endpoints (`audit.log`; 32 tight brackets in `certificates.json`, resolution `<2^-350`). | `PROVED` (finite algebra / certified computation) |
| 3 | **Exact series and Borel ledger independently re-derived.** `E_c1` through `beta^16` (including `-3427667/11415217766400` and its all-half/mixed split), the partial cost≤16 `beta^18` coefficient, area-16 distribution, and the `t=2` leading-log cumulative `-8372560/pi` with all eight term numerators are re-obtained from normalized activities `rho_j=(2j+1)I_{2j+1}/I_1` by independent polynomial algebra. | `PROVED` |
| 4 | **Statement-fidelity adjudication: two distinct `Phi` functions.** `Phi_MAC(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` gives `Phi_MAC(1/8192)=2.301490971685...e-4` and root `x_crit=9.544279026589...e-4` (report/031). `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)` gives `Phi_*(1/8192)=2.794252352322...e-5` and root `x_*=0.002711571818314...` (report/341). Both are certified; they must not be identified. | `PROVED` |
| 5 | **Red-team/errata audit.** Confirms report displayed "upper" table entries are rounded and can lie just below true upper endpoints (use interval/CSV values); report's displayed `beta^18` is partial (cost≤16 only; full `beta^18` is `OPEN`); report printed dilation inequalities are true but weaker than the sharp pair. Early C24 test-harness failure modes (outside-context Decimal addition, reversed bisection, truncated-constant comparison, sign/index mismatches) are documented so they are not misread as source-constant errors. No source-constant error was found in the reproduced claims. | `PROVED` / audit adjudication |
| 6 | **Consumer bridge.** `certlib.py` + `audit.py` are reusable pure-stdlib tools; `certificates.json` supplies exact integer endpoints for referee replay. Strict inequalities are decided only by `lo > hi` comparisons on rational endpoints. | `PROVED` tool |

---

## 1. Theorem A (engine soundness; `PROVED`)

Let `P=360`, `S=2^P`, and let an interval be `I=[lo/S, hi/S]` with integers `lo<=hi`; all stored endpoints are of this form.

**Lemma A.0 (outward rational arithmetic).** Define `I+J=[lo_I+lo_J, hi_I+hi_J]`, `I*J=[floor(min_k p_k/S), ceil(max_k p_k/S)]` with `p_k` the four endpoint products, and `1/I=[floor(S^2/hi_I), ceil(S^2/lo_I)]` when `0 notin I` (since `x -> 1/x` is decreasing on each sign component). Then `x in I, y in J` implies `x+y in I+J`, `xy in I*J`, `1/x in 1/I`; division is multiplication by `1/J`. Complex operations are composed of these, so inclusion is preserved by monotonicity and induction.

**Lemma A.1 (`exp`).** For `q>=0`, write `q=2^m t` with `0<t<=1/8` (choosing `m` by repeated halving, with `[t_lo,t_hi]` enclosing `t`). For `K>=0`,
`sum_{k=0}^K t^k/k! <= exp(t) <= sum_{k=0}^K t^k/k! + [t^{K+1}/(K+1)!]/[1-t/(K+2)]`.
Indeed ratios of successive omitted terms satisfy `t/(k+1) <= t/(K+2)` for `k>=K+1`. The engine evaluates the sum with endpoint-wise floor/ceil scalar recurrences and adds the displayed tail upper bound (`_exp_small`), then squares the positive interval `m` times (`_exp_pos_scaled`); since `exp(q)=exp(t)^{2^m}` and squaring is increasing on positive intervals, the result contains `exp(q)`. For `q<0`, `exp(q)=1/exp(-q)`. For an interval argument, monotonicity of `exp` gives `[exp_lo(a), exp_hi(b)]`.

**Lemma A.2 (`ln`).** For `q>0`, choose integer `k` with `2^k<=q<2^{k+1}` by exact Fraction comparisons; put `m=q/2^k in [1,2)`, `z=(m-1)/(m+1) in [0,1/3)`. Then
`ln m = 2 sum_{j>=0} z^{2j+1}/(2j+1)`,
`0 <= ln m - 2 sum_{j=0}^{N-1} z^{2j+1}/(2j+1) <= 2 z^{2N+1}/[(2N+1)(1-z^2)]`.
The engine evaluates the nonnegative series with inclusion-preserving interval operations and adds the bound; `ln 2` is computed by the same identity at `z=1/3` with an exact rational remainder bound (cached). `ln q = k ln 2 + ln(q/2^k)`; multiplication by negative integer `k` swaps endpoints. Monotonicity handles intervals.

**Lemma A.3 (`sqrt` and `pi`).** For integer `n>=0` representing `q=n/S`, `sqrt(q)*S = sqrt(nS)`; `r=isqrt(nS)` satisfies `r^2<=nS<(r+1)^2`, giving outward bounds `r/S` (inclusive) and `(r+1)/S` (strict upper when non-square). For `pi`, Machin's formula `pi=16 arctan(1/5)-4 arctan(1/239)` and the alternating-series estimate for `arctan(1/q)=sum_{k>=0}(-1)^k/((2k+1)q^{2k+1})` (terms decreasing to 0, remainder sign of first omitted term with magnitude at most that term) yield an exact rational bracket; `audit.log` certifies 42 digits (`S0.1`).

**Lemma A.4 (modified Bessel `I_n`).** For `n>=0, x>=0`, `I_n(x)=sum_{k>=0}(x/2)^{n+2k}/[k!(n+k)!]` has nonnegative terms. Endpoint-wise outward interval summation through `K`, plus the tail bound
`sum_{k>=K+1} term_k <= term_{K+1,hi}/[1-r]`, `r=(x_hi/2)^2/[(K+1)(n+K+1)]<1`,
gives an inclusion (successive ratios are bounded above by `r`).

**Lemma A.5 (`theta3`, `theta_free`, 2D tower `F`).** For `x>0`, `theta3(x)=1+2 sum_{m>=1} e^{-x m^2}` is decreasing in `x`. Lower/upper partial sums use `x.hi`/`x.lo` respectively. Since `(N+j)^2-N^2=j(2N+j)>=j(2N+1)`,
`2 sum_{j>=1} e^{-x(N+j)^2} <= 2 e^{-xN^2} e^{-x(2N+1)}/[1-e^{-x(2N+1)}]`,
with upper-bound evaluation at `x.lo`; the engine stops when the tail bound is at most 32 endpoint units. `theta_free=(theta3^3-1)/2` follows by monotonic interval composition. For `F(x)=sum_{m>=1} e^{-x m(m+2)/3}`, gaps satisfy `a_{m+1}-a_m=(2m+3)/3`, so
`sum_{j>=1} e^{-x a_{N+j}} <= e^{-x a_{N+1}}/[1-e^{-x(2N+5)/3}]`;
the same outward scheme applies. `audit.log` records certified brackets at `1e-24`-`1e-42`.

**Lemma A.6 (sign-certified bisection).** For continuous strictly decreasing `f` with `f(a)` certified `> target` (`f(a).lo > target.hi`) and `f(b)` certified `< target` (`f(b).hi < target.lo`), replacing `[a,b]` by the half containing the root preserves the strict sign invariant; termination returns rational `a<b` with certified signs at both endpoints. Increasing functions use the reverse updates. No midpoint sign is assumed when the interval straddles the target. Hence every reported root bracket (for `x_B`, `x_0`, `x_crit`, `x_*`, `t_i`) contains the unique root.

**Corollary A.7 (`PROVED`).** Every number reported as a PASS in `audit.log` is enclosed by rational endpoints computed from the above rules; claims are checked only by comparing the exact rational bracket to the quoted decimal up to its last quoted digit (`claim_close`), never by floating evaluation. `certificates.json` stores `{name, lo, hi}` with value interval `[lo/2^360, hi/2^360]`.

---

## 2. Certified replication audit (138 PASS / 0 FAIL)

Run from `the working archive`: `python3 audit.py > audit_run.out` (stdlib only, deterministic, reads no files; writes `audit.log`, `certificates.json`). Summary: **138 PASS / 0 FAIL**.

### 2.1 Core constants, thresholds, roots

| Quantity | Certified bracket / value (digits; exact endpoints in `certificates.json`) | Source claim |
|---|---|---|
| `delta=exp(1/8192)-1` | `1.22077763383771076503519670405316965187570e-4` | report/070 |
| `a_*=ln(1/delta)` | `9.01085231150215730609079738967591757391476...` | report/031/070 |
| `log(7/delta)`, `log(3/delta)` | `10.9567624605574706...`, `10.1094646002...` | report |
| `r_min=(1-delta)/(1+delta)` | `0.9997558742755549...` | report |
| `M_inf=1-e^{-2c}`, `c=1/8192` | `2.441108251027834869...e-4`, in `(1/4097,1/4096)`; `delta>c`, `delta-c=7.4508837e-9...` | report |
| `2c-1/4097`, `c-1/8194` | exactly `1/16781312`, `1/33562624` | report |
| `sqrt3*pi` | `5.441398092702653551...` | report |
| `Phi_MAC(c)`, `(2/137)/Phi_MAC(c)` | `2.301490971685012296...e-4`; `63.430794756...` | report/031 |
| `x_crit` root of `Phi_MAC(x)=2/137` | `9.544279026589619467...e-4` | report/031, report |
| `Phi_*(c)` | `2.794252352322494794...e-5 < 2/137` | report/341 (distinct function) |
| `x_*` root of `Phi_*(x)=2/137` | `0.002711571818314234894...` | report/341, report |
| `G(1/450)`, `G(1/69)` | `6.800168828226679001...`, `4.912600815606923495...` | report |
| `G(1/4096)`, `G(1/4097)` | `9.010669161938674957...`, `9.010913332378127495...`; `G(1/4096)<a_*<G(1/4097)` | report |
| `psi_1=2ln(1+delta)-ln(1+delta^2/2)` | `2.441331735098713703...e-4 > 1/4097` | report |
| sharp/printed dilation integers | `4097^2*2^65<63^15`, `4097^2*2^60>63^14`, `2^89<63^15`, `2^84>63^14`, `4097*2^70<63^15`, `4097*2^30>63^7` | report/408 |

**Principal-box table (`Omega_crit(beta)=ln(theta_free(1/(4beta))/delta)`):** all eight report entries reproduced inside exact brackets (width `<1e-100`): `0.21: 9.509613594394557188...`, `0.25: 9.837230643342694724...`, `0.30: 10.16143585794642733...`, `0.40: 10.64688472250890281...`, `0.50: 11.00892178616058999...`, `1: 12.09153731056198721...`, `2: 13.14599390445915528...`, `10: 15.56740900837235909...`. The table values are strictly increasing. Since `theta3` is strictly decreasing in `x`, `theta_free` is strictly decreasing in `x=1/(4beta)` and `Omega_crit` is **strictly increasing in `beta>0`** (`PROVED`, so the `beta>=0.21` minimum `Omega_crit(0.21)=9.509613594...` follows analytically, not by sampling). `Omega_crit^0(1)=Omega_crit(0.25)` is checked. Ratios `2ln128/ln(63/32)=14.3254759085...`, `2ln548/ln(63/32)=18.6190913456...` match report.

**Exact 2D SU(2) Wilson tuned tower (report):** with `F(x)=sum_{m>=1}e^{-x m(m+2)/3}` and certified sign brackets `F(x_B lo)>delta>F(x_B hi)`, `F(x_0 lo)>1>F(x_0 hi)`:
`x_B = 9.0108526119211074515233484911863369...` (width `<1e-30`), `x_B-a_* = 3.004189501454325511...e-7`, `M_eff(x_B)=delta e^{x_B}=1.000000300418995271209...`, `M_eff-1=3.004189952712...e-7`, `(M_eff-1)/e^{-5x_B/3}=1.00000000073929598...`, `x_0=0.486569500586318051125...`, `X(a_*)-c = ln(1+F(a_*))-c = 3.667002078876753477318...e-11 > 0` (exact sign certificate), `s_*=sqrt(x_B/2)=2.12259895080548688...`. Thus the bare-edge failure of 2D SU(2) Wilson `B°` at `x=a_*` is independently certified; this is a 2D comparator, not 4D Wilson.

**FVC thresholds `t_i=f^{-1}(2/(137 w_i))`, `w=(8,4,2,1)`, `f(t)=2ln(1+t)-ln(1+t^2)`:** certified brackets match report: `t_0=0.000913242517134...`, `t_1=0.001828157641943...`, `t_2=0.003663036489346...`, `t_3=0.007353207196357...`; `log(1/t_i)`=`6.998509086`, `6.304446572`, `5.609462834`, `4.912618708` all reproduced.

### 2.2 Exact series and Borel leading-log ledger (report)

Independent polynomial arithmetic in `beta` up to degree 18 with `rho_j=(2j+1)I_{2j+1}/I_1`, all-half amplitudes `{4:1/8, 8:1/8, 10:21/32, 12:77/512, 14:89/64, 16:15007/4096}` and cost-16 mixed terms `(10/81)rho_{1/2}^4 rho_1^6`, `(3/256)rho_{1/2}^{13}rho_{3/2}` reproduces:
- `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`, `beta^10=509/1105920`, `beta^12=-165277/849346560`, `beta^14=1515833/11890851840`, `beta^16=-3427667/11415217766400`, partial `beta^18=-2733896513/136982613196800`.
- `beta^16` split: all-half `-4103867/11415217766400`, mixed `161/2717908992`; sum exactly `-3427667/11415217766400`.
- Area-16 distribution `7160/32768+3136/8192+6272/2048=15007/4096` over `16568` supports.
- Borel `t=2` leading-log `C_log=K/pi` numerators: area `4,8,10,12,14,16` give `-16,-512,-13440,-14784,-637952,-7683584` (cumulative `-8350288`); mixed A/B give `-11520,-10752`; cost≤16 cumulative exactly `-8372560`, i.e. `-8372560/pi`. No cancellation at any term through cost 16.
- `c_*=3pi^2/11=2.691710291206188714... > 2` certified.

### 2.3 Seam, Krawtchouk, R9, collisions, compression tail

- **Seam (report/404):** `W_actual(n)=64n^3-216n^2+248n-97` gives `(47,1535,7439,20831)` at `(2,4,6,8)`; `R_w(n)=4n^3-18n^2+28n-15` gives `R_w(2)=1`, `R_w(4)=65`, `16R_w(4)=1040`. The raw union `(2n-1)^4-(2n-4)^4` equals `W_dd(n)=96n^3-360n^2+504n-255` for `n=2..8` (at `n=2`: `81 != 47`), so it is not the closed-link fixed-cube row sum. For `N_h=(65,84,99,108,108)` at `n'=4`, Krawtchouk convolution gives eigenvalues `(1535,-91,-25,5,-1)`, weighted multiplicities `(1535,-364,-150,20,-1)`, trace `1040=16R_w(4)`, row sum `1535=W_actual(4)>1040`.
- **R9 (report):** `C_B^*(n)=(1+K0/n)(1+rK1/(n-K1))=(1+K0/n)(1+(r-1)K1/n)/(1-K1/n)` and the `O(1/n)` identity verified on 750 rational trials; `K_1^*=n0(1-a)^2/[4(1+a)]=1/2` at `(n0,a)=(2,0)`; `varpi_max(1/2)=e^{-1}/2=0.183939720585721...`; `m^*=phi=(1+sqrt5)/2` solves `m^2=m+1`, `varpi_max(1)=e^{-phi}/phi^2=0.075739334826928...`; gap ratio `625/256>1`; two-`alpha` separation `kappa=9/50, alpha_D=1, alpha_SDPI=50/41` satisfies `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`.
- **Finite-sampling collisions (report):** all five pairs `M=1..5` verified for equal `p_1..p_M`, with first differences `4/25, -9/128, 720/28561, -63/8000, 175/55296`; `p_1..p_M` gives common `e_1..e_M`, `p_1..p_{M+1}` reconstructs the distinct monic characteristic polynomials (sign convention checked); floor example `T_6=4 != 3T_2=3`.
- **Sharp compression tail (report):** exact scalar quadratic maximum `a^2 b/(2a-b)` at `eta=a/(2a-b)`; exact 2x2 residual eigenvalue and PSD rank-one extremizer `det K=0`; Bessel table at `N=4` verified: `beta=1/2`: `rho_sharp=5.762233043...e-4`, `delta_sharp=2.834900189...e-3`; `beta=1`: `3.164013941...e-3`, `9.177491794...e-2`; `beta=2`: `1.611426686...e-2`, `26.163182171...`; identity `delta_W36/delta_sharp=4-r_N` interval-checked for all three; `beta=2` minimal cutoffs for relative radius targets `1e-2,1e-3,1e-4` are sharp `(5,7,9)` vs report `(6,8,10)`.

---

## 3. Red-team audit and errata adjudication

1. **Two `Phi` constants (statement fidelity).** `Phi_MAC` (volume-scaled `2^{3+i}`) and `Phi_*` (`3^i`) are different functions with different values and roots (Section 0 item 4). Both are correctly reproduced. Reports using `Phi(1/8192)=2.30149e-4, x_crit=9.54428e-4` (report/031) refer to `Phi_MAC`; report/341's `x_*=0.0027115718` refers to `Phi_*`. Mixing them would produce a false 8.2x discrepancy or a false root mismatch; this audit finds no error once distinguished.
2. **report table rounding.** The report labels the displayed table values "upper bounds", but they are 4-significant-digit roundings and can lie slightly below the true upper endpoint (e.g. `rho_4^sharp(0.5)=5.762233e-4 > 5.762e-4`). Strict inequality certificates must use rational interval endpoints / the CSV (`rho_sharp_hi`, `delta_sharp_hi`), not the rounded display. This independently confirms report's audit note.
3. **report `beta^18`.** The displayed `-2733896513/136982613196800` is only the drop-in cost≤16 contribution; full `beta^18` remains `OPEN`. Exact `beta^16` and the Borel ledger are confirmed unchanged.
4. **report integer certificates.** The printed `4097*2^70<63^15` and `4097*2^30>63^7` are true but weaker than the sharp minimality pair `4097^2*2^65<63^15`, `4097^2*2^60>63^14`; both verified (S1.24-S1.25). The claimed `psi_1>1/4097` for the equal-two-state boundary spectrum is certified (`2.4413317350e-4 > 1/4097`), so strict `<` or a margin at `1/8192` is indeed necessary.
5. **C24 test-harness hazards (not source-constant errors).** Early snapshots of sibling C24 scripts produced crashes or false FAILs from harness defects: (i) `dec_trunc` called on an `IV` object and comparing a Fraction to an `IV` in bisection (report initial `replicate.py`); (ii) Decimal Bessel tail added outside `localcontext`, rounding an upper endpoint to 28 digits below a 90-digit lower endpoint and tripping an interval assertion (report initial `replib.py`); (iii) reversed bisection sign update returning trivial brackets `x_B=9.0`, `x_0=0.6`; (iv) comparing a bracket to an exact 50-digit truncated pi string (a truncation is not pi) and comparing an upper endpoint to a rounded display value; (v) Newton sign/degree mismatch in the collision reconstruction check. Our `certlib.py`/`audit.py` avoids all five (exact integer endpoints, outward rounding, strict sign-invariant bisection, ulp-level claim comparison, full-degree sign-checked Newton) and gives 138/0. Current sibling report has separately resolved its audit (70/0) and report separates `Phi_vol`/`Phi_star`.
6. **No new source-constant erratum found** in the reproduced report/031/046/025/070/137/155 claims. Open items remain the actual 4D SU(2) Wilson targets and the full `beta^18` coefficient; no claim here touches them.

---

## 4. Consumer bridge and reproducibility

```sh
cd the working archive
python3 certlib.py > /dev/null          # engine self-test
python3 audit.py > audit_run.out        # 138 PASS / 0 FAIL; writes audit.log, certificates.json
```
- `certlib.py` exports `Iv`, `exp_iv`, `ln_iv`, `sqrt_iv`, `pi_iv`, `bessel_I`, `theta3_iv`, `theta_free_iv`; all endpoints are `int/S` with `S=2^360`. A referee verifies any strict inequality by checking `a.lo > b.hi` (or `<`) on the stored integers; `certificates.json` stores the 32 key brackets (`delta, a_*, r_min, M_inf, sqrt3_pi, Phi_MAC_c, Phi_star_c, x_crit_MAC, x_star, G_*, Omega_crit_*, x_B, x_0, X_a_star_minus_c, s_star_sigma1, x_B_minus_a_star, M_eff_xB, M_eff_minus_1, M_eff_leading_ratio, c_star, varpi_K1_1, t_0..t_3`) as exact `lo,hi` integers.
- Both code files are pure Python 3 stdlib, deterministic, no file reads, no network; total runtime ≈5-35 s. Public-safe extras are submitted alongside this report.
- **Final labels:** Theorem A (engine soundness): `PROVED`; exact series/Borel algebra, seam/Krawtchouk, R9, collisions, compression algebra, and all 138 certified enclosures: `PROVED` (finite algebra / certified computation); statement-fidelity and harness adjudications: `PROVED` audit findings; actual 4D SU(2) Wilson `X_cont<1/8192`, mass gap, H2, existence: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
