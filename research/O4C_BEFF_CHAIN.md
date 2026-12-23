# Existence-side renormalization chain C16: O4c/LOC2, 23-pairing bounds, c2∞=B_L, history independence, and B_eff

**Scope.** Consolidated campaign report (C16: proof teams, exact-computation, adversarial audits, bridges). Labels: `PROVED` = elementary algebra/combinatorics/Gaussian Wick identities proved here; `PROVED-CONDITIONAL` = proved from explicitly named Smith/Balaban inputs and readings; `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (stated model class), `OPEN`. **No actual 4D SU(2) Wilson closure, mass-gap theorem, or Clay claim.** Actual-Wilson targets remain `OPEN`.

---

## 0. Bottom line / verdict card

1. **No closure; no refutation.** The existence-side chain is assembled line-by-line and all named residuals are isolated. Conditional theorem:
   - `(RG2 analyticity) + (B5') + (W),(H),(A),(TL)` ⇒ `(LOC2*)` ⇒ `(O4c)` with exponential kernel decay, finite second moment and exponential torus comparison;
   - uniform `(O4c)` + row-sum bounds + Taylor expansion ⇒ `c₂^{(k)} = Σ_x x_μx_ν Π^{(2)}_{μν}(x)` finite and uniform;
   - add `(SI+)` (step-homogeneity of the order-g² functional) ⇒ a single step/history/torus-independent `c₂^∞`;
   - add tail contraction (or the weaker **total contraction divergence** criterion proved here) ⇒ `B_eff = c₂^∞` independent of history;
   - exact shooting gives `e_N − c_Gγ₂ log N = [(B_eff−B_L)/A_L] log N + O_h(1)`.
   Hence, conditionally, `c₂^∞ = B_L ⇔ B_eff = B_L ⇔ two-sided pinning`; `B_eff < B_L` gives upper containment and `B_eff > B_L` gives tube exit. The **single uncomputed dynamical constant `B_eff`** (and the structural inputs listed below) remain `OPEN` for actual Wilson.

2. **New exact adjudication - pointwise `N_b` trichotomy and O4AB constant.** In Smith's actual domain `{|B(b)|<ε₁ for all free bonds b}` (per-bond Lie-algebra ball, `Ξ=max_b|B(b)|`, `N_b` free bonds), the sharp homogeneous bounds are
   `|W^cal_{A,n}(B)| ≤ a' N_b ε₁^{−n} Ξⁿ`, `|V_{A,n+2}(B)| ≤ ½a N_b ε₁^{−n} Ξ^{n+2}`,
   attained by aligned linear and rank-one-monomial extremals. Thus `|W_{A,n}| ≤ (a'+½a) N_b max_n ε₁^{−n}(Ξⁿ+Ξ^{n+2})`: O4AB's final pointwise `N_b` bound is **true** with its `C₀=2max(c_n^V+c_n^W)` (exactly a factor 2 slack), although its parenthetical `‖B‖≤√(d_G N_b)Ξ` derivation is invalid (the true bound is `‖B‖≤√N_b Ξ`; direct homogeneous Cauchy scaling is the correct proof). The `N_b^{3/2}` linear extremal applies only to a different Euclidean-ball class and violates the polydisc bound; the non-holomorphic `‖B‖` "counterexample" is inadmissible. Under `(LOC2*)` row sums the sharp exponent is linear: `|z₂|≤15A₀⁵ d_G N_b`, `|F₂|≤30A₀⁵ d_G N_b`, improving O4b+ to `N_b³g⁴` and the O4c log power `32→20`.

3. **Exact combinatorics/constants re-verified.** `23` pairings (`1+3+1+3+15`), all connected (`vvCCC`: 9 one-cross + 6 three-cross), `463` ordered product-rule monomials (`4+27+9+48+375`), Wick-weighted `271`, at most 6 internal legs hence `p₀=24` (the old `(1+|x|)^6` claim is false in 4D boxes). `c_G=11/(3π²)`, `c_*=17/(3π⁴)=c_G²γ₂`, `γ₂=51/121`, `A_L(3)∈[0.408146557323,0.409]`, `B_L(13)∈[0.149213105997,0.149213105998]`, `B_L/A_L=17/(11π²)`.

4. **New sharp history criterion.** For two tails differing by `Δ_{j+1}=(1−c_j)Δ_j`, `c_j∈[0,1]`, the weighted log-slope difference is `O(‖Δ₀‖ Σ_{j<N}P_j/u_j)` with `P_j=∏_{l<j}(1−c_l)`. Since `(1/log N)Σ P_j/u_j→0 ⇔ P_j→0 ⇔ Σ c_j=∞` (for bounded `c_j`), total contraction divergence is the exact criterion: sufficient for history-independent slope, and necessary when `Σc_j<∞` and the observable does not annihilate the limit. For `c_j=γ/u_j^q`, the split is exact at `q=1` (`ΣP_j/u_j→1/γ`, only an `O_h(1)` shooting-constant shift); `q<1` contracts faster; `q>1` leaves a slope shift. Semisimple neutral eigenvalues `|λ|=1, λ≠1` are harmless for the log slope but enter quadratically via `Q`; eigenvalue `1` or a visible Jordan block is fatal; `|λ|>1` is exponential.

5. **Exact scheme covariance.** For `T(u)=u−A−B/u−C/u²−…` and `v=φ(u)=u+c₀+c₁/u+…`, `B'=B`, `C'=C+Bc₀−Ac₁` (checked exactly over rationals). Hence `B_eff−B_L` is scheme-invariant.

6. **Residuals for actual Wilson:** (i) line-by-line discharge of printed readings `(W),(H),(A),(TL),(B5')` or acceptance of `(LOC2*)`; (ii) uniform-in-background `(O4c)` over the tail ball; (iii) `(SI+)` step-homogeneity `c_{2,k}≡c₂`; (iv) actual tail contraction/total contraction and exclusion of visible neutral `+1`/Jordan modes; (v) evaluation/proof of `B_eff=B_L` (or `≤B_L`), an independent dynamical constant not fixed by the abstract axioms (exact free-`B_eff` models and `C^∞`-flat counterexamples).

---

## 1. Complex-B holomorphy from primary sources

`QUOTE` Balaban RG2 (CMP 116, 1988) Lemma 1 (`rg2.txt:190`, eq. (1.34)): `V'_k(Y,U,J,B)` is "defined and analytic on the space `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀) × {B:|B|<ε₁g_k^{-1} on Y}`"; Lemma 2 (`rg2.txt:226`): `V_k(Y,U,J,B)` "defined and analytic on the space (1.34)" with decomposition (1.42) and `G^c`-valued gauge invariance (`:232`). Smith `sec03.tex:168-186` (B3(b)): `𝒱_U,𝒲_U` are holomorphic and independent of `g` on `{|z(b)|<ε₁}` with `|𝒱_U|≤½a‖z‖²`, `|𝒲_U|≤a'N_b`; Smith `sec03.tex:1090-1094` already uses homogeneous Cauchy estimates on that polydisc. Thus joint holomorphy in complex `B` (and `(U,J)`) is printed at the RG2 lemma level. Caveat: workspace text is OCR; no page-image audit. The cited secondary `BP_RG2_COMPLEX_B.md` is absent and supplied only `C₁→2C₁`, absorbable into `a'`; a `RED FLAG` textual defect, not a mathematical gap. If a strict print-only audit refuses the complex-`B` marker, the exact single residual hypothesis is `(A1-C)` of O4AB §2.3 (joint holomorphy of `C_A,𝒱_U,𝒲_U` on `D_{r₀/2}` with the stated bounds). Joint real-analyticity on an open set complexifies to a smaller product polydisc, so even a real-analytic reading would discharge analyticity at the cost of shrunk `ε₁` and enlarged constants. **Status: `PROVED-CONDITIONAL` on printed RG2 reading; strict print-only `OPEN` at `(A1-C)`; no counterexample.**

---

## 2. Exact 23-pairing / N_b bounds and conflict adjudication

With `W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` (ordered symmetric sums), `z₂=E_A[W_{A,2}+½W_{A,1}²]`.
- **Pairings `PROVED`:** `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15` (total 23); all factor hypergraphs connected; `vvCCC` has 9 one-cross and 6 three-cross matchings; `avCC` all 3 one-cross. `D₀D_x` gives `463` ordered differentiated monomials (not 575/437/63); Wick-weighted `4+27+½·9+48+½·375=271`. Max 5 base factors, 6 fluctuation legs, so crude internal-sum power `p₀=24`; the claimed `(1+|x|)^6` attachment bound fails on 4D boxes (box-chain count `C(D+6,6)^4 ≫ (1+D)^6`), and is repaired by `(1+|x|)^{24}`/range bounds without changing decay.
- **Cauchy-min `PROVED`:** For holomorphic `f` on a `2r`-bidisc with `|∂_{b_j}f|≤M e^{−δa_j}` (`a_j=T({b_j}∪F)`), at the center `|∂₁∂₂f|≤(M/(2r))e^{−δmax(a₁,a₂)}≤(M/(2r))e^{−(δ/2)T({b₁,b₂}∪F)}`, sharp via `f=cζ₁ζ₂`. `a prior report`'s `M/r` is valid with factor-2 slack; the exponent loss `δ→δ/2` is sharp when `a₁=a₂=U/2`. Requires `F≠∅` (all base factors have `|F|∈{1,2,3,4}`); `F=∅` fails union.
- **Pointwise `N_b` theorem (`PROVED`).** Let `B(b)∈g^ℂ` per free bond, `Ξ=max_b|B(b)|`, Hilbert norm `‖B‖²=Σ_b|B(b)|²`. On Smith's polydisc `{|z(b)|<ε₁}`:
  - `|V_{A,n+2}(B)|≤½a N_b ε₁^{−n}Ξ^{n+2}` (using `‖z‖²≤N_bε₁²` on the polydisc and homogeneity), sharp by rank-one monomials aligned on all bonds;
  - `|W^cal_{A,n}(B)|≤a'N_b ε₁^{−n}Ξⁿ`, sharp by aligned linear functionals.
  Hence `|W_{A,n}|≤(a'+½a)N_b max_{1≤n≤4}ε₁^{−n}(Ξⁿ+Ξ^{n+2})`. O4AB's `C₀=2max_n(c_n^V+c_n^W)=2(a'+½a)max_nε₁^{−n}` is valid with factor 2 slack. Its printed parenthetical `‖B‖≤√(d_GN_b)Ξ` is false/loose for `‖B‖²=Σ|B(b)|²` (true bound `√N_bΞ`), and the `(2.1)` bound can only yield `N_b^{1+n/2}`, so the displayed final result needs the direct homogeneous Cauchy argument, not that derivation.
  - **Adjudication of prior reports.** A prior report is correct in substance under Smith's domain; its formula `sup=N_bε₁^{−n}((a/2)Ξ^{n+2}+a'Ξⁿ)` is exact, while O4AB's `C₀` has factor 2 slack (not a failure). A prior report §4.2 item 1 and a prior report E2 are **not** counterexamples to O4AB under Smith's polydisc: the linear `N_b^{3/2}` extremal `W=cΣz`, `c=a'N_b/(ε₁√D)` violates the polydisc bound by `√D`, and the `‖B‖` example is non-holomorphic. Their valid content is the sharpness in the weaker Euclidean-ball class `‖z‖₂≤ε₁`, where `N_b^{3/2}` is indeed sharp (`a prior report` D4) and should be labelled with that hypothesis, not as an O4AB refutation.
- **Row-sum theorem (`PROVED` algebra under `(LOC2*)` row sums).** If `sup_iΣ_j|C_{ij}|≤A₀` and all coefficient tensors have operator row sums `≤A₀`, absolute Wick summation gives
  `|z₂(A)|≤15A₀⁵ d_G N_b`, `|F₂(A)|≤30A₀⁵ d_G N_b`.
  Constants per channel: `qC≤DA₀²`, `rCC≤3DA₀³`, `aaC≤½DA₀³`, `avCC≤3DA₀⁴`, `vvCCC≤(15/2)DA₀⁵`, `D=d_GN_b`; sum `1+3+½+3+15/2=15`. Sharp linear `D` is attained in the abstract `(LOC2*)` class (`C=δ`, `q_ii=A₀A_{b(i)}` gives `F₂=D/2` at all `A=1/2`, kernel zero). This supersedes crude `N_b³`/`N_b²L_N³` for downstream constants; consequently `|Z_T−1|`, `|e_T|=O(N_bg²)`, O4b+ residual `K₄'N_b³g⁴`, and the O4c log exponent drops `32→20` (using `N_b³≤Cℓ³log¹²(1/g)` and `Σ_{|x|≤R}|x|²=O(log⁶)`). Qualitative `O(u^{-2}(1+log u)^M)` is unchanged.

---

## 3. LOC2* ⇒ O4c chain and exact constants

From `(L1*)-(L3*)` (holomorphy/margin/row sums; tree localization `|D_B t_F|≤A₀e^{−δ₀T(B∪F)}`; torus locality `|D^p_B t^{T}−D^p_B t^∞|≤A₀e^{−κ₀ℓ}`), the 23 connected Wick pairings give at most `463` differentiated monomials. Each factor graph is connected through shared fluctuation legs, so products of tree bounds yield `A₀^m e^{−δ₀T({0,x}∪F)}`; summing at most 6 legs in `Z⁴` using range bounds gives `|Π^{(2)}_{μν}(x)|≤C₅^{(2)}e^{−δ₁^{(2)}|x|}` and `M₂^{(2)}<∞`. On `T_ℓ`, split internal legs into the `ℓ/4` ball (use `(L3*)`; at most `ℓ^{24}` choices, absorbed by `κ₀/2`) and outside (torus distance `≥ℓ/4`, use `(L2*)`; geometric tail), giving `|Π^{(Tℓ),2}−Π^{(2)}|≤C_V^{(2)}e^{−κ_V^{(2)}ℓ}` with `κ_V^{(2)}=½min(κ₀,δ₀/8)` (constants can be sharpened with Smith's `ℓ/8` split). Hence `c₂^{(k)}=Σ_{x,μ≠ν}x_μx_νΠ^{(2)}_{μν}(x)` converges absolutely and is uniform in step/history/torus when `(L1*)-(L3*)` constants are.

**Origin of `(LOC2*)` (`PROVED-CONDITIONAL`):** `(B1),(B2),(B3)(a,b,d),(B5')` + named local readings `(W)` covariance walk expansion on complex `D_{r₀/2}`, `(H)` first lift variation `|∂_{A(b)}U_A(y)|≤C_He^{−δ_Hd(b,y)}`, `(A)` localized `W_{A,n}` activities uniform in old births via `(B5')`/Lemma 5.19, `(TL)` torus locality. Then `(a prior report)` Cauchy-min plus geometric summation gives `(L1*)-(L3*)`; radius must be `D_{r₀/4}` (take `r=r₀/8` or shrink `r₀`), row-sum split needs `δ<1/4` so `(½−2δ)κ>0`, and `(LOC5c)` is stated on `cℓ`-small domains with `c<1/3`. No counterexample to `(LOC2*)`/`(O4c)` exists; abstract `(L1*)` alone is insufficient (slow-coordinate `χ_p=∏(1+|p_ν|)^{−2}`, `‖χ‖₁=(π²/3−1)^4≈27.4943`, gives non-exponential mixed kernel while all row sums hold). **Strict print-only derivation remains `OPEN` at the named readings; no claim of unconditional `(O4c)`.**

---

## 4. Master existence-side theorem (conditional chain)

Assume, for fixed odd `L≥13`, SU(2), and all steps/histories/admissible tori:
- **(H1)** Smith structural `(B1)-(B3)(d)`, `(B5')` (added-family Lemma 5.19 / Lemma 4.5), printed RG2 analyticity/complex-`B` reading `(A1-C)`, and the named readings `(W),(H),(A),(TL)`.
- **(H2)** `(LOC2*)` with constants `A₀,Γ₀,δ₀,κ₀` uniform in step/history/torus/`g` and uniform-in-background row sums; hence `(O4c)` and row-sum bounds of §2.
- **(H3)** Uniform `(O4c)` over the entire tail ball `R_*^G+B_r` and `‖W^{old}(R)‖≤C‖R‖_E` on the ball (for `ℓ₀,Q₀` bounded).
- **(H4)** `(F1-lin)` linearized tail contraction `‖L^m‖≤C_{ir}L^{−αm}`, `(CH2)` and **`(SI+)`**: `G_k≡G`, `b_k≡b`, `L_k≡L`, `c_{2,k}≡c₂` (step-homogeneous order-g² functional; Smith Thm 4.24 then gives `b=A_L`).
- **(H5)** Tail dynamics in the contracted chart `δ_k=R_k−R_*^G∈B_r`: either `Lip(F)≤ρ<1` with generation `‖Ψ_k‖≤C_ψ/u_k`, or the weaker total-contraction divergence `Σ_j c_j=∞` of §5 for history comparison.
- **(H6)** Initial domain `δ₀∈B_r` (`R_*^G=(I−L)^{-1}G`), `u_k≥U_*`.

**Conclusion (`PROVED-CONDITIONAL`).**
1. `c₂^{(k)}=c₂^∞=Σ_{x,μ≠ν}x_μx_νΠ^{(2)}_{μν}(x)` is absolutely convergent, finite, uniformly bounded (`|c₂^∞|≤C₅^{(2)}Σ|x|²e^{−δ₁^{(2)}|x|}`), and by `(SI+)` independent of `k`, admitted history and torus.
2. `c₂^{(N)}(j)=c₂^{loc}(V_j)=c₂^0+L(V_j)+Q(V_j)` with `V_j→V_∞=(I−M₀)^{-1}R_G`; `B_eff=c₂^{loc}(R_*^G)` is a single constant independent of step/depth/history/torus, scheme-covariant (`B_eff−B_L` invariant), and equals the log coefficient of the exact shooting expansion:
   `β^B_{k+1}=A_L+[B_eff+ℓ(δ_k)+Q(δ_k,δ_k)]/u_k+r_k`, `|r_k|≤C_ru_k^{−2}(1+log u_k)^{20}` (using §2 row-sum exponent; any finite `M≥20` suffices);
   `e_N:=β_N(h)−h−A_LN=(B_eff/A_L)log N+O_h(1)`,
   `e_N−c_Gγ₂log N=((B_eff−B_L)/A_L)log N+O_h(1)`.
3. CFN normal form: `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]`, `v_k=u_k+a(δ_k)/u_k`, `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, `|e_k|≤C v_k^{−2}(1+log v_k)^M`, with explicit constants; hence `B_eff≤B_L` ⇒ forward containment/tube, `B_eff=B_L` ⇒ two-sided `|u_N−h|≤C_h†`, `B_eff>B_L` ⇒ exit for all large `N`.
4. Exact residuals: `(H1)` named readings/print audit; `(H2)` uniform `(O4c)`; `(H4)` `(SI+)` (in particular `c_{2,k}≡c₂`); `(H5)` actual Wilson tail contraction/total contraction and absence of visible neutral `+1`/Jordan direction; and **`B_eff=B_L` (or `≤B_L`) itself**. None is fixed by the abstract chain: exact free-`B_eff` models (`R_{j+1}=MR_j+G`, `M=0`, `G=1`, `c₂(B)=B_L+δ` gives slope `δ/A_L`), `C^∞`-flat all-orders counterexamples, and exact semigroup flow with free `b` realize arbitrary sign/value while preserving the structural axioms. **Actual 4D Wilson: `OPEN`.**

---

## 5. History independence, neutral modes, and sharp total contraction

**Theorem (`PROVED`, exact-shooting weighted calculus).** Let `Δ_j=c₂(R_j)−c₂(R'_j)` with `|Δ_j|≤L_c‖R_j−R'_j‖`, `‖R_{j+1}−R'_{j+1}‖≤(1−c_j)‖R_j−R'_j‖+ε_j`, `c_j∈[0,1]`. Then for `P_j=∏_{l<j}(1−c_l)`,
`|Σ_{j<N}Δ_j/u_j|≤L_c‖Δ₀‖Σ_{j<N}P_j/u_j + Σ_{j<N}(L_cΣ_{l<j}P_lε_l)/u_j`.
Proof: iterate the one-step inequality and exchange the finite double sum; `|u_j−(h+A_L(N−j))|=O_h(log N)` changes the weighted sum by `O_h(1)` (absolute summability).
- **Sufficiency:** if `Σ c_j=∞` then `P_j→0`. Split at `J`: for `j<J`, `P_j≤1` and `Σ_{j<J}1/u_j=O(J/N)=o(log N)`; for `j≥J`, `P_j≤ε`, giving `Σ_{j≥J}P_j/u_j≤εΣ_{j<N}1/u_j=(ε/A_L)log N+O_h(1)`. Hence `(1/log N)ΣP_j/u_j→0` and the log slopes coincide for every `ε>0`. This proves history independence without any rate assumption.
- **Necessity:** if `Σc_j<∞`, then `P_j→P_∞>0`; if the limit observable `ℓ` has `ℓ(P_∞Δ₀)≠0`, then `ΣP_j/u_j∼P_∞S_N` and the slopes differ by `L_cP_∞/A_L`. Thus `Σc_j=∞ ⇔ P_j→0` is sharp in the scalar/observable class.
- **Sharp rate threshold:** for `c_j=γ/u_j^q` (`γ>0`, exact `u_j=h+A_L(N−j)`), `q=1` gives `P_{N-m}≈(m/N)^{γ/A_L}` and `Σ_{j<N}P_j/u_j→1/γ` (an `O_h(1)` constant, no log shift; checked numerically `1.585→1.795` at `N=2000,8000`, predicted limit 2 for `γ=1/2`); `q<1` gives `o(1)` weighted difference; `q>1` has `Σc_j<∞` and a genuine history-dependent slope. The exact threshold is `Σc_j` divergence, not local strict contraction (`c_j>0` with summable `c_j` is insufficient).
- **Neutral modes (finite-dimensional `PROVED`):** decompose spectrum of `M`: `|λ|<1` contract and give `O(1/N)` transient; semisimple `|λ|=1,λ≠1` give bounded oscillatory remainder for the harmonic weighted sum (phase forgotten in log slope; amplitude may enter via quadratic `Q`); `λ=1` visible gives linear growth and super-log `N log N` or constant slope shift from initial data; Jordan block on the unit circle grows `N^{r−1}`; `|λ|>1` gives exponential. `Q` is quadratically visible on neutral cycles (`M=−1`, `R_G=1`, `Q=V²`: orbit avg `1/2`; 90° rotation: cycle avg `1` vs `c₂^{loc}(V_p)=1/2`; history-dependent `1/2+‖V₀−V_p‖²`). Period-2 neutral cycle `c_j=1+(−1)^j` has no pointwise limit but log slope `1/A_L` (mean 1); alternating weighted sum bounded by `1/(h+A)`.
- **Infinite-dimensional caveat:** the actual Balaban/Smith tail space is infinite-dimensional; extending the spectral/total-contraction statement requires uniform Riesz projections / direct orbit estimates. `OPEN` for actual Wilson.

---

## 6. Scheme covariance, constants, and exact model checks

- **Laurent scheme covariance (`PROVED`, exact `Fraction`):** `T(u)=u−A−B/u−C/u²−D/u³−E/u⁴`, `φ(u)=u+c₀+c₁/u+c₂/u²+c₃/u³` ⇒ `B'=B`, `C'=C+Bc₀−Ac₁`; verified on test tuple `(A,B,C,D,E;c₀,c₁,c₂,c₃)=(7,11,19,13,17;2,−3,5,−7)` giving `(B',C')=(11,62)=(B,C+Bc₀−Ac₁)`. Log scheme `u→u+a log u` shifts `B→B+aA`, `B_L→B_L+aA_L`, preserving `B_eff−B_L`.
- **Constants:** `c_G=11/(3π²)=0.3715110066885718…`, `c_*=17/(3π⁴)=0.0581738994432112…`, `γ₂=c_*/c_G²=51/121`, `A_L(3)=0.4081465573235253…`, `B_L(3)=0.0639105608080548…`, `A_L(13)=0.9529069178957410…`, `B_L(13)=0.1492131059978967…`, `B_L/A_L=17/(11π²)`. Torus split: `max_ℓ ℓ^{24}e^{−ℓ}` at `ℓ=24`, `max ℓ^{24}e^{−ℓ/2}` at `48`; attachment sum `Σ_{Z⁴}e^{−|z|}=((1+q)/(1−q))⁴`, at `δ=1` equals `21.927626627…`, at `q=1/2` equals 81.
- **Model-class counterexamples (not 4D Wilson):** (a) `C^∞` flat maps `f_θ(v)=v/2+1+θe^{−1/v}`, `f_θ(0)=1`, identical Taylor series at 0 to all orders, fixed points straddle `B_L(13)` for `θ=±1/20` (certified rational tube); real-analytic identity theorem prevents this in the analytic class, so real-analyticity/continuation is load-bearing. (b) Quadratic neutral visibility above. (c) Stationary Wilson tail kernel: `S_W^3,S_W^4` have `L=Q=0` in the `m²=1` one-plaquette model, so nonzero old tail does not imply nonzero feedback; `L(S_W)=−167/384`, `Q(S_W)=1/8`, `L(S_W²)=5/8`, `Q(S_W²)=0` are finite local values only. (d) Saturated transient at `B_eff=B_L`: `R_{k+1}=½R_k+1`, `c_{2,k}=B_L−2^{1−k}` has `B_eff=B_L` but no fixed-`B` literal pointwise `(E1)` in raw `u`; centered coordinate restores it.

---

## 7. Claim / erratum ledger (campaign adjudications)

| Item | Status | Ruling |
|---|---|---|
| Printed RG2 complex-`B` holomorphy | `PROVED-CONDITIONAL` on OCR reading; strict print-only `OPEN` at `(A1-C)` | Printed Lemmas 1-2; dangling `BP_RG2_COMPLEX_B.md` is citation-only `RED FLAG`, constant absorbable into `a'`. |
| 23 pairings / 463 monomials / 271 weighted / 6 legs / `p₀=24` | `PROVED` | a prior report `63`, a prior report `437` are undercounts; `(1+|x|)^6` attachment claim false; use `24`. |
| O4AB pointwise `N_b` bound | **True** (with `C₀` factor-2 slack) in Smith polydisc; proof parenthetical invalid | a prior report correct in substance; a prior report §4.2(1) and a prior report E2 counterexamples use Euclidean ball / nonholomorphic `‖B‖`, not Smith's polydisc; `N_b^{3/2}` valid only for Euclidean-ball class. |
| Row-sum expectation `|z₂|≤15A₀⁵D` | `PROVED` algebra under `(LOC2*)` row sums | Sharp linear `D=d_GN_b`; improves O4b+ to `N_b³g⁴` and log power `32→20`; constants not optimized. |
| `N_b³` / `N_b²L_N³` expectations | Valid but suboptimal once row sums used | Keep as unconditional polydisc/no-row-sum bounds; do not mix constants. |
| `LOC2*⇒O4c`, Cauchy-min, torus split | `PROVED-CONDITIONAL` | Use `M/(2r)`, `F≠∅`, `D_{r₀/4}`, `δ<1/4`, `c<1/3`; no counterexample. |
| `c₂^∞=B_L`, history independence, `B_eff=B_L` | `OPEN` for actual Wilson | Conditional chain in §4; sharp total-contraction criterion in §5; exact free-`B_eff` and flat models show additional dynamical input needed. |
| Scheme covariance `C'` | `PROVED` erratum | Exact `C'=C+Bc₀−Ac₁`; older `C2_UNIFORM` display with `c₁A+c₀c₁−c₂+2c₀B−c₀²c₁` is wrong; `A'=A,B'=B` correct. |
| Actual 4D SU(2) Wilson / Clay / mass gap | `OPEN` | no breakthrough claim. |

---

## 8. Certified computation and reproducibility

`checks.py` (pure Python 3 stdlib, deterministic, no network) → `checks.log` **SUMMARY PASS=41 FAIL=0 TOTAL=41**. Covers: Machin π / `atanh` exact rational enclosures for `c_G,c_*,A_L,B_L`; pairing enumeration and connectedness; `463`/`271`; 3×3 Steiner-tree union checks; exact rational Wick `z₂` and row-sum coefficient sum `15`; per-bond vs Euclidean-ball `N_b` extremals; torus maxima/attachment sum; harmonic-sum bounds; `q=1` critical total-contraction limit; `q=2` summability; exact Laurent scheme conjugation; exact shooting log-slope and tuned-deviation checks; read-only locator checks of RG2/Smith extracts when present. Run `python3 checks.py`.

---

## 9. Consumer bridges, OPEN items, next-wave targets

- **Bridges:** to C17 (literal L10/Theorem T* uses §4 items 2-3; CFN constants and total contraction replace strict autonomous `Lip<1`); C18 (UV-OS/Balaban print locks: resolve RG2 page-image complex-`B` marker and `(W),(H),(A),(TL)` line audits); C08/C07 (row-sum/normalization constants); C09/C24 (interval certifier can import `checks.py`); C19 (row-sum `z₂` constants feed two-loop OPE log powers).
- **OPEN (exact residuals):** (R1) page-image/lines for RG2 complex-`B` and `(B5')` Lemma 5.19; (R2) line-by-line proof of `(W),(H),(A),(TL)` from printed PBG/RG2; (R3) uniform-in-background `(O4c)`; (R4) actual `(SI+)` `c_{2,k}≡c₂`; (R5) actual tail contraction/total contraction and neutral `+1`/Jordan exclusion; (R6) evaluation/proof of `B_eff=B_L` or `B_eff≤B_L`; (R7) actual 4D Wilson existence/mass gap.
- **Next-wave target:** attack (R6) by exact finite-step lattice computation of `c₂^{loc}` on the pinned pure-Wilson background with a certified covariance jet, or prove `B_eff≤B_L` from reflection/Ward positivity; simultaneously settle (R2) by page-image audit. No survey-only repeats.

**Exact labels:** Algebraic/combinatorial lemmas, Cauchy-min, N_b trichotomy, row-sum `15A₀⁵D` bound, total-contraction criterion, scheme covariance, and model counterexamples: `PROVED`/`COUNTEREXAMPLE` in their stated classes. Master chain and `LOC2*⇒O4c`: `PROVED-CONDITIONAL` on named Smith/Balaban readings and `(SI+)`. Print-only unconditional `(O4c)`/`(LOC2*)`: `OPEN` at named readings; actual Wilson `c₂^∞=B_L`, history independence, `B_eff=B_L`, Smith `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
