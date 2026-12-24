# Bidisc Cauchy-min extremal: strict bracket `1.0109 < C < 1.3`, erratum to the `4/(3R)` sharpness claim, and certified polynomial witness

**Scope.** This note adjudicates the Cauchy-min extremal for `(O4c)/LOC2` used in the existence-side renormalization chain. All statements are exact two-variable complex-analysis results or certified finite arithmetic; no 4D SU(2) Wilson theorem, `(O4c)` closure, `B_eff` value, L10 proof, or mass-gap claim is made.

## 0. Bottom line

1. **Erratum (`PROVED`, `ERRATUM` to the monotone-forcing/coboundary-stability report §5).** The claim that `4/(3R)` is the sharp uniform constant on `D_{R/2}` and that the open interval `[1/R,4/(3R)]` is resolved at its upper endpoint is **false**. The proposed extremal `f(z_1,z_2)=z_1 g(z_2)` with the Blaschke derivative `g(w)=M(a-w/R)/(1-aw/R)`, `a=1/2`, satisfies the `z_1`-slice bound but has `∂_2 f(z_1,z_2)=z_1 g'(z_2)`, whose modulus reaches `R·3M/R=3M` at `z_1→R,z_2→R`, violating `|∂_2 f|≤M` by factor `3`. The upper bound `4/(3R)` in that section remains valid (one-slice Schwarz-Pick); only its sharpness/interval-closing sentence is retracted. The monotone weighted-average report and the O4c/LOC2 exploit report are correct that the uniform `D_{R/2}` constant is strictly below `4/(3R)` and that the exact sharp constant is not `4/(3R)`.
2. **New strict upper bound (`PROVED`).** Normalize `R=1`, `M=1` and let
   `C := sup{|∂_1∂_2 f(z)| : f ∈ Hol(D^2), |∂_1 f|≤1, |∂_2 f|≤1 on D^2, |z_j|≤1/2}`.
   Then `C < 13/10 = 1.3` (and therefore also `C < 4/3`). This supplies an explicit quantitative replacement for the previously `OPEN`/`PROOF SKETCH WITH GAPS` improved upper bound. The proof uses the one-variable constraint `|h'|≤4/3` forced by the second variable, a Schwarz-Pick pseudohyperbolic-disk lower bound, and an exact rational integral certificate `I(39/40) > 2`.
3. **Certified polynomial lower bound (`PROVED` certified computation).** An explicit symmetric rational degree-4 polynomial `f_0` has exact mixed derivative `F_0(1/2,1/2)=822153/800000=1.02769125`, and its partial derivative is certified to satisfy `sup_{T^2}|∂_1 f_0| ≤ 1.0165503028` by a `512×512` torus grid plus the exact trigonometric Lipschitz constant `L_1+L_2=2.03431` (with a conservative floating-point rounding margin `10^{-9}`). Rescaling gives
   `1.0109595 < C`. By symmetry `sup|∂_1 f_0|=sup|∂_2 f_0|`. Thus the uniform constant is strictly inside the old interval:
   ```
   1.0109 < C < 1.3          (R=M=1),
   (1.0109) M/R < C(R,M) < 1.3 M/R.
   ```
   The endpoint `1/R` is attained at the origin by `f=z_1z_2/R`, and the logarithmically reduced origin constant `min(M_1,M_2)/R` is unchanged.
4. **Consumer bridge.** For `(O4c)/LOC2` the Cauchy-min constant is absorbed into the prefactor `A_0` in the `p=2` step; replacing the (valid) upper bound `4/(3R)` by either `4/(3R)` with no sharpness claim or the proven `13/(10R)` leaves every exponent, torus-split power, and conditional conclusion unchanged. The exact sharp uniform constant remains `OPEN`; the field should not quote `4/(3R)` as sharp.

## 1. Normalization and the erratum

