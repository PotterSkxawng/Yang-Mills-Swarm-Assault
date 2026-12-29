# Exact determinant-cascade residual loci and history-independence closure for `B_eff − B_L`

## Integrator card

- **Exact claims/labels.**
  1. **Exact compensation loci in pinned finite/local determinant cascades (`PROVED` exact algebra and certified rational intervals; `COUNTEREXAMPLE` model class only).** Let `B_eff(λ)=c_2^0+L/(1−λ)+Q/(1−λ)^2`. For the right-trivialized single-plaquette determinant cascade (`c_2^0=6725/18432`, `L_G=−6155/12288`, `Q_G=361/2048`), `B_A` has derivative `[L_G(1−λ)+2Q_G]/(1−λ)^3`, vertex `λ_v=1823/6155`, minimum `B_A(λ_v)=0.00901320561…<B_L`, and a unique root `λ_A*∈(1/2,3/4)` of `B_A(λ)=B_L(13)`: `λ_A*=0.567597159941568735028394717637…` certified to width `<10^-30`, algebraically the larger root of `Q_G s^2+L_G s+(c_2^0−B_L)=0`, `s=1/(1−λ_A*)=2.312658260673931865…`. For the two-plaquette ladder cascade (`L_2=−526394487606440275/15040469158768204722`, `Q_2=−1719934005744627665/360971259810436913328`, same `c_2^0`), `B_B'(λ)<0` on `[0,1)` and there is a unique root `λ_B*∈(1/2,3/4)` with `B_B(λ_B*)=B_L(13)`: `λ_B*=0.749495667188885096970873462170…` certified to width `<10^-30`, `s_B*=1/(1−λ_B*)=3.991946920750545585…`. The full-channel pinned determinant cascade (`c_2^0=1507/6144`, `L_det=−653/6144`, `Q_det=967/9216`, cubic channel `−967/4608` included) has `B_C(λ)≥281/1152>3/20>B_L(13)` for every `λ∈[0,1)`, residual `≥541/5760>0`, and no root. At both exact roots `λ_A*,λ_B*`, equality holds while `c_2^0>3/20>B_L(13)` ((R1) false) and feedback `Δ_fb=B_L−c_2^0<0` is nonzero ((R3) false): exact compensation inside pinned finite/local determinant models. The two reported pinned single-plaquette coefficient sets differ (`c_2^0` differs by `551/4608`, `L(S_W)` by `−19/192`, `Q=1/8` agrees); they are not to be mixed without a normalization lock.
  2. **Independent two-sided verification of the fixed-sequence weighted-Dini criterion, plus noise kernel (`PROVED`, scalar/abstract tail class; compatible with the concurrent campaign report, which proves the exact fixed-sequence and stronger relative-dyadic criteria).** For `h,A>0`, `N`-independent `c_j∈[0,1]`, `P_j=∏_{l<j}(1−c_l)`, `S_N:=Σ_{j=0}^{N−1}P_j/(h+A(N−j))`, every `N≥1` satisfies
     `(1/A) P_{N−1} ln(1+AN/(h+A)) ≤ S_N ≤ 3/A + (P_{⌊N/2⌋+1}/A)[1+ln(1+AN/(h+A))]`,
     hence `sup_N S_N<∞ ⇔ sup_{j≥0}P_j log(j+3)<∞`. This is an independent direct proof and check of the fixed-sequence criterion in the concurrent exact weighted-harmonic report; the triangular-profile scope correction there (for `u_j`-dependent `c_j^(N)`, weighted-Dini is not globally necessary and the relative-dyadic criterion replaces it) is adopted in Claim 3. Boundary `c_j=1/(j+2)` (`P_j=1/(j+1)`, `D≤1`, `Σc_j=∞`) is bounded; failure `P_j=1/log log(j+4)`, `c_j=1−P_{j+1}/P_j` has `Σc_j=∞`, `P_j log(j+2)→∞`, `S_N→∞`. With one-step noise `ε_j`, the exact formula `W_N=Δ_0S_N+Σ_{l<N−1}(ε_l/P_{l+1})T_{l+1,N}`, `T_{l+1,N}=Σ_{j=l+1}^{N−1}P_j/u_j`, gives the extra kernel condition `sup_N Σ_l(|ε_l|/P_{l+1})T_{l+1,N}<∞`; weighted-Dini alone does not control noise (inherited `p=1` counterexample).
  3. **Conditional closure map and minimal missing actual-Wilson lemma (`PROVED-CONDITIONAL` logic; actual-Wilson evaluation `OPEN`).** Under the accepted conditional bundle of C11-L1/C11-L2/C11-L3/C11-L5 plus `(SI+)` and tail contraction/relative-dyadic bound, `B_eff=c_2^∞=c_2^{loc}(V_∞)` with `V_∞=(I−M_0)^{-1}R_G` and the exact residual `Δ:=B_eff−B_L=(c_2^0−B_L)+L(V_∞)+Q(V_∞,V_∞)`. The value clause `B_eff=B_L` is equivalent to the single scalar matching identity `(M0): Δ=0` (containment to `(M≤): Δ≤0`); `(R1)∧(R3)` is sufficient only, not necessary (witnesses report-report re-verified). History splits into log-slope (`Σc_j=∞` suffices for homogeneous differences) and uniform `O_h(1)`: exact fixed-sequence weighted-Dini iff (concurrent report; independently checked here), relative-dyadic `sup_N R_N<∞` for general `N`-dependent survival arrays, and the noise kernel condition. No accepted C11 lemma evaluates `M_0,R_G,c_2^0,L,Q` for actual 4D Wilson or implies `(M0)` or a sign; the pinned determinant cascades realize both signs and exact zeros. Minimal missing actual-Wilson lemma: the single scalar identity `(M0)` (or inequality `(M≤)`), together with actual `(SI+)` and the actual tail relative-dyadic/capacity-contraction and noise bound.
