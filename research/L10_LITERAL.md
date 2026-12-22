# L10_LITERAL - literal L10 for SU(2): exact-RG normal forms, a self-contained forward invariant-region theorem, and the exact missing estimate

**Working directory / all outputs:** `[internal archive]`
**Labels (strict):** `QUOTE` = verbatim with locator; `PROVED` = algebra/arithmetic proved here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS` = plausible route with named unproved steps; `NUMERICAL` = finite/float check, never a proof; `COUNTEREXAMPLE` = explicit refutation in a stated model class; `OPEN`; `RED FLAG`.

---

## 0. Bottom line

1. **Unconditional literal L10 remains `OPEN`.** Smith/Balaban as audited give only the one-loop cumulative identity `|B_n−c_G n log L|≤E` (Thm 4.24, `sec03.tex:2465-2469`), the per-step bound `|β^B_{j+1}−b_j|≤C_1 g_j^2(1+\log(1/g_j))^{20}` (Prop. 4.15, `sec03.tex:719-736, 1161-1168`), and exact shooting. They do not give a second-order per-step flow, a prescribed forward invariant region, or the coefficient identification. `L10_RECONCILIATION.md` §0(5), (O1) remains exact: literal L10 is `OPEN`.

2. **Self-contained conditional theorem (`PROVED-CONDITIONAL`, Theorem 3.5).** We isolate a normal-form tail-tube estimate `(L10-NF)` for the step map (four explicit inequalities, §2.4) and prove, with no other analytic input, that:
   - a nonlinear tail coordinate `δ=R−R_*` and its one-step map `F` are absorbed by an exact cohomological change of variables `v=u+a(δ)/u` (Lemma 3.1-3.2, `PROVED`), removing the history-dependent linear feedback `ℓ(δ_j)/u_j`;
   - the two-loop Fatou coordinate `Φ_B(u)=u/A_L−(B/A_L^2)\log u` decreases by `1+O(u^{-2}(1+\log u)^M)` per step, and the barrier estimate gives a uniform forward-orbit theorem (Lemma 3.3-3.4, `PROVED`);
   - if the effective coefficient `B_eff` at the attracting profile satisfies `B_eff≤B_L=c_*\log L`, the forward trajectory from the explicit two-loop-tuned initial coupling `u_0^{af}=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)` (asymptotically `h+A_LN+(B_L/A_L)\log((h+A_LN)/h)+O_h(1)`) remains in the small-coupling tube `u_k≥U_*` for every `0≤k≤N`, uniformly in `N`, step, and torus, with terminal bound `u_N≥h−C_h`; if `B_eff=B_L` it is two-sided `|u_N−h|≤C_h`; if `B_eff>B_L` the trajectory necessarily exits the tube for some `k≤N` for all sufficiently large `N` (Theorem 3.5, `PROVED-CONDITIONAL` on `(L10-NF)`).

3. **Sharpness / converse (`PROVED`, Corollary 3.6).** In the `(L10-NF)` class, uniform forward containment for the two-loop-tuned initial family holds iff `B_eff≤B_L`; uniform two-sided terminal pinning holds iff `B_eff=B_L`. If `ℓ≠0` on the tail ball, then the **unchanged-coordinate** per-step estimate with a fixed coefficient fails by the non-summable term `ℓ(δ_j)/u_j`; the literal fixed-coordinate two-loop expansion therefore requires either `ℓ≡0` (centered feedback), restriction to `ker ℓ`, or passage to the normal-form coordinate `v`. This sharpens `O4AC_PROOF.md` §4 and `ANALYTIC_RG_REMAINDER.md` §§4.1-4.2 for the literal forward problem.

4. **Exact missing estimate isolated (`OPEN` for actual SU(2); §4).** For the actual Wilson block map, `(L10-NF)` breaks into exactly four unproved/finite parts:
   - **(E1) statement lock** `b_j=A_L` (`C2` of `L10_RECONCILIATION.md`; scale invariance + Thm 4.24; not printed as a line);
   - **(E2) uniform order-`g^4` finite-torus real-square expansion** `(O4b+)` with `a=6` (conditional on `(A1)-(A3)` in report; `(O4a)` itself is `PROVED-CONDITIONAL` in `O4AC_PROOF.md` §2);
   - **(E3) infinite-volume order-`g^2` kernel and its history-uniform exponential localization** `(O4c)` on `(LOC2)` (`PROVED-CONDITIONAL` on `(LOC2)` in `O4AC_PROOF.md` §3; `(LOC2)` derivation from `(B2),(B5),(B1)` is `PROOF SKETCH WITH GAPS`), plus a history-uniform tail realization `R_j`, contraction `F`, bound `ℓ`, and `(O4-unif)` so that `c₂(k,g_{<k})=B_eff+ℓ(R_k−R_*)` on a bounded tube;
   - **(E4) coefficient inequality/equality** `B_eff≤B_L` (or `=B_L` for two-sided; equivalently the weighted averaged bound `limsup_N Σ_{j<N}(c₂^{(j)}−B_L)/u_j<∞` of report). `(O4a)+(O4b+)+(O4c)` alone do not imply it (`COUNTEREXAMPLE`, `O4AC_PROOF.md` §4.2); finite Taylor jets cannot decide it (`COUNTEREXAMPLE`, report §0(6)).
   **(E1)-(E4) together are the exact missing estimate `(ME)` of §4.3.** No actual 4D SU(2) constant `B_eff`, contraction `ρ`, or tube `(r,U_*)` is computed here.

5. **Relation to Smith and prior audits is unchanged.** Smith's `O(u^{-1}\log^{20}u)` bound is strictly weaker than `O(u^{-2}(1+\log u)^M)` for every fixed `M`; `(O4a-c)` with history-dependent `c₂` does not imply uniformity; exact shooting is sufficient for Smith Thm 4.8(i)-(iv) but is not literal forward L10. No mass-gap seed `E`, `(I1)`, `(I2)`, UV-transfer print check, or Lean claim is advanced.

**`RED FLAG`s.** Do not describe Theorem 3.5 as a proof of `(L10-NF)` for SU(2), as a computation of `B_eff` or `c_*=17/(3π^4)`, or as a proof of literal L10. Do not describe `(O4a-c)` as implying `c₂=c_*\log L` or history-independence. Do not use the toy `(L10-NF)` models as gauge-theory evidence. Do not cite Smith Prop. 4.15 as a two-loop remainder.

---

## 1. Setting, dictionary, and quoted Smith output

### 1.1 SU(2) normalisation (`PROVED` algebra; `NUMERICAL` values)

`G=SU(2)` fundamental (`N_ρ=2,C_A=2,T_ρ=1/2`), Wilson action `S_W(U)=Σ_p(1−½Re Tr U_p)`, inverse coupling
`u_k:=g_k^{-2}=β_W=4x`. One IR block step of odd size `L≥13` (or illustrative `L=3`) has, by the standard two-loop finite-step algebra and the dictionary of `L10_TWOLOOP.md`/`ANALYTIC_RG_REMAINDER.md` §1,
```
c_G = 8β_0 = 11/(3π²),       c_* = 32β_1 = 17/(3π⁴),       γ₂ := c_*/c_G² = 51/121,
A_L := c_G log L,            B_L := c_* log L = A_L² γ₂/log L,     B_L/A_L = c_G γ₂ = c_*/c_G.
```
For `L=3`: `A_L=0.408146557323…`, `B_L=0.063910560808…`; for `L=13`: `A_L=0.952906917895…`, `B_L=0.149213105998…`; `B_L/A_L=c_*/c_G=0.156587283810…` independent of `L` (`NUMERICAL`, checks §2). The target "two-loop flow" in the pinned variable `u` is
```
β^B_{j+1}=A_L+B_L/u_j+r_{j+1},      |r_{j+1}|≤C_* u_j^{-2}(1+\log u_j)^M,        (L10-step-2)
```
or in the normal-form coordinate `v` of §3 below; in `g_j=u_j^{-1/2}` this is `g_{j+1}=g_j+4β_0(\log L)g_j³+[24β_0²(\log L)²+16β_1\log L]g_j⁵+O(g_j⁷(1+\log(1/g_j))^M)`.

### 1.2 Quoted Smith statements (`QUOTE`)

`QUOTE` (`sec03.tex:105-119`):
> "The coupling recursion. … `u_{k+1}=u_k−\sThreeB_{k+1}(g_0,…,g_k)`, `u_k:=g_k^{-2}` … A history `(g_0,…,g_n)` is *admitted* if `g_j∈(0,γ]` …"

`QUOTE` (`sec03.tex:719-736`, Prop. 4.9/Prop. 4.15):
> "There are constants `C_1<∞` and `E<∞`, depending only on the data of Theorem 4.1, and coupling-independent numbers `b_j`, `j≥0`, such that: (a) for every admitted history `(g_0,…,g_j)` with `g_j≤γ_B`, `|\sThreeB_{j+1}(g_0,…,g_j)−b_j|≤C_1 g_j^2(1+\log(1/g_j))^{20}`; (b) with `B_n=Σ_{j<n}b_j`, `|B_n−c_G n\log L|≤E`."

`QUOTE` (`sec03.tex:1161-1168`, Prop. 4.15 proof statement):
> "The limit `b_k=\lim_{g→0+}β(g)` exists. It equals the coefficient of the Gaussian factor `\log Z^{(k)}` alone, depends on no coupling, and does not depend on the depth or the torus."

`QUOTE` (`sec03.tex:2465-2470`, Thm 4.24):
> "With `E=B_{\rm IR}+B_{\rm coarse}+½C_k+C'_k`, for every `n≥0`, `|B_n−c_G n\log L|≤E`."

