# earlier report - P3 Proof/Breach 3: sharp quotient inversion, full-class phase rays, and the multi-ray tower dichotomy

**Slot:** earlier report (Campaign C15, Proof/Breach 3) · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every positive theorem is exact operator algebra on weighted dyadic rays / doubling-closed side classes or abstract positive-partition towers. **No actual 4D SU(2) Wilson estimate is proved; all actual-Wilson inputs remain `OPEN`.**

## Integrator card

- **Exact claims:** (A) `PROVED` exact quotient-inverse norm in the surjective non-injective branch of the weighted-ray classification: for positive weights `w_j=q^{4j}a_j` with `K(w)=∞` and `Q(a):=sup_j P_j/a_j<∞`, the quotient norm (minimal solution modulus) of `Tf_j=q^4f_j−f_{j+1}` is `M(a)=q^{-4} sup_{0≤p≤q<∞}(Σ_{l=p}^{q}a_l)/(a_p+a_{q+1})`, with `M(a)≤q^{-4}Q(a)`, strict in a certified example; power weights give `M=1/(q^p−q^4)` for `p>4`, matching `||T^{-1}||=1/(q^4−q^p)` for `p<4`. (B) `PROVED` full doubling-closed side-class kernel theorem: `ker T={S^4 φ(θ)}` on rays `S=q^jθ` with `sup_θ|θ^4φ(θ)|/m(θ)<∞`, `m(θ)=inf_j a^θ_j`; non-injectivity is a phase condition, not `inf_S w(S)/S^4=0`. (C) `COUNTEREXAMPLE` (weighted operator class): a doubling-closed weight has `inf_S w(S)/S^4=0` yet a nonzero kernel element. (D) `PROVED` full-class surjectivity iff `sup_θ M(θ)<∞`, with ray-dependent modulus blow-up example. (E) `PROVED` multi-ray tower dichotomy: uniform residual control iff `sup_{r,θ}H_θ(ε^{(r)})<∞`.
- **Scope:** weighted dyadic operator algebra and abstract positive-partition classes only; actual 4D SU(2) Wilson `(R_p)` (`p<4`), log defect `b>1`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap **`OPEN`**.
- **Constants:** `q^4` (`16` for `q=2`, `81` for `q=3`); inverse power constants `1/(q^4−q^p)` (`1/15,1/14,1/12,1/8` at `q=2`); quotient constants `1/(q^p−q^4)` (`1/16,1/48,1/112` at `q=2`, `p=5,6,7`; `1/162` at `q=3`, `p=5`); strict example `H=101/3`, `Q0=101/2`, `M=101/48 < 101/32=Q0/16`; tower ratio `1/16`.
- **One-line public summary:** exact sharp norm for inversion of the dilation-defect operator in the surjective non-injective weighted-ray branch, a phase-ray kernel/surjectivity classification for full doubling-closed side classes, and the accompanying multi-ray tower dichotomy.
- **Opening exploited:** earlier report Theorem 1/Corollary 1.1 left the `K=∞, sup P_j/a_j<∞` branch with only a non-sharp triangle bound and no inverse norm, and stated the classification only ray-by-ray; earlier report Theorems 1-2 gave the single-ray envelope and tower dichotomy.
- **Ledger item moved:** `C15-L3` (defect envelope / weighted-ray classification / inverse-weight `K(w)` / tower dichotomy): exact quotient constant supplied for the missing branch; full-class classification and multi-ray tower criterion added; inherited ray statements confirmed and sharpened.

---

## 1. Setting

Fix `q≥2` (block doubling `q=2`, `q^4=16`). On a one-sided ray `S_j=q^jS_0` (`j≥0`), let `w_j=q^{4j}a_j` with `a_j>0`, `X_w={f:‖f‖_w=sup_j|f_j|/w_j<∞}`, and `(Tf)_j=q^4f_j−f_{j+1}`. Write `R(w)=sup_j a_{j+1}/a_j`, `K(w)=q^{-4}sup_j a_j^{-1}Σ_{m≥0}a_{j+m}`, `P_j=Σ_{l=0}^{j-1}a_l`, `Q(a)=sup_{j≥0}P_j/a_j`. earlier report Theorem 1 (`PROVED`) gives: `ker T=span{q^{4j}}`; `T` surjective iff `K(w)<∞` or `Q(a)<∞`; bijective iff `K(w)<∞`, then `||T^{-1}||=K(w)`. For `K=∞, Q<∞` it supplies only the choice `c=0` with `|u_j|≤P_j/(q^4a_j)`, i.e. the bound `q^{-4}Q(a)`, leaving the sharp constant open. We fill that branch and lift everything to full doubling-closed classes.

