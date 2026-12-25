# Two-weight dilation-defect operator: exact optimal modulus, full-class kernel/surjectivity classification, sharp weight ceiling, and target-weighted tower dichotomy

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (operator algebra): two-weight ray classification for `(Tf)_j=q^4 f_j-f_{j+1}:X_{w'}→X_w`, `w_j=q^{4j}a_j`, `w'_j=q^{4j}a'_j`. Exact norm `‖T‖=q^4 sup_j(a'_j+a'_{j+1})/a_j`; kernel nonzero iff `inf_j a'_j>0`; exact optimal solution (Chebyshev/quotient) modulus
     `M(w',w)=q^{-4} sup_{0≤i<j}(Σ_{l=i}^{j-1}a_l)/(a'_i+a'_j)`;
     `T` surjective iff `M<∞` iff `K(w',w)<∞` or `Q(w,w')<∞`; bijective iff `M<∞` and `inf_j a'_j=0`, in which case `M=K(w',w)` and `T^{-1}` has exact norm `M`.
  2. `PROVED` (full doubling-closed side class): exact boundedness norm `sup_S(q^4w'(S)+w'(qS))/w(S)`; phase kernel `ker T={f(q^jθ)=q^{4j}u(θ): sup_θ|u(θ)|/m'(θ)<∞}`, `m'(θ)=inf_{j≥0}a'^θ_j`, nonzero iff `∃θ m'(θ)>0`; surjective iff `sup_θ M(θ)<∞`, with exact optimal section modulus `sup_θM(θ)`; bijective iff additionally `m'(θ)=0` for every orbit.
  3. `COUNTEREXAMPLE` / sharp separations: domain thinning changes the self-map class: `T:X_{S^2}→X_{S^2}` is bijective (`K=1/12`) but `T:X_{S^1}→X_{S^2}` is injective non-surjective (`B=18, K=Q=M=∞`); `T:X_{S^5}→X_{S^5}` is surjective non-injective (`Q=1, M=1/16`) but `T:X_{w'}→X_{S^5}` with `a'_j=(3/2)^j` is neither (`B=40, inf a'=1, Q=K=M=∞`). Strict quotient improvement in the new cross-weight branch: target `a=(1,100,2,1000,2000,4000,…)`, domain `a'=2a` gives `B=16032`, `K=∞`, `Q=101/4`, `M=101/96 < q^{-4}Q=101/64`.
  4. `PROVED` sharp ceiling: on a full bi-infinite orbit `{q^jS_0:j∈Z}` with `K(w)=sup_{j∈Z}q^{-4}Σ_{m≥0}a_{j+m}/a_j<∞` and `R:=q^4K(w)-1>0`, one has `a_j≤max(1,R)a_0` for `j≥0`, `a_j→0` as `j→+∞`, and `a_j≥T_0/R≥a_0/R` for `j≤-1`, `T_0=Σ_{n≥0}a_n`; both constants are sharp (geometric weights attain the stronger lower bound exactly; the upper bound is approached by two-point profiles).
  5. `PROVED` target-weighted envelope / tower dichotomy: for arbitrary positive target weight `w` and defect scale `w_def`, canonical residuals with `|(Tρ^(r))(S)|≤Cε^(r)(S)w_def(S)` satisfy the uniform weighted bound `sup_{r,S}|ρ^(r)(S)|/w(S)≤(C/q^4)E_*` with exact optimal constant `E_*/q^4`, where `E_θ(ε^(r))=sup_j a^{θ,-1}_j Σ_{m≥0}b^θ_{j+m}ε^(r)(q^{j+m}θ)` and `E_*=sup_{r,θ}E_θ`; the bound is sharp and `E_*=∞` yields explicit finite-horizon positive canonical counterexamples with unbounded weighted residual ratio. The standard `S^4` envelope `H(ε)/q^4` and block-tower constant `1/16` are recovered.
