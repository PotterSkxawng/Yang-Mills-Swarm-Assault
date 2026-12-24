# Boundary Counterexamples for Total Contraction, Neutral Modes, and the Infinite-Dimensional Cascade

## Integrator card

- **Exact claims and labels.**
  1. **COUNTEREXAMPLE + PROVED repair (exact rational, scalar recursion).** The printed noise bound in the seed total-contraction lemma, `|Σ_{j<N}Δ_j/u_j| ≤ L_c‖Δ₀‖Σ_{j<N}P_j/u_j + Σ_{j<N}(L_cΣ_{l<j}P_lε_l)/u_j`, is false as written. The exact solution of `Δ_{j+1}=(1−c_j)Δ_j+ε_j` is `Δ_j=P_jΔ₀+Σ_{l<j}(P_j/P_{l+1})ε_l`. Witness: `c=(1/2,0)`, `ε=(0,1,0)`, `Δ₀=0`, `h=1,A=1,N=3` gives actual weighted sum `1/2` versus printed bound `1/4`. The repaired bound replaces `P_l` in the inner sum by `P_j/P_{l+1}` (equivalently `Σ_l(ε_l/P_{l+1})Σ_{j>l}P_j/u_j`).
  2. **COUNTEREXAMPLE in the scalar/model class + PROVED sharp threshold.** With `c_j=γ/(j+2)` (`0<γ≤2`) one has `Σc_j=∞` and `P_j→0`, but decaying one-step noise `ε_j=(j+2)^{−p}` still produces history-dependent log slope whenever `p≤1`. Exact critical boundary is `p=1`: for `γ=1`, `Δ_j=j/(j+1)→1`, so `W_N/S_N→1` and the log-slope difference tends to `1/A_L` (generally `1/(γA_L)`). For `p>1` the slope difference vanishes; for `p<1` `Δ_j` grows and leaves the bounded tail class. Thus the seed's "no rate assumption" sufficiency is valid for homogeneous differences (`ε=0`) only; with nonzero `ε` it needs weighted noise summability/rate control.
  3. **COUNTEREXAMPLE + PROVED theorem (abstract real Hilbert tail class).** There is a pure-neutral infinite-dimensional unitary cascade with all eigenvalues `e^{±2πi/2^k}` (`k≥2`) on the unit circle, semisimple, no eigenvalue `1`, orthogonal `U`, bounded orbit `‖V_j‖=1`, weights in `ℓ¹`, for which the shooting log-slope coefficient exists and equals `c₂⁰`, but the shooting residual is `T_N=Θ(log N/log log N)` along `N=2^M` (and `O(log N/log log N)` globally), hence unbounded. Semisimple neutral modes are harmless for the log slope but **not** for the `O_h(1)` remainder in infinite dimension; capacity contraction or quantitative spectral-gap/Dini control is needed.
  4. **PROVED finite-dimensional robustness + COUNTEREXAMPLE hidden quadratic visibility.** In finite dimension, if `M` has no eigenvalue `|λ|>1`, all unit-circle eigenvalues are semisimple, and `1` is not an eigenvalue, then for affine `V_{j+1}=MV_j+G` and quadratic `c₂(j)=c₀+ℓ(V_j)+Q(V_j,V_j)`, `W_N(c₂)=B_eff S_N+O_h(1)` with the explicit finite-character mean `B_eff=c₀+ℓ(V_*)+Q(V_*,V_*)+Av Q(M^jA,M^jA)`, `V_*=(I−M)^{−1}G`, `A=V₀−V_*`. This proves the finite-dimensional classification survives without capacity contraction when eigenvalue `1` is absent. If `1` is present, linear invisibility is insufficient: `M=diag(1,−1)`, `G=(1,0)`, `V₀=(0,1)`, `ℓ=0`, `Q(x,y)=xy` gives `V_j=(j,(−1)^j)`, `c₂(j)=j(−1)^j`, `W_N=(−1)^N[(log 2−1)N+O(1)]=Θ(N)` although `ℓ(v)=Q(v,v)=0` for the eigenvalue-1 direction.
