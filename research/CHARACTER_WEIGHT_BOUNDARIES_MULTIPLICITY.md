# Boundary failures of normalized uniform character weights and of the class-function reduction in nonabelian Peter-Weyl norms

## Summary

We audit the finite-group class-function contraction theorem for KP-to-weighted-character-norm transfer at the same activity budget (`Ω C(G,w) ≤ 1`, where `Ω = atanh(1/(4e))/(1/(4e)) = 1.002833881…`) and sharpen its boundary in two directions.

1. **Normalized uniform class weights fail beyond Z2.** For every prime `p ≡ 3 mod 4`, `p ≥ 19` (first case `Z_19`), and every prime `p ≡ 1 mod 4`, `p ≥ 181`, the quadratic-character (Legendre) class function gives a certified lower bound on the unweighted character `l¹` constant implying `Ω C_norm > 1`. Hence normalized uniform weights `w_k = 1/√(p−1)` do not imply weighted `(CF)_SN` at the same KP budget on these cyclic groups, for every positive reference and admissible budget. The first case `Z_19` has an explicit rational counterexample at `η=919/10000, a=1, θ*=1/4`; `Z_11` is safe (`Ω C_norm ≤ 0.998681<1`), locating the exact transition.
2. **The class-function normalization does not extend to the full nonabelian Peter-Weyl matrix-coefficient basis.** Defining the full weighted coefficient norm by `Σ_{ρ≠1} w_ρ Σ_{ij}|<f,√d_ρ ρ_{ij}>|`, the exact contraction factor is `(Σ_{ρ≠1} d_ρ² w_ρ²)^{1/2}`, not `(Σ w_ρ²)^{1/2}`. On `Q_8`, the class-safe normalized weights `w_ρ=1/2` (class-function constant `7/8`, same-budget safe) give exact full-basis constant `C_PW(Q8,1/2) = 7/8 + √2/4 = 1.228553… > 1`, attained by an explicit non-class sign function and yielding an exact same-budget counterexample. The multiplicity-corrected uniform weight `1/√7` is safe (`C_PW = 0.928699…`).
3. For SU(2), the class-function profile `w_d ∝ 1/d` has `Σ d² w_d² = ∞` in the full basis; the multiplicity-corrected sufficient condition `Ω(Σ d² w_d²)^{1/2} ≤ 1` is satisfied by `w_d ∝ d^{-2}`. Necessity for SU(2) full matrix coefficients is left open.

All results are finite-group or one-site function/Peter-Weyl model-class results. No actual four-dimensional SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, or mass-gap statement is proved; those remain open.

## 1. Class-function audit and constants

For a finite group `G` with `m` irreps, class functions `f=Σ_ρ a_ρ χ_ρ`, and weights `w_ρ≥0`, the sharp weighted character norm satisfies
`C(G,w) = max_{ε∈{±1}^{classes}} Σ_{ρ≠1} w_ρ |(1/|G|) Σ_j |C_j| ε_j χ_ρ(C_j)|`,
`||f||_{CF,w} = Σ w_ρ|a_ρ(f)| ≤ C(G,w)||f||_∞`.
For `ε_0 = 1/(4e)` and `Ω = atanh(ε_0)/ε_0 = 1.002833881185…`, `(UCA*)` implies weighted `(CF)_SN` at the same budget whenever `Ω C(G,w) ≤ 1`, and this is sharp including the endpoint `Ω C=1`. We independently re-derived the exact six-group table (`Q_8,D_4: C_unw=7/4`, `S_3,Z_3: 4/3`, `Z_4: 3/2`, `Z_2: 1`), the corrected same-budget thresholds `c*_RT=1/(Ω C_unw)`, the adapted-reference counterexamples, the endpoint identity `e·atanh(ε_0)/Ω=1/4`, and the SU(2) class-function ℓ² criterion `||w||_2/π ≤ C_SU2(w) ≤ ||w||_2`; no error was found in the class-function statements.

## 2. Legendre/Gauss-sum boundary on cyclic groups

Let `G=Z_p` (p odd prime), `χ` the quadratic character mod p, `h(0)=1`, `h(x)=χ(x)` for `x≠0`. For `k≠0`, `p a_k(h)=1+χ(k)τ` (up to conjugation), where the Gauss sum satisfies `τ²=χ(−1)p`.

- If `p ≡ 3 mod 4`, `τ=±i√p`, so `|p a_k(h)|²=1+p` for every `k≠0`; thus `Σ_{k=1}^{p−1}|a_k(h)| = (p−1)√(p+1)/p`. With normalized uniform weights `w_k=1/√(p−1)`, the norm is exactly `√(1−1/p²)` for `h`. It exceeds `1/Ω` iff `p² > Ω²/(Ω²−1) = 177.18…`; the first prime `3 mod 4` is `p=19`, and all such primes `p≥19` fail. `p=3,7,11` are safe; for `p=11`, `Ω C_norm ≤ 0.998681<1`.
- If `p ≡ 1 mod 4`, `τ=±√p` is real, and `Σ_{k=1}^{p−1}|a_k(h)| = (p−1)/√p`, giving normalized norm `√(1−1/p)`. This exceeds `1/Ω` iff `p > 177.18…`; `p=173` is safe and `p=181` is the first prime `1 mod 4` failure.