- **Scope:** exact scalar/abstract tail calculus; exact rational algebra and certified rational-interval algebra in finite/local gauge-fixed SU(2) plaquette/ladder models with regulator `m^2=1`; conditional implication logic. **Not** a 4D SU(2) Wilson theorem or counterexample; no mass-gap or Clay claim; actual-Wilson `c_2^∞=B_L`, history independence, `B_eff=B_L`, `B_eff≤B_L`, `(SI+)`, `M_0,R_G`, `(O4c)` unconditional all remain `OPEN`.
- **Constants:** `B_L(13)=17/(3π^4)log 13=0.1492131059978967…` certified `149/1000<B_L(13)<3/20`; `c_*=17/(3π^4)=0.058173899443…`; `A_L(13)=0.952906917895…`; Model A: `c_2^0=6725/18432`, `L_G=−6155/12288`, `Q_G=361/2048`, `λ_v=1823/6155=0.29618196588…`, `B_A(λ_v)=0.00901320561…`, `λ_A*=0.5675971599415687…`; Model B: `L_2,Q_2` as above, `λ_B*=0.7494956671888850…`; Model C: `c_2^0=1507/6144`, `L_det=−653/6144`, `Q_det=967/9216`, `c_2^det=−25/18432`, `B_C(0)=281/1152`, residual lower bound `541/5760`; weighted-Dini test values `P_j log(j+2)` at `j=10^4` is `4.1482…`, at `j=10^6` is `5.2614…`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no file/network reads), `checks.log` (`SUMMARY PASS=64 FAIL=0 TOTAL=64`).
- **One-line public summary:** Pinned determinant cascades have exact algebraic `B_eff=B_L` compensation points (two unique roots, one no-root full-channel model), while the single scalar matching identity `(M0)` plus an orbit-level history bound remains the minimal missing actual-Wilson lemma.
- **Opening exploited:** the post-snapshot right-trivialized determinant-tail coefficients and cascade straddle; the full-channel pinned determinant cascade and its no-cancellation theorem; the corrected single-scalar residual and compensation witnesses; and, during the work, the concurrent exact weighted-harmonic report (fixed-sequence and relative-dyadic criteria). Result: exact root locus in both right-trivialized pinned determinant cascades and uniform positive residual in the full-channel pinned determinant cascade; independent two-sided fixed-sequence weighted-Dini proof/check and one-step-noise kernel formula; normalization-lock qualification; conditional minimal-missing-lemma map using the corrected history criterion. Ledger change for C11-L4: exact residual now includes certified pinned determinant compensation loci (two exact roots with both (R1),(R3) false) and the history clause is tied to the exact relative-dyadic criterion; actual-Wilson status unchanged at `OPEN` at `(M0)/(M≤)` plus actual `(SI+)` and tail relative-dyadic/capacity-contraction/noise inputs.

