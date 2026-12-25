# State-dependent weighted forcing for moving CFN: exact shifted coordinate, explicit constant, and a non-Dini strict separator

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (state-dependent weighted-forcing CFN; `PROVED`, abstract Banach-chart difference equation).** Under the bounded leading primitive `(M0)`, one-step expansion with a state-dependent coefficient forcing `ε_k(δ)`, `(M1^st)`, contracting tail `(M2)`, a bounded un-normalized moving coboundary `(M3)` for `c_k` alone with coefficient `B`, and the pathwise weighted-forcing hypothesis `(H-wt-st)` `S_0=0`, `S_{k+1}=S_k−ε_k(δ_k)/u_k`, `sup_{0≤k≤N}|S_k|≤F_w`, the coordinate `w_k:=u_k+α_k+a_k(δ_k)/u_k−S_k` satisfies
     `w_{k+1}=w_k−A−B/w_k+e_k^w`, `|e_k^w|≤C_w w_k^{-2}(1+\log w_k)^M`,
     with `Δ_0=E+C_a`, `D_0=C_a+C_c`, `K_w=A+2E+C_c/U_*+2F_w+C_rU_*^{-2}(1+\log U_*)^M`,
     `C_{v,0}=4[2D_0K_w+4|B|(K_w+Δ_0)+2^M(C_r+2C_θ)]`, `C_w=4C_{v,0}(1+\log(3/2))^M+2|B|F_w`, under the explicit threshold and margin below. No sign condition is imposed on `ε_k` or `S_k`; `ε_k` may depend on the state `δ`. Scalar weighted forcing is the special case `ε_k(δ)≡ε_k`.
  2. **Theorem 2 (sharp non-Dini separator; `PROVED` model-class theorem + `COUNTEREXAMPLE` to any moving-coboundary converse).** Let `F(δ)=δ/2` on `B_1`, `c_k^0≡0`, and let `g` be the continuous even piecewise-linear function with `g(2^{-n})=1/(n+1)`, `g(0)=0`. Then along every tube orbit whose step decrement is `≥A/2`, the state-dependent forcing `ε_k(δ)=g(δ)` has uniformly bounded weighted sums `|S_k|≤4/A` (`F_w=4/A`), uniformly in depth, terminal coupling and `δ_0∈[-1,1]`; hence Theorem 1 applies and gives an exact linear fixed-coefficient coordinate `w_k=u_k−S_k`, `w_{k+1}=w_k−A`, with `C_w=0` when `B=0`. Nevertheless the total coefficient `c_k^\mathrm{tot}(δ)=g(δ)` admits **no** bounded moving coboundary for any `B`, even with the `O(u_k^{-1}(1+\log u_k)^M)` tolerance. Thus state-dependent weighted forcing is strictly weaker than the Dini/moving-coboundary class, while still yielding the coarse/normal-form coordinate.
  3. **Threshold hygiene erratum (`ERRATUM`, non-load-bearing).** The inherited moving-CFN thresholds written as `U_*≥max(1,…)` only guarantee `w≥3/4`; the conversion `1+\log v≤(1+\log(3/2))(1+\log w)` used in the `C_w` bound requires `w≥1` because `\log w<0` for `w<1`. Adding `U_*≥2` (so `w≥3/2≥1`) repairs this without changing any constant. This applies to Theorem 1 here and to the scalar weighted-forcing theorem it generalizes.
  4. **Scope.** All unconditional statements are exact abstract difference-equation/model-class theorems. Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^{32}`, bounded moving coboundary, `B_eff≤B_L`/`=B_L`, literal physical `(E1)`, transient centering, and the mass gap remain **`OPEN`**. The isolated actual-Wilson weighted/coboundary leaf `ML_W` is untouched.
- **Constants.** Inherited rational core: `γ_2=c_*/c_G^2=51/121`, `B_L/A_L=17/(11π²)`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. New constants: `Δ_0`, `D_0`, `K_w`, `C_{v,0}`, `C_w` as displayed; rational test point `(A,B,E,C_a,C_c,C_θ,C_r,F_w,U_*)=(1,1/50,1/50,1/20,1/10,1/20,1/50,1/20,10)`, `M=0` gives `K_w=5751/5000`, `C_{v,0}=140669/62500`, `C_w=562801/62500`. Separator: `A=4`, `U_*=16`, `F_w=1`, `C_w=0`, `w` linear with decrement `4`.
- **Files.** `REPORT.md`; `CLAIM.md`; `checks.py`; `checks.log` (**131 PASS / 0 FAIL**, pure Python 3 stdlib `fractions`/`math`, deterministic, reads no files).
- **One-line public summary.** A signed state-dependent forcing with bounded *weighted* orbit sum is absorbed into a moving-CFN coordinate with explicit constant, and a continuous non-Dini stationary forcing with uniformly bounded weighted sums but no bounded moving coboundary proves the weighted class is strictly larger than the Dini/moving-coboundary class.
- **Opening exploited.** The scalar weighted-forcing theorem of the multi-scale seed corpus absorbed only a scalar sequence `ε_k`; the Dini-modulus scalar-reduction theorem and its non-Dini counterexample treated only the unweighted coboundary equation; the scout map's residual attack explicitly left signed/state-dependent weighted forcing open. This note extends the weighted-forcing coordinate to state-dependent forcing, proves the exact identity and constant, and separates it sharply from bounded moving coboundaries at the non-Dini boundary.
- **Ledger item moved.** `C12-L4`: abstract weighted-forcing clause extended from scalar forcing to signed state-dependent orbitwise weighted forcing (`PROVED`, explicit `C_w`), with a new sharp strict-inclusion separator (`PROVED`/`COUNTEREXAMPLE`, model class); `C12-L5`: threshold-hygiene erratum `U_*≥2`. Actual-Wilson `ML_W`/`(SI+)`/`B_eff`/`(E1)` remain `OPEN`; no toy-to-Wilson promotion.

## 1. Setting and position relative to the seed corpus

Work on a finite tube `0≤k≤N` in a real Banach space `E` with closed ball `B_r`, `A>0`, `B∈R`, `M≥0`, `0<ρ<1`, and `u_k≥U_*`. The one-step recursion is `u_{k+1}=u_k−β_{k+1}`. We assume:

- **(M0) Bounded leading primitive.** `b_k=A+η_k`, `α_0=0`, `α_{k+1}−α_k=η_k`, `sup_k|α_k|≤E<∞`.
- **(M1^st) One-step expansion with state-dependent forcing.** There are functions `c_k,ε_k:B_r→R` with `C_c:=sup_k sup_{B_r}|c_k|<∞`, and
  ```
  β_{k+1}=A+η_k+[c_k(δ_k)+ε_k(δ_k)]/u_k+r_k,   |r_k|≤C_r u_k^{-2}(1+\log u_k)^M.
  ```
  No sign, monotonicity, or scalar-only restriction is placed on `ε_k`.
- **(M2) Tail dynamics.** `δ_0∈B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`.
- **(M3) Bounded moving coboundary for `c_k` alone.** There are `a_k:B_r→R`, `θ_k:B_r→R`, `B∈R` with `sup_k sup_{B_r}|a_k|≤C_a<∞` and
  ```
  a_{k+1}(F_kδ+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ),   |θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M.
  ```
  No normalization of `a_k(0)` is imposed (the repaired normalization of the seed corpus is inherited).
- **(H-wt-st) State-dependent orbitwise weighted forcing.** Define along the tube orbit `S_0=0`, `S_{k+1}=S_k−ε_k(δ_k)/u_k`; assume `sup_{0≤k≤N}|S_k|≤F_w<∞`.

Equivalently, `(M1^st)` splits `c_k^\mathrm{tot}=c_k+ε_k`: `c_k` is handled by the bounded moving coboundary `(M3)`, while the state-dependent forcing `ε_k(δ_k)` is handled only through its weighted accumulated sum `S_k`. The scalar weighted-forcing theorem of the seed corpus is the special case where `ε_k` does not depend on `δ`.

## 2. Theorem 1 - state-dependent weighted-forcing CFN

Assume `(M0)`, `(M1^st)`, `(M2)`, `(M3)`, `(H-wt-st)`. Put
```
Δ_0 := E+C_a,   D_0 := C_a+C_c,
K_w := A+2E+C_c/U_*+2F_w+C_r U_*^{-2}(1+\log U_*)^M,
C_{v,0} := 4[ 2D_0K_w + 4|B|(K_w+Δ_0) + 2^M(C_r+2C_θ) ],
C_w := 4 C_{v,0}(1+\log(3/2))^M + 2|B|F_w.
```
Assume
```
U_* ≥ max(2, 4E, 4C_a, 4Δ_0, 4(Δ_0+F_w), 4F_w, 3A, 2K_w)
2E + C_c/U_* + 2F_w + C_r U_*^{-2}(1+\log U_*)^M ≤ A/2.
```
Then for every `0≤k<N`, with `a_k:=a_k(δ_k)`, `c_k:=c_k(δ_k)`, `ε_k:=ε_k(δ_k)`, `θ_k:=θ_k(δ_k)`, `v_k:=u_k+α_k+a_k/u_k`, `w_k:=v_k−S_k`:
```
u_k/2 ≤ w_k,   |w_k−u_k|≤Δ_0+F_w,   v_k=w_k+S_k,   |v_k−w_k|≤F_w,   w_k/2≤v_k≤3w_k/2,
u_{k+1}≥u_k/2,   |u_k−u_{k+1}|≤K_w,
w_{k+1}=w_k−A−B/w_k+e_k^w,   |e_k^w|≤C_w w_k^{-2}(1+\log w_k)^M.
```

**Proof.** Write `β_{k+1}=A+η_k+(c_k+ε_k)/u_k+r_k`. From `(M3)`, `a_{k+1}=a_k+c_k−B+θ_k`. Substituting `u_{k+1}−u_k=−β_{k+1}`, `α_{k+1}−α_k=η_k`, and the coboundary into `v_{k+1}−v_k` yields the exact identity
```
v_{k+1}−v_k = −A−B/v_k + e_k^0 − ε_k/u_k,
e_k^0 := B(1/v_k−1/u_{k+1}) + (a_k+c_k)(1/u_{k+1}−1/u_k) + θ_k/u_{k+1} − r_k.   (2.1)
```
Since `w_k=v_k−S_k` and `S_{k+1}−S_k=−ε_k/u_k`, the forcing term cancels in `w_{k+1}−w_k`:
```
w_{k+1}−w_k = v_{k+1}−v_k + ε_k/u_k = −A−B/v_k+e_k^0.
```
Using `1/w_k−1/v_k=S_k/(w_kv_k)` gives
```
w_{k+1}=w_k−A−B/w_k+e_k^w,
e_k^w = e_k^0 + B S_k/(w_kv_k).   (2.2)
```
Identity (2.1)-(2.2) was checked over `Q` on three independent signed rational six-step orbits (`checks.py` S1); the unshifted `v` recursion fails whenever `ε_k≠0`, and the shift repairs it exactly.

For the bounds, the margin gives `β_{k+1}∈[A/2,K_w]` (because `|η_k|≤2E`, `|c_k|/u_k≤C_c/U_*`, `|ε_k|/u_k=|S_{k+1}−S_k|≤2F_w`, `|r_k|≤C_rU_*^{-2}(1+\log U_*)^M`). Threshold `U_*≥2K_w` and `u_k≥U_*` give `u_{k+1}≥u_k−K_w≥u_k/2`. Next `|v_k−u_k|≤|α_k|+|a_k|/u_k≤E+C_a/U_*≤Δ_0`, and `|w_k−u_k|≤Δ_0+F_w≤U_*/4≤u_k/4`; hence `w_k,v_k∈[3u_k/4,5u_k/4]`. Also `U_*≥4F_w` gives `w_k≥3u_k/4≥3F_w≥2F_w`, so `v_k=w_k+S_k∈[w_k/2,3w_k/2]`.

Now bound the terms of (2.1). On the tube `|1/u_{k+1}−1/u_k|=β_{k+1}/(u_ku_{k+1})≤2K_w/u_k^2`; `|1/v_k−1/u_{k+1}|=|u_{k+1}−v_k|/(v_ku_{k+1})≤(K_w+Δ_0)/((3u_k/4)(u_k/2))=(8/3)(K_w+Δ_0)/u_k^2≤4(K_w+Δ_0)/u_k^2`; `|θ_k|/u_{k+1}≤2C_θu_k^{-2}(1+\log u_k)^M`; `|r_k|≤C_ru_k^{-2}(1+\log u_k)^M`. Therefore
```
|e_k^0| ≤ [2D_0K_w+4|B|(K_w+Δ_0)]u_k^{-2} + (C_r+2C_θ)u_k^{-2}(1+\log u_k)^M.
```
Since `v_k≥3u_k/4` gives `u_k≤(4/3)v_k`, we have `u_k^{-2}≤(16/9)v_k^{-2}≤4v_k^{-2}` and `1+\log u_k≤1+\log(4v_k/3)≤2(1+\log v_k)` for `v_k≥1`. Thus
```
|e_k^0| ≤ C_{v,0} v_k^{-2}(1+\log v_k)^M.
```
Because `w_k≥2F_w`, `v_k∈[w_k/2,3w_k/2]`, so `v_k^{-2}≤4w_k^{-2}`; and since `w_k≥3U_*/4≥3/2≥1`, `1+\log v_k≤1+\log(3w_k/2)≤(1+\log(3/2))(1+\log w_k)` (the difference of the right and left sides is `\log(3/2)\log w_k≥0`). Hence
```
|e_k^0| ≤ 4C_{v,0}(1+\log(3/2))^M w_k^{-2}(1+\log w_k)^M.
```
Finally `|B S_k/(w_kv_k)|≤|B|F_w/(w_k·w_k/2)=2|B|F_w/w_k^2≤2|B|F_w w_k^{-2}(1+\log w_k)^M`. Adding gives (2.2) with `C_w`. ∎

**Uniqueness of `B`.** Inherited from `(M3)`: if `(a_k,θ_k,B)` and `(a'_k,θ'_k,B')` both satisfy `(M3)` for the same `c_k,F_k,Ψ_k`, then `h_k:=a'_k−a_k` is bounded; at `δ=0` using Lipschitz bounds of `a_k` (or the stated Lipschitz version of `(M3)`) one gets `h_{k+1}(0)−h_k(0)=(B−B')+O(u_k^{-1}(1+\log u_k)^M)`. Summing `N` terms along a tube with `u_k→∞` linearly (the Smith band `u_k≥h+(A/2)(N−k)`) gives `N(B−B')+O((\log N)^{M+1})` bounded, so `B=B'`. The forcing `ε_k` does not enter `B`: it is shifted, not absorbed into the coboundary coefficient.

**Corollary 1.1 (conditional transfer; `PROVED-CONDITIONAL` on the inherited Fatou/barrier lemmas).** Theorem 1 places the tube in the fixed-coefficient CFN recursion in `w` with remainder `C_w`. Replacing `C_v` by `C_w` in the seed normal-form transfer (and using `|w_k−u_k|≤Δ_0+F_w`) gives the same conditional conclusions: `B≤B_L` forward containment `T1`; `B=B_L` two-sided normal-form window `T2` with terminal error enlarged additively by `Δ_0+F_w`; `B>B_L` tube exit. Literal physical-coordinate `(E1)` with fixed `B` additionally requires pointwise centering `c_k(F^kδ_0)+ε_k(F^kδ_0)=B` along the exact-shooting orbit (or `δ_0=0` with vanishing forcing there); `T2` does not imply it.

## 3. Theorem 2 - non-Dini state-dependent forcing: bounded weighted sums without any bounded moving coboundary

Let `E=R`, `B_1=[-1,1]`, `F(δ)=δ/2` (`ρ=1/2`), `Ψ_k≡0`. Define `g:[-1,1]→[0,1]` even, piecewise linear on each `[2^{-(n+1)},2^{-n}]`, with
```
g(0)=0,   g(2^{-n})=1/(n+1)  (n≥0).
```
Then `g` is continuous, stationary, `0≤g≤1`, and `g` fails the Dini condition: `Σ_{n≥0}g(2^{-n})=Σ_{n≥0}1/(n+1)=∞`.

**Lemma 3.1 (uniform weighted orbit bound; `PROVED`).** For every `δ_0∈[-1,1]`, `|g(2^{-j}δ_0)|≤1/(j+1)` (`j≥0`). If `u_{k+1}=u_k−β_{k+1}` with `β_{k+1}≥A/2` and `u_j≥U_*` on `0≤j≤N`, then
```
|Σ_{j=0}^{N-1} g(2^{-j}δ_0)/u_j| ≤ Σ_{j=0}^{N-1} (1/(j+1)) / [(A/2)(N−j)]
 = (4/A) H_N/(N+1) ≤ 4/A,
```
where `H_N=Σ_{j=1}^N1/j` and we used the exact identity `Σ_{j=1}^{N}1/(j(N+1−j))=2H_N/(N+1)`. Hence `(H-wt-st)` holds with `F_w=4/A` uniformly in `N`, `δ_0`, and the terminal coupling.

*Proof.* For `0<|δ_0|≤1`, let `m≥j` satisfy `2^{-(m+1)}≤2^{-j}|δ_0|≤2^{-m}`; piecewise linear interpolation gives `g(2^{-j}δ_0)≤1/(m+1)≤1/(j+1)`. Since `β≥A/2`, `u_j≥u_N+(A/2)(N−j)≥(A/2)(N−j)` for `j≤N−1`. The harmonic identity follows by `1/[j(N+1−j)]=(1/(N+1))(1/j+1/(N+1−j))`; `H_N/(N+1)≤1`. ∎

**Proposition 3.2 (no bounded moving coboundary; `PROVED` model-class negative result).** The total coefficient `c_k^{tot}(δ):=g(δ)` (stationary, `b_k≡A`) admits no bounded moving coboundary for any `B`, even with tolerance `|θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M` in the depth-uniform sense: if bounded `A_k` solved `A_{k+1}(Fδ+Ψ_k(δ))−A_k(δ)=g(δ)−B+θ_k(δ)` for all admissible histories with `u_k≥U_*` uniformly, then evaluating along exact-shooting histories at fixed `k` (`u_k→∞`) forces `θ_k(δ)→0`; hence the exact equation `A_{k+1}(δ/2)−A_k(δ)=g(δ)−B` holds. At `δ=0`, `A_{k+1}(0)−A_k(0)=−B`; boundedness in `k` forces `B=0`. Put `h_k(δ):=A_k(δ)−A_k(0)`; then `h_k(0)=0` and `h_{k+1}(δ/2)−h_k(δ)=g(δ)`. Iterating from `k=0` at `δ=1` gives
```
h_N(2^{-N}) = h_0(1) + Σ_{j=0}^{N-1} g(2^{-j}) = h_0(1) + H_N → ∞,
```
contradicting the uniform bound `sup_k sup|h_k|≤2C_A<∞`. ∎

**Proposition 3.3 (weighted forcing nevertheless gives an exact linear CFN coordinate; `PROVED`).** Take `c_k^0≡0`, `a_k≡0`, `α_k≡0`, `b_k≡A`, `B=0`, `Ψ_k≡0`, `F(δ)=δ/2`, `r_k≡0`, `M=0`, and forcing `ε_k(δ)=g(δ)`. Then `(M0)`, `(M1^st)`, `(M2)`, `(M3)` hold trivially (`C_a=C_c=C_θ=C_r=0`) and `(H-wt-st)` holds with `F_w=4/A` by Lemma 3.1. Choose `A=4` (so `2F_w=2=A/2` exactly), `U_*=16≥max(2,4F_w,2K_w)` with `K_w=A+2F_w=6`, and `w_k=u_k−S_k`. Theorem 1 gives `C_{v,0}=C_w=0` and the exact identity
```
w_{k+1}=w_k−A,   i.e. w_N=w_0−4N,
```
verified exactly over `Q` on the rational tube orbit in `checks.py` S3 (`u_{k+1}=u_k−4−g(2^{-k})/u_k`, `u_0=56`, `N=8`, `w=u−S` linear; `|S_N|<4/A=1`). Since `w` is affine with coefficient `0=B≤B_L`, the coarse containment/pinning conclusions hold in `w`; raw physical `(E1)` still fails for `δ_0≠0` because `g(2^{-k}δ_0)>0` for every finite `k`.

**Corollary 3.4 (strict separation; `PROVED`/`COUNTEREXAMPLE`, model class).** The state-dependent stationary forcing `g(δ)` satisfies the weighted-forcing hypothesis uniformly (`F_w=4/A`) and is absorbed into an exact fixed-coefficient coordinate `w`, while the total coefficient `c_k^{tot}=g` has no bounded moving coboundary for any `B` (and fails the Dini test). Therefore
```
Dini/moving-coboundary class  ⊊  state-dependent weighted-forcing class,
```
strictly, even for continuous stationary state dependence. This sharpens the scalar weighted-versus-coboundary separation to state-dependent forcing and resolves the signed/state-dependent residual beyond the scalar weighted-forcing theorem.

**Relation to the Dini counterexample.** The non-Dini stationary coefficient `g` was first used to refute the unweighted scalar-reduction implication `b_k≡0 ⇒ bounded moving primitive`; here `g` is used as a forcing shifted by its accumulated *weighted* sum `S_k`, which is bounded because the weight `1/u_j` decays along the tube. The two conclusions are compatible: there is no bounded moving coboundary for `g`, yet there is an exact linear CFN coordinate `w=u−S` with `B=0`. Raw `(E1)` is not restored: it would require `g(2^{-k}δ_0)=0` at every fixed `k`.

## 4. Reproducibility

From the workspace root:
```
python3 the working archive report/checks.py > the working archive report/checks.log 2>&1
tail -1 the working archive report/checks.log   # SUMMARY PASS=131 FAIL=0
```
Sections: **S0** inherited constants (`γ_2=51/121`, `B_L/A_L`, `A_L(13)`, `B_L(13)`); **S1** exact `Q`-arithmetic verification of (2.1)-(2.2) on three independent signed rational orbits, including failure of the unshifted recurrence and nonvanishing forcing; **S2** exact threshold/margin/constant evaluation (`C_{v,0}=140669/62500`, `C_w=562801/62500` at the rational test point), an exact rational 4-step tube orbit with signed state-dependent forcing, and verification of every hypothesis and `|e_k^w|w_k^2≤C_w`; corruption tests for an underestimated `F_w` and a fabricated violation; **S3** exact harmonic identity, uniform weighted harmonic bound, the `A=4`, `N=8` non-Dini separator orbit with exact linear `w=u−S`, and divergence of the unweighted partial sums `H_N` for `B=0` and linear drift for `B=±1/4`; **S4** scalar special case and strict-separation/Dini-sum certificates; **S5** exact display of `C_{v,0},C_w`, `M=32` factor and signed-`S` check. All exact identities use `Fraction`; floating-point quantities are display/diagnostic only.

## 5. Scope, credits, ledger change

No external source was fetched or copied. Internal inputs are the C12 seed corpus and its errata (moving-coboundary CFN and two-scale/weighted-forcing theorems, scalar-reduction Dini theorem and non-Dini counterexample, sharpened `C_v` and dependent-decrease machinery). All statements above are abstract Banach-chart difference-equation theorems or explicitly stated model-class results on `[-1,1]`; none is an actual 4D SU(2) Wilson theorem or counterexample.

**Ledger status change.** `C12-L4` abstract weighted-forcing class: extended from scalar forcing to signed **state-dependent** orbitwise weighted forcing (`Theorem 1`, `PROVED`, explicit `C_w`), with a sharp strict-separation separator at the non-Dini boundary (`Theorem 2`, `PROVED`/`COUNTEREXAMPLE`, model class). `C12-L5`: threshold-hygiene erratum `U_*≥2` for the `\log w` conversion. `C12-L1` actual-Wilson `(SI+)`/`(SI+)_as^{32}`/bounded moving coboundary, `ML_W`, `B_eff≤B_L`/`=B_L`, physical `(E1)`, transient centering, and mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
