# report - B2 Breach-Independent: Opening 28 (O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds)

**Slot:** report · **Role:** B2 Breach-Independent · **Opening 28** · **Date:** 2026-12-23

**Labels:** `PROVED` = complete elementary algebra/combinatorics/calculus proved here; `PROVED-CONDITIONAL` = proved from explicitly named inputs; `PROOF SKETCH WITH GAPS`; `COUNTEREXAMPLE`; `NUMERICAL`; `OPEN`; `RED FLAG` = textual/provenance defect. Finite combinatorics/arithmetic below is not a 4D Yang-Mills estimate.

---

## 0. Verdict (independent second method)

1. **Printed complex-B holomorphy is already present in Balaban RG2 Lemmas 1-2; the load-bearing secondary note is dangling but only claimed an absorbable constant factor.** `PROVED-CONDITIONAL` on reading RG2 (1.36)/(1.43) uniformly on the printed complex-`B` space; the exact remaining residual, if a strict print-only audit refuses the B3(b) packaging, is `(A1-C)`. The missing `BP_RG2_COMPLEX_B.md` is a `RED FLAG`, independently re-confirmed here; it is not a mathematical gap once the factor `2` is absorbed into the free constant `a'`.
2. **Exact `(O4c)` combinatorics independently reproduced (`PROVED`):** `1+3+1+3+15=23` Wick pairings, all connected; `4+27+9+48+375=463` product-rule monomials, splitting into `101` same-factor and `362` distinct-factor derivative terms; exact symbolic distribution `(m factors, n internal fluctuation sums)`: `(2,2):4, (3,2):9, (3,4):27, (4,4):48, (5,6):375`.
3. **New independent spanning-tree factorization bound for the kernel (`PROVED-CONDITIONAL` on `(LOC2*)`):** replaces the crude `1024 A₀⁶(1+|x|)^{p₀}` polynomial prefactor by a polynomial-free bound with explicit geometric constant
   `C₅^{(2)} ≤ (4A₀²+9A₀³)S² + (27A₀³+48A₀⁴)S⁴ + 375A₀⁵S⁶`, `S=S₄(δ₀/2)=((1+e^{−δ₀/2})/(1−e^{−δ₀/2}))⁴`,
   and `δ₁^{(2)}=δ₀/2`. This uses exact `463` terms, `A₀⁵` (not `A₀⁶`), and no `|x|`-dependent prefactor.