Write `f_j=q^{4j}u_j`, `g_j=q^{4j}b_j`; then `Tf=g` iff `u_j−u_{j+1}=b_j/q^4`, i.e.
`u_j=c−S_j(b)`, `S_j(b):=q^{-4}Σ_{l<j}b_l`, `c=u_0∈ℝ`.
Thus `ker T` on the ray is the constant `c` direction, and for given `b` the minimum norm of a solution is the Chebyshev distance
`d_b:=inf_{c∈ℝ} sup_{j≥0}|c−S_j(b)|/a_j`.

## 2. Theorem 1 - sharp quotient inverse norm in the surjective non-injective branch (`PROVED`)

> **Theorem 1.** Let `a_j>0`, `K(w)=∞`, `Q(a)<∞` (so `a_j→∞`, `ker T=span{q^{4j}}`, and `T:X_w→X_w` is surjective non-injective). Then the quotient inverse norm (minimal solution modulus)
> `M(a):=sup_{g≠0} inf_{Tf=g}‖f‖_w/‖g‖_w`
> is
> `M(a)=q^{-4}H(a)`, `H(a):=sup_{0≤p≤q<∞} (Σ_{l=p}^{q}a_l)/(a_p+a_{q+1}) ∈ (0,Q(a)]`.
> Equivalently `H(a)=sup_{E finite⊂ℤ_{≥0}} (Σ_{l∈E}a_l)/(a_0 1_{0∈E}+Σ_{j≥1}a_j|1_E(j−1)−1_E(j)|)`, the right side over unions of intervals reducing to single intervals.

**Proof.**
1. *Finite-horizon Chebyshev radius (1-D Helly).* For fixed `b`, the constraints `|c−S_j|≤t a_j` (`0≤j≤N`) are intervals `I_j(t)=[S_j−ta_j,S_j+ta_j]`. They have a common point iff `I_i(t)∩I_j(t)≠∅` for all `i<j` (1-D Helly; `I_0(t)` is compact, so finite intersection property suffices), iff `t≥max_{i<j}|S_i−S_j|/(a_i+a_j)`. Hence the exact finite-horizon radius is `d_{b,N}=max_{0≤i<j≤N}|S_j−S_i|/(a_i+a_j)`.
2. *Supremum over the defect cube.* For any `b` with `|b_l|≤a_l`, `|S_j−S_i|=|q^{-4}Σ_{l=i}^{j-1}b_l|≤q^{-4}Σ_{l=i}^{j-1}a_l`, so `sup_{|b_l|≤a_l}d_{b,N}≤q^{-4}max_{0≤i<j≤N}(Σ_{l=i}^{j-1}a_l)/(a_i+a_j)`. Conversely, for any `0≤i<j≤N`, set `b_l=+a_l` for `i≤l<j` and `0` elsewhere; then `|S_j−S_i|=q^{-4}Σ_{l=i}^{j-1}a_l`, and the pair `(i,j)` gives `d_b≥q^{-4}Σ_{l=i}^{j-1}a_l/(a_i+a_j)`. Therefore the two suprema are equal for every finite horizon, and the interval formula over `0≤p≤q` (with `p=i`, `q=j−1`) is exact.
3. *Infinite horizon.* For any `b∈∏[-a_l,a_l]`, `d_b=sup_{i<j}|S_i−S_j|/(a_i+a_j)` by the same interval argument: at `t>d_b` all intervals `I_j(t)` meet `I_0(t)`, which is compact; at `t<d_b` the pair realizing the sup is disjoint. Taking `sup_b` commutes with `sup_{i<j}`, so `sup_{‖g‖≤1}d_b=q^{-4}H(a)`. Since `K=∞, Q<∞` forces `a_j→∞` (earlier report proof: `P_j≤Q a_j`, `P_j→∞`), `c` is freely selectable and the infimum is over all representatives modulo `ker T`; `M(a)=q^{-4}H(a)`.
4. *Bound `H≤Q`.* `Σ_{l=p}^{q}a_l≤P_{q+1}≤Q a_{q+1}`, and `a_p+a_{q+1}≥a_{q+1}`, hence every interval ratio is `≤Q`; `H(a)≤Q(a)`. The coarea identity `Σa_l|c_l|=∫Σ_{l:c_l>t}a_l dt` and `Σa_j|c_{j−1}−c_j|=∫(boundary of {c>t})dt` gives the indicator/interval form. ∎

