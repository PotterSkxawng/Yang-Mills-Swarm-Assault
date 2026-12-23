# report - B3 Breach-Constructive/Adversarial: Opening 29 (`c2^inf = B_L`, history, tail attractor)

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Opening 29:** `c2^inf = B_L`, history independence, exact cascade, non-Wilson tails, finite-jet obstruction, neutral modes, tuning sign.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict

1. **No actual 4D SU(2) Wilson claim is closed or refuted.** `c2^inf = B_L`, history independence, `B_eff <= B_L`, `(O4c)`, `(A1-C)`, tail contraction, Smith `E`, v4 `(P)`, and the mass gap remain **`OPEN`** for actual 4D Wilson. No a breakthrough claim is made. All new failures below are **model-class counterexamples / obstructions**, not counterexamples to actual 4D SU(2) Wilson RG.
2. **New exact breach results (all checked in `w37_258_checks.py`, PASS=106 FAIL=0):**
   - **Quadratic neutral-mode visibility (`PROVED` finite algebra + `PROVED-CONDITIONAL` general theorem; `COUNTEREXAMPLE` in the linear determinant-cascade class):** because `c2^loc(V)=c2^0+L(V)+Q(V)` is **quadratic** in the inherited tail, neutral eigenvalues on the unit circle are visible through `Q` even when `L` is blind. For `M0=-1`, `R_G=1`, `Q(V)=V^2` with `V0=0`, `V_j` alternates `0,1`, so `c2` alternates `0,1` (weighted harmonic coefficient `1/2`), not `c2^loc(V_inf)`. For a 90-degree rational rotation block, `V_j` is period 4 and the exact cycle average of `||V||^2` is `||V_p||^2 + ||V0-V_p||^2` (`=1` at `V0=0`) whereas `c2^loc(V_p)=1/2`; different initial tails (histories) give different `B_*`, e.g. `5` at `V0=(2,-1)`. Mixed `L(V)+Q(V)=-V+V^2` on `lambda=-1` is **exactly centered at history `v0=0`** (`c2-B_L=0` both phases) but gives persistent `+3/4` at `v0=-1/2` (log failure) and `-1/4` at `v0=1/2` (harmless deficit); `L` alone has `v0`-independent average `1/2`, so the entire tuning-sign dependence is quadratic. Exact rational orbit/cycle averages and backward-shooting slopes confirm all cases.
   - **`+1` neutral growth fails much harder than logarithmically (`PROVED` algebra + `NUMERICAL`):** if `P_1 R_G != 0`, `V_j` grows linearly and the exact-shooting excess grows super-logarithmically (`S/H_N` increases ~linearly in `N`; 100→800 factor `3.5`), so no `B_eff` exists and upper tuning fails irrespective of sign.
   - **All-orders `C^infinity` flat finite-jet obstruction (`PROVED` function property + `NUMERICAL` fixed point):** the maps `v' = (1/2)v + 1/5` and `v' = (1/2)v + 1/5 + eps*exp(-1/sqrt(v))` (v>0, 0 at 0) agree at `v=0` to **all** Taylor orders, yet their attracting fixed points differ by `0.04464` at `eps=0.1`, shifting `B_eff = B0 + ell v_*` by an `O(1)` amount and flipping the tuning verdict. All-orders jet equality is impossible for two distinct real-analytic maps (identity theorem), so **real-analyticity in the tail is load-bearing**; finite-`M` analytic `T_theta` jets are rechecked exactly (`1/1250 ... 1/2441406250000000000` for `M=1,2,5,10`).
   - **Exact composable semigroup toy: additivity/exact cascade does not fix `c_*` (`PROVED` formal series to `x^7`, exact rational):** the time-`t` flow in `x=1/u` of `v(x)=a x^2+b x^3` satisfies the exact semigroup `phi_s ∘ phi_t = phi_{s+t}` and has `A_t=a t`, `B_u(t)=b t`; setting `t=log L` gives exact multiplicative composability and `B_u(L)=b log L` with **arbitrary** free `b`. Thus exact block composition, unique cascade and additivity force only `c_* log L` with free slope `c_*`, not `c_*=17/(3 pi^4)`, not equality with `B_L`, and not either tuning sign. Separately, under the admissible log scheme `v=u+a log u`, `c_* -> c_* + a c_G` (so `c_*` individually is scheme-dependent), while `B_eff - B_L` is invariant because the target transports by the same `a A_L`.
   - **Stationary non-Wilson tail scaling law (`PROVED` in stationary local/torus class):** for any tail `O=f(S_W)` with `f(0)=0` and `f` C^1 near 0, at the stationary trivial connection `a^O(0)=0`, `partial_A a^O(0)=f'(0) partial_A S_{W,1}(0)`, hence
     `Q(f(S_W)) = f'(0)^2 Q(S_W)`, `Q(S_W^2)=Q(S_W^3)=...=0`, `Q(S_W + c S_W^2)=Q(S_W)`.
     Exact rational consequences from audited local values: `Q(S_W+S_W^2)=1/8`, `L(S_W+S_W^2)=L(S_W)+L(S_W^2)=73/384`, `Q(S_W^2+S_W^3)=0`. Linear feedback `L` can persist with `f'(0)=0` (e.g. `L(S_W^2)=5/8 != 0`), while quadratic feedback scales by the square of the Wilson-linear component. This generalizes the `Q(S_W^2)=0` identity and explains why no non-Wilson functional form forces vanishing of `L` or a fixed feedback sign.
   - **Nonlinear feedback cohomology (`PROVED` algebra + `NUMERICAL`):** the contraction cohomology `a(delta) = -sum_{n>=0} (C(F^n(R_*+delta))-B_eff)` solves `a(F(delta))-a(delta)=C(R_*+delta)-B_eff` for **any** Lipschitz feedback `C` on the invariant ball (not only linear `ell(R-R_*)` as in report Corollary 1). Initial-tail dependence of the shooting excess is `O_h(1/N)`; nonlinear model differences halve with `N` (ratios `1.62,1.77,1.87,1.93`) and `diff*N -> 0.164` bounded.