`QUOTE` (`sec03.tex:607-611`, choice of `γ`):
> "`0<γ≤\min(γ_{\rm B},e^{-10})`, `4Eγ^2≤1`, `C_1γ^2(1+\log(1/γ))^{20}≤½\sThreeAL`."

`QUOTE` (`sec03.tex:640-656`, Thm 4.8(ii) band): along the exact-shooting history with `u_N=h`,
`½A_L(n−k)−2E≤u_k−u_n≤(3/2)A_L(n−k)+2E`, `|u_{k+1}−u_k|≤D'`, `u_k≥½(u_n+A_L(n−k))`.

`PROVED` translation: `g_j²(1+\log(1/g_j))^{20}=u_j^{-1}(1+½\log u_j)^{20}`, which is **strictly larger** than `u_j^{-2}(1+\log u_j)^M` for every fixed `M` as `u_j→∞` (ratio `u_j/(1+\log u_j)^{M-20}→∞`). Prop. 4.15 neither extracts nor excludes `c_*` and cannot bootstrap to `(L10-step-2)` (`L10_REMAINDER.md` §1.2; `O4AC_PROOF.md` §1). Also `b_j` is only stated coupling/depth/torus-independent as a family; identifying `b_j≡A_L` uses scale invariance plus Thm 4.24 (`L10_RECONCILIATION.md` C2; `OPEN` statement lock in the paper text). Our Theorem 3.5 takes the per-step leading value `A_L` as part of `(L10-NF)` and therefore does **not** hide this lock.

### 1.3 Three distinct statements hidden under "literal L10"

To avoid the ambiguities flagged in `GAP_SPEC.md` §2.3 (P6-P10), we separate:
- **(L10-A, fixed-coordinate two-loop expansion):** (L10-step-2) with `β^B_{j+1}=A_L+B_L/u_j+r_{j+1}` uniformly on every admitted history and torus, constants independent of step/depth/history.
- **(L10-B, forward invariant region):** for every depth `N` and fixed `h≥h_0`, starting from an explicit two-loop-tuned initial coupling (defined in §3.4), the derived forward recursion `u_{j+1}=u_j−β^B_{j+1}` stays in the small-coupling region `u_k≥U_*` (equivalently `g_k≤γ_*`) for every `0≤k≤N`, with constants uniform in `N,k,torus,history`.
- **(L10-C, Smith exact shooting):** for every `h≥h_1,N` there exists `β_N(h)` with `u_N=h` and the band; proved conditionally by Smith Thm 4.8(i)-(iv) without a two-loop coefficient.
`(L10-A)⇒(L10-B)` in the centered/`ℓ=0` case and in normal-form coordinates; **(L10-B) does not require `(L10-A)` with the exact coefficient `B_L`** (only `B_eff≤B_L`), and `(L10-C)` implies neither `(L10-A)` nor a forward prescribed-coupling `(L10-B)`. Theorem 3.5 proves `(L10-B)` - and the normal-form version of `(L10-A)` - conditionally, and shows exactly where `(L10-A)` in the original coordinate needs centering.

---

## 2. Exact RG origin of the normal-form structure and statement of `(L10-NF)`

### 2.1 Finite-dimensional exact determinant/feedback lemma (`PROVED`)

Let `K` be a real symmetric positive `N×N` matrix and `R_2` a real symmetric matrix with `‖K^{-1/2}R_2K^{-1/2}‖<u`, `u>0`. Then
```
½ log det(uK+R_2) = ½ log det(uK) + (2u)^{-1} Tr(K^{-1}R_2) − (4u²)^{-1} Tr((K^{-1}R_2)²) + O(u^{-3}‖R_2‖³).
```
Proof: substitute `M=u^{-1}K^{-1}R_2`, use `Tr log(I+M)=Σ_{m≥1}(−1)^{m+1}Tr(M^m)/m` absolutely for `‖M‖<1`; the tail after `m=1` is bounded by `C u^{-2}‖R_2‖²` when `‖K^{-1}‖‖R_2‖/u≤θ<1`. Thus the coefficient linear in the irrelevant quadratic operator `R_2` is the bounded linear functional `ℓ(R_2)=½Tr(K^{-1}R_2)`; quadratic and higher terms are `O(u^{-2}‖R_2‖²)`, which on a bounded tail tube `‖R_2‖≤r` is `O(u^{-2})` and belongs to the remainder `r_j`. This is the exact origin of the `(B+ℓ(δ))/u + r` form of `(L10-NF)` (`ANALYTIC_RG_REMAINDER.md` §2.1; `RG_LEMMA_SPEC_CORRECTED.md` (H2)).