- **Scope:** exact weighted `ℓ∞` operator algebra and abstract positive-partition/canonical-residual classes only. **Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap all remain `OPEN`; no actual-Wilson estimate is proved or refuted.**
- **Constants:** `q^4` (`16` for `q=2`, `81` for `q=3`); inverse `1/(q^4-q^p)` (`1/15,1/14,1/12,1/8` at `q=2`); quotient `1/(q^p-q^4)` (`1/16,1/48,1/112` at `q=2`, `p=5,6,7`; `1/162` at `q=3`, `p=5`); cross `B=18,40,16032`; strict cross `Q=101/4`, `M=101/96`, `q^{-4}Q=101/64`, gap `101/192`; ceiling `R=q^4K-1`; envelope constant `1/q^4`, block tower `1/16`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, reads no files; **PASS=135 FAIL=0**).
- **One-line public summary:** the dilation-defect operator is classified between two distinct weighted ray spaces with an exact optimal right-inverse modulus, lifted phasewise to full doubling-closed side classes, sharpened to a two-sided admissible-weight ceiling, and used to prove a target-weight-normalized envelope and tower dichotomy.
- **Opening exploited:** prior-wave single-weight classification and envelope/tower results left the two-weight operator `X_{w'}→X_w`, the optimal solution constant in general surjective branches, and target-weight-normalized envelopes untreated; the only inherited weight ceiling was one-sided at `q=2`.
- **Ledger item moved:** C15-L3 (defect envelope / weighted-ray classification / inverse-weight `K(w)` and tower dichotomy): cross-weight classification and exact modulus `M` `PROVED`; full-class cross-weight kernel/surjectivity `PROVED`; cross-domain separation counterexamples and sharp ceiling `PROVED`; arbitrary-target weighted tower dichotomy `PROVED`.

---

## 1. Setting and notation

Fix `q≥2` (the block factor is `2`, so `q^4=16`). On a one-sided ray `S_j=q^jS_0` (`j≥0`), let
`w_j=q^{4j}a_j>0`, `w'_j=q^{4j}a'_j>0`, and let
`X_w={g:‖g‖_w:=sup_j|g_j|/w_j<∞}`. The dilation-defect operator is
`(Tf)_j=q^4f_j-f_{j+1}`.
Write `f_j=q^{4j}u_j`, `g_j=q^{4j}b_j`; then `f∈X_{w'}⇔sup_j|u_j|/a'_j<∞`, `g∈X_w⇔sup_j|b_j|/a_j<∞`, and `Tf=g` is equivalent to
`u_j-u_{j+1}=b_j/q^4`, i.e. `u_j=c-S_j(b)`, `S_j(b):=q^{-4}Σ_{l<j}b_l`, `c=u_0∈ℝ`. (1.1)

Define, for a pair of target/domain weights,
`K(w',w):=q^{-4}sup_{j≥0} a_j'^{-1}Σ_{m≥0}a_{j+m}`,
`Q(w,w'):=sup_{j≥0} a_j'^{-1}Σ_{l<j}a_l` (with empty sum `0` at `j=0`),
`M(w',w):=q^{-4}sup_{0≤i<j}(Σ_{l=i}^{j-1}a_l)/(a'_i+a'_j)`.
Also write `B(w',w):=q^4 sup_j(a'_j+a'_{j+1})/a_j`.

## 2. Theorem 1 - two-weight ray classification and exact optimal modulus (`PROVED`)

> **Theorem 1.** Let `w_j=q^{4j}a_j`, `w'_j=q^{4j}a'_j` with `a_j,a'_j>0` for all `j≥0`.
> 1. **Boundedness.** `T:X_{w'}→X_w` is bounded iff `B(w',w)<∞`, and then `‖T‖=B(w',w)`.
> 2. **Kernel.** `ker T={c(q^{4j})_{j≥0}:c∈ℝ}` as a subspace of `X_{w'}`; hence `ker T≠{0}` iff `inf_j a'_j>0`.
> 3. **Optimal solution modulus and surjectivity.** Define
>    `σ(T):=sup_{g≠0} inf{‖f‖_{w'}:f∈X_{w'}, Tf=g}/‖g‖_w`.
>    Then `T` is surjective iff `M(w',w)<∞`, and in that case `σ(T)=M(w',w)`. Moreover
>    `M(w',w)<∞ ⇔ K(w',w)<∞ or Q(w,w')<∞`, with explicit bounds `M≤K` when `K<∞` and `M≤q^{-4}Q` when `Q<∞`.
> 4. **Bijectivity.** `T` is bijective iff `M(w',w)<∞` and `inf_j a'_j=0`; in that case `M(w',w)=K(w',w)` and `‖T^{-1}‖=K(w',w)`. Under boundedness, `K(w',w)<∞` automatically forces `inf_j a'_j=0`, so the `K<∞` branch is always bijective.
> 5. **Classification.** Assume `B<∞`. Exactly one of:
>    (i) `K<∞` (hence `inf a'=0`): bijective, `σ(T)=‖T^{-1}‖=K=M`;
>    (ii) `K=∞, Q<∞` (hence `inf a'>0`): surjective non-injective, kernel `span{q^{4j}}`, `σ(T)=M≤q^{-4}Q`;
>    (iii) `K=∞, Q=∞, inf a'=0`: injective non-surjective;
>    (iv) `K=∞, Q=∞, inf a'>0`: neither injective nor surjective.