- **Scope.** Abstract real Hilbert / finite-dimensional linear+quadratic tail models and scalar recursions only. **No actual 4D SU(2) Wilson, mass-gap, or Clay claim.** The actual-Wilson version of the tail-contraction/neutral-mode/capacity item remains `OPEN`; all counterexamples are in the stated abstract/model classes.
- **Constants.** `A_L>0`, `h>0`, `S_N=Σ_{j<N}(h+A_L(N−j))^{−1}=(1/A_L)\log N+O_h(1)`; exact witness values `1/2` vs `1/4`; exact `5/4` quadratic mean; `log 2−1`; neutral weights `b_k=1/(k log² k)`, `A=Σ_{k≥2}b_k∈(1.965,2.484)`, normalized `a_k=b_k/A`; all numerical constants below are explicitly labelled.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=20 FAIL=0 TOTAL=20`).
- **One-line public summary.** Boundary-case red-team of the total-contraction, neutral-mode, and capacity-contraction chain: exact counterexamples to a printed noise-propagation bound and noise-free total contraction, a pure-unitary neutral infinite-dimensional residual divergence, and finite-dimensional neutral robustness with hidden quadratic visibility at eigenvalue one.
- **Opening exploited → result → ledger status change.** Seed total-contraction inequality + neutral-mode classification + capacity-contraction obstruction → exact propagation repair, scalar noise-shift threshold, pure-neutral `Θ(log N/log log N)` residual theorem, and finite-dimensional robustness/hidden-Q counterexample. The ledger item on total contraction/neutral modes/capacity contraction is moved from "infinite-dimensional caveat OPEN" to four sharp scoped results: the printed bound is refuted and repaired; the noise criterion is sharp at `p=1`; semisimple neutral modes are proved harmless for log slope but refuted for `O_h(1)` in infinite dimension; finite-dim robustness is proved with explicit `B_eff` and the `λ=1` visibility criterion corrected to include quadratic/cross visibility. Actual-Wilson remains `OPEN`.

---

## 1. Total contraction with one-step noise: exact propagation, printed-bound erratum, and sharp noise shift

Let `h>0`, `A_L>0`, `u_j=h+A_L(N−j)` (`0≤j≤N−1`), `S_N:=Σ_{j<N}1/u_j=(1/A_L)\log N+O_h(1)`. Let `c_j∈[0,1]`, `P_j:=∏_{l<j}(1−c_l)` (`P_0=1`). Consider scalar tails obeying

```
Δ_{j+1}=(1−c_j)Δ_j+ε_j,     j≥0,  Δ_0 given,  ε_j∈R.
```

### 1.1 Exact solution and erratum (`PROVED` / `COUNTEREXAMPLE`)

By induction (`P_j=P_{j−1}(1−c_{j−1})`, `P_j/P_{l+1}=∏_{i=l+1}^{j−1}(1−c_i)`),

```
Δ_j = P_j Δ_0 + Σ_{l=0}^{j−1} (P_j/P_{l+1}) ε_l,        (1.1)
Σ_{j<N} Δ_j/u_j = Δ_0 Σ_{j<N} P_j/u_j
                  + Σ_{l=0}^{N−2} (ε_l/P_{l+1}) Σ_{j=l+1}^{N−1} P_j/u_j.   (1.2)
```

The proof step "iterate and exchange the finite double sum" therefore yields (1.2), not the printed expression `Σ_{j<N}(Σ_{l<j}P_lε_l)/u_j`. The printed inner coefficient is `P_l`; the exact coefficient of `ε_l` in `Δ_j` is `P_j/P_{l+1}`, and these are not pointwise comparable: `P_l≥P_j/P_{l+1}` can fail at `l=j−1` where `P_j/P_j=1≥P_{j−1}`.

**Exact counterexample to the printed bound.** Take `c_0=1/2`, `c_1=0`, `ε_0=0`, `ε_1=1`, `Δ_0=0`, `N=3`, `h=1`, `A_L=1`, so `u=(4,3,2)`. Then `Δ_1=0`, `Δ_2=1`, and the left side of the printed bound is `Δ_2/u_2=1/2`. The printed right side (with `L_c=1`) is `Σ_{j<3}(Σ_{l<j}P_lε_l)/u_j = (P_1ε_1)/u_2 = (1/2)(1)/2 = 1/4 < 1/2`. (Check `checks.py` A3b, exact Fractions.) The valid repaired inequality is (1.2), or equivalently

```
|Σ_{j<N}Δ_j/u_j| ≤ L_c‖Δ_0‖Σ_{j<N}P_j/u_j
                   + L_c Σ_{l<N−1}(|ε_l|/P_{l+1}) Σ_{l<j<N}P_j/u_j,