---

## 1. Independent two-sided bounds and noise kernel for the fixed-sequence weighted-Dini criterion

**Credit and scope note.** The exact fixed-sequence weighted-Dini iff `sup_N S_N<∞ ⇔ sup_j P_j log(j+2)<∞` and the stronger relative-dyadic criterion for arbitrary nonincreasing survival arrays (and the triangular-profile scope correction) are proved in the concurrent exact weighted-harmonic campaign report (companion proof report in this wave). The present subsection gives an independent direct two-sided proof of the fixed-sequence special case with different explicit constants, a different sharp failure sequence, and the exact noise-kernel formula; it is a compatibility cross-check, not a claim of priority over that report. In the closure synthesis (§3) the concurrent relative-dyadic theorem is the accepted general history criterion for `N`-dependent weights.

Use the scalar tail chart of the exact-shooting expansion: `u_j=h+A(N−j)` (`0≤j≤N−1`), `h>0`, `A>0` (in applications `A=A_L>0`). Let `c_j∈[0,1]` be independent of `N`, `P_0:=1`, `P_j:=∏_{l=0}^{j−1}(1−c_l)`, so `P_j` is nonincreasing and `0≤P_j≤1`. Define
```
S_N := Σ_{j=0}^{N−1} P_j / (h + A(N−j)).
```
For homogeneous history differences the exact recursion `Δ_{j+1}=(1−c_j)Δ_j` gives `Δ_j=P_jΔ_0`, hence the weighted log-Cesàro difference is `W_N=Δ_0S_N`.

### Theorem 1 (independent two-sided fixed-sequence bounds; `PROVED`)

Let `D:=sup_{j≥0} P_j log(j+3)` (natural log; replacing `log(j+3)` by `log(j+2)` changes only the `j=0` constant). For every `N≥1`,
```
(1/A) P_{N−1} ln(1 + AN/(h+A))  ≤  S_N  ≤  3/A + (P_{⌊N/2⌋+1}/A)[1 + ln(1 + AN/(h+A))].
```
Consequently
```
sup_{N≥1} S_N < ∞   ⇔   D < ∞.
```
*Proof.* **Lower bound.** Since `P_j≥P_{N−1}` for `0≤j≤N−1`,
`S_N ≥ P_{N−1} Σ_{m=1}^N 1/(h+Am)` after `m=N−j`. The function `x↦1/(h+Ax)` is decreasing, so `Σ_{m=1}^N 1/(h+Am) ≥ ∫_1^{N+1} dx/(h+Ax) = (1/A)ln((h+A(N+1))/(h+A)) ≥ (1/A)ln(1+AN/(h+A))`.

**Upper bound.** Put `J:=⌊N/2⌋`. For `0≤j≤J`, `P_j≤1` and `h+A(N−j) ≥ A(N−J) ≥ AN/2`, so this block contributes at most `(J+1)/(AN/2) ≤ (N/2+1)·2/(AN) ≤ 3/A`. For `J+1≤j≤N−1`, `P_j≤P_{J+1}`, so the block is at most
`P_{J+1} Σ_{j=J+1}^{N−1}1/(h+A(N−j)) = P_{J+1} Σ_{m=1}^{N−J−1}1/(h+Am)`.
Using `Σ_{m=1}^{M}1/(h+Am) ≤ 1/(h+A)+∫_1^M dx/(h+Ax) ≤ (1/A)[1+ln(1+AM/(h+A))]` with `M=N−J−1≤N/2`, this is at most `(P_{J+1}/A)[1+ln(1+AN/(2(h+A)))] ≤ (P_{J+1}/A)[1+ln(1+AN/(h+A))]`. This proves the displayed two-sided bound.