**Proof.**
1. For `f∈X_{w'}`, `|(Tf)_j|/w_j≤(q^4w'_j+w'_{j+1})/w_j·‖f‖_{w'}=q^4(a'_j+a'_{j+1})/a_j·‖f‖_{w'}`, giving `‖T‖≤B`. Conversely, for any fixed `j`, set `f_j=w'_j`, `f_{j+1}=-w'_{j+1}` and all other coordinates `0`; then `‖f‖_{w'}=1` and `|(Tf)_j|/w_j=q^4w'_j/w_j+w'_{j+1}/w_j=B_j`, so `‖T‖≥B_j` and hence `≥B`.

2. `Tf=0` gives `f_{j+1}=q^4f_j`, so `f_j=q^{4j}f_0`. Its `X_{w'}`-norm is `sup_j q^{4j}|f_0|/(q^{4j}a'_j)=|f_0|sup_j1/a'_j`, finite for some `f_0≠0` iff `inf_j a'_j>0`.

3. For `‖g‖_w≤1`, put `b_j=g_j/q^{4j}`, so `|b_l|≤a_l`, and `S_j=S_j(b)`. A preimage `f` corresponds by (1.1) to `u_j=c-S_j`; its norm is `sup_j|c-S_j|/a'_j`. Thus the infimal preimage norm for `g` is the Chebyshev radius
   `d_b:=inf_{c∈ℝ}sup_{j≥0}|c-S_j|/a'_j`.
   We claim `d_b=sup_{0≤i<j}|S_i-S_j|/(a'_i+a'_j)`. For `t≥0` put `I_j(t)=[S_j-ta'_j,S_j+ta'_j]`. A scalar `c` lies in every `I_j(t)` iff the family has a common point. For a finite subfamily this is equivalent by one-dimensional Helly to pairwise intersection, i.e. `t≥max_{i<j}|S_i-S_j|/(a'_i+a'_j)`. For the infinite family and `t>d_b^*:=sup_{i<j}|S_i-S_j|/(a'_i+a'_j)`, all intervals pairwise meet and `I_0(t)` is compact; the finite intersection property gives `∩_jI_j(t)≠∅`. If `t<d_b^*`, the pair realizing the supremum is disjoint. Hence `d_b=d_b^*` (finite or infinite).
   Taking the supremum over all `b` with `|b_l|≤a_l` commutes with `sup_{i<j}`, and `|S_j-S_i|=q^{-4}|Σ_{l=i}^{j-1}b_l|≤q^{-4}Σ_{l=i}^{j-1}a_l`, attained by setting `b_l=+a_l` for `i≤l<j` and `0` elsewhere. Therefore `sup_{‖g‖_w≤1}d_b=M(w',w)`. If `T` is surjective, the open mapping theorem gives a finite such supremum, so `M<∞`; conversely if `M<∞`, each `g` has a preimage with norm `≤M‖g‖_w`, so `T` is surjective and `σ(T)=M`.

   For the dichotomy, if `K<∞` then for `i<j`, `Σ_{l=i}^{j-1}a_l≤Σ_{l≥i}a_l≤q^4K a'_i`, so `(Σ_{l=i}^{j-1}a_l)/(a'_i+a'_j)≤q^4K` and `M≤K`. If `Q<∞` then the same sum is `≤Σ_{l<j}a_l≤Q a'_j`, so `M≤q^{-4}Q`. Conversely suppose `M<∞`. If `K=∞` and `Σ_l a_l=∞`, the pairs `(0,j)` give `Σ_{l<j}a_l≤q^4M(a'_0+a'_j)`. For large `j`, `Σ_{l<j}a_l→∞`, so eventually `a'_j≥a'_0`; then `Σ_{l<j}a_l/a'_j≤2q^4M`, and the finitely many remaining indices are finite, so `Q<∞`. If `Σa_l<∞` and `K=∞`, then `T_j/a'_j=Σ_{l≥j}a_l/a'_j` is unbounded for some sequence `j_n→∞` (necessarily `j_n→∞` since each fixed term is finite), so `a'_{j_n}→0` (as the tails tend to `0`) and `Q=∞`. Picking `j=j_n` large and `i<j`, `(Σ_{l=i}^{j-1}a_l)/(a'_i+a'_j)→Σ_{l≥i}a_l/a'_i` if `j_n→∞` with `a'_{j_n}→0`, giving `M≥K`; if `K=∞` this contradicts `M<∞`. Thus `Σa_l<∞` forces `K<∞`, and otherwise `Q<∞`; the dichotomy follows.

