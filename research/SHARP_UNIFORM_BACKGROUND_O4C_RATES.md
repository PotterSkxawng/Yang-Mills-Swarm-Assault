# Sharp uniform-in-background O4c kernel and torus-comparison rates from LOC2*

## Integrator card

| Field | Entry |
|---|---|
| Exact claims / labels | **Theorem 1** (sharp kernel rate): under `(LOC2*)` with constants uniform in background `A∈D_{r0/2}`, `|Π^{(2)}_{μν}(x;A)| ≤ [c₂\|B(x)\|²S₄(δ₀/2)² + c₄\|B(x)\|⁴S₄(δ₀/4)⁴ + c₆\|B(x)\|⁶S₄(δ₀/6)⁶] e^{-δ₀\|x\|_1}`, and pure-exponential corollary with any rate `δ<δ₀` and explicit `C₅^{(2)}(δ)`; optimal rate `δ₀` sharp in the abstract `(L2*)` factor class - `PROVED-CONDITIONAL` on `(LOC2*)`. **Theorem 2** (sharp torus rate): any `κ<min(κ₀,δ₀/4)` is achieved in `|Π^{(T_ℓ),2}−Π^{(2)}|≤C_V(κ)e^{-κℓ}`; optimal rate `min(κ₀,δ₀/4)` - `PROVED-CONDITIONAL` on `(LOC2*)` incl. `(L3*)`. **Theorem 3** (exact combinatorics): 23 pairings/463 monomials/`(m,n)` distribution/`c0` histogram independently reproduced - `PROVED`. Exact `K_n(ε)` absorption formula and lower-bound extremal - `PROVED`. |
| Scope | Conditional implication from the abstract localisation package `(LOC2*)` on `D_{r0/2}`; constants depend only on `(A₀,δ₀,κ₀)` and target rate, uniformly in background, step, history, torus, `g`. No unconditional actual 4D SU(2) Wilson theorem: literal print derivation of `(LOC2*)`/`(W),(H),(A),(TL),(B5')` remains `OPEN`. |
| Constants | `c₂=4A₀²+9A₀³`, `c₄=27A₀³+48A₀⁴`, `c₆=375A₀⁵`; `S₄(γ)=((1+e^{-γ})/(1-e^{-γ}))⁴`; `K_n(ε)=max(1, e^{4ε}(n/(eε))^{4n})`; `C₅^{(2)}(δ)=c₂S₄(δ₀/2)²K₂+c₄S₄(δ₀/4)⁴K₄+c₆S₄(δ₀/6)⁶K₆` with `ε=δ₀−δ`. Certified sample (`A₀=1`, `δ₀=12 ln2`): `C₅_old=7.9145148462e7…7.9145148463e7`; `C₅^{(2)}(δ₀/2)∈[3.31320589e8,3.31320590e8]`; `C₅^{(2)}(3δ₀/4)∈[1.35707076e12,1.35707077e12]`. |
| Files | `REPORT.md`, `CLAIM.md`, `w39_209_checks.py`, `w39_209_checks.log` (`SUMMARY PASS=38 FAIL=0 TOTAL=38`), `table_w39_209_constants.csv`, `table_w39_209_kernel_bounds.csv`. |
| One-line public summary | Exact spanning-tree/leg counting doubles the LOC2*→O4c kernel decay-rate ceiling from `δ₀/2` to `δ₀` and raises the finite-torus comparison ceiling to `min(κ₀,δ₀/4)`, with certified constants and sharp rate frontiers. |
| Opening exploited | Seed O4c/LOC2 constant package: polynomial-free spanning-tree kernel bound `C₅_old` at rate `δ₀/2`, finite-torus split `κ_V=min(κ₀/2,3δ₀/16)` (stale copy `min(κ₀/2,δ₀/16)`), inside-ball `c₀≤2` histogram `0:1524,1:622,2:37`, and a `(1+|x|)^{24}`-absorption argument that discarded a factor 2 in the decay rate. |
| Ledger item moved | C11-L1 conditional O4c/LOC2 uniform-in-background constant package: kernel rate upgraded from `δ₀/2` to `δ₀` (supremum), torus rate from `min(κ₀/2,3δ₀/16)` to `min(κ₀,δ₀/4)` (supremum), `c0` histogram independently confirmed, background-ball constants made explicit on `D_{r0/2}`. Actual-Wilson unconditional `(O4c)` and the print readings remain `OPEN`. |

