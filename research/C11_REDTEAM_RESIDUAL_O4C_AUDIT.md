# Red-team audit of the C11 residual chain and actual-Wilson O4c/LOC2 claims

## Integrator card

- **Exact claims / labels.**
  1. **C11-L4 residual logic and conditional chain - SURVIVES (`PROVED` algebra; `PROVED-CONDITIONAL` conditional; actual-Wilson `OPEN`).** The residual identity `Delta = B_eff - B_L = (c_2^0 - B_L) + L(V_inf) + Q(V_inf,V_inf)` is exact, equality is the single scalar condition `(M): Delta=0`, and `(R1) and (R3)` is sufficient only. The affine compensation witness, the full six-row truth table, and the abstract weighted-Dini history criterion all survive re-derivation. Actual-Wilson `c_2^infinity=B_L`, history independence, and `B_eff=B_L`/`B_eff<=B_L` are `OPEN`; no proof or counterexample is promoted.
  2. **Erratum X1 - convention/source fidelity (`PROVED` exact rational).** The pinned one-plaquette numbers `c_2^pure=1507/6144`, `L=-167/384`, `Q=1/8` are the **additive-exponent** (`exp(i(A+B)tau)`) values. In the coherent multiplicative convention `U=U_A e^{iB}` used by the underlying source expansion in the background and by the right-trivialized determinant-tail computation, the same `S_W` tail is `c_2^0=6725/18432`, `L=-205/384`, `Q=1/8` (shifts `+551/4608`, `-19/192`). Consequently the additive-specific root brackets `tau_1 in (0,1/4)`, `tau_2 in (1,7/2)` and the straddle orientation `887/6144 < B_L < 521/2048` of the pinned-cancellation report are false in coherent convention. Coherent values at the same parameters are `c_2(1/4)=4409/18432 > B_L`, `c_2(7/2)=509/18432 < B_L`, vertex `205/96`, minimum `-15125/73728`; the coherent roots lie in `(1/4,1)` and `(7/2,4)` (`tau_1=0.451708739885600570...`, `tau_2=3.819124593447732763...`), both still in the negative-feedback region `(0,205/48)`. Structural compensation (two positive roots, both `(R1)`,`(R3)` false, `Delta_0+Delta_fb=0`) survives in both conventions; exact pinned numbers must be convention-labelled and never mixed with coherent determinant-tail coefficients.
  3. **Erratum X2 - inherited weighted-harmonic prefactor (`PROVED` exact + counterexample).** The displayed inequality `S_N <= C_h P_M (1+log N)` (`M=floor(N/2)`) in the inherited weighted-harmonic theorem card and residual summary is false. For `P_j=2^{-j}` (`c_j=1/2`, `h=A=1`), `S_32=0.062636...`, `S_64=0.031266...`, while `P_M(1+ln N)` decays exponentially; at `N=128` the ratio exceeds `4.9e16`. The valid upper bound keeps the `O_h(1)` term: `S_N <= P_M (1/A)log(1+AN/(2h)) + (1/A)(1+log 2)`. With the full-sum lower bound `S_N >= P_{N-1} sum_{m=1}^N 1/(h+Am)`, the exact equivalence `S_N=O_h(1) <=> sup_j P_j log(j+2)<infinity` holds and is sharpened. The new weighted-Dini theorem already states a valid corrected two-sided bound; no gap found in its proof.
  4. **Erratum X3 - new weighted-Dini sharp example constants (`PROVED` exact).** In the new weighted-Dini report: (i) the boundary sequence `c_j=1/(j+2)`, `P_j=1/(j+1)`, has `D=sup_{j>=0}P_j log(j+3)=log 3=1.0986... > 1`, not `D<=1`; the inequality `log(j+3)/(j+1)<=1` fails at `j=0` (`log 3>1`). Monotonicity/telescoping and boundedness still hold. (ii) The failure sequence `P_j=1/log log(j+4)` has `P_0=1/log log 4=3.062...>1`, violating the normalization `P_0=1` and `0<=P_j<=1` used in the theorem; the corresponding `c_j=1-P_{j+1}/P_j` generates the normalized product `Q_j=(log log 4)/log log(j+4)`, not `P_j`. After normalizing to `Q_j=(log log 4)/log log(j+4)` (`Q_0=1`, `0<Q_j<=1`), `c_j=1-Q_{j+1}/Q_j in (0,1)` and `Q_j log(j+2) -> infinity`, so the failure conclusion survives; the quoted threshold values scale by `log log 4=0.3266...`.
  5. **Erratum X4 - C11-L1 constant wording (`PROVED` exact).** The verdict-card phrase "poly-free at `delta_0`" is incorrect: the polynomial-free rate-`delta_0/2` bound is the first O4c/LOC2 constant theorem with `C_5^{(2)}=c_2 S^2+c_4 S^4+c_6 S^6` (`S=S_4(delta_0/2)`, `c_2=4A_0^2+9A_0^3`, `c_4=27A_0^3+48A_0^4`, `c_6=375A_0^5`); at rate `delta_0` the sharp kernel theorem has a non-removable polynomial prefactor `|B(x)|^n`, and pure exponential holds for every `delta<delta_0` via `C_5^{(2)}(delta)`, `K_n(epsilon)`. At equal rate `delta_0/2` and `A_0=1`, `delta_0=12 log 2`, the polynomial-free constant is `C_5^{205}=934.2752668...`, far below the older `7.9145148e7` and absorbed `3.31320e8`; the "no pointwise domination at equal rate" comparison applies only to the older polynomial-free constant, not to the accepted sharper one. The sharp torus ceiling `min(kappa_0,delta_0/4)` strictly dominates all older fixed rates and survives.
  6. **Erratum X5 - radius quantifier (`PROVED` elementary).** Deriving `(LOC2*)` from `(W),(H),(A)` via centered Cauchy-min at radius `2r=r_0/4` produces `(LOC2*)` on the shrunk ball `D_{r_0/4}` (for `|A|<r_0/4`, `|A|+2r<r_0/2`), not uniformly on all `B_r(A_*) subset D_{r_0/2}` of the original input ball. Uniformity in step/history/torus/`g` and all rates survive; a consumer wanting the full `D_{r_0/2}` must start from a larger input ball or relabel `r_0`.
  7. **Source fidelity confirmed; actual-Wilson statuses stay `OPEN`.** Smith `sec03.tex` locators match exactly: printed `(B5)` at line 229, added-family disclaimer at line 250, Lemma `added` at line 370, Lemma TL at line 807, walk-background phrase at line 915, lift difference at line 969, good-domain `ell^4` bound at line 979, bad-domain `E_0` bound at line 981, `kappa_V` at line 985. The old-birth added-family clause is genuinely absent from printed `(B5)`. Thus actual-Wilson `(W),(H),(A),(TL)` remains `OPEN` at `(A)` first; conditional `(LOC2*) => (O4c)` with sharp rates survives on the named readings. No actual-Wilson counterexample or proof is produced for either C11-L1 or C11-L4.
  8. **Check hygiene (`PROVED` static audit; minor).** One assertion in the pinned-cancellation check script contains an `or True` guard (always PASS), and one truth-table assertion compares a value with itself; the legacy weighted-harmonic script tests only the exact finite sandwich, not the false displayed prefactor inequality. The headline constants still independently reproduce here; these are audit-trail defects, not arithmetic refutations.