```

on each block where `P_{l+1}>0` (if `P_{l+1}=0`, all later `P_j=0` and that noise term is propagated with coefficient zero by (1.1)). All later statements use the exact formula (1.1)-(1.2), not the printed bound.

### 1.2 Homogeneous total contraction survives (`PROVED`)

If `ε_j=0` identically, then (1.2) reduces to `Δ_0Σ_{j<N}P_j/u_j`. If `Σc_j=∞` then `P_j=e^{Σ_{l<j}\log(1−c_l)}≤e^{−Σ_{l<j}c_l}→0`; splitting at a fixed `J` with `P_J≤ε`, the head `j<J` contributes `O_h(J/N)` and the tail `j≥J` at most `εS_N=(ε/A_L)\log N+O_h(1)`. Hence `(1/log N)Σ_{j<N}P_j/u_j=O(ε)` for every `ε>0`, so `W_N(Δ)=o(log N)` and the log slope is history-independent. If `Σc_j<∞` and `P_l>0`, then `P_j→P_∞>0` and `(1/log N)ΣP_j/u_j→P_∞/A_L` (the seed's necessity statement stands when the observable does not annihilate the limit). The seed's sufficiency sentence "without any rate assumption" is correct only in this homogeneous case.

### 1.3 Noise-forced counterexample and sharp threshold (`COUNTEREXAMPLE` / `PROVED`)

Take `0<γ≤2` (so `c_0=γ/2≤1`), `c_j=γ/(j+2)∈(0,1]`, `ε_j=(j+2)^{−p}` with `p>0`, and `Δ_0=0`. Then

```
P_j = ∏_{l<j}(1−γ/(l+2)) = Γ(j+2−γ)/(Γ(2−γ)Γ(j+2)) ~ j^{−γ}/Γ(2−γ),
```

and `Σc_j=∞`, `P_j→0`. By (1.1),

```
Δ_j = P_j Σ_{l=0}^{j−1} ε_l/P_{l+1}
    = P_j Γ(2−γ) Σ_{l=0}^{j−1} (l+2)^{−p} Γ(l+3)/Γ(l+3−γ).       (1.3)