4. Injectivity is `ker T=0` iff `inf a'=0` by (2). Combining with (3), bijectivity holds iff `M<∞` and `inf a'=0`. If `K<∞`, then `Σa_l<∞` so `a_j→0`; boundedness gives `a'_j+a'_{j+1}≤Bq^{-4}a_j→0`, hence `inf a'=0`. When `inf a'=0`, choose `j_n→∞` with `a'_{j_n}→0`. For each fixed `i`, pairs `(i,j_n)` give `M≥q^{-4}(Σ_{l=i}^{j_n-1}a_l)/(a'_i+a'_{j_n})→q^{-4}Σ_{l≥i}a_l/a'_i=K_i`, hence `M≥K`; combined with `M≤K`, `M=K`. The inverse is unique in the injective case and has norm `K`.

5. The exhaustive partition follows from (2)-(4) and the fact that under `B<∞`, `K<∞` implies `inf a'=0`, while `Q<∞` implies `inf a'>0`: if `Σa_l=∞`, `Σ_{l<j}a_l≤Q a'_j` forces `a'_j→∞`; if `Σa_l<∞`, then `Σ_{l<j}a_l→Σa_l>0`, so `a'_j≥(Σa_l)/Q>0`. ∎

### 2.1 Power weights and self-weight recovery (`PROVED`)

Take `w'_j=w_j=S_j^p` so `a_j=a'_j=q^{(p-4)j}`. Then `B=q^4+q^p=‖T‖`.
- `p<4`: `r=q^{p-4}<1`, `K=q^{-4}/(1-r)=1/(q^4-q^p)`, `M=K`; bijective. At `q=2`: `p=0,1,2,3` give `1/15,1/14,1/12,1/8`; at `q=3`: `1/80,1/78,1/72,1/54`.
- `p=4`: `a≡1`; `K=Q=M=∞`, kernel `span{q^{4j}}`; neither injective nor surjective.
- `p>4`: `r=q^{p-4}>1`, `K=∞`, `Q=1/(r-1)`, and the interval ratio `(r^d-1)/((r-1)(1+r^d))` increases to `1/(r-1)` as `d=j-i→∞`; hence `M=1/(q^p-q^4)`. At `q=2`: `p=5,6,7` give `1/16,1/48,1/112`; at `q=3,p=5`: `1/162`.

This recovers the self-map classification as the diagonal case `w'=w`, and adds the exact optimal modulus `M` in every branch (the inherited result had `M` only in the self-map `K=∞,Q<∞` branch).

### 2.2 Cross-weight examples separating classes (`PROVED`; certified)

1. **Boundedness forces `a'≲a`.** Target `w=S^2` (`a_j=4^{-j}`), domain `w'=S^1` (`a'_j=8^{-j}`): `B=16 sup_j(8^{-j}+8^{-(j+1)})/4^{-j}=18`, so `T` is bounded `X_{S^1}→X_{S^2}`. Kernel is zero (`inf a'=0`). Yet `K_j=q^{-4}(4/3)4^{-j}/8^{-j}=(4/3)2^j/16→∞`, `Q=∞` since `Σ_{l<j}a_l→4/3>0` while `a'_j→0`, and `M≥q^{-4}a_i/(a'_i+a'_{i+1})=(2^i)/18→∞`. Thus `T:X_{S^1}→X_{S^2}` is **injective non-surjective**, while `T:X_{S^2}→X_{S^2}` is bijective (`K=M=1/12`). The classification genuinely depends on the domain weight, not only on the target.

