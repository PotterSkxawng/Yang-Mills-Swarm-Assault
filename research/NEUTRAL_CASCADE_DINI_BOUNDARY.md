# Weighted-Dini dichotomy for neutral cascades, exact signed-noise boundary, and corrections to eigenvalue-one visibility

## Integrator card

- **Exact claims and labels.**
  1. **PROVED boundary refinement + exact counterexample (total contraction, signed noise).** For the scalar recursion `Δ_{j+1}=(1−c_j)Δ_j+ε_j`, `c_j=γ/(j+2)`, `0<γ≤2`, `P_j=∏_{l<j}(1−c_l)`, the exact solution is `Δ_j=P_jΔ_0+Σ_{l<j}(P_j/P_{l+1})ε_l`. The prior positive-noise threshold `ε_j=(j+2)^{−p}` (history-dependent slope at `p=1` with shift `1/γ`, divergence for `p<1`, vanishing for `p>1`) is **not** a decay-rate criterion for signed noise. With alternating noise `ε_j=(−1)^j(j+2)^{−p}`, **every `p>0`** gives `Δ_j→0` and weighted sum `Σ_{j<N}Δ_j/u_j→0`; exact rational witness for `γ=1,p=1`: `Δ_j=(1−(−1)^j)/(2(j+1))` (`1/(j+1)` for odd `j`, `0` for even `j`). The exact general criterion is the convergence/size of `Σ_{l<j}ε_l/P_{l+1}`, not the decay exponent of `ε_j`. `PROVED`.
  2. **PROVED theorem + COUNTEREXAMPLE/erratum (pure-neutral infinite-dimensional cascade; weighted-Dini sharp dichotomy).** Let `H=⊕_{k≥2}R²`, `θ_k∈(0,π/2]`, `a_k>0`, `Σa_k=1`, `U=⊕R(θ_k)` orthogonal, `V_0=β=(√a_k,0)_k`, `ℓ(w)=⟨β,w⟩`, `c₂(j)=c₂⁰+Σ_k a_k cos(jθ_k)`, `u_j=h+A(N−j)`, `S_N=Σ_{j<N}u_j^{−1}`, `T_N:=Σ_{j<N}ℓ(U^jV_0)/u_j=Σ_k a_k Re(e^{iNθ_k}L_N(θ_k))`, `L_N(θ)=Σ_{m=1}^N e^{−imθ}/(h+Am)`. Then: (i) for any angles `θ_k∈(0,π]` and nonnegative weights with `a_k→0`/summable, the **Dini condition** `D:=Σ_k a_k(1+log(1/θ_k))<∞` implies `sup_N|T_N|≤C_h D<∞`; (ii) for any `θ_k→0`, `T_N/S_N→0`, so the shooting log slope always exists and equals `c₂⁰`; (iii) for dyadic angles `θ_k=2π/2^k` and a nonincreasing summable sequence `a_k`, `sup_N|T_N|<∞` **iff** `Σ_k a_k(1+k)<∞`; if it diverges, the explicit lower bound `T_{2^M} ≥ (ln2/A)Σ_{k=2}^M a_k k − C₀ + (1/√2)S_{2^M}Σ_{k≥M+3}a_k − (a_{M+1}+a_{M+2})S_{2^M}` with `C₀=(1+ln(2π))/A+π²h/(6A²)` forces `T_N→∞` along `N=2^M`; hence the `O_h(1)` weighted residual holds in this class **iff** the weighted-Dini sum is finite. (iv) **Erratum to sharpness:** the prior rate `Θ(log N/log log N)` for `b_k=1/(k log²k)` is specific to the `p=2` member of the family `a_k∝1/(k log^p k)`, `p>1`, which gives `T_{2^M}=Θ(M/(log M)^{p−1})=Θ(log N/(log log N)^{p−1})`; letting `p↓1` dwarfs `log N/log log N`, and iterated weights `a_k∝1/(k log k (log log k)²)` give `Θ(log N/log log log N)`. No single power of `log log N` is sharp; the exact criterion is summability of `a_k log(1/θ_k)`. Explicit rational weights `w_k=2/(k(k+1))` give Dini divergence and `T_{2^M}=Θ(log M)=Θ(log log N)`, while `v_k=12/(k(k+1)(k+2))` give finite Dini sum `D=1+4ln2−ln(2π)≈1.9347` and bounded `T_N` even though `U` is orthogonal (`‖U^a‖=1`, no capacity contraction). `PROVED` / `COUNTEREXAMPLE` in the abstract real Hilbert class.
  3. **COUNTEREXAMPLE to printed eigenvalue-one visibility criterion + PROVED finite-dimensional extension.** The prior finite-dimensional theorem assumes `1∉σ(M)`. The prior hidden-quadratic example proposed the condition "`ℓ(v)=0` and `Q(v,w)=0` for all bounded neutral/forcing components `w`" as the corrected eigenvalue-one visibility condition. Red-team: (a) it is **not necessary** when `1` is semisimple and `P₁G=0`: Counterexample A below has `ℓ(v)=1≠0`, `Q(v,w)=1≠0` yet `W_N=S_N+O_h(1)`; (b) as literally stated it is **not sufficient** when `P₁G≠0`: Counterexample B below has `ℓ=0` and `Q(v,w)=0` on the only neutral direction yet `c₂(j)=j²`, `W_N/(N²S_N)→1` (no log-slope coefficient). Corrected theorem: assume all eigenvalues `|λ|≤1`, all unit-circle eigenvalues semisimple, let `P₁` be the spectral projection for `λ=1`, `p₀=P₁V_0`, `g=P₁G`. If `g=0` then `W_N(c₂)=B_effS_N+O_h(1)` with explicit `B_eff` below and **no invisibility condition on `p₀`**; if `g≠0` then a sufficient condition is `ℓ(g)=Q(g,g)=Q(p₀,g)=0` and `Q(g,n_j)=0` for all neutral characters `n_j` of `M^jA` (the polynomial part must be `c₂`-invisible modulo constants and zero-mean characters). Semisimplicity at `λ=1` is necessary: a size-2 Jordan block with `G=0` gives `V_j=(j,1)`, `c₂(j)=j`, `W_N=N(S_N−1)+S_N`, ratio to `NS_N→1`. `COUNTEREXAMPLE` / `PROVED` finite-dimensional model class.