4. **Cauchy-min sharpened and shown sharp (`PROVED`):** using holomorphy on `D_{r₀/2}` with circles of radius `ρ=r₀/4` around any point of `D_{r₀/4}` improves the constant from `8/r₀` (report's `r=r₀/8`) to `4/r₀`; the exponent-halving and constant are attained by the explicit abstract extremal `f(z₁,z₂)=c z₁z₂`, `|c|=M e^{−δn}/(2ρ)`. No second variation of `U_A` is needed.
5. **Finite-torus comparison split improved (`PROVED-CONDITIONAL` on `(LOC2*)`):** exact error-factor expansion over the 463 monomials gives at most `c₀=2` unanchored components (`37` of `2183` `(monomial,error-factor)` pairs; histogram `c₀=0:1524, 1:622, 2:37`), so the inside-ball error is `O(ℓ⁸ e^{−κ₀ℓ})` instead of crude `O(ℓ²⁴ e^{−κ₀ℓ})`. The outside-ball tail with the spanning-tree bound and `θ=1/4` is `O(e^{−3δ₀ℓ/16})` (family `O(e^{−(1−θ)δ₀ℓ/4})`, any fixed `θ∈(0,1)`). Combined exponent improves
   `κ_V^{(2)} = ½min(κ₀,δ₀/8) = min(κ₀/2,δ₀/16)` to `min(κ₀/2,3δ₀/16)`.
6. **Exact moment check (`PROVED`):** report's `8q(1+q)⁴/(1−q)⁶` is the Euclidean-squared second moment `Σ|x|₂²q^{|x|₁}` (shell `n=2`: `32` points, squared sum `80`); the ℓ¹-squared moment is the different rational function `8q(1+q)²(1+8q+q²)/(1−q)⁶` (shell `n=2` sum `128`). Both are verified by exact `Fraction` series and brute-force shell enumeration `n=0..4`.
7. **Actual 4D verdict unchanged: `(O4c)` unconditional remains `OPEN` at `(W),(H),(A),(TL)`/`(B5′)` readings; `c₂=c_*log L`, history independence, `E`, `(H1)/(H2)`, mass gap remain `OPEN`.** No a breakthrough claim. All finite checks/results are algebra/combinatorics, not gauge-theory evidence.

---

## 1. Audit: printed vs derived complex-B holomorphy (`(A1-C)`)

### 1.1 Printed primary text

`QUOTE` (`the working archive:186-194`, RG2 Lemma 1):
> “Lemma 1. … `E_k(U_k(exp iB')) − E_k(U_k(V)) = Σ_{Y∈D_k} V'_k(Y,U_{k+1},B)`. … For each term in the sum there exists a function `V'_k(Y,U,J,B)`, defined and analytic on the space `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀) × {B: |B|<ε₁ g_k^{-1} on Y}` (1.34) … There exist absolute constants `C₁,C₂,q`, for which `|V'_k(Y,U,J,B)| ≤ … C₁ M^q exp(C₂κ₁) exp(−(1−2δ)κ d_k(Y))` (1.36).”

`QUOTE` (`rg2.txt:222-232`, RG2 Lemma 2):
> “Lemma 2. … `P^{(k)}(g_k,U_{k+1},B) + {…} = Σ_{Y∈D_k} V_k(Y,U_{k+1},B)` (1.41). For each term in the sum there exists a function `V_k(Y,U,J,B)`, defined and analytic on the space (1.34) … This function is a sum of two terms `… + V''_k(Y,·)` (1.42). The matrix elements of the operator of the quadratic form satisfy the bound (1.43) and the function `V''_k(Y,B)` satisfies the bound (1.36).”

**Finding (`PROVED-CONDITIONAL`).** The printed analyticity domain (1.34) is `×{B: |B|<ε₁g_k^{-1} on Y}` and is not restricted to real `B`; Lemmas 1 and 2 state `V'_k`, `V_k` analytic on that space and print the uniform bounds (1.36)/(1.43) there. Therefore the complex-`B` analyticity leg used in `O4AB_PROOF.md` §2.2 is already printed; the B3(b) re-packaging `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)` with `|V_U(z)|≤½a‖z‖²`, `|W_U(z)|≤a'N_b` for `|z(b)|<ε₁` is the derived reading recorded in an earlier working report §2.4 (PBG Thm 3.15 for the Gaussian margin; shrinking `ε₁` for `a`).

### 1.2 Dangling secondary note and audit verdict

`PROVED` filesystem checks (`checks.py` §6):
- `the working archive` is **absent** (`RED FLAG`, confirming earlier working reports). The whole `records/` tree is absent; only `OTHER_LEADS_AUDIT.md` and `ARCHIVE_MANIFEST.md` remain.
- `research/O4AB_PROOF.md` cites this missing note at lines 8, 22, 44, 86, 199 for `#BH.1-1`/`#BH.6-5-2b` and `C₁→2C₁`; it also labels it “unrefereed secondary reconstruction”.
- **Mathematical impact of the missing note: none beyond a constant.** `O4AB_PROOF.md` already permits any positive `a'`; doubling `C₁` doubles `B_*` and hence `a'`, absorbed. The analyticity statement itself follows from printed RG2 Lemma 1/2 lines 190/226 and the bound (1.36)/(1.43) as printed on space (1.34). Recommended repair: replace the dangling citation with `rg2.txt:190,226` plus “absorb factor 2 into `a'`”.

**Residual status:** `(A1-C)` (O4AB_PROOF §2.3) remains `PROVED-CONDITIONAL` on printed RG2 Lemmas 1-2 + the B3(b) packaging reading; if a strict audit refuses RG2 (1.36)/(1.43) as uniform on complex `B` and refuses the B3(b) packaging, `(A1-C)` is the exact unmet hypothesis (`OPEN` at that reading). No counterexample to actual `(A1-C)` found. This agrees with earlier working reports/report and sharpens the textual repair path.

---

## 2. Exact Wick / product-rule combinatorics (`PROVED`)

Independent brute-force enumeration (`checks.py` §1-2) builds all perfect matchings of fluctuation slots for each Wick channel and all ordered derivative assignments `(a,b)` with `∂₀` hitting factor `a`, `∂ₓ` hitting factor `b`:

| channel | prefactor class | pairings | factors `m` | internal sums `n` | terms (`m²`) | total |
|---|---:|---:|---:|---:|---:|---:|
| `qC` | `q_{ij}C_{ij}` | 1 | 2 | 2 | 4 | 4 |
| `rCC` | `r_{ijkl}C C` | 3 | 3 | 4 | 9 | 27 |
| `aaC` | `a_i a_j C_{ij}` | 1 | 3 | 2 | 9 | 9 |
| `avCC` | `a_i v_{jkl} C C` | 3 | 4 | 4 | 16 | 48 |
| `vvCCC` | `v_{ijk}v_{lmn} C C C` | 15 | 5 | 6 | 25 | 375 |
| **total** | | **23** | | | | **463** |

- All 23 pairing factor graphs (coefficient tensors + covariance factors, shared fluctuation index variables) are connected (`PROVED` graph BFS; code check).
- `463 = 1·2² + 3·3² + 1·3² + 3·4² + 15·5²`; derivative hits on the same factor: `1·2+3·3+1·3+3·4+15·5 = 101`; distinct factors: `463−101=362`.
- Exact symbolic constant distribution: `(m,n)` coefficients `{(2,2):4, (3,2):9, (3,4):27, (4,4):48, (5,6):375}`.
- This independently confirms earlier working reports's `23` and `463`; additionally gives the exact `(m,n)` split and the `101/362` same/distinct split used below.

---

## 3. Independent spanning-tree factorization bound (`PROVED-CONDITIONAL` on `(LOC2*)`)

### 3.1 Lemma (contracting-tree bound; no `|x|` polynomial)

Let `(LOC2*)` hold with constants `A₀≥1, δ₀>0`, `q=e^{−δ₀}∈(0,1)`, and let `S₄(γ)=Σ_{z∈Z⁴}e^{−γ|z|₁}=((1+e^{−γ})/(1−e^{−γ}))⁴`. Consider one of the 463 differentiated Wick monomials contributing to `∂_{A(0)}∂_{A(x)}F₂` (after the product rule): it is a product of `m` base factors (coefficient tensors of `W_{A,1},W_{A,2}` or covariance entries `C_A(i,j)`), each bounded by `(L2*)`:
`|t_F(A)| ≤ A₀ e^{−δ₀ T(S_f)}`, where `S_f` is the factor's fluctuation-index tuple plus any assigned background anchor `0` or `x`.

**Claim.** Summing over all internal fluctuation indices (over `Z⁴`),
`Σ_{internal} |monomial| ≤ A₀^m S₄(δ₀/2)^n e^{−δ₀|x|₁/2}`,
where `n` is the number of fluctuation indices (`n=2,2,4,4,6` for the five channels; `n≤6`).

**Proof.** For each factor choose any spanning tree on `S_f` (e.g. a star centred at an anchor if present, otherwise at one fluctuation index; for covariance entries an edge between its two indices). Since `T(S_f)` is the minimal tree length, `T(S_f) ≤ L_f := Σ_{e∈tree_f}|e|₁`, so `|t_F| ≤ A₀ ∏_{e∈tree_f} q^{|e|₁}`. Identifying equal fluctuation-index variables across coefficient and covariance slots and gluing all factor trees gives a connected multigraph `H` on the `n` fluctuation vertices plus the two anchor vertices `0,x` (connectedness of the Wick pairing factor graph; verified for all 463 monomials by `checks.py` §2b); `T({0,x}∪F_all) ≤ Σ_f L_f = Σ_{e∈H}|e|₁`. Dropping edges (each `q^{|e|}≤1`) to a spanning tree `T` of `H` does not increase the product. Let the `T`-path from `0` to `x` have `k` edges and `k−1` internal vertices; the remaining `n+1−k` of the `n` fluctuation vertices are off-path and rooted toward the path. Split `q^{Σ_{e∈T}|e|} = q^{Σ/2} q^{Σ/2}` and use `Σ_{e∈path}|e| ≥ |x|₁` on one half:
`q^{Σ/2} ≤ q^{|x|₁/2}`.
Summing the other half `q^{Σ/2}` over path internal vertices is bounded by `S₄(δ₀/2)^{k−1}` (each vertex sum `Σ_u q^{|u−v|/2} = S₄(δ₀/2)` independently of its neighbour); summing each off-path vertex toward its parent gives `S₄(δ₀) ≤ S₄(δ₀/2)` per vertex. Total `S₄(δ₀/2)^{(k−1)+(n+1−k)} = S₄(δ₀/2)^n`. `∎`

### 3.2 Corollary: improved `(O4c)` kernel bound (`PROVED-CONDITIONAL`)

Summing over the exact `463` monomials with `m,n` distribution of §2 and `A₀≥1`:
```
|Π^{(2)}_{μν}(x)| ≤ C₅^{(2)} e^{−δ₁^{(2)}|x|₁},
δ₁^{(2)} = δ₀/2,
C₅^{(2)} = (4A₀²+9A₀³)S² + (27A₀³+48A₀⁴)S⁴ + 375A₀⁵S⁶,
S := S₄(δ₀/2) = ((1+e^{−δ₀/2})/(1−e^{−δ₀/2}))⁴.
```
In particular `C₅^{(2)} ≤ 463 A₀⁵ S⁶`; no `|x|`-dependent polynomial remains, and the maximal power of `A₀` is `5` (not `6`). The Euclidean second moment is bounded exactly by
`M₂^{(2)} ≤ C₅^{(2)} · 8q(1+q)⁴/(1−q)⁶`, `q=e^{−δ₁^{(2)}}` (Euclidean `|x|₂²`; see §6), hence finite and uniform in step/history/torus/g. This agrees with report/O4AC's conclusion `δ₁^{(2)}=δ₀/2` but removes the crude `1024 A₀⁶ (1+|x|)^{p₀}` factor and the `p₀≤24` uncertainty.

---

## 4. Cauchy-min sharpened and its extremal (`PROVED`)

### 4.1 Radius / constant improvement

Lemma 1 of report applies Cauchy in the second background variable to `|∂₁f|≤M e^{−δT({b₁}∪F)}` on a polydisc around the two-bond slice, then takes the smaller of the two `b₁↔b₂` bounds. Its stated hypothesis uses a fixed `r` and gives constant `M/r` on `|A|<r` from holomorphy on `|A|<2r`. In the application (`O4AB`/an earlier working report §4.4), `f` is holomorphic on the fixed polydisc `D_{r₀/2}` and the single-derivative bound holds for all `A∈D_{r₀/2}`. For any `A∈D_{r₀/4}` the Cauchy circle in `A(b₂)` of radius `ρ=r₀/4` lies inside `D_{r₀/2}` (since `|A|+ρ<r₀/4+r₀/4=r₀/2`). Hence
```
|∂₁∂₂ f(A)| ≤ (M/ρ) e^{−(δ/2)T({b₁,b₂}∪F)} = (4M/r₀) e^{−δ₀T(...)},  A∈D_{r₀/4},
```
improving the constant `8M/r₀` obtained by report's choice `r=r₀/8`. (`δ₀=δ₁/2` still, with `A₀=(4/r₀)M` absorbed.) More generally, any ball radius `ρ<r₀/2−|A|` gives `M/(r₀/2−|A|)`, the pointwise sharp Cauchy constant.

### 4.2 Explicit sharp extremal (`PROVED`, abstract holomorphic class)

Let `ρ>0`, `M>0`, `δ>0`, and let `n=T({b₁}∪F)=T({b₂}∪F)`, `T({b₁,b₂}∪F)=2n` (the sharp tree configuration `F={0}`, `b₁,b₂` on opposite sides, as in report). On the bidisc `|z₁|,|z₂|<2ρ`, define
```
f(z₁,z₂) = c z₁ z₂,      c = M e^{−δ n}/(2ρ).
```
Then `|∂_{z₁}f| = |c||z₂| ≤ M e^{−δ n}` and `|∂_{z₂}f|≤M e^{−δ n}` on the full bidisc `|z|<2ρ` (exact equality on the boundary), while
`∂_{z₁}∂_{z₂}f(0) = c = (M/(2ρ)) e^{−δ T({b₁,b₂}∪F)/2}`.
Thus the Cauchy-min constant `1/ρ` (radius `ρ`) and exponent halving `δ→δ/2` are both attained; neither can be improved for arbitrary holomorphic functions satisfying only the uniform single-derivative localization bounds. (This is a sharpness statement in the abstract holomorphic class, not an obstruction to the actual Wilson coefficient tensors.)
- **What it does not show:** the actual walk expansions may allow a direct double differentiation with exponent `δ` rather than `δ/2`; that would require an independent derivation of the `p=2` tree-localized walk bound (the missing `(RW2)`-type statement) and is `OPEN`.

---

## 5. Finite-torus split: exact unanchored-component count and tail exponent (`PROVED-CONDITIONAL`)

### 5.1 Inside-ball product difference: `ℓ²⁴ → ℓ⁸`

Fix a monomial and write `∏_{f=1}^m t_f^{T_ℓ} − ∏_{f=1}^m t_f^{∞} = Σ_{r=1}^m (∏_{f<r} t_f^{∞})(t_r^{T_ℓ}−t_r^{∞})(∏_{f>r} t_f^{T_ℓ})` with all arguments (background anchors `0,x` and fluctuation indices) in the `ℓ/4` ball `B_ℓ` (`|B_ℓ|=O(ℓ⁴)`). By `(L3*)`, `|t_r^{T_ℓ}−t_r^{∞}|≤A₀e^{−κ₀ℓ}` uniformly on `B_ℓ`. In the remaining factor graph, delete factor `r` together with any anchors attached to `r`; let `c₀` be the number of connected components of remaining factors containing no anchor.

Exact enumeration over all `463` monomials and all `m` error-factor choices (`checks.py` §3; `table_c0_by_channel.csv`):
- `c₀≤2` always; per-channel maxima `qC:1`, `rCC:2`, `aaC:2`, `avCC:2`, `vvCCC:2`;
- histogram over `(monomial, error-factor)` pairs (`Σ = 4·2+27·3+9·3+48·4+375·5 = 2183`): `c₀=0: 1524`, `c₀=1: 622`, `c₀=2: 37`.

Each unanchored component with `k` factors and `n_c` fluctuation variables can be bounded by `|B_ℓ| A₀^k S₄(δ₀)^{n_c}` (root one index at any of `|B_ℓ|` sites; split the factor bounds into stars and sum the other `n_c−1` relative positions by `S₄(δ₀)`; the root factor row/sup bounds are `≤A₀`). Each anchored component is bounded uniformly by `A₀^k S₄(δ₀)^{n_c}` with no `|B_ℓ|` factor (root at the anchor). Hence each product-difference term is `≤A₀^m e^{−κ₀ℓ}` times `(|B_ℓ| C)^{c₀}`, and summing over the exact monomial/error terms gives
```
|inside-ball error| ≤ C_in ℓ^{4c₀_max} e^{−κ₀ℓ} = C'_in ℓ^8 e^{−κ₀ℓ},
```
replacing report's crude `C_loc ℓ^{24} e^{−κ₀ℓ}`. Absorbing the polynomial into half the exponent still gives rate `κ₀/2` (the exponent is unchanged; the polynomial degree drops from `24` to `8`, which mildly improves `C_V^{(2)}` and the threshold `ℓ₀`).

### 5.2 Outside-ball tail

Suppose at least one fluctuation index `y` lies outside `B_ℓ` (`|y|₁>ℓ/4`). Both torus and infinite-volume product terms are bounded by the `(L2*)` star products; use the spanning-tree construction of §3 with anchors `0,x` and mark `y`. For any fixed `θ∈(0,1)`, split `q^{Σ} = q^{(1−θ)Σ} q^{θΣ}`. Since `0` is an anchor and `T` contains `0` and `y`, `Σ_{e∈T}|e|₁ ≥ |y|₁`, so `q^{(1−θ)Σ} ≤ q^{(1−θ)|y|₁}`; summing `q^{θΣ}` over all `n` variable vertices gives at most `S₄(θδ₀)^n`. Summing over `y∉B_ℓ` with `|y|₁>ℓ/4`:
```
Σ_{y outside} q^{(1−θ)|y|₁} ≤ S₄((1−θ)δ₀) e^{−(1−θ)δ₀ℓ/4} · O(1).
```
Choosing `θ=1/4` and absorbing constants:
```
|outside-ball tail| ≤ C_out A₀^5 S₄(δ₀/4)^{n} e^{−3δ₀ℓ/16}
```
(with `n≤6`, exact constant from summing the 463 `(m,n)` coefficients and at most `6` choices of marked outside vertex; no `|x|` polynomial because `|x|≤ℓ/4` is inside the ball). report's `θ=1/2` choice gives the weaker old exponent `δ₀ℓ/8`; the family `(1−θ)δ₀ℓ/4` approaches `δ₀ℓ/4` as `θ↓0` with constants growing like `S₄(θδ₀)^6`.

### 5.3 Combined improvement

Absorbing the `ℓ^8` into `e^{−κ₀ℓ/2}` and combining with the tail `e^{−3δ₀ℓ/16}`:
```
|Π^{(T_ℓ),2}_{μν}(x) − Π^{(2)}_{μν}(x)| ≤ C_V^{(2)} e^{−κ_V^{(2)}ℓ},  |x|_∞≤ℓ/4,
κ_V^{(2)} = min(κ₀/2, 3δ₀/16),
```
versus report's `κ_V^{(2)} = ½min(κ₀,δ₀/8) = min(κ₀/2, δ₀/16)`. This is a strict `1.5×` improvement in the `δ₀` tail rate and lowers the absorbed polynomial from `ℓ²⁴` to `ℓ⁸`; `(O4c)` items (1)-(4), uniform constants and `(LOC2*)⇒(O4c)` conclusion are otherwise unchanged.

---

## 6. Agreement with prior results and exact moment distinction (`PROVED`)

- **report `O4C_LOC2.md`:** agrees on `(LOC2*)⇒(O4c)`, the four named readings `(W),(H),(A),(TL)`, Cauchy-min exponent halving, connectedness of all 23 pairings. New here: sharper Cauchy radius/constant (`4/r₀`), explicit sharp extremal, exact `463` symbolic bound with no `|x|` polynomial, exact `c₀≤2` torus split and improved `κ_V`.
- **report:** independently confirms 23 pairings, 463 monomials, tree sharpness configuration, Euclidean `M₂` rational function `8q(1+q)⁴/(1−q)⁶`. Our brute-force shell check flags that this formula uses **Euclidean squared norm** `|x|₂²`; if the ℓ¹-squared moment `|x|₁²` is intended, the exact rational function is
  `Σ_{x∈Z⁴}|x|₁² q^{|x|₁} = 8q(1+q)²(1+8q+q²)/(1−q)⁶ = 4g f³ + 12 h² f²`, `h=2q/(1−q)²`,
  with shell-2 sum `128` vs Euclidean `80`. Both are exact and finite; O4c's "second moment `Σ|x|²|Π|`" is satisfied by either (they differ by at most a dimension constant on ℓ¹ vs Euclidean norms). No erratum if `|x|` is Euclidean as in report's shell-2 wording; the distinction is now explicit.
- **earlier working reports/report:** agrees on printed RG2 complex-`B` analyticity (`rg2.txt:190,226`) and on the dangling `BP_RG2_COMPLEX_B.md` citation; adds exact file-existence check and the `C₁→2C₁` absorbability into `a'`.

---

## 7. report external survey integration (comparators only; no math input)

Per `the working archive` (verified snapshot 2026-12-23 04:20Z):
- **an external public claim October package**, `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Lean-checked Wightman QFT from the 4D Wilson lattice, but **no unique infinite-volume limit and no mass gap**. Comparator for statement fidelity/existence architecture only; no input to `(O4c)`/`(LOC2*)`.
- **Shoal** `shoal/yang-mills-mass-gap`, issues `#8` (V-2) and `#11` (V-5): verification/statement analysis of an external public claim and Alpöge-Sussman; no mass-gap proof. Credit URL and issue numbers.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment`: SU(2), subsequential, one observable, no licence - cite only, do not copy files.
- **Humanise PR #339** (`hairer/humanise-yang-mills`, CC-BY-4.0): free-field control proving `YangMills.JointExistence` from a scalar generalized free field; shows public statement alone is not YM-specific.
- **Cohen, “One phase or many?”** (A. R. Cohen, 2026-11-27): Lean-checked one-phase equivalences inside the an external public claim hierarchy; statement-fidelity comparator only.
- **Assessment:** no external result supplies `(W),(H),(A),(TL)`, discharges `(A1-C)`, proves `(O4c)` unconditionally, or closes `c₂`/mass gap; all external items are comparators/context and are not overclaimed as 4D SU(2) Wilson proofs.

---

## 8. What is proved, what remains OPEN

| Item | Status | Basis |
|---|---|---|
| Printed RG2 Lemmas 1-2 complex-`B` analyticity on (1.34); bound (1.36)/(1.43) there | `PROVED-CONDITIONAL` on printed RG2 reading; `RED FLAG` dangling BP citation | §1; `rg2.txt:186-194,222-232`; file absence check |
| `(A1-C)` from printed RG2 + B3(b) packaging | `PROVED-CONDITIONAL`; exact unmet hypothesis if refused | §1 (`O4AB_PROOF` §2.3) |
| 23 pairings, all connected; 463 monomials; 101/362 split; `(m,n)` distribution | `PROVED` | §2; `checks.py` 34 PASS |
| Cauchy-min with constant `4/r₀` on `D_{r₀/4}` and sharp extremal | `PROVED` (abstract holomorphic class) | §4 |
| Spanning-tree kernel bound `C₅^{(2)}` exact polynomial, no `|x|` polynomial, `δ₁^{(2)}=δ₀/2` | `PROVED-CONDITIONAL` on `(LOC2*)` | §3 |
| Torus split `c₀≤2`, `ℓ⁸`, `κ_V=min(κ₀/2,3δ₀/16)` | `PROVED-CONDITIONAL` on `(LOC2*)` | §5 |
| `(LOC2*)` from `(W),(H),(A),(TL)`/`(B5′)` | `PROVED-CONDITIONAL` (report, no new reading supplied here) | report Prop. 1 |
| `(O4c)` from literal printed Smith/Balaban alone | `OPEN` at four readings | §1, §8 |
| `c₂=c_*log L`, `c₂≤B_L`, history/step-independence, `E`, `(H1)/(H2)`, mass gap, a candidate result | `OPEN` | unchanged; no claim |

**No counterexample to actual `(O4c)`/`(LOC2*)`/`(A1-C)` was found.** All finite checks are exact algebra/combinatorics or rational-arithmetic verifications, not gauge-theory evidence; the worst-case Euclidean vs ℓ¹ moment distinction is a norm convention, not a counterexample to `(O4c)`.

---

## 9. Reproducibility

From `[redacted]/yang-mills/the working archive`:
```
python3 checks.py
```
Pure Python 3 stdlib; no external files except read-only locator checks of `rg2.txt`, `O4AB_PROOF.md`, and the absent `BP_RG2_COMPLEX_B.md`. Output: `checks.log` **SUMMARY PASS=34 FAIL=0**; `summary.json`; `table_wick_monomials.csv` (463 rows); `table_c0_by_channel.csv`. Check groups: (1) perfect-matching Wick enumeration 23, channel counts, connectivity; (2) ordered product-rule 463, channel counts, 101/362 split, `(m,n)` distribution; (2b) factor-local star-union connectivity for all 463 monomials and vertex counts; (3) exact `c₀` enumeration (max 2, histogram, per-channel); (4) Cauchy radius/constant/extremal rational arithmetic; (5) exact `S₁`, Euclidean and ℓ¹-squared moment series vs brute-force `Z⁴` shell enumeration for `n=0..4` (`80` vs `128` at shell 2); (6) printed RG2 locators and dangling-citation file/path checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
