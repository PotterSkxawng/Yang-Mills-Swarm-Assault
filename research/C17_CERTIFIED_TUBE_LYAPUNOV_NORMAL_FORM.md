# E2 Computation/Certification 2, Campaign C17: exact certified tube pinch, Lyapunov PSD certificate, and CFN scheme-shift algebra

**Role:** Campaign C17, role E2 Computation/Certification 2 · **Date:** 2026-12-23
**Labels (strict, stated once):** `PROVED` = exact finite algebra/arithmetic in the displayed model/class; `EXACT-CERTIFIED` = rigorous rational-interval enclosure or exact rational certificate verified by `certify.py`; `PROVED-CONDITIONAL` = from explicitly named hypotheses; `NUMERICAL` = display only; `COUNTEREXAMPLE` = explicit model-class construction, never an actual 4D Wilson counterexample unless said; `OPEN` = unresolved for actual 4D SU(2) Wilson; `ADJUDICATION`/`ERRATUM` = correction to inherited wording.
**Actual 4D SU(2) Wilson status:** unchanged, **`OPEN`**. Nothing here proves literal L10, `(E1)`, `(L10-NF)`, `(SI+)`/`(SI++)`, `B_eff≤B_L`/`=B_L`, `(O4c)/(LOC2*)`, a mass gap, or any Clay-problem statement. All new results are exact model-class/finite-algebra certificates.

---

## 0. Bottom line

1. **Certified tube-feasibility criterion (`PROVED`/`EXACT-CERTIFIED`, model class).** For the CFN tube inequalities `(NF3)-(NF4)` with nonnegative norm coefficients `L1=‖ℓ‖`, `L2=‖Q‖`, the unique optimal radius is `r=R1(U):=Cψ/((1−ρ)U)`, and a tube exists at scale `U` iff
   ```
   g(U) := (|B_eff| + L1 R1(U) + L2 R1(U)^2)/U + C_r U^{-2}(1+ln U)^M  ≤  A_L/2.
   ```
   For the normalized a prior report pinch instance (`L=3`, `M=32`, `Cψ=1`, `ρ=1/2`, `C_r=1`, `|B_eff|=0`, `L1=1`, `L2=0`) `certify.py` proves by exact interval arithmetic and monotonicity that
   ```
   U_crit ∈ [687178993705939978391004378911, 687178993705939978391004378912],
   log10 U_crit ∈ [29.8370698751290171126387557632513057261466,
                   29.8370698751290171126387557632519377223017],
   r* = R1(U_crit) ≈ 2.91045×10^{-30}.
   ```
   Every `(r,U)` with `U ≤ U_lo` violates `(NF3)+(NF4)`; `(r=R1(U),U=U_hi)` satisfies both with certified positive NF4 margin `≥8.107×10^{-32}`. A prior report's printed `log10 U_crit=29.837` is confirmed as a 3-decimal truncation; the exact certified value is `29.8370698751290171126387557632513…`. This replaces the previous float-bisection `NUMERICAL` pinch by an exact boundary-witness certificate.
