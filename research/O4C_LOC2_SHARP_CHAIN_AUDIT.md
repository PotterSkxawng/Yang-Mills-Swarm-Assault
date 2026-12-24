# earlier report - Proof/Breach 1: Uniform-in-background O4c/LOC2, sharp constants, and the exact failing lemma for actual Wilson

## Integrator card

- **Ledger item moved:** C11-L1 - actual-Wilson O4c/LOC2 uniform-in-background with `(W),(H),(A),(TL)` verified.
- **Claims / labels:**
  1. `(LOC2*) ⇒ (O4c)` sharp uniform-in-background kernel theorem with exact `C_5^{(2)}`, `δ_1^{(2)}=δ_0/2`, finite second moment, and torus-comparison rate for every `η < min(κ_0, δ_0/4)` - **PROVED-CONDITIONAL** on `(LOC2*)`; all finite algebra/combinatorics **PROVED**.
  2. `(W),(H),(A),(TL) + (B1),(B2),(B3),(B5') ⇒ (LOC2*)` chain audited with exact rate/radius bookkeeping (`δ_0=(½−2δ)κ/2=κ/5` at `δ=1/20` when `δ_H≥2κ/5`; `D_{r0/4}`; `M/(2r)`) - **PROVED-CONDITIONAL**.
  3. **First failing lemma for unconditional actual Wilson:** `(A)` in its history-uniform added-family form, i.e. the old-birth clause of `(B5')`/Lemma 5.19. Smith's printed `(B5)` explicitly says the added-family extension "is not part of the printed statement" (`sec03.tex:250`); Smith's Lemma `added` (`sec03.tex:370`) is a reading of Balaban's second stage with extra input hypotheses. `(W)` and `(H)` also retain complex-background uniformity reading points; `(TL)` has a printed torus-locality lemma/estimate (`sec03.tex:807-987`) but its nonlinear lift and p=1 base-factor complex-uniform clauses remain named readings. Hence actual-Wilson unconditional `(O4c)/(LOC2*)` is **OPEN** at `(A)` (first), then `(W),(H),(TL)`.
  4. **Constant adjudication:** the fixed torus rates `min(κ0/2,δ0/16)` (older), `min(κ0/2,3δ0/32)` (halved-artifact), `min(κ0/2,δ0/8)` (halved-min), and `min(κ0/2,3δ0/16)` (earlier report/earlier report) are each strictly dominated by the sharp admissible rate supremum `min(κ0,δ0/4)`. `C16-O4C` should quote `∀η<min(κ0,δ0/4)` or a fixed `(1−ε)min(κ0,δ0/4)`.
- **Scope:** conditional on the named Smith/Balaban inputs and readings; no unconditional 4D SU(2) Wilson theorem, no mass-gap or Clay claim. Model/abstract statements are scoped as such.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `B_L/A_L=17/(11π²)`; exact `C_5^{(2)}` and `M_2` below; `δ_1^{(2)}=δ_0/2`; `κ_V` any `η<min(κ0,δ0/4)`; `a=3`, finite-torus log exponent `M=20`.
- **Files:** `the working archive report/REPORT.md`, `the working archive report/w39_205_checks.py`, `the working archive report/checks.log` (`SUMMARY PASS=62 FAIL=0`), `the working archive report/CLAIM.md`.
- **One-line public summary:** Sharp uniform-in-background O4c/LOC2 constants and a line-level audit locating the exact first unproved source clause in the actual-Wilson renormalization chain.
- **Opening exploited:** earlier report/C16 conditional chain; earlier report/earlier report/earlier report sharp rates and `c0` enumeration; earlier report stale `κ_V`; earlier report/earlier report named readings vs Smith `sec03.tex` locators.
- **Ledger status change:** C11-L1 moves from generic OPEN to **PROVED-CONDITIONAL with sharp constants and precise failing lemma `(A)`**, actual-Wilson unconditional still **OPEN**.

---

## 1. Setting