`PROVED` toy exact-integrals corroborating the two cases (not gauge theory):
- `S=(u/2)Φ²+½(u+RΦ²)|η|²`, `η∈R^N`, gives exactly `u'=u+NR/u` and quartic `−NR²Φ⁴/(4u²)+…` (`ℓ(R)=NR`; replace `R→−R` for sign).
- `S=(u/2)Φ²+½(uI+RΦ² diag(1,−1))[η,η]`, `η∈R²`, gives `det=u²−R²Φ⁴` and **no** `Φ²` term at any order in `R` (`ℓ≡0`; leading feedback `O(R²/u²)`).
These realize linear feedback with nonzero `ℓ` and centered feedback with `ℓ=0`; they are finite-dimensional countermodels, not SU(2) estimates.

### 2.2 Tail coordinates and the four conditions of `(L10-NF)` (`HYPOTHESIS/OPEN` for SU(2))

Fix SU(2), odd `L` and `A_L,B_L` as in §1.1. Let `E` be a real Banach space (the space of irrelevant/localized effective-action tails; e.g. a Balaban localized-density norm or the gauge-invariant action space of `RG_LEMMA_SPEC_CORRECTED` §1.4), `B_r={δ∈E:‖δ‖≤r}`. Say the **normal-form tail-tube hypothesis `(L10-NF)`** holds with data
`(E, r>0, U_*>0, ρ∈[0,1), M_r,M_ψ≥0, C_r,C_ψ<∞, R_*∈E, F:B_r→B_r, F(0)=0, Lip(F)≤ρ, ℓ∈E^*, B_eff∈R)`
if for every admitted step `j` with `u_j≥U_*` and tail `δ_j:=R_j−R_*∈B_r`:
```
(NF1)  β^B_{j+1} = A_L + [B_eff + ℓ(δ_j)]/u_j + r_j,     |r_j| ≤ C_r u_j^{-2}(1+\log u_j)^{M_r};
(NF2)  δ_{j+1} = F(δ_j) + Ψ_j(δ_j),        sup_{δ∈B_r}‖Ψ_j(δ)‖ ≤ C_ψ u_j^{-1}(1+\log u_j)^{M_ψ};
(NF3)  ρ r + C_ψ U_*^{-1}(1+\log U_*)^{M_ψ} ≤ r                    (tail-tube closure);
(NF4)  (|B_eff| + ‖ℓ‖ r)/U_* + C_r U_*^{-2}(1+\log U_*)^{M_r} ≤ A_L/2    (step-size margin).
```
We call `B_eff` the **effective two-loop coefficient at the reference profile `R_*`**; `ℓ(δ_j)` is the history-dependent linear feedback around `R_*`. Initial tail `δ_0∈B_r` is fixed; pure Wilson initial data corresponds to a fixed `R_0` (not necessarily `R_*`). We deliberately write `Ψ_j` with the `1/u_j` generation power (stable attracting profile at `u=∞`). Notes:
- `(NF2)` with `Ψ=0` covers the exact linear/attracting-tail models; `(NF4)` gives per-step decrement `A_L+(B_eff+ℓ(δ_j))/u_j+r_j ∈ [A_L/2,3A_L/2]`, in particular positivity, for `u_j≥U_*`.
- If the O(1) tail map has a hyperbolic attracting fixed point `R_*` with nonlinear part, it is absorbed into `F` below; if the `O(1/u)` map produces a fixed profile shifted by `O(1/u)`, `(NF2)` is the linearized form. A nonzero `R_*` is allowed; it is **not** assumed that `R_*=0` or that `B_eff` equals the pure-Wilson coefficient `c₂^0`.
- `(NF1)` is stated with **per-step** `A_L`. Smith's Prop. 4.15 only gives `b_j` with cumulative bound; `(E1)` below is precisely the bridge.

### 2.3 Why `ℓ` cannot be ignored in the original coordinate (`PROVED` formal)

If `δ_j` varies in `B_r` and `ℓ≠0`, then `(NF1)` has a term `ℓ(δ_j)/u_j` of order `u_j^{-1}`. For two tails with the same `u` and `δ,δ'` with `ℓ(δ−δ')≠0`, their increments differ by `ℓ(δ−δ')/u`; no single fixed coefficient makes both residuals `O(u^{-2}(1+\log u)^M)` for any fixed `M` (ratio `u/(1+\log u)^M→∞`). This is the finite-dimensional obstruction of `O4AC_PROOF.md` §4.2 and the exact-RG model `u'=u−A−(B+NR)/u`, `R'=λR+μ`. What is new in §3 is that this term can be **exactly removed** from the marginal dynamics by a near-identity coordinate change because its weighted sum telescopes when the tail maps to an attracting profile.

---

## 3. Self-contained normal-form and forward-invariant-region theorem

### 3.1 Nonlinear tail cohomology (`PROVED`)

**Lemma 3.1.** Let `E` be a real Banach space, `B_r={δ:‖δ‖≤r}`, `F:B_r→B_r`, `F(0)=0`, `Lip(F)≤ρ<1`, and `ℓ∈E^*`. Define
```
a(δ) := −Σ_{n=0}^∞ ℓ(F^{∘n}(δ)),     δ∈B_r.                              (3.1)
```
Then the series converges uniformly and absolutely on `B_r`; `a(0)=0`;
```
|a(δ)| ≤ ‖ℓ‖ r/(1−ρ),       |a(δ)−a(δ')| ≤ ‖ℓ‖/(1−ρ) ‖δ−δ'‖,             (3.2)
a(F(δ)) − a(δ) = ℓ(δ)      for all δ∈B_r.                                 (3.3)
```
If `F` is analytic (real/holomorphic), `a` is analytic on `B_r` (uniform limit of analytic functions).

*Proof.* `|ℓ(F^nδ)|≤‖ℓ‖ρ^n r`; the geometric majorant gives uniform convergence, (3.2) by summing Lipschitz bounds, and (3.3) by telescoping `a(Fδ)−a(δ)=−Σ_{n≥0}ℓ(F^{n+1}δ)+Σ_{n≥0}ℓ(F^nδ)=ℓ(δ)`. ∎

### 3.2 Exact normal-form coordinate (`PROVED-CONDITIONAL` algebra under `(NF1)-(NF2)`)

**Lemma 3.2 (normal-form reduction).** Assume `(NF1)-(NF2)` on a tube with `u_j≥U_*`, `δ_j∈B_r`, and suppose `U_*≥max(1,3A_L)` and `u_{j+1}≥U_*/2`. Let `a` be as in Lemma 3.1 and define
```
v_j := u_j + a(δ_j)/u_j.                                                   (3.4)
```
Set `M:=max(M_r,M_ψ,0)`. There is `C<∞` (depending only on `A_L,U_*,C_r,C_ψ,‖ℓ‖,r,ρ`) such that
```
|v_j−u_j| ≤ C_a/u_j,          C_a := ‖ℓ‖ r/(1−ρ),                         (3.5)
v_{j+1} = v_j − A_L − B_eff/v_j + e_j,     |e_j| ≤ C v_j^{-2}(1+\log v_j)^M.   (3.6)
```
The map `(u,δ)↦(v,δ)` is a near-identity bi-Lipschitz map (analytic if `F` is analytic) of the tube onto a shifted tube for `U_*` large (`∂v/∂u=1−a(δ)/u²≥1/2`); `u=v−a(δ)/v+O(v^{-3})`.

