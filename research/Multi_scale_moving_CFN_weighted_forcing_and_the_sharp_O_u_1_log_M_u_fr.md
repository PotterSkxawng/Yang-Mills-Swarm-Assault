# Multi-scale moving CFN, weighted forcing, and the sharp `O(u^{-1} log^M u)` frontier for literal L10 / `(E1)`

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (multi-scale moving CFN; `PROVED`, abstract algebra):** bounded leading-drift primitive `α_k` (`α_{k+1}−α_k=b_k−A`) and bounded coefficient-forcing primitive `σ_k` (`σ_{k+1}−σ_k=ε_k`) plus a bounded moving coboundary `a_k` for `c_k(δ)` are simultaneously absorbed by `v_k=u_k+α_k+(a_k(δ_k)+σ_k)/u_k`, giving one fixed-coefficient recursion `v_{k+1}=v_k−A−B/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+\log v_k)^M`, with explicit `C_v=4[2DK+4|B|(K+Δ)+2^M(C_r+2C_θ)]`, `D=C_a+C_c+F`, `Δ=E+C_a+F`, `K=A+2E+(C_c+2F)/U_*+C_r U_*^{-2}(1+\log U_*)^M`; `B` unique. It removes the one-loop lock `b_k≡A_L` and absorbs bounded coefficient forcing in one coordinate.
  2. **Theorem 2 (weighted-forcing multi-scale CFN; `PROVED`, abstract algebra):** bounded weighted forcing `|S_k|≤F_w`, `S_{k+1}=S_k−ε_k/u_k`, alone (without bounded partial sums of `ε_k`) is absorbed by `w_k=v_k^0−S_k`, with explicit `C_w=4C_{v,0}(1+\log(3/2))^M+2|B|F_w` and `C_{v,0}=4[2D_0K_w+4|B|(K_w+Δ_0)+2^M(C_r+2C_θ)]`, `D_0=C_a+C_c`, `Δ_0=E+C_a`, `K_w=A+2E+C_c/U_*+2F_w+C_rU_*^{-2}(1+\log U_*)^M`. It strictly contains the bounded-partial-sum scalar forcing of Theorem 1 and gives the sharp harmonic-convolution criterion `T_N^h(ε)=Σ_{m<N}ε_{N-1-m}/(h+A m)` bounded, up to fixed tube constants.
  3. **Proposition 3 (sharp `O(u^{-1}\log^M u)` frontier; `PROVED` algebra/counterexamples, `NUMERICAL` displays):** for a scalar coefficient perturbation of size `u^{-α}(1+\log u)^β`, pointwise `(E1)` absorption holds iff `α>1`, or `α=1, β≤M`; `α<1` fails for every finite `M`; `α=0` (including summable-in-step `2^{-k}`) fails at every fixed step along shooting. Coarse weighted summability is strictly weaker: `u^{-α}` is harmless for every `α>0`; step-index `(\log k)^{-p}` is harmless for `p≥1` (constant asymptotic shift at `p=1`) and fatal for `p<1`; coupling-dependent `(\log u)^{-p}` is harmless iff `p>1` (`p=1` gives `log log` divergence).
  4. **Proposition 4 (autonomy compatibility; `PROVED` abstract / `PROVED-CONDITIONAL` on the line-lock):** an autonomous one-step functional supplies a stationary bounded coboundary `a(δ)=−Σ_{n≥0}[c(F^nδ)−c(0)]`, so Theorem 1 holds with `C_a=‖ℓ‖r/(1−ρ)+‖Q‖r²/(1−ρ²)`, `C_θ=L_aC_ψ`; adding weighted scalar forcing keeps Theorem 2 valid. Autonomy is sufficient but not necessary for coarse conclusions.
  5. **Minimal missing actual-Wilson lemma `ML_W` (`OPEN`):** a uniform moving-coboundary/tube estimate for the actual scalar sequence `c_{2,k}(R_*^G+δ)` (or its weighted scalar weakening `|Σ_{k<N}(c_{2,k}(R_k^G)−B)/u_k|≤F`). Closing `ML_W` plus the coefficient comparison `B≤B_L`/`=B_L` would close the conditional coarse chain; raw pointwise `(E1)` still additionally needs transient centering `(T)`.