**Equivalence.** If `D<∞`, then `P_{J+1}ln(1+AN/(h+A))` is bounded uniformly in `N` because `ln(1+AN/(h+A)) = O_h(log(N+2)) = O_h(log(J+3))` with `J+1≍N/2`; thus `sup_N S_N ≤ (1/A)(3+O_h(1+D))<∞`. Conversely if `M:=sup_N S_N<∞`, the lower bound at `N=j+1` gives `P_j ln(1+A(j+1)/(h+A)) ≤ AM`. The ratio `ln(1+A(j+1)/(h+A))/log(j+3)` is positive and bounded below for all `j≥0`, so `P_j log(j+3)` is bounded. ∎

### Corollary 1.1 (uniform `O_h(1)` history independence; `PROVED` abstract tail class)

For homogeneous history differences (`ε_j=0` in `Δ_{j+1}=(1−c_j)Δ_j+ε_j`) with `N`-independent weights:
- logarithmic-slope history independence holds whenever `Σc_j=∞` (inherited sharp criterion);
- uniform `O_h(1)` history independence over all bounded initial differences holds **iff** weighted-Dini `D=sup_j P_j log(j+3)<∞` (this is the concurrent exact weighted-harmonic Corollary 2; the two-sided proof above is an independent verification with different constants).

Since `D<∞` forces `P_j→0` and hence `Σc_j=∞`, weighted-Dini is strictly stronger than total contraction. (If `Σc_j<∞`, then `P_j→P_∞>0` and `P_j log(j+3)→∞`.) For general `N`-dependent survival arrays `P_j^(N)` the correct orbit-level criterion is the concurrent relative-dyadic criterion `sup_N W_N<∞ ⇔ sup_N R_N<∞`, `R_N:=Σ_{k=0}^{⌊log_2 N⌋} P_{max(0,N−⌊N/2^k⌋)}^(N)`; in particular the triangular profile `c_j^(N)=γ/u_j^q` has `W_N→0` (`q<1`), `W_N→1/γ` (`q=1`, bounded while `P_{N/2}^(N)log N→∞`), and `W_N/S_N→1` (`q>1`). Hence weighted-Dini is not globally necessary once weights depend on `N`.

### Sharp examples for Theorem 1 (`PROVED`/`COUNTEREXAMPLE` scalar class)

- **Boundary with divergence.** Take `c_j=1/(j+2)`. Then `P_j=1/(j+1)` exactly (telescoping), `Σc_j=∞`, and `P_j log(j+3)=log(j+3)/(j+1) ≤ 1` because `log(1+x)≤x` with `x=j+2`. Thus `D≤1`, `S_N` is uniformly bounded (indeed `S_N=O(log N/N)` along this exact telescoping family and tends to `0`; numerically `S_1=1/2`, `S_10<1/2`, `S_100<1/5`), so uniform `O_h(1)` history independence holds at the boundary `P_j≍1/j`.
- **Failure of weighted-Dini under total contraction.** Let `P_j:=1/log log(j+4)` (`j≥0`, so `j+4≥4>e` and `log log(j+4)>0`) and `c_j:=1−P_{j+1}/P_j∈(0,1)`. Then `c_j ~ 1/[(j+4)\log(j+4)\log\log(j+4)]`, so `Σc_j=∞` by the integral test (and `P_j→0`), yet `P_j log(j+2)=log(j+2)/log log(j+4)→∞` (already `4.148…` at `j=10^4` and `5.261…` at `j=10^6`). The lower bound of Theorem 1 gives `S_N→∞` (certified lower bound `4.997…` at `N=10^6`, `8.116…` at `N=10^{12}`), so uniform `O_h(1)` history independence fails though total contraction holds.