- **Scope.** Scalar harmonic recursion, abstract real Hilbert rotation cascade, and finite-dimensional linear/quadratic models only. **No actual 4D SU(2) Wilson, mass-gap, or Clay claim.** The actual-Wilson tail-contraction/capacity/neutral-exclusion target remains `OPEN`; all counterexamples are in the stated abstract/model classes and do not refute actual Wilson estimates.
- **Constants.** `h>0`, `A=A_L>0`; `S_N=Σ_{j<N}(h+A(N−j))^{−1}=(1/A)log N+O_h(1)`; explicit `C₀=(1+ln(2π))/A+π²h/(6A²)`; rational weights `w_k=2/(k(k+1))`, `v_k=12/(k(k+1)(k+2))` with `Σw=Σv=1`, `Σk v_k=4`, `D(v)=1+4ln2−ln(2π)=1.93471…`; alternating exact witness `(1−(−1)^j)/(2(j+1))`; Counterexample A exact residual `≤1/2`; Counterexample B exact identity `W_N=N²(S_N−3/2)+2NS_N−N/2+S_N`; prior hidden quadratic `|W_N|/N→log2−1=0.30685…`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=24 FAIL=0 TOTAL=24`).
- **One-line public summary.** Red-team boundary analysis of the total-contraction/neutral-mode/capacity-contraction chain: signed-noise counterexample to any decay-rate-only threshold, a sharp weighted-Dini iff for pure-neutral infinite-dimensional cascades showing the prior `log N/log log N` rate is not sharp, and exact counterexamples correcting the eigenvalue-one visibility criterion.
- **Opening exploited → result → ledger status change.** Prior Wave-39 L5 boundary report (repaired noise propagation, positive-noise `p=1` threshold, dyadic unitary neutral cascade at `Θ(log N/log log N)`, finite-dimensional robustness with hidden quadratic visibility) plus the prior Wave-39 history-threshold phase diagram. → Dini dichotomy for arbitrary weights/phases with dyadic necessity; exact rational divergent/convergent weight witnesses; non-sharpness family showing residual can approach `log N` through iterated logs; signed alternating noise kills the `p=1` threshold; exact eigenvalue-one counterexamples and corrected finite-dimensional theorem. → Moves the campaign item on total contraction/neutral modes/capacity contraction from seeded `OPEN` to sharp scoped `PROVED`/`COUNTEREXAMPLE` statements: capacity contraction is sufficient but not necessary in the pure-neutral class (weighted-Dini is exact); the `Θ(log N/log log N)` rate is not worst-case; the published eigenvalue-one visibility condition is corrected; actual-Wilson scope stays `OPEN`.
- **Ledger item moved.** Total contraction/neutral modes/capacity contraction; infinite-dimensional cascade obstruction (abstract/model-class sharpening; actual-Wilson sub-item remains `OPEN`).

---

## 1. Total contraction with signed one-step noise: exact boundary

### 1.1 Exact solution and general criterion (`PROVED`)

With `u_j=h+A(N−j)`, `h,A>0`, `c_j∈[0,1]`, `P_j=∏_{l<j}(1−c_l)` (`P_0=1`), and
```
Δ_{j+1}=(1−c_j)Δ_j+ε_j,     j≥0,   Δ_0 given,
```
induction gives
```
Δ_j = P_j Δ_0 + Σ_{l<j} (P_j/P_{l+1}) ε_l.                        (1.1)
```
Put `T_j:=Σ_{l<j} ε_l/P_{l+1}`. Then `Δ_j=P_jT_j` (for `Δ_0=0`). Hence:

- `Δ_j→0` iff `T_j=o(1/P_j)`; in particular, if `P_j>0` and `T_j` converges or grows slower than `1/P_j`, the noise is harmless.
- The weighted sum is `Σ_{j<N}Δ_j/u_j=Σ_{j<N}P_jT_j/u_j`. Since `P_j↓0`, if `T_j` is bounded then the weighted sum is `O_h(1)`; if `T_j=O(j^{β})` with `β<γ` it still vanishes; if `T_j` grows like `j^γ` it produces a slope shift.

The decay rate of `|ε_j|` alone does not determine convergence of `T_j`: only the partial sums of `ε_l/P_{l+1}` do. In particular, sign cancellation can move or remove the boundary.

### 1.2 Canonical contraction family: positive versus alternating noise (`PROVED` + exact rational witness)

Take `0<γ≤2`, `c_j=γ/(j+2)`, `P_0=1`. Then
```
P_j = Γ(j+2−γ)/(Γ(2−γ)Γ(j+2)) ~ j^{−γ}/Γ(2−γ) → 0,
Σ_{j≥0} c_j = ∞.                                                  (1.2)
```
For **positive** noise `ε_j=(j+2)^{−p}`, `p>0`, `Δ_0=0`, equation (1.1) gives the prior Wave-39 threshold: `p<1` divergence, `p=1` limit `1/γ` (history-dependent slope `1/(γA)`), `p>1` vanishing.

For **alternating** noise `ε_j=(−1)^j(j+2)^{−p}` with **any `p>0`**,
```
t_l := ε_l/P_{l+1} = (−1)^l Γ(2−γ)Γ(l+3)/(Γ(l+3−γ)(l+2)^p),
|t_l| ~ Γ(2−γ)(l+2)^{γ−p}.                                         (1.3)
```
- If `p>γ`, `Σ|t_l|<∞`, so `T_j` converges and `Δ_j=O(P_j)→0`.
- If `p=γ`, `|t_l|→Γ(2−γ)` and `Σ_{l<j}(−1)^l|t_l|` is bounded (alternating with eventually monotone magnitudes; equivalently summation by parts using `|Σ_{l≤j}(−1)^l|≤1` and `Σ|t_{l+1}−t_l|<∞`), so `Δ_j=O(P_j)→0`.
- If `0<p<γ`, pairing consecutive terms gives `|Σ_{l<j}t_l|=O(j^{γ−p})`, hence `Δ_j=O(P_j j^{γ−p})=O(j^{−p})→0`.

In all cases `Δ_j→0`, and splitting `Σ_{j<N}Δ_j/u_j` at `j=N/2` (or using `|Δ_j|=O(j^{−min(p,γ)})` and `u_j≥h`) shows `Σ_{j<N}Δ_j/u_j→0`; in particular the normalized log slope is unchanged and no additive `O_h(1)` shift appears.

**Exact rational witness (`γ=1,p=1`).** `P_j=1/(j+1)` and `t_l=(−1)^l`, so `T_j=1` for odd `j`, `0` for even `j`, and
```
Δ_j = (1−(−1)^j)/(2(j+1)).                                         (1.4)
```
Exactly `Δ_j=1/(j+1)` for odd `j` and `0` for even `j` (verified in `checks.py` A1 for `j<80`, exact `Fraction`). The positive-noise counterpart is `Δ_j=j/(j+1)→1` (check A2). For `γ=1/2,p=1`, exact formula (1.1) matches the recurrence for `j<65` (check A3); for `p=1/2,γ=1`, numeric scaling `Δ_j≈c j^{−1/2}` reaches `−0.00111` at `j=2×10^5` with four-fold ratio `0.5022` (check A4), while positive `p=1/2` reaches `298.1` at the same `j` (check A5). The weighted alternating sum at `N=4000` is `0.00197` (check A6).

**Conclusion.** For this canonical `Σc_j=∞` family, positive noise has sharp threshold `p=1`, but alternating noise is harmless for every `p>0`. Thus the general boundary is not a rate condition on `|ε_j|`: it is the growth of the partial sums `T_j=Σ_{l<j}ε_l/P_{l+1}` relative to `1/P_j`, equivalently convergence/summability after division by the survival sequence.

---

## 2. Pure-neutral infinite-dimensional cascade: weighted-Dini dichotomy and non-sharpness

### 2.1 Construction and kernel bound

Let `H=⊕_{k≥2}R²`, `θ_k∈(0,π/2]`, `a_k>0`, `Σ_{k≥2}a_k=1`, `β=(√a_k,0)_{k≥2}`, `U=⊕_{k≥2}R(θ_k)` (rotation by `θ_k` in the `k`-th plane), `V_0=β`, `ℓ(w)=⟨β,w⟩`, `Q=0`, and
```
V_j=U^jV_0,       c₂(j)=c₂⁰+Σ_{k≥2}a_k cos(jθ_k),
W_N(c₂)=Σ_{j<N}c₂(j)/u_j = c₂⁰ S_N + T_N,
T_N=Σ_{k≥2} a_k Re(e^{iNθ_k}L_N(θ_k)),    L_N(θ)=Σ_{m=1}^N e^{−imθ}/(h+Am).   (2.1)
```
For dyadic angles `θ_k=2π/2^k` (`k≥2`), `U` is orthogonal, so `‖U^a‖=1` for every finite `a` (no capacity contraction), every eigenvalue `e^{±iθ_k}` is simple on the unit circle, `1∉σ_p(U)` (though `1∈σ(U)` as an accumulation point), and `‖V_j‖=1`.

**Kernel bound (prior lemma, restated for all `θ∈(0,π]`).** For `|z|=1`, `z≠1`, `h,A>0`,
```
|L_N(θ)| ≤ C_h(1+log(1/|1−e^{−iθ}|)) ≤ C'_h(1+log(1/θ)),    uniformly in N≥1,   (2.2)
```
with constants depending only on `h,A`. Proof: write `1/(h+Am)=(1/A)(1/m)−h/(A m(h+Am))`; the second part sums absolutely with bound `≤π²h/(6A²)`. The harmonic sum is split at `M=⌊1/θ⌋`; the finite head is `≤1+log(1/θ)` and the tail is bounded by Abel summation (`≤C/θ·(1/M)+Σ_{m>M}m^{−2}≤C`). Since `2 sin(θ/2)≥2θ/π` for `θ∈(0,π]`, `log(1/|1−e^{−iθ}|)≤log(1/θ)+log(π/2)`. (Check B5 samples `θ_k=2π/2^k`, `N∈{16,64,256,1024}`, `k≤8`: `max |L_N|/(1+k)=0.3841<2`.)

### 2.2 Weighted-Dini sufficiency for arbitrary angles (`PROVED`)

**Theorem 2.1.** Let `a_k≥0`, `θ_k∈(0,π/2]` (so `1+log(1/θ_k)≥1−log(π/2)>0`), and `D:=Σ_k a_k(1+log(1/θ_k))`.

1. **Dini bound.** If `D<∞`, then `sup_{N≥1}|T_N|≤C'_h D<∞`, so `W_N(c₂)=c₂⁰S_N+O_h(D)` uniformly in `N`. In particular, the `O_h(1)` residual holds even when capacity contraction fails.
2. **Log slope always exists if `θ_k→0`.** For any summable nonnegative `a_k` with `θ_k→0`,
   `T_N/S_N→0`; hence `W_N(c₂)/S_N→c₂⁰`. Indeed, fix `K`; using (2.2) for `k≤K` and the trivial `|L_N|≤S_N` for `k>K`,
   ```
   |T_N| ≤ C'_h Σ_{k≤K}a_k(1+log(1/θ_k)) + S_N Σ_{k>K}a_k.          (2.3)
   ```
   Divide by `S_N=(1/A)log N+O_h(1)`: the first term is `O_K(1/log N)→0`, the second `≤Σ_{k>K}a_k`; let `K→∞`.