**Remark (what was missing).** earlier report's `q^{-4}Q(a)` is the norm of the specific `c=0` section; `M(a)` is the quotient norm. The ratio `M/(q^{-4}Q)` can be strictly below 1.

## 3. Power weights, symmetry, and the strict example (`PROVED` / certified)

**Corollary 1.1 (power weights).** Let `a_j=r^j`, `w_j=q^{4j}r^j=q^{pj}`, `r=q^{p-4}`.
- `p<4`: `r<1`, `K(w)<∞`, `||T^{-1}||=q^{-4}/(1−r)=1/(q^4−q^p)` (earlier report).
- `p>4`: `r>1`, `K=∞`, `Q(a)=sup_j(r^j−1)/((r−1)r^j)=1/(r−1)<∞`, and interval ratio `(r^{q−p+1}−1)/((r−1)(1+r^{q−p+1}))` is increasing in the gap `d=q−p+1` with limit `1/(r−1)`; hence `H(a)=1/(r−1)` and `M(a)=1/(q^p−q^4)`.
- Thus for every `p≥0`, `p≠4`, the exact inverse/quotient modulus is `1/|q^4−q^p|` (`1/(q^4−q^p)` for `p<4`; `1/(q^p−q^4)` for `p>4`); at `p=4` (`a_j≡1`) `K=Q=∞` and `T` is neither injective nor surjective.

Table (`q=2`): `p=0..3`: `1/15,1/14,1/12,1/8`; `p=5,6,7`: `1/16,1/48,1/112`. (`q=3,p=5`: `1/(243−81)=1/162`.)

**Proposition 1.2 (strict improvement over the canonical bound; `PROVED` exact).** Take `q=2` and
`a=(1,100,2,1000,2000,4000,…)`, i.e. `a_0=1,a_1=100,a_2=2,a_j=1000·2^{j-3}` (`j≥3`). Then:
1. `R(w)=sup a_{j+1}/a_j=500<∞`, `K(w)=∞` (tail terms at `j=3` sum as `2^{L+1}−1→∞`).
2. `Q(a)=sup_j P_j/a_j=101/2`, attained at `j=2` (tail `P_j/a_j=1−897/(1000·2^{j-3})→1`).
3. `H(a)=101/3`, attained at interval `[0,1]`: `(a_0+a_1)/(a_0+a_2)=(1+100)/(1+2)=101/3`; all other intervals are `<101/3` (checked exactly; geometric tails approach `1`).
4. Hence `M(a)=101/48`, whereas the inherited canonical bound is `q^{-4}Q(a)=101/32`; the sharp modulus is smaller by `101/96>0`. A witness is the defect `b=(1,100,0,0,…)` (`S=(0,1/16,101/16,101/16,…)`), for which `d_b=101/48` with a nonempty rational feasible interval for `c`.

## 4. Full doubling-closed side class: phase kernel and surjectivity (`PROVED`)

Let `𝒮⊂(0,∞)` be closed under `S↦qS` and write each `S∈𝒮` as `S=q^jθ` with `θ∈Θ` orbit representatives and `j≥0`. Let `w(S)>0` satisfy `R(w):=sup_S w(qS)/w(S)<∞`, so `T` is bounded on `X_w={f:sup_S|f(S)|/w(S)<∞}`. Put `a^θ_j:=w(q^jθ)/q^{4j}` and `m(θ):=inf_{j≥0}a^θ_j`.