### Corollary 1.2 (inhomogeneous noise; `PROVED` exact propagation)

With `ε_j` possibly nonzero, the exact solution of `Δ_{j+1}=(1−c_j)Δ_j+ε_j` is
```
Δ_j = P_jΔ_0 + Σ_{l=0}^{j−1}(P_j/P_{l+1})ε_l,
W_N := Σ_{j<N}Δ_j/u_j = Δ_0 S_N + Σ_{l=0}^{N−2}(ε_l/P_{l+1})T_{l+1,N},
T_{l+1,N} := Σ_{j=l+1}^{N−1}P_j/u_j.
```
(If `P_{l+1}=0`, then all `P_j=0` for `j≥l+1` and the `l`-term is defined as `0`.) Weighted-Dini controls only the homogeneous term `Δ_0S_N`; the noise term has the exact kernel condition `sup_N Σ_{l<N−1}(|ε_l|/P_{l+1})T_{l+1,N}<∞`. Since `P_j≤P_{l+1}` for `j≥l+1`, `T_{l+1,N}≤P_{l+1}U_{l+1,N}` with `U_{l+1,N}=Σ_{j=l+1}^{N−1}1/u_j`; a clean sufficient condition is `Σ_l η_l μ_l<∞` where `|ε_l|≤η_l` and `μ_l:=sup_{N>l}T_{l+1,N}/P_{l+1}`. Weighted-Dini alone does not imply it: the inherited critical example `c_j=1/(j+2)` (`P_j=1/(j+1)`, `D≤1`) with `ε_j=(j+2)^{-1}` gives a bounded slope shift `1/A` (see the prior noise-threshold report). The exact formula above is checked on rational data in `checks.py`.

---

## 2. Exact residual loci in pinned determinant cascades

The residual decomposition is `Δ(λ)=B_eff(λ)−B_L=(c_2^0−B_L)+Δ_fb(λ)`, with `B_L=B_L(13)=17/(3π^4)log 13∈(149/1000,3/20)` (certified below). In a scalar contraction cascade `R'=λR+G` (`|λ|<1`), a quadratic determinant tail `c_2^{loc}=c_2^0+L(V)+Q(V,V)` with scalar activity gives
```
B_eff(λ) = c_2^0 + L_G/(1−λ) + Q_G/(1−λ)^2,    t:=1/(1−λ)≥1.
```
The exact coefficient inputs are credited to the prior right-trivialized single/ladder and full-channel pinned determinant computations; their rational arithmetic has been re-verified here, and the new content is the exact residual/root locus analysis.

### 2.1 Certified constants

Using independent exact rational interval arithmetic (`atan` alternating series for `π`, positive `atanh` series for `log 13`):
```
π ∈ [3.1415926535897932384626433832…],  log 13 ∈ [2.5649493574615367360534874415…],
c_* = 17/(3π^4) ∈ [0.058173899443211232738532…],
B_L(13) ∈ [0.149213105997896701100399630053…] ⊂ (149/1000, 3/20).
```
All interval widths are `<10^{-40}` (strictly, the displayed constants are interval enclosures; `checks.py` verifies the exact rational inequalities on endpoints). Hence every sign comparison below is certified in exact rational arithmetic.

### 2.2 Model A: right-trivialized single plaquette - unique upward crossing

Coefficients: `c_2^0=6725/18432`, `L_G=−6155/12288`, `Q_G=361/2048`. Define
`B_A(λ):=c_2^0+L_G/(1−λ)+Q_G/(1−λ)^2`.
Exact values: `B_A(0)=1483/36864`, `B_A(1/4)=191/18432`, `B_A(1/2)=157/2304`, `B_A(3/4)=21779/18432`, `B_A(7/8)=140801/18432`; residual shifts `B_A(1/2)−c_2^0=−1823/6144`, `B_A(3/4)−c_2^0=+2509/3072`.