**Explicit Z19 counterexample.** Take `p=19`, `w_k=1/√18`, `η=919/10000`, `a=1`, `θ*=1/4`. The sign function above has `p_+=10/19`, `p_−=9/19`; set `g=1/(2p_+)` on `{h=+1}` and `1/(2p_−)` on `{h=−1}`. Then `g>0`, `mean(g)=1`, `mean(gh)=0`, so `f_±=g(1±ηh)` are positive normalized densities with activities `w_±=±ηh` and `eη<1/4`. Since `h²=1`, `W_±=−log(1±ηh)=c_±±atanh(η)h`, hence
`||W_+−W_-||_{CF,w} = 2 atanh(η)·(6√10/19)`.
Exact rational bounds `atanh(η)>η+η³/3`, `√10>3162277660/10^9`, and `e>E_LB` (Taylor partial sum) certify `4 e (η+η³/3)(6√10/19) > 1`, i.e. `2 atanh(η)(6√10/19) > 1/(2e)`. Same-budget bounds for both parities would instead give `||W_+−W_-|| ≤ 2e^{−1}θ_W ≤ 1/(2e)`, contradiction.

Additional exact scans give `C_unw(S_2..S_7)=1,4/3,11/6,23/10,37/12,257/72` and `C_unw(Z_2²,Z_2³,Z_2⁴)=3/2,9/4,15/4`; normalized uniform weights are safe on all these except `Z_2=S_2`.

## 3. Full Peter-Weyl matrix-coefficient basis

Let `e^ρ_{ij}(g)=√d_ρ ρ_{ij}(g)` be the orthonormal Peter-Weyl basis in `L²(G)` with normalized Haar inner product. For weights `w_ρ≥0` define `||f||_{PW,w}=Σ_{ρ≠1}w_ρΣ_{ij}|<f,e^ρ_{ij}>|`. Cauchy-Schwarz and Parseval yield
`||f||_{PW,w} ≤ (Σ_{ρ≠1} d_ρ² w_ρ²)^{1/2} ||f||_2 ≤ (Σ_{ρ≠1} d_ρ² w_ρ²)^{1/2} ||f||_∞`.
The bound is sharp in `L²`, and by convexity `C_PW(G,w)=sup_{||f||∞≤1}||f||_{PW,w}=max_{h∈{±1}^G}||h||_{PW,w}`. For activities `u` with `sup|u|≤ε≤1/(4e)`, `−log(1+u)=c+atanh(ε)h` with a constant `c` killed by nontrivial coefficients, so `Ω(Σ d_ρ² w_ρ²)^{1/2} ≤ 1` is sufficient for same-budget transfer.

**Exact Q8 evaluation.** For `Q_8={±1,±i,±j,±k}` with the 2D irrep `Mi=diag(i,−i)`, `Mj=[[0,1],[-1,0]]`, `Mk=MiMj`, enumerating all 256 sign functions shows every full norm lies in `Q(√2)` (2D squared magnitudes in `{0,4,8}`). Exact maxima:
- `C_PW(Q8,1) = 7/4 + √2/2 = 2.457106…`;
- `C_PW(Q8,1/2) = 7/8 + √2/4 = 1.228553…`, attained by `h=(1,1,1,−1,1,−1,1,−1)`.
At those same weights the class-function constant is `7/8`, and `Ω·7/8=0.87748<1`. The full value exceeds `6/5 > 1/Ω`. With the adapted reference `g=4/5` on `{h=+1}`, `g=4/3` on `{h=−1}`, and `f_±=g(1±ηh)`, `η=919/10000`, the same-budget bounds force `2atanh(η)(7/8+√2/4) ≤ 1/(2e)`, contradicted by the certified rational inequality `4 e (η+η³/3)(6/5) = 1.202… > 1`. Thus the class-function/non-central reduction is load-bearing. The multiplicity-corrected uniform weight `w_ρ=1/√7` gives `C_PW=√(57/112+√2/4)=0.928699…` and `Ω C_PW<0.953<1`.

For SU(2), the full Peter-Weyl basis has `d²` coefficients per spin `d≥2`; the class profile `w_d∝1/d` has `Σ d²w_d²=∞`, while the corrected profile `w_d∝d^{-2}` satisfies `Σ d²w_d²<∞` and gives a safe sufficient same-budget condition when scaled by `1/Ω`. Necessity for the full SU(2) matrix-coefficient norm is open.

## 4. Verification and scope

A deterministic pure-stdlib check script (no external files) certifies all rational inequalities, exact finite-group enumerations, Gauss-sum magnitude identities (numeric cross-check), exact `Q(√2)` comparisons on Q8, and the Q8 same-budget contradiction; final result: 92 PASS / 0 FAIL, stderr empty. Scope is finite-group class-function and full Peter-Weyl function model classes only; all actual four-dimensional SU(2) Wilson targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
