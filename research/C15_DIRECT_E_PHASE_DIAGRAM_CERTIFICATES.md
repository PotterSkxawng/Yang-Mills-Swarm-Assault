# Certified sharp direct-`E` cutoff, two-root phase diagram, optimal integer cutoffs, and envelope sharpness for the repaired `(UPT) ⇒ E` route

## Integrator card

- **Exact claims / labels (abstract KP-envelope / positive-partition class).**
  1. **PROVED + CERTIFIED.** Direct-route defect envelope: under the diagonal reference KP admission `(RR_diag)` with `M_N = l_0 L^N`, `x_N = a M_N / 4`, `lambda = K(a,theta)/a^4`,
     `|D_N(h;l_0)| <= 4096 lambda psi(x_N)`, `psi(x) = x^4 e^{-x}(1+e^{-x})`.
     Exact coefficient `16(1+e^{-x}) <= 32`; the uniform `17` form holds iff `x >= 4 ln 2 = ln 16`; exact scaling `16 K M^4 e^{-x}(1+e^{-x}) = 4096 (K/a^4) psi(x)` at `M=4x/a`.
  2. **PROVED + CERTIFIED.** `psi` has a unique critical point `x_m in (3,4)` (unique zero of `h(x)=(4-x)+e^{-x}(4-2x)`, `psi'=x^3 e^{-x} h`), strict global maximum `psi_max=psi(x_m)`, and exact thresholds `lambda_c=1/(280576 psi_max)`, `lambda_4=1/(280576 psi(4))`, with certified rational brackets `x_m≈3.92395459333220`, `psi_max≈4.77796787249923`, `lambda_c≈7.45944052039885e-7`, `lambda_4≈7.46457402627574e-7`.
  3. **PROVED + CERTIFIED.** Complete two-regime phase diagram of the envelope: if `lambda <= lambda_c`, `4096 lambda psi(x) <= 2/137` for every `x>0` (auto-`E`, cutoff `K_0=1`); if `lambda > lambda_c`, `psi(x)>1/(280576 lambda)` exactly on the open interval `(x_-(lambda),x_+(lambda))` with `0<x_-<x_m<x_+<infty`; the envelope proves the `E` bound at cutoff `N` iff `x_N notin (x_-,x_+)`. `x_+` is strictly increasing in `lambda`, `x_-` strictly decreasing; `x_+<4` on `(lambda_c,lambda_4)`, `x_+(lambda_4)=4`, `x_+>4` above. Sixteen certified two-root brackets cover near-critical, transitional and large-root regimes.
  4. **PROVED + CERTIFIED.** Exact beyond-window integer cutoff `K_+(lambda,l_0)=min{N>=1: x_N>=x_+(lambda)}` and exact minimal envelope cutoff `K_0^*=1+max{N: x_N in (x_-,x_+)}` (or `1` if empty); always `K_+ <= K_inh`, where `K_inh` is the inherited sufficient-cutoff index built from `x_safe=max(8, 2 ln(137*2^24 lambda/54))`. Ten certified samples, with strict savings `7<8, 6<7, 3<4, 5<6, 4<5, 7<8` and equal-cutoff cases. **Multi-box corollary:** under reference admission at finitely many boxes `l_1,...,l_s>=1`, the common cutoff `K_+(lambda, min_i l_i)` certifies `E` at every box simultaneously.
  5. **PROVED + CERTIFIED (sharpness in the envelope class).** Explicit positive canonical finite-support family `F_N=0`, `Z_N(S)=exp(G_N(S))`, `G_N(l_0)=K M_N^4 e^{-x_N}`, `G_N(2l_0)=-16 K M_N^4 e^{-2x_N}`, zero elsewhere: `D_N(l_0)=4096 lambda psi(x_N)` exactly. Three certificates witness `|D_{k_fail}(l_0)|>2/137` at `x_{k_fail} in (x_-,x_+)` and `D_{k_fail+1}(l_0)<2/137` beyond `x_+`; no smaller universal envelope cutoff can be valid in this class.
  6. **PROVED + CERTIFIED.** Exact response supremum `sup_{M>=2} M^4 e^{-aM/4} = (16/a)^4 e^{-4}` for `0<a<=8`, `=16 e^{-a/2}` for `a>=8` (equal at `a=8`), certified at `a in {1/4,1/2,1,2,4,8,10,16,32}`; the max-form bound is strict for `a>8`.
  7. **Related-constant control only.** Re-certified `q=1/(e^{2/2055}-1)` in `(1027,1028)`, `15 ln(1028/1027)>2/137>15 ln(1029/1028)` by alternating rational log bounds, and `ceil(k q)` for `k=1..12` = `1028,2055,3082,4109,5136,6163,7190,8217,9244,10271,11298,12325` (restricted-flat finite-group class only).