3. **Dyadic necessity.** Let `θ_k=2π/2^k` and let `a_k` be nonincreasing with `Σa_k=1`. Then
   ```
   sup_N |T_N| < ∞  ⇔  Σ_{k≥2} a_k(1+k) < ∞  ⇔  Σ_k a_k log(1/θ_k) < ∞.   (2.4)
   ```
   If `Σa_k k=∞`, `T_{2^M}→∞` along `N=2^M`; more precisely, with `C₀=(1+ln(2π))/A+π²h/(6A²)` and `S_{2^M}=(1/A)M ln2+O_h(1)`,
   ```
   T_{2^M} ≥ (ln2/A) Σ_{k=2}^M a_k k − C₀
              + (1/√2) S_{2^M} Σ_{k≥M+3}a_k
              − (a_{M+1}+a_{M+2}) S_{2^M}.                            (2.5)
   ```

*Proof of (2.5).* At `N=2^M`, for `k≤M` we have `Nθ_k=2π·2^{M−k}∈2πZ`, so `e^{iNθ_k}=1`. Comparing `1/(h+Am)` with `1/(Am)` as in (2.2),
```
Re L_N(θ) = (1/A)Σ_{m=1}^N cos(mθ)/m − (h/A)Σ_{m=1}^N cos(mθ)/(m(h+Am)).
```
The second sum has absolute value `≤π²h/(6A²)`. Also `Σ_{m=1}^∞ cos(mθ)/m=−log(2 sin(θ/2))≥log(1/θ)` and the tail satisfies `|Σ_{m>N}e^{−imθ}/m|≤4/(N|1−e^{−iθ}|)≤2π/(Nθ)` (Abel summation). For `k≤M`, `Nθ_k≥2π`, hence
```
Re L_N(θ_k) ≥ (1/A)(log(1/θ_k)−1) − π²h/(6A²)
            = (ln2/A)k − [(1+ln(2π))/A + π²h/(6A²)] = (ln2/A)k − C₀.   (2.6)
```
Summing against `a_k` for `k≤M` gives the first term minus `C₀Σ_{k≤M}a_k≥−C₀`. For `k≥M+3` and `0≤j<N=2^M`, `0≤jθ_k<Nθ_k=2π2^{M−k}≤π/4`, so `cos(jθ_k)≥1/√2`; summing `a_k cos(jθ_k)/u_j` gives the positive tail term. The two intermediate modes `k=M+1,M+2` are each bounded below by `−a_kS_N`. ∎