```

After `Γ(j+2)/Γ(j+2−γ)~j^γ`, `P_j~j^{−γ}/Γ(2−γ)`; substituting `ε_l/P_{l+1}=Γ(2−γ)Γ(l+3)(l+2)^{−p}/Γ(l+3−γ) ∼ (l+2)^{γ−1−p}/Γ(2−γ)` and summing gives three regimes:

- **`p<1`:** `Δ_j ∼ j^{1−p}/((γ+1−p)Γ(2−γ))→∞`; `R_j` eventually leaves every bounded ball (not admissible for bounded tails).
- **`p=1` (critical):** `Δ_j→1/γ` exactly. For `γ=1`, `Δ_j=j/(j+1)` and `P_j=1/(j+1)` (exact Fractions, `checks.py` A1-A2); hence `W_N(Δ)/S_N→1`, `(1/log N)ΣΔ_j/u_j→1/A_L`. For general `γ∈(0,2]`, `Δ_j→1/γ` (`checks.py` A6: `γ=1/2`, `Δ_{120000}=1.9935→2`).
- **`p>1`:** `Δ_j=O(j^{−(p−1)})→0`; splitting at `N/2`, the early part is `O(N^{−(p−1)})` (or `O(N^{−1}\log N)` at `p=2`) and the late part `O(N^{−(p−1)}S_N)`, so `Σ_{j<N}Δ_j/u_j=o(\log N)` and the slope difference vanishes. Exact `p=2`: `Δ_j=(Σ_{l<j}1/(l+2))/(j+1)=(H_{j+1}−1)/(j+1)` (`checks.py` A4-A4b).

So for this canonical `Σc_j=∞` family, the exact boundary between history-independent and history-dependent log slope is `p=1`: any noise decaying slower than `1/(j+2)` destroys slope independence (or exits the bounded class), while faster decay restores it. The printed inequality's invalidity does not affect this example, where exact and printed inner sums happen to agree (`Σ_{l<j}P_lε_l=j/(j+1)=Δ_j` because `P_lε_l=1/((l+1)(l+2))` telescopes); the argument uses the exact (1.1).

These are scalar/model-class statements; they do not assert anything about actual Wilson step-to-step discrepancies.

---

## 2. Pure-neutral infinite-dimensional unitary cascade: residual divergence (`COUNTEREXAMPLE` in the abstract Hilbert class)

### 2.1 Construction

Let `b_k:=1/(k(log k)²)` for `k≥2`, `A:=Σ_{k≥2}b_k∈(1.96,2.49)` (decreasing integral test; `checks.py` B1), and `a_k:=b_k/A` so `a_k>0`, `Σ_{k≥2}a_k=1`. Let

```
H := ⊕_{k≥2} R²,    θ_k:=2π/2^k ∈ (0,π/2],
U := ⊕_{k≥2} R(θ_k)  (rotation by θ_k on the k-th plane),
V_0 := β := (√a_k,0)_{k≥2} ∈ H,    ‖V_0‖=‖β‖=1.
```

Define the linear tail cascade `V_{j+1}=U V_j` (so `R_G=0`, `V_j=U^jV_0`), the bounded functional `ℓ(w):=⟨β,w⟩`, and `c₂(j):=c₂⁰+ℓ(V_j)` (so `c₂^loc(w)=c₂⁰+ℓ(w)`, linear, `Q=0`). Then

```
ℓ(U^j V_0)=Σ_{k≥2} a_k cos(j θ_k),    c₂(j)=c₂⁰+Σ_{k≥2} a_k cos(j θ_k).    (2.1)
```

**Spectral properties.** `U` is orthogonal (unitary), hence normal and semisimple. On the `k`-th plane its eigenvalues are `e^{±iθ_k}`, all of modulus `1`; `θ_k∈(0,π/2]` so none equals `1 (mod 2π)`. Because `θ_k→0`, `1∈σ(U)` as an accumulation point of the spectrum, but `1` is **not an eigenvalue**: `Uw=w` forces `(R(θ_k)−I)w_k=0` on each plane, and `R(θ_k)−I` is invertible for `θ_k≠0`, so `w=0`. All eigenvalues are semisimple, `‖V_j‖=1` for every `j`, and `|c₂(j)−c₂⁰|≤Σa_k=1`. No eigenvalue `|λ|>1`, no Jordan block, no eigenvalue `1`, and the orbit is bounded.

### 2.2 Kernel bound (`PROVED` lemma)

For `|z|=1`, `z≠1`, `h,A_L>0`,

```
|L_N(θ)| := |Σ_{m=1}^N e^{−imθ}/(h+A_L m)| ≤ C_h (1 + log(1/|1−e^{−iθ}|)),   uniformly in N≥1,    (2.2)
```

with `C_h` independent of `N,θ`. Proof: write `1/(h+A_L m)=(1/A_L)(1/m)−h/(A_L m(h+A_L m))`; the second part is absolutely summable with sum `≤(h/A_L²)Σm^{−2}`. For `|z|=1,z≠1,θ∉2πZ`, split `Σ_{m=1}^N z^m/m` at `M=⌊1/|sin(θ/2)|⌋` (or `⌊1/θ⌋`): the finite head is `≤1+log M≤C+log(1/|1−z|)`, and the tail is `≤(2/|1−z|)(1/M)+Σ_{m>M}|1/m−1/(m+1)|≤C`. (In `L_N` the phase is `z=e^{−iθ}`.) For `θ=θ_k=2π/2^k`, `|1−e^{−iθ_k}|=2 sin(θ_k/2)≥cθ_k`, so

```
|L_N(θ_k)| ≤ C₁ (1+k)   for all N≥1, k≥2.    (2.3)
```

(`checks.py` B4 samples (2.2) with ratio at most 0.092.)

### 2.3 Shooting log slope is `c₂⁰`, but the residual diverges (`PROVED`)

Let `W_N(c₂):=Σ_{j<N}c₂(j)/u_j`, `W_N(c₂)=c₂⁰ S_N+T_N` where `T_N:=Σ_{j<N}ℓ(V_j)/u_j=Σ_{k≥2}a_k Re[e^{iNθ_k}L_N(θ_k)]` (the finite sum interchange is justified by absolute convergence: `Σ_jΣ_k a_k|cos|/u_j≤S_N<∞`).

**Upper bound (all `N`).** Let `K:=⌊log₂ N⌋`.
- For `k≤K`: use (2.3), so `Σ_{k≤K}a_k(1+k) = (1/A)Σ_{k≤K}(1+k)/(k log²k) ≤ C K/log²K` (since `(1+k)/(k log²k)≤2/log²k` and `Σ_{k≤K}1/log²k=O(K/log²K)`).
- For `k>K`: use the trivial `|L_N(θ_k)|≤S_N` and `Σ_{k>K}a_k=(1/A)Σ_{k>K}b_k=O(1/\log K)` by the integral test. Contribution `O(S_N/\log K)=O_h(\log N/\log\log N)`.

Hence `T_N=O_h(\log N/\log\log N)` globally, so `T_N/\log N→0` and

```
W_N(c₂)/(S_N) = c₂⁰ + T_N/S_N → c₂⁰.    (2.4)
```

The shooting log-slope coefficient (`B_eff` as the normalized weighted average) exists and equals `c₂⁰`, independent of the neutral amplitude.

**Lower bound along `N=2^M`.** At `N=2^M`, for `k≤M` we have `Nθ_k=2π·2^{M−k}∈2πZ`, so `e^{iNθ_k}=1` and the head contribution is `Σ_{k=2}^M a_k Re L_N(θ_k)`. For `θ_k≤π/2`, the limiting real part satisfies `Re L_∞(θ_k)≥(1/A_L)\log(1/θ_k)−C_h` (from `Σ cos(mθ)/m=−log(2 sin(θ/2))` and the absolutely summable `h`-correction); for `k≤M` the tail `Σ_{m>N}` is `O(1/(Nθ_k))=O(1)` uniformly because `Nθ_k≥2π`. Since `log(1/θ_k)=k\log 2−\log(2π)`, for `k≥k₀` we get `Re L_N(θ_k)≥c₁ k−C₂`. Hence the head is `≥Σ_{k=k₀}^M a_k(c₁k−C₂) = Ω(M/log²M)` (actually positive for large `M`). For the tail `k≥M+3`: for every `0≤j<N`, `0≤jθ_k<Nθ_k=2π/2^{k−M}≤π/4`, so `cos(jθ_k)≥1/√2`; therefore, swapping the absolutely convergent `j,k` sums,

```
T_N ≥ Σ_{k≥M+3} a_k (1/√2) S_N + head
    ≥ (1/√2) S_N · (1/A) Σ_{k≥M+3} 1/(k log²k)
    ≥ (1/√2) S_N /(A log(M+3)).                                     (2.5)