> **Theorem 2 (phase kernel; `PROVED`).** `ker T={f:f(q^jθ)=q^{4j}θ^4φ(θ), sup_{θ∈Θ}θ^4|φ(θ)|/m(θ)<∞}` for functions `φ:Θ→ℝ` (the factor `θ^4` is `1` when `θ=1`; it is absorbed if `a^θ_j` already includes `θ^4`). Consequently
> `ker T≠{0} ⇔ ∃θ∈Θ with m(θ)>0`.
> On a single ray `Θ={S_0}` this is earlier report's `inf_j a_j=0` injectivity criterion.

**Proof.** `Tf=0` on each `q`-orbit means `f(q^jθ)=q^{4j}u(θ)` for a constant `u(θ)`. Membership in `X_w` is exactly `sup_j q^{4j}|u(θ)|/w(q^jθ)=|u(θ)|/a^θ_j≤C` for all `θ`, i.e. `|u(θ)|≤C m(θ)`; writing `u(θ)=θ^4φ(θ)` gives the formula. ∎

**Corollary 2.1 (naive full-class injectivity fails; `COUNTEREXAMPLE` weighted operator class).** Let `q=2`, `𝒮=(0,∞)`, `Θ=[1,2)`. Define `w(2^jθ)=16^j·1` if `θ=1`, and `w(2^jθ)=8^j` if `θ∈[1,2)\{1}`. Then `R(w)=16<∞`, `inf_S w(S)/S^4=inf_{θ,j}a^θ_j=0` (on any bad ray `a^θ_j=2^{-j}→0`), yet `m(1)=1>0` and `f(S)=S^4` on `{2^j:j≥0}` (zero otherwise) is a nonzero element of `ker T` (checked exactly: `16f(S)=f(2S)`). Thus `inf_S a(S)=0` does **not** imply injectivity on a full doubling-closed class; the correct condition is phasewise: `m(θ)=0` for every orbit `θ`.

> **Theorem 3 (full-class surjectivity; `PROVED`).** For each orbit `θ`, define the ray modulus
> `M(θ):=K(w_θ)` if `K(w_θ)<∞`; `M(θ):=q^{-4}H(a^θ)` if `K(w_θ)=∞` and `Q(a^θ)<∞` (Theorem 1); `M(θ):=∞` otherwise.
> Then `T:X_w→X_w` is surjective iff `sup_θ M(θ)<∞`.

**Proof.** `X_w` is the `ℓ∞`-direct product over `θ∈Θ` of the ray spaces `X_{w_θ}` (doubling preserves `θ`), and `T` is the coordinatewise product `(T_θ)`. If `sup_θM(θ)<∞`, for each `g` with `‖g‖≤1` choose a minimal representative on every ray (`M(θ)` is the exact ray quotient norm, attained by the interval intersection of Theorem 1); then `‖f‖≤sup_θM(θ)`. Conversely, if `M(θ_n)→∞` (or one is `∞`), choose on each `θ_n` a defect `g_n` with `‖g_n‖≤1` and every solution of `T_{θ_n}f_n=g_n` of norm `>n`; the direct-product defect `g` (equal to `g_n` on `θ_n`, zero elsewhere) has norm `≤1` but every preimage has infinite norm, so `T` is not surjective. ∎

**Example 3.1 (ray-uniform failure; `COUNTEREXAMPLE`).** Take orbits `θ_n` with `w_n(q^jθ_n)=(q^{4j})(1+1/n)^j` (i.e. `a_j=r_n^j`, `r_n=1+1/n`). Each ray is surjective non-injective with `K=∞`, `Q=1/(r_n−1)=n<∞`, exact modulus `M(θ_n)=q^{-4}n`. Thus every ray is individually surjective but `sup_θM(θ)=∞`; the full-class `T` is not surjective and no uniformly bounded right inverse exists. (This is invisible to any ray-by-ray statement of the classification.)

## 5. Multi-ray tower dichotomy (`PROVED`)

For a family indexed by `r` of canonical residuals `ρ^{(r)}` on a doubling-closed side class (`q^{-4j}ρ^{(r)}(q^jθ)→0` as `j→∞` on every ray) with defect envelopes `ε^{(r)}(S)≥0` and uniform constant `C`,
`|(Tρ^{(r)})(S)|≤C ε^{(r)}(S)S^4` for all `r,S∈𝒮`.
For each `θ` put `H_θ(ε^{(r)}):=sup_{j≥0}Σ_{m≥0}ε^{(r)}(q^{j+m}θ)∈[0,∞]`.