If `Σa_k k=∞`, the partial sums in the first term diverge; `(a_{M+1}+a_{M+2})S_{2^M}→0` because `a_k` is nonincreasing and summable (`k a_k→0`), so `T_{2^M}→∞`. The upper bound in (2.3) with `K=⌊log_2N⌋` and the Dini sum finite gives (2.4). Note that `c₂⁰` is always the log slope by Theorem 2.1(2); the Dini sum decides only the `O_h(1)` remainder. This upgrades the prior example at `b_k=1/(k log²k)` to an exact boundedness dichotomy and confirms that capacity contraction (`‖U^a‖=1` here) is sufficient but not necessary.

### 2.3 Rational weight witnesses and non-sharpness (`PROVED`, exact rational + numeric tables)

**(a) Exact rational divergent weights.** `w_k:=2/(k(k+1))`, `k≥2`. Exactly by telescoping,
```
Σ_{k=2}^K w_k = 1 − 2/(K+1) → 1,
Σ_{k=2}^K k w_k = Σ_{k=2}^K 2/(k+1) = 2H_{K+1}−3 → ∞.               (2.7)
```
Thus Dini diverges. For `A=h=1`, (2.5) and the upper bound give
`T_{2^M}=Θ(log M)=Θ(log log N)→∞`, while `T_N/S_N→0`. Numeric table (check B6; `K_max=260`, tail error `O(S_N/K_max)`):
`M=6: T=0.850`; `M=8: 1.070`; `M=10: 1.276`; `M=12: 1.460`; lower bound (2.5) holds at every sampled `M` with `C₀=ln(2π)+1+π²/6=5.4828` (values `lb=-1.473,-1.046,-0.707,-0.428`); `T_N/S_N` decreases `0.226,0.209,0.196,0.185` (check B8). This proves `Θ(log log N)` diverging residual with exact rational weights.