*Proof.* Put `ℓ_j=ℓ(δ_j)`. By (3.3), `a(δ_{j+1})−a(δ_j)=ℓ_j+R_j` with `|R_j|≤Lip(a)‖Ψ_j‖≤C_a' u_j^{-1}(1+\log u_j)^{M_ψ}`. Using (NF1),
`u_{j+1}=u_j−A_L−(B_eff+ℓ_j)/u_j−r_j`. Then
```
v_{j+1}−v_j = (u_{j+1}−u_j) + a(δ_{j+1})/u_{j+1} − a(δ_j)/u_j
 = −A_L−(B_eff+ℓ_j)/u_j−r_j
   + (a(δ_j)+ℓ_j+R_j)/u_{j+1} − a(δ_j)/u_j
 = −A_L−B_eff/u_j − r_j + R_j/u_j + a(δ_{j+1})(1/u_{j+1}−1/u_j).
```
The last term is `O(u_j^{-2})` because `u_j−u_{j+1}=A_L+O(u_j^{-1})` and `u_j,u_{j+1}≥U_*/2`, and `|R_j|/u_j≤C u_j^{-2}(1+\log u_j)^{M_ψ}`. Replacing `1/u_j` by `1/v_j` changes `B_eff/u_j` by `O(u_j^{-3})` using (3.5), while `u_j^{-2}(1+\log u_j)^{M_r}≤C' v_j^{-2}(1+\log v_j)^{M_r}` for `u_j,v_j≥2`. This gives (3.6); the bi-Lipschitz claim follows from (3.5) and `|a(δ)/u²|≤1/2`. ∎

**Consequence.** In the coordinate `v`, the history-dependent `ℓ(δ_j)/u_j` has disappeared and the expansion has the **fixed** effective coefficient `B_eff` with remainder `O(v^{-2}(1+\log v)^M)`. In the original `u`, the weighted feedback is not zero pointwise, but it is a coboundary: for any orbit,
```
Σ_{j=0}^{N−1} ℓ(δ_j)/u_j = a(δ_N)/u_N − a(δ_0)/u_0
 + Σ_{j=0}^{N−1} a(δ_{j+1})(1/u_j−1/u_{j+1}) − Σ_{j=0}^{N−1} R_j/u_j,        (3.7)
```
with `|R_j|≤Lip(a)‖Ψ_j‖`; the boundary term is `O(1/U_*)`, the middle sum is `O(Σu_j^{-2})`, and the last is `O(Σ u_j^{-2}(1+\log u_j)^{M_ψ})`. Along any orbit with `u_j` growing linearly backwards to the UV, all three series are `O_h(1)` **uniformly in `N`**, independently of the detailed step-dependent `ℓ(δ_j)`. This is the exact reason the history feedback does not obstruct upper containment (though it does obstruct a fixed-coordinate per-step expansion with fixed coefficient).

### 3.3 The two-loop Fatou coordinate (`PROVED` algebra)

For `A>0`, `B∈R` and `u>0`, set
```
Φ_B(u) := u/A − (B/A²)\log u,        Φ'_B(u)=1/A − B/(A²u).               (3.8)
```
For `u>max(1,B/A)` (if `B>0`; automatic larger if `B≤0`) `Φ_B` is strictly increasing, with inverse `Φ_B^{-1}`; for `u≥U_0` with `U_0` large, `1/(2A)≤Φ'_B(u)≤2/A`.

**Lemma 3.3 (one-step Fatou bound; `PROVED`).** Let `M≥0`, `u'=u−A−B/u+e` with `|e|≤C_e u^{-2}(1+\log u)^M` and `u,u'≥U_0` large. Then
```
Φ_B(u)−Φ_B(u') = 1 − (B²/A² + B/2)/u² − e/A + O(u^{-3}(1+\log u)^M),     (3.9)
|Φ_B(u')−Φ_B(u)+1| ≤ C_F u^{-2}(1+\log u)^M,  C_F=1+|B|/2+(B/A)²+C_e+C'.   (3.10)
```
*Proof.* Put `x=1/u`, `d=u−u'=A+B/u−e`, so `d/u=A x+B x²−e x`. For `u≥U_0` large, `log(u/u')=−\log(1−d/u)=d/u+½(d/u)²+O(u^{-3}(1+\log u)^M)`, hence
`log(u/u')=A/u+(B+A²/2)/u²+O(u^{-3}(1+\log u)^M)`. Also `d/A=1+B/(Au)−e/A`. Substituting into `Φ_B(u)−Φ_B(u')=d/A−(B/A²)\log(u/u')` gives (3.9) (the `x²` coefficient is `−(B/A²)(B+A²/2)=−(B²/A²+B/2)`; checks §3). Bound (3.10) follows using `|e|≤C_e u^{-2}(1+\log u)^M` and `u^{-3}(1+\log u)^M≤u^{-2}(1+\log u)^M`. ∎

*Remark on the coefficient.* With `B=B_L`, `A=A_L`, using `B_L/A_L=c_Gγ₂` and `B_L=c_G²γ₂\log L`, the `u^{-2}` coefficient in (3.9) is `B_L²/A_L²+B_L/2 = c_G²γ₂² + ½c_G²γ₂\log L = c_G²γ₂(γ₂+½\log L)`; the exact rational check in `l10_literal_checks.py` §3 guards the `B/2` term (`(B/A²)(A²/2)=B/2`, not `1/2`). Only the qualitative bound (3.10) is used in the theorem.

**Lemma 3.3′ (two-loop-tuned initial coupling; `PROVED`).** For fixed `h≥1,N≥1` define
```
y_0(h,N) := Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)    (unique for h>max(1,B_L/A_L)).    (3.11)
```
Then
```
y_0(h,N) = h + A_L N + (B_L/A_L)\log((h+A_LN)/h) + O_h(1),                 (3.12)
```
with the `O_h(1)` independent of `N` (indeed the difference is `O_h(\log(N+2)/(N+1))`). In particular `y_0(h,N)≥h` and `y_0(h,N)=A_LN+O_h(\log N)`. Conversely, for any prescribed two-loop-formula value `u_0=h+A_LN+(B_L/A_L)\log((h+A_LN)/h)+C_0` with a constant `C_0` in the admissible matching window, `y_0` differs by `O_h(|C_0|+1)`; only a bounded-window convention is needed for the invariant-region statement.

*Proof.* Put `z=h+A_LN+(B_L/A_L)\log((h+A_LN)/h)`. Then
`Φ_B(z)−Φ_B(h)=N+(B/A²)\log((h+AN)/z)=N+O_h(\log(N+2)/(N+1))`, because `(h+AN)/z=1−O_h(\log N/(h+AN))` and `A=A_L,B=B_L`. Since `Φ'_B∈[1/(2A),2/A]` on `[h/2,∞)`, (3.12) follows by the mean-value theorem. ∎