- **Scope.** All positive statements are exact real analysis of `psi`, exact rational/interval arithmetic, or the KP-envelope implication conditional on the open hypothesis `(UPT_act)`/`(RR_diag)`. No actual 4D SU(2) Wilson `(UPT)`, `(RR_diag)`, `(RESP)`, `(R_0)`, `E`, or mass gap is proved; all remain OPEN. No breakthrough/Clay claim.
- **Constants.** `2/137`; `4096=16*4^4`; `280576=137*2048`; `x_m, psi_max, lambda_c, lambda_4` brackets above; cutoff samples table; response brackets; `q` bracket and staircase.
- **Files.** `REPORT.md`, `PUBLIC_REPORT.md`, `certificates.json`, `build_certs.py`, `verify.py`, `corrupt.py`, `run_all.sh`, `tables.txt`, `build.log`, `verify.log`, `corrupt.log`.
- **One-line public summary.** Certified exact rational/interval certificates for the sharp direct-`E` cutoff of the repaired dilation-defect bridge: complete two-root phase diagram of the KP envelope, exact integer cutoffs beating the inherited threshold, an explicit positive canonical family attaining the envelope (proving sharpness), multi-box collapse, and a corruption-tested verifier.
- **Opening exploited.** Prior work on the repaired bridge isolated the direct route `(UPT_act) => (RR_diag) => E`, proved the corrected finite-size coefficient `16(1+e^{-x}) <= 32`, and gave a non-optimal sufficient cutoff `x_safe=max(8, 2 ln(137*2^24 lambda/54))`. A stalled certificate opening had begun large-root brackets of `psi` on a coarse lambda grid and an approximate `lambda_c`; the near-critical two-root regime, complete phase diagram, sharpness/optimality, multi-box collapse and exact integer cutoff theorem were not certified. This report supplies them with an independent pure-stdlib package.
- **Ledger item moved.** Repaired `(UPT) => E` bridge, direct-`E` branch: from the inherited sufficient-cutoff statement to a certified complete two-root phase diagram + optimal integer cutoff + envelope sharpness theorem, with a corruption-tested certificate suite. Actual-Wilson bridge inputs remain OPEN.

---

## 1. Setting and inherited identities

Let `L>=2`, `a>0`, `theta<=a/2`, and `K(a,theta)` the Kotecky-Preiss cluster-lemma constant: on a torus of side `M>=2`, for translation-invariant compatible activities with `||w||_a<=theta<=a/2`, the canonical excess obeys `|G_M(w)| <= K(a,theta) M^4 e^{-aM/4}`.

Work inside the reference-only oracle `(RR_diag)`: for a fixed physical box `l_0>=1` and every cutoff `N>=1`, activities `u_N` on `Lambda_{M_N}` and `v_N` on `Lambda_{2M_N}`, `M_N=l_0 L^N`, represent the cutoff action with `||u_N||_a,||v_N||_a<=theta`. Then
`G_N(l_0)=G_{M_N}(u_N)`, `G_N(2l_0)=G_{2M_N}(v_N)`, `D_N(h;l_0)=16G_N(l_0)-G_N(2l_0)`. With `x_N:=aM_N/4=a l_0 L^N/4` and `lambda:=K(a,theta)/a^4`,
`|D_N(h;l_0)| <= 16K M_N^4 e^{-x_N} + K(2M_N)^4 e^{-a(2M_N)/4} = 16K M_N^4 e^{-x_N}(1+e^{-x_N}) = 4096 lambda psi(x_N)`,  `psi(x):=x^4 e^{-x}(1+e^{-x})`. (1.1)