3. **Tuning sign remains an independent dynamical constant.** Under the conditional `(LIN)`/attractor chain, `(H1) <=> B_eff <= B_L` and two-sided pinning `<=> B_eff = B_L`; the exact/analytic/local models realize all three signs plus history-dependent signs. None of gauge invariance, Wick structure, contraction, finite jets, exact additivity or scheme covariance forces `B_eff <= B_L` or `= B_L` for actual Wilson.
4. **External survey integration (report verified):** no external input closes or bounds `c2^inf=B_L`, history independence, `(O4c)`, `(H1)/(H2)`, or `E`. Goldstein-Guevara (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) is a 3D abelian-Higgs/scalar-QED3 theorem and Lean formalization (block averages, OS→gap, non-free 4-point), **not** a 4D Wilson theorem; only methodology/Lean-infrastructure comparison applies after scope check. The opposite-sign/observatory results here do not rely on any unverified external 4D claim. All survey externals remain `CLAIMED` context; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only, no licence), Shoal issues #8/#11, rStation, arhancanli, Francescato, etc. are not proof inputs for Opening 29 and are credited as in report.

---

## 1. Context inherited (read-only audit)

Opening 29 is the tail/renormalization side of the existence/L10 complex (`NEXTGEN_OPENINGS_V2.md` O23; `C2_RG`, `C2_UNIFORM`, `C2_ATTRACTOR`, `C2_TAIL`, `WILSON_C2`, `SHOOTING_ERROR`, earlier working reports/report, report..226, report). Key inherited facts used as `QUOTE`/background:

- Exact quadratic tail law `c2^loc(V)=c2^0+L(V)+Q(V)` (`PROVED` algebra; earlier working reports; `L` linear, `Q` quadratic in the old-tail Taylor coefficients).
- Exact single-plaquette local values (`m^2=1`, finite 4-link model, not 4D): `c2^pure=1507/6144`, `L(S_W)=-167/384`, `Q(S_W)=1/8`, `L(S_W^2)=5/8`, `Q(S_W^2)=0`.
- Under `(LIN)`: `V_{j+1}=M0 V_j + R_G^{(j)} + E_j`, `||M0^a||<=C L^{-alpha a}`, `||E_j||<=C g_j^2(1+||V_j||)`, `V_inf=(I-M0)^{-1}R_G`, `c2^inf=c2^loc(V_inf)`. Under this **conditional** chain, `V_j -> V_inf`, `c2^{(N)}(j)-c2^inf = O(L^{-alpha j}+log^M u_j/u_j)` uniformly, and `e_N-c_G gamma2 log N = [(c2^inf-B_L)/A_L]log N+O_h(1)`. The literal actual-Wilson proof of `(LIN)` (including `R_F1`) and evaluation of `R_G,M0` remain `OPEN`/`PROOF SKETCH WITH GAPS` (report, report).
- Scheme covariance: tangent-to-identity Laurent `u->u+c0+c1/u+...` preserves `A,B`; log `u->u+a log u` sends `B->B+aA` and `B_L->B_L+aA_L`; tail-dependent `u->u+s(R)/u` shifts by coboundary vanishing at fixed points. Hence `B_eff-B_L` scheme-invariant.
- earlier working reports/report isolate the single uncomputed constant `B_eff=c2^0+L(R_*^G)+Q(R_*^G)` and prove finite-jet/neutral-mode obstructions in model classes. The present note sharpens the **neutral-mode** classification (quadratic observability, all-orders flatness, exact semigroup additivity, stationary `Q(f(S_W))` scaling) and supplies reproducible exact checks.

---

## 2. Quadratic neutral-mode obstruction (the main new breach)

### 2.1 General classification (`PROVED` finite-dimensional theorem; conditional application)

Let the linearized cascade be `V_{j+1}=M0 V_j + R_G` in a finite-dimensional real space, with `c2(j)=c2^loc(V_j)=c2^0+L(V_j)+Q(V_j)` (`L` linear, `Q` a symmetric quadratic form from the 23-pairing Wick formula). Assume `M0` is bounded on the admitted tail ball; on the unit-circle spectrum this forces diagonalizability (a Jordan block grows linearly and exits the ball). Decompose the spectrum into `lambda=1`, unit-circle `lambda != 1`, and `|lambda|<1`.

1. **Eigenvalue `1` reached by `R_G`:** `P_1 V_j = P_1 V_0 + j P_1 R_G` grows linearly. Then `Q(V_j)` grows quadratically (generic) and the exact-shooting excess `S_N=sum_{j<N}(c2(j)-B_L)/u_j` grows faster than `log N` (in a concrete linear-growth model `S_N/H_N` grows ~linearly in `N`; checked). No finite `B_eff` exists unless `Q` and `L` both annihilate the growing line. `V_∞=(I-M0)^{-1}R_G` diverges (`NUMERICAL`/`PROVED` finite model).
2. **Unit-circle `P_u` with `lambda != 1`:** `(I-M0)` is invertible on `P_u`, so the forced orbit has a **constant particular vector** `V_p=(I-M0)^{-1}P_u R_G` and `V_j = V_p + M0^j(V0-P_u? - V_p)+o(1)` (for `V0` having a component in the neutral plane). Pointwise `c2(j)` generally has **no limit**; the weighted harmonic sum still has a finite limit given by the **cycle average**
   `B_*(V0) = avg_{j mod q} c2^loc(V_p + M0^j(V0^u - V_p))` (for periodic unit-circle modes), with `V0^u=P_u V0` and `V_p=(I-M0)^{-1}P_u R_G`.
   - The linear term averages to `L(V_p)` plus the average of `L(M0^j w)`; for `lambda != 1` the latter is zero if `M0` is orthogonal on the neutral plane, but `L(V_p)` is generally nonzero because `V_p=(I-M0)^{-1}R_G` is a real forced shift. For the 90° rotation example `L(x)=x` gives average `1/2` for every initial `V0`.
   - The **quadratic term** has a strictly positive/observable contribution from the oscillating radius: for orthogonal `M0` and `Q=||.||^2`, `avg ||V_p+M0^j w||^2 = ||V_p||^2+||w||^2`, strictly larger than `c2^loc(V_p)` unless `w=0`. **This contribution depends quadratically on the initial tail `V0`** and is invisible to linear observability `L`.