Fix `G=SU(2)`, odd `L≥3` (Smith actual `L=13`), a background ball `D_{r0/2}`, and constants uniform in step, admitted history, torus side, and `g`. The base-localization hypothesis `(LOC2*)` of earlier report is `(L1*)-(L3*)` on `D_{r0/2}` with constants `A0≥1`, `Γ0≤A0`, `δ0>0`, `κ0>0`:
- `(L1*)` holomorphy of `C_A`, homogeneous coefficient tensors `W_{A,1},W_{A,2}`, Gaussian margin, operator row sums `≤A0`;
- `(L2*)` for every base factor `t_F`, `p∈{0,1,2}`, background multiset `B`:
  `|∂^p_{A(B)} t_F(A)| ≤ A0 exp(-δ0 T(B∪F))` on `D_{r0/2}`;
- `(L3*)` for `A` supported on `≤2` bonds in the `ℓ/4` ball and `F` in the `ℓ/4` ball, `ℓ≥ℓ0=16LM`:
  `|∂^p t_F^{T_ℓ}(A) − ∂^p t_F^{∞}(A)| ≤ A0 exp(-κ0 ℓ)` for `p≤2`.

Write `W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` (ordered symmetric sums), `z_2=E_A[W_{A,2}+½W_{A,1}²]`, `F_2=z_2(A)-z_2(0)`, and `Π^{(2)}_{μν}(x)=∂_{B_μ(0)}∂_{B_ν(x)}F_2|_0`.

## 2. Theorem 1 - sharp uniform-in-background `(LOC2*) ⇒ (O4c)` (`PROVED-CONDITIONAL`; finite algebra `PROVED`)

Assume `(LOC2*)` on `D_{r0/2}`. Then:

**(a) Exact kernel bound with no polynomial.** With `S := S_4(δ0/2) = ((1+e^{-δ0/2})/(1-e^{-δ0/2}))^4`,
```
|Π^{(2)}_{μν}(x)| ≤ C_5^{(2)} e^{-(δ0/2)|x|_1},
C_5^{(2)} = (4A0²+9A0³)S² + (27A0³+48A0⁴)S⁴ + 375A0⁵S⁶ ≤ 463 A0⁵ S⁶.
```
**(b) Sharp-rate form.** For every `0<δ1<δ0`, `|Π^{(2)}_{μν}(x)| ≤ C_5^{(2)}(δ1)e^{-δ1|x|_1}` with `C_5^{(2)}(δ1)=sup_x(1+|x|_1)^{24}e^{-(δ0-δ1)|x|_1}` times the `(1+|x|)^{24}`-bound constant; the abstract Gaussian class of earlier report shows `δ1=δ0` is not attained and degree 24 is sharp in the fixed-rate class.

**(c) Second moment.** For Euclidean `|x|_2²`,
```
M_2^{(2)} := Σ_{x∈Z⁴} |x|_2² |Π^{(2)}_{μν}(x)| ≤ C_5^{(2)} · 8q(1+q)^4/(1-q)^6,  q=e^{-δ0/2} < ∞.
```
For the ℓ¹-squared moment use `8q(1+q)^2(1+8q+q^2)/(1-q)^6` (shell-2 unweighted distinction `80` vs `128`; the two differ by at most a fixed dimension constant).

**(d) Torus comparison at the sharp admissible rate.** For every `η < min(κ0, δ0/4)` there is `C_V(η)<∞` such that for `|x|_∞≤ℓ/4`, `ℓ≥ℓ0`,
```
|Π^{(T_ℓ),2}_{μν}(x) − Π^{(2)}_{μν}(x)| ≤ C_V(η) e^{-ηℓ}.
```
Equivalently any fixed `κ_V = (1−ε)min(κ0,δ0/4)` (`0<ε≤1`) is admissible with explicit `C_V(ε)`; the endpoint rate `min(κ0,δ0/4)` is not asserted by this split. The supremum strictly dominates every previously exported fixed rate (see §4).

### Proof