```

Since `S_N=(1/A_L)M\log 2+O(1)` and `N=2^M`, `M∼\log N`, `log(M+3)∼\log\log N`. Thus along `N=2^M`,

```
T_N ≥ c' log N/log log N,     W_N(c₂)=c₂⁰ S_N+Θ(log N/log log N).   (2.6)
```

Combining with the upper bound, `T_N=Θ(log N/log log N)` along `N=2^M` and `O(log N/log log N)` for all `N`. Consequently the shooting residual `W_N(c₂)−c₂⁰S_N` is unbounded; `O_h(1)` two-sided pinning fails, even though the log-slope coefficient `c₂⁰` exists and every mode is semisimple with `|λ|=1`, `λ≠1`. (`checks.py` B2-B5 verify alignment, orthogonality, the kernel bound, and the growth of truncated `T_{2^M}`.)

**Interpretation.** In finite dimension finitely many frequencies cannot align at `N=2^M` for arbitrarily large `M` while also having a tail of modes with `Nθ_k≪1`; the infinite tail is the obstruction. Capacity contraction (`∃a,ρ<1: ‖M^a‖≤ρ`) kills it immediately; weaker bundles need a quantitative weighted-Dini condition, not just spectral exclusion of `1` and semisimplicity. This is a pure-unitary counterpart of the prior diagonal-contraction CE-1/CE-2 examples: here there is no contraction at all, `‖V_j‖=1`, `R_G=0`, and `c₂(j)` oscillates rather than converging.

---

## 3. Finite-dimensional neutral classification: robust theorem and hidden quadratic visibility

### 3.1 Robust finite-dimensional theorem (`PROVED`)

Let `H` be finite-dimensional real (or complex), `V_{j+1}=MV_j+G`, `c₂(j)=c₀+ℓ(V_j)+Q(V_j,V_j)` with `ℓ` linear and `Q` symmetric bilinear, and `u_j=h+A_L(N−j)` with `h>0`. Assume:

1. `M` has no eigenvalue with `|λ|>1`;
2. every eigenvalue with `|λ|=1` is semisimple (diagonalizable on the unit-circle spectral subspace);
3. `1∉σ(M)`.

Then `(I−M)` is invertible; put `V_*:=(I−M)^{−1}G` and `A:=V₀−V_*`. The orbit is `V_j=V_*+M^jA`. Decompose `M^jA=s_j+n_j` into stable part `s_j` (`‖s_j‖≤Cρ^j`, `ρ<1`) and neutral part `n_j=Σ_{a∈I}λ_a^j A_a` with `|λ_a|=1`, `λ_a≠1`. Then

```
c₂(j)=c₀+ℓ(V_*)+Q(V_*,V_*)
      + [2Q(V_*,n_j)+ℓ(n_j)] + Q(n_j,n_j)
      + [terms involving s_j, decaying like O(ρ^j)].