---

## 0. Bottom line

1. **New sharp kernel rate (`PROVED-CONDITIONAL` on `(LOC2*)`).** For each differentiated Wick monomial with `m` base factors and `n` internal fluctuation sums (`n≤6`), summing the tree-localised factor bounds by a factor-graph union lower bound gives
   `Σ_internal |monomial| ≤ A₀^m |B(x)|^n S₄(δ₀/n)^n e^{-δ₀|x|₁}`,
   where `B(x)=Π_μ[min(0,x_μ),max(0,x_μ)]∩Z⁴`. Summing over the exact 463 monomials yields Theorem 1. Since `|B(x)|^n ≤ ((|x|₁+4)/4)^{4n}`, absorbing the polynomial into any rate `δ<δ₀` gives a pure exponential with explicit `K_n(δ₀−δ)`; hence the exact exponential-rate ceiling is `δ₀` (supremum, not attained because of the `|B|^n` prefactor), improving the inherited `δ₁^{(2)}=δ₀/2` by a factor `2`.
2. **Sharpness (`PROVED` in the abstract `(L2*)` factor-bound class).** The single `qC` monomial `q_{ij}∂_{A(0)}∂_{A(x)}C_{ij}` saturated on `i=j∈B(x)` contributes `A₀²|B(x)|e^{-δ₀|x|₁}∼D⁴e^{-δ₀D}`, so no exponent `>δ₀` can hold; the rate `δ₀` inequality is therefore exact.
3. **New sharp torus-comparison rate (`PROVED-CONDITIONAL` on `(LOC2*)` incl. `(L3*)`).** Exact `c0` enumeration (`c0≤2`, histogram `0:1524,1:622,2:37`) gives inside-ball error `O(ℓ⁸e^{-κ₀ℓ})`, hence any rate `<κ₀`; outside-ball tail (at least one fluctuation index outside the `ℓ/4` ball) gives any rate `<δ₀/4` (sharp: one leg at distance `⌊ℓ/4⌋+1`). Combining, every `κ<min(κ₀,δ₀/4)` is achieved; the optimal rate ceiling is `min(κ₀,δ₀/4)`, improving `min(κ₀/2,3δ₀/16)` (and the stale `min(κ₀/2,δ₀/16)`).
4. **Uniform-in-background constant statement.** Because `(L2*)` is assumed uniformly for `A∈D_{r0/2}`, Theorems 1-2 hold with constants depending only on `(A₀,δ₀,κ₀)` and the chosen rate, uniformly over every background ball `B_r(A_*)` with `sup_b|A_*(b)|+r<r₀/2`. This supplies the constant-uniformity half of the `UNIFORM_BALL_O4C` gap conditional on `(LOC2*)` on that ball; deriving `(LOC2*)` from the literal printed inputs remains `OPEN`.
5. **Independent exact certification (`38 PASS / 0 FAIL`).** Pure-stdlib exact enumeration confirms 23 pairings, 463 monomials, `(m,n)` distribution `{(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375}`, connectedness, cross-edge split `9+6`, `c0` histogram `1524/622/37` over 2183 `(monomial,error-factor)` pairs, Steiner identity `T({0,x,v})=|x|₁+dist(v,B(x))`, the union lower bound, rational-interval enclosures of `ln2`, `e`, and the certified constant table.

---

## 1. Setting and notation