3. **No unit-circle component** (`rho(M0)<1` on the forced/initial component): `V_j->V_inf`, `B_* = c2^loc(V_inf)` unique and history-independent (the report contracting case; exact `M0=diag(1/2,1/3)` check).
4. **Exact generalized criterion:** histories are harmless iff the cycle-average `B_*(V0)` (including `Q` on all products of neutral eigenvalues) equals `B_L` and is independent of admitted `V0`; linear unobservability `L(P_u .)=0` is **not** sufficient. In particular `|lambda|=1`, `lambda=-1` with `Q != 0` gives a period-2 constant quadratic shift even when `L` averages to a `V0`-independent constant; `lambda^2=1` makes the quadratic product `lambda*lambda` equal 1, and conjugate pairs `e^{±i phi}` have product 1.

### 2.2 Exact rational examples (`PROVED` finite arithmetic; script §2)

| model | `M0`, `R_G` | observable `c2-B_L` | exact orbit / average | comparison |
|---|---|---|---|---|
| 1D `lambda=-1` | `M0=-1, R_G=1` | `V^2` (linear blind) | `V_j: 0,1,0,1`; avg `Q=1/2` | `c2^loc=0` at `V=0`; periodic not convergent |
| 1D mixed | `M0=-1, R_G=1` | `-V+V^2` | `v0=0`: states `0,1`, c2 avg `0` | centered at `v0=0` |
| same | same | same | `v0=-1/2`: states `-1/2,3/2`, c2 avg `+3/4` | log failure, history flipped |
| same | same | same | `v0=1/2`: states `1/2,1/2`, c2 avg `-1/4` | harmless deficit |
| 90° rotation | `M=[[0,-1],[1,0]], R=(1,0)` | `||V||^2` | `V_j` period 4; avg `1` at `V0=0` | `c2^loc(V_p)=1/2`; mismatch `1/2` |
| same | same | same | avg `=1/2+||V0-Vp||^2`: `1,1,1/2,5` for `V0=(0,0),(1,0),Vp,(2,-1)` | history-dependent |
| same | same | `L(V)=x` | avg `1/2` for all `V0` | linear average = `L(V_p)` |
| 3-cycle | `M=[[0,-1],[1,-1]], R=(1,0)` | `||V||^2` | `Vp=(2/3,1/3)`; `Q(Vp)=5/9`; orbit avgs `1` (`V0=0`) and `28/27` (`V0=(1/2,-1/3)`) | history-dependent; mismatches `4/9` and `13/27` |
| `+1` growth | `M=1, R=r` | `j r` | `S/H_N` grows ~`N` (100→800 factor 3.5 for `r=0.1`) | super-log failure |

Backward shooting (`u_{j+1}=u_j-A_L-c2(j)/u_j`, `h=100`, `L=3`) reproduces the exact predicted weighted excesses:
- `90°` quadratic sequence `0,1,2,1` (avg `1`): `S_N/H_N = 0.997...` at `N=16000` (→1);
- linear sequence `0,1,1,0` (avg `1/2`): `S_N/H_N = 0.499...`;
- `lambda=-1` mixed `v0=-1/2`: `S/H=0.7467` (→0.75, O(1/H) correction from shooting); `v0=1/2`: `-0.2489` (→-0.25); `v0=0`: exactly `0`;
- history difference `Sn-S0 = 0.75 H_N` to `0.4%` at `N=2000,8000`;
- `+1` growth: exact identity `u_0-h-A N=S_total` checked, super-log growth.

These are `NUMERICAL` finite-model checks of exact algebra, not 4D Wilson evidence.

---

## 3. All-orders `C^infinity` flat finite-jet obstruction

