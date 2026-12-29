# Constant, quantifier, uniformity and scope audit of the prior-wave claim corpus: kill/retain register with two headline kills

## Integrator card

- **Exact claims and labels:**
  1. **Headline counterexample and corrected theorem (`COUNTEREXAMPLE` + `PROVED`, actual 4D SU(2) Wilson at `beta_W=0` only).** The claim that the sharp zero-coupling `BP(n,varpi)` and `BP_loc(n,varpi)` constant is `(1+1/n)^2` is **FALSE**. A unit-plaquette trace has three link-base sites, not four vertex corners; the exact anchor count is `n^3(n+2)`, giving sharp constant **`1+2/n`**. At `n=2`, `f=Re Tr U_p` has `E_2(f)/Var=32/16=2<9/4`. The corrected ANOVA proof gives sharp `BP`/`BP_loc` = `1+2/n`, all-tori `(H1)` `varpi_0=1+2/n_0`, fine-scale margin `1+2/n'`. The qualitative consequences `>1` and `varpi=1` non-sharp survive.
  2. **Headline margin erratum (`PROVED` exact-arithmetic replay; stale constant killed).** The strong-coupling consumer certificate at `beta_W=55615/100000` quotes total `0.014991710658<0.015` (including caps16/18), margin `8.289342e-6`, omitting the non-mod-2 term `R_n11=7.281583584e-6`. The exact Fraction replay adds it: dedup-only total `0.014998990690`, margin `1.009310013e-6`; combining the certificate's caps16/18 total with `R_n11` gives total `0.014998992241584` and corrected margin **`1.007758416e-6>0`** (factor `8.225` smaller than quoted; caps delta `1.551597e-9`). The certificate still passes, but its robustness is overstated; the sharp kill radius is `1.007758416e-6`, and three new cap shells are not yet bounded against it.
  3. **Averaged-constant correction (`PROVED` algebra/analysis).** Under the general envelope `|theta_j|<=C_theta u_j^{-1}(1+log u_j)^M`, the moving-CFN averaged constant `C_avg=3C_a+2C_theta/A_L` is valid only for `M=0` (log-free Lipschitz `theta`). For `M>=1` the correct constant is `C_avg^corr=3C_a+C_theta(2/A_L+1/U_*)P_M(1+log U_*)`, `P_M(t)=sum_{k=0}^M (M!/k!)t^k`. Omitted factor: `log10 P_20=31.9259` at `U_*=10^{16.123753}`; `log10 P_32=59.2224`, `P_32/2=8.344e58` at `U_*=10^{29.793447}`.
  4. **Complete kill/retain register (`PROVED` audit).** 20 headline kill/retain rows (K1-K20), 9 quantifier/scope rules (Q-A..Q-I), and a status matrix for all 160 prior-wave campaign load-bearing items (20 campaigns x L1-L8). No actual-Wilson bottleneck row is closed; every non-OPEN verdict is algebra, exact finite enumeration, model/testbed, or `PROVED-CONDITIONAL` with named open cut-sets.
- **Scope:** actual 4D SU(2) Wilson at `beta_W=0` for the corrected `BP`/`BP_loc` theorem (product Haar); the negative counterexample to `(1+1/n)^2` applies to the same zero-coupling measure. All positive-coupling actual-Wilson claims remain `OPEN`; no continuum, mass-gap, existence, or Clay claim is made. Other kills concern algebra, finite/model-class claims, or stale consumer constants.
- **Constants:** sharp zero-coupling `BP`/`BP_loc` `1+2/n` (`n=2: 2` not `9/4`; anchor counts `n=2,3,4,5: 32,135,384,875` vs `36,144,400,900`); corrected strong-coupling margin `1.007758416e-6` full (stale `8.289342e-6`, `R_n11=7.281583584e-6`, factor `8.225`; dedup-only `1.009310013e-6`); `M=20` vs `M=32` thresholds `T1(20,13)=10^{16.123753}`, `T1(32,13)=10^{29.793447}`; `C_avg^corr`; `kappa_V` supremum `min(kappa_0,delta_0/4)`; `delta_10^max=9.892662648e-4=8.10407c`, `delta_11^max=6.686121e-5<c`; dilation-defect margin `1.1523e-9`, `q=1027.0000811`; `log(3425/3416)=0.002631195787865213`.
- **Files:** `REPORT.md`, `REGISTER.md`, `checks.py`, `checks.log`.
- **One-line public summary:** A line-locked audit of the prior-wave claim corpus kills a miscounted zero-coupling `BP` constant (correct value `1+2/n`, not `(1+1/n)^2`), corrects an overstated strong-coupling safety margin by a factor 8.2, exposes the exact polylog factor missing from the averaged moving-CFN constant, and deposits a complete kill/retain register for all 160 load-bearing items.
- **Opening exploited:** the prior-wave global live ledger and all 20 campaign ledgers/dossiers (160 items); the unflagged cross-campaign contradiction between the zero-coupling Poincare-constant report `(1+1/n)^2` and the product-Haar D-block computation `1+2/n`; the unflagged live-ledger margin versus the exact Fraction replay; the averaged-bound erratum versus the moving-CFN audit `C_avg`; the scope-bridge versus averaged-bound `M=20/32` and `kappa_V` conflicts.
- **Ledger item moved:** the constants/quantifiers/scope audit item (audit constants, quantifiers, uniformity, scope of all prior-wave main claims; produce a kill/retain register): moved from launch `OPEN` to delivered register, with two new headline kills/errata (K1 zero-coupling `BP`/`BP_loc` constant; K2 strong-coupling margin), one sharp algebra theorem (K4), and all 160 items adjudicated. This audit does not change any actual-Wilson bottleneck row from `OPEN`.