The scaling `16(4x/a)^4=4096x^4/a^4` is exact and certified on a rational sample; `16(1+e^{-x})<32` for all `x>0`, `>17` below `4 ln 2`, `=17` at `x=4 ln 2`, `<17` above (rational witnesses `2772/1000<4 ln 2<278/100`), refuting the uniform `17` form. Write `t=1/(280576 lambda)` with `280576=137*2048=2/(137*4096)`; then `4096 lambda psi(x)<=2/137` iff `psi(x)<=t`. All statements below concern (1.1) and the KP/activity class, not actual Wilson measures.

## 2. Critical point and thresholds

Let `h(x):=(4-x)+e^{-x}(4-2x)`; since `psi'(x)=x^3 e^{-x} h(x)` for `x>0`:
- On `(0,3]`: `h'(x)=-1+e^{-x}(2x-6)<=-1<0`, `h(3)=1-2e^{-3}>0`, so `h>0`.
- On `[3,4]`: `h'(x)<=-1+2e^{-3}<0`; `h(3)>0>h(4)=-4e^{-4}`, so a unique zero `x_m in (3,4)`.
- On `[4,inf)`: `(2x-6)e^{-x}` is decreasing (derivative `(8-2x)e^{-x}<=0`) and `<=2e^{-4}`; so `h'<=-1+2e^{-4}<0` and `h<0`.

Thus `x_m` is the unique critical point on `(0,inf)`, `psi` strictly increases on `(0,x_m)` and strictly decreases on `(x_m,inf)`, and `psi_max=psi(x_m)` is the strict global maximum. Exact outward-rounded interval certificates (60 decimal places) give `x_m in (38860964027389697565973254955/9903520314283042199192993792, 77721928054779395131946509911/19807040628566084398385987584)` (width `<10^{-27}`, decimal `3.92395459333220...`), `psi_max in (pL,pU)` at relative width `<10^{-25}` (`4.77796787249923...`), and `lambda_c=1/(280576 psi_max)`, `lambda_4=1/(280576 psi(4))` brackets (`7.45944052039885e-7...`, `7.46457402627574e-7...`) with `0<lambda_c_lo<lambda_c_hi<lambda_4_lo<lambda_4_hi`. The certificates verify the uniqueness inequalities, the `pL` lower bound at non-maximizer points, the product upper bound `pU >= xm_hi^4 e^{-xm_lo}(1+e^{-xm_lo})`, and `psi_max>psi(4)`. QED

## 3. Complete two-root phase diagram

For `lambda>0` put `t=1/(280576 lambda)`. Because `psi` is unimodal with unique peak `x_m` and `psi(0^+)=psi(+inf)=0`:
1. **Below threshold (`lambda<=lambda_c`).** `t>=psi_max`, so `psi(x)<=t` for all `x>0`: the envelope bound holds at every cutoff `N`; `E` follows with `K_0=1`. The critical certificate includes `lambda_s=1/2000000<lambda_c_lo` with `280576 lambda_s pU<1`.
2. **Above threshold (`lambda>lambda_c`).** `0<t<psi_max`, so `psi(x)=t` has exactly two roots `0<x_-(lambda)<x_m<x_+(lambda)<inf`; `psi(x)>t` exactly on `(x_-,x_+)` and `psi(x)<t` outside. Therefore `4096 lambda psi(x_N)<=2/137 <=> x_N notin (x_-(lambda),x_+(lambda))`. (3.1)
3. **Regime boundary.** `psi` is strictly decreasing on `(x_m,inf)` and `x_m<4`; so `x_+(lambda)<4` iff `lambda<lambda_4`, `x_+(lambda_4)=4`, `x_+>4` above; `x_+` strictly increases and `x_-` strictly decreases in `lambda`.