- **Scope:** exact rational/interval algebra, finite-dimensional/local model testbeds, abstract scalar tail calculus, and conditional implication logic only. **No actual 4D SU(2) Wilson theorem, counterexample, mass-gap claim, or Clay claim.** Actual-Wilson C11-L1 and C11-L4 targets remain `OPEN`.
- **Constants:** `B_L(13)=17/(3 pi^4) log 13=0.1492131059978967... in (149/1000,3/20)`; `c_*=17/(3 pi^4)=0.058173899443...`; `c_G=11/(3 pi^2)`; `gamma_2=51/121`; additive one-plaquette `1507/6144, -167/384, 1/8`, roots `0.2370469982449098...`, `3.242119668421757...`; coherent one-plaquette `6725/18432, -205/384, 1/8`, roots `0.4517087398856006...`, `3.819124593447733...`; determinant models: root `lambda_A*=0.5675971599415687...`, root `lambda_B*=0.7494956671888851...`, Model C minimum `281/1152`, residual `541/5760`; weighted-Dini boundary `D=log3`, failure-sequence normalization factor `log log 4=0.3266...`; constants `C_5^{205}=934.2752668...`, `C_5^{old}=7.9145148e7`, `C_5^{new}(delta_0/2)=3.3132059e8`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=59 FAIL=0 TOTAL=59`, pure Python 3 stdlib; deterministic; exact `Fraction`/rational intervals; reads only the pinned Smith source file for locators).
- **One-line public summary:** The C11 residual/history logic and conditional O4c/LOC2 rate package survive adversarial audit, while explicit errata correct an additive-vs-coherent single-plaquette convention mixup, a false weighted-harmonic prefactor inequality, two normalization slips in weighted-Dini examples, a misplaced "poly-free at delta_0" claim, and a background-ball radius loss; all actual-Wilson targets remain open.
- **Opening exploited:** inherited C11 verdict cards and residual reports; weighted-harmonic threshold report; O4c/LOC2 sharp-constant reports; pinned determinant-tail and full-channel computations; new weighted-Dini report and its determinant-cascade compensation models; Smith `sec03.tex` primary locators.
- **Ledger item moved:** C11-L4 and C11-L1 adversarial audit complete: leading actual-Wilson claims remain `OPEN`; residual logic/history criterion/conditional rate chain confirmed with corrected displays; explicit errata X1-X5 recorded; no actual-Wilson promotion.

---

## 1. Verdict table

| Claim | Red-team verdict | Label |
|---|---|---|
| C11-L4 residual identity `Delta=(c_2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)` and `(M)` equivalence | survives; exact algebra | `PROVED` |
| C11-L4 `(R1) and (R3)` iff equality | refuted as equivalence; sufficient only (already corrected) | `PROVED` / `COUNTEREXAMPLE` model class |
| C11-L4 compensation truth table and affine witness | survives; exact rational identities verified | `PROVED` / `COUNTEREXAMPLE` model class |
| C11-L4 pinned single-plaquette cancellation locus | algebra survives in both conventions; stated brackets/straddle orientation only in additive convention | `PROVED` conditional on convention; erratum X1 |
| C11-L4 weighted-Dini history criterion | equivalence survives; inherited displayed prefactor false; new two-sided bound valid; sharp examples need normalization patch | `PROVED` abstract class; errata X2-X3 |
| C11-L4 determinant cascades Models A/B/C | roots and no-root statements independently reproduced; normalization lock correctly demanded | `PROVED` exact algebra; `COUNTEREXAMPLE` finite/local model class |
| C11-L4 actual-Wilson `c_2^infinity=B_L`, history independence, `B_eff=B_L` or `<=B_L` | remains OPEN at single scalar `(M0)/(M<=)` plus actual `(SI+)`, weighted-Dini/capacity contraction, noise control | `OPEN` |
| C11-L1 conditional `(LOC2*) => (O4c)` kernel/torus rates | survives; sharp ceilings `delta_0` (supremum, polynomial at rate) and `min(kappa_0,delta_0/4)` | `PROVED-CONDITIONAL` |
| C11-L1 constant package `C_5` | arithmetic verified; dossier "poly-free at delta_0" corrected; equal-rate comparison updated | `PROVED` exact; erratum X4 |
| C11-L1 `(W),(H),(A),(TL)` derivation of `(LOC2*)` | conditional logic survives; output ball shrinks to `D_{r_0/4}` | `PROVED-CONDITIONAL`; erratum X5 |
| C11-L1 actual-Wilson `(W),(H),(A),(TL)` verified | not verified; printed `(A)` absent; source locators accurate | `OPEN` at `(A)` first |

---

## 2. Erratum X1: additive vs coherent one-plaquette convention

The corpus contains two exact one-plaquette `S_W`-tail computations:

| Background convention | `c_2^pure` | `L_{S_W}` | `Q_{S_W}` |
|---|---:|---:|---:|
| additive exponent `exp(i(A+B)tau)` | `1507/6144` | `-167/384` | `1/8` |
| coherent multiplicative `U=U_A e^{iB}` | `6725/18432` | `-205/384` | `1/8` |

Exact shifts: `6725/18432 - 1507/6144 = 551/4608`; `-205/384 - (-167/384) = -19/192`; `Q` agrees. The Smith background expansion in `U_{k+1}(e^{iB})` and the right-trivialized determinant-tail computation use the coherent multiplicative convention. The pinned-cancellation report quotes the additive values without the convention label and combines them with the `2x2` determinant functional `ell(R)=1/2 Tr(K^{-1}R)`; the new weighted-Dini report correctly detects that the two coefficient sets must not be mixed, and its normalization-lock table should be adopted.

In the additive convention, the quadratic `p(tau)=c_2(tau)-B_L` is convex with vertex `167/96`, minimum `-9805/73728`; exact rational bisection gives roots

```
tau_1 in (0,1/4),   tau_1 = 0.23704699824490979395411556...
tau_2 in (1,7/2),   tau_2 = 3.24211966842175687271255111...
```

and all arithmetic in that report is correct. In the coherent convention, `c_2^coh(tau)=6725/18432-(205/384)tau+(1/8)tau^2`; exact evaluations are `c_2^coh(1/4)=4409/18432` (`>B_L`) and `c_2^coh(7/2)=509/18432` (`<B_L`), so both the old root brackets and the old straddle orientation fail. The coherent vertex is `205/96`, minimum `-15125/73728<0<B_L`, and bisection gives

```
tau_1 in (1/4,1),   tau_1 = 0.45170873988560057028500866...
tau_2 in (7/2,4),   tau_2 = 3.81912459344773276304832467...
```

Both coherent roots lie in the negative-feedback region `(0,205/48)` since `205/48=4.27083...`. At either root `Delta_0=c_2^0-B_L>0` and `Delta_fb=B_L-c_2^0<0` are nonzero with `Delta_0+Delta_fb=0`: the structural compensation counterexample is convention-robust, while its exact pinned coordinates and bracket orientation are not.

**Correction:** label every use of `1507/6144,-167/384` as additive-exponent one-plaquette data; distinguish it from coherent `6725/18432,-205/384`; do not combine additive Wilson-tail coefficients with coherent right-trivialized determinant tails. The exact `ell((I-F)^{-1})=400/529` matrix identity and the abstract truth table are unaffected.

---

## 3. Erratum X2: weighted-harmonic prefactor and corrected sharp bound

Let `P_j=prod_{l<j}(1-c_l)`, `0<=c_l<1`, `P_0=1`, `h,A>0`, and `S_N=sum_{j=0}^{N-1}P_j/(h+A(N-j))`. The exact finite sandwich is

```
P_{N-1} sum_{m=1}^{M} 1/(h+Am)
  <= S_N <= P_M sum_{m=1}^{M} 1/(h+Am) + sum_{m=M+1}^{N} 1/(h+Am),