2. **Certified exact-r boundary witness and full quadratic criterion (`PROVED`/`EXACT-CERTIFIED`, model class).** For a nontrivial `Q≠0` test instance (`L=3`, `M=2`, `Cψ=1`, `ρ=1/2`, `C_r=1`, `|B_eff|=1/10`, `L1=1`, `L2=1`): `U=7.8` is infeasible (`g=0.207437…>A_L/2=0.204073…`), `U=8` is feasible (`g=0.199733…<A_L/2`), and at fixed `U=8` the minimal radius `r=R1(8)=1/4` passes while `r=2/7>R1(8)` fails (`NF4=0.206589…>A_L/2`). This certifies that the tube radius window is bounded above and that testing at `r=R1(U)` is sharp, not a convenient sufficient choice.
3. **Exact rational Lyapunov PSD certificate for the nonnormal Jordan barrier (`PROVED`/`EXACT-CERTIFIED`, finite algebra).** For `J_6 = (1/2) I_6 + N_6` and `ρ=3/4`, `certify.py` constructs an exact rational symmetric matrix `P` (`lyapunov_certificate.txt`) with all leading principal minors `>0` and exact identity `J_6^T P J_6 = ρ^2(P−I)`. Hence `Q:=ρ^2 P−J_6^T P J_6 = ρ^2 I ≻0`, so `Lip_P(J_6)≤3/4`, while the Euclidean norm fails: `‖J_6 e_6‖^2/‖e_6‖^2 = 1/4+1=5/4>1`. Certified condition number: `κ(P)∈[534672.88,535753.03]`. Corruption tests: `λ=4/5>ρ` rejected by exact witness `e_1^T Q e_1=−279/2000<0`; `ρ=λ` has zero `e_1` witness (not PD); sign-flipped `P_11` and tampered `Q_11` rejected; `λ=ρ` with `N≠0` is impossible for any `P≻0` because `|det J|≤ρ^6` forces `Q=0`, making `J/ρ` P-orthogonal hence diagonalizable, contradicting `N≠0`. This supplies a machine-checkable certificate for the `(L2)` fixed-Banach-norm contraction clause and its norm-distortion cost, sharpening the qualitative spectral-radius caveat of prior reports.
4. **Scheme-shift scope correction for the second-order CFN coefficient (`PROVED`/`EXACT-CERTIFIED`; `ADJUDICATION a prior report`).** A prior report §4's exact scalar-model algebra is confirmed in its anchored coordinate (`v=u+a(δ)/u+b(δ)/u²`, `u` fixed): `E=v'−v+A+B/v` has `x^2` (`x=1/u`) coefficient `I₂=−74/175` for the rational parameter instance, and canonical `b=(−272/225,−8/135)` removes all `δ,δ²` terms. However, under an admissible constant scheme shift `u=y+c`, the exact transformation law is
   ```
   I₂(c) = I₂ + B c        (verified for c=0, −148/525, 148/525, 3/7: −74/175, −148/175, 0, 11/50).
   ```
   Thus `I₂` is invariant under anchored near-identity coordinates `u→u+O(1/u)`, but **not** under constant translations of the coupling. When `B≠0`, choosing `c=−I₂/B=148/525` and `b_new=(−472/1125,104/1575)` kills all `x^2` coefficients; the residual is nonzero at `x^3` (exact rationals `(−10853/91875, 1887961/1181250, −2465843/1653750)` for `δ^0,δ^1,δ^2`), confirmed by exact direct one-step evaluation: at `δ=1/2`, `y^2 E=2.2619×10^{-4}` (`y=10^3`) and `2.2815×10^{-7}` (`y=10^6`), while `y^3 E→0.228149…`. When `B=0`, constant shifts leave `I₂` invariant. This corrects the unqualified wording “exact second-order normal-form invariant” to “anchored invariant (fixed order-`u` origin)”; the scheme-invariant object already identified in the corpus is the iterative residue `B/A²`. Impact on C17: scheme matching must pin the order-`1/u` origin or use the translation-covariant pair `(A,B,I₂ mod B·R)`; no actual-Wilson coefficient is computed.
5. **Reproducibility:** `python3 -u certify.py > certify.log` gives `SUMMARY PASS=45 FAIL=0`, exit 0. All interval bounds are outward-rounded exact `Fraction`s; `math` is used only to choose series truncation lengths and for display, never to decide a certificate.

---

## 1. Exact interval engine and constants audited

`certify.py` implements `Iv(lo,hi)` over `Fraction` with outward-rounded arithmetic, `ln` via `ln x = e ln2 + 2 atanh((m−1)/(m+1))` (`x=2^e m`, `1≤m<2`) with explicit positive tail bound `2 t^{2N+3}/((2N+3)(1−t²))`, and `π` via Machin `16 atan(1/5)−4 atan(1/239)` with alternating-series remainder. Checks `const.1-4` certify:
```
π ∈ [3.141592653589793238462643, 3.141592653589793238462643]
A_L(3) = c_G ln 3 ∈ [0.408146557323525304129504, 0.408146557323525304129504]
B_L(3) = c_* ln 3 ∈ [0.063910560808054764470441, 0.063910560808054764470441]
B_L(13) = c_* ln 13 ∈ [0.149213105997896701100399..., 0.14921310599789670110...]
```
(to displayed output precision; endpoints stored exactly in `certify.log`). `A_L(3)/2 = 0.204073278661762652064752021324...`. All inherited constants check out at the displayed precision; no erratum to `A_L`, `B_L`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`.

---

## 2. Certified tube feasibility and pinch boundary

### 2.1 General criterion (`PROVED`, algebra)