Derivative:
```
B_A'(λ) = [L_G(1−λ)+2Q_G]/(1−λ)^3,
```
which vanishes at `λ_v=1+2Q_G/L_G=1823/6155=0.29618196588…∈(0,1)`, negative on `[0,λ_v)` and positive on `(λ_v,1)`. The minimum is `B_A(λ_v)=c_2^0−L_G^2/(4Q_G)=0.00901320561…<149/1000<B_L(13)`. Since `B_A(0)=0.0402289…<B_L`, the residual is negative on `[0,λ_v]`; on `(λ_v,1)` `B_A` strictly increases to `+∞`, and `B_A(1/2)=157/2304<149/1000<B_L<3/20<21779/18432=B_A(3/4)`. Therefore there is a unique root `λ_A*∈(1/2,3/4)` of `B_A(λ)=B_L(13)`. Certified rational-interval bisection (190 steps, exact `Fraction`, interval `B_L`) gives
```
λ_A* ∈ [0.567597159941568735028394717637248576030344, same to 60 digits],
width ≈ 1.59×10^{-58} < 10^{-30},
λ_A* = 0.567597159941568735028394717637…,
s_A* = 1/(1−λ_A*) = 2.31265826067393186497523856899…
```
Algebraically, `s=1/(1−λ)` solves `Q_G s^2+L_G s+(c_2^0−B_L(13))=0`, whose larger root is
`s_A* = (−L_G+√(L_G^2−4Q_G(c_2^0−B_L)))/(2Q_G)` (discriminant positive at both interval ends, and `s_A*>1`; the other positive `s`-root is `<1`, corresponding to `λ<0`). Hence on `λ∈[0,1)`: `Δ_A(λ)<0` for `λ<λ_A*`, `Δ_A(λ_A*)=0`, `Δ_A(λ)>0` for `λ>λ_A*`.

At `λ_A*`, equality holds with both split clauses false:
`Δ_0:=c_2^0−B_L(13)>3/20−B_L(13)>0` (since `6725/18432>3/20`), and `Δ_fb:=B_L(13)−c_2^0<0` is nonzero; `Δ_0+Δ_fb=0`. Thus Model A gives an exact pinned compensation point where (R1) `c_2^0=B_L` fails, (R3) `Δ_fb=0` fails, and `B_eff=B_L` holds (`COUNTEREXAMPLE` to the displayed "iff (R1)&(R3)" inside this finite local model class; `PROVED` exact algebra in that class).

### 2.3 Model B: two-plaquette ladder - unique downward crossing

Coefficients: `c_2^0=6725/18432` (same pure local convention as Model A),
`L_2=−526394487606440275/15040469158768204722<0`, `Q_2=−1719934005744627665/360971259810436913328<0`.
Exact values match the pinned ladder table: `B_B(0)=15020623763457065926655/46204321255735924905984≈0.3250913`, `B_B(1/2)=12743085239324144378495/46204321255735924905984≈0.2757986`, `B_B(3/4)=6867098874646427235455/46204321255735924905984≈0.1486246`, `B_B(9/10)=−21328134750681716567425/46204321255735924905984≈−0.4616048`.
Derivative numerator:
`L_2(1−λ)+2Q_2<0` for every `λ∈[0,1)` because `L_2<0`, `1−λ>0` and `Q_2<0`. Hence `B_B` is strictly decreasing on `[0,1)`. Since `B_B(1/2)>3/20>B_L(13)` and `B_B(3/4)<149/1000<B_L(13)`, there is a unique root `λ_B*∈(1/2,3/4)` with `B_B(λ_B*)=B_L(13)`. Certified rational bisection gives
```
λ_B* = 0.749495667188885096970873462169992385330515… (width < 10^{-30}),
s_B* = 1/(1−λ_B*) = 3.9919469207505455852875268336…
```
Algebraically `s_B*` is the positive root `(−L_2−√(L_2^2−4Q_2(c_2^0−B_L)))/(2Q_2)` (since `Q_2<0`, the other root is negative). On `[0,1)`: `Δ_B(λ)>0` for `λ<λ_B*`, `Δ_B(λ_B*)=0`, `Δ_B(λ)<0` for `λ>λ_B*`. At `λ_B*`, again `Δ_0=c_2^0−B_L>0` and `Δ_fb=B_L−c_2^0<0` is nonzero, so (R1),(R3) both fail while equality holds.

