# Integrator card

- **Exact claims and labels:**
  1. **ERRATUM plus COUNTEREXAMPLE (abstract quadratic tail class; not actual 4D Wilson).** The printed transient clause `(T)` of `L_min^red` in the scalar-reduction report states the raw-`(E1)` condition as `delta_0=0` or `c_2^0(R_*^G - L^k R_*^G) = B_1` along the linear pure-Wilson orbit, while its clause `(L2)` permits a general nonlinear contraction `F_k` and arbitrary `delta_0 in B_r`. An exact rational 2-dimensional pure-Wilson model satisfies `(L1^0)`, `(L2)`, `(L3^Sigma)`, `(L4)`, and the printed `(T)`, yet literal raw-`(E1)` fails for every fixed `B`: at `k=1`, `c_2^0(delta_1)=1/256 != B_1=0` (`log10` residual ratio `21.9406` at `u=10^100`, `M=32`). The corrected exact-orbit clause `(T_corr)` rejects this model at `k=1`, and the exact criterion of the moving-coboundary report (`c_k(F^{circ k} delta_0)=B` for all `k`) survives.
  2. **CERTIFIED EXACT (prefix minimax correction).** For the block-map saturated offsets `e_k = 2^{1-k}` (`k>=0`, plus the limit `0`), the exact finite-prefix minimax radius on `k=0..m` is `1 - 2^{-m}`. Hence `k<=1` gives `1/2`, but `k<=2` gives `3/4`, not `1/2` as printed in the sharp-constant report's transient-minimax remark; the full `sup_{k>=0}` value including the limit is `1`. Gaussian fixed-theta offsets `g_k=2^{-(k+2)}` have prefix radius `1/8 - 2^{-(m+3)}` and full value `1/8`.
  3. **ERRATUM plus CERTIFIED EXACT (Jordan-tail necessity witness).** Minimality tables cite the `lambda I + N` Jordan tail (`rho_spec=1/2`, sup-norm Lip `3/2 > 1`) as a failure witness for dropping the fixed-norm contraction clause `(L2)`. For `J_2(1/2)`, `a(x,y) = -2x - 4y` is an exact bounded moving primitive for `c(delta)=delta_1`, and the rational symmetric `P = [[4/3, 8/9], [8/9, 116/27]]` certifies `J^T P J = P - I` and `P <= (81/17) I`, so `Lip_P(J) <= 8/9 < 1`. Thus this Jordan tail is actually a positive `(L2)` instance in an adapted fixed norm and is not a moving-CFN/scalar-reduction failure witness. The genuine non-uniform-contraction witness is the scalar family `rho_k=(k+1)/(k+2)`, `c_k(delta)=delta`, `b_k=0` (no bounded moving primitive; harmonic partial sums diverge).
  4. **Scope:** all new results are exact abstract/model-class theorems, rational certificates, and errata. Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^32`, bounded moving coboundary, the actual scalar sequence `b_k=c_{2,k}(R_*^G)`, `B_eff <= B_L`/`=B_L`, literal `(E1)`, and the mass gap remain `OPEN`. No model-class result is an actual Wilson theorem or counterexample.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`; exact model data `R_*=(1,0)`, `R_0=(0,0)`, `delta_0=(-1,0)`, `F(x,y)=(x/2, y/2+x^2/16)` with sup-norm `Lip(F)<=5/8`, `c_2^0(delta)=delta_2^2`, `B_1=0`; Jordan `P=[[4/3,8/9],[8/9,116/27]]` with leading minors `4/3`, `400/81`; prefix formulas `1-2^{-m}` and `1/8-2^{-(m+3)}`.