### 3.4 Barrier lemma: forward flow inside the tube (`PROVED`)

**Lemma 3.4 (barrier/tuned forward orbit).** Fix `A>0,B∈R`, `M≥0`, `C_F<∞`. Suppose on `v≥U_0` (large) a step map has the form
```
v_{j+1}=v_j−A−B/v_j+e_j,      |Φ_B(v_{j+1})−Φ_B(v_j)+1|≤C_F v_j^{-2}(1+\log v_j)^M,   (3.13)
```
and `v_j−v_{j+1}∈[A/2,3A/2]`. For `h≥h_0(A,B,M,C_F,U_0)` sufficiently large, let `v_0=Φ_B^{-1}(Φ_B(h)+N)`. Then for every `N≥1` the forward orbit `v_0,…,v_N` satisfies `v_j≥h/2` for all `j` and
```
|Φ_B(v_N)−Φ_B(h)|≤Δ(h),        |v_N−h|≤2AΔ(h),                            (3.14)
```
where `Δ(h):=2S(h)` and
```
S(h):=C_F(h/2)^{-2}(1+\log(h/2))^M
      + C_F Σ_{m=1}^∞ [h+(A/4)m]^{-2}(1+\log(h+(A/4)m))^M < ∞.            (3.15)
```
The bound is uniform in `N` and in all targets `h'≥h_0`.

*Proof.* `S(h)<∞` since `Σ_m m^{-2}log^M m<∞`; for `h` large `Δ(h)<1/2` and `h` dominates `AΔ(h)`. Define barriers for `0≤j≤N`, with `m=N−j`,
```
L_j:=Φ_B^{-1}(Φ_B(h)+m−Δ(h)),    U_j:=Φ_B^{-1}(Φ_B(h)+m+Δ(h)).           (3.16)
```
For `m=0`, `L_N≥h/2` for `h` large; for `m≥1`, since `m−Δ(h)≥m/2`, and `Φ_B(u)−Φ_B(h)≤(2/A)(u−h)` with `Φ_B` increasing, `L_j≥h+(A/4)m≥h/2`. Also `L_0<v_0<U_0`. Suppose for contradiction that `k` is the first index with `v_k∉(L_k,U_k)`. For `j<k`, `v_j∈[L_j,U_j]`, hence `v_j≥h/2≥U_0` and (3.13) applies; moreover `L_j≥h+(A/4)(N−j)` for `j<N`. Summing (3.13) from `j=0` to `k−1` gives
```
Φ_B(v_k)=Φ_B(v_0)−k+Σ_{j<k}z_j,     |z_j|≤C_F v_j^{-2}(1+\log v_j)^M.
```
Since `K(v)=C_F v^{-2}(1+\log v)^M` is decreasing for `v≥h/2` (take `h` larger if `M>0`), and `m=N−j≥1` for `j<k≤N`,
```
|Σ_{j<k}z_j| ≤ C_F Σ_{m=1}^{N} [h+(A/4)m]^{-2}(1+\log(h+(A/4)m))^M < S(h)=Δ/2.
```
Hence `Φ_B(v_k)` is within `Δ/2` of `Φ_B(h)+N−k`, contradicting `v_k∉(L_k,U_k)` (whose Φ-interval has half-width `Δ`). Thus all `v_j∈[L_j,U_j]`, in particular `v_N∈[L_N,U_N]` gives (3.14). ∎

### 3.5 Main theorem: literal-L10 forward invariant region (`PROVED-CONDITIONAL`)

**Theorem 3.5.** Fix SU(2), odd `L`, `A=A_L=c_G\log L>0`, `B_L=c_*\log L>0`, `γ₂=c_*/c_G²`. Assume `(L10-NF)` holds with data `(E,r,U_*,ρ,M_r,M_ψ,C_r,C_ψ,R_*,F,ℓ,B_eff)` and `U_*` enlarged if needed so that `U_*` exceeds the thresholds of Lemma 3.2 and (3.13), and let `δ_0∈B_r` be fixed. Put `h_†=h_†(data)>0` sufficiently large. For any `h≥h_†`, `N≥1`, define the two-loop-tuned initial marginal coupling
```
v_0 := Φ_{B_L}^{-1}(Φ_{B_L}(h)+N),                                         (3.17)
```
and physical initial `u_0` by `u_0+a(δ_0)/u_0=v_0` (unique for `v_0` large; `u_0=v_0+O(1/v_0)=h+A_LN+(B_L/A_L)\log((h+A_LN)/h)+O_h(1)`). Let `u_j,δ_j` be the forward recursion of `(NF1)-(NF2)` from `(u_0,δ_0)`. Then:
1. **`B_eff≤B_L` (forward containment):** the trajectory stays in the tube `u_j≥U_*` and `δ_j∈B_r` for every `0≤j≤N`, and
   ```
   u_N ≥ h − C_h^†,              |u_0−[h+A_LN+(B_L/A_L)\log((h+A_LN)/h)]| ≤ C_h^†,   (3.18)
   ```
   with `C_h^†` depending only on the data, `h` and `δ_0`, **independent of `N`** (and of step `j`). In the normal-form coordinate `v`, the forward step estimate `(3.6)` holds uniformly with coefficient `B_eff`.
2. **`B_eff=B_L` (two-sided literal two-loop window):** additionally
   ```
   |u_N−h| ≤ C_h^†,             |v_N−h| ≤ 2A_LΔ(h).                          (3.19)
   ```
3. **`B_eff>B_L` (sharp failure of containment):** for every `N` larger than an explicit `N_max(h,U_*,B_eff−B_L,data)`, no trajectory with this two-loop-tuned initial value can remain in the tube through step `N`: it exits `{u≥U_*}` (or fails `δ∈B_r`) at some `k≤N`. If one assumes the tube holds through `N`, the comparison identity forces `Φ_{B_eff}(v_N)<Φ_{B_eff}(U_*)` (indeed `v_N<U_*`) once `((B_eff−B_L)/A_L²)\log(1+A_LN/(2h))>C^0(U_*)+O_h(1)`.
4. **Uniformity:** all constants in (1)-(2) are independent of `N`, the step index, the torus side and the admitted history in the tube; `h_†` and `C_h^†` may depend on `h,δ_0` and the fixed data of `(L10-NF)` (and, when `(L10-NF)` is instantiated from Smith, only on the unnamed constants entering its bridge).

