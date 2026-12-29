# Integrator card

- **Exact claims / labels.**
  1. **Three-Frontier Theorem** (`PROVED`, abstract scalar model class): for a CFN tube tail and scalar defect `d_k`, the exact bounded moving-coboundary condition `E`, the tolerance-coboundary condition `T`, and weighted summability `W` satisfy the strict chain `E ⊊ T ⊊ W`. On positive power-log defects `C u_k^{-α}(1+log u_k)^β` along a linear tail the exact frontier is `α>1` or (`α=1` and `β<−1`), the tolerance/fixed-step-absorption frontier is `α>1` or (`α=1` and `β≤M`), and the weighted frontier is `α>0` or (`α=0` and `β<−1`).
  2. **Exact finite-dimensional / finite-group certificates** (`PROVED` in stated model classes; `CERTIFIED EXACT COMPUTATION`): 15-vertex finite tree box period-2/3 cohomology has rank `pn`, nullity `1`, obstruction `B=mean(b_s)`, residual `0`; the 2-D periodic quadratic testbed solves exactly with `B=11/20` and an exact 12-step rational orbit satisfying `|e_k|v_k^2 ≤ 0.119525 < C_v=136.442857`; the finite group `S_3` rational Koopman period-2 test has rank `12`, nullity `1`, obstruction equal to the Cesàro mean of spatial averages (`77/720`), residual `0`.
  3. **Ledger-wording erratum / clarification** (`ERRATUM`, `PROVED` abstract): the tolerance formulation with free `|θ_k| ≤ C_θ u_k^{-1}(1+log u_k)^M` does **not** have the iff `bounded scalar partial sums`; its exact condition is `T`, not `E`. The `M=32` absorption boundary `α=1, β≤32` is the tolerance/fixed-step frontier `T`, not the exact moving-coboundary frontier `E`: `α=1,β=0` and `α=1,β=32` satisfy `T` with `α_k≡0, θ_k=d_k` while exact partial sums diverge; `α=1,β=33` fails `T`; `α=1,β=40` satisfies `W` but fails `T`.
  4. **Scope flag:** all finite tree / quadratic / finite-group / scalar-tail computations are model-class only; no actual 4-D SU(2) Wilson `(SI+)`, bounded moving coboundary, scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff`, literal `(E1)`, or mass gap is proved or refuted.
- **Scope:** ladder/coupling-tail scalar difference equations and explicit finite/low-D testbeds; all actual-Wilson targets remain `OPEN`.
- **Constants:** `c_G=11/(3π²)=0.371511006688572`, `c_*=17/(3π⁴)=0.058173899443211`, `γ₂=51/121`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; frontier tolerance `M=32`; low-D testbed `A=1/2`, `B=11/20`, `ρ=2/3`, `L_c=40/21`, `C_a≤5.964286`, `L_a≤5.714286`, `C_v=136.442857`; `S_3` obstruction `B=77/720`, scalar `M=11/144`.
- **Files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (`SUMMARY PASS=40 FAIL=0`).
- **One-line public summary:** Exact rational certificates separate the exact moving-coboundary, tolerance/absorption, and weighted-summability scalar frontiers for the L10 scalar-reduction programme, certify the one-dimensional obstruction on finite testbeds, and correct the conflation of the `M=32` absorption boundary with the exact coboundary frontier.
- **Opening exploited:** scalar-reduction theorem (state-dependent part automatic; only `b_k=c_{2,k}(R_*^G)` obstructs) and the sharp rate/forcing frontier claims of the C17/C12 seed reports.
- **Ledger item moved:** C12-L3 - scalar reduction and rate/forcing frontiers. Status change: abstract scalar frontiers sharpened to a strict three-level hierarchy and certified; tolerance-vs-exact wording adjudicated as an erratum; finite-state/finite-group/low-D exact testbeds supplied; actual-Wilson inputs remain `OPEN`.

---

## 1. Opening exploited → result → ledger status change

**Opening exploited.** The seed corpus leaves two load-bearing statements under C12-L3: (i) under the moving-coboundary hypotheses, the state-dependent part of `c_k(δ)` is always absorbed and only the scalar sequence `b_k=c_k(0)=c_{2,k}(R_*^G)` can obstruct a fixed-coefficient CFN; (ii) the sharp rate/forcing frontiers assert that a defect `C u_k^{-α}(1+log u_k)^β` is absorbed at `M=32` iff `α>1` or `α=1,β≤32`, that `α<1` fails eventually, and that `α=0` fails at every fixed step. The corpus does not separate the **exact** bounded-coboundary frontier, the **tolerance/fixed-step absorption** frontier, and the **weighted-summability** frontier; an unqualified “iff” line in the synthesis reads as if the tolerance condition were equivalent to bounded scalar partial sums.

**Result.**
1. **Three-Frontier Theorem (scalar model class, `PROVED`).** For tolerances `t_k=C_θ u_k^{-1}(1+log u_k)^M` along a CFN tube, the conditions `E` (exact bounded moving coboundary), `T` (tolerance coboundary), and `W` (weighted summability) obey `E ⊊ T ⊊ W`. On positive power-log defects along a linear tail the three frontiers are `α>1` or (`α=1, β<−1`) for `E`; `α>1` or (`α=1, β≤M`) for `T`; and `α>0` or (`α=0, β<−1`) for `W`.
2. **Certified exact computations.** A 15-vertex finite rooted-tree box (periods `2,3`), a 2-D periodic quadratic moving coboundary with exact rational orbit, a finite-group `S_3` Koopman periodic system, and scalar-tail witnesses are solved in exact `Fraction` arithmetic: rank/nullity, residual `0`, explicit `B`, exact bounds and explicit `C_v` inequality; `checks.log` reports `40 PASS / 0 FAIL`.
3. **Erratum / clarification (`ERRATUM`).** The exact bounded-partial-sum criterion is valid for the exact equation (`θ≡0`, or the canonical `θ^*` generated by the state primitive and `Ψ`, whose `δ=0` equation is exact in the `u`-free base coefficients). It is **not** equivalent to the tolerance formulation with an arbitrary bounded `θ`: on a linear tail, `d_k=1/u_k`, `α_k≡0`, `θ_k=−d_k` satisfies the `M=32` tolerance bound with `C_θ=1` while the exact partial sums diverge harmonically. At `α=1,β=32` the tolerance condition holds (and is the sharp `M=32` remainder-absorption boundary) yet no exact bounded moving coboundary exists; at `α=1,β=33` tolerance fails; at `α=1,β=40` weighted summability holds while tolerance fails. The ledger must list these as three distinct frontiers.
4. **Scope / overclaim flags.** All results are abstract ladder or finite-dimensional/finite-group model-class results. They supply no actual 4-D SU(2) Wilson estimate, no actual `B_eff`, no actual `c_{2,k}`, and no actual-Wilson `(SI+)` or `(E1)` verdict. The finite-group testbed is a stochastic Koopman analogue whose obstruction is a spatial-average sequence, not a point value; it is not a Wilson model and does not transfer the deterministic fixed-point reduction to stochastic maps.

**Ledger status change.** C12-L3 moves from an unseparated scalar/rate-frontier statement to (`PROVED` abstract three-frontier classification + certified exact testbeds + explicit erratum on tolerance wording); actual-Wilson C12-L1/C12-L2/C12-L3 inputs remain `OPEN`.

---

## 2. Setting and definitions (no Wilson input)

We work in the scalar difference-equation model class of the CFN tail. Let `h>0`, `A>0`, and for a shooting horizon `N` let the coupling tail be

```
u_k := h + A(N-k),    k = 0,1,...,N,        (so u_0 > u_1 > ... > u_N = h).
```

All forward weighted sums below have the same value as sums over `m=N-k=1..N` with `u=h+Am`. Let `d_k` be a real scalar defect and fix `M≥0` and tolerance scale

```
t_k := C_θ u_k^{-1} (1 + log u_k)^M      (C_θ>0 free unless stated).
```

Define four scalar conditions, uniformly in the horizon `N`:

```
(E)  exact bounded moving coboundary:
     ∃C_a<∞, B, bounded α_k with |α_k|≤C_a and α_{k+1}−α_k = d_k
     (equivalently sup_N |Σ_{k<N} d_k| < ∞).