Let `D_R={|z|<R}` and `D_R^2` its bidisc. For `f` holomorphic on `D_R^2` with `|f_{z_1}|,|f_{z_2}|≤M`, set `g(ζ)=f(Rζ_1,Rζ_2)`. Then `∂_{ζ_j}g=R ∂_{z_j}f` and `∂_{ζ_1}∂_{ζ_2}g=R^2 ∂_{z_1}∂_{z_2}f`; hence the sharp uniform constant satisfies `C(R,M)=(M/R)C(1,1)`. Work at `R=M=1`.

The one-variable Schwarz-Pick bound at `z_2=1/2` gives `|f_{z_1z_2}(z_1,z_2)|≤4/3` on `|z_j|≤1/2`. The upper endpoint `4/3` was known to be non-admissible: equality in both slices would make `∂_1 f(a,·)` and `∂_2 f(·,b)` disk automorphisms, whose derivatives exceed `4/3` near the boundary (`3` at `w=1` for `a=1/2`), contradicting the uniform two-variable Schwarz-Pick bound on the other partial derivative. The erroneous sharpness candidate in the monotone-forcing report is exactly this violation: for `g(w)=(1/2-w)/(1-w/2)`, `g'(w)=(-3/4)/(1-w/2)^2`, so `|g'(1)|=3`; with `f(z_1,z_2)=z_1g(z_2)`, `∂_2 f=z_1g'(z_2)` has modulus approaching `3` at `(z_1,z_2)→(1,1)`. Thus `f` is not in the admissible bidisc-potential class (`|∂_2f|≤1` fails).

## 2. Theorem 1 (strict upper bound `13/10`; `PROVED`)

**Theorem.** Let `f∈Hol(D^2)` with `|∂_1f|≤1`, `|∂_2f|≤1` on `D^2`. Then for all `|z_1|,|z_2|≤1/2`,
```
|∂_1∂_2 f(z_1,z_2)| < 13/10.
```

**Proof.** By the maximum modulus principle applied successively in `z_1` and `z_2`, it suffices to bound boundary points `|z_1|=|z_2|=1/2`. Rotating variables (which preserves the partial-derivative bounds) reduces to `z=(1/2,1/2)`. Multiplying `f` by a unimodular phase makes `T:=|∂_1∂_2 f(1/2,1/2)|` real nonnegative; it suffices to show `T<13/10`.

Define `h(z_1)=∂_2 f(z_1,1/2)` on `D`. Then `|h|≤1` and `h'(z_1)=∂_1∂_2 f(z_1,1/2)`. For each fixed `|z_1|<1`, the function `z_2↦∂_1 f(z_1,z_2)` maps `D` into the closed unit disk; Schwarz-Pick at `z_2=1/2` gives
```
|h'(z_1)| = |∂_2∂_1 f(z_1,1/2)|
          ≤ (1 - |∂_1 f(z_1,1/2)|^2)/(1 - 1/4) ≤ 4/3.
```
Let `g(z)=h'(z)/(4/3)`, so `g:D→\overline D` is holomorphic and `g(a)=t:=3T/4` with `a=1/2`. (First `T≤4/3` by the displayed Schwarz-Pick bound. If `T=4/3`, then `|g|` attains its maximum `1` at the interior point `a`, so `g` is constant of modulus `1`; then `h'` is a nonzero constant of modulus `4/3`, contradicting `|h|≤1` on `D` since a nonzero affine function on `D` with slope `c` has sup on `D` at least `|c|>1`. Hence `T<4/3` and `t<1`.)