**(b) Exact rational bounded weights.** `v_k:=12/(k(k+1)(k+2))`, `k≥2`. Exactly
```
Σ_{k=2}^K v_k = 1 − 6/((K+1)(K+2)) → 1,
Σ_{k=2}^K k v_k = 4 − 12/(K+2) → 4.                                  (2.8)
```
Hence `D(v)=Σv_k(1+log(1/θ_k))=1+4ln2−ln(2π)=1.93471…<∞`, so `sup_N|T_N|≤C'_h D(v)`; numeric `max_{M∈{6,8,10,12}}|T_{2^M}|=0.4442<2D(v)` (check B7/B4; truncated Dini at `K=500` is `1.9182`). Since `U` is orthogonal and `‖U^a‖=1` for all `a`, this is an explicit case with **no capacity contraction** yet an `O_h(1)` remainder; weighted-Dini is strictly weaker than capacity contraction and is the exact criterion in this cascade.

**(c) Non-sharpness of `Θ(log N/log log N)`.** Take `a_k^{(p)}:=c_p/(k(\log k)^p)` (`k≥2`), `p>1`, `c_p=(Σ_{k≥2}1/(k(\log k)^p))^{−1}`; it is positive, decreasing and summable. By the integral test,
```
Σ_{k≤M} a_k^{(p)} k = c_p Σ_{k≤M} 1/(\log k)^p ~ c_p M/(\log M)^p,
Σ_{k>M} a_k^{(p)} ~ c_p/((p−1)(\log M)^{p−1}).                        (2.9)
```
Substituting in (2.5), the tail term dominates and gives
`T_{2^M} ≥ c\,M/(\log M)^{p−1}`; the global upper bound (2.3) gives the matching order:
```
T_N = Θ(log N/(log log N)^{p−1})   for fixed p>1.                    (2.10)
```
At `p=2` this reproduces `Θ(log N/log log N)`; as `p↓1` the exponent `p−1→0^+`, so the growing factor `log N/(log log N)^{p−1}` dwarfs `log N/log log N` for every fixed `ε=p−1>0` (at the cost of a smaller normalization constant `c_p∼(p−1)(log2)^{p−1}`). Iterating once more, `a_k:=c/(k\log k(\log\log k)^2)` (`k≥3`, normalized) has `Σa_k<∞`, tail `Σ_{k>M}a_k=Θ(1/\log\log M)` and head `Θ(M/(\log M(\log\log M)^2))`, so (2.5)/(2.3) give
```
T_{2^M} = Θ(M/\log\log M) = Θ(log N/\log\log\log N).                 (2.11)
```
Continuing with `a_k∝1/(k\log k\cdots\log^{(r)}k(\log^{(r+1)}k)^2)` yields residual growth `Θ(log N/\log^{(r+1)}N)`; no fixed power of `log log N` bounds the worst case among summable weights. What is sharp is the Dini threshold (2.4): bounded residual iff `Σa_k(1+\log(1/\theta_k))<∞` (for dyadic angles and monotone weights), and divergent Dini sums can produce growth arbitrarily close to the maximal `S_N∼(1/A)\log N` (the ratio `T_N/S_N→0` is still guaranteed by Theorem 2.1(2)). Checks B9/B10 numerically verify the `p`-family partial-sum divergence and the iterated tail scale; the proofs above are analytic.