Each `psi_two_roots` certificate stores an enclosing critical bracket `[xm_lo,xm_hi]`, both root brackets (width `<=10^{-24}`), and verifies the exact interval signs `psi(lo_-)<t<psi(hi_-)` (increasing branch, `hi_-<=xm_lo`), `psi(lo_+)>t>psi(hi_+)` (decreasing branch, `lo_+>=xm_hi`), and the regime condition. The 16 certified rows:

| regime | `lambda` | `x_-(lambda)` | `x_+(lambda)` |
|---|---:|---:|---:|
| near-critical | `7459442/10^13` | 3.92267113932 | 3.92523830769 |
| near-critical | `7459450/10^13` | 3.92070644802 | 3.92720440665 |
| near-critical | `7.46e-7` | 3.89904428949 | 3.94896333802 |
| near-critical | `7.464e-7` | 3.85311206105 | 3.99559915912 |
| large root | `1e-6` | 2.55273281908 | 5.68100933368 |
| large root | `1e-5` | 0.883911336486 | 10.3982581634 |
| large root | `1e-4` | 0.426293064193 | 13.8463459917 |
| large root | `1e-3` | 0.223038743668 | 16.9603601339 |
| large root | `1e-2` | 0.120840335251 | 19.9028893962 |
| large root | `1/10` | 0.0666065979003 | 22.7382001665 |
| large root | `1/2` | 0.0441727961721 | 24.6745405999 |
| large root | `1` | 0.037046281244 | 25.4991860384 |
| large root | `2` | 0.0310828930374 | 26.3188956860 |
| large root | `10` | 0.0207060014903 | 28.2052121622 |
| large root | `100` | 0.0116042725489 | 30.8687471039 |
| large root | `1000` | 0.00651313420965 | 33.4983385605 |

(Decimal displays truncated; exact rational brackets are in `certificates.json`.)

## 4. Optimal integer cutoffs and multi-box corollary

Since `x_N=a l_0 L^N/4` strictly increases in `N`, `S_lambda(l_0)={N>=1: x_N in (x_-(lambda),x_+(lambda))}` is a finite consecutive block (possibly empty). By (3.1) the envelope holds at index `N` iff `N notin S_lambda(l_0)`. Define `K_+(lambda,l_0):=min{N>=1: x_N>=x_+(lambda)}`. For all `N>=K_+`, `x_N>=x_+`, so (1.1) proves `|D_N(h;l_0)|<=2/137` for all `N>=K_+`: `E` holds. The minimal envelope cutoff is `K_0^*=1` if `S_lambda(l_0)` is empty, else `1+max S_lambda(l_0)`; in the certified samples `x_{k-1} in (x_-,x_+)` and `x_k>=x_+`, so `K_0^*=K_+=k`.

**Comparison with the inherited cutoff.** `x_safe(lambda)=max(8, 2 ln(137*2^24 lambda/54))` is valid (`32 K M^4 e^{-x}` with `x^4 e^{-x/2}<=8^4 e^{-4}` and `e^4>54`), hence `x_+(lambda)<=x_safe(lambda)` and `K_+<=K_inh:=min{N: x_N>=x_safe}`. Certified samples (`K_+` from exact root brackets, `K_inh` from outward-rounded log intervals):

| `L` | `l_0` | `a` | `lambda` | `K_+` | `K_inh` | saving |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 1 | 7 | 8 | 1 |
| 2 | 1 | 2 | 1 | 6 | 7 | 1 |
| 5 | 1 | 1 | 1 | 3 | 4 | 1 |
| 2 | 1 | 4 | 1 | 5 | 6 | 1 |
| 2 | 1 | 8 | 1 | 4 | 5 | 1 |
| 3 | 2 | 1 | 1 | 4 | 4 | 0 |
| 2 | 3 | 1 | 1 | 6 | 6 | 0 |
| 10 | 1 | 1 | 1 | 3 | 3 | 0 |
| 2 | 1 | 1 | 1/100 | 7 | 7 | 0 |
| 2 | 1 | 1 | 100 | 7 | 8 | 1 |