Assume for contradiction `T≥13/10`, so `t≥39/40`. For real `z∈(-1,1)` put `r(z)=|(z-a)/(1-az)|`. Schwarz-Pick for `g` states
```
|(g(z)-t)/(1-t g(z))| ≤ r(z).
```
For `0≤r<t<1`, the pseudohyperbolic disk `{w: |(w-t)/(1-tw)|≤r}` is the Euclidean disk with center `t(1-r^2)/(1-t^2r^2)` and radius `r(1-t^2)/(1-t^2r^2)`; hence
```
Re g(z) ≥ (t-r)/(1-tr)      whenever r(z)=r<t.
```
Put `z_+(r)=(a+r)/(1+ar)` and `z_-(r)=(a-r)/(1-ar)` for `0≤r≤t`; these are real, lie in `(-1,1)` for `t<1`, and satisfy `r(z_±(r))=r`, `z_-(r)<a<z_+(r)`. Since `z_+'(r)=(1-a^2)/(1+ar)^2` and `-z_-'(r)=(1-a^2)/(1-ar)^2`, integrating `h'=(4/3)g` along the real interval gives
```
Re(h(z_+(t))-h(z_-(t)))
 = (4/3)∫_0^t Re g(z_+(r)) z_+'(r) dr
   + (4/3)∫_0^t Re g(z_-(r)) (-z_-'(r)) dr
 ≥ (4/3)∫_0^t (t-r)/(1-tr)·(1-a^2)[(1+ar)^{-2}+(1-ar)^{-2}] dr =: I(t).
```
With `a=1/2`, `(1-a^2)=3/4`, so `(4/3)(3/4)=1` and
```
I(t)=∫_0^t [(t-r)/(1-tr)]·[(1+r/2)^{-2}+(1-r/2)^{-2}] dr.
```
For fixed `r∈[0,1)`, the integrand ratio `(t-r)/(1-tr)` is increasing in `t` (`∂_t=(1-r^2)/(1-tr)^2>0`); hence for `t≥39/40`, positivity gives `I(t)≥I(39/40)`.