---

## 3. Finite-dimensional neutral classification at eigenvalue one: counterexamples and corrected theorem

### 3.1 Setting and prior result

Let `H` be finite-dimensional real or complex, `V_{j+1}=MV_j+G`, `c₂(j)=c₀+ℓ(V_j)+Q(V_j,V_j)` with `ℓ` linear and `Q` symmetric bilinear, and `W_N(c₂)=Σ_{j<N}c₂(j)/u_j`, `u_j=h+A(N−j)`. Prior Wave-39 boundary report proved: if (1) `M` has no eigenvalue `|λ|>1`, (2) every unit-circle eigenvalue is semisimple, and (3) `1∉σ(M)`, then
```
W_N(c₂)=B_effS_N+O_h(1),
B_eff=c₀+ℓ(V_*)+Q(V_*,V_*)+lim_{J→∞}(1/J)Σ_{j<J}Q(M^jA,M^jA),      (3.1)
```
with `V_*=(I−M)^{−1}G`, `A=V_0−V_*`. Its hidden-quadratic example `M=diag(1,−1)`, `G=(1,0)`, `V_0=(0,1)`, `ℓ=0`, `Q(x,y)=xy` gives `V_j=(j,(−1)^j)`, `c₂(j)=j(−1)^j`, `W_N~(−1)^N(\log2−1)N`, and the report proposed the "corrected visibility condition" quoted in the Integrator card.

### 3.2 Counterexample A: the printed condition is not necessary (`PROVED`, exact rational)

Let `M=\mathrm{diag}(1,−1)`, `G=0`, `V_0=(1,1)`, `c₀=0`, `ℓ(x)=x_1`, `Q(x,y)=xy` (so `Q(v,v)=xy`). Then `V_j=(1,(−1)^j)` and
```
c₂(j)=1+(−1)^j,     W_N(c₂)=S_N+Σ_{j<N}(−1)^j/u_j.                   (3.2)
```
For `h=A=1`, `|Σ_{j<N}(−1)^j/(1+N−j)|≤1/2` for all `N` (alternating decreasing magnitudes); exact `Fraction` checks give `max_{N≤60}|W_N−S_N|=1/2` (check C1). Thus `W_N=S_N+O_h(1)`, `B_eff=1`, finite log slope. Yet `v=(1,0)=P_1V_0` has `ℓ(v)=1≠0`, and with the bounded neutral component `w=(0,1)` one has `Q(v,w)=1≠0`. Both clauses of the prior "one needs `ℓ(v)=0` and `Q(v,w)=0`" fail, while the conclusion holds. Reason: when `P_1G=0` and `λ=1` is semisimple, the `λ=1` contribution is constant in `j` (absorbed into `B_effS_N`) and its cross with neutral characters `μ^j` (`μ≠1`, finite dimension) is a zero-mean character with weighted sum `O_h(1/|1−μ|)`. No invisibility condition is required in this case.

### 3.3 Counterexample B: the literal condition is not sufficient (`PROVED`, exact rational)

Let `M=\mathrm{diag}(1,−1)`, `G=(1,0)`, `V_0=(0,0)`, `c₀=0`, `ℓ=0`, `Q(x,y)=x^2` (symmetric bilinear form `Q((x,y),(x,y))=x^2`). Then `V_j=(j,0)` and `c₂(j)=j^2`. The condition `ℓ=0` holds; the only neutral direction `w=(0,1)` satisfies `Q(v,w)=0` for all `v` (and there is no bounded neutral/forcing component with nonzero coefficient), yet `Q(g,g)=1≠0` for `g=(1,0)=P_1G`. With `h=A=1`, `u_j=1+N−j` and `m=N−j`,
```
W_N = Σ_{m=1}^N (N−m)^2/(1+m)
    = N^2(S_N−3/2)+2NS_N−N/2+S_N,     S_N=H_{N+1}−1.                 (3.3)
```
Exact `Fraction` identity verified for `10≤N≤50`; at `N=1024`, `W_N/(N^2S_N)=0.7715→1` (check C2), so `W_N/S_N~N^2→∞` and no log-slope coefficient exists. The literal pairwise condition "`ℓ(v)=0`, `Q(v,w)=0` for bounded neutral/forcing components `w`" is therefore not equivalent to "the polynomial part of `V_j` is invisible to `c₂`": one must also require the quadratic self-term `Q(g,g)=0` (and `Q(g,p₀)=0`, `Q(g,n_j)=0`).

### 3.4 Corrected finite-dimensional theorem (`PROVED`)