Together Models A and B show that the two pinned right-trivialized determinant cascades (single plaquette vs two-plaquette ladder) have opposite residual shape (convex with an increasing crossing vs strictly decreasing crossing) yet each has a unique exact compensation point with the same pure mismatch and a negative determinant-generated feedback.

### 2.4 Model C: full-channel pinned determinant cascade - no root

The full-channel pinned single-plaquette determinant computation (including the cubic-vertex channel `E[V_3O_1]=−967/4608`) gives
```
c_2^0=1507/6144,   L_det=−653/6144,   Q_det=967/9216,
L_det=1909/18432+(−967/4608),   Q_det=967/9216,   c_2^det=L_det+Q_det=−25/18432.
```
For `B_C(λ)=c_2^0+L_det t+Q_det t^2` with `t=1/(1−λ)≥1`, derivative in `t` is `L_det+2Q_det t≥L_det+2Q_det=1909/18432>0`. Hence for all `λ∈[0,1)`,
```
B_C(λ) ≥ B_C(0)=281/1152 > 3/20 > B_L(13),
Δ_C(λ) ≥ 281/1152 − 3/20 = 541/5760 > 0.
```
There is no compensation point in `[0,1)`: this pinned determinant completion stays strictly above `B_L`. Thus no fixed sign or zero of `B_eff−B_L` follows from exact determinant-tail coefficients, Wick combinatorics, Hermiticity or contraction alone; Models A, B and C realize upward crossing, downward crossing and strict positivity in the finite local model class.

### 2.5 Normalization-lock qualification (two pinned single-plaquette coefficient sets)

The two pinned single-plaquette computations use different exact pure/determinant coefficient sets:
```
c_2^0:  right-trivialized multiplicative:  6725/18432
        full-channel Lie-algebra:           1507/6144   (difference 551/4608),
L(S_W): −205/384  vs  −167/384   (difference −19/192),
Q(S_W): 1/8 in both.
```
Both are internally consistent exact rational computations in their own stated coordinate/background conventions; we do not adjudicate the intended normalization. Consumers must not identify `c_2^0` across these two reports or combine `L_det=−653/6144` with `c_2^0=6725/18432`. Models A/B and Model C are therefore kept strictly separate above. This is a normalization-lock qualification for the pinned determinant ledger, not an arithmetic contradiction.

---

## 3. Cross-thread synthesis and minimal missing actual-Wilson lemma

Assume the compatible accepted lemmas of C11:
- C11-L1/L2 conditional bundle (uniform-in-background `(O4c)/(LOC2*)` or localized Lipschitz `c_2^{loc}`, complex-`B` holomorphy, `(W),(H),(A),(TL)`/`(B5′)` readings);
- C11-L3 finite Wick/tree localization (23 pairings/463 monomials) so that `c_2^{loc}(V)=c_2^0+L(V)+Q(V,V)` is well-defined and absolutely convergent with uniform bounds;
- C11-L5 tail dynamics `V_{j+1}=M_0V_j+R_G+E_j(V_j,g_j)`, capacity contraction or relative-dyadic/weighted-Dini decay, and `(SI+)` (where the concurrent exact weighted-harmonic report supplies the orbit-level `O_h(1)` criterion and the triangular-profile scope correction).

Then `V_∞=(I−M_0)^{-1}R_G`, `B_eff=c_2^∞=c_2^{loc}(V_∞)`, and the exact residual is
```
Δ := B_eff − B_L = (c_2^0−B_L) + L(V_∞) + Q(V_∞,V_∞).
```
The value clause is equivalent to the single scalar identity `(M0): Δ=0` (or `(M≤): Δ≤0` for containment). The split `(R1): c_2^0=B_L`, `(R3): L(V_∞)+Q(V_∞,V_∞)=0` is sufficient only: the exact witnesses report-report of the prior residual reports are re-verified, and Models A/B above give pinned determinant realizations of equality with both (R1),(R3) false. The history clause has two levels: (i) log-slope history independence follows from total contraction `Σc_j=∞` for homogeneous differences (inherited); (ii) uniform `O_h(1)` constant requires, for `N`-independent weights, weighted-Dini `sup_j P_j log(j+2)<∞` (concurrent exact weighted-harmonic Corollary 2; independently checked by Theorem 1 above), for general `N`-dependent survival arrays the relative-dyadic condition `sup_N R_N<∞` (concurrent Theorem 1), and with nonzero noise the exact kernel condition of Corollary 1.2 (inherited `p=1` shows weighted-Dini alone is insufficient).