Each row certifies `x_{K_+-1} in (x_-,x_+)`, `4096 lambda psi(x_{K_+-1})>2/137`, `4096 lambda psi(x_{K_+})<2/137`, and the inherited bracket inequalities for `K_inh`.

**Multi-box corollary.** Suppose the same reference admission holds at finitely many boxes `l_1,...,l_s>=1`, `l_min=min_i l_i`. For every `N>=K_+(lambda,l_min)` and every `i`, `x_N(l_i)=a l_i L^N/4>=a l_min L^N/4=x_N(l_min)>=x_+(lambda)`; hence (1.1) gives `|D_N(h;l_i)|<=2/137` simultaneously for all `i`. Thus the multi-box cutoff `K_+(lambda,l_min)` certifies `E` at every box in a finite list. (Only the beyond-window branch is used.) QED

## 5. Sharpness of the envelope threshold

Fix `K=K(a,theta)`, `lambda=K/a^4`, `a,l_0,L` and an index `k>=1`. For every `N>=1` set `F_N:=0`, `Z_N(S):=exp(G_N(S))` with `G_N(l_0):=K M_N^4 e^{-x_N}`, `G_N(2l_0):=-16 K M_N^4 e^{-2x_N}`, `G_N(S):=0` otherwise. Then `Z_N(S)>0`; `G_N` has finite support so `F_N=0` is the exact pressure and `G_N=o(S^4)`; this is a positive canonical partition family. At box `l_0`,
`D_N(l_0)=16G_N(l_0)-G_N(2l_0)=16K M_N^4 e^{-x_N}(1+e^{-x_N})=4096 lambda psi(x_N)`
exactly. Hence if `x_N in (x_-,x_+)` then `D_N(l_0)>2/137` and `E` fails for every cutoff `K_0<=N`; if `x_N>=x_+` then `D_N(l_0)<2/137`.

The `sharpness_family` certificates verify the interval identity between this two-term family and `4096 lambda psi(x_N)`, the strict failure inequality at `k_fail` and the holding inequality at `k_fail+1`: `(L,l_0,a,lambda)=(2,1,1,1)` with `k_fail=6, x=16`; `(2,1,1,1/100)` with `k_fail=6, x=16`; `(2,1,2,2)` with `k_fail=5, x=16`. Thus `x_+(lambda)` and no smaller universal threshold is exact for the KP-envelope class: any claimed smaller universal cutoff is refuted by this positive canonical family. This is envelope-class sharpness, not a lower bound for actual Wilson defects. QED

## 6. Exact response supremum

With `delta w=w_1-w_0`, `w_t=(1-t)w_0+tw_1`, `||w_t||_a<=theta`, `||delta w||_a<=eta`, the marked wrapping-cluster derivative expansion gives `|dG_M(w_t)/dt|<=K(a,theta) eta M^4 e^{-aM/4}`, hence `|G_M(w_1)-G_M(w_0)|<=K(a,theta) eta sup_{M>=2} M^4 e^{-aM/4}`. Since `f(M)=M^4 e^{-aM/4}` has the unique critical point `M=16/a` (maximum),
`sup_{M>=2} M^4 e^{-aM/4} = (16/a)^4 e^{-4}` for `0<a<=8`, `=16 e^{-a/2}` for `a>=8` (equal to `16e^{-4}` at `a=8`).
For `a<8` the max-form `max(16e^{-a/2},(16/a)^4 e^{-4})` equals the exact supremum; for `a>8` it is strictly larger (certified at `a=10,16,32` with ratio floors `1,3,1`). Nine certified brackets reproduce the table (`a=1/4: 307285.4298142933...`; `a=1: 1200.3337102121...`; `a=8: 0.2930502222...`; `a=16: 0.0053674020...`; `a=32: 0.0000018006...`). QED

## 7. Related-constant control: the 1027/1028 boundary