**Theorem 3.1.** Let `H` be finite-dimensional, `M` all eigenvalues `|λ|≤1`, and every unit-circle eigenvalue semisimple. Let `P_1` be the Riesz projection onto `ker(M−I)` (possibly `0`), `p_0:=P_1V_0`, `g:=P_1G`. Put `H_⊥=ran(I−P_1)`, `V_*^⊥:=(I−M|_{H_⊥})^{−1}G_⊥` with `G_⊥=(I−P_1)G`, and `A:=V_0^⊥−V_*^⊥`.

1. **Zero forcing in the eigenvalue-one direction (`g=0`).** Then
   ```
   W_N(c₂)=B_eff S_N+O_h(1),
   B_eff=c₀+ℓ(V_∞)+Q(V_∞,V_∞)+lim_{J→∞}(1/J)Σ_{j<J}Q(M^jA,M^jA),
   V_∞=p_0+V_*^⊥,                                                      (3.4)
   ```
   with `O_h(1)` uniform in `N`. **No condition** on `ℓ(p_0)`, `Q(p_0,p_0)`, `Q(p_0,w)` for neutral/stable `w` is needed: those terms contribute only to the constant mean or to finitely many zero-mean characters `μ^j` (`μ≠1`), whose weighted sums are `O_h(1/|1−μ|)`.
2. **Nonzero forcing (`g≠0`).** Write `M^jA=n_j+s_j` with `n_j` the finite sum of neutral characters `μ^j` (`|μ|=1`, `μ≠1`) and `s_j` stable `O(ρ^j)`, `ρ<1`. Then
   ```
   c₂(j)=c₀+ℓ(p_0+jg)+Q(p_0+jg,p_0+jg)
          +2Q(p_0+jg,n_j+s_j)+Q(n_j+s_j,n_j+s_j).                      (3.5)
   ```
   A sufficient condition for `W_N(c₂)=B_effS_N+O_h(1)` is
   ```
   ℓ(g)=0,   Q(g,g)=0,   Q(p_0,g)=0,   Q(g,n_j)=0 for all j.          (3.6)
   ```
   If `ℓ(g)+2Q(p_0,g)≠0`, the term `j` times its coefficient contributes `∼(ℓ(g)+2Q(p_0,g))(N/A)\log N`; if `Q(g,g)≠0`, the `j²` term contributes `∼Q(g,g)(N²/A)\log N` (Counterexample B); if (6) fails only via `Q(g,n_j)≠0`, the term `2jQ(g,n_j)` contributes `O(N)` character-weighted growth (the prior hidden example has `|W_N|/N→log2−1`, numeric `0.30684` at `N=20000`, check C7). Thus the exact condition at `λ=1` is that the affine polynomial part `p(j)=p_0+jg` be `c₂`-invisible **modulo constants and zero-mean neutral characters**, not merely invisible on bounded pairwise components.
3. **Semisimplicity of the eigenvalue-one part is necessary.** For the size-2 Jordan block `M=[[1,1],[0,1]]`, `G=0`, `V_0=(0,1)`, `ℓ(x)=x_1`, `Q=0`, one has `V_j=(j,1)`, `c₂(j)=j`, and
   ```
   W_N=N(S_N−1)+S_N,     W_N/(N S_N)→1,          (3.7)
   ```
   so `W_N∼(N/A)\log N` grows super-logarithmically. (Exact recurrence check C5; numeric ratio `0.8089` at `N=256`. More generally a size-`r` Jordan block at `λ=1` gives `N^{r−1}\log N` for a visible linear term, `N^{2r−2}\log N` for a visible quadratic self-term.)

**Proof of (3.4)-(3.6).** Decompose `H=H_1⊕H_⊥` with `M|_{H_1}=I`, `σ(M|_{H_⊥})` not containing `1`, all unit-circle eigenvalues semisimple, remaining eigenvalues `|λ|<1`. If `g=0`, `V_j=p_0+V_*^⊥+M^jA`. Expanding `c₂(j)` gives the constant `c₀+ℓ(V_∞)+Q(V_∞,V_∞)` times `1` plus `ℓ(M^jA)+2Q(V_∞,M^jA)+Q(M^jA,M^jA)`. On the unit-circle spectral subspace of `M|_{H_⊥}`, `M^jA` is a finite sum of characters `μ^j` with `μ≠1`; `Σ_{j<N}μ^j/u_j=O_h(1/|1−μ|)` by summation by parts (`|Σ_{j≤J}μ^j|≤2/|1−μ|`, `1/u_j` bounded and monotone in the reverse index `m=N−j`). Products `μ^jν^j=(μν)^j` either equal `1` (constant, contributing to the Cesàro mean in `B_eff`) or another character `≠1` (`O_h(1)`). Stable terms satisfy `Σ_{j<N}ρ^j/u_j≤(1/h)Σρ^j<∞`, and cross stable-neutral/stable-constant terms are bounded similarly. This proves (3.4). For (3.5)-(3.6), substitute `V_j=p_0+jg+...`; the only unbounded polynomial terms are `j[ℓ(g)+2Q(p_0,g)]`, `j²Q(g,g)` and `2jQ(g,n_j)`, while `jQ(g,s_j)` and all other terms are either constant, characters, or decaying. The stated weighted-sum orders then follow from `Σj/u_j=(N/A)\log N+O_h(N)`, `Σj²/u_j=(N²/A)\log N+O_h(N²)` and `Σjμ^j/u_j=O(N)` for fixed `μ≠1`. ∎