**Proposition (`PROVED` in `C^infinity` RG class; `COUNTEREXAMPLE`, not actual Wilson).** Let `phi(v)=exp(-1/sqrt(v))` for `v>0`, `phi(0)=0`, which is `C^infinity` on `[0,∞)` with every derivative at `0` equal to `0` (`phi(v)=o(v^k)` for every `k`). For `lambda=1/2`, `mu=1/5`, the maps `F_eps(v)=lambda v+mu+eps phi(v)` have:
- identical Taylor series at `v=0` (namely `mu+lambda v`) for every `eps`;
- attracting fixed point `v_*(eps)` with `v_*(0)=0.4`, `v_*(0.1)=0.444640817752`, shift `+0.044640817752 > 0`;
- with `c2=B0+ell v`, choosing `B0` so `eps=0` is tuned (`B_eff=B_L`) gives `eps=0.1` a persistent `O(1)` positive shift `delta=0.04464`, hence `e_N-c_G gamma2 log N ~ (delta/A_L)log N -> infinity`; choosing another `B0` realizes any sign/margin.

Thus **even the complete `C^infinity` jet at the pure-Wilson point does not determine `B_eff`** in a `C^infinity` tail class. In contrast, two real-analytic maps agreeing to all orders at a point agree in a neighbourhood (identity theorem), so analyticity is the exact extra property that converts finite-jet data into local determinism; whether the actual Wilson tail map is analytic on a uniform invariant ball remains part of open `(report)-(report)` (and `(LIN)`/Smith holomorphy inputs are conditional readings). Finite-`M` analytic `T_theta` derivatives rechecked: `1/1250, 1/62500, 1/7812500000, 1/2441406250000000000` for `M=1,2,5,10`.

---

## 4. Exact composable semigroup vs `c2^inf = B_L`

**Proposition (`PROVED` formal power series to `x^7`, exact rational; `COUNTEREXAMPLE` to any claim that exact additivity/cascade fixes the slope).** In `x=1/u`, let `phi_t` be the time-`t` flow of `v(x)=a x^2+b x^3`. Then `phi_s ∘ phi_t=phi_{s+t}` exactly (autonomy; verified coefficientwise mod `x^7` for rational `s=1/2,t=1/3`). Writing `u'=1/phi_t(1/u)`:
```
u' = u - A_t - B_u(t)/u + O(u^{-2}),   A_t = a t,   B_u(t) = b t.
```
For block sizes `L=e^t` with `t=log L`, this is an exact multiplicative semigroup `T_{L2} ∘ T_{L1}=T_{L1L2}` with additive `A_L=a log L` and `B_u(L)=b log L`, where `a,b` are arbitrary free parameters. Hence:
- additivity + exact composability force only the `log L` shape `B(L)=c_* log L`, with **free** `c_*=b`;
- choosing `b=c_*+delta` for any real `delta` gives `B_eff-B_L=delta log L` with `delta>0` (failure), `=0` (tuned), `<0` (harmless), all inside an exact semigroup;
- matching `c_*=17/(3 pi^4)` requires the actual continuum two-loop matching normalization, not structural RG axioms. Under the admissible log scheme `v=u+a log u`, `c_* -> c_*+a c_G` (`c_G=11/(3 pi^2)`), while `B_eff-B_L` is unchanged because `B_L->B_L+a A_L`; individual `c_*` is scheme-dependent (`c_*(a=0.05)=0.076749...` vs `0.058173...`, invariant difference).

Exact rational check values: `a=1/2,b=3/5`: `A_t=t/2`, `B_u=3t/5` at `t=1,1/2,3,7/3`; semigroup coefficients to `x^7`: `[1, 5/12, 97/144, 1025/1728, 16201/20736, 212075/248832]`.

---

## 5. Non-Wilson stationary tails: `Q(f(S_W))=f'(0)^2 Q(S_W)`