Let `E` be a Banach space, `δ∈B_r`, `(NF3)` `ρr+Cψ/U≤r` with `ρ∈[0,1)`, `(NF4)` `(|B_eff|+L1 r+L2 r²)/U+C_r U^{-2}(1+ln U)^M≤A_L/2`, with `L1,L2≥0`, `U>0`, `Cψ,C_r≥0`. Since the left side of `(NF4)` is nondecreasing in `r≥0` (as `L1,L2≥0`), the minimum of `(NF4)` over the `(NF3)` interval `r≥R1(U)=Cψ/((1−ρ)U)` is attained at `r=R1(U)`. Therefore a nonempty admissible tube `(r,U)` exists **iff** there is `U>0` with `g(U)≤A_L/2`, with `g` as in §0. If `r(U)` is also required in a closed interval, the admissible `r`-slice at fixed `U` is the preimage of `[0,A_L/2]` under the quadratic `r↦(|B_eff|+L1r+L2r²)/U`, i.e. an interval `[R1(U),r_max(U)]` when nonempty. `certify.py` verifies the monotonicity algebra exactly (`tube32.5`, `tubeQ.*`).

### 2.2 Normalized inherited pinch `(L=3,M=32,Cψ=1,ρ=1/2,C_r=1,|B_eff|=0,L1=1,L2=0)` (`EXACT-CERTIFIED`)

Take `U_lo = 687178993705939978391004378911`, `U_hi = U_lo+1`. Exact interval evaluations:
- `g(U_lo) ∈ 0.2040732786617626520647520213212395943705762488416...` (lower endpoint); `target=A_L(3)/2 ∈ 0.2040732786617626520647520213240663036756580978136...`; hence `g(U_lo)>target` (`tube32.1`).
- `g(U_hi) < target` with certified margin `target.lo − g(U_hi).hi ≥ 8.10701370×10^{-32}` (`tube32.2`, `tube32.4`).
- `log10 U_lo ∈ [29.8370698751290171126387557632513057261466, ...]`, `log10 U_hi ∈ [..., 29.8370698751290171126387557632519377223017]` (`tube32.6`); combined bracket `[29.8370698751290171126387557632513057261466, 29.8370698751290171126387557632519377223017]`.
- `U=10^29` fails `g>target` and `U=10^30` passes `g<target` (`tube32.8-9`), giving simple decimal boundary witnesses. `r=R1(U_hi)` certifies `(NF3)` with exact equality (`tube32.3`) and `(NF4)` with positive margin (`tube32.4`).

**Uniqueness / no smaller tube (`PROVED` analytic + checked):** `g(U) ≥ C_r(1+ln U)^32/U²` (with equality in the `L1` part dropped; `L1=1` only adds `2/U²>0`). On `[1,e^{15}]`, `d/dU[(1+ln U)^32/U²] = (1+ln U)^{31}(32−2(1+ln U))/U³ ≥0`, so this lower bound is `≥C_r=1>target≈0.204` at `U=1`; on `(0,1]`, the `R1/U` term is `2/U²≥2>target`. On `[e^{15},∞)`, `32−2(1+ln U)≤0`, so the remainder term is nonincreasing and the `R1/U=2/U²` term is strictly decreasing; hence `g` is strictly decreasing for `U≥e^{15}`. Since `e^{15}<U_lo` (`mono.1`), it follows that `g(U)>target` for **all** `U≤U_lo`, and `g(U)<target` for all `U≥U_hi` (by `g(∞)=0` and monotonicity). Therefore the tube pinch root is unique and lies in `[U_lo,U_hi)`; no tube exists with `U≤U_lo`, and a feasible tube exists at `U=U_hi` with `r=R1(U_hi)=Cψ/((1−ρ)U_hi) ≈ 2.91045×10^{-30}`. This certifies a prior report §4.4's float pinch (`log10 U_crit=29.837`, `r*=2.910×10^{-30}`); our exact `r*` value is consistent (`log10 r* ≈ −29.53604`).

### 2.3 Quadratic `Q≠0` feasibility and `r`-boundary witnesses (`EXACT-CERTIFIED`)

Parameters `(L=3,M=2,Cψ=1,ρ=1/2,C_r=1,|B_eff|=1/10,L1=1,L2=1)`:
- `g(39/5) ∈ [0.207437..., 0.207437...] > target` ⇒ `U=7.8` infeasible (`tubeQ.1`).
- `g(8) ∈ [0.199733...,0.199733...] < target` ⇒ `U=8` feasible (`tubeQ.2`).
- At `U=8`, `R1=1/( (1/2)·8)=1/4`; `NF4(8,r=1/4)≈0.19973375 < target` passes (`tubeQ.3`), while `NF4(8,r=2/7)≈0.20658962 > target` fails (`tubeQ.4`). Thus the radius window is a proper subinterval `[1/4, r_max(8)]` with `1/4 < r_max(8) < 2/7`; `r=R1` is genuinely the sharp lower endpoint.

---

## 3. Exact rational Lyapunov PSD certificate for `J_6(1/2)` at `ρ=3/4`