- **Scope:** abstract Banach-chart/difference-equation and exact model-class results; actual 4D SU(2) Wilson remaining `OPEN`.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`; `A_L=c_G\log L`, `B_L=c_*\log L`, `B_L/A_L=17/(11π²)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `C_v`, `C_w` as displayed; `M=32` route value.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (**38 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Two bounded multi-scale primitives and weighted forcing are absorbed into one fixed-coefficient moving CFN coordinate with explicit constants, and the `u^{-1}\log^M u` pointwise versus weighted-summability frontiers are sharp.
- **Opening exploited:** combined the two-scale moving-CFN mechanism (remove the `b_k≡A_L` lock via Smith's bounded primitive `α_k`, and move the tail coboundary `a_k`) with the bounded-accumulated-forcing shift `w=v−S`, the automatic state-coboundary/scalar reduction, and the sharpened `C_v` accounting.
- **Ledger item moved:** `C12-L4` - from `OPEN` to `PROVED` (abstract multi-scale/weighted-forcing theorem and sharp rate frontier), `PROVED-CONDITIONAL` (conditional chain), with actual-Wilson core isolated as `OPEN` lemma `ML_W`.

## 0. Bottom line

1. **Actual 4D SU(2) Wilson remains `OPEN`.** No actual-Wilson `(SI+)`, moving-coboundary estimate, printed-reading verification, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, existence, or mass gap is proved or refuted here. Every unconditional theorem below is an exact abstract difference-equation/Banach-chart theorem (`PROVED`), and every counterexample is an explicit model-class construction (`COUNTEREXAMPLE` in the stated model class only).
2. **C12-L4 is closed in its abstract/algebraic scope (`PROVED`).** The one-loop lock is not needed for the fixed-coefficient normal form; a bounded leading primitive `α_k`, a bounded moving tail coboundary `a_k`, and a bounded coefficient-forcing primitive `σ_k` compose without loss into one coordinate with an explicit `C_v`. A bounded weighted forcing sum is even more general and gives an explicit `C_w` with strict examples separating the classes.
3. **The `O(u^{-1}\log^M u)` estimate is sharp at two different strengths.** Pointwise coefficient tolerance `O(u^{-1}(1+\log u)^M)` is exactly the boundary for raw fixed-step `(E1)`/identical remainder exponent; coarse weighted forcing `Σ ε_k/u_k` is strictly weaker and admits `u^{-α}` for every `α>0`, `1/k^α` for every `α>0`, `(\log k)^{-p}` for `p≥1`, but not constant forcing, `p<1`, or coupling-dependent `(\log u)^{-1}`.
4. **Autonomy and forcing are compatible.** Autonomy yields the moving coboundary with an explicit `C_θ=L_aC_ψ` and no extra analytic estimate; weighted forcing then enters only through `C_w`. Neither replaces the unknown actual-Wilson estimate `ML_W` nor the transient condition for literal physical `(E1)`.

## 1. Setting, dictionary, inherited constants

Pinned dictionary (inherited, not re-derived here): `G=SU(2)` fundamental, odd block factor `L≥13` (`L=3` illustrative), `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}`, sign convention `β_{k+1}:=u_k−u_{k+1}`. Constants:
```
c_G = 11/(3π²),   c_* = 17/(3π⁴),   γ_2 = c_*/c_G² = 51/121,
A_L = c_G log L,   B_L = c_* log L,   B_L/A_L = 17/(11π²).
```
Values: `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. Smith's structural output `|B_n−A_L n|≤E`, `B_n=Σ_{j<n}b_j`, is used only as the named bounded-primitive input; it is not upgraded to an actual-Wilson proof. No normalization `a_k(0)=0` is imposed (the erratum is inherited).

Model-class targets: `(T1)` forward containment (`B≤B_L`), `(T2)` two-sided normal-form window (`B=B_L`), `(T3)` literal pointwise `(E1)` in physical `u` (additionally needs transient centering).

## 2. Main results

### 2.1 Theorem 1 - multi-scale moving CFN with leading and coefficient primitives (`PROVED`)

Let `E` be a real Banach space, `B_r` its closed `r`-ball, `A>0`, `B∈R`, `M≥0`, and `0<ρ<1`. Work on a finite tube `0≤k≤N` with `u_k≥U_*` and `δ_k=R_k−R_*^G∈B_r` for all `k≤N`. Assume:

- **(M0) Bounded leading primitive.** `b_k=A+η_k` and there are real `α_k` with `α_0=0`, `α_{k+1}−α_k=η_k`, `sup_k|α_k|≤E<∞`. (For Smith, `α_k=B_k−A_Lk`, `E` from Thm 4.24.)
- **(M1) One-step expansion with coefficient primitive.** There are scalar `ε_k` and `σ_k` with `σ_0=0`, `σ_{k+1}−σ_k=ε_k`, `sup_k|σ_k|≤F<∞`, and
  ```
  β_{k+1}=u_k−u_{k+1}=b_k+[c_k(δ_k)+ε_k]/u_k+r_k,
  |r_k|≤C_r u_k^{-2}(1+log u_k)^M,
  C_c:=sup_k sup_{B_r}|c_k|<∞.
  ```
- **(M2) Tail dynamics.** `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)` with `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`, `δ_0∈B_r`.
- **(M3) Bounded moving coboundary with tolerance.** There are `a_k:B_r→R`, `θ_k`, `sup_k sup_{B_r}|a_k|≤C_a<∞`, and
  ```
  a_{k+1}(F_kδ+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ),   |θ_k(δ)|≤C_θ u_k^{-1}(1+log u_k)^M.
  ```
  No value of `a_k(0)` is prescribed.

Define
```
Δ := E+C_a+F,      D := C_a+C_c+F,
K := A+2E+(C_c+2F)/U_* + C_r U_*^{-2}(1+log U_*)^M,
v_k := u_k + α_k + (a_k(δ_k)+σ_k)/u_k .
```
Assume the threshold and margin
```
U_* ≥ max(1, 4E, 4(C_a+F), 4Δ, 3A, 2K),
2E + (C_c+2F)/U_* + C_r U_*^{-2}(1+log U_*)^M ≤ A/2.
```
Then for every `0≤k<N`:
```
u_k/2 ≤ v_k ≤ 3u_k/2,   |v_k−u_k|≤Δ,   u_{k+1}≥u_k/2,
|u_k−u_{k+1}|≤K,
v_{k+1}=v_k−A−B/v_k+e_k,
|e_k|≤C_v v_k^{-2}(1+log v_k)^M,
C_v := 4[ 2DK + 4|B|(K+Δ) + 2^M(C_r+2C_θ) ].
```
Moreover `B` is unique (for fixed data in the stated class) whenever such a bounded coboundary exists.

**Proof.** Put `a_k:=a_k(δ_k)`, `c_k:=c_k(δ_k)`, `θ_k:=θ_k(δ_k)`. From the coboundary, `a_{k+1}=a_k+c_k−B+θ_k`. From the recursion and `α_{k+1}=α_k+η_k`, `σ_{k+1}=σ_k+ε_k`:
```
v_{k+1}−v_k
 = u_{k+1}−u_k + η_k + (a_{k+1}+σ_{k+1})/u_{k+1} − (a_k+σ_k)/u_k
 = −A − (c_k+ε_k)/u_k − r_k + (a_k+c_k−B+θ_k+σ_k+ε_k)/u_{k+1} − (a_k+σ_k)/u_k.
```
Since `σ_k+ε_k=σ_{k+1}`, collecting the `1/u_{k+1}` and `1/u_k` terms gives
```
e_k := v_{k+1}−v_k+A+B/v_k
     = (a_k+c_k+σ_{k+1})(1/u_{k+1}−1/u_k) + θ_k/u_{k+1} + B(1/v_k−1/u_{k+1}) − r_k.   (2.1)
```
(Identity (2.1) is checked over `Q` on three independent six-step rational orbits in `checks.py` S1.) Its terms are bounded as follows:
```
|a_k+c_k+σ_{k+1}| ≤ D,
|1/u_{k+1}−1/u_k| = |u_k−u_{k+1}|/(u_k u_{k+1}) ≤ 2K/u_k^2,
|1/v_k−1/u_{k+1}| = |u_{k+1}−v_k|/(v_k u_{k+1})
   ≤ (K+Δ)/((u_k/2)(u_k/2)) = 4(K+Δ)/u_k^2,
|θ_k|/u_{k+1} ≤ 2C_θ u_k^{-2}(1+log u_k)^M,
|r_k| ≤ C_r u_k^{-2}(1+log u_k)^M.
```
The comparability and step bounds used above are bootstrapped from `|v_k−u_k|≤E+(C_a+F)/u_k≤Δ` and `U_*≥max(1,4E,4(C_a+F),4Δ,3A,2K)`: `|v_k−u_k|≤U_*/2≤u_k/2`, and `|u_k−u_{k+1}|≤K≤U_*/2≤u_k/2` (using the margin for the lower bound; the upper bound is the definition of `K`). Hence
```
|e_k| ≤ [2DK+4|B|(K+Δ)] u_k^{-2} + (C_r+2C_θ)u_k^{-2}(1+log u_k)^M.
```
Because `v_k≥u_k/2`, we have `u_k≤2v_k`, `u_k^{-2}≤4v_k^{-2}`, and `1+log u_k≤1+log2+log v_k≤2(1+log v_k)`; thus `(1+log u_k)^M≤2^M(1+log v_k)^M` and the displayed `C_v` follows. For uniqueness, if `(a,θ,B)` and `(a',θ',B')` both solve (M3), then `h_k:=a'_k−a_k` is bounded by `2C_a` and, along the orbit,
`h_{k+1}−h_k=(B−B')+(θ'_k−θ_k)`; summing `N` terms gives `|B−B'|N≤2C_a+2C_θΣ_{k<N}u_k^{-1}(1+log u_k)^M`. Along the tube `u_k≥U_*+c(N−k)` for a fixed `c>0` (from `u_{k+1}≥u_k/2` and step decrease; inherited Smith band gives linear decrease), so `Σ_{k<N}u_k^{-1}(1+log u_k)^M=o(N)`; dividing by `N` and letting `N→∞` forces `B=B'`. ∎

**Remarks.** (i) `σ_k` may be any bounded primitive; in particular Smith's cumulative bound supplies `α_k` with `E` and no lock `b_k≡A`. (ii) The case `F=0` reduces to the two-scale theorem of earlier report with a differently packaged safe constant; the case `E=0`, `a=0`, `θ=0` and constant `ε_k` recovers the elementary CFN with a `B` shift. (iii) No `a_k(0)=0` normalization is used; periodic examples with `a_odd(0)=1/4` are admissible (checked in S5).

### 2.2 Theorem 2 - weighted-forcing extension and harmonic criterion (`PROVED` abstract)

Keep (M0), (M2), (M3) for `c_k` alone and replace (M1) by
```
β_{k+1}=A+η_k+[c_k(δ_k)+ε_k]/u_k+r_k,
```
where this time `ε_k` is an arbitrary scalar forcing sequence with weighted accumulated sum
```
S_0=0,   S_{k+1}=S_k−ε_k/u_k,   sup_k|S_k|≤F_w<∞.
```
Let `v_k^0:=u_k+α_k+a_k(δ_k)/u_k` (no `σ`), and define `w_k:=v_k^0−S_k`. Put
```
Δ_0 := E+C_a,   D_0:=C_a+C_c,
K_w := A+2E+C_c/U_* + 2F_w + C_r U_*^{-2}(1+log U_*)^M,
C_{v,0} := 4[ 2D_0K_w + 4|B|(K_w+Δ_0) + 2^M(C_r+2C_θ) ],
C_w := 4 C_{v,0}(1+log(3/2))^M + 2|B|F_w.
```
Assume `U_*≥max(1,4E,4C_a,4Δ_0,4(Δ_0+F_w),4F_w,3A,2K_w)` and the margin
`2E+C_c/U_*+2F_w+C_rU_*^{-2}(1+log U_*)^M≤A/2`. Then on any tube `u_k≥U_*`, `δ_k∈B_r`, `0≤k≤N`, one has `w_k≥u_k/2≥2F_w`, `v_k^0∈[w_k/2,3w_k/2]`, and
```
w_{k+1}=w_k−A−B/w_k+e_k^w,   |e_k^w|≤C_w w_k^{-2}(1+log w_k)^M,
v_k^0=w_k+S_k,   |v_k^0−w_k|≤F_w,   |v_k^0−u_k|≤Δ_0.
```
**Proof.** The identity (2.1) with `ε=0` gives
`v_{k+1}^0−v_k^0=−A−B/v_k^0+e_k^0−ε_k/u_k = −A−B/v_k^0+e_k^0+f_k` with `f_k:=−ε_k/u_k`. Subtracting `S_{k+1}=S_k+f_k` yields the exact weighted comparison identity
```
w_{k+1}=w_k−A−B/w_k+e_k^0+B S_k/(w_k v_k^0).        (2.2)
```
(Exact `Q`-check in `checks.py` S4.) Bounding `e_k^0` as in Theorem 1 with `σ=0`, `D_0=C_a+C_c`, `Δ_0=E+C_a`, and using `|f_k|≤2F_w` in the step bound gives `|e_k^0|≤C_{v,0}(v_k^0)^{-2}(1+log v_k^0)^M`. On `w_k≥2F_w`, `v_k^0∈[w_k/2,3w_k/2]`, so `(v_k^0)^{-2}≤4w_k^{-2}` and `(1+log v_k^0)^M≤(1+log(3/2))^M(1+log w_k)^M`, while `|B S_k/(w_k v_k^0)|≤2|B|F_w/w_k^2≤2|B|F_w w_k^{-2}(1+log w_k)^M`. Adding gives `C_w`. The comparability `w_k≥u_k/2` follows from `|v_k^0−u_k|≤Δ_0` and `|S_k|≤F_w` once `U_*≥2(Δ_0+F_w)`. ∎

**Corollary 2.1 (harmonic-convolution criterion; `PROVED-CONDITIONAL` on the standard normal-form tube comparability).** Along a tube where the forcing-shifted orbit is comparable to the linear decay `v_j^0≈h+A(N−j)` up to fixed constants (inherited normal-form barrier Lemmas 3.3-3.5), boundedness of `S_N=−Σ_{j<N}ε_j/u_j` is equivalent, up to fixed constants independent of `N`, to boundedness of
```
T_N^h(ε) := Σ_{m=0}^{N-1} ε_{N-1-m}/(h+A m).        (2.3)
```
Consequences (`PROVED` for the scalar sums):
- bounded partial sums `|Σ_{j<N}ε_j|≤M_E` imply `|T_N^h(ε)|≤2M_E/h` by summation by parts (sharp Abel constant `2M_E`, inherited);
- `ε_j=j^{-α}`, any `α>0`, and `ε_j=(log j)^{-p}`, any `p≥1`, give bounded `T_N^h`: split `m<N/2` and `m≥N/2`; at `p=1` the limit is a bounded constant shift `≈1/A`, at `p>1` it tends to zero;
- `ε_j=1` gives `T_N^h(ε)≈A^{-1}\log N` (fatal for every fixed window);
- `ε_j=(log j)^{-p}` with `0≤p<1` grows like `(log N)^{1-p}/A` (fatal);
- for coupling-dependent `ε_j=ω(u_j)` the criterion is `∫^∞ ω(v)/v dv<∞`; `ω(v)=v^{-α}` (`α>0`) and `(log v)^{-p}` (`p>1`) are harmless, while `ω=(log v)^{-1}` diverges like `log log V` and `ω=1/loglog v` diverges.

The `Q`-check S4 verifies the exact identity (2.2), the exact closed form `T_N^h(1/(j+1))=2H_N/(N+1)` at `N=20`, and the strict hierarchy `1/k` (bounded) vs `1` (log growth) vs `(\log k)^{-1/2}` (growth) vs `(\log k)^{-1}` (bounded) vs `(\log k)^{-2}` (bounded) at `N=100,500,2000`.

### 2.3 Proposition 3 - sharp `O(u^{-1}\log^M u)` frontier (`PROVED` algebra + model-class counterexamples)

Consider a scalar coefficient perturbation `ε_k=C u_k^{-α}(1+\log u_k)^\beta` (or step-index or fixed-step versions). Its contribution to the CFN residual `e_k` is `−ε_k/u_k`; absorption into `C_r u_k^{-2}(1+\log u_k)^M` requires exactly
```
|ε_k| u_k / (1+\log u_k)^M ≤ C_r,
```
i.e. the ratio `R=u^{1-α}(1+\log u)^{β-M}` bounded. Therefore, at fixed early step along shooting (`u_k→∞`):
- `α>1`: `R→0` for every fixed `β` (`PROVED`; eventually absorbed);
- `α=1, β≤M`: `R≤1` (`PROVED`; exact boundary `R≡1` at `β=M`);
- `α=1, β>M`: `R=(1+\log u)^{β-M}→∞` (`COUNTEREXAMPLE` at `M`-level; e.g. `β=33,M=32`: `R(10^{100})≈231.3`);
- `α<1`: `R=u^{1-α}(1+\log u)^{β-M}→∞` for every finite `M` (`COUNTEREXAMPLE`; `α=1/2,β=0,M=32` still has `R(10^{100})≈2.2×10^{-26}` but `R(10^{200})≈5.6×10^{14}>1`, so finite-`u` tests can mislead);
- `α=0`: `R=u(1+\log u)^{β-M}→∞` for every `M` and every fixed `k` with `ε_k≠0`, including `ε_k=2^{-k}` (`COUNTEREXAMPLE`; at `k=10,u=10^{100},M=32`, `log10 R≈21.34`).

By contrast, the coarse weighted criterion (2.3) is strictly weaker: `u^{-α}` is harmless for every `α>0` (the integral test gives convergence of `∫v^{-1-α}dv`), `(\log u)^{-p}` harmless iff `p>1`, and step-index `(\log k)^{-p}` harmless for `p≥1`. Hence the same perturbation can be coarse-harmless yet fail raw pointwise `(E1)`: `ε_k=1/k` or `(\log k)^{-2}` or `2^{-k}` are explicit examples. These are model-class witnesses, never actual-Wilson counterexamples.

### 2.4 Proposition 4 - autonomy and weighted forcing (`PROVED` abstract / `PROVED-CONDITIONAL` on line-lock)

Suppose the one-step functional is autonomous on the tube: `b_k≡A`, `F_k≡F`, `c_k≡c` with `c` bounded and `L_c:=Lip(c)<∞`, `F(0)=0`, `Lip(F)≤ρ<1`, `δ_{k+1}=Fδ_k+Ψ_k(δ_k)` with `sup‖Ψ_k‖≤C_ψ/u_k`. Define
```
B:=c(0),   a(δ):=−Σ_{n≥0}[c(F^nδ)−c(0)].
```
The series converges absolutely (`|c(F^nδ)−c(0)|≤L_c rρ^n`), `|a|≤C_a:=L_c r/(1−ρ)`, `Lip(a)≤L_a:=L_c/(1−ρ), and
```
a(Fδ)−a(δ)=c(δ)−c(0)=c(δ)−B.
```
Evaluating at `Fδ_k+Ψ_k(δ_k)` gives (M3) with `a_k≡a`, `θ_k(δ)=a(Fδ+Ψ_k(δ))−a(Fδ)`, `|θ_k|≤L_a C_ψ u_k^{-1}≤C_θ u_k^{-1}(1+\log u_k)^M` for `C_θ=L_aC_ψ` and any `M≥0`. Thus Theorem 1 applies with `E=0`, `F=0` and the sharpened stationary bounds; adding any scalar forcing with bounded weighted sum puts the system under Theorem 2 without any new full-functional estimate. Conversely, Theorem 1/2 only need the moving coboundary or weighted scalar condition, so autonomy is sufficient but not necessary for coarse containment/window; the non-autonomous examples (`θ_k`, `N_k`, block drift, harmonic forcing) are witnesses that autonomy cannot be inferred from coarse conclusions.

## 3. Minimal package, dependency DAG, and isolated actual-Wilson lemma

**Minimal package `L_min^{L4}` (`PROVED-CONDITIONAL` sufficiency; model-class necessity).**
- `(L0)` leading cumulative bound: `b_k=A_L+η_k`, bounded primitive `α_k` (automatic from Smith Thm 4.24 under named readings); or exact `(SI+)` lock `b_k≡A_L`.
- `(L1)` one-step expansion with uniform bounded `c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ)` and remainder `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`; plus one of:
  - `(H-mov)` bounded moving coboundary `a_{k+1}(F_kδ+Ψ_kδ)−a_k(δ)=c_k(δ)−B+θ_k(δ)`, `sup|a_k|≤C_a`, `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^M`; or
  - `(H-wt)` weighted scalar forcing `sup_N|Σ_{j<N}ε_j/u_j|≤F_w` when `c_k=c+ε_k`; or
  - `(H-auto)` autonomy (`c_k≡c`, `F_k≡F`, `b_k≡A`), which implies `(H-mov)`.
- `(L2)` fixed-Banach contraction `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `Lip(F_k)≤ρ<1`, `sup‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`.
- `(L3)` coefficient matching `B≤B_L` (`T1`) or `B=B_L` (`T2`), unique `B` when `(H-mov)` holds.
- `(T)` transient clause for raw pointwise `(E1)`: `c_k(F_k^{∘k}δ_0)=B` for all `k` (or `δ_0=0`); otherwise only normal-form/averaged conclusions hold.

Necessity witnesses (all model class): drop `(L0)` → harmonic `η_k=c/(k+1)` causes `cH_N` drift (fatal window); drop `(L1)` order → Smith `O(u^{-1}\log^{20}u)` ratio at `u=10^{100},M=32`; drop `(H-mov)`/`(H-wt)` → block drift `±1` on doubling blocks or constant forcing; use only pointwise `|ε_k|→0` → `1/\log k` or `1/k`; drop `(L2)` fixed norm → Jordan tail `λI+N` (`ρ_spec<1` but `Lip>1`); drop `(L3)` → free-`B` Gaussian model or `B>B_L` exit; drop `(T)` → saturated block-map model `c_{2,k}=B_L−2^{1−k}` with exact `(SI+)`, `B_eff=B_L`, `Σ 2^{1−k}=4(1−2^{-N})<4`, yet raw `(E1)` fails for every fixed `B`.

**Dependency DAG** (machine-checked acyclic in `checks.py` S6):
```
C0 constants ──► L1_one_step
A0 named readings ──► L1_one_step, L2_contraction
Smith cumulative ──► MultiScale_CFN
L1_one_step + L2_contraction + MC_moving_coboundary ──► MultiScale_CFN
Autonomy ──► MC_moving_coboundary
Weighted_forcing ──► MultiScale_CFN
MultiScale_CFN + Bmatch ──► T1_contain, T2_window
L1_one_step + Transient_centering ──► T3_rawE1
ML_W_open ──► MC_moving_coboundary, Weighted_forcing
```
No node reaches `E`, a mass-gap node, or actual-Wilson closure.

**Isolated minimal missing actual-Wilson lemma `ML_W` (`OPEN`).** There exist `B∈R`, `C_a<∞`, functions `a_k` on `R_*^G+B_r`, and `θ_k` such that uniformly over all admitted histories/tori/steps with `u_k≥U_*`,
```
a_{k+1}(F_kδ+Ψ_kδ)−a_k(δ)=c_{2,k}(R_*^G+δ)−B+θ_k(δ),
|a_k(δ)|≤C_a,   |θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^{32},
```
or the weaker scalar weighted estimate `sup_N|Σ_{k<N}(c_{2,k}(R_k^G)−B)/u_k|≤F_w` for coarse `T1/T2`. This lemma plus `B≤B_L` or `B=B_L` would feed Theorem 1/2 and the inherited Fatou/barrier lemmas to give `T1`/`T2`; it is not supplied by any abstract argument here. `T3` additionally requires `(T)`. The actual-Wilson status of `ML_W`, `B_eff≤B_L`/`=B_L`, and `(T)` remains `OPEN`.

**Ledger status change.** `C12-L4` moves from `OPEN` to: multi-scale moving CFN with simultaneous leading/forcing primitives and explicit `C_v`, weighted-forcing extension with explicit `C_w`, sharp `O(u^{-1}\log^M u)` frontier, and autonomy compatibility are `PROVED` in the abstract/model class; the conditional chain is `PROVED-CONDITIONAL`; the actual-Wilson core is isolated as `OPEN` lemma `ML_W` (plus `B` matching and `(T)`).

## 4. Reproducibility

`checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`; deterministic; reads no files; writes `checks.log`) → **38 PASS / 0 FAIL**. Sections: S0 rational identities and displayed constants; S1 exact `Q` multi-scale residual identity (three six-step orbits); S2 threshold/margin and exact rational `M=0` bound orbit (`max |e|v²/C_v0=0.0821`), plus `M=32` threshold display at `U_*=10^{30}` (`C_v≈5.15×10^{10}`, remainder `0.1144<1/4`); S3 sharp rate frontier at `u=10^{100}`, `10^{200}`, `10^{1000}` and summable step-index fatal witness; S4 exact weighted comparison identity, exact harmonic closed form, and harmonic-convolution class hierarchy; S5 exact periodic state-dependent moving coboundary, exact saturated block-map gaps/partial sums `4(1−2^{-N})<4` and primitive; S6 minimal-package DAG acyclicity. All floating/Decimal quantities are display/`NUMERICAL` sanity checks; exact identities are rational.

## 5. Credits and licences (inherited context)

No new external source was fetched or copied. Inherited context only: Smith Zenodo `24094979` (CC-BY-4.0; conditional, unrefereed); Balaban DOI `10.1007/BF01215753` and related papers (cite only); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit/mass gap); Alpöge-Sussman repository (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context only); da Silva Jr Zenodo `25508176` (MIT; seed open); Armstrong `balaban-lean` (Apache-2.0); Hairer et al. `humanise-yang-mills` (CC-BY-4.0); lower-dimensional comparators (Goldstein-Guevara 3D QED3 Apache-2.0/CC-BY-4.0; Francescato 3D SU(2) CC-BY-4.0) and rStation preprints (no explicit licence; cite only). No unlicensed material was copied; no external claim is used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