Set `S(r)=(1+r/2)^{-2}+(1-r/2)^{-2}` (increasing on `[0,1)`) and `q(r)=(t-r)/(1-tr)` (decreasing for `t<1`). On each of `N=30` equal subintervals `[r_i,r_{i+1}]` of `[0,39/40]`, `S(r)q(r)≥S(r_i)q(r_{i+1})`. Therefore, by exact rational arithmetic,
```
I(39/40) ≥ Σ_{i=0}^{29} (39/1200) S(39i/1200) q(39(i+1)/1200)
          = 2.033511192785729... > 2.
```
On the other hand `|h(z_±(t))|≤1` implies `Re(h(z_+(t))-h(z_-(t)))≤|h(z_+(t))-h(z_-(t))|≤2`. Contradiction. Thus `T<13/10` for every admissible `f` and every point of the closed half-bidisc. Compactness (fixing `f(0)=0`, Montel's theorem on the uniformly Lipschitz family `|∂_j f|≤1`) gives attainability of the supremum and hence `C<13/10`. ∎

## 3. Theorem 2 (certified lower bound; `PROVED` certified computation)

Let `f_0(z_1,z_2)` be the symmetric real polynomial
```
f_0 = Σ_{0≤m≤n≤4} a_{mn}(z_1^m z_2^n + z_1^n z_2^m)  (one copy when m=n),
```
with exact coefficients `a_{mn}` (denominators 100000):
```
(0,1):-20588  (0,2): 3054  (0,3): -400  (0,4):  178
(1,1): 85583  (1,2): 6365  (1,3): -345  (1,4):   42
(2,2):  4061  (2,3):  550  (2,4): -347
(3,3):   646  (3,4):  -42  (4,4):  243
```
(all divided by 100000; zero constant term omitted). Let `G(θ_1,θ_2)=∂_1 f_0(e^{iθ_1},e^{iθ_2})`. Exact rational arithmetic gives:

- `F_0(1/2,1/2)=∂_1∂_2 f_0(1/2,1/2)=822153/800000=1.02769125`.
- `G` has 20 Fourier modes `B_{pq}` (`G(z_1,z_2)=Σ_{p≤3,q≤4} B_{pq} z_1^p z_2^q`); its exact angle-Lipschitz constants are
  `L_1=Σ|pB_{pq}|=0.50876`, `L_2=Σ|qB_{pq}|=1.52555`, `L_1+L_2=2.03431`.
- On the `512×512` equal torus grid, `max_grid|G|=1.0040679319188466`. Any torus point is within angle distance `π/512` in each coordinate of a grid point, so
  `sup_{T^2}|G| ≤ max_grid|G| + (L_1+L_2)π/512 + 10^{-9} = 1.0165503027452611`.
  (The `10^{-9}` margin conservatively dominates double-precision evaluation and trigonometric rounding.)
- By symmetry `∂_2 f_0(z_1,z_2)=G(θ_2,θ_1)`, so `sup|∂_2 f_0|=sup|∂_1 f_0|`.
- Scale `f_s=f_0/1.0165503027452611`. Then `|∂_j f_s|≤1` on the bidisc and
  `∂_1∂_2 f_s(1/2,1/2) = 1.02769125/1.0165503027452611 = 1.0109595631663795 > 1.0109`.

Hence `C ≥ 1.0109595`. Combined with Theorem 1: `1.0109 < C < 1.3`.

**Numerical context only (`NUMERICAL`, not used in the theorem):** unrounded barrier-optimized degree-4 and degree-5 polynomials evaluated on finer grids have raw feasible ratios `≈1.0235` and `≈1.0260`; these are not certified bounds and do not determine the sharp constant.

## 4. Consumer consequences for `(O4c)/LOC2` and status

- The valid input inequality in `(LOC2*)⇒(O4c)` is `|∂_1∂_2 f(z)|≤(M/R)e^{-(δ/2)T}` on `D_{R/2}`. Both `4/(3R)` (as an **upper bound only**) and `13/(10R)` suffice; the constant is absorbed into `A_0`, leaving all exponents and the `463` monomial/torus-split conclusions unchanged.
- **Retraction to propagate:** no public or internal consumer should cite `4/(3R)` as the sharp uniform `D_{R/2}` constant, nor cite the Blaschke extremal `z_1g(z_2)` as admissible. The origin constant `min(M_1,M_2)/R` is sharp and unaffected; the tree exponent `δ/2` is unaffected.
- The exact sharp uniform constant in `(1.0109,1.3)` and the actual-Wilson targets `(O4c)/(LOC2*)`, `c_2^∞=B_L`, history independence, `B_eff≤B_L`, `B_eff=B_L`, `(SI+)`, literal L10/`(E1)`, Smith `E`, and mass gap remain `OPEN`.

## 5. Reproducibility

From the report directory run `python3 checks.py` (pure Python 3 stdlib, deterministic, no network, no external reads). It asserts and prints:
- Section A: exact rational `F_0=822153/800000`, exact `L_1,L_2`, `512×512` grid certificate, certified scaled lower bound `1.0109595>1.01`;
- Section B: exact rational lower bound for `I(39/40)` (`2.033511...>2`) proving the `13/10` upper threshold;
- Section C: exact Blaschke values `|g'(1)|=3` (erratum), `|g'(1/2)|=4/3` (one-slice bound), and the origin witness `f=z_1z_2`.
Output ends with `SUMMARY PASS (A,B,C all asserted)`.

## 6. Exact labels

`PROVED`: Theorem 1 (`C<13/10`), normalized scaling formula, origin sharpness at `1/R`, tree-exponent invariance; deterministic analytic proof. `PROVED` (certified finite computation): Theorem 2 lower bound `C≥1.0109595>1.01` from the explicit rational polynomial and `512×512` grid plus exact Lipschitz constant. `ERRATUM`: monotone-forcing/coboundary-stability report §5 sharpness claim and interval-resolution sentence for `4/(3R)`; restore `4/(3R)` to upper-bound-only status. `COUNTEREXAMPLE` (to the proposed sharpness): `f(z_1,z_2)=z_1g(z_2)` violates `|∂_2 f|≤M` with boundary value `3M`. `NUMERICAL`: finer-grid degree-4/5 ratios `≈1.0235,1.0260`; not part of any proof. `OPEN`: exact sharp uniform `D_{R/2}` constant; actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, complex-`B` print-only reading, `c_2^∞=B_L`, history independence, `B_eff≤B_L`/`B_eff=B_L`, `(SI+)`, literal L10/`(E1)`, Smith `E`, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