---

## 1. Method

Each prior-wave main claim was normalised to `(id, quantifier prefix, regime/scope, constants, consumer edge, inherited sources)` and subjected to three rules:

1. **Quantifier-order / uniformity rule.** Classify each claim as pointwise-in-parameters, uniform-in-N, uniform-in-`u`/`beta`, or conditional on a named uniform hypothesis. Flag any replacement of a pointwise statement by a uniform one, any fixed-beta statement used at principal tuning, and any one-box/finite-box statement used for a volume-uniform conclusion.
2. **Constant-arithmetic rule.** Recompute every printed threshold, floor/ceiling, ratio and margin from its defining formula in exact rational arithmetic or 100-digit `Decimal`; flag stale, rounded, or dominated constants, and record the exact margin (kill radius).
3. **Scope-inheritance rule.** Propagate the model-class / reduced-chart / finite-group / testbed / conditional boundary along every consumer edge; kill any toy-to-Wilson promotion or dropped hypothesis.

## 2. Headline kill K1: zero-coupling constant `(1+1/n)^2` is false

### 2.1 Definitions and the disputed count

The zero-coupling Poincare-constant report defines a cube `V_x` of side `n` as the set of links with base point in `x+[0,n)^4`, `P_x` the conditional expectation outside `V_x`, and `E_n(f)=n^{-4} sum_x mu(|f-P_x f|^2)`. Under product Haar at `beta_W=0`, for an ANOVA component `f_B` of link set `B`:

`P_x f_B = f_B` if `B cap V_x = empty`, and `0` otherwise, because `B cap V_x` contains a link `e` and integration in `U_e` annihilates the mean-zero component. Hence

`E_n(f) = n^{-4} sum_{B != empty} ||f_B||_2^2 N(B)`, where `N(B)=#{x: B cap V_x != empty}`.

A unit plaquette consists of four links. With the canonical positive orientation, their base points are **three** vertices: `x` (two links), `x+e_0`, `x+e_1`. The fourth vertex `x+e_0+e_1` is the common endpoint of two links, not the base point of any link. Therefore a cube meets the plaquette link set iff `x+[0,n)^4` contains at least one of these three sites.

### 2.2 Exact anchor count

In one coordinate, the set of length-`n` cyclic intervals meeting a fixed site has `n` starts; meeting two adjacent sites has `n+1` starts; meeting three sites forming an L (`0`, `e_0`, `e_1`) or three adjacent collinear sites has `n+2` starts in each used coordinate and `n` in each unused coordinate. Thus for the three base points of a plaquette:

`N_3(n) = n^3 (n+2)`, so `N_3(n)/n^4 = 1+2/n`.

The disputed check counted the four **vertex corners** `0,e_0,e_1,e_0+e_1`, giving `N_4(n) = n^2 (n+1)^2`, ratio `(1+1/n)^2 = 1+2/n+1/n^2`. Exact brute-force enumeration over the 4D torus `L=2n+4`:

| `n` | 3-base count `n^3(n+2)` | 4-corner count `n^2(n+1)^2` | ratio 3-base | ratio 4-corner |
|---:|---:|---:|---:|---:|
| 2 | 32 | 36 | 2 | 9/4 |
| 3 | 135 | 144 | 5/3 | 16/9 |
| 4 | 384 | 400 | 3/2 | 25/16 |
| 5 | 875 | 900 | 7/5 | 36/25 |

The counts differ by `n^2` anchors and the ratios by `1/n^2`.

### 2.3 Counterexample and corrected theorem

Take `f(U)=Re Tr U_p` for a fixed unit plaquette `p`. It is real, gauge invariant and local; it has zero conditional mean in each plaquette link, so its ANOVA decomposition is the single component `B=p`; `Var_mu(f)=1` at product Haar. Its base points are the three sites above, so

