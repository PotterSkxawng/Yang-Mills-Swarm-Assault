# Integrator card - earlier report (Campaign C15, E2 Computation/Certification 2)

- **Exact claims / labels.** E2-1 sharp two-box feasibility region for the repaired bridge (`PROVED`, abstract positive-partition class; machine-certified). E2-2 sign-constrained sharp `16` analogue (`PROVED`, abstract). E2-3 one-box impossibility / two-box minimality (`PROVED` obstruction, abstract). E2-4 exact bridge operator constants and finite-window PSD/LDL^T/Sturm spectral certificates (`PROVED` exact operator algebra + `CERTIFIED` rational computation). E2-5 rational-interval root certificates for the two-state `E` threshold `y_E` and the sharp two-state `(R_4^D)` constant `C_D*` at `y*` (`CERTIFIED`; upgrades a `NUMERICAL` bracket). E2-6 exact rational certificates for all separations and budgets used by the bridge (`PROVED`/`COUNTEREXAMPLE`, abstract). Conditional bridge constants `(UPT)⇒(R_0)`, `(UPT)⇒E`, `(R_0)+seed⇒E` (`PROVED-CONDITIONAL` on the named inputs).
- **Scope.** Every positive certificate is exact operator/sequence algebra or exact rational/interval arithmetic in the **abstract positive-partition class** (`Z_r(S)>0`, pressure `F_r` exists, `G_r=log Z_r-F_rS^4=o(S^4)`, defect `D_r=q^4log Z_r(S)-log Z_r(qS)`). **No actual 4D SU(2) Wilson `(R_p)`, log-defect bound, `(UPT)`, `(CB0)/(CB1)`, `(R_0)`, `E`, or mass gap is proved; all remain `OPEN`.** No breakthrough claim is made.
- **Constants.** `q=2`: forward `16+2^p = 17,18,20,24,32`; inverse `1/(16-2^p)=1/15,1/14,1/12,1/8,∞`; round trip `17/15`; `q=3`: `82,84,90,108,162` and `1/80,1/78,1/72,1/54,∞`; two-box constant `17` (and `16` under nonnegative residuals); `E` threshold `2/137`, constant-shift threshold `2/2055`, two-box zero-reference threshold `2/2329=2/(17·137)`; `y_E≈3.499483114220663192572488808152`; `y*∈[0.300818152089899,0.300818152089900]`; `C_D*∈[11.324910344148021,11.324910344148098]`; `2/8192-1/4097=1/16781312`, `2/8192-3/8192^2-1/4097=4093/274945015808`, `1027<1/(e^{2/2055}-1)<1028`.
- **Files.** `the working archive report/{CLAIM.md,REPORT.md,certificates.json,build_certs.py,verify.py,corrupt.py,run_all.sh,build.log,verify.log,corrupt.log}`.
- **One-line public summary.** Certified exact certificates and corruption tests for the repaired dilation-defect bridge: sharp two-box feasibility region, bridge operator constants, PSD/Sturm spectra, and high-precision E-threshold roots.
- **Opening exploited.** report C20 seed dossier and reports earlier report §5 (Props 3-4), earlier report Thm 2, earlier report §2 (two-box seed bridge), earlier report §4, earlier report Thms 1-2, earlier report §1; earlier report §2/§5; earlier report. The seed left the abstract bridge with certificates absent and with the two-box condition only sufficient.
- **Ledger item moved.** **C15-L2**: abstract repaired-bridge certificate package completed; two-box terminal bridge upgraded from sufficient inequality to exact sharp iff region with extremal construction, one-box obstruction, and certified constants. Actual-Wilson C15-L2 content remains `OPEN`.
- **Submission.** Public candidate submitted via `the release process/submit_public.py --wave report --slot earlier report --theme principal --src the working archive report/REPORT.md --dest research/earlier report.md`.

---

## 1. Result and ledger change

The seed repaired bridge says: `(UPT)⇒(R_0)` and `(UPT)⇒E` separately, `(R_0)` needs an independent reference seed for `E`, and the two-box inequality
`|D_N(ℓ_0)| ≤ |D_{K_0}(ℓ_0)| + 16|ρ_{N,K_0}(ℓ_0)| + |ρ_{N,K_0}(2ℓ_0)|`
gives a sufficient margin `d+17ε≤2/137` (earlier report). Our E2 contribution turns this into a sharp certified decision and supplies machine-checkable certificates plus corruption tests:

1. **E2-1 (`PROVED`, abstract; certified).** For fixed `K_0,ℓ_0` and `d:=|D_{K_0}(ℓ_0)|`, `ε:=sup_{N≥K_0}max(|ρ_{N,K_0}(ℓ_0)|,|ρ_{N,K_0}(2ℓ_0)|)`, the maximal universal sufficient region for `E` at `ℓ_0` is **exactly** the rational triangle
   `d≥0, ε≥0, d+17ε≤2/137`, with vertices `(0,0)`, `(2/137,0)`, `(0,2/2329)`. Sufficiency is the two-box identity; sharpness is an explicit positive canonical family for every point with `d+17ε>2/137` (Proof §2).
2. **E2-2 (`PROVED`, abstract).** If residuals at the two boxes are constrained nonnegative (`0≤ρ≤ε`), the sharp constant is `16` and the exact region is `d+16ε≤2/137`; LP primal/dual certificates prove both `17` and `16` (§2, §4).
3. **E2-3 (`PROVED` obstruction).** One-box response at `ℓ_0` alone does not bound `D_N(ℓ_0)`: for every `M` there is a positive canonical family with `ρ(ℓ_0)=0`, `ρ(2ℓ_0)=-M`, `D_N(ℓ_0)-D_{K_0}(ℓ_0)=M`. Hence the second box `2ℓ_0` in the repaired bridge is minimal (§2).
4. **E2-4 (`CERTIFIED`).** Exact finite-window operator/inverse certificates for `q=2,3`, `p=0..3`; exact rational LDL^T positive-definiteness and exact Sturm root-count certificates for `M_J=(q^4+1)^2I-T_JT_J^T` (q=2, J=0..8; q=3, J=0..5), certifying the spectral bound `‖T_J‖_2<q^4+1` and `‖T_J‖_∞=q^4+1` with sharp alternating extremals. This certifies all numerical constants entering the bridge operator (§3, §4).
5. **E2-5 (`CERTIFIED` high-precision interval roots).** Exact rational interval certificates, using outward-rounded rational interval arithmetic (no floating-point trust), for:
   - the unique two-state `E` threshold `y_E` solving `16log(1+e^{-2y})-log(1+e^{-32y})=2/137`: `D2(y_E)=2/137`, unique because `D2` is strictly decreasing from `15log2` to `0`; bracket in §5;
   - the unique positive critical point `y*` of `N(y)/y` with `N(y)=logcosh(16y)-16logcosh y`, and the sharp two-state `(R_4^D)` constant `C_D*=N(y*)/y*`: 15-digit rational brackets in §5 (upgrades earlier report's numerical bracket to a certified rational certificate).
6. **E2-6 (`PROVED`/`COUNTEREXAMPLE`, abstract; certified).** Exact-rational certificates for: `(R_0)⇏E` (`c=1/100` constant family, `D=3/20>2/137`; `ln2` alternating bracket `S_24>2/137`), `E⇏(R_0)` (odd-anchor tower `S_K=3^K`), `∩_{p>0}(R_p)⇏(R_0)` (`S_s=3^{s^2}` tower), finite-box `(CB0)⇏(R_0)`, exact `(CB1)` budget fractions, and the `1027/1028` phase boundary (§6).
7. **Machine verification.** `certificates.json` has **55 certificates of 14 types**; `verify.py` (independent, pure stdlib, exact `Fraction` plus outward-rounded interval checks) reports **PASS=55 FAIL=0**. `corrupt.py` applies **41 mutations** covering every certificate type (flipped constants, perturbed matrices/pivots/charpolys/Sturm counts, infeasible LP data, wrong region flags, bad root brackets/signs); **all 41 are rejected** (`CORRUPTION SUMMARY: PASS=41 FAIL=0`). Reproduce with `sh run_all.sh`.

Ledger status change: C15-L2 moves from an open sufficient-condition audit to a **sharp certified abstract bridge characterization** (`PROVED-CONDITIONAL` conditional arrows with exact constants; sharp `PROVED` two-box criterion/obstructions). Actual 4D SU(2) Wilson `(UPT)`, `(R_0)`, `E` remain `OPEN`; no actual-Wilson theorem is claimed.

## 2. E2-1/E2-2/E2-3: sharp two-box bridge and minimality

Let `Z_r(S)>0`, `F_r=lim S^{-4}\log Z_r(S)`, `G_r=\log Z_r-F_rS^4=o(S^4)`, `ρ_{N,K}=G_N-G_K`, `D_r(S)=16\log Z_r(S)-\log Z_r(2S)=16G_r(S)-G_r(2S)` (since `16F_rS^4-F_r(2S)^4=0`). Therefore `ρ_{N,K}(S)=G_N-G_K` is canonical and
`D_N(S)-D_K(S)=16ρ_{N,K}(S)-ρ_{N,K}(2S)`.
Fix `K_0≥1`, `ℓ_0>0` in the doubling-closed side class, and set `d:=|D_{K_0}(ℓ_0)|`, `ε:=sup_{N≥K_0}max(|ρ_{N,K_0}(ℓ_0)|,|ρ_{N,K_0}(2ℓ_0)|)`.

**E2-1 theorem (`PROVED`, abstract).**
(a) If `d+17ε≤2/137`, then `E` holds at `ℓ_0`: for every `N≥K_0`,
`|D_N(ℓ_0)|≤|D_{K_0}(ℓ_0)|+16|ρ_{N,K_0}(ℓ_0)|+|ρ_{N,K_0}(2ℓ_0)|≤d+17ε≤2/137`.
(b) Conversely, if `d,ε≥0` satisfy `d+17ε>2/137`, there is a positive canonical partition family with exact values `d,ε` that fails `E` at `ℓ_0`. Choose three distinct sides `ℓ_0,2ℓ_0,4ℓ_0`; set `F_r=0`, `G_{K_0}(ℓ_0)=0`, `G_{K_0}(2ℓ_0)=-d`, `G_{K_0}(4ℓ_0)=0`, zero elsewhere; for every `N>K_0` set `G_N=G_{K_0}+ρ` with `ρ(ℓ_0)=ε`, `ρ(2ℓ_0)=-ε`, `ρ(4ℓ_0)=0`, zero elsewhere; for `r<K_0` set `G_r=0`. Then `Z_r=e^{G_r}>0`, `F_r=0` is the exact pressure (each `G_r` has finite support so `G_r=o(S^4)`), `D_{K_0}(ℓ_0)=0-(-d)=d`, `sup_{N≥K_0}max(|ρ(ℓ_0)|,|ρ(2ℓ_0)|)=ε`, and for every `N>K_0`, `D_N(ℓ_0)-D_{K_0}(ℓ_0)=16ε-(-ε)=17ε`, so `|D_N(ℓ_0)|=d+17ε>2/137`; `E` fails. Thus the maximal universal sufficient region is exactly the triangle `d+17ε≤2/137`. The boundary equality is sharp but holds (`≤`); every strict outside point fails.

**E2-2 (sign-constrained class).** If in addition `0≤ρ_{N,K_0}(S)≤ε` for `S∈{ℓ_0,2ℓ_0}`, then `16ρ(ℓ_0)-ρ(2ℓ_0)≤16ε`, so `d+16ε≤2/137` suffices. Sharpness: use the same construction with `ρ(ℓ_0)=ε`, `ρ(2ℓ_0)=0`; then `D_N-D_{K_0}=16ε`. The two constants are exact LP optima certified by primal/dual witnesses: `max_{|x|,|y|≤1}(16x-y)=17` (primal `(1,-1)`, dual `(16,0,0,1)`), and `max_{0≤x,y≤1}(16x-y)=16` (primal `(1,0)`, same dual). Both LP certificates are in `certificates.json` (`lp_two_box_unrestricted`, `lp_two_box_nonnegative`) and verified exactly.

**E2-3 (two-box minimality).** Suppose only one-box residual data at `ℓ_0` is available. For any `ε,M>0`, take `d=0`, `G_{K_0}(2ℓ_0)=-M` and `G_N` adding `ρ(ℓ_0)=0`, `ρ(2ℓ_0)=-M`. Then `|ρ(ℓ_0)|=0≤ε` yet `D_N(ℓ_0)-D_{K_0}(ℓ_0)=16·0-(-M)=M`. Hence no inequality `|D_N(ℓ_0)|≤|D_{K_0}(ℓ_0)|+Cε` with finite `C` exists from one-box data; the two boxes `ℓ_0,2ℓ_0` are minimal. Certified sample: `one_box_impossibility` (`ε=1/10`, `M=100`, increment `100`).

**Bridge interpretation.** Under `(UPT)`, the wrapping-polymer response/derivative estimate gives `(R_0)` with `C_0=C_poly A_0` and hence `|ρ_{N,K_0}(S)|≤C_0x_{K_0}=C_0A_0L^{-(a-υ)K_0}` on all sides (using `x_K≤A_0L^{-(a-υ)K}`), so the condition for `E` is the certified margin `|D_{K_0}(ℓ_0)|+17C_0A_0L^{-(a-υ)K_0}≤2/137`, with zero-reference response budget `ε≤(2/137)/17=2/2329≈8.5874×10^{-4}`. Under `(UPT)`, the reference KP expansion also gives `E` directly (`(UPT)⇒E`), which is indispensable: `(R_0)` alone gives `ε=0` but no bound on `d`; the constant family `c=1/100` has `d=15c=3/20>2/137`, `ε=0` and fails `E`.

## 3. E2-4: bridge operator certificates (rational, PSD, spectral, Sturm)

On a dyadic orbit `S_j=2^jS_0`, the canonical bridge operator is `(Tf)_j=16f_j-f_{j+1}`, with inverse `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}`. For `q=2,3` and `p=0..3`, the weighted `X_p`-norms are exact:
`‖T‖_{X_p→X_p}=q^4+q^p`, `‖T^{-1}‖_{X_p→X_p}=1/(q^4-q^p)`; at `p=4` inversion is infinite (`K=∞`). For `q=2,p=0` these are `17`, `1/15`, round trip `17/15`; the extremal forward sequence is alternating `ρ_j=(-1)^j` giving `Tρ=17(-1)^j`, and the extremal inverse sequence is constant `δ≡1` giving `ρ≡1/15`.

Finite windows `T_J` (`J+1` boxes, zero boundary at `J`) are certified in `finite_window_q{q}_J{J}` for `q=2, J=0..10` and `q=3, J=0..6`: the stored exact rational `T_J^{-1}` is checked by `T_JT_J^{-1}=T_J^{-1}T_J=I`; for every `p=0..3` the maximum weighted row sum equals the row-0 sum and is `≤1/(q^4-q^p)` (e.g. `q=2,J=10,p=0`: `1172812402961/17592186044416≈0.0666666666666629<1/15`); the forward weighted row maximum equals the extremal `q^4+q^p` for `J≥1` (and `q^4` for `J=0`), attained by the alternating weighted vector.

**PSD/LDL^T and Sturm spectral certificate.** Let `M_J=(q^4+1)^2I-T_JT_J^T`. We certify `M_J≻0` twice independently: (i) an exact rational `LDL^T` decomposition with all pivots positive (`L D L^T=M_J` checked entrywise; for q=2 pivots begin `32,24,64/3,...`, last `(17J+33)/(J+1)>0`; for q=3 begin `162,243/2,108,...`); (ii) exact `Sturm` root count on the characteristic polynomial of `M_J`: the stored chain satisfies `p_0=charpoly(M_J)`, `p_1=p_0'`, `p_{k+1}=-rem(p_{k-1},p_k)` exactly, and `V(0)-V(+∞)=J+1` (all `J+1` eigenvalues positive). This certifies `T_JT_J^T≺(q^4+1)^2I`, i.e. spectral norm `‖T_J‖_2<q^4+1`; the alternating Rayleigh quotients increase toward the bound from below (q=2: `J=0:256`, `J=1:272.5`, `J=4:282.4`, `J=8:285.333<289`; q=3: `J=0:6561`, `J=5:6696.833<6724`). Certificate counts: 15 PSD/Sturm certificates; all pass.

## 4. E2-5: certified high-precision roots for E thresholds and two-state sharp constant

All checks in this section use exact `Fraction` interval arithmetic with outward rounding at fixed decimal precision (`exp` via positive Taylor series with exact geometric remainder bound; `log` via the alternating `2atanh` series with exact next-term remainder; no floating-point trust).

**(a) Two-state `E` threshold.** For `g(y)=log(1+e^{-2y})`, the two-state family `Z_r(S)=e^{(F_0+x_r)S^4}2cosh(x_rS^4)` has `D_r(S)=D2(y):=16g(y)-g(16y)` with `y=x_rS^4`. `D2'(y)=32[-u/(1+u)+u^{16}/(1+u^{16})]<0` for `y>0` (`u=e^{-2y}\in(0,1)` and `h(t)=t/(1+t)` is increasing), with `D2(0)=15log2` and `D2(∞)=0`. Hence there is a unique `y_E>0` with `D2(y_E)=2/137`, and `D_r(S)>2/137` iff `x_rS^4<y_E`. Exact rational sign certificates give
`y_E ∈ [437435389277582899071561101019/125000000000000000000000000000, 3499483114220663192572488808153/1000000000000000000000000000000]`
=`[3.499483114220663192572488808152, 3.499483114220663192572488808152+10^{-30}]`, with certified `D2(lo)>2/137>D2(hi)` (excess/deficit `≈±10^{-32}`). This pins the exact threshold at which a two-state/coexistence testbed starts satisfying or violating `E`; it is not an actual-Wilson statement.

**(b) Sharp two-state `(R_4^D)` constant.** With `N(y)=15log2-16g(y)+g(16y)=logcosh(16y)-16logcosh y` and `N'(y)=32[u/(1+u)-u^{16}/(1+u^{16})]`, put `F(y)=N(y)-yN'(y)`. `F'(y)=-yN''(y)` and
`N''(y)=64[-u/(1+u)^2+16u^{16}/(1+u^{16})^2]`. The ratio `16u^{15}(1+u)^2/(1+u^{16})^2` is strictly increasing in `u` (log derivative `15/u+2/(1+u)-32u^{15}/(1+u^{16})>15/u-32u^{15}/(1+u^{16})+...>0` since `15(1+u^{16})>32u^{16}` for `u<1`), so `N''` has exactly one zero; `F` decreases from `F(0)=0` to its minimum and then increases to `15log2>0`; hence `F` has a unique positive zero `y*`, the unique interior maximizer of `N(y)/y`, and `C_D*` `=N(y*)/y*` is the sharp two-state `(R_4^D)` constant (earlier report). Exact interval certificates:
- `y*∈[300818152089899/10^{15}, 300818152089900/10^{15}]`, with `F(lo)<0<F(hi)` (certified `F_lo_upper<0<F_hi_lower`);
- on `[3008/10^4,3009/10^4]`, certified `N''<0` (upper bound `<0`), hence `F'>0` and `N'>0`; thus `C_D*=N(y*)/y*` is enclosed using monotone `N` and `y*`: `C_D*∈[N(lo)/y_hi,\,N(hi)/y_lo]`, rounded outward to `[11324910344148021/10^{15}, 11324910344148097/10^{15}] = [11.324910344148021, 11.324910344148098]` (contains `11.3249103441480587…`). This upgrades the seed's numerical bisection bracket to a rational machine-checkable certificate with analytic global uniqueness.

## 5. E2-6: certified separations and constants used by the bridge

All certificates are exact `Fraction` identities/inequalities checked by `verify.py`:

| Claim | Certificate | Exact values / checks |
|---|---|---|
| `(R_0)⇏E` | `constant_family_counterexample` | `c=1/100>2/2055`; `Z_r=e^c`; `ρ=0` so all `(R_p)` with `C_p=0`; `D=15c=3/20>2/137`; `E` fails. (`15c>2/137 ⇔ c>2/2055`.) |
| `log2>2/137` | `ln2_alternating_bracket` | `ln2∈[S_24,S_25]` alternating partial sums; `S_24=3602044091/5354228880≈0.67275>2/137`. |
| `E⇏(R_0)` | `E_not_R0_profile` | sides `S_K=3^K`, `log I_N(S_K)=1/16` for `N≥K+1`, `0` else; `D_N(1)=0` (`E` holds at `ℓ_0=1`); residual `1/16` at `S_K`; `(R_3)` with `C_3=1/16`; `(R_0)` fails for `C_0=1,10,100,10^6` at `K=3,5,7,16` (`3^K>17C_0` exact). |
| `∩_{p>0}(R_p)⇏(R_0)` | `p0_endpoint_tower` | `S_s=3^{s^2}`, `x_s=3^{-s}`; residual `1/16`, defect `1`; for every `p>0`, `p s^2-s` bounded below with finite minimum so `(R_p)` holds (certified for `p=1..4`, explicit `C_1=1/16`, `C_1^D=1`); at `p=0`, `residual/x_s=3^s/16→∞` (`s=16`:`3^16=43046721>16·10^6` and `>10^6`), both `(R_0)` and `(R_0^D)` fail. |
| finite-box `(CB0)⇏(R_0)` | `finite_box_CB0_separation` | for finite `B` (sample `B={1,2,3,4,6,12,1012,2024}`, prime `q=5∉P`), `log I_N(q^K)=1/16` for `N≥K+1`; every `S∈B∪2B` has `D_N(S)=0` (`X=0≤1/8192`), while `D_{K+1}(q^K)-D_K(q^K)=1`; checked `K=1..12`. |
| `(CB1)` budget | `CB1_budget_constants` | `2/8192-1/4097=1/16781312>0`; `2/8192-3/8192^2-1/4097=4093/274945015808>0`. |
| phase boundary `1027/1028` | inherited constants (rechecked in §3/§5 text) | `1027<q_0=1/(e^{2/2055}-1)<1028` and `D(1027)>2/137>D(1028)`, `D(n)=15log(1+1/n)` (earlier report exact rational Taylor; not duplicated here). |

## 6. Machine-checkability, corruption tests, reproducibility

Certificate file: `certificates.json` (`schema=earlier report`, 55 certificates, 14 types: `power_norm` 10, `finite_window` 18, `psd_spectral_sturm` 15, `lp_dual` 2, `two_box_region` 1, `ln2_bracket` 1, `constant_family` 1, `E_not_R0` 1, `one_box` 1, `p0_tower` 1, `CB0` 1, `CB1_budget` 1, `root_yE` 1, `root_ystar_CD` 1). Every stored claim is stored as exact integers/`[numerator,denominator]` pairs; `verify.py` recomputes:
- rational matrix identities `T_J T_J^{-1}=I`, weighted row sums and extremals;
- `LDL^T` residual and pivot positivity; characteristic polynomial (Faddeev-LeVerrier) and exact Sturm chain remainders, variations and positive-root count;
- LP primal feasibility, dual feasibility, equality of primal/dual objectives;
- region tests, extremal construction identities, `ln2` alternating partial sums, `E⇏R_0` witness inequalities, `p0` tower exponents, `CB0` coprimality/prime checks and `CB1` budget rationals;
- transcendental sign certificates via outward-rounded `Fraction` interval arithmetic (Taylor/atanh remainder bounds) at rational bracket endpoints.

`corrupt.py` mutates one certificate at a time in 41 ways (wrong inverse/forward/round trip; perturbed `Tinv`, row sums, extremals; negative LDL pivot; perturbed `L`; raised Rayleigh; perturbed charpoly; off-by-one Sturm counts; LP value/dual/primal feasibility corruptions; wrong region denominator/test flag/extremal `D_N`; bad `ln2` bracket; boundary `c=2/2055`; wrong `D`; bad `E⇏R_0` witnesses; one-box infeasible data; bad `p0` threshold/exponent; non-coprime `B`, composite `q`; wrong `CB1`; swapped/perturbed root brackets; positive `F_lo_upper`; wrong `C_lo/C_hi`; bad monotone interval; positive `N''` upper bound). Every mutated certificate is rejected by `verify.py`: `CORRUPTION SUMMARY: PASS=41 FAIL=0`.

Reproduce from `the working archive report/`:
```sh
sh run_all.sh
# build.log:  wrote certificates.json with 55 certificates
# verify.log: SUMMARY: certificates=55 PASS=55 FAIL=0
# corrupt.log: CORRUPTION SUMMARY: PASS=41 FAIL=0 total=41
```

**Scope and inherited-credit statement.** All `PROVED`/`CERTIFIED`/`COUNTEREXAMPLE` results above are exact algebra, exact rational arithmetic, or abstract positive-partition families on torus sides; they do not construct or estimate the actual 4D SU(2) Wilson measure. The conditional bridge inputs `(UPT)` (uniform all-torus Kotecký-Preiss representation of `A_K^W` and `A_K^W+W_{N,K}` with constants independent of `K,N,S,h`), `(REF)`/`(AR_0)`, `(CB0)/(CB1)`, actual-Wilson `(R_p)` (`p<4`), log-defect bounds, `(R_0)`, `E`, and the mass gap are all `OPEN`. Credit: earlier report (canonical inversion, `(UPT)` bridge, separations), earlier report/276/278/279/282 (weighted operator thresholds, log loss), earlier report/325/327/329/336/494 (C20 seed theorems, two-box seed bridge, sharp two-state constants, CB0/CB1 arithmetic, phase boundary). No external files were fetched or copied; code is pure Python 3 stdlib.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