*Proof.* Lemma 3.2 gives (3.6) for `v_j=u_j+a(δ_j)/u_j` with `B=B_eff`, once the orbit is in the tube. Let `h_eff` be defined by
```
Φ_{B_eff}(h_eff)=Φ_{B_eff}(v_0)−N     (which exists for h large).           (3.20)
```
Put `D(u):=Φ_{B_L}(u)−Φ_{B_eff}(u)=((B_eff−B_L)/A_L²)\log u`. Since `Φ_{B_eff}(v_0)=Φ_{B_L}(v_0)−D(v_0)=Φ_{B_L}(h)+N−D(v_0)`, we get
```
Φ_{B_eff}(h_eff)−Φ_{B_eff}(h) = D(h)−D(v_0)
 = −((B_eff−B_L)/A_L²)\log(v_0/h).                                        (3.21)
```
Because `Φ_{B_eff}` is strictly increasing on `[h/2,∞)`, (3.21) gives `h_eff≥h` whenever `B_eff≤B_L` and `v_0≥h`.

**Case `B_eff≤B_L`.** Then `h_eff≥h≥h_†`. Apply Lemma 3.4 to `(3.6)` with target `h_eff` and initial `v_0=Φ_{B_eff}^{-1}(Φ_{B_eff}(h_eff)+N)`: it gives `v_j≥h_eff/2≥h/2≥U_*` and `|v_N−h_eff|≤2A_LΔ(h_eff)≤2A_LΔ(h)` (for `h_eff≥h`; `Δ` is nonincreasing). Hence `v_N≥h_eff−C_h≥h−C_h`; `u_j=v_j+O(1/v_j)` implies `u_j≥U_*` (enlarge `h_†`) and (3.18). For `B_eff=B_L`, `D≡0` so `h_eff=h`, yielding (3.19). The tail bound `δ_j∈B_r` follows inductively from (NF2)-(NF3) once `u_j≥U_*`.

**Case `B_eff>B_L`.** Suppose for contradiction that the tube holds for all `j≤N`. Then `(NF4)` implies `v_j−v_{j+1}∈[A_L/2,3A_L/2]` for all `j<N`, so (for `U_*` large, `v_N≥U_*/2`) `v_j≥U_*/2+(A_L/2)(N−j)`. By Lemma 3.3 with `M=max(M_r,M_ψ,0)`, `Σ_{j<N}|Φ_{B_eff}(v_{j+1})−Φ_{B_eff}(v_j)+1|≤C^0(U_*)=C_FΣ_{m=0}∞(U_*/2+(A_L/2)m)^{-2}(1+\log(...))^{M}<∞`, uniformly in `N`. Therefore
`Φ_{B_eff}(v_N)=Φ_{B_eff}(v_0)−N+O(1)`, and by (3.20)
`Φ_{B_eff}(v_N)−Φ_{B_eff}(h_eff)=O(1)`, so
`Φ_{B_eff}(v_N)−Φ_{B_eff}(h)=−(B_eff−B_L)/A_L²\log(v_0/h)+O(1)`. Since `v_0≥h+A_LN/2` for large `N`, the right side tends to `−∞` like `−c\log N`, contradicting `v_N≥U_*` and the lower bound of `Φ_{B_eff}` on `[U_*,∞)`. Hence the tube must fail for all sufficiently large `N`. ∎

**Corollary 3.6 (sharpness and converse; `PROVED` in the `(L10-NF)` class).**
1. **Containment criterion.** For every fixed `h≥h_†`, uniform forward containment of the two-loop-tuned family `{u_j^{(N)}}_{0≤j≤N}` for all `N≥1` holds iff `B_eff≤B_L`; two-sided terminal pinning `|u_N−h|≤C_h` for all `N` holds iff `B_eff=B_L`.
2. **Fixed-coordinate per-step expansion.** If `(NF1)` holds with `ℓ≠0` on `B_r`, then for any fixed `C` the original-coordinate expansion `β^B_{j+1}=A_L+C/u_j+O(u_j^{-2}(1+\log u_j)^M)` fails uniformly on `B_r`: choosing `δ` with `ℓ(δ)≠0` gives residual `(B_eff−C+ℓ(δ))/u+O(u^{-2}\log^M)`, whose ratio to `u^{-2}(1+\log u)^M` diverges. Thus (L10-A) with fixed coefficient requires `ℓ≡0` on the admitted tail ball (or restriction to `δ_j∈ker ℓ`, in particular centered `δ_j=0`); otherwise only the normal-form coordinate `v` of Lemma 3.2 satisfies the fixed-coefficient per-step expansion. In normal-form coordinates, (L10-A) with `B_eff=B_L` holds under `(L10-NF)` by (3.6).
3. **Averaged form.** If one does not assume a contraction `F` but only bounded tail variations, the exact necessary-and-sufficient upper containment coefficient condition along a trajectory is `limsup_N Σ_{j=0}^{N−1}(c₂^{(j)}−B_L)/u_j<∞` (report (0.3), report §0(5)); under `(L10-NF)` this reduces to `B_eff≤B_L` because `c₂^{(j)}=B_eff+ℓ(δ_j)` and the weighted sum of `ℓ(δ_j)` is `O_h(1)` by (3.7).

---

## 4. Exact missing estimate for the actual SU(2) Wilson block map (`OPEN`)

### 4.1 What is known at each sub-step

| Input | Statement in our language | Status in the audited corpus |
|---|---|---|
| `(E1)` one-loop per-step lock | `b_j=A_L` in Prop. 4.15 / `β^B=A_L+O(u^{-1})` per step | Smith Prop. 4.15 says `b_k` does not depend on depth or torus; Thm 4.24 gives cumulative `|B_n−A_L n|≤E`; `b_j≡A_L` is the scale-invariance statement lock C2 of `L10_RECONCILIATION.md`, **not printed line-by-line** (`OPEN` statement lock) |
| `(O4a)` finite-torus holomorphic setup | `F_g` holomorphic on `D_{r_0}`, `|F_g|≤2M_0`, `F_g→ℓ̃`, `e_T` bound `O(N_b³g²)` | `PROVED-CONDITIONAL` on Smith (B1),(B3)(a),(b), Lemma 4.13 (`O4AC_PROOF.md` §2) |
| `(E2)` `(O4b+)` | holomorphic `F_2^{(T)}` on `D_{r_0/2}`, `|F_2|≤K_2N_b³`, and `|e_T(g,A)−e_T(g,0)−g²F_2(A)|≤K_4N_b^6g^4` on real square | `PROVED-CONDITIONAL` on `(A1)-(A3)` (complexified (B3)(b), `M_0` bound, Lemma 4.13) in report §0, §3.2, §4; report summarised in `ANALYTIC_RG_REMAINDER.md` §5.1 and `O4AC_PROOF.md` §0 |
| `(E3a)` `(O4c)` infinite-volume order-`g²` kernel | `Π^{(2)}_{μν}(x)` exists, decays `C_5^{(2)}e^{−δ_1^{(2)}|x|}`, finite second moment, torus comparison, uniform in step/history | `PROVED-CONDITIONAL` on `(LOC2)` (its `(L1)-(L3)`) in `O4AC_PROOF.md` §3.4; deriving `(LOC2)` from `(B1),(B2),(B5)` is `PROOF SKETCH WITH GAPS`; `(O4c)` itself `OPEN` from Smith TeX alone |
| `(E3b)` tail realization/Hilbert-Schmidt history-uniformity | there exist `E,R_*,F,ℓ,r,ρ` with `(NF1)-(NF4)` and `R_k−R_*∈B_r`, `Σ_k` bounds uniform in history/torus | **`OPEN`**: `(LOC2)` does not yet give derivatives/history-uniform bounds on the old action `E_k` inside `W_{A,n}` (`O4AC_PROOF.md` §3.3; `ANALYTIC_RG_REMAINDER.md` §5.3); `(H3)` of `RG_LEMMA_SPEC_CORRECTED.md` is `HYPOTHESIS/OPEN` |
| `(E4)` effective two-loop inequality | `B_eff≤B_L` (containment) or `=B_L` (two-sided); equivalently weighted average `Σ(c₂^{(j)}−B_L)/u_j` bounded above | **`OPEN`** / `CONJECTURE`: `(O4a-c)` do not imply any uniform `c₂` (`O4AC_PROOF.md` §4.2 counterexample); `c₂=c_*logL` is a pure-Wilson/no-feedback expectation (`L10_TWOLOOP.md` §2; `L10_PINNING.md` §4.2); finite jets at `R=0` cannot decide it (`report` §0(6), `SHOOTING_ERROR.md` §0(3)); actual Wilson `c₂^0+Δ_j` uncomputed |
| `(O4b+)`/`(O4c)` exponent bookkeeping | `β^B=b_j+c₂/u_j+O(u_j^{-2}(1+\log u_j)^{32})` | `PROVED-CONDITIONAL` on `(O4a),(O4b+),(O4c)` (and step/history-uniform `c₂` bound) in `O4AC_PROOF.md` §5; the crude exponent `M=32` is harmless for our theorem (any finite `M` works) |