M=floor(N/2).                                        (3.1)
```

This is correct. The inherited displayed consequence

```
S_N <= C_h P_M (1+log N)                             (3.2)
```

is false for fast contraction because it drops the additive `O_h(1)` from the second sum. Counterexample: `P_j=2^{-j}`, `h=A=1`. Exact values: `S_32=0.0626364896...`, `S_64=0.0312660539...`, `S_128=0.0156269543...`, `S_256=0.0078127412...`; `P_M(1+ln N)` is `6.8e-5`, `1.2e-9`, `3.2e-19`, `1.9e-38`; the ratio at `N=128` exceeds `4.9e16` and grows unboundedly. Correct upper bound from (3.1):

```
S_N <= (P_M/A) log(1+AN/(2h)) + (1/A)(1+log 2)
    <= (1/A)[P_M log(1+AN/(2h)) + 1+log 2].          (3.3)
```

Conversely, using `P_j>=P_{N-1}` for all `j<N` and the integral lower bound,

```
S_N >= P_{N-1} sum_{m=1}^{N} 1/(h+Am)
    >= (P_{N-1}/A) log(1+AN/(h+A)).                  (3.4)
```

Equations (3.3)-(3.4) give the exact equivalence

```
sup_N S_N < infinity  <=>  sup_j P_j log(j+2) < infinity,   (3.5)
```

with explicit constants. The new weighted-Dini theorem's two-sided bound is precisely of this corrected form and its proof (block split at `J=floor(N/2)`, `P_{J+1}` prefactor, `3/A` early-block constant) has no gap. Thus the criterion and all C11-L4 history conclusions survive; only the inherited false display (3.2) needs replacement by (3.3)-(3.4). The legacy check script tested only the exact sandwich (3.1), so (3.2) escaped its PASS count.

The abstract sharp examples also survive after two constant fixes (X3): boundary `c_j=1/(j+2)`, `P_j=1/(j+1)` has `D=sup_{j>=0}P_j log(j+3)=log 3=1.0986...` (the term `j=0` is `log 3>1`), hence `D<=1` is false by a factor `log 3`; `S_N` is still uniformly bounded (indeed `O_h(log N/N)`). For the failure sequence, `P_j=1/log log(j+4)` has `P_0=3.062...>1` and violates `P_0=1`; the normalized product is `Q_j=(log log 4)/log log(j+4)` with `Q_0=1`, `0<Q_j<=1` for `j>=1`, and `c_j=1-Q_{j+1}/Q_j in (0,1)`. Then `sum c_j=infinity` and `Q_j log(j+2)->infinity` still hold, with all reported `P_j log(j+2)` and lower-bound `S_N` values rescaled by `log log 4=0.3266...`; the failure of weighted-Dini under total contraction is unchanged.

---

## 4. C11-L4 leading claims: survival verdict

1. **Residual algebra.** `B_eff=c_2^loc(V_inf)`, `V_inf=(I-M_0)^{-1}R_G`, `c_2^loc(V)=c_2^0+L(V)+Q(V,V)` give tautologically `Delta=(c_2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)`. Equality is `Delta=0`, not `(R1) and (R3)`. The six truth-table rows are exact; the affine model `lambda=1/2, mu=1/50, ell=5/8` gives `R_*=1/25`, `ell R_*=1/40`, `B_0=B_L-1/40` with both clauses false and equality true, and `B_0=B_L` with `(R1)` true but `B_eff=B_L+1/40>B_L`. No erratum in this logic.
2. **Scale-section correction.** `B_ind(s,t)=bt+c_1(s)-c_1(s+t)`; for `c_1=gamma s^2`, `B_ind(s,s)/s=b-3 gamma s` (not `b-2 gamma s`). At `b=159/100, gamma=1/5`, the per-log residual against `c_*` is positive at `L=3` and negative at `L=13` by certified rational intervals. The scale-section obstruction survives.
3. **History independence.** The abstract hierarchy survives with corrected displays: total contraction `sum c_j=infinity` controls the logarithmic slope; uniform `O_h(1)` history constants require weighted-Dini `sup_j P_j log(j+2)<infinity` (now with exact two-sided constants (3.3)-(3.4)); weighted-Dini alone does not control inhomogeneous noise; the exact noise kernel formula and the inherited critical `p=1` example stand.
4. **Determinant cascades.** The right-trivialized single-plaquette model `B_A(lambda)=6725/18432-6155/(12288(1-lambda))+361/(2048(1-lambda)^2)` has vertex `lambda_v=1823/6155`, minimum `0.0090132056...<149/1000<B_L`, and a unique root in `(1/2,3/4)`, `lambda_A*=0.5675971599415688...` (bisection independently confirms). The two-plaquette ladder model is strictly decreasing on `[0,1)`, with a unique root in `(1/2,3/4)`, `lambda_B*=0.7494956671888851...`. The full-channel pinned model `B_C(lambda)=1507/6144-653/(6144(1-lambda))+967/(9216(1-lambda)^2)` has `B_C(0)=281/1152`, slope in `t=1/(1-lambda)` equal to `1909/18432>0`, hence no root and residual at least `541/5760>0`. At both roots `(R1)` and `(R3)` fail while `Delta=0`. These are exact finite/local model statements; the normalization-lock separation of additive vs coherent coefficient sets is correct and consistent with X1.
5. **Actual-Wilson status.** No accepted C11 lemma evaluates `c_2^0,L,Q,M_0,R_G` for actual 4D Wilson or implies `(M0)` or a sign. The actual-Wilson claim `c_2^infinity=B_L`, history independence, and `B_eff=B_L`/`B_eff<=B_L` remain `OPEN` at the single scalar identity `(M0)` (or `(M<=)`) plus actual `(SI+)`, actual tail weighted-Dini/capacity contraction, and noise control. This red-team found no counterexample to the conditional chain and no unauthorized promotion.

---

## 5. C11-L1 leading claims: survival and errata X4-X5

1. **Conditional O4c/LOC2 kernel theorem survives.** Under `(LOC2*)` on a background ball, the factor-union bound gives
   ```
   |Pi^{(2)}_{mu nu}(x;A)| <= [c_2 |B(x)|^2 S_4(delta_0/2)^2
      + c_4 |B(x)|^4 S_4(delta_0/4)^4 + c_6 |B(x)|^6 S_4(delta_0/6)^6] e^{-delta_0 |x|_1},
   ```
   with `c_2=4A_0^2+9A_0^3`, `c_4=27A_0^3+48A_0^4`, `c_6=375A_0^5`; absorbing `|B(x)|^n` into any `delta<delta_0` gives `C_5^{(2)}(delta)` with `K_n(epsilon)`. The rate ceiling `delta_0` is sharp in the abstract factor-bound class (diagonal covariance saturation has `|B(x)|` growth), and the polynomial prefactor is not removable at `delta_0`.
2. **Constant wording erratum X4.** The polynomial-free bound at rate `delta_0/2` is the earlier O4c theorem:
   ```
   C_5^{205}=c_2 S^2+c_4 S^4+c_6 S^6,   S=S_4(delta_0/2),
   ```
   not the polynomial-at-`delta_0` theorem. At `A_0=1, delta_0=12 log 2`, exact rational evaluation gives `C_5^{205}=934.2752668...`, whereas the older polynomial-free constant is `7.9145148e7` and the absorbed rate-`delta_0/2` constant is `3.3132059e8`. The "no pointwise domination at equal rate" caveat in the sharp-kernel report compares only its own older constant; consumers should quote `C_5^{205}` for polynomial-free rate `delta_0/2` and `C_5^{(2)}(delta)` for rate `<delta_0`. The dossier phrase "poly-free at `delta_0`" must be corrected to "polynomial prefactor at `delta_0`, polynomial-free at `delta_0/2`".
3. **Torus ceiling survives.** The exact inside-ball `c_0` histogram `0:1524, 1:622, 2:37` over 2183 `(monomial,error-factor)` pairs gives `O(ell^8 e^{-kappa_0 ell})` inside and `e^{-(1-alpha)delta_0 ell/4}` outside; optimizing gives every `kappa<min(kappa_0,delta_0/4)` with constants independent of `ell`, background, step, history, torus, and `g`. The ceiling strictly dominates `min(kappa_0/2,3delta_0/16)` and all older fixed quotes. The `c_0` binomial/Steiner census and the second-moment formulas (`8q(1+q)^4/(1-q)^6` Euclidean and `8q(1+q)^2(1+8q+q^2)/(1-q)^6` for `ell^1`-squared; values `1296` vs `3024` at `q=1/2`) check exactly.
4. **Radius quantifier erratum X5.** In deriving `(LOC2*)` from `(W),(H),(A)`, the centered Cauchy estimate uses a polydisc of radius `2r=r_0/4` inside `D_{r_0/2}`, valid on `D_{r_0/4}`; the displayed check `|A|+r<=r_0/4+r_0/8<r_0/2` omitted the factor two in the radius. Since `|A|<r_0/4` and `2r=r_0/4`, one has `|A|+2r<r_0/2` and the derivative bound `(M/(2r))=4M/r_0` is valid on `D_{r_0/4}`. Uniformity in step, history, torus, and `g` is unaffected; the verdict card's blanket "uniform on all `B_r(A_*) subset D_{r_0/2}`" must either assume the input on the doubled ball or state the output ball `D_{r_0/4}`. The sharpening of the eccentric Cauchy-min constant from `4/3` to `13/10` is a rigorous ceiling, not an exact constant (exact value remains `OPEN` in `[1,13/10]`, numerically near `1.28238`); all quotes must keep that distinction.
5. **Source fidelity and actual-Wilson status.** The pinned Smith source matches every cited locator; printed `(B5)` at line 229 explicitly excludes the added-family extension at lines 248-251, Lemma `added` at line 370 is a second-stage reading with extra hypotheses, and Lemma TL at line 807 proves torus locality with rate `kappa_V=min{delta_0/4,kappa/(16M),delta_1/8}` (lines 969-985). Hence `(A)` (old-birth added-family clause) is the first literal-print gap; `(W)`, `(H)`, `(TL)` retain named complex-uniform readings. Therefore the actual-Wilson claim "`(W),(H),(A),(TL)` verified" is not established and remains `OPEN`; the conditional implication `(W),(H),(A),(TL),(B5'),Lemma TL/added => (LOC2*) => (O4c)` survives as `PROVED-CONDITIONAL` with errata X4-X5.

---

## 6. Check-hygiene audit and reproducibility

- **Static audit of sibling checks.** The pinned-cancellation check script has an always-true assertion (`... or True` in the `B_L/A_L` bracket check) and a self-comparison truth-table assertion (`st == lsign(tot)` immediately after defining `st=lsign(tot)`); these inflate its PASS count without testing those properties. The legacy weighted-harmonic script checks the exact finite sandwich (3.1) and asymptotics tables but never evaluates the false prefactor inequality (3.2). The new weighted-Dini script's 64 checks are not relied on here; our independent checks reproduce its determinant roots and bound structure and catch X3.
- **Own checks.** `python3 checks.py` (pure Python 3 stdlib; deterministic; exact `Fraction` and certified rational intervals; Decimal for display; reads only the pinned Smith source for locator checks) writes `checks.log` with `SUMMARY PASS=59 FAIL=0 TOTAL=59`. It covers: rational intervals for `pi, log2, log3, log13, c_G, c_*, B_L(13)` and brackets; scale-section arithmetic; residual truth table and compensation witness; additive and coherent pinned models, roots, vertex/minimum, `K,F,ell`; weighted-harmonic sandwich, counterexample to (3.2), exact rational block sequence; O4c constants `C_5^{205}` vs `C_5^{old}`, rate grid, moment identities; Smith locators; and determinant Models A/B/C plus the X3 example corrections.
- **Limits and labels.** All exact algebra/interval computations, finite-model compensation/no-root constructions, and scalar tail theorems are `PROVED` or `COUNTEREXAMPLE` in their explicitly stated model/abstract classes. The conditional master chain is `PROVED-CONDITIONAL` on the named readings and bundle. No actual 4D SU(2) Wilson measure, continuum, mass gap, or Clay claim is made; actual-Wilson C11-L1 and C11-L4 remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