**Consistency checks (exact rational / numeric).** (i) The prior harmless semisimple example `M=−1,G=1,ℓ=1,Q=0` and rotation-quadratic mean `5/4` are unchanged. (ii) Setting `M=diag(1,R_{π/2})`, `G=0`, `V_0=(1,1,0)`, `c₂(x)=x_1+x_2²` gives the exact cycle `V_j=(1,\cos(jπ/2),\sin(jπ/2))`, `c₂=(2,1,2,1,…)`, `B_eff=3/2`; exact `Fraction` evaluation over `N≤100` gives `max|W_N−(3/2)S_N|=1/4` (check C4), confirming Theorem 3.1(1) despite `1∈σ(M)` and nonzero `Q(p_0,n_j)`. (iii) With `G=(1,0)`, `Q(x,y)=y²`, `ℓ=0` the affine direction is invisible (`Q(g,·)=0`) and `c₂≡1`, `W_N=S_N` exactly (check C6). (iv) The earlier hidden-cross example has `Q(g,g)=0` but `Q(g,n_j)=(−1)^j≠0`; `|W_N|/N` gives `0.30684` at `N=20000` against `log2−1=0.30685` (check C7).

---

## 4. Ledger action, scope, and limits

- **Total contraction / signed noise (ledger item moved).** The exact propagation formula (1.1) and prior repaired bound stand. The positive-noise `p=1` threshold is not a general decay-rate boundary: alternating noise gives `Δ_j→0` for every `p>0` (exact `γ=1,p=1` witness (1.4)); the general criterion is the partial-sum behavior of `ε_l/P_{l+1}`. Abstract scalar model class only.
- **Neutral modes / infinite-dimensional cascade (ledger item moved).** Theorem 2.1 gives a weighted-Dini sufficient condition for arbitrary angles and an exact dyadic iff for monotone summable weights, with explicit lower bound (2.5). The prior `Θ(log N/log log N)` rate is the `p=2` member of a family whose rates `Θ(log N/(log log N)^{p−1})` become arbitrarily close to `log N` as `p↓1`; iterated-log weights give `Θ(log N/log log log N)` and slower. Rational weight witnesses `w_k=2/(k(k+1))` (divergent, `Θ(log log N)` residual) and `v_k=12/(k(k+1)(k+2))` (finite Dini, bounded residual with no capacity contraction) make the dichotomy exact-rational/numeric-checkable. Capacity contraction is sufficient but not necessary; in the pure-neutral orthogonal cascade the exact orbit-level condition is Dini summability.
- **Eigenvalue-one visibility (erratum + extension).** Counterexamples A and B show the prior printed `λ=1` visibility condition is neither necessary (semisimple constant `λ=1` part with `P_1G=0`) nor sufficient as literally written (`Q(g,g)≠0` with `P_1G≠0`). Theorem 3.1 supplies the corrected statement, extends the finite-dimensional `O_h(1)` theorem to semisimple `λ=1` with zero forcing, and records the Jordan-block necessity.
- **Actual-Wilson scope.** All results are abstract scalar, Hilbert-space, or finite-dimensional model-class statements. No actual 4D SU(2) Wilson estimate, `B_eff=B_L`, `(SI+)`, `(O4c)`, mass-gap, or Clay claim follows. The actual-Wilson tail-contraction/capacity/neutral-exclusion target stays `OPEN`; whether the actual Balaban/Smith tail realizes the Dini condition `Σa_k\log(1/\theta_k)<∞` (or capacity contraction) is an independent dynamical question not resolved here.
- **Reproducibility.** From the working directory, `python3 checks.py` prints `SUMMARY PASS=24 FAIL=0 TOTAL=24` and writes `checks.log`. Pure Python 3 standard library (`fractions`, `math`, `cmath`), deterministic, no file/network reads, no seed imports. Sections A (signed noise, exact rational + numeric, 6 checks), B (Dini dichotomy, rational weights, kernel bound, dyadic tables, non-sharpness, 10 checks), C (eigenvalue-one counterexamples/theorem, 7 checks), D (capacity contraction vs Dini, 1 check). Exact `Fraction` statements are labelled exact; floating evaluations are labelled numeric illustrations of proved bounds.
- **Limits and credits.** The Hilbert-space cascade is a weighted `ℓ²` rotation-block model with linear `c₂`; the finite-dimensional statements are model-class; constants in lower bounds (2.5) are not optimized and are currently explicit but conservative (`C₀=(1+ln2π)/A+π²h/(6A²)`). Read-only inputs: prior Wave-39 boundary, history-threshold, and obstruction reports; no external source is used and no external material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