Let `N_6` be the upper shift matrix `(N_6)_{i,i+1}=1`, `J_6=½I_6+N_6`. Solve the discrete Lyapunov equation `P−A^T P A=I_6` for symmetric rational `P`, where `A=J_6/ρ=J_6/(3/4)` (`ρ^{-1}J_6` has spectral radius `2/3<1`, so the solution is unique rational). Exact rational Gaussian elimination gives the matrix stored in `lyapunov_certificate.txt`. Verification in `certify.py`:
- `J_6^T P J_6 = ρ²(P−I_6)` (exact matrix equality, `lyap.1`), hence `ρ²P−J_6^T P J_6=ρ² I_6≻0` (`lyap.3`); equivalence to `Lip_P(J_6)≤ρ` follows from `x^T J^T P J x ≤ ρ² x^T P x` for all `x`.
- `P` symmetric PD: all six leading principal minors `>0` exact (`lyap.2`); certified eigenvalue brackets `λ_min(P)∈[1.01255367,1.01459923]`, `λ_max(P)∈[542478.69718442,542478.69922998]`, `κ(P)∈[534672.881048,535753.030303]` (`lyap.6`).
- Identity norm fails: `J_6 e_6 = ½e_6+e_5`, so `‖J_6e_6‖²/‖e_6‖²=5/4>1` (`lyap.7`), quantitatively confirming why spectral radius `<1` alone does not give a small-norm contraction in the unadapted norm.
- **Obstruction / corruption certificate:** if `J^T P J ≤ ρ²P` with `P≻0` and `λ` is an eigenvalue of `J`, then `|λ|≤ρ`; at `λ=ρ`, equality `J^T P J=ρ²P` would make `J/ρ` P-orthogonal, hence diagonalizable, impossible when the nilpotent part `N≠0`. Therefore no `P≻0` exists for `J_6(ρ)` at `ρ=λ`; `certify.py` records exact witnesses: `λ=4/5>ρ=3/4` gives `e_1^T Q e_1=−279/2000<0` (`corrupt.1`); `ρ=λ=1/2` gives `e_1^T Q e_1=0` (not PD, `corrupt.2`); sign-flipped `P_11=−P_11` fails leading minor 1 (`corrupt.3-4`); tampered `Q_11=−1` fails (`corrupt.5`); determinant/diagonalizability obstruction at `λ=ρ` (`corrupt.6`). All corruption checks reject as expected; the positive certificate is not vacuous.

---

## 4. Scheme-shift algebra for the second-order CFN coefficient (`ADJUDICATION a prior report`)

Exact bivariate truncated series over `Q` (`x=1/u`, `δ`) for the scalar CFN model
```
u' = u − A − (B+ℓδ+Qδ²)/u − s/u²,    δ' = λδ + ψ/u,
v = u + a(δ)/u + b(δ)/u²,             a(δ)=a₁δ+a₂δ², b(δ)=b₁δ+b₂δ².
```
Instance `A=2/5, B=3/2, ℓ=7/5, Q=1/3, λ=1/2, ψ=1/10, s=1/7`: `a₁=−14/5, a₂=−4/9`. With `b=0`, the `x^2` coefficients of `E=v'−v+A+B/v` are `r₀=−74/175` (constant), `r₁=−136/225`, `r₂=−2/45` (`norm.1-4`): canonical `b₁=−272/225`, `b₂=−8/135` kills `δ,δ²`, leaving `E=(−74/175)x²+O(x³)`. This reproduces a prior report §4 exactly (`norm.3-4`).

Under `u=y+c` (constant translation), `1/u=x/(1+cx)=x−cx²+c²x³−…`, `1/u²=x²−2cx³+…`, and `δ'=λδ+ψ/(y+c)`. Exact expansion gives `E2(δ=0)=I₂+Bc` for every tested rational `c` (`norm.5`; values `−74/175, −148/175, 0, 11/50` for `c=0,−148/525,148/525,3/7`). Consequently:
- For anchored coordinates `c=0` (or `u→u+O(1/u)`), `I₂=−74/175` is the coordinate-independent second-order coefficient of the residual after the canonical `b`; this part of a prior report is correct.
- For constant scheme shifts `u=y+c`, `I₂` shifts by `Bc`; if `B≠0`, `c=−I₂/B=148/525` and `b_new=(−472/1125,104/1575)` give zero `x²` coefficients (`norm.6-7`), with nonzero `x³` residual (`norm.8`) and exact one-step verification `y²E=2.2619×10^{-4}` at `y=10³`, `2.2815×10^{-7}` at `y=10⁶`, `y³E→0.228149…` (`norm.9-10`). If `B=0`, `I₂(c)=I₂(0)` for all `c` (`norm.11`).
Thus the exact wording should be “anchored second-order invariant (coordinates fixing the order-`u` origin)” rather than “invariant of the model”. The translation-invariant leading datum is `(A,B)`, and the known iterative residue `B/A²` (equivalently `B` with fixed `A`) is unchanged; the `x²` coefficient is a scheme-dependent affine coordinate. This is an `ADJUDICATION`/scope correction to a prior report §4, not a refutation of its anchored algebra or of prior reports theorem statements.