2. **A surjective self-map becomes neither after domain thinning.** Target `w=S^5` (`a_j=2^j`): self-map has `K=∞`, `Q=1`, `M=1/16`, kernel nonzero (surjective non-injective). Thin the domain to `a'_j=(3/2)^j` (`w'_j=24^j`): `B=16 sup_j((3/2)^j+(3/2)^{j+1})/2^j=40`. Kernel remains nonzero (`inf a'=1`), but `Q_j=(2^j-1)/(3/2)^j→∞`, `K=∞`, and `M≥q^{-4}(2^j-1)/(1+(3/2)^j)→∞`. Hence `T:X_{w'}→X_{S^5}` is **neither injective nor surjective**.

3. **Strict optimal quotient modulus in the cross-weight branch.** For `q=2` take target `a=(1,100,2,1000,2000,4000,…)`, i.e. `a_j=1000·2^{j-3}` for `j≥3`, and domain `a'=2a`. Then `B=16032`, `K=∞`, `Q=101/4` (attained at `j=2`: `P_2/a'_2=101/4`), and
   `M=(1/16)·(1/2)·sup_{i<j}(Σ_{l=i}^{j-1}a_l)/(a_i+a_j)=(1/32)·(101/3)=101/96`.
   The maximum `101/3` is at `(i,j)=(0,2)`: `(a_0+a_1)/(a_0+a_2)=101/3`; all other intervals are smaller (finitely checked to `j≤21`; for the geometric tail `j≥3`, intervals have ratio `≤` the tail limit `1<101/3`). Meanwhile `q^{-4}Q=101/64`. Thus
   `M=101/96 < 101/64=q^{-4}Q`, gap `101/192>0`: the inherited `c=0` bound is not sharp in the cross-weight branch either. Scaling back to `a'=a` gives the known self-map values `M=101/48<101/32=q^{-4}Q`.

## 3. Theorem 2 - full doubling-closed side class (`PROVED`)

Let `𝒮⊂(0,∞)` be closed under `S↦qS`, `w,w'>0` on `𝒮`, and decompose each `S=q^jθ` with `θ∈Θ` orbit representatives and `j≥0`. Put `a^θ_j:=w(q^jθ)/q^{4j}`, `a'^θ_j:=w'(q^jθ)/q^{4j}`, and define `K_θ,Q_θ,M_θ` by the ray formulas for `(a^θ,a'^θ)`, and `m'(θ):=inf_{j≥0}a'^θ_j`.

> **Theorem 2.**
> 1. `T:X_{w'}→X_w` is bounded iff `sup_{S∈𝒮}(q^4w'(S)+w'(qS))/w(S)<∞`, with norm equal to that supremum.
> 2. `ker T={f:f(q^jθ)=q^{4j}u(θ), sup_{θ∈Θ}|u(θ)|/m'(θ)<∞}`; hence `ker T≠{0} ⇔ ∃θ∈Θ with m'(θ)>0`.
> 3. `T` is surjective iff `sup_{θ∈Θ}M_θ<∞`; in that case `σ(T)=sup_θ M_θ` is the exact optimal modulus. `T` is bijective iff additionally `m'(θ)=0` for every `θ`; then `‖T^{-1}‖=sup_θK_θ=sup_θM_θ`.