At the stationary trivial connection for pure Wilson, `S_W(A,0)=O(A^2)` (first background variation zero) and the linear-fluctuation coefficient satisfies `S_{W,1}(0)=0` (no linear `B` term at identity). For `O=f(S_W)` with `f(0)=0` and `f` C^1 near 0, its linear-`B` coefficient is `a^O(A)=f'(S_W(A)) S_{W,1}(A)` (suppressing tensor indices). Thus `a^O(0)=0`, and
`partial_A a^O(0) = f'(0) partial_A S_{W,1}(0)`.
Since `Q(O)=D_2[ 1/2 a^O_i a^O_j C_{A,ij}]` and `a^O(0)=0`, only the product of first derivatives `(partial A a^O)^2 C_0` contributes, giving
`Q(f(S_W)) = f'(0)^2 Q(S_W)`.
Consequences (exact rational, local stationary model):
- `f(s)=s^2` or `s^k` (`k>=2`): `f'(0)=0` => `Q=0`, matching `Q(S_W^2)=0`; `L(S_W^2)=5/8 != 0` shows **linear** feedback survives even with zero quadratic feedback.
- `f(s)=s+c s^2`: `f'(0)=1` => `Q=1/8` independent of `c`; `L` is linear: `L(S_W+S_W^2)=L(S_W)+L(S_W^2)=73/384`.
- `f(s)=s^2+s^3`: `f'(0)=0` => `Q=0`.
This is a structural explanation of the `Q` column pattern in earlier working reports and proves no non-Wilson polynomial functional of `S_W` forces a sign or vanishing of both `L` and `Q`; positive linear feedback is realized by `S_W^2` (`L=5/8>0`), and adding higher `S_W^k` changes `Q` only in proportion to the square of the linear-Wilson mixture coefficient.

---

## 6. Nonlinear feedback cohomology and initial-tail boundary

For a contraction `F` with fixed point `R_*` and any Lipschitz feedback `g(R)=C(R)-B_eff` on an invariant ball, define `a(delta) = -sum_{n>=0} g(F^n(R_*+delta))` (converges geometrically, `|a(delta)| <= Lip(g)||delta||/(1-rho)`). Then exactly
`a(F(delta))-a(delta) = g(R_*+delta)`.
Along a perturbed orbit `delta_{j+1}=F(delta_j)+O(u_j^{-1}log^M u_j)`, the weighted sum `sum_j g(R_*+delta_j)/u_j` telescopes to a boundary term `a(delta_{N-1})/u_{N-1}-a(delta_0)/u_0` plus `sum_j a(delta_j)(1/u_{j-1}-1/u_j)` plus summable forcing; since `u_0 ~ A_L N`, the initial-tail effect is `O_h(1/N)` and the interior sum is `O_h(1)` **uniformly in the ball**. This extends report Corollary 1 from linear `ell(R-R_*)` to arbitrary Lipschitz feedback (in particular full quadratic `Q` on a contracted tail).

Numerical nonlinear model (`rho=1/2, kappa=0.2, R_*=0.02, ell1=0.7, q2=0.3`, two initial tails `+0.02` vs `-0.03`): shooting weighted-sum differences `2.647e-4,1.633e-4,9.246e-5,4.951e-5,2.567e-5` at `N=400,800,1600,3200,6400`; ratios `1.62,1.77,1.87,1.93 -> 2`; `diff*N -> 0.164` bounded. Cohomology identity `a(F(delta))-a(delta)=g` verified to `<1e-12` at `delta=0.01,-0.02,0.05`. This is a finite toy check, not 4D Wilson.

---

## 7. Verdict ledger and open residuals