Assume `(LOC2*)` of the canonical O4c/LOC2 reduction on `D_{r0/2}={A: sup_b|A(b)|<r₀/2}` with constants `A₀≥1, Γ₀≥1, δ₀>0, κ₀>0` independent of step, admitted history, torus and `g`. In particular, for every base factor `t_F` (covariance entry `C_A(i,j)` or homogeneous coefficient tensor of `W_{A,1}` of degree `1,3` or `W_{A,2}` of degree `2,4`), every multiset `B=(b₁,…,b_p)` of background bonds, `p∈{0,1,2}`, and every `A∈D_{r0/2}`:
`|∂_{A(b₁)}⋯∂_{A(b_p)}t_F(A)| ≤ A₀ e^{-δ₀ T(B∪F)}`   `(L2*)`,
and torus locality `(L3*)`: `|∂^p_B t_F^{T_ℓ}(A)−∂^p_B t_F^∞(A)|≤A₀e^{-κ₀ℓ}` for `ℓ≥ℓ₀` and all arguments in the `ℓ/4` ball. `T(S)` is the length (edge count) of a smallest connected subgraph of the ℓ¹ lattice spanning `S`. Set `q=e^{-δ₀}`, `S₄(γ)=Σ_{z∈Z⁴}e^{-γ|z|₁}=((1+e^{-γ})/(1-e^{-γ}))⁴`, and `B(x)=Π_μ[min(0,x_μ),max(0,x_μ)]∩Z⁴` for `x∈Z⁴`.

The object is `Π^{(2)}_{μν}(x;A)=∂_{A_μ(0)}∂_{A_ν(x)}F₂(A)` with `F₂=z₂(A)−z₂(0)`, `z₂=E_A[W_{A,2}+½W_{A,1}²]`, `W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l`.

---

## 2. Theorem 1 - sharp kernel bound and rate `δ₀`

**Lemma 1 (factor-union lower bound; `PROVED`).** Fix one differentiated Wick monomial with `m` base factors, `n` internal fluctuation indices `v₁,…,v_n∈Z⁴`, and factor graphs connected through the Wick contractions. For each factor `f` let `S_f` be its fluctuation indices together with any derivative anchors from `{0,x}` assigned to it. Then
`Σ_{f=1}^m T(S_f) ≥ T({0,x}∪{v_i}) ≥ |x|₁ + max_i dist_1(v_i,B(x)) ≥ |x|₁ + (1/n)Σ_i dist_1(v_i,B(x))`.
*Proof.* The union of minimal trees spanning each `S_f` is connected (the factor hypergraph on the fluctuation variables is connected; anchors attach to factor nodes) and spans `{0,x}∪{v_i}`; hence its total edge count `Σ_f T(S_f)` is at least the minimal Steiner length `T({0,x}∪{v_i})`. Monotonicity of Steiner length and the exact three-terminal identity `T({0,x,v})= (|x|₁+|v|₁+|x−v|₁)/2 = |x|₁+dist_1(v,B(x))` (coordinatewise median; checked exhaustively in checks C1-C3) give the first two inequalities; `max≥average` gives the third. ∎

**Theorem 1 (`PROVED-CONDITIONAL` on `(LOC2*)`).** For every `A∈D_{r0/2}`, every `x∈Z⁴` with `D=|x|₁` and every pair `(μ,ν)`:
```
|Π^{(2)}_{μν}(x;A)| ≤ { c₂ |B(x)|² S₄(δ₀/2)² + c₄ |B(x)|⁴ S₄(δ₀/4)⁴ + c₆ |B(x)|⁶ S₄(δ₀/6)⁶ } e^{-δ₀ D},
c₂ = 4A₀²+9A₀³,   c₄ = 27A₀³+48A₀⁴,   c₆ = 375A₀⁵.
```
Consequently, for every `0<δ<δ₀`, with `ε=δ₀−δ` and `K_n(ε)=max(1, e^{4ε}(n/(eε))^{4n})`:
```
|Π^{(2)}_{μν}(x;A)| ≤ C₅^{(2)}(δ) e^{-δ D},
C₅^{(2)}(δ) = c₂ S₄(δ₀/2)² K₂(ε) + c₄ S₄(δ₀/4)⁴ K₄(ε) + c₆ S₄(δ₀/6)⁶ K₆(ε).
```
*Proof.* By the Wick expansion there are exactly 23 connected pairings and 463 ordered differentiated monomials with `(m,n)` distribution `{(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375}` (checks A). For one monomial, `(L2*)` on each factor gives `|monomial| ≤ A₀^m e^{-δ₀ Σ_f T(S_f)}`. Insert Lemma 1: `≤ A₀^m e^{-δ₀D} Π_{i=1}^n e^{-(δ₀/n)dist_1(v_i,B(x))}`. Summing each `v_i` over `Z⁴` independently,
`Σ_{v∈Z⁴}e^{-(δ₀/n)dist_1(v,B(x))} ≤ |B(x)|Σ_{z∈Z⁴}e^{-(δ₀/n)|z|₁} = |B(x)|S₄(δ₀/n)`
(clip `v` to its nearest point in `B(x)`; the map is at most `|B(x)|`-to-one). Multiplying gives `Σ_internal|monomial| ≤ A₀^m |B(x)|^n S₄(δ₀/n)^n e^{-δ₀D}`. Summing over the exact monomial census gives the displayed bracket. Finally `|B(x)|=Π_μ(|x_μ|+1)≤((D+4)/4)^4` by AM-GM, so `|B|^n≤((D+4)/4)^{4n}≤s^{4n}` with `s=(D+4)/4≥1, D=4s−4`; `sup_{s≥1}s^{4n}e^{-4ε(s−1)} = max(1,e^{4ε}(n/(eε))^{4n})=K_n(ε)` (calculus maximum at `s=n/ε`). ∎