- **Files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`; deterministic; reads no files); `checks.log` (**SUMMARY PASS=47 FAIL=0 TOTAL=47**).
- **One-line public summary:** Exact rational boundary models refute a printed linear-orbit transient clause for the minimal local lemma, correct a saturated-prefix minimax value, and show a Jordan tail is an adapted-norm contraction rather than a failure witness, while actual Wilson inputs remain open.
- **Opening exploited:** The adjudicated minimal local lemma `L_min^red` printed a pure-Wilson linear-orbit transient condition despite allowing nonlinear contractions, while the exact-orbit criterion was already standard in companion reports; the sharp-constant report printed an incorrect finite-prefix minimax value; and necessity tables retained a Jordan tail whose adapted-norm contraction and exact primitive were not reconciliated. A prior boundary-check script (unlanded) only flagged the finite-prefix and Jordan items in model samples; this report gives exact rational certificates, a full nonlinear pure-Wilson counterexample, the corrected clause, and an exact prefix table.
- **Ledger item moved:** C12-L5 from OPEN to adjudicated `ERRATUM + CERTIFIED EXACT` (transient clause of `L_min^red` corrected; prefix minimax table corrected; Jordan necessity witness replaced by the non-uniform scalar witness), with a secondary exact obstruction for the C12-L1 minimal-lemma route; unconditional actual-Wilson C12-L1 remains OPEN.

## 1. Opening -> result -> ledger change

The scalar-reduction report defines `L_min^red` on a ball `B_r` with `delta_0 in B_r` and a general contraction `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)` in `(L2)`, but its raw-`(E1)` clause reads

```
(T)   delta_0 = 0   or   c_2^0(R_*^G - L^k R_*^G) = B_1,       (printed)
```

where `L` is not defined in that clause and the expression neither tracks a general `delta_0` nor a nonlinear orbit. Companion reports instead use the exact-orbit condition `c_k(F_k^{circ k} delta_0)=B` (equivalently `c_2^0(F^{circ k} delta_0)=B_1` for stationary `F`). Section 2 constructs an exact rational pure-Wilson model in dimension 2 where every other clause holds and printed `(T)` holds identically, yet raw-`(E1)` fails for every fixed `B`. Section 3 corrects the saturated-prefix minimax table. Section 4 reconciles the Jordan-tail necessity witness with an adapted rational Lyapunov norm and an exact primitive. The ledger change is C12-L5 `OPEN -> ERRATUM + CERTIFIED EXACT`; no actual-Wilson status is upgraded.

## 2. Exact rational counterexample to printed `(T)`

### 2.1 Model and clause verification

Let the state be `delta=(x,y) in R^2` with supremum norm, `r=1`, reference `R_*=(1,0)`, pure-Wilson initial data `R_0=(0,0)`, hence `delta_0=R_0-R_*=(-1,0) in B_1`. Set

```
F(x,y) = ( x/2, y/2 + x^2/16 ),       c_k^0(delta) = c_2^0(delta) = y^2,
b_k^0 = c_2^0(0) = 0 = B_1,           Psi_k = 0,  r_k = 0.
```

All quantities are rational; no floating point is used for any clause certificate.

- `(L1^0)`: in `delta=R-R_*` coordinates, `c_k^0(delta)=0+0*delta+y^2` is a single fixed quadratic form with `L_1=0`, `L_2=1`, `C_c=1` on `B_1`, `C_r=0`, and zero `u`-dependent defect.
- `(L2)`: `F(0)=0`. For `(x,y),(x',y') in B_1`, the exact identity
  `16(F_2(x,y)-F_2(x',y')) = 8(y-y') + (x-x')(x+x')`
  gives `|Delta F_1| <= (1/2)||Delta||` and `|Delta F_2| <= (1/2 + 1/8)||Delta|| = (5/8)||Delta||`, so `Lip(F) <= 5/8 < 1`. With `rho=5/8`, `C_psi=0`, `r=1`, tube closure `rho r + C_psi/U_* = 5/8 <= 1` holds; the orbit stays in `B_1`.
- `(L3^Sigma)`: `b_k^0=0`, so every partial sum is `0`, `B_1=0`, `M=0`.
- `(L4)`: `B_1=0 <= B_L(13)=0.149213...` (and `B_L(L)>0` for every `L>1`).
- Printed `(T)`: `L=(1/2)I` gives `R_* - L^k R_* = (1-2^{-k},0)`. In `delta` coordinates this is `delta_k^{lin}=(-2^{-k},0)`, on which `c_2^0(delta)=y^2=0=B_1` for every `k>=0`. The second alternative of printed `(T)` therefore holds identically (and `delta_0 != 0`).

### 2.2 Actual nonlinear orbit and failure of raw `(E1)`

The actual pure-Wilson tail orbit is `delta_k=F^{circ k}(delta_0)`. By exact rational induction for all `k>=0`,

```
x_k = -2^{-k},        y_k = (2^k - 1)/4^{k+1},
```

which satisfies `delta_0=(-1,0)` and `F(delta_k)=delta_{k+1}`. In particular

```
delta_0=(-1,0),   delta_1=(-1/2,1/16),   delta_2=(-1/4,3/64),
c_2^0(delta_0)=0, c_2^0(delta_1)=1/256, c_2^0(delta_2)=9/4096,
```

and `c_2^0(delta_k)>0` for every `k>=1`; every `delta_k` remains in `B_1`.

The literal raw-`(E1)` expansion is `beta^B_{k+1}=A_L+c_2^0(delta_k)/u_k` (`r_k=0`). For `B=B_1=0`, at fixed early step `k=1` along exact-shooting histories with `u_1 -> infinity`,

```
|c_2^0(delta_1)-B| u_1 / (1+log u_1)^M = (1/256) u_1/(1+log u_1)^M -> infinity
```

for every finite `M`; at `u_1=10^100, M=32` the `log10` ratio is `21.9406` (NUMERICAL display of the proved divergence). For any fixed `B != 0`, at `k=0` the coefficient is `c_2^0(delta_0)=0`, so the same ratio is `|B|u_0/(1+log u_0)^M -> infinity` (`log10=23.3489` at `u_0=10^100, M=32` for `|B|=1/10`). Hence no fixed `B` satisfies literal raw-`(E1)`, although all other `L_min^red` clauses and printed `(T)` hold.

### 2.3 Corrected clause and nondegeneracy remark

The exact-orbit transient condition

```
(T_corr)   delta_0=0   or   c_k(F_k^{circ ... circ F_0}(delta_0)) = B_1 for all k>=0
```

(with `F^{circ k}` when `F_k=F`) is forced by the exact moving-CFN theorem: at fixed early `k`, `delta_k = F^{circ k}delta_0 + O(1/u_k)`, so `c_k(delta_k)=B+O(u_k^{-1}(1+log u_k)^M)` requires `c_k(F^{circ k}delta_0)=B` after `u_k -> infinity`. Our model fails `(T_corr)` at `k=1` (`1/256 != 0`), matching the raw-`(E1)` failure. The corrected clause therefore repairs `L_min^red` and is consistent with the companion moving-coboundary theorem.

Why a second state dimension is used: for a nondegenerate scalar linearised contraction `L in (0,1)` (or `-1<L<0`) and `delta_0 != 0`, printed `(T)` for a quadratic `c_2^0(delta)=ell delta+Q delta^2` gives `ell+Q L^k delta_0=0` for all `k`, hence `ell=Q=0`; a one-dimensional quadratic cannot vanish on the infinite accumulating linear orbit while being nonzero on a nonlinear orbit. In two dimensions the linear orbit lies on the `x`-axis while `c_2^0(delta)=y^2` is invisible there but detected once the nonlinear term `x^2/16` moves the orbit off that line. (With the degenerate `L=0` or nonquadratic coefficients the dimension count changes; the counterexample above already uses the smallest nondegenerate quadratic dimension.)

## 3. Saturated-model finite-prefix minimax correction

For the block-map saturated model `c_{2,k}=B_L-2^{1-k}`, offsets are `e_k=2^{1-k}`: `2, 1, 1/2, 1/4, ...`, with limit `0` at `k -> infinity`. On a finite prefix `k=0,...,m`:

```
max e_k = 2,   min e_k = 2^{1-m},
inf_beta max_{0<=k<=m} |e_k-beta| = (2 - 2^{1-m})/2 = 1 - 2^{-m},
```

attained at the midpoint `beta = (2+2^{1-m})/2`. Exact values:

| prefix | values included | minimax radius |
|---|---|---|
| `k<=0` | `{2}` | `0` |
| `k<=1` | `{2,1}` | `1/2` |
| `k<=2` | `{2,1,1/2}` | `3/4` |
| `k<=3` | `{2,1,1/2,1/4}` | `7/8` |
| `k<=m` | formula | `1-2^{-m}` |
| `k>=0` including limit `0` | `{2,1,1/2,...,0}` | `1` |

Thus the sharp-constant report's remark that `k<=2` alone gives `1/2` is an erratum: `1/2` is the `k<=1` prefix; the full value `1` (including the limiting offset `|B_eff-B|`) is correct. For comparison, the fixed-theta Gaussian saturated model `c_{2,k}=B_L-2^{-(k+2)}` has offsets `1/4,1/8,1/16,...`; prefix `k<=m` radius `1/8-2^{-(m+3)}`, full value `1/8`. These are exact rational radii, all consistent with binary search over `beta` on the exact piecewise-linear minimax function.

## 4. Jordan-tail necessity witness adjudication

### 4.1 Exact primitive and adapted rational norm

Take `J = J_2(1/2) = [[1/2,1],[0,1/2]]` acting on `R^2`, with `c(delta)=delta_1` and `b_k=0`, `B=0`, `F_k=J`, `Psi_k=0`. Its spectral radius is `1/2`, while its sup-norm Lipschitz constant is the maximum row sum `3/2>1` (matching the cited `Lip=1.5>1`), and its Euclidean action on `e_2` gives `J e_2=(1,1/2)`, `||J e_2||_2^2=5/4>1`.

Nevertheless `a(x,y)=-2x-4y` is a bounded linear primitive:

```
a(J(x,y)) - a(x,y)
= a(x/2+y, y/2) - a(x,y)
= (-x-2y-2y) - (-2x-4y) = x = c(x,y).
```

Thus `a` is a bounded moving primitive with `B=0`; the exact moving-CFN theorem applies in any norm in which `J` is a contraction. Define the rational symmetric matrix

```
P = [[ 4/3, 8/9 ],
     [ 8/9, 116/27 ]].
```

Exact rational arithmetic gives `P_{11}=4/3>0`, `det(P)=400/81>0`, so `P>0`, and

```
J^T P J = P - I.
```

Moreover `(81/17)I - P = [[175/51, -8/9], [-8/9, 215/459]]` has leading minors `175/51>0` and `19129/23409>0`, so `P < (81/17)I`. Hence

```
J^T P J = P - I <= (64/81) P,
```

which means `||J delta||_P^2 <= (64/81)||delta||_P^2`, so `Lip_P(J) <= 8/9 < 1`. Therefore `J` satisfies `(L2)` in the adapted fixed norm `||.||_P` and belongs to the positive moving-CFN class; it is not a counterexample to the scalar reduction or to `(L2)`. For a single finite-dimensional linear map, `rho_spec(F)<1` is equivalent to the existence of an adapted norm with `Lip(F)<1` (the discrete Lyapunov solution used above is one explicit instance; the sixth-order analogue is already in the prior Lyapunov report).

### 4.2 Genuine witness and corrected necessity entry

Dropping a uniform contraction in `(L2)` genuinely breaks the scalar reduction only when no fixed adapted norm makes the family uniformly contracting. The scalar family `F_k(delta)=rho_k delta`, `rho_k=(k+1)/(k+2)`, `c_k(delta)=delta`, `b_k=0`, `Psi_k=0` is the exact witness: every step is a strict contraction (`1/2<=rho_k<1`) and `c_k` is uniformly Lipschitz, but `sup_k Lip(F_k)=1`, the product `prod_{j=0}^{N-1} rho_j=1/(N+1)` gives `delta_k=delta_0/(k+1)`, and the formal primitive coefficient `-(k+1) sum_{n>=0}1/(k+n+2)` diverges; along any `delta_0 != 0` the effective scalar forcing is `1/(k+1)` with harmonic partial sums (`H_8=761/280>2`, `H_128>4`), so no bounded moving primitive exists for any `B'`. Thus the necessity table's Jordan entry should be replaced by this non-uniform witness (the same witness is recorded in the sharp-testbed report); Jordan tails witness only failure of a particular unadapted norm, not failure of bounded moving coboundary/moving CFN.

## 5. Reproducibility

Run from the report directory:

```
python3 checks.py > checks.log 2>&1
tail -1 checks.log   # SUMMARY PASS=47 FAIL=0 TOTAL=47
```

The script uses only Python 3 standard-library modules `fractions`, `decimal`, `math`; it is deterministic and reads no files. Sections:

- S0: exact rational control identities (`gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`).
- S1: exact 2D pure-Wilson counterexample: 144 exact difference-identity samples, contraction `Lip<=5/8`, quadratic/linear/partial-sum clause checks, closed-form actual orbit `k=0..30`, printed `(T)` verification, `(T_corr)` rejection at `k=1`, Decimal divergence displays.
- S2: exact block and Gaussian prefix minimax formulas for `m=0..15`; exact values `1/2`, `3/4`, `7/8`, full `1`, Gaussian `1/8`.
- S3: exact Jordan primitive, Euclidean and sup-norm noncontraction, exact `P` positivity, Lyapunov identity `J^T P J=P-I`, `P<=81/17 I`, adapted `Lip_P(J)<=8/9`, non-uniform product/partial sums.
- S4: negative/corruption controls: altered `F` coefficient, altered `P` entry, wrong prefix value, and acceptance/rejection contrast between printed `(T)` and `(T_corr)`.

Exact rational identities are `PROVED`/`CERTIFIED EXACT`; Decimal values are `NUMERICAL` displays only.

## 6. Scope and remaining open items

All new results are exact abstract difference-equation/model-class statements. The counterexample is a 2-dimensional quadratic tail model, not a 4D SU(2) Wilson block map. Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^32`, bounded moving coboundary, the actual scalar sequence `b_k=c_{2,k}(R_*^G)` and its center, `B_eff <= B_L`/`=B_L`, Gaussian-orbit transient centering for literal `(E1)`, the named Smith/Balaban readings, and mass gap remain `OPEN`. No statement here changes an actual-Wilson target; the corrected minimal lemma prevents a false raw-`(E1)` sufficiency claim in model-class or conditional consumers.

## 7. Credits and provenance

Internal provenance only: prior moving-CFN moving-coboundary, scalar-reduction, sharpened-constant, saturated-transient, Lyapunov adapted-norm, and non-uniform-contraction reports in the campaign corpus, plus an unlanded boundary-check script. No external source was used as a proof input, and no unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