**Wick census.** `z_2` has 23 connected pairings in five channels:
`qC` (1 pairing, `m=2` base factors, `n=2` internal fluctuation legs, `4` ordered `D_0D_x` monomials), `rCC` (3, `m=3,n=4,27`), `aaC` (1, `m=3,n=2,9`), `avCC` (3, `m=4,n=4,48`), `vvCCC` (15, `m=5,n=6,375`). Total `23` pairings and `4+27+9+48+375=463` monomials. Every pairing hypergraph is connected because in `W_1²` both odd-degree factors must be joined by at least one covariance edge, and each tensor hyperedge joins its own indices to the two background derivative anchors.

**Tree summation.** For a monomial factorize each `t_F` by a spanning tree on its fluctuation indices plus anchors `0,x`, using `(L2*)`; gluing the factor trees gives a connected multigraph spanning `{0,x}∪F_all` with total length `≥T({0,x}∪F_all)`. Drop edges to a spanning tree with `0-x` path of `k` edges and `n+1−k` off-path fluctuation vertices. Split `q^{Σ}=q^{Σ/2}q^{Σ/2}` (`q=e^{-δ0}`): the path half costs `q^{|x|_1/2}=e^{-(δ0/2)|x|_1}`; the other half sums each path vertex over `Z⁴` giving `S_4(δ0/2)=S`, and each off-path vertex toward its parent giving `S_4(δ0)≤S`; total `S^n`. Summing channel coefficients gives `C_5^{(2)}` exactly. This proves (a); (b) follows because `(1+|x|)^{24}e^{-(δ0-δ1)|x|}` is bounded; (c) follows by summing `|x|_2²q^{|x|_1}` with `Σ_{n∈Z}q^{|n|}=(1+q)/(1−q)` and `Σ_{n∈Z}n²q^{|n|}=2q(1+q)/(1−q)^3`.

**Torus split.** Fix one of the 463 monomials and let `F` be its internal fluctuation tuple (`|F|≤6`).

- *Good (`F⊂B_∞(0,ℓ/4)`):* expand the product difference `∏t_f^{T}−∏t_f^{∞}` over at most `m≤5` error factors. Each `(L3*)` error factor contributes `A0e^{-κ0ℓ}`. Removing one factor leaves at most `c0≤2` unanchored components (exact enumeration over all `2183=Σ m·channel_count` `(monomial,error-factor)` pairs gives histogram `c0=0:1524, 1:622, 2:37`, `c0_max=2`). Each unanchored component costs at most `O(ℓ^4)` volume placements, so the product-difference sum over placements is `≤C_in ℓ^{4c0_max}e^{-κ0ℓ}=C_inℓ^8e^{-κ0ℓ}`. Any polynomial is absorbed into `e^{-(κ0-η)ℓ}` for `η<κ0`.
- *Bad (`F⊄B_∞(0,ℓ/4)`):* choose `y∈F` outside. On the torus `d_T(0,y)≥ℓ/4`, so the connected-tree bound gives `T({0,x}∪F)≥ℓ/4`. Split `e^{-δ0Σ}=e^{-(1-θ)δ0Σ}e^{-θδ0Σ}` (`θ∈(0,1)`): the anchor-to-`y` path costs `e^{-(1-θ)δ0ℓ/4}`, and the remaining `n≤6` vertices sum to at most `S_4(θδ0)^n` (finite constant depending on `θ`). Thus the bad term is `≤C_θ e^{-(1-θ)δ0ℓ/4}`.
- *Combine:* inside `C_in(η)e^{-(κ0-η)ℓ}` by polynomial absorption, outside choose `θ>0` with `(1-θ)δ0/4>η`; then `|Π^{T_ℓ,2}−Π^{(2)}|≤C_V(η)e^{-ηℓ}`. ∎

The Cauchy convergence of `Π^{(T_ℓ),2}` along admissible `ℓ→∞` and existence of the infinite-volume limit follow from this estimate exactly as in earlier report §5.3.

## 3. Proposition 1 audit - `(W),(H),(A),(TL) ⇒ (LOC2*)` (`PROVED-CONDITIONAL`)

Every non-reading step is elementary and was re-derived for this report:

1. **`(W)` and `(H)` ⇒ covariance/tree bounds.** `C_A(i,j)=Σ_{ω:i→j}w_A(ω)` with `Σ_{|ω|=n}|w_A(ω)|≤A_Σρ^n`; summing walks gives `sup_iΣ_j|C_A(i,j)|≤A_Σ/(1−C_wρ)` and `|C_A(i,j)|≤Γ0e^{-δ_w|i−j|_1}`. Differentiating a walk factor at `z` costs `C_He^{-δ_H d(b,z)}` by `(H)`, preserving holomorphy on `D_{r0/2}`. Summability is geometric and uniform in history/step/torus.
2. **`(A)` ⇒ row sums and undifferentiated localization.** From `t_F=Σ_{Y⊃F}t^Y_F`, `|t^Y_F|≤A_Be^{-κ_Bd(Y)}`, with `|Y|≤16(1+d(Y))`, `e^{-κ_Bd}=e^{-(κ_B/2)d}e^{-(κ_B/2)d}` and `(B3)(a)` summation at rate `κ_B/2`:
   `sup_{i1}Σ_{i2…im}|t_{i1…im}|≤C_m A_B c_Σ<∞` (uniform in `N_b`, no volume factor; old-birth geometric sum `Σ_{j≤k}L^{-(k-j)(4+α)}≤(1-L^{-(4+α)})^{-1}`). For a fixed tuple `F`, `|t_F|≤A_0e^{-(κ_B/2)T(F)}`.
3. **Derivative and Cauchy-min.** Differentiating `t^Y_F` in `A(b)` gives `Σ_Y C_m A_Be^{-κ_Bd(Y)}|Y|e^{-δ_H dist(b,Y)}`; splitting `e^{-κ_Bd}=e^{-(κ_B/2)d}e^{-(κ_B/2)d}` and using `min(a,b)(d+s)≤ad+bs` yields `|∂_{A(b)}t_F|≤M e^{-δ_1T({b}∪F)}` with `δ_1=min(κ_B/2,δ_H)`. The centered Cauchy estimate on a polydisc of radius `2r` inside `D_{r0/2}` gives `|∂_{b1}∂_{b2}t_F|≤(M/(2r))e^{-(δ_1/2)T({b1,b2}∪F)}`. Choosing `r=r0/8` makes `2r=r0/4` and keeps every `A∈D_{r0/4}` slice inside `D_{r0/2}` (checked: `|A|+r≤r0/4+r0/8<r0/2`; the earlier report variant uses circle radius `r0/4` directly and constant `4M/r0` on `D_{r0/4}`). Absorbing constants gives `(L2*)` with `δ0=δ_1/2`.
4. **Rate repair.** `(B3)(a)` summability holds only at rate `κ'≥κ/2`; activities have `κ_B=(1−2δ)κ`. For `δ<1/4`, write `κ_B=κ/2+δ_pre`, `δ_pre=(½−2δ)κ>0`, so p=0 rate is `δ_pre`; p=1 `δ_1=min(δ_pre,δ_H)`; p=2 `δ_0=δ_1/2`. At `δ=1/20`: `δ_pre=2κ/5`, and if `δ_H≥2κ/5` then `δ_0=κ/5`. (Exact checks in `w39_205_checks.py`.)
5. **`(TL)` ⇒ `(L3*)`.** On `ℓ`-small domains, localized activities coincide exactly by definition/Lemma TL; non-`ℓ`-small domains have `d(Y)≥ℓ/(8M)−1` and contribute `≤C_m e^{-κ_Bℓ/(16M)}`; winding walks have weight `≤A_Σρ^{ℓ/2}`. For p=0 this gives `|t^{Tℓ}_F−t^∞_F|≤A_Te^{-κ_Tℓ}`. For p=1, the linearized lift walk difference `C_He^{-δ_0^{Bal}ℓ/2}` plus `(H)` summation gives `|∂_{A(b)}(t^{Tℓ}_F−t^∞_F)|≤A_Te^{-κ_Tℓ}e^{-δ_1T({b}∪F)}`. For p=2 apply Cauchy-min to the holomorphic difference `h_T(A)` on the two-bond slice; the exponential tree factor is `≤1` on the `ℓ/4` ball, yielding `(L3*)` with `κ0=κ_T`. Constants satisfy `κ_T<min(κ_B/(16M),δ_0^{Bal}/2,δ_H,−logρ)/2` up to the harmless factor bookkeeping in earlier report §4.5.