**Sharpness (`PROVED`, abstract `(L2*)` factor-bound class).** Take the `qC` monomial in which both derivatives hit the covariance: `q_{ij}∂_{A(0)}∂_{A(x)}C_{ij}`. Set `|q_{ij}|=A₀e^{-δ₀T(i,j)}` and `|∂_{A(0)}∂_{A(x)}C_{ij}|=A₀e^{-δ₀T({0,x,i,j})}`. For `i=j∈B(x)`, `T(i,i)=0` and `T({0,x,i})=|x|₁`, so the sum over `i` is `≥A₀²|B(x)|e^{-δ₀D}` (checks C6 verify the `|B(x)|` factor). Thus the sum is `Θ(|B(x)|e^{-δ₀D})` on the diagonal box, and no bound with rate `δ₁>δ₀` can hold uniformly in this class. The rate ceiling `δ₀` is exact; the `|B(x)|^n` prefactor is not removable in general, only absorbable at a rate loss `ε>0`.

**Uniform-in-background corollary.** All constants in Theorem 1 depend only on `A₀,δ₀` (and the chosen `δ`), not on `A`, step, history, torus or `g`. Hence if `A_*` and `r>0` satisfy `sup_b|A_*(b)|+r<r₀/2`, then the bound holds uniformly for `A∈B_r(A_*)` with the same `C₅^{(2)}(δ)`. This closes the constant-uniformity part of the `UNIFORM_BALL_O4C` gap inside the `(LOC2*)` conditional package; literal derivation of `(LOC2*)` with these constants on a background ball remains `OPEN`.

---

## 3. Theorem 2 - sharp finite-torus comparison rate

**Theorem 2 (`PROVED-CONDITIONAL` on `(LOC2*)` including `(L3*)`).** Let `|x|_∞≤ℓ/4`, `ℓ≥ℓ₀`. Then for every `κ<min(κ₀,δ₀/4)` there exists a finite `C_V(κ)` depending only on `(A₀,δ₀,κ₀,κ)` (not on `ℓ`, `A∈D_{r0/2}`, step, history, torus or `g`) such that
```
|Π^{(T_ℓ),2}_{μν}(x;A) − Π^{(2)}_{μν}(x;A)| ≤ C_V(κ) e^{-κℓ},     |x|_∞≤ℓ/4.
```
No rate `κ>min(κ₀,δ₀/4)` is possible in general; in particular `κ_V^{(2)}=min(κ₀/2,3δ₀/16)` (and its stale quote `min(κ₀/2,δ₀/16)`) is superseded by the rate ceiling `min(κ₀,δ₀/4)`.