---

## 5. Consumer bridge / dependency DAG for Campaign C17

```
 [C17 exact certificates]
   a prior report: tube criterion + certified pinch (U_crit, r*, r-window)
        ├─ consumes: AL_iv, ln/pi interval engine; NF3/NF4 algebra (prior reports)
        └─ feeds: C17 tube-consistency checks; C02/C03/C17 threshold bookkeeping
   a prior report: Lyapunov PSD certificate (J_6, rho=3/4, P, kappa(P), obstruction)
        ├─ consumes: (L2) fixed-norm contraction clause (prior reports; prior reports)
        └─ feeds: minimal-local-lemma L_min+ clause audit; adapted-norm constant record
   a prior report: CFN scheme-shift law I2(c)=I2+Bc; anchored vs translated coefficient
        ├─ consumes: A prior report §4 scalar CFN algebra; scheme matching a prior report §5.2
        └─ feeds: C17 (NF1') coordinate/scheme wording; the current campaign scheme-matching claims
   Actual-Wilson roots (all OPEN; unchanged):
        (SI+)/(SI++), localized (LL1), (F1-lin)/(CH2)/(OC)_unif, b_j lock,
        B_eff<=B_L / =B_L, transient centering c2(R_*^G-L^k R_*^G)=B_L,
        Balaban/Smith print readings; no path from these certificates to E or mass gap.
```
The certificate results keep the C17 dependency DAG acyclic and do not discharge any actual-Wilson reading; they reduce the prior report tube pinch and a prior report second-order algebra to machine-checkable exact status and supply a reusable PSD certificate template for the contraction clause.

---

## 6. Red-team audit, limitations, and reproducibility

- **Red-team / quantifiers.** (i) All certificates are in the stated scalar/model/Jordan classes; none is an actual 4D SU(2) Wilson estimate. (ii) Tube criterion requires `L1,L2≥0` (true for norm coefficients) and the fixed `M=32` normalized constants; changing constants changes the pinch but not the existence criterion. (iii) The uniqueness proof uses `M=32` specifically (`32−2(1+ln U)` sign change at `1+ln U=16`); for general `M`, the sign threshold is `1+ln U=M/2`, and `U_lo` must be checked against `e^{M/2−1}`. (iv) The `P`-norm contraction certificate gives `Lip_P(J_6)≤3/4` with exact rational `P`; it does not claim optimality of `κ(P)` over all inner products (our `κ(P)` is a certified upper bracket for this explicit `P`, not a proved global optimum). (v) The `λ=ρ` obstruction assumes `P≻0` and real finite dimension; the determinant equality plus diagonalizability argument is exact. (vi) The scheme-shift law is proved in the scalar quadratic CFN model; extension to Banach-space `E`-valued `ℓ,Q` follows by the same expansion if needed but is not claimed here. (vii) No external sources were used as proof inputs; no files copied; internal credits: A prior report, a prior report, a prior report, a prior report, a prior report, a prior report, prior reports for the inherited CFN/tube/`(SI+)` context. External status remains as in prior reports: no external 4D weak-coupling input.
- **Corruption tests.** `certify.py` deliberately feeds four bad Lyapunov/PSD certificates (`λ=4/5`, `ρ=λ`, sign-flipped `P_11`, tampered `Q_11`) plus the `λ=ρ` determinant obstruction and verifies all are rejected for the stated exact reason; `tube32` infeasible/feasible witnesses are separated by exact interval signs at rational integers `U_lo`, `U_hi`. No float comparison controls a PASS/FAIL.
- **Reproduce.**
  ```
  cd the working archive
  python3 -u certify.py > certify.log
  ```
  Output: `SUMMARY PASS=45 FAIL=0`, exit 0; writes `lyapunov_certificate.txt`. Pure Python 3 stdlib (`fractions`, `math` only for truncation-length selection/display); deterministic; reads no external files.
- **Exact labels:** `PROVED` / `EXACT-CERTIFIED` (finite algebra, interval bounds, PSD certificate, scheme-shift algebra, model-class tube criterion); `ADJUDICATION` (a prior report anchored-vs-scheme invariant wording); actual Wilson targets **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