`QUOTE` (`O4AC_PROOF.md` §0(3)): "`(O4a)+(O4b+)+(O4c)` do NOT imply `c₂=c_*log L`, `c₂≤c_*log L`, or history/step-independence - `COUNTEREXAMPLE` in the exact Gaussian class, `OPEN` for actual Smith RG." `QUOTE` (`O4AC_PROOF.md` §0(2)): deriving `(LOC2)` "remains `PROOF SKETCH WITH GAPS`; no counterexample to actual `(O4c)` was found." `QUOTE` (`ANALYTIC_RG_REMAINDER.md` §3.4 / §7.2): the `q=0` non-centered feedback obstruction is exact-model; computing the one-loop linear feedback `ℓ` and deciding `q`/centering for actual SU(2) is open. `QUOTE` (`report` §0(7)): `c₂^0` is expected to equal `B_L` under continuum/scheme matching (`CONJECTURE`/`PROOF SKETCH WITH GAPS`); actual `c₂^{(N)}(j)=c₂^0+Δ_j` and the averaged bound remain `OPEN`.

### 4.2 Derivation of `(O4)`-type estimates is not in Smith

Prop. 4.15's proof (`sec03.tex:1169-1224`) uses:
(i) `|E_T^{(k+1)}(U_A)|≤M_0=c_ΣE_0|T|` holomorphic on a bidisc (`B3(a)`);
(ii) `|e_T(g,A)|≤K_1N_b^3g²` on the real square (Lemma 4.13);
(iii) the two-constants lemma (`sec03.tex:1136-1159`) with `ε=2K_1N_b^3g²`, giving `K_2N_b^3g²\log²(1/g)`, then torus summation `N_b³\log²·\log^{12}·R^6\log^6` = `g²\log^{20}`.
It never produces a candidate `F_2`, and `F_g/g²` has no uniform bidisc bound; Montel on `F_g/g²` fails because `|F_g−ℓ_T|≤4M_0` gives only `O(g^{-2})` for the quotient. `(O4b+)` is exactly the missing order-raising estimate; its proof (report) is conditional on `(A1)-(A3)` and is a finite-torus vertex/Wick estimate, not a two-loop diagram value alone.

### 4.3 The exact missing estimate `(ME)`

Let `L` be fixed odd, `A_L=c_G\log L`, `B_L=c_*\log L`. For the straight-path SU(2) Wilson block map of Smith's Theorem 4.1 (all admitted histories, all torus sides, all steps), define:

> **(ME) Uniform two-loop tail-tube estimate.**
> There exist a real Banach tail space `E`, constants `U_*>0`, `r>0`, `ρ∈[0,1)`, `C_r,C_ψ<∞`, `M_r,M_ψ≥0`, a reference tail `R_*∈E`, a map `F:B_r→B_r` with `F(0)=0`, `Lip(F)≤ρ`, a bounded linear `ℓ∈E^*`, and `B_eff∈R`, such that for every admitted step `j` with `u_j≥U_*` and `δ_j:=R_j−R_*∈B_r`, `(NF1)-(NF4)` hold, and `δ_0∈B_r`. Moreover:
> **(ME-coeff)** `B_eff≤B_L` (upper containment), or `B_eff=B_L` (two-sided literal two-loop flow), or at least the weighted-average bound `limsup_N Σ_{j<N}(c₂^{(j)}−B_L)/u_j<∞`.
>
> Equivalently, in Smith's notation, the conjunction `(E1)+(E2)+(E3a)+(E3b)+(E4)` of the table §4.1, with constants independent of step, depth, history and torus.

Status: **`OPEN` for actual 4D SU(2)**. Every clause except `(E1)` and the conditional implications `(O4b+)`/`(O4c)`/`(LOC2)` is unproved; in particular no computation of the actual `B_eff` (or of the actual `ℓ,F,R_*`) exists in the audited corpus. By Theorem 3.5, `(ME)` with `B_eff≤B_L` is **sufficient** for `(L10-B)` (and with `B_eff=B_L` for the normal-form form of `(L10-A)`); by Corollary 3.6 the coefficient inequality is **necessary** in the `(L10-NF)` class. This is the precise isolated missing estimate.

### 4.4 Why `(O4a-c)` and finite perturbation theory cannot yield `(ME)`

1. **History dependence of `c₂`.** `W_{A,n}` depends on the old effective action `E_k`; `δF₂=E_A[δW_{A,2}+W_{A,1}δW_{A,1}]` generically changes the mixed second derivative (O4AC §4.1, eq. (4.1)). The exact Gaussian toy `W=g r(A)B+g²t(A)B²`, `r=1+θA_0+A_1`, `t=λA_0A_1` gives `∂_0∂_1F₂=θ+λ` while satisfying `(O4a),(O4b+),(O4c)` with uniform constants; changing `λ` shifts `c₂` with the `(O4b)` residual unchanged, and `θ` models history/step dependence. Hence `(O4a-c)` alone cannot imply `(ME-coeff)`.
2. **Finite-jet obstruction.** For every fixed `M`, the maps `u'=u−A−(B_0+ηv)/u`, `v'=λv+μ+θv^{M+1}` have identical `M`-jets at `v=0` but different attracting `v_*(θ)`, hence opposite pinning verdicts (report §0(6), `SHOOTING_ERROR.md` §0(3)). Fixing `B_eff` requires the all-order attracting profile (or a symmetry/centering theorem), not a finite Taylor calculation at the purely Wilson point.
3. **Non-centered feedback / exact RG.** For the actual fluctuation determinant the one-loop trace `(2u)^{-1}Tr(K^{-1}R_2)` generically gives `ℓ≠0`; it vanishes only in centered/symmetric cases or after cancellation/renormalization (`ANALYTIC_RG_REMAINDER.md` §2.2). Deciding `ℓ≡0`, `q≥1`, or `B_eff` for the straight-path block map is the open one-loop computation `L-H2.1`; deciding the attracting tail `R_*` and `F` is the harder all-order problem `(E3b)`.