*Proof.*
- **Inside the `ℓ/4` ball.** Telescoping `∏_{f=1}^m t_f^{T_ℓ}−∏_{f=1}^m t_f^∞` over a marked error factor `r`, bound `|t_r^{T_ℓ}−t_r^∞|≤A₀e^{-κ₀ℓ}` by `(L3*)`, and delete factor `r`. Each remaining component containing an anchor is summed by rooting at the anchor (`≤A₀^kS₄(δ₀)^{n_c}`); each unanchored component costs at most one root sum inside the ball, `|B_ℓ|=O(ℓ⁴)`. Exact enumeration over all 463 monomials and all `m` error-factor choices (2183 pairs) gives `c0≤2` always (histogram `0:1524, 1:622, 2:37`; per-channel maxima `qC:1, rCC:2, aaC:2, avCC:2, vvCCC:2`; checks B1-B5). Hence the inside-ball error is `≤C_in ℓ⁸ e^{-κ₀ℓ}`; for every `κ<κ₀`, `sup_{ℓ≥ℓ₀}ℓ⁸e^{-(κ₀−κ)ℓ}<∞` absorbs the polynomial.
- **Outside the `ℓ/4` ball.** If some fluctuation index `y` lies outside `B_∞(0,ℓ/4)`, its torus distance from `0` is `≥ℓ/4`, so `Σ_f T(S_f)≥T({0,y})≥ℓ/4`. For fixed `α∈(0,1)`, using `T({0,x}∪F)≥|y|₁` and `≥dist_T(v_i,0)` for the other variables gives
  `q^{Σ_f T(S_f)} ≤ q^{(1−α)|y|₁} Π_{i≠y} q^{(α/(n−1))dist_T(v_i,0)}`.
  Summing the other `n−1` variables on the torus gives at most `S₄(αδ₀/(n−1))^{n−1}`; summing `y` outside the ball in centered torus coordinates gives `Σ_{|y|_∞>ℓ/4}q^{(1−α)|y|₁} ≤ C_tail(α)q^{(1−α)δ₀ℓ/4}` (union over coordinates). Taking the union over at most `n≤6` marked outside variables and the exact monomial census yields `C_out(α)e^{-(1−α)δ₀ℓ/4}` with explicit `C_out(α)` independent of `ℓ`; thereby every rate `κ<(1−α)δ₀/4` is attained. Letting `α↓0` gives any `κ<δ₀/4` (constants blow up as `α→0`). Sharpness: placing one fluctuation leg at centered `|y|_∞=⌊ℓ/4⌋+1` and the others in the ball yields contributions `∼e^{-δ₀ℓ/4}` times a polynomial number of positions, so no rate `>δ₀/4` is uniform.
- Combining the two regions gives every `κ<min(κ₀,δ₀/4)`. ∎

---

## 4. Certified exact checks and tables

`w39_209_checks.py` (pure Python 3 stdlib, deterministic, no file reads/network; writes `w39_209_checks.log` and CSV tables) reports **SUMMARY PASS=38 FAIL=0 TOTAL=38**; runtime ~19 s. Groups:
- **A (Wick/leg census):** 5 channels, perfect-matching enumeration gives pairings `1,3,1,3,15` (total 23), all connected; `vvCCC` splits `9` one-cross + `6` three-cross; `avCC` all `3` one-cross; 463 monomials with `(m,n)` distribution `{(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375}`; coefficient sum at `S=1` is `463`.
- **B (`c0` census):** independent factor-graph construction over 2183 `(monomial,error-factor)` pairs; histogram `c0=0:1524, c0=1:622, c0=2:37`; per-channel maxima `1,2,2,2,2`; inside polynomial degree `4·2=8`.
- **C (Steiner/tree):** exact Dreyfus-Wagner Steiner DP confirms `T({0,x,v})=|x|₁+dist(v,B(x))` on 117 one-dimensional triples and 216 two-dimensional triples; monotonicity and factor-union bound on 920 random channel monomial configurations; lower-bound family `qC(C,C)` has `|B(x)|=13` indices at exponent `|x|`.
- **D (certified constants):** rational interval enclosures of `ln2` (width `<10⁻³⁵`) and `e` (width `<10⁻³⁵`); exact rational `S₄(δ₀/2)=(65/63)⁴`, `S₄(δ₀/4)=(9/7)⁴`, `S₄(δ₀/6)=(5/3)⁴` at `δ₀=12ln2`; `C5` grouping identity verified symbolically; `K_n` bound verified exactly for `n=2,4,6`, `D≤60`. Certified values in `table_w39_209_constants.csv`: `C₅_old=7.9145148462e7…7.9145148463e7`; `C₅^{(2)}(δ₀/2)∈[3.31320589e8,3.31320590e8]`; `C₅^{(2)}(3δ₀/4)∈[1.35707076e12,1.35707077e12]`. Exact rational comparison of the polynomial-exponential bound at rate `δ₀` versus the old pure bound at rate `δ₀/2` at `δ₀=12ln2`: ratio `9.90e-6, 3.56e-18, 5.57e-48, 1.73e-113, 5.22e-251` at `D=10,20,40,80,160`.
- **E (moments):** exact shell sums match closed forms `Σ_{Z⁴}|x|₂²q^{|x|₁}=8q(1+q)⁴/(1−q)⁶` and `Σ_{Z⁴}|x|₁²q^{|x|₁}=8q(1+q)²(1+8q+q²)/(1−q)⁶` for `q=1/2,1/3`; at `q=1/2` values are `1296` and `3024` (Euclidean vs ℓ¹-squared; the distinction is norm-convention only).