```

The middle bracket expands in characters `μ^j` with `μ` on the unit circle. A character with `μ=1` is constant and contributes to the harmonic mean; every character with `μ≠1` satisfies, by summation by parts with `z=μ` (or `z=μ̄`, reversing `m=N−j`),

```
|Σ_{j<N} μ^j/(h+A_L(N−j))| ≤ C_h/|1−μ|,
```

uniformly in `N`. Stable terms `ρ^j/u_j` are bounded by `C/h` in weighted sum since `u_j≥h`. Therefore

```
W_N(c₂)=B_eff S_N+O_h(1),                                                   (3.1)
B_eff = c₀+ℓ(V_*)+Q(V_*,V_*)
        + lim_{J→∞} (1/J) Σ_{j=0}^{J−1} Q(M^jA,M^jA),                       (3.2)
```

where the limit exists because the averaged sequence is a finite sum of characters and equals the sum of coefficients of characters `μ=1`. (The linear cross `2Q(V_*,n_j)+ℓ(n_j)` has zero average because `λ_a≠1`.) In particular, semisimple unit-circle eigenvalues `λ≠1` are harmless for the log slope and for the `O_h(1)` remainder in finite dimension, and `B_eff` is exactly the Cesàro/character mean; the homogeneous amplitude `A` enters only through the quadratic term in (3.2). This makes the seed classification rigorous under hypotheses 1-3 rather than just a list of behaviors.

### 3.2 Hidden quadratic visibility at eigenvalue `1` (`COUNTEREXAMPLE`, finite-dimensional model class)

Hypothesis 3 cannot be relaxed to "eigenvalue `1` is linearly invisible". Let `M=diag(1,−1)`, `G=(1,0)`, `V₀=(0,1)`, `c₀=0`, `ℓ=0`, `Q((x,y),(x,y))=xy` (so `Q(v,v)=0` for `v=(1,0)`, and `ℓ(v)=ℓ((0,1))=0`). Then `V_j=(j,(−1)^j)` and

```
c₂(j)=Q(V_j,V_j)=j(−1)^j,     |c₂(j)|→∞.
```

With `h=A_L=1`, writing `m=N−j` gives

```
W_N(c₂)=Σ_{j=0}^{N−1} j(−1)^j/(1+N−j)
 =(−1)^N[ N Σ_{m=1}^N (−1)^m/(m+1) − Σ_{m=1}^N m(−1)^m/(m+1) ]
 =(−1)^N[(log 2−1)N+O(1)].                                                 (3.3)