> **Theorem 4 (multi-ray dichotomy; `PROVED`).** Every such family obeys the uniform residual bound `sup_{r,S}|ρ^{(r)}(S)|/S^4≤(C/q^4)H_*` with `H_*:=sup_{r,θ}H_θ(ε^{(r)})` iff `H_*<∞`. If `H_*=∞`, there is a family of canonical residuals with envelope bound `C` and `sup_{r,S}|ρ^{(r)}(S)|/S^4=∞`; already a single fixed `r` suffices when `sup_θH_θ(ε^{(r)})=∞`, and pointwise vanishing `sup_Sε^{(r)}(S)→0` does not prevent this.

**Proof.** On each ray `θ` apply earlier report Theorem 1 (envelope inversion): `|ρ^{(r)}(q^jθ)|≤(C/q^4)H_θ(ε^{(r)})(q^jθ)^4`, uniformly in `r,θ,j` iff `H_*<∞`; the value is sharp by the extremal profile `δρ=εS^4` on a horizon. Conversely, if `H_*=∞`, pick pairs `(r_n,θ_n,j_n)` (or horizons `J_n` on one ray) with partial sums `Σ_{m=0}^{J_n}ε^{(r_n)}(q^{j_n+m}θ_n)>n`, put the defect `δ=εS^4` on that finite ray horizon and `0` elsewhere; the canonical residual equals `(1/q^4)S^4` times the partial envelope sum at the initial point, hence has ratio `>n/q^4`, while every truncation has finite ray support so is canonical and satisfies the envelope bound. ∎

Recertified sharp one-ray instance (earlier report Prop. 2): `J_K=K+1`, `ε=1/(J_K+1)` on `0≤j≤J_K`, residual ratio `(J_K−j+1)/(16(J_K+1))`; then `H=1` for every `K`, `T`-identity `16(r_j−r_{j+1})=ε` holds, defect ratio `ε→0`, residual ratio at `j=0` is exactly `1/16`. This is the finite-ray block saturating the constant in Theorem 4.

## 6. Checks, scope, ledger

`checks.py` (pure stdlib `fractions`, exact `Fraction` only; deterministic) → `checks.log`, **666 PASS / 0 FAIL**:
- `S1`: Theorem 1 finite-horizon formula against exhaustive defect-vertex enumeration and direct Helly feasibility for `q=2` and `q=3`, structured and random rational weights, N≤6.
- `S2`: strict example exact algebra: `R=500`, `Q0=101/2`, tail closed form, `H=101/3`, `M=101/48<101/32`, witness defect `d_b=101/48` with rational feasible `c`.
- `S3`: geometric-weight interval formula, `p>4` quotient constants `1/(q^p−q^4)` and `p<4` inverse constants `1/(q^4−q^p)`.
- `S4`: doubling-closed kernel counterexample (`R=16`, `X_w` membership ratios, `Tf=0`, `inf_Sa=0`, `m(1)=1`).
- `S5`: ray-family `r_n=1+1/n` with `M_n=n/16→∞` (closed-form interval ratios, monotonicity, finite-H checks).
- `S6`: positive tower identities and `H=1`, `1/16` residual ratio, unbounded family.

**Ledger move (`C15-L3`).** Adds the exact quotient-inverse constant missing from earlier report Corollary 1.1 in the `K=∞,Q<∞` branch, proves strictness over the inherited `q^{-4}Q` bound and the symmetric power law `1/|q^4−q^p|`, raises the weighted-ray classification from a single ray to full doubling-closed side classes (phasewise kernel, counterexample to naive `inf_Sa=0`, uniform direct-product surjectivity criterion and blow-up example), and lifts the tower dichotomy to ray-uniform form. All inherited single-ray constants (`1/(q^4−q^p)`, `(J+1)/q^4`, `H(ε)`, `1/16`) are confirmed.

**Actual-Wilson status.** Unchanged `OPEN`: `(R_p)` (`p<4`), log defect bounds (`b>1`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap. No breakthrough claim is made; all results above are operator algebra or abstract positive-partition towers.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