### 4.5 What would prove `(ME)` (bounded targets, in order)

1. Prove `(O4b+)` without `(A1)-(A3)` (or verify `(A1)-(A3)` for the actual complexified block measure) - report route; finite-torus order-`g⁴` Taylor/Wick with uniform `N_b` constants and cutoff/large-field tails. This is the concrete analytic core missing from Smith.
2. Prove `(LOC2)` `(L1)-(L3)` from `(B1),(B2),(B5)` for base covariance and vertex coefficients, including derivatives and history-uniform bounds on the old action inside `W_{A,n}`; this yields `(O4c)` and an explicit bounded `c₂` as a functional of the history via the 23-pairing Wick formula (O4AC §3.4; report §1).
3. Identify a tail coordinate `(E,R_*,F,ℓ,r,ρ)` with `(NF2)-(NF4)`: prove the linearized irrelevant contraction and the `O(1/u)` generation for the actual step map modulo `R_*`, plus a uniform tube closure. This is `(H1)-(H3)` of `RG_LEMMA_SPEC_CORRECTED.md` restricted to the tail dynamics; only the asymptotic normal-form/attracting-profile part is needed for `(ME)`.
4. Compute or bound `B_eff` (or the weighted average): a one-loop/attractive-profile computation for the actual block kernel. At minimum prove `B_eff≤B_L` (upper containment). The pure-Wilson/no-feedback value is the standard `B_L` (`CONJECTURE`), but actual `Δ_j` feedback is uncomputed; a one-loop trace computation and a symmetry/cancellation theorem are the two realistic routes.

None of these four steps is supplied by `(B1)-(B3)` + Smith §4.5; none is a consequence of the other three (report §4.2, report §0(7)).

---

## 5. Relation to Smith exact shooting, containment, and UV transfer

- **Exact shooting is a different theorem.** Smith Thm 4.8(i)-(iv) (conditional on (B1)-(B3) and §4.5, `PROVED` conditional in report) chooses `β_N(h)` by IVT with terminal `u_N=h`, uses only the one-loop cumulative bound and coarse increment bound, and has no derivative of the flow (`L10_RECONCILIATION.md` §0(3), (P5); `L10_STATUS.md` §2). It does not supply forward prescribed-coupling `(L10-B)`, does not verify `B_eff≤B_L`, and does not prove `(L10-A)`.
- **Theorem 3.5 gives a forward version conditional on `(ME)`.** If `(ME)` holds with `B_eff=B_L`, then (3.6) and (3.19) upgrade the per-step statement to the full literal target and, together with Smith's cumulative one-loop statement (or directly (NF1) with `B_eff=B_L`), imply the band and all of Smith's containment bookkeeping by elementary sums. With only `B_eff≤B_L`, it gives forward containment `(L10-B)` but not the exact two-sided terminal window.
- **No new UV-transfer input.** `(B4)` reading, `β_B>0`, and the UV transfer to the large-field theorems (`GAP_SPEC.md`; `L10_RECONCILIATION.md` C3-C4) are untouched. Literal L10 is inside the small-field/bare-flow bookkeeping; the far side (`E`, `(I1)`, `(I2)`, §§5-11) remains `OPEN`.

---

## 6. Checks and reproducibility

Run (pure Python 3 stdlib, from this directory):
```
python3 l10_literal_checks.py
```
Output saved in `l10_literal_checks_output.txt`: **43 PASS, 0 FAIL**, in 7 sections:
1. **Smith TeX locators:** verbatim fragments at `sec03.tex:112-119`, `719-736` (Prop. 4.9), `1161-1168` (Prop. 4.15), `2465-2469` (Thm 4.24), `607-611` (`γ` choice), `640-656` (band).
2. **Constants:** `c_G=0.371511006688…`, `c_*=0.058173899443…`, `c_G²γ₂=c_*` (`γ₂=51/121`), exact rational `(11/3)^2(51/121)=17/3`, `A_L,B_L` for `L=3,13`, `B_L/A_L=c_Gγ₂` independent of `L`, `B_L/A_L²=γ₂/\log L`.
3. **Fatou algebra:** exact rational truncated-series verification of (3.9): `Φ_B(u)−Φ_B(u')=1−(B²/A²+B/2)x²+O(x³)` for three rational `(A,B)`; perturbation `e=c/u²` shifts the `x²` coefficient by `−c/A` exactly; numerical `u²`-scaled error matches `B²/A²+B/2` at `u=50,200,1000` (`NUMERICAL`).
4. **Normal-form cohomology/telescoping:** exact linear `a(Fδ)−a(δ)=ℓ(δ)`; exact finite-sum nonlinear identity `a_N(Fδ)−a_N(δ)=δ−F^{N+1}δ` (`N=8`); float contraction `|F^{120}(0.1)|<1e−37`; exact rational telescoping identity (3.7) along a toy original-coordinate orbit (`N=6`, Fraction exact).
5. **Forward orbits (`NUMERICAL`):** two-loop inversion vs explicit formula at `N=10,100,1000,10000`; exact two-loop map with `B_eff=B_L` terminal within `6×10^{-4}` of `h=100` at `N=20000`; `B_eff<B_L` terminal stays above `h−1`; `B_eff>B_L` drops by `≈0.541` matching `−(B_eff−B_L)/A_L\log(v_0/h)`; bounded Fatou drift (`8.3×10^{-4}`) with a summable per-step remainder `ε(1+\log v)²/v²`.
6. **Counterexample/identity:** exact rational mixed derivative `θ+λ` of the `O4AC` Gaussian `F₂`; exact rational winding identity `u_0−u_N−A N=Σ c_j/u_j`.
7. **Barrier constants (`NUMERICAL`):** at `h=10000`, `S(h)=0.11726`, `Δ=2S=0.23452<1/2`, and `h≥8A_LΔ` (margin `7.66×10^{-1}\ll10^4`).

**Limits of this note.** No proof of `(NF1)-(NF4)` or `(ME)` for the actual SU(2) Wilson block map; no computation of `B_eff`, `ℓ`, `R_*`, or `F`; no proof of `(O4c)/(LOC2)`, `c₂=c_*\log L`, or the report `(A1)-(A3)` inputs; no claim of literal L10 unconditional, Smith `E`, `(I1)`, `(I2)`, UV-transfer, or mass gap. The finite-dimensional models and float orbit checks are labeled `PROVED` algebra toy / `NUMERICAL`, never gauge-theory evidence. All Smith/Balaban statements are quoted from the audited TeX; no Balaban print copy or Lean build was used. `RED FLAG` against converting Theorem 3.5's conditional statement into a claim that L10 is closed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