With `x_0=2/2055`, exact exponential intervals give `q=1/(e^{x_0}-1) in [q_lo,q_hi]` with `1027<q_lo<q_hi<1028` (`q=1027.00008110299950203625485301...`). Alternating rational log bounds certify `15(1/1027-1/(2*1027^2)+1/(3*1027^3)-1/(4*1027^4))>2/137` and `15(1/1028-1/(2*1028^2)+1/(3*1028^3))<2/137`; the certified integer staircase `ceil(kq)` is `1028,2055,3082,4109,5136,6163,7190,8217,9244,10271,11298,12325` for `k=1..12`. This is an inherited-constant control in the restricted-flat finite-group class only, not actual Wilson.

## 8. Machine-checkability, corruption suite, reproducibility

`certificates.json` contains **41 certificates of 7 types**: `envelope_identity` 1, `psi_critical` 1, `psi_two_roots` 16, `cutoff_sample` 10, `sharpness_family` 3, `response_supremum` 9, `c15l6_boundary` 1. Every stored number is an integer or an exact `[numerator,denominator]` pair.

`verify.py` is an independent, self-contained pure-stdlib verifier: outward-rounded rational interval arithmetic at 60 decimal places, fixed-point Taylor/geometric `exp`, range-reduced `2 atanh` `log`; no float or Decimal enters any verdict. It recomputes every bracket, sign, identity, cutoff, family value and supremum from definitions. Log: `SUMMARY: certificates=41 PASS=41 FAIL=0`.

`corrupt.py` applies **258 single-certificate mutations across all 7 types** (flipped coefficients/denominators, invalid witnesses, swapped/perturbed critical/root/cutoff brackets, wrong regimes, infeasible cutoff indices, broken sharpness levels, corrupted response brackets/ratio floors, swapped/perturbed boundary bounds and staircase entries) and requires rejection of each. Log: `CORRUPTION SUMMARY: PASS=258 FAIL=0 total=258`.

Reproduce from the report directory:
```sh
sh run_all.sh
# build.log: wrote certificates.json with 41 certificates
# verify.log: SUMMARY: certificates=41 PASS=41 FAIL=0
# corrupt.log: CORRUPTION SUMMARY: PASS=258 FAIL=0 total=258
```
Pure Python 3 stdlib; deterministic; no network; no external material copied. The builder uses `decimal` only to propose rational centres for root brackets, which are then widened and certified with exact interval signs; the verifier uses no Decimal. `tables.txt` is decimal display only and carries no certificate authority.

## 9. Result and ledger status change

- **Opening exploited -> result.** The inherited direct-route cutoff is valid but non-optimal; a stalled certificate opening had begun large-root brackets without a report or ledger entry. This work delivers the complete certified phase diagram (`lambda<=lambda_c` auto-`E`; `lambda>lambda_c` exact forbidden interval `(x_-,x_+)`), optimal integer cutoffs `K_+`/`K_0^*`, multi-box collapse, an explicit positive canonical sharpness family, and certified response-supremum brackets.
- **Ledger status change (repaired `(UPT) => E` bridge, direct-`E` branch).** The direct `(UPT_act)=>(RR_diag)=>E` branch now carries a certified sharp envelope threshold and cutoff theorem, extending the inherited sufficient-cutoff baseline (two-box sharp 17; repaired conditional arrows). Actual-Wilson `(UPT)`, `(RR_diag)`, `(RESP)`, `(R_0)`, `E`, mass gap remain OPEN; no actual-Wilson or breakthrough claim is made.
- **Consumer constants.** For any `(RR_diag)` realization with `(a,theta,l_0,L)` and KP constant `K(a,theta)`: compute `lambda=K/a^4`; if `lambda<=lambda_c` (certified `7.45944052039885e-7...`) then `E` holds with no cutoff condition; otherwise compute `K_+(lambda,l_0)` from `x_+(lambda)` (or use the certified sample rows); the same `K_+` covers every box `l>=l_0`. The threshold is sharp in the envelope class by the explicit family of §5.
- **Credits.** Internal read-only seeds on the repaired dilation-defect bridge: diagonal reference KP admission and corrected finite-size coefficient, two-box bridge/operator certificates, the stalled direct-`E` certificate opening, and the restricted-flat 1027/1028 constants. No external files fetched or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