(T)  tolerance coboundary:
     ∃C_a<∞, bounded α_k with |α_k|≤C_a and |α_{k+1}−α_k−d_k| ≤ t_k.

(W)  weighted summability / coarse forcing:
     sup_N |Σ_{k<N} d_k/u_k| < ∞.

(P)  pointwise fixed-step absorption:
     ∃C'<∞ with |d_k| ≤ C' t_k for every k.
```

`B` in `(E)` is unique when it exists; for power-log positive defects we take `B=0` without loss and identify `d_k=b_k−B`.

The tolerance class is the one entering the moving-CFN estimates: along the tube one has the backward linear bound `u_k ≥ h + c(N−k)` for `c>0` (from the step margin `β_{k+1}∈[A/2,3A/2]`), and

```
Σ_{k<N} t_k/u_k ≤ C_θ Σ_{m=1}^{N} (h+cm)^{-2}(1+log(h+cm))^M ≤ C_M < ∞,   uniformly in N.   (2.1)
```

No actual 4-D SU(2) Wilson sequence is inserted anywhere in this report.

---

## 3. Three-Frontier Theorem

### 3.1 General implication theorem (`PROVED`, scalar model class)

**Theorem 1 (Three-Frontier Theorem).** In the setting of §2:
1. `(E) ⇒ (T) ⇒ (W)` and `(P) ⇒ (T) ⇒ (W)`.
2. `(P) ⇒ (E)` is false in general, and on positive monotone power-log defects `T=P`.
3. `(E)` and `(P)` are strictly stronger than `(T)`, and `(T)` is strictly stronger than `(W)` in general; explicit witnesses are given in §3.3 and §5.

*Proof.* `(E)⇒(T)` is immediate by taking `θ_k=0`; `(P)⇒(T)` by taking `α_k≡0` and `θ_k=d_k`.

For `(T)⇒(W)`, write `d_k = α_{k+1}−α_k+θ_k` with `|α_k|≤C_a`, `|θ_k|≤t_k`. Put `w_k=1/u_k`; since `u_k` decreases in `k`, `w_k` is increasing. Summation by parts gives, for every horizon `N`,

```
|Σ_{k<N} (α_{k+1}−α_k) w_k|
   = |α_N w_{N−1} − α_0 w_0 − Σ_{k=1}^{N−1} α_k (w_k−w_{k−1})|
  ≤ C_a (w_{N−1}+w_0+(w_{N−1}−w_0)) = 2 C_a / u_{N−1} ≤ 2 C_a / h.
