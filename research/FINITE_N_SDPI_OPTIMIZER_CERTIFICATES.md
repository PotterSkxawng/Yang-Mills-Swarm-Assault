# earlier report - Machine-checkable Sturm/PSD/interval certificates for the C07-L2 finite-n exact product optimizer, joint `(K0,K1)` frontier, and audit of inherited brackets

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact algebra/algorithms, certified by independent verifier): primitive-integer Sturm sequences with exact positive-scaling recurrence for the stationary polynomials `Q_k` and threshold polynomials `R_k` in both leakage branches `p=1,2` for `k=1..20`, each certifying exactly one positive root and a rational isolating bracket; exact rational brackets for `m_k*`, `Phi_k*`, `K_1^{(k,p)}` for `p=1,k=1..32` and `p=2,k=1..20`; rigorous tail-bounded infinite brackets for `K_1^{*,ex}`, `K_1^{**}`, ratio, `m_inf^{(1)}`, `m_inf^{(2)}`, `varpi0_*`, `Phi_inf^{(1)}`, and `h=1,2` roots; exact PSD/LDL/resolvent certificates for the sharp three-norm cross-leakage blocks; exact joint `(K0,K1)` factorization/frontier/slice identities. `NUMERICAL` (certified finite-k enclosures only, no limit theorem): doubled-gap intervals in `certificates.json`. `ERRATUM / COUNTEREXAMPLE` (to inherited printed brackets): certified refutation of the `earlier report` DOSSIER `X0-E1` h=2 clause; confirmed failure of `earlier report`'s infinite-horizon upper bound `0.4166556209`; typographical matrix erratum in `earlier report` prose. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)+(H1)` and A'; no Wilson instantiation is claimed. |
| Scope | Exact finite-`k` scalar-frontier product algebra, rational intervals/Sturm/PSD/linear-algebra certificates, and conditional consumer constants only. Not an actual-Wilson estimate; toy/model results are not promoted. |
| Constants | Benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `u0=1`, `m_b=1`. Certified seeds rechecked: `K_1^{*,ex} in (0.59417,0.59418)` (certified `0.5941737945637...`), `K_1^{**} in (2.08344886,2.08344887)` (certified `2.0834488639913...`), ratio in `(3.506,3.507)` (certified `3.506463736...`), `m_inf^{(1)} in (1.400063625031,1.400063625032)`, `Phi_inf^{(1)} in (0.06324573184,0.06324573190)` (refined certified bracket contains earlier report's value), `m_inf^{(2)}=0.65356346405...`. `p=1` table endpoints: `k=1`: `m*=1`, `Phi*=1/6`, `K=2` exact; `k=2`: `Phi*=0.100088338696...`, `K in (0.9148542155,0.9148542156)`; `k=8`: `Phi*=0.063671087371...`, `K in (0.59744,0.59745)`; `k=32`: `m*=1.4000636247...`, `Phi*=0.063245731897...`, `K=0.5941737947...`. `p=2` table endpoints: `k=1`: `Phi*=3/10`, `K=4` exact; `k=2`: `Phi*=9/34`, `K in (2.3626691635,2.3626691636)`; `k=10`: `Phi*=0.253902596962...`, `K in (2.0834526099,2.0834526100)`; `k=20`: `Phi*=0.253902435535...`, `K=2.0834488639...`. Infinite `varpi0_*^{(1)}=0.416655620947...`; `h=2` `m_root=1.05454667559...`, `varpi0_*=0.48672537444716...`. PSD scalar extremizer `(alpha,beta0,kappa,beta,delta^2)=(1,11/10,1/10,11/9,11/90)`, `C_B*=77/60`; strict 4x4 witness `(4/3,2,1/4,2,4/9)`, gaps `2/3` in beta frontier and `4/9` in three-norm frontier. |
| Files | `CLAIM.md`, `REPORT.md`, `certificates.json` (1.4 MB exact certificate bundle), `generate_certificates.py`, `verify_certificates.py`, `corruption_tests.py`, `certlib.py`, logs `generate.log`, `verify.log` (`SUMMARY PASS=3490 FAIL=0`), `corruption.log`, `out.txt` (Phi bracket diagnostic). |
| One-line public summary | Machine-checkable Sturm, interval, PSD/LDL, and frontier certificates for the finite-horizon SDPI Gram optimizer, with an independent verifier, 26 rejected corruption mutations, and a certified correction to an inherited erratum. |
| Opening exploited | earlier report stalled before REPORT with only exploratory scripts and no certificate verifier; earlier report finite-level values were decimal brackets `k<=8` without Sturm uniqueness/isolation certificates; earlier report finite-horizon `p=2` table `k<=10`; earlier report arbitrary-`varpi0` optimizer/brackets; earlier report/191/195 sharp cross-leakage and infinite optimizer. No report sibling claims computation/certification on C07-L2 (earlier report theory P2, earlier report L4 DAG/constants). |
| Ledger item moved | C07-L2 computation/certification: first machine-checkable Sturm uniqueness/isolation + interval + PSD/LDL + joint frontier certificate bundle (independent verifier 3490 PASS/0 FAIL, 26/26 corruption mutations rejected); inherited brackets re-audited; new certified corrigendum to `report/X0-E1` (h=2 clause withdrawn). Actual-Wilson instantiation remains `OPEN` at `(M1)-(M4)+(H1)+A'`. |

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** earlier report (`CLAIM.md`) planned Sturm/interval/PSD certificates for the C07-L2 finite-level optimizer, but its directory contains only `certlib.py`, `certcore.py`, and exploratory scripts; no `REPORT.md`, no serialized certificate bundle, no independent verifier, and no corruption suite landed. earlier report/earlier report supplied decimal brackets obtained by sign checks of rational functions `q_k,g_k`, not by polynomial Sturm sequences proving uniqueness of the positive stationary/threshold root. earlier report's `X0-E1` erratum flagged earlier report's printed brackets as truncated in both horizons.

**Result.** This report supplies a complete deterministic certificate bundle and independent exact verifier:

1. **Sturm uniqueness/isolation certificates.** For `p in {1,2}` and `k=1..20`, exact primitive-integer polynomial certificates for:
   - stationary equation `Q_k(m)=0` equivalent on `m>0` to `q_k(m)=1`, degree `k+1`;
   - boundary-threshold equation `R_k(x)=0` equivalent on `x>0` to `g_k(x)=1/2`, degree `k` (at `a=0`).
   Each certificate stores the polynomial, its full primitive Sturm sequence (with positive-scaling remainder recurrence), variation counts at `0`, `+infinity`, and isolating-bracket endpoints, positive-root count `1`, and root-count-in-bracket `1`. This is an 80-polynomial Sturm certificate set (`2 branches x 2 equations x 20 levels`).
2. **Certified interval tables.** Exact `Fraction` brackets for `m_k*`, `m_root`, `Phi_k*`, and `K_1^{(k,p)}`: `p=1` for `k=1..32`, `p=2` for `k=1..20`. Every `m_opt`/`Phi` bracket is checked against the definitions, including boundary/interior classification (`q_k(1)<=1` boundary) and a rigorous log-derivative envelope for interior `Phi*` enclosures.
3. **Infinite-limit and low-horizon brackets.** Exact rational partial-sum-plus-geometric-tail enclosures for `K_1^{*,ex}`, `K_1^{**}`, `m_inf^{(1)}`, `m_inf^{(2)}`, `Phi_inf^{(1)}`, and certified `h=1` (`1/sqrt(2)`, `2-sqrt(2)`) and `h=2` brackets.
4. **PSD/LDL, cross-leakage, and `(K0,K1)` frontier certificates.** Exact positive-semidefinite/positive-definite witnesses, LDL pivots, leading principal minors, resolvent identity, scalar-family equalities, factorization tests `Gamma_k=P_k H_k`, `k=1` explicit frontier points, and the `k=1` linear-slice crossover `lambda=4,B=4`.
5. **Independent verifier and corruption tests.** `verify_certificates.py` independently replays every Sturm division/remainder step, recomputes variations and all rational sign conditions, reconstructs determinants/LDL invariants, and re-derives every frontier/slice/asymptotic enclosure. Result: `SUMMARY PASS=3490 FAIL=0`. `corruption_tests.py` mutates 26 certificate fields (Sturm polynomials, sequence signs, recurrence terms, root counts, brackets, `Phi` bounds, threshold flags, infinite brackets, PSD pivots, invariants, factorization, frontier, audit flags, asymptotic rows); all 26 corrupted certificates are rejected: `SUMMARY PASS=26 FAIL=0`.
6. **Inherited-constants audit and new corrigendum.** All 9 `earlier report` threshold brackets (`k=2..10`) and all 7 `earlier report` `m_k*` brackets (`k=2..8`) pass exact sign tests. The infinite-horizon `earlier report` upper bound `0.4166556209` is confirmed refuted (`varpi0_*=0.416655620947...`). **New:** the second half of the `earlier report` DOSSIER erratum `X0-E1` is itself false: the `h=2` value is `0.48672537444716...`, not `0.486726955912...`; it lies strictly inside earlier report's original bracket `(0.4867245868,0.4867269559)`, so that upper bound is valid. Only the infinite-horizon endpoint fails.

**Ledger status change.** C07-L2 computational-certification leaf moves from "no bundled machine-checkable certificates; earlier report incomplete" to "Sturm/interval/PSD/LDL/frontier certificate bundle generated, independently verified 3490 PASS/0 FAIL, 26/26 corruption mutations rejected, inherited brackets audited with one new certified corrigendum". No actual-Wilson input is proved and no toy-to-Wilson transfer is made; `(M1)-(M4)`, all-tori `(H1)`, and A' remain `OPEN`.

---

## 2. Exact Sturm and interval certificate construction

### 2.1 Polynomials

At benchmark `K0=0,K1=1,n0=2,u0=1,a=0` and `N_j=n_j^p=(2^{j+1})^p`, define on `m>0`:

```
q_k^{(p)}(m) = ((1+m)/m) * sum_{j=0}^{k-1} 1/(m N_j + 1),
g_k^{(p)}(x) = sum_{j=0}^{k-1} x/(N_j + x).
```

The stationary equation `q_k^{(p)}(m)=1` is equivalent on `m>0` to

```
Q_k^{(p)}(m) = (1+m) sum_j prod_{i!=j}(m N_i + 1) - m prod_i (m N_i + 1) = 0,
```

degree `k+1`; the threshold equation `g_k^{(p)}(x)=1/2` is equivalent on `x>0` to

```
R_k^{(p)}(x) = 2x sum_j prod_{i!=j}(N_i+x) - prod_i(N_i+x) = 0,
```

degree `k`. Both are cleared over positive denominators, so positive roots coincide exactly. Polynomials are converted to primitive integer polynomials by positive rational scaling, preserving all signs.

### 2.2 Sturm certificate schema and independent verification

Each certificate stores: `polynomial_coeffs_asc` (primitive ints), `degree`, `sturm_sequence` (list of primitive integer polynomials), `positive_root_count`, `bracket` (two rationals `[num,den]`), `variations_0`, `variations_inf`, `variations_lo`, `variations_hi`, `root_count_in_bracket`, `endpoint_poly_signs`.

The verifier independently checks:

- polynomial primitivity/degree and `f0 = primitive(poly)`;
- square-freeness (`gcd(poly,poly')` constant);
- `f1` is a positive rational multiple of `f0'`;
- for each `i>=2`, `f_i` is a positive rational multiple of `-rem(f_{i-2},f_{i-1})`, computed by its own Fraction polynomial division;
- the last sequence element is a nonzero constant;
- Sturm variation counts at `0`, `+infinity`, `lo`, `hi` equal stored counts;
- `V(0)-V(+inf)=1` (exactly one positive root) and `V(lo)-V(hi)=1` (that root lies in the bracket); endpoints are not roots and have opposite signs;
- definition-level signs: `q_k(lo)>1>q_k(hi)` for stationary brackets; `g_k(lo)<1/2<g_k(hi)` for threshold brackets (`k=1` exact root at `N0=2^p` checked by polynomial evaluation).

### 2.3 Certified table excerpts

All displayed decimals are truncations of exact rational endpoints stored in `certificates.json` (`NUMERICAL` display only). Rows from `certificates.json`:

| `p` | `k` | regime | `m*` (or `m_root` for p=2 boundary) | `Phi_k*` | `K_1^{(k,p)}` |
|---:|---:|---|---|---|---|
| 1 | 1 | boundary | `1` exact | `1/6` exact | `2` exact |
| 1 | 2 | interior | `1.0545466755...` | `0.100088338696...` | `0.9148542155...` |
| 1 | 3 | interior | `1.2274919599...` | `0.078922946549...` | `0.7203295958...` |
| 1 | 5 | interior | `1.3569513730...` | `0.066754862468...` | `0.6213685899...` |
| 1 | 8 | interior | `1.3946756352...` | `0.063671087371...` | `0.5974419040...` |
| 1 | 10 | interior | `1.3987166550...` | `0.063351724871...` | `0.5949874565...` |
| 1 | 16 | interior | `1.4000425787...` | `0.063247386245...` | `0.5941864908...` |
| 1 | 20 | interior | `1.4000623096...` | `0.063245835268...` | `0.5941745880...` |
| 1 | 32 | interior | `1.4000636247...` | `0.063245731897...` | `0.5941737947...` |
| 2 | 1 | boundary | root `0.5` exact | `3/10` exact | `4` exact |
| 2 | 2 | boundary | root `0.6155429990...` | `9/34` exact | `2.3626691635...` |
| 2 | 3 | boundary | root `0.6440788357...` | `567/2210` exact | `2.1467300285...` |
| 2 | 5 | boundary | root `0.6529710628...` | `0.254067790423...` | `2.0872919292...` |
| 2 | 8 | boundary | root `0.6535542081...` | `0.253905018377...` | `2.0835088005...` |
| 2 | 10 | boundary | root `0.6535628855...` | `0.253902596962...` | `2.0834526099...` |
| 2 | 16 | boundary | root `0.6535634639...` | `0.253902435574...` | `2.0834488649...` |
| 2 | 20 | boundary | root `0.6535634640...` | `0.253902435535...` | `2.0834488639...` |

For `p=1` and `k>=2` the optimizer is interior (`m*>1`); `p=1,k=1` is boundary (`q_1(1)=1`). For `p=2` at benchmark `K1=1`, all `k<=20` are boundary (`1 < K_1^{**} < K_1^{(k,2)}`), so `Phi_k*` is exact rational `1/(2 Gamma_k(1))`; the stationary root bracket is still certified separately and lies below `1`. `p=2` table stops at `k=20`: its threshold gap decays as `4^{-k}` so double precision-level isolation requires deeper dyadic bisection beyond `k=20`; full Sturm certificates still cover `k<=20` both branches.

### 2.4 Certified infinite and low-horizon brackets

Using exact finite partial sums plus geometric tail bounds (`J=80`, and outward-rounded `log(1+x)` Taylor grid for `log Gamma_inf` with `J=64`, `exp` Taylor with rigorous positive tail, `terms=40`):

- `K_1^{*,ex} in (0.59417,0.59418)`; certified bracket endpoints `0.5941737945637...` (contains prior bracket).
- `K_1^{**} in (2.08344886,2.08344887)`; certified `2.0834488639913...`.
- Ratio `K_1^{**}/K_1^{*,ex}` certified in `(3.506,3.507)` (`3.506463736...`).
- `m_inf^{(1)} in (1.400063625031,1.400063625032)`; `m_inf^{(2)}=0.6535634640509...`.
- `varpi0_*^{(1)}=1/(1+m_inf^{(1)})=0.416655620947120...` (strictly above `0.4166556209`; inside earlier report repaired bracket `(0.41665562094,0.41665562095)`).
- `Phi_inf^{(1)}` certified inside earlier report bracket `(0.06324573184,0.06324573190)` via exact log-`Gamma_inf` bracket and max log-derivative margin bound.
- `h=1` `m_root=1/sqrt(2)` certified by `2m^2-1` bracket with `2 s_lo^2<1<2 s_hi^2`; `varpi0_*=2-sqrt(2)=0.5857864376269...` inside `(0.585786437,0.585786438)`.
- `h=2` `m_root=1.05454667559...` via `q_2(lo)>1>q_2(hi)`; `varpi0_*=0.48672537444716...`.

### 2.5 Certified finite-`k` doubled-gap enclosures (`NUMERICAL`, finite-k only)

`certificates.json` stores exact intervals for `2^k(K_1^{(k,p)}-K_1^{*,p})`, `2^k(m_inf^{(1)}-m_k*)`, and `2^k(Phi_k*/Phi_inf^{(1)}-1)` for `p=1,k=2..32`; and doubled threshold gaps for `p=2,k=2..20`. Selected values:

| branch | `k` | `2^k(K_k-K*)` | `2^k(m_inf-m_k*)` | `2^k(Phi_k/Phi_inf-1)` |
|---|---:|---|---|---|
| `p=1` | 2 | `(1.282721683..., 1.282721684...)` | `(1.38206779..., 1.38206780...)` | `(2.33012446..., 2.33012447...)` |
| `p=1` | 8 | `(0.83663601..., 0.83663602...)` | `(1.37932537..., 1.37932538...)` | `(1.72171314..., 1.72171315...)` |
| `p=1` | 16 | `(0.83206521..., 0.83206525...)` | `(1.37928808..., 1.37928810...)` | `(1.71428225..., 1.71428228...)` |
| `p=1` | 20 | `(0.83204828..., 0.83204877...)` | `(1.37928794..., 1.37928810...)` | `(1.71425456..., 1.71425483...)` |
| `p=2` | 8 | `(0.01534375..., 0.01534376...)` | - | - |
| `p=2` | 16 | `(0.00005989..., 0.00005996...)` | - | - |
| `p=2` | 20 | `(0.00000368..., 0.00000464...)` | - | - |

These are certified finite-`k` enclosures exhibiting scale `2^k` stabilization for `p=1` and `2^k` decay of doubled gaps for `p=2` (K gap `~4^{-k}`); no existence/limit theorem for the asymptotic constant is claimed here (that remains a proof task).

---

## 3. PSD/LDL and joint `(K0,K1)` frontier certificates

### 3.1 Cross-leakage witnesses

1. **Scalar extremizer:** `A=1`, `C=1/3`, `D=10/9`, `Bc=11/10`. `T=[[1,1/3],[1/3,10/9]]` has `det T=1>0`, exact LDL pivots `(1,1)`, Schur `S=9/10`, `D_A=1`; invariants `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta2=11/90`. Equality `delta2 = alpha*beta0*kappa/(1-kappa) = alpha*beta*kappa` holds exactly.
2. **Strict non-scalar 4x4 witness:** `T=[[A,C],[C,D]]` with `A=I2`, `D=diag(1,2)`, `C=diag(1/2,0)` (`Bc=diag(1,2)`). Leading principal minors `(1,1,3/4,3/2)>0`; LDL pivots `(1,1,3/4,2)>0`; exact resolvent identity `S^{-1}=A^{-1}+A^{-1}C D_A^{-1}C A^{-1}` verified. Invariants `alpha=4/3`, `beta0=2`, `kappa=1/4`, `beta=2`, `delta2=4/9`; strict gaps `beta0/(1-kappa)-beta=8/3-2=2/3>0`, `alpha*beta0*kappa/(1-kappa)-delta2=8/9-4/9=4/9>0`, and `delta2<alpha*beta*kappa=2/3`.
3. **Scalar family:** three further rational scalar blocks `(A,C,D,Bc)=(1,1/2,1,3),(2,1,5,7/3),(1/3,1/6,4/5,1/2)` satisfy exact scalar identities `beta=beta0/(1-kappa)` and `delta2=alpha*beta0*kappa/(1-kappa)`.
4. **Typographical erratum (non-load-bearing):** earlier report REPORT line 69 lists both `A=D=I_2` and `D=diag(1,2)`, and `checks.py` line 94 comment says `A=D=I2` while its code sets `D4=diag(1,2)`. Certificate verifies the invariants `(4/3,2,1/4,2,4/9)` and both strict gaps are identical for `D2=1` and `D2=2` because `C=diag(1/2,0)` annihilates the second coordinate; only the prose/comment is inconsistent.

### 3.2 Joint `(K0,K1)` factorization and frontier

- Exact factorization tests certify `Gamma_k(m;K0,K1)=P_k(K0/n0) H_k(m;K1)` at four rational parameter points spanning `p=1,2`, `K0>0`, `K1 in {1,1/2,1/16}`, `u0 in {1,3/2}`.
- Explicit `k=1` frontier points `(n0,K1,varpi)=(2,1/2,1/10) -> K0max=4`; `(2,1,1/8) -> K0max=2/3`; `(4,1,1/10) -> K0max=8`: `Phi_1(K0max,K1)=varpi` exactly, fails for `K0max+1/1000`, passes below.
- `k=1` linear slice at `lambda=4,B=4`: endpoints `Phi_0(B)=Phi_1(B)=1/6`, crossover `B=2lambda-4=4`; mixed point `(K0,K1)=(2,1/2)` gives `Gamma_1=10/3`, `Phi=3/20<1/6` (strictly suboptimal).

---

## 4. Inherited-constants audit and errata

1. **earlier report threshold brackets `k=2..10` (`p=2`):** 9/9 exact brackets valid: `g_k(lo)<1/2<g_k(hi)`. Certified values refine the table continuously (`k=2`: `2.36266916...`, ..., `k=10`: `2.08345261...`).
2. **earlier report `m_k*` brackets `k=2..8` (`p=1`):** 7/7 valid: `q_k(lo)>1>q_k(hi)`.
3. **Confirmed part of `report/X0-E1`:** earlier report printed `varpi0_*^(1) in (0.4166556207,0.4166556209)` has a truncated upper endpoint. Certified `0.416655620947120... > 0.4166556209`; the repaired bracket `(0.41665562094,0.41665562095)` is certified.
4. **New corrigendum to `report/X0-E1` (h=2 clause withdrawn):** `campaigns/report/C07/DOSSIER.md` line 38 states both printed upper bounds fail as rational enclosures and gives the h=2 true value as `0.486726955912...`. This is false. Certified `h=2` root `m_root in (1.05454667559,1.05454667560)` and `varpi0_* = 1/(1+m_root) in (0.486725374447161,0.486725374447162)`. This value lies strictly inside earlier report's original h=2 bracket `(0.4867245868,0.4867269559)`, so that upper endpoint is valid, not truncated; the quoted `0.486726955912` is strictly above the certified upper bound and is refuted. earlier report's own `checks.py` line 540 checked containment in the original bracket, confirming the DOSSIER prose is the error. Corrected statement: only the infinite-horizon upper bound `0.4166556209` fails; the h=2 clause is withdrawn.
5. **Minor notation typo noted:** earlier report line 88's rightmost display of `q_k` omits `u_0` in the numerator (`K_1/(m n_j+u_0K_1)` should be `u_0K_1/(m n_j+u_0K_1)`); its middle expression and `q_1` formula are correct, and at benchmark `u_0=1` all certificates are unaffected.

---

## 5. Verification, corruption tests, and reproducibility

- `generate_certificates.py` (pure stdlib, deterministic, writes `certificates.json`, 1.4 MB) -> `generate.log`.
- `verify_certificates.py` reads `certificates.json` independently (own polynomial arithmetic, Sturm replay, variations, tail/log/exp brackets, determinants/LDL, definitions) and prints `SUMMARY PASS=3490 FAIL=0` -> `verify.log`.
- `corruption_tests.py` runs the clean bundle and 26 targeted mutations; every mutation is rejected (`SUMMARY PASS=26 FAIL=0`) -> `corruption.log`. Mutations include Sturm polynomial coefficient tamper, Sturm first-step sign flip, recurrence-term tamper, positive-root-count tamper, bracket swap, bracket excluding root, table bracket collapse/shift, `Phi` bracket swap and too-low upper bound, threshold bracket swap/exact-flag tamper, optimizer-kind tamper, boundary-`Phi` non-exact tamper, infinite `K` bracket shrink, infinite `m` bracket swap, h=2 `X0-E1` flag tamper, PSD pivot negative, determinant tamper, invariant tamper, factorization tamper, frontier rate tamper, linear-slice value tamper, audit flag tamper, erratum flag tamper, and asymptotic enclosure tamper.
- Reproduce from `the working archive/earlier report/`:
  ```
  python3 generate_certificates.py > generate.log 2>&1
  python3 verify_certificates.py > verify.log 2>&1
  python3 corruption_tests.py > corruption.log 2>&1
  ```
- Labels: `PROVED` exact algebra/Sturm/interval/PSD/frontier identities verified; `NUMERICAL` decimal displays and finite-`k` enclosures; `ERRATUM` for `report/X0-E1` h=2 clause and earlier report prose typo; `OPEN` actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, A' diagonal limit/regularity/nontriviality.
- Public submission: `the release process/submit_public.py --wave report --slot earlier report --title "Machine-checkable Sturm and PSD certificates for the finite-n SDPI Gram optimizer" --summary "Exact Sturm uniqueness/isolation, rational interval, PSD/LDL, and joint (K0,K1) frontier certificates with independent verifier, corruption tests, and certified erratum corrigendum; actual Wilson inputs remain open." --theme principal --src the working archive/earlier report/REPORT.md --dest research/FINITE_N_SDPI_OPTIMIZER_CERTIFICATES.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