| Statement | Status | Witness / reason |
|---|---|---|
| Exact rational local values `1507/6144,-167/384,1/8,5/8,0`, constants `c_G,c_*,B_L/A_L` | `PROVED`/`NUMERICAL` finite local model | §1, §5; script §1,§5 |
| Quadratic-tail neutral-mode classification (`lambda=1` growth, unit-circle rotation cycle average, quadratic observability, history dependence) | `PROVED` finite-dimensional + `COUNTEREXAMPLE` to linear-only criterion | §2; script §2-3 |
| Exact cycle averages: `lambda=-1`, 90° rotation `1 vs 1/2`, 3-cycle `1 vs 28/27 vs 5/9`, mixed sign flip | `PROVED` exact rational | §2.2; script §2-3 |
| Backward-shooting slopes/log slopes for periodic/neutral models | `NUMERICAL` finite toy | §2.2; script §3 |
| All-orders `C^infinity` flat jet obstruction | `COUNTEREXAMPLE` in C∞ RG class (not actual Wilson) | §3; script §4 |
| Exact composable semigroup with arbitrary `c_*`; `c_*` scheme-dependent, `B_eff-B_L` invariant | `PROVED` formal series + `COUNTEREXAMPLE` to structural `c_*` determination | §4; script §1,§7 |
| Stationary scaling `Q(f(S_W))=f'(0)^2 Q(S_W)`; `Q(S_W+S_W^2)=1/8`, `L=73/384` | `PROVED` stationary local/torus class | §5; script §5 |
| Nonlinear Lipschitz cohomology; initial-tail boundary `O_h(1/N)` | `PROVED` algebra + `NUMERICAL` | §6; script §6 |
| Actual 4D Wilson `(LIN)`/`F1` reading, `R_G,M0` evaluation, tail contraction, `(O4c)`, `(A1-C)` | `OPEN`/`PROOF SKETCH WITH GAPS` (inherited, not changed) | report/225/226; no unconditional proof |
| `c2^inf=B_L` (or `<=B_L`) for actual 4D SU(2) Wilson | `OPEN`/`CONJECTURE` | §0-§6; no actual-Wilson evaluation or counterexample |
| History independence / pointwise `(E1)` / weighted average for actual Wilson | `OPEN`; only model counterexamples / conditional theorem | §2, §6; earlier working reports |
| `(H1)`, Smith `E`, v4 `(P)/(E_D)`, `(CB0)/(CB1)`, mass gap | `OPEN`, untouched | inherited |

**Blockers / OPEN for next wave:** (i) actual analytic tail Banach chart/invariant ball and contraction `rho<1` (an earlier working report), (ii) evaluation or bounds on `R_G,M0` and `B_eff=c2^0+L(R_*^G)+Q(R_*^G)`, (iii) proof of `(LIN)` and complex-B `(A1-C)` readings, (iv) sign/value `B_eff<=B_L`, (v) v4 `(P)`/terminal landing independent of Opening 29. No a candidate result/existence/mass-gap conclusion is advanced.

---

## 8. Files / reproducibility

All writes in `[redacted]/yang-mills/the working archive`; no shared file or `the public repository` edited. Pure Python 3 stdlib:
```sh
cd [redacted]/yang-mills/the working archive
python3 w37_258_checks.py
```
Outputs `w37_258_checks_output.txt` with **`SUMMARY PASS=106 FAIL=0`** (~0.8 s). Covers:
1. exact `c_G,c_*,gamma2,B_L/A_L` identities, Laurent composition `A,B` additivity, log-shift scheme dependence;
2. exact rational neutral-mode orbits/cycle averages (`lambda=-1`, 90° rotation, 3-cycle, mixed sign flips);
3. backward-shooting checks at `N<=16000` for periodic/rotation/neutral models;
4. `C^infinity` flat all-jet obstruction and analytic finite-`M` exact derivatives;
5. stationary tail scaling rational consequences;
6. nonlinear cohomology identity and `O(1/N)` initial-tail convergence;
7. exact `x^7` semigroup composition and arbitrary-slope checks.

**Limits.** Every model here is finite-dimensional/finite-lattice or formal algebra and explicitly **not** 4D SU(2) Wilson Yang-Mills. No unconditional `(O4c)`, `(A1-C)`, `c2^inf=B_L`, history-independence, `(H1)`, Smith `E`, or mass-gap claim is made. External work is credited/used only as audited context from report, not as proof input for Opening 29.

---

## 9. Public submission

Pending: submitted through `the release process/submit_public.py --wave report --slot report --theme existence` after report completion; update with submission ID/status.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