**Proof.**
1. `(Tf)(S)=q^4f(S)-f(qS)`; the weighted `ℓ∞` row norm at `S` is exactly `(q^4w'(S)+w'(qS))/w(S)` (saturated by `f(S)=w'(S)`, `f(qS)=-w'(qS)`), and the sup over `S` is the operator norm.
2. `Tf=0` on each orbit gives `f(q^jθ)=q^{4j}u(θ)`; domain membership is `sup_{θ,j}q^{4j}|u(θ)|/(q^{4j}a'^θ_j)≤C`, i.e. `sup_θ|u(θ)|/m'(θ)≤C`. A nonzero function exists iff some `m'(θ)>0`.
3. `X_w` and `X_{w'}` are the `ℓ∞`-direct products over orbits of the ray spaces. If `sup_θM_θ<∞`, every `g` with `‖g‖_w≤1` has on each orbit, by the ray proof of Theorem 1(3), a solution of norm `≤M_θ≤sup_θM_θ`; assembling them gives a preimage of norm `≤sup_θM_θ`. Conversely, if surjective, the open mapping theorem gives `C`; restricting to `g` supported on one orbit and testing the extremal defect on each pair `(i,j)` gives `M_θ≤C` for every `θ`. Thus `sup_θM_θ<∞` and `σ(T)=sup_θM_θ`. Bijectivity adds kernel zero, i.e. `m'(θ)=0` for all `θ`; then each ray has `M_θ=K_θ` as in Theorem 1(4), and the inverse norm is the supremum of the ray inverse norms. ∎

**Counterexample to naive full-class injectivity (`COUNTEREXAMPLE`).** Take `q=2`, target `w(S)=S^4`, domain `w'(2^jθ)=16^j` for `θ=1` and `w'(2^jθ)=8^j` for `θ∈[1,2)\{1}`. Then `B=32` (good ray rows `32`; bad rays rows `24·2^{-j}/θ^4≤24`), so `T` is bounded. Along every bad ray `a'^θ_j=w'/16^j=2^{-j}→0`, hence `inf_Sa'(S)=0`. But `m'(1)=1>0`, and `f(S)=S^4` on `{2^j:j≥0}`, `0` elsewhere, lies in `X_{w'}` with norm `1` and satisfies `Tf=0`. Thus `inf_Sa'=0` does not imply injectivity on a full doubling-closed class; the correct condition is phasewise `m'(θ)=0` for every orbit.

## 4. Theorem 3 - sharp two-sided admissibility ceiling (`PROVED`)

On a full bi-infinite orbit `{q^jS_0:j∈Z}` (the setting in which the coexistence/weight-adapted tower criteria operate), let `a_j:=w(q^jS_0)/q^{4j}>0` and
`K(w):=sup_{j∈Z} q^{-4}(1/a_j)Σ_{m≥0}a_{j+m}<∞`, and let `R:=q^4K(w)-1>0`.

> **Theorem 3.** For every `j∈Z`,
> `a_j ≤ R a_0` for `j≥1`, `a_0=1·a_0`, `a_j≥T_0/R≥a_0/R` for `j≤-1`, where `T_0:=Σ_{n≥0}a_n≤(R+1)a_0`; also `a_j→0` as `j→+∞`. Equivalently, on the forward side the admissible weight is bounded by `a_0` times `max(1,R)` at every `j≥0` and tends to `0` at `+∞`, while on the backward side it dominates `a_0/R`. The constants are sharp: the geometric sequence `a_j=r^j` (`0<r<1`, `R=r/(1-r)`) attains `a_{-1}=T_0/R` and `T_0=(R+1)a_0` exactly; two-point limiting profiles `a_0=1, a_1=R-o(1)` with vanishing positive tail make `a_1/a_0→R`.

**Proof.** Since `Σ_{m≥0}a_{n+m}≤q^4K a_n=(R+1)a_n` for every `n∈Z`. At `n=0`, `T_0=Σ_{m≥0}a_m≤(R+1)a_0`, which gives `a_j≤T_0-a_0≤R a_0` for every `j≥1`; `T_0<∞` gives `a_j→0`. For `j≤-1`, `T_j:=Σ_{n≥j}a_n=a_j+Σ_{n≥j+1}a_n≥a_j+T_0`, while `T_j≤(R+1)a_j`; hence `T_0≤R a_j` and `a_j≥T_0/R≥a_0/R`. Sharpness of the lower bound and `T_0=(R+1)a_0`: for `a_j=r^j`, `T_0=1/(1-r)`, `R=r/(1-r)`, so `T_0/R=1/r=a_{-1}` and `T_0=R+1`. For the upper bound, with `a_0=1`, `a_1=R-ε`, and an arbitrary tiny positive tail of total `o(1)` (distributed geometrically with small ratio so later ratios stay small), one has `T_0/a_0=R+1+o(1)`, so `K=(R+1+o(1))/(q^4)` and `K_n` for `n≥1` stay bounded near `q^{-4}`, while `a_1/a_0→R`. ∎