**Minimal missing lemma for actual Wilson.** C11-L4 remains `OPEN` at:
1. the single scalar matching identity `(M0)` (or inequality `(M≤)`) for the actual 4D SU(2) Wilson coefficients `c_2^0`, `L`, `Q`, `M_0`, `R_G`;
2. actual `(SI+)` step homogeneity and actual tail capacity contraction or orbit-level relative-dyadic bound (with noise control) for the strong history-uniform statement.

No accepted C11 lemma evaluates the actual-Wilson objects in item 1 or implies `(M0)` or its sign; Models A/B/C show that exact local determinant data alone can realize either sign and exact zeros without fixing `Δ`. This is a conditional-logic scope statement and a finite/local model-class non-universality statement, not an actual-4D non-implication theorem. No actual 4D SU(2) Wilson closure, mass-gap theorem, or Clay claim is made.

---

## 4. Reproducibility and labels

From this report directory run `python3 checks.py` (pure Python 3 stdlib; deterministic; no file/network reads); it prints `checks.log` ending `SUMMARY PASS=64 FAIL=0 TOTAL=64`. Coverage:
- exact rational interval constants `π`, `log 13`, `c_*`, `A_L(13)`, `B_L(13)` and certified bracket `149/1000<B_L(13)<3/20`;
- Model C: channel identity `1909/18432−967/4608=−653/6144`, `Q_det=967/9216`, `c_2^det=−25/18432`, monotonicity `L_det+2Q_det=1909/18432>0`, minimum `281/1152`, residual lower bound `541/5760`, table spot values;
- Model A: all exact table values, vertex `1823/6155`, derivative sign, minimum `0.0090132…<149/1000`, certified root bracket `λ_A*` width `<10^-30`, discriminant positivity, quadratic `s`-bracket, and (R1)/(R3) failure at the root;
- Model B: exact ladder table values, strict monotonicity, certified root bracket `λ_B*` width `<10^-30`, discriminant positivity, quadratic `s`-bracket, and (R1)/(R3) failure at the root;
- normalization discrepancy exact differences `551/4608` and `−19/192`;
- Theorem 1 two-sided bounds checked in exact rational arithmetic with rational-log intervals on telescoping, geometric, zero, single-step, and pseudo-random rational sequences, plus noise-kernel inequality and exact noise-propagation formula;
- boundary sequence `c_j=1/(j+2)` telescoping and `D≤1`; failure sequence `P_j=1/log log(j+4)` with `0<c_j<1`, `P_j log(j+2)>4` at `10^4` and `>5` at `10^6`, lower bound `S_N>4` at `10^6` and `>8` at `10^{12}`, and numerical partial sums growing;
- residual minimality witnesses report-report exact.

**Labels (once, consolidated).** Theorem 1, Corollaries 1.1-1.2, exact rational algebra/interval enclosures, exact root brackets, and the finite-model compensation/no-root statements inside their stated classes are `PROVED`; the compensation/no-root non-universality across Models A/B/C is a `COUNTEREXAMPLE` in the finite/local model class to any universal sign/cancellation claim from local determinant data; the conditional master/residual implication chain is `PROVED-CONDITIONAL` on the named C11 inputs; actual 4D SU(2) Wilson `c_2^∞=B_L`, history independence, `B_eff=B_L`, `B_eff≤B_L`, `(SI+)`, `(O4c)` unconditional, Smith `E`, mass gap, and Clay are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