```

The tolerance contribution satisfies

```
|Σ_{k<N} θ_k/u_k| ≤ Σ_{k<N} t_k/u_k ≤ C_M < ∞
```

by (2.1). Hence `|Σ_{k<N} d_k/u_k| ≤ 2C_a/h + C_M`, uniformly in `N`, which is `(W)`. ∎

**Remark (why `T` is the exact tolerance condition).** `(T)` is not equivalent to `(P)` for signed/oscillatory defects: an exact finite-horizon rational example is given in §5.4 (`d_k=2t,0, 2t,0,…` with `t=1` admits bounded `α_k` of minimal amplitude `1/2`, while the pointwise ratio is `2`). The literal scalar criterion for a bounded tolerance primitive is the viability problem in `(T)`; the exact interval recursion in §5.4 decides finite horizons. What Theorem 1 supplies unconditionally is the two inclusions `(E),(P)⇒(T)⇒(W)` and the sharp strictness witnesses below.

### 3.2 Positive power-log defects on a linear tail (`PROVED`)

Let `C>0`, `α,β∈R`, and take

```
d_k = C u_k^{-α} (1+log u_k)^β,     u_k = h+A(N−k),   m=N−k=1,...,N.
```

Since `d_k>0`, `(E)` is equivalent to convergence of `Σ_m d_m`.

**(a) Exact frontier `(E)`.** As `N→∞`,

- `α>1`: `Σ_m (h+Am)^{-α}(1+log(h+Am))^β` converges for every `β`;
- `α=1`: `∫^N (log x)^β dx/x` converges iff `β<−1`; for `β=−1` it grows like `log log N`; for `β>−1` like `(log N)^{β+1}/(β+1)`;
- `α<1`: the sum diverges like `N^{1−α}(log N)^β/(1−α)` (faster if `α<0`).

Hence

```
(E) holds  ⇔  α>1  or  (α=1 and β<−1).                                                (3.1)
```

**(b) Tolerance frontier `(T)`.** Compare `d_k` to `t_k=C_θ u_k^{-1}(1+log u_k)^M`:

```
d_k/t_k = (C/C_θ) u_k^{1−α} (1+log u_k)^{β−M}.
```

- `α>1`: `d_k/t_k→0` and `d_k` is summable; choose `α_k=0` and absorb finitely many initial steps into `C_a`; `(T)` holds.
- `α=1`: `d_k/t_k = (C/C_θ)(1+log u_k)^{β−M}`. If `β≤M`, choose `C_θ≥C` so `d_k≤t_k` for all `u≥1` and set `α_k≡0`, `θ_k=d_k`; `(T)` holds. If `β>M`, eventually `d_k>2t_k` (for any fixed `C_θ`), the excess `d_k−t_k` is positive and monotone along the tail, and its sum diverges like `∫ (log x)^{β−M} dx/x = (log N)^{β−M+1}/(β−M+1)`; no bounded `α` can track it, so `(T)` fails.
- `α<1`: `d_k/t_k→∞`, so `d_k>2t_k` eventually; the excess sum diverges at least like `Σ_m (h+Am)^{-α}(1+log)^β` for `α∈[0,1)`, and for `α<0` even faster; `(T)` fails.
- `α=0`: the same argument applies (for `β<0`, `d_k→0` but `d_k/t_k ~ u_k(1+log u_k)^{β−M}→∞`, and the excess sum still diverges).

Hence, for `M≥0`,

```
(T) holds  ⇔  α>1  or  (α=1 and β≤M).                                                (3.2)
```

On this positive monotone family `(T)` is realized by the pointwise choice `α_k≡0, θ_k=d_k` whenever it holds, so `(T)=(P)` here.

**(c) Weighted frontier `(W)`.** Here

```
d_k/u_k = C u_k^{-(α+1)} (1+log u_k)^β.
```

- `α>0`: exponent `α+1>1`, so the series converges for every `β`.
- `α=0`: `∫^N dx/(x (log x)^{-β}) = ∫^N (log x)^β d log x` converges iff `β<−1`.
- `α<0`: exponent `α+1<1`, divergence for every `β` (and `α+1=0` gives `Σ(log m)^β` divergence for all `β`).

Hence

```
(W) holds  ⇔  α>0  or  (α=0 and β<−1).                                               (3.3)
```

**Theorem 2 (frontier ordering on power-log defects).** For every `M≥0`, the three conditions satisfy

```
(E) ⇔ α>1 or (α=1, β<−1)
   ⊊  (T)=(P) ⇔ α>1 or (α=1, β≤M)
   ⊊  (W) ⇔ α>0 or (α=0, β<−1).                                                     (3.4)