**Connection to prior one-sided ceiling.** For `q=2`, the earlier bound `a_j≤max(1,16K-1)a_0` on `j≥0` is the forward part; the backward bound `a_j≥T_0/(16K-1)` sharpens the previous `a_0/(16K)` denominator and shows the exact directional asymmetry of the constraint on bi-infinite orbits.

## 5. Theorem 4 - target-weighted envelope and tower dichotomy (`PROVED`)

Let `𝒮` be `q`-doubling-closed with orbit decomposition `S=q^jθ`. Let `w(S)>0` be an arbitrary target weight (possibly target exponent `S^p`, log `S^4/(\log)^b`, curved, or orbit-dependent), and let `w_def(S)>0` be a defect scale (`w_def=S^4` in the standard ledger normalization). Write `a^θ_j:=w(q^jθ)/q^{4j}`, `b^θ_j:=w_def(q^jθ)/q^{4j}`. For a family indexed by `r` of canonical residuals `ρ^(r)` (`ρ^(r)(q^jθ)/(q^jθ)^4→0` as `j→∞` on every ray) with nonnegative envelopes `ε^(r)(S)` and defect bound
`|(Tρ^(r))(S)|≤C ε^(r)(S)w_def(S)` for all `r,S∈𝒮`, define
`E_θ(ε^(r)):=sup_{j≥0} (1/a^θ_j) Σ_{m≥0} b^θ_{j+m} ε^(r)(q^{j+m}θ) ∈[0,∞]`,
`E_*:=sup_{r,θ}E_θ(ε^(r))`.

> **Theorem 4 (weighted envelope/tower dichotomy).**
> 1. *Exact weighted residual bound.* For every `r,θ,S=q^jθ`,
>    `|ρ^(r)(S)|/w(S) ≤ (C/q^4) E_θ(ε^(r)) ≤ (C/q^4)E_*`.
>    The constant `1/q^4` and the envelope `E_*` are sharp: for every finite ray horizon `j0≤l≤j0+J` the canonical tail solution of the positive defect `δ_l=w_def(q^lθ)ε^(r)(q^lθ)` on the horizon and `0` outside has `|ρ^(r)(q^{j0}θ)|/w(q^{j0}θ)=(1/q^4)(1/a^θ_{j0})Σ_{m=0}^{J}b^θ_{j0+m}ε^(r)(q^{j0+m}θ)`, so the optimal uniform constant over all admissible defect families is exactly `E_*/q^4`.
> 2. *Uniform weighted tower bound.* The family obeys a uniform weighted residual bound `sup_{r,S}|ρ^(r)(S)|/w(S)<∞` for all admissible defects with a constant uniform in `r,θ,j` iff `E_*<∞`; when finite, the optimal bound is `(C/q^4)E_*`. If `E_*=∞`, there exists an explicit finite-horizon positive canonical tower family obeying the defect envelope `C` with `sup_{r,S}|ρ^(r)(S)|/w(S)=∞`.
> 3. *Sharpness and counterexample.* `E_*` is the exact `ℓ¹`-tail norm of `b ε` normalized by the target weight `a`. If `E_*` is replaced by the pointwise supremum `sup_{r,S}ε^(r)(S)` (as a naive log-envelope reading would do), the resulting criterion is false: for `q=2`, `w=w_def=S^4`, horizon `J_K=K+1`, `ε^(K)≡1/(K+1)` on `0≤j≤J_K`, one has `sup ε^(K)=(K+1)^{-1}→0` but `E_K=1` for every `K`, and the residual ratio at `j=0` is exactly `1/16`.