**Conclusion:** the elementary implication `(W),(H),(A),(TL),(B1),(B2),(B3)(a,b,d),(B5'), plus printed Lemma TL/added ⇒ (LOC2*)` is `PROVED-CONDITIONAL` and is uniform in step, history, torus side and `g`; none of these steps contains a hidden `N_b` or volume factor. The chain is shortest in the sense that every named reading is consumed at a specific line: `(W)` at row sums/covariance tree bound, `(H)` at p=1 derivative, `(A)` at p=0 activity decomposition and old births, `(TL)` at `(L3*)`.

## 4. Source audit and exact first failing lemma

Line-locked workspace source: `the working archive` (checked by script).

| Named input | Source locator | Audit verdict |
|---|---|---|
| `(A)` localized `W_{A,n}` coefficients uniform in step/history/depth | `(B5)` printed statement at `sec03.tex:229-251`, explicitly: "Later sections apply the second stage to the fluctuation action plus a further family of activities; that extension is Lemma 4.5 below, and it is not part of the printed statement" (`:248-251`). Lemma `added` at `:370-393` is a reading of Balaban's second stage with additional hypotheses (smallness, quadratic growth `≤⅛ϑ‖B‖²`, product Gaussian domination), proved in the TeX from the Bal88a §2 reading; newer source `(B5')`/Lemma 5.19 is outside the printed theorem. | **FAILING LEMMA for literal printed actual Wilson.** Given printed `(B1)-(B5)` alone, the p=0 decomposition with a history-uniform bound independent of the number of old births is exactly what is missing. No counterexample to the extension: it is a proof-reading gap, not a mathematical obstruction. |
| `(W)` covariance walk expansion on complex `D_{r0/2}` | Smith Lemma 4.11 proof/G5, `sec03.tex:915` ("every factor of a walk depending on the background in a bounded neighbourhood"), plus quoted Bal85c Thm 3.7-3.10; real-background print, complex uniform weight `(report)` not spelled verbatim. | `PROVED-CONDITIONAL` reading; second gap after `(A)`. Not load-bearing on the unprinted `(3.132)` bound. |
| `(H)` complex-uniform localized first lift variation | Smith `sec03.tex:967-974` quotes Bal85c Theorem 3.12/(3.133) for the linearized lift walk expansion, used at real backgrounds; uniform complex-`A` `C_He^{-δ_Hd(b,y)}` requires shrinking `r0` and is not verbatim in Theorem 4.1. | `PROVED-CONDITIONAL` reading; third gap. |
| `(TL)` torus locality of base factors/lifts/minimizers | Smith Definition torus-local `:794-805`, Lemma TL `:807` and proof through `:987`: proves torus locality of localized terms `E^{(j)}(X)`, `log Z` terms and states `|Π^{T_ℓ}_{j,μν}(x)−Π_{j,μν}(x)|≤C_Ve^{-κ_Vℓ}` with `κ_V=min{δ0/4, κ/(16M), δ1/8}` (`:985`). Proof uses good domains `Cℓ⁴e^{-δ0ℓ/2}` (`:979`), bad domains `E_0e^{-κℓ/(8M)}` (`:981`), linearized lift walk difference `C_He^{-δ0ℓ/2}` (`:969`). | Printed lemma supplies the final kernel comparison directly with an explicit rate, and the torus-locality operations for localized terms. It does not hand over the full nonlinear complex-uniform `(TL0)` lift error or p=1 complex base-factor derivative `(TL1)` as separate displayed statements; those remain named readings in earlier report, so `(TL)` is **PROVED-CONDITIONAL**, not the first failure. |

**Exact obstruction statement (C11-L1).** Starting from only the literal printed Balaban/Smith theorem (B1)-(B5) and the definitions in Smith `sec03.tex`, the derivation of `(LOC2*)` and hence `(O4c)` fails first at `(A)`: the added-family clause required to bound old-birth activities uniformly in depth is explicitly absent from printed `(B5)`. Conditional on `(B5')`/Lemma 5.19 and the three named readings `(W),(H),(TL)`, `(LOC2*)⇒(O4c)` is complete with the constants of Theorem 1. This is the precise failing lemma; no 4D Wilson counterexample exists and no stronger unconditional claim is made.

## 5. Constant/lineage adjudication

Exact rates in the corpus:
- earlier report: `κ_V=½min(κ0, δ0/8)=min(κ0/2, δ0/16)` (absorbed crude `ℓ^{24}` by halving both).
- earlier report erratum against a note halving a raw `3δ0/16`: `min(κ0/2, 3δ0/32)`. This arithmetic is correct for a halved raw `3δ0/16`, but is not the rate of earlier report/earlier report (which never halves the tail exponent; earlier report absorbs `ℓ^8` into `e^{-κ0ℓ/2}` only), so it should not be quoted as "the correct" rate for those reports.
- earlier report/earlier report: `min(κ0/2, 3δ0/16)` (valid; θ=1/4 outside split `e^{-3δ0ℓ/16}` + inside `ℓ^8e^{-κ0ℓ}` absorbed to `e^{-κ0ℓ/2}`).
- earlier report: `min(κ0/2, δ0/8)` (halves the min unnecessarily; weaker than `3δ0/16` in the `δ0` term).
- earlier report / Theorem 1 here: for every `η<min(κ0,δ0/4)`, `C_V(η)e^{-ηℓ}`. The supremum `min(κ0,δ0/4)` strictly exceeds every fixed rate above for all `κ0,δ0>0` (proof: if `κ0≤3δ0/8`, old `=κ0/2<min(κ0,δ0/4)`; otherwise old `=3δ0/16<min(κ0,δ0/4)`). Script checks the grid and fixed ordering `δ0/16 ≤ 3δ0/32 ≤ δ0/8 ≤ 3δ0/16 ≤ δ0/4`.

`C_5^{(2)}` grouping and the `(m,n)` distribution are exact: `(2,2):4, (3,2):9, (3,4):27, (4,4):48, (5,6):375`; the two `S²` terms combine to `(4A0²+9A0³)S²`. The `C16-O4C` public statement should replace `κ_V=min(κ0/2,3δ0/16)` by `∀η<min(κ0,δ0/4)` (or the fixed choice `(1−ε)min(κ0,δ0/4)`). The `N_b` row-sum bound `|z_2|≤15A_0^5D`, `|F_2|≤30A_0^5D` and log exponent `20` are unchanged; `p0=24` is sharp at fixed rate `δ0`, while our `C_5` bound uses the sharper split `e^{-δ0|x|/2}` with no polynomial.

## 6. Reproducibility

From `the working archive report/`:
```
python3 w39_205_checks.py > checks.log
```
Pure Python 3 stdlib, deterministic, no network, reads only `the working archive` for locators. Result: **SUMMARY PASS=62 FAIL=0**. Checks cover: exact pairings/monomial census and `(m,n)` distribution; `C_5` grouping at four rational `(A0,S)` samples and `C_5≤463A0^5S^6`; `S_4(1/2)=81`; unweighted shell-2 `80` vs `128` and both exact `M_2` rational generating functions; exact Cauchy-min extremal; strict domination of the sharp rate on a grid; rate-repair arithmetic `δ_pre=2κ/5` and final `δ_0=κ/5`; radius containment for Cauchy circles; exact rational identities `c_G²γ_2=c_*` and `c_Gγ_2=B_L/A_L`; source-locator line numbers `250, 370, 807, 816, 985, 915, 969, 979, 981`.

**Limits.** The proofs here are conditional on `(LOC2*)`/the named readings; the only new unconditional statements are finite algebra/combinatorics, the rate-dominance arithmetic, and the source-level failing-lemma identification. Actual 4D SU(2) Wilson `(O4c)/(LOC2*)` unconditional, `c_2^∞=B_L`, history independence, `B_eff=B_L` and mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