```

For `M=32` the strict inclusions are witnessed in the important boundary window `α=1, −1≤β≤32` (`T` yes, `E` no; at `β=32` the maximal `M`-absorption boundary is attained while exact partial sums grow like `(log N)^{33}/33`), at `α=1,β=33` (`W` yes, `T` no), and at `α=1,β=40` (`W` yes, `T` no). The gap between the `E` boundary `β<−1` and the `T` boundary `β≤32` at `α=1` is the exact content of the erratum in §6.

*Proof.* Substitute the three equivalences (3.1)-(3.3). The inclusions follow termwise: `α>1` is in all three; `α=1,β<−1` implies `β≤M` and `α>0`; `α=1,β≤M` implies `α>0`. Strictness is witnessed by `α=1,β=0` (`E` fails since `Σ1/u_m` is harmonic; `T` holds because `u^{-1}≤u^{-1}(1+log u)^M` for `u≥1, M≥0`; `W` holds since `Σu^{-2}` converges), and by `α=1/2,β=0` (`W` holds since `Σu^{-3/2}` converges; `T` fails since `d/t ~ u^{1/2}(1+log u)^{-M}→∞` and the excess sum diverges like `Σm^{-1/2}`; `E` fails). ∎

### 3.3 Scope and relation to the signed-forcing lane

Theorem 2 concerns positive monotone power-log defects. For signed defects the exact condition is `(T)` (finite-horizon interval recursion of §5.4); `(E)⊆(T)⊆(W)` still holds by Theorem 1, so the three-level implication survives, but the exact boundary is the viability problem and is left to the signed-forcing/harmonic-convolution proof lane. We do not claim a formula beyond (3.4) for signed monotone families.

---

## 4. Exact finite-dimensional and finite-group certificates

All computations below are exact `Fraction` arithmetic in `checks.py` (no floating-point decisions); they certify model-class statements only.

### 4.1 Finite rooted-tree box (`S1`, 15 vertices, depth 3)

Let `T_3` be the finite rooted binary tree with `n=15` vertices, root `0`, parent map `F(v)=parent(v)` (root fixed). Let `p∈{2,3}` and let `c_s(v)` (`s mod p`) be an arbitrary rational, non-affine state-dependent coefficient with root values `c_s(0)=b_s` (the chosen functions are `b_s` plus rational terms proportional to `v`, `v·(v² mod 5)` and `v·(v mod 3)` with parity-dependent coefficients, hence vanish at the root and are not affine in `v`). We solve over `Q` the periodic bounded-coboundary equations

```
a_{s+1}(F(v)) − a_s(v) = c_s(v) − B,      s=0,...,p−1, v∈T_3,     (4.1)
```

for the `pn` state values `a_s(v)` and `B`.

- **p=2, b=(3/10,4/5):** consistent; rank `30` in `31` unknowns; nullity `1`; exactly `B=11/20=(b_0+b_1)/2`; exact residual `0`; nullspace is the constants `a_s(v)≡const` with `B=0`.
- **p=3, b=(−1/3,5/7,2/5):** consistent; rank `45` in `46` unknowns; nullity `1`; `B=82/315=mean(b_s)`; exact residual `0`; nullspace constants only.

Interpretation: on a finite contraction box, every nonconstant state mode is solved exactly (no compatibility condition), and the single compatibility condition is the scalar cycle sum `Σ_s(b_s−B)=0` at the fixed point; `B` is the Cesàro mean of the scalar sequence. This is a finite-dimensional exact instance of the scalar reduction, not a metric-lipschitz statement and not a Wilson model.

### 4.2 Low-dimensional `d=2` periodic quadratic coboundary and exact orbit (`S2`)

Let `d=2`, period `p=2`, rational contractions

```
F_0 = diag(1/2, 1/3),      F_1 = [[1/3,1/6],[1/6,1/2]],
```

with operator `ℓ_1`-norm `ρ=2/3<1`, and rational periodic coefficients

```
b = (3/10, 4/5),
ℓ_0 = (1/3, −1/5),   ℓ_1 = (−1/2, 2/7),
Q_0 = [[1/5,1/10],[1/10,−1/7]],   Q_1 = [[−1/7,1/12],[1/12,1/4]].
```

We solve exactly for periodic quadratic primitives `a_s(δ)=α_s+β_s·δ+δ^T Γ_s δ` satisfying `a_{s+1}(F_sδ)−a_s(δ)=c_s(δ)−B` with `c_s(δ)=b_s+ℓ_s·δ+δ^T Q_sδ`.

- Linear system: `12` equations in `13` unknowns; consistent; rank `12`, nullity `1`; nullspace is the common constant shift of the `α_s` only (`B=β_s=Γ_s=0`).
- Obstruction: `B=11/20` exactly, the mean of `(b_0,b_1)`; scalar partial-sum bound `M=1/4`.
- Polynomial identity: exact residual `0` at all coefficient level and at rational box points.
- Bounds on the box `r=1`: `ρ=2/3`, `L_c=40/21`, `C_a=M+L_c r/(1−ρ)=5.964286`, `L_a=L_c/(1−ρ)=5.714286`; actual particular solution has `max|a_s|≤0.8118` and gradient bound `≤1.8744`, within the theorem bounds.
- Exact moving-CFN orbit: `A=1/2`, `B=11/20`, `Ψ_k(δ)=w/u_k` with `w=(1/10,−1/20)`, `C_ψ=3/20`, `C_θ=L_a C_ψ`, `C_r=0`, `M=0`. Starting from `u_0=73.9` (`U_*=23.86`), `δ_0=(1/3,−1/4)`, twelve exact rational steps give `max_k |e_k| v_k^2 = 0.119525 ≤ C_v = 136.442857`, where `e_k=v_{k+1}−v_k+A+B/v_k` and `v_k=u_k+a_k(δ_k)/u_k`.

This certifies in a genuinely low-dimensional quadratic non-autonomous model that all state-dependent linear/quadratic modes are absorbed with explicit rational bounds and that only the scalar sequence controls the obstruction. It does not touch 4-D Wilson maps.

### 4.3 Finite-group `S_3` rational Koopman testbed (`S3`)

Let `G=S_3` (order `6`). Consider the rational doubly stochastic kernels

```
P_0 = (1/2) I + (1/6) Σ_{τ transposition} R_τ,
P_1 = (1/2) I + (1/4) Σ_{c 3-cycle} R_c,
```

where `R_g` is right translation on `G`. Both are symmetric doubly stochastic with uniform stationary distribution. For rational state-dependent `c_0,c_1` on `G`, solve the period-2 Koopman cohomology equations

```
a_1 − P_0 a_0 = c_0 − B·1,      a_0 − P_1 a_1 = c_1 − B·1
```

exactly over `Q`.

- System consistent; rank `12` in `13` unknowns; nullity `1`; exact residual `0`; nullspace common constants only.
- `B=77/720`, equal to the average of the two spatial averages `(mean_G c_0 + mean_G c_1)/2`; scalar partial-sum bound `M=|b_0−b_1|/2=11/144`.
- Perturbing `c_0` by a mean-zero state function (keeping the spatial mean) leaves `B=77/720`, residual `0`, and nullity `1` unchanged.

Interpretation: the finite-group stochastic Koopman analogue also has a one-dimensional obstruction and absorbs all mean-zero state modes, but its scalar obstruction is the left-invariant spatial-average sequence, not the point evaluation `c_k(0)`. This is a model-class analogue only: it shows that “only the scalar `b_k` matters” is a theorem about a specified deterministic contraction with fixed point, and should not be quoted as a universal stochastic or Wilson statement.

---

## 5. Exact frontier certificates and finite-horizon viability

### 5.1 Exact rational witnesses (`S4`)

1. **`T \ E` witness on a linear tail (an earlier working report).** Take `h=10`, `A=1/2`, `u_m=10+m/2`, `d_m=1/u_m` (`α=1,β=0`).
   - `(T)` holds with `α_k≡0`, `θ_k=d_k`, because `u_m≥1` implies `1+log u_m≥1` and hence `d_m = u_m^{-1} ≤ u_m^{-1}(1+log u_m)^{32}` (`C_θ=1`).
   - `(E)` fails: exact dyadic block lower bounds give `Σ_{m=1}^{2^J} 1/u_m ≥ (J−4)/2` for `J≥4` (each block `2^j≤m<2^{j+1}`, `j≥4`, contributes at least `2^j/(10+2^j)≥1/2`); at `J=60` the exact rational lower bound is `28` (and exact `H_256=5.20337475`).
   - `(W)` holds: `Σ_{m≥1}1/u_m² ≤ 1/u_1² + 1/A² = 4.00907029` by `1/(h+Am)² ≤ 1/(A²m(m−1))` for `m≥2`; exact partial sum through `m=399` is `0.18554814 < UB`.
   - The same reasoning at `α=1,β=32` gives the sharp `(T)` boundary: `d_m=u_m^{-1}(1+log u_m)^{32}≥1/u_m` for `u_m≥1`, so `(T)` holds with `θ_k=d_k` while `(E)` fails by the same harmonic lower bound.

2. **`W \ T` witness (an earlier working report, exact `M=0` tolerance).** Take `u_m=(m+1)^2`, `d_m=1/(m+1)=u_m^{-1/2}` (`α=1/2,β=0`), and tolerance `t_m=1/u_m` (`M=0`, `C_θ=1`). Then `d_m−t_m = m/(m+1)^2 ≥ 1/(2(m+1))`, so the excess sum diverges harmonically (and for any fixed `C_θ` the same holds for `m+1≥2C_θ`); hence `(T)` and `(E)` fail. Meanwhile `d_m/u_m=1/(m+1)^3 ≤ 1/(m(m+1))`, so the weighted sum is bounded by `1` (exact partial sum through 399 is `0.20205379`); `(W)` holds. For `M=32`, `d_m/t_m=(m+1)/(1+2log(m+1))^{32}→∞`, so the same failure of `(T)` and success of `(W)` persist for the full tolerance class (analytic; elementary integral comparison).

3. **Step-index forcing (`S4`, `k`-dependent defects independent of `u`).** For `ε_k=1/(k+2)`, exact dyadic grouping gives an unweighted partial-sum lower bound `19.1367` at `J=39` and exact 256-term sum `4.632112`, while the weighted sum at `N=200` with linear tail is `0.065391` (coarse harmless); this separates unweighted `(E)` failure from weighted `(W)` survival. For alternating `ε_k=(−1)^kη`, `a_k=0` (even), `a_k=η` (odd) is an exact bounded moving primitive (`|a_k|≤η`), so `(E),(T),(W)` hold while literal fixed-step pointwise absorption fails at each fixed step (`|ε_k|u_k/(1+log u_k)^M→∞`). For the block drift `+1` on lengths `4,8,16,…` and `−1` on the following equal block, exact partial sums at the ends of the positive blocks are `4,8,16,32,64` (unbounded), so `(E)` fails.

4. **Abel certificate (`S4.3c`).** Direct exact rational verification of the summation-by-parts bound with bounded `α` and tolerance `θ` on a 40-step tail: `|Σ d_k/u_k|=0.000368 ≤ 2C_a/h+Σ|θ_k|/u_k=0.202990`.

### 5.2 `M=32` power-log boundary table (`S6`, `NUMERICAL` display)

Linear tail `u_m=10+m/2`, tolerance `t_m=u_m^{-1}(1+log u_m)^{32}`; ratio `d/t = u^{1−α}(1+log u)^{β−32}`:

| `(α,β)` | `d/t` at `u=1e6` | at `u=1e60` | at `u=1e400` | frontier conclusion |
|---|---:|---:|---:|---|
| `(1,0)` | `3.44e−38` | `2.56e−69` | `1.34e−95` | `T,W` hold; `E` fails |
| `(1,32)` | `1.000` | `1.000` | `1.000` | `T` boundary; `E` fails |
| `(1,33)` | `1.48e1` | `1.39e2` | `9.22e2` | `W` holds; `T,E` fail |
| `(1,40)` | `2.32e9` | `1.41e17` | `5.22e23` | `W` holds; `T,E` fail |
| `(0.5,0)` | `3.44e−35` | `2.56e−39` | `1.34e105` | `W` holds; `T,E` fail eventually (crossover `u~e^{O(M log M)}`) |
| `(1.5,0)` | `3.44e−41` | `2.56e−99` | `1.34e−295` | `E,T,W` hold |

The table is `NUMERICAL` display only (50-digit Decimal); the exact decisions are the integral comparisons of §3.2. For `α=1,β=32` the exact finite-window excess is `0` (tolerance equals defect) while for `β=33` the excess through `N=2000` is already `1.83e29`, consistent with `(log N)^{β−M+1}` growth.

### 5.3 Exact finite-horizon tolerance viability (`S5`)

For a finite word `(d_k,t_k)_{k<N}` and bound `A` on `|α_k|`, backwards interval recursion

```
J_N=[−A,A],  J_k = (J_{k+1} − d_k + [−t_k,t_k]) ∩ [−A,A]
```

decides `(T)` with bound `A` exactly over `Q` (`viable_with_bound`). Bisection over rationals gives the minimal bound `A_min` for small exact examples:

- `d_k=t_k=1` (`N=8`): `A_min=0` (`α_k≡0`).
- `d_k=2t_k=2` (`N=8`): `A_min=N/2=4`.
- `d_k=2t_k=0` alternating (`N=8`): `A_min=1/2` (bounded oscillating `α` exists even though `|d_k|/t_k=2` on half the steps).
- `d_k=1, t_k=0` exact coboundary (`N=8`): `A_min=N/2=4`.
- `d=(10,0,0,0)`, `t=(1/100,1,1,1)`: `A=5` is feasible while `d_0/t_0=1000`, certifying `T` does not imply `P` (so `P` is strictly stronger than `T`).
- `d_k=(−1)^k 10`, `t_k=2^{−k}` (`k=0..7`): exact partial sums lie in `{0,10}` (`(E)` holds), while at `k=7`, `|d_7|/t_7=1280`, growing like `10·2^k` (`P` fails), so `E` does not imply `P` either; `E` and `P` are incomparable strengthenings of `T`.

This confirms that the exact tolerance criterion is a viability/interval problem, distinct from pointwise domination and from bounded partial sums.

---

## 6. Errata and ledger-wording adjudication

**Erratum 1 (tolerance vs exact iff).** The synthesis line “scalar reduction (exact iff): a bounded moving coboundary for `(c_k,B)` exists iff `sup_N|Σ_{k<N}(c_j(0)−B)|<∞`” is correct for the **exact** equation with `θ≡0` and for the canonical state primitive where `θ_k(δ)=a_{k+1}^*(F_kδ+Ψ_kδ)−a_{k+1}^*(F_kδ)` and `A_k=α_k+a_k^*` (at `δ=0` the `θ` and `Ψ` terms cancel in the `u`-free base coefficients). It is **false** for an arbitrary tolerance `θ_k` merely obeying `|θ_k|≤C_θ u_k^{-1}(1+log u_k)^M`: witness an earlier working report (§5.1) has `a_k≡0`, `θ_k=−u_k^{-1}` (allowed with `C_θ=1`), and bounded `A_k`, while `Σ(b_k−B)` diverges harmonically. The correct scalar condition for the tolerance version is `(T)` of §3, whose sharp monotone power-log frontier is `α>1` or (`α=1,β≤32`), not `(E)`.

**Erratum 2 (`M=32` absorption boundary is not the exact coboundary frontier).** The statement “defect `C u_k^{-α}(1+log u_k)^β` is absorbed at `M=32` iff `α>1` or `α=1,β≤32`” is correct for fixed-step remainder absorption `(P)` and for tolerance coboundaries `(T)` (and reproduces the sharp `(SI+)_as^{32}` boundary), but it is **not** the exact bounded-moving-coboundary (equivalently bounded-scalar-partial-sums) frontier. The exact frontier is `α>1` or (`α=1,β<−1`). At `α=1,β=0` and at the maximal `M=32` boundary `α=1,β=32`, tolerance absorption holds with `α_k≡0, θ_k=d_k` while exact partial sums diverge like `log N` and `(log N)^{33}/33` respectively. At `α=1,β=33` tolerance fails and exact fails; at `α=1,β=40` weighted summability holds (`(W)`) while tolerance fails. The ledger should list the three frontiers separately as in (3.4).

**Erratum 3 (scope of “only `b_k` matters”).** The scalar-reduction theorem requires a deterministic contraction tail with `F_k(0)=0`, `Lip(F_k)≤ρ<1`, uniformly Lipschitz coefficients, and the exact/canonical coboundary structure; it is not a statement about arbitrary stochastic or finite-group transfer operators. The `S_3` testbed shows a one-dimensional obstruction still exists there, but it is the spatial-average/Cesàro-mean sequence, not the point evaluation `c_k(0)`; no transfer to Wilson or to stochastic RG maps is claimed.

**Toy-to-Wilson overclaim flag.** None of the finite tree, 2-D quadratic, `S_3` Koopman, scalar-tail, or log-table computations is an actual 4-D SU(2) Wilson computation. They do not supply the actual scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, do not decide `B_1≤B_L` or `=B_L`, do not prove or refute actual-Wilson `(SI+)`, bounded moving coboundary, literal physical `(E1)`, or a mass gap, and must not be cited as Wilson counterexamples/proofs. They certify abstract/model-class statements only.

---

## 7. Reproducibility and exact audit trail

Run from the slot directory with pure Python 3 stdlib:

```
python3 checks.py > checks.log 2>&1
tail -1 checks.log      # SUMMARY PASS=40 FAIL=0
```

`checks.py` uses `fractions.Fraction` for every pass/fail identity and `decimal.Decimal` (50-digit) only for the explicitly labelled `S6` display table; it reads no files, is deterministic, and uses no external packages. Section coverage:

- `S0` exact constants (`γ₂=51/121`, `c_G`, `c_*`, `A_L`, `B_L`; `c_*≠0.058`).
- `S1` finite rooted-tree box: exact RREF rank/nullity, `B=mean(b_s)`, residual `0`, constants-only kernel for periods `p=2,3`.
- `S2` low-D periodic quadratic: exact RREF rank/nullity, `B=11/20`, polynomial residual `0`, bounds `ρ=2/3`, `C_a=5.964286`, `L_a=5.714286`, exact 12-step orbit with `C_v=136.442857`.
- `S3` `S_3` rational Koopman: exact RREF rank/nullity, `B=77/720`, residual `0`, state-mode perturbation invariance, scalar `M=11/144`.
- `S4` exact scalar-frontier witnesses, step-index harmonic/alternating/block-drift checks, Abel certificate.
- `S5` exact finite-horizon interval viability.
- `S6` numerical boundary display table (`NUMERICAL` only).

**Credits / licensing.** No new external source is used; the report relies only on the internal seed corpus listed as data and on elementary integral/summation-by-parts tests. No unlicensed material is copied. All actual 4-D SU(2) Wilson inputs remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