`E_n(f)/Var_mu(f) = N_3(n)/n^4 = 1+2/n`.

At `n=2` this equals `2`, whereas the disputed Theorem 1 asserts `E_n(f) >= (1+1/n)^2 Var = 9/4 Var`. Contradiction. Hence that theorem and its all-tori `(H1)`/`BP`/`BP_loc` constants `(1+1/n)^2` are **killed**.

**Corrected theorem (`PROVED`, actual 4D SU(2) Wilson product Haar at `beta_W=0`).** For every `n>=2`, every even torus `L>=2n+4`, and every real gauge-invariant `f in L^2(mu)`, `E_n(f) >= (1+2/n) Var_mu(f)`, for both `BP(n,varpi)` and `BP_loc(n,varpi)`, and the constant is sharp, attained by `Re Tr U_p`. The proof is the ANOVA/cycle-support proof with the corrected anchor bound: every nonempty gauge-invariant ANOVA component `B` has a base-point graph of minimum degree `>=2`, so it contains a cycle; the base-point set of a cycle spans at least three connected sites (contractible cycles use at least two coordinate directions or three collinear sites; non-contractible cycles are larger), whose cube-anchor union has at least `n^3(n+2)` elements. Equality is achieved by the three link-base sites of a unit plaquette. Consequently all-tori `(H1)` holds at `beta_W=0` with sharp `varpi_0=1+2/n_0` and the fine-scale `BP_loc` margin is `1+2/n'`. The qualitative claims `(1+2/n)>1` and `varpi=1` non-sharp survive for every finite `n`.

Cross-check: the product-Haar D-block computation independently obtained exact gauge-invariant `T`-eigenvalue `N_hit/n'^4=1+2/n'` and logged the erratum `true hit count 32 != 36` at `M=4,n'=2`; its values at `(M,n')=(4,2),(8,2),(8,4),(16,8)` equal `1+2/n'`.

## 3. Headline kill K2: strong-coupling margin is stale

The strong-coupling consumer certificate at `beta_W=55615/100000` reports the corrected fixed-coupling `(M°)` sum

`total = 0.014991710658 < 3/200 = 0.015`, margin `8.289342e-6`.

The exact `Fraction` replay shows this row omits the non-mod-2 `n=11` term

`R_n11 = 4 x^12 * 4800 + 4 x^16 * 39,321,600 = 7.281583584e-6`.

Including it gives:
- with deduplicated `N_p(12,16)=(80,2728)` and no caps16/18: `total=0.014998990690`, margin `1.009310013e-6>0`;
- combining the certificate's full total (which includes caps12/16/18) with `R_n11`: `0.014991710658 + 7.281583584e-6 = 0.014998992241584`, margin **`m = 3/200 - total = 1.007758416e-6 > 0`**. The difference `1.551597e-9` is exactly the caps16/18 contribution already in the certificate.

Thus the certificate still passes, but:
- the reported margin is too large by factor `8.289342e-6 / 1.007758416e-6 = 8.225`;
- the **sharp kill radius** is `1.007758416e-6` (`1.009310013e-6` if caps16/18 are omitted): any further positive omitted shell above this kills the `beta_W=0.55615` witness;
- the F=18 two-doubled shell at `beta=0.556` is bounded by `3.056e-11`, leaving `~1.00773e-6`;
- three new positive shell terms (`R_caps16^(2)`, `R_caps18^(3a,b)`) are not yet Bessel-bounded; the witness is retained only as conditional on their total being `<1.007758416e-6`.

**Verdict:** kill the stale margin `8.289342e-6` in consumer summaries; retain the conditional `(M°)` box with corrected total/margin and this kill-radius warning. No actual-Wilson claim is affected.

## 4. Theorem K4: exact polylog factor in the moving-CFN averaged bound

Let `P_M(t)=sum_{k=0}^M (M!/k!) t^k`. Then `P_M'(t)-P_M(t) = -t^M`, hence

`d/du [P_M(1+log u)/u] = -u^{-2}(1+log u)^M` and `integral_U^infty v^{-2}(1+log v)^M dv = P_M(1+log U)/U`.

Under `|theta_j| <= C_theta u_j^{-1}(1+log u_j)^M`, `u_{j+1}<=u_j-A_L/2`, and `u_j>=U_*`, summation by parts gives `|S_N|<=C_avg^corr/U_*` with

`C_avg^corr = 3 C_a + C_theta (2/A_L + 1/U_*) P_M(1+log U_*)`.

For `M=0`, `P_0=1` and `C_avg=3C_a+2C_theta/A_L` is recovered (the actual moving-CFN construction has Lipschitz log-free `theta`, so uses of the old constant there survive). For `M>=1` the old constant is false. Numerically:

| `M` | `U_*` at T1 threshold | `t=1+log U_*` | `log10 P_M(t)` | omitted factor |
|---:|---:|---:|---:|---:|
| 20 | `10^{16.123753}` | 38.1263 | 31.9259 | `>10^{31}` |
| 32 | `10^{29.793447}` | 69.6019 | 59.2224 | `P_32/2=8.344e58` |

The moving-CFN audit's reconciliation is confirmed: the old constant is valid only for the sharper `M=0` Lipschitz error; the general-`theta` consumer table must use `C_avg^corr`. The model-class counterexample (`M=2`, `U_*=100`, `S=0.366809` vs claimed bound `0.02`) is an admissible instance of the general hypothesis and stands.

## 5. Currency and constant adjudications

- **`M=20` vs `M=32`.** Row-sum `a=3` gives `M=4a+8=20`; `M=32` is the non-row-sum/no-`N_b` fallback only. The consumer contract used `M=32` (`U_*=10^{29.793447}`), while the row-sum certificate uses `M=20` (`U_*=10^{16.123753}`), a `13.669694`-decade difference. Do not mix `C_r`, `U_*`, and thresholds across the two currencies.
- **`kappa_V`.** The old `min(kappa_0/2,3delta_0/16)` is valid but strictly dominated (`<=3/4`) by the supremum `min(kappa_0,delta_0/4)` (kernel rate `delta_0`, `ell^8` absorption). Quote `eta<...` or `(1-eps)min(...)`; endpoint is not attained.
- **Estimator.** Printed `hat B_N=A_L(Sum c/u)/(Sum 1/u)` has limit `A_L B_eff`; corrected `hat B_N=(Sum c/u)/(Sum 1/u)`. Exact counterexample `A_L=B_eff=1/2`, `c==B_eff`.
- **Razor-thin dilation-defect constants.** `15 log(1028/1027)-2/137 = 1.1523e-9 >0`; `2/137-15 log(1029/1028)=1.419286e-5>0`; `q=1/(e^{2/2055}-1)=1027.0000811 in (1027,1028)`; `eps_c=1.490298020e-8`, slack `4.4687e-8`, budget `1/16781312`; `C_D^*=11.3249` at `y*=0.300818`. All survive exact high-precision check; any rounding of `q` to 1027 would flip the phase boundary.
- **E-contract constants.** `delta=1.220777633837710765e-4`; `a_*=9.010852311502157306`; `Phi_*(1/8192)=2.7942523523224948e-5<2/137`; `x_*=2.7115718183142349e-3`; `8(32/63)^{19/2}/(2/137)=0.878962`; `delta_10^max=9.892662648e-4=8.10407c` (so `delta_10^max<c` is false; `delta_11^max=6.686121e-5<c`), while the interval `[delta_10^max,x_*]` is consistent.
- **Coherence testbed.** 4-star `n=4: R_coh=1044495/16399`, `R_w=1044495/1572608`; `V2` at `n=4: 25/28,5/896`, `n=20: 761/780,761/61824`; star8 `R_w=2/3,6/7,1,10/9`; dense Gaussian `720/47`; `16R_w<=T_full` (quadratic discriminant `-1184`). Old weighted formulas, `K_W=1`, Lemma L and A-seam orthogonality are killed; `K_W>=2` retained (testbed only).

## 6. Quantifier/uniformity/scope rules

Key kills: pointwise-to-uniform scalar reduction (uniform `forall u>=U_*` is load-bearing); fixed-beta-to-principal-tuning gap; finite-box-to-volume-uniform gap (the uniform rescaled-gap lemma remains a named independent lemma); vacuous fixed-box obstruction at `beta=264` (`T_max<3`, domain empty; AF window only `beta>~6.8e6`); `{BAL,R47}` frontier must expand to printed readings; one-sided E cutoff; endpoint-vs-supremum rates; and the blanket rule that all toy/model/testbed rows never promote to actual-Wilson positive-coupling claims.

## 7. Reproduction

`python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, no file reads, no network). Sections A-G cover anchor counts and counterexample; strong-coupling margin; `P_M` identity and factors; razor-thin and E-contract constants; coherence rational identities; estimator/`kappa_V`; currency and scalar-reduction quantifier. Final line: `SUMMARY PASS=76 FAIL=0 TOTAL=76`.

## 8. Credits and scope statement

Internal inputs are the prior-wave live ledger, campaign ledgers/dossiers and line-locked reports cited in `REGISTER.md`, read as data with credit. External inputs are cited-only as recorded there; no external material is copied and no external source is used as an input to a 4D Wilson positive-coupling claim. All actual-Wilson targets beyond `beta_W=0` product Haar remain `OPEN`; the corrected zero-coupling `BP`/`BP_loc` theorem is an actual 4D SU(2) Wilson statement only at `beta_W=0`. No Clay, mass-gap, existence, or continuum claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