---

## 5. Audit of inherited constants (errata/adjudication)

- **Kernel rate:** inherited `δ₁^{(2)}=δ₀/2` is valid but not optimal; Theorem 1 proves any `δ<δ₀` with polynomial prefactor `|B(x)|^n` at rate `δ₀`. So the optimal rate ceiling doubles to `δ₀`.
- **Torus rate:** the seed dossier's `κ_V=min(κ₀/2,δ₀/16)` is stale; the later spanning-tree computation gives `min(κ₀/2,3δ₀/16)` for its fixed `θ=1/4` split. Both are valid but conservative; Theorem 2 gives the sharp ceiling `min(κ₀,δ₀/4)` for every smaller rate with explicit constant.
- **Constants at a fixed rate:** at rate `δ₀/2`, the old polynomial-free `C₅_old` has the smaller constant than our absorbed `C₅^{(2)}(δ₀/2)`; the improvement is the rate ceiling (and the polynomial-at-`δ₀` form), not a smaller constant at `δ₀/2`. Both statements are recorded in the table; no overclaim of pointwise domination at equal rate.
- **`c0` histogram and `C5` grouping:** independently reproduced exactly (`1524/622/37`; `4+9+27+48+375=463`), no arithmetic error found.
- **Moment formulas:** Euclidean and ℓ¹-squared second moments both verified exactly; they are distinct rational functions (values `1296` vs `3024` at `q=1/2`), not an error in `(O4c)` (either norm gives a finite second moment).

---

## 6. Residual / OPEN items and scope

- **Actual-Wilson unconditional `(O4c)`/`(LOC2*)` remains `OPEN`** at the four named print readings `(W),(H),(A),(TL)` plus `(B5')`/Lemma 5.19 and the printed RG2 complex-`B` packaging; nothing here supplies a line-by-line discharge, and no counterexample to actual Wilson is claimed.
- **Background-ball uniformity:** Theorem 1 supplies uniform constants on any ball `B_r(A_*)⊂D_{r0/2}` conditional on `(LOC2*)` there. Extending the domain and reading to `R_*^G+B_r` (the actual `UNIFORM_BALL_O4C` use) still requires the printed input on that ball, which remains `OPEN`.
- **Other chain items:** `c₂^∞=B_L`, history independence, `B_eff=B_L`, `(SI+)`, mass gap are untouched and remain `OPEN`.
- **Scope labels:** Theorems 1-2 are `PROVED-CONDITIONAL` on `(LOC2*)` (and `(L3*)` for Theorem 2); Lemma 1, the sharpness statement in the abstract factor class, the exact combinatorics, and the certified interval computations are `PROVED`. The sharpness examples are abstract factor-class statements, not 4D SU(2) Wilson counterexamples.

---

## 7. Reproducibility

From this directory:
```
python3 w39_209_checks.py
```
Outputs `w39_209_checks.log` (SUMMARY PASS=38 FAIL=0 TOTAL=38), `table_w39_209_constants.csv`, `table_w39_209_kernel_bounds.csv`. Pure Python 3 standard library (`fractions`, `itertools`, `math`, `os`, `collections`); deterministic; no network and no reads outside the script's own outputs.

**Credits.** Read-only seed inputs: the prior O4c/LOC2 constant reports (23-pairing/463-monomial census, spanning-tree kernel bound `C5_old`, `c0` histogram, torus split) and the canonical `O4C_LOC2` reduction note's definitions of `(LOC2*)`; no external files copied, no network used. Limits: finite combinatorics, elementary analysis, and exact rational arithmetic only; no 4D SU(2) Wilson, mass-gap, or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