```

Indeed `Σ_{m=1}^∞(−1)^m/(m+1)=log 2−1≠0` and `m/(m+1)=1−1/(m+1)` gives a bounded alternating remainder. Thus `|W_N|=Θ(N)`: no finite log-slope coefficient exists and `W_N/(c₂⁰S_N)` diverges like `N/log N`. The linear eigenvalue-`1` direction `(1,0)` is invisible to `ℓ` and even has `Q(v,v)=0`, and the `−1` direction alone is harmless (`ℓ=0` and no `1`-component), yet the **cross** quadratic term `Q(v,w)` with `w=(0,1)` makes the weighted residual explode. (`checks.py` C1-C2 exact Fractions + numeric ratio `−0.30218→−0.30625→log2−1=−0.30685`.)

The correct visibility condition at `λ=1` is therefore both linear and quadratic/cross: for every generalized/neutral component emitted by `V₀,G` in the eigenvalue-`1` spectral projection, one needs `ℓ(v)=0` and `Q(v,w)=0` for all bounded neutral/forcing components `w` (equivalently the polynomial part of `V_j` is invisible to `c₂`), not merely `ℓ(v)=Q(v,v)=0`. As a consistency check, the harmless finite-dimensional semisimple example `M=−1,G=1,ℓ=1,Q=0` gives `V_j=(1−(−1)^j)/2`, `W_N=½S_N+O(1)` (`checks.py` C3, residual `0.1486→0.1531`); the order-4 rotation quadratic mean is exactly `tr(Q)|A|²/2=5/4` (`checks.py` C4); and a size-2 Jordan block at `λ=−1`, `c₂(j)=j(−1)^{j−1}`, grows as `Θ(N)=Θ(N^{r−1})` with `r=2` (`checks.py` C5: `T_{40}=12.09`, `T_{160}=48.90`), consistent with the seed Jordan-block exponent.

---

## 4. Ledger action, scope, and limits

- **Total contraction/infinite-dimensional cascade (ledger item moved).** The printed noise bound in the seed total-contraction lemma is refuted by an exact rational witness and replaced by the exact propagation formula (1.1)-(1.2). Homogeneous `Σc_j=∞` sufficiency stands. With nonzero `ε_j`, the claim is false without rate control; for `c_j=γ/(j+2)`, `ε_j=(j+2)^{−p}`, the sharp boundary is `p=1` with shift `1/(γA_L)`, `p>1` vanishing, `p<1` exit.
- **Neutral modes (ledger item moved).** Finite-dimensional classification is proved robust with explicit `B_eff` and `O_h(1)` remainder when `1∉σ(M)` and unit-circle spectrum is semisimple. Hidden quadratic/cross visibility at `λ=1` is a sharp finite-dimensional counterexample to linear-only visibility. In infinite dimension, a pure-unitary semisimple neutral cascade (all `|λ|=1`, `λ≠1`, no eigenvalue `1`, bounded orbit, weights in `ℓ¹`) has a well-defined shooting log slope `c₂⁰` yet residual `Θ(log N/log log N)` along `N=2^M`; semisimple neutral modes are harmless for slope but not for the `O_h(1)` remainder. Capacity contraction (or quantitative spectral-gap/Dini control) remains necessary.
- **Actual-Wilson scope.** All four results are abstract Hilbert-space, finite-dimensional, or scalar-model statements. No actual 4D SU(2) Wilson theorem, mass gap, or Clay claim follows; the actual-Wilson tail-contraction/capacity/neutral-exclusion target stays `OPEN`.
- **Reproducibility.** From the working directory, `python3 checks.py` prints 20 PASS / 0 FAIL and writes `checks.log`; pure Python 3 stdlib (`fractions`, `math`, `cmath`), deterministic, no file/network reads, no seed imports. Sections A (exact rational noise formulas and threshold numerics, 10 checks), B (pure-neutral construction, 5 checks), C (finite-dimensional neutral/Q-visibility/Jordan, 5 checks). Float computations are illustrative checks of proved inequalities/limits and are labelled numeric in the log.
- **Limits.** The Hilbert-space counterexamples are weighted `ℓ²` rotation-block cascades with linear `c₂`; they refute infinite-dimensional weakenings of the neutral-mode and capacity-contraction statements, not any actual Wilson estimate. Constant factors in lower bounds are not optimized. Credits: prior seed reports on the total-contraction criterion, certified place/constant checks, finite-dimensional neutral modes, and the capacity-contraction obstruction (read-only); no external source is used and no external material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