**Proof.** Iterating `(Tρ)(S)=q^4ρ(S)-ρ(qS)` gives `ρ(q^jθ)=Σ_{m≥0}q^{-4(m+1)}δ(q^{j+m}θ)` (the canonical tail: the boundary term `q^{-4M}ρ(q^{j+M}θ)=q^{4j}·o(1)→0`). Therefore
`|ρ(q^jθ)|/w(q^jθ) ≤ C Σ_{m≥0}q^{-4(m+1)}w_def(q^{j+m}θ)ε(q^{j+m}θ)/(q^{4j}a^θ_j)`
`= (C/q^4)(a^θ_j)^{-1}Σ_{m≥0}b^θ_{j+m}ε(q^{j+m}θ)`,
which is (1). Sharpness is the stated finite-horizon extremal computation: `T` of the tail profile equals `δ` identically by telescoping, all terms are positive, and the profile is canonical since it is supported in finitely many `j` on that ray. Part (2) is the supremum over `r,θ,j` of (1); if `E_*=∞`, choose `(r_n,θ_n,j_n,J_n)` with the partial sum exceeding `n` and use the extremal positive horizon profiles; each is a positive canonical partition pair `Z_1=e^{ρ}`, `Z_0=1`, `F_r=0` on finitely many points of the ray, and the defect envelope holds because `δ=0` outside the horizon and `δ=w_d ε` inside. Part (3) is the substitution `w=w_def=S^4` (`a^θ_j=b^θ_j=θ^4`), for which `E_θ=θ^4Σ_{m≥0}ε(q^mθ)`; on a single ray this is `H(ε)=sup_jΣ_mε_{j+m}` from the inherited envelope theorem, and the block tower has `H(ε)=1`, residual ratio `H/16=1/16`, while `sup_jε_j=1/(K+1)→0`. ∎

**Corollaries.**
- *Standard ledger envelope.* `w=w_def=S^4`: `|ρ^(r)(S)|≤(C/q^4)H(ε^(r))S^4`, `H(ε)=sup_{θ}Σ_{m≥0}ε(q^mθ)`; uniform tower control iff `sup_r H(ε^(r))<∞`, recovering the inherited multi-ray dichotomy with exact constant.
- *Arbitrary target weight.* For target `w(S)=S^p` and `w_def=S^4`, `E_θ=sup_j q^{(4-p)j}Σ_mε(q^{j+m}θ)`; a log defect bound `ε_j=(j+1)^{-b}` gives `E=Σ_m ε` at `j=0` (one-log loss in the target weight is encoded by dividing by `a_j`), and the optimal constant is `K(w,w_defε)`.
- *Positive towers.* The non-uniformity block tower `J_K=K+1`, `ε=1/(K+2)` has `E_*=1<∞` in the `S^4` target even though `sup_jε_j→0`; the sharp weighted residual constant is `1/16`. Replacing `w` by a thinner weight can make `E_*=∞` when `a_j` decays faster than the envelope tail, isolating the exact weight-dependent tower obstruction.

## 6. Scope, checks, and ledger status

- **Checks.** `checks.py` is pure Python 3 stdlib (`fractions`, `itertools`), deterministic, reads no files: **SUMMARY: PASS=135 FAIL=0** (`checks.log`). Sections: `S0` exact row norms and constants; `S1` exhaustive finite-horizon vertex enumeration confirming the Helly/Chebyshev formula `M` for rational `(a,a')` at `q=2,3`; `S2` power-weight tables and cross-weight examples with exact fractions (`B=18,40,16032`, `Q=101/4`, `M=101/96 < 101/64`); `S3` ray/full-class kernel and phase counterexample; `S4` two-sided ceiling and sharpness constructions; `S5` finite-horizon weighted envelope/tower identities and cross-weight geometric checks; `S6` corruption/negative controls (pointwise-max criterion, wrong-domain scaling, `p=4` divergence).
- **Labels.** `PROVED`: Theorems 1-4 and all exact constants. `COUNTEREXAMPLE`: cross-domain separations (`X_{S^1}→X_{S^2}`; thinned `X_{w'}→X_{S^5}`), phasewise injectivity counterexample, `E_*=∞` tower witnesses. `OPEN`: actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, seed `E`, and the mass gap; no toy, finite-model, or abstract-tower result is presented as an actual-Wilson theorem.
- **Opening exploited → result → ledger change.** Inherited self-map classification and `S^4`-envelope/tower results left cross-weight operators `X_{w'}→X_w`, a general sharp optimal solution constant `M`, target-weight envelopes, and the sharp backward side of the admissibility ceiling unresolved. Theorems 1-4 close these in the weighted `ℓ∞`/abstract-positive-partition scope; C15-L3 moves from self-map/envelope partial statements to a complete two-weight operator classification with exact constants and sharp counterexamples, with all actual-Wilson rows unchanged `OPEN`.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
