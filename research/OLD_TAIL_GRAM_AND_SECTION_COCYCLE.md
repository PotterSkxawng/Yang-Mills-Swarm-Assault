# (P3) - Old-tail feedback is a first-variation Gram form; sharpness and the block-size section cocycle

Campaign C16 (O4c/LOC2, c2^∞=B_L, history independence, B_eff) · Role P3 · Date 2026-12-23
**Reproducibility files:** `REPORT.md`; `w38259_checks.py` (Part A, pure Python 3 stdlib, exact `Fraction`); `w38259_section_checks.py` (Part B, pure stdlib exact Laurent series); `checks_output.txt` (`COMBINED SUMMARY PASS=16 FAIL=0`: 9 Part A + 7 Part B).

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here proves or refutes `B_eff≤B_L`, `B_eff=B_L`, `c_2^∞=B_L`, actual `(SI+)`, actual block-size composability, or a mass gap. All positive theorems below are exact in the stated Gaussian/Wick or formal-map class, and all local numbers are finite one-plaquette model data, not Balaban block covariance.

2. **Theorem 1 (first-variation factorization of quadratic old-tail feedback; `PROVED` in the exact Wick class).** Let an old tail have fluctuation expansion `O(U_Ae^{iB})=O_0(A)+a_i^O(A)B_i+\frac12q^O_{ij}(A)B_iB_j+\dots`, and put
   \[
   Q(O,O'):=D_2\!\left[\tfrac12\,a_i^O(A)a_j^{O'}(A)C_{ij}(A)\right]_{A=0},\qquad
   D_2[F]=\sum_{\mu\ne\nu}\sum_x x_\mu x_\nu\,\partial_{A_\mu^a(0)}\partial_{A_\nu^a(x)}F(0).
   \]
   If `a_i^O(0)=a_i^{O'}(0)=0` (the zero-background charge-conjugation evenness satisfied by the Wilson action and its SU(2) even tails), then **all covariance derivatives and all second background variations of the tail cancel**, and
   \[
   \boxed{\ Q(O,O')=\frac12\sum_{\mu\ne\nu}\sum_x x_\mu x_\nu
   \Big[g^{O}_{\mu,0}\,C(0)\,g^{O'}_{\nu,x}+g^{O'}_{\mu,0}\,C(0)\,g^{O}_{\nu,x}\Big]\ }
   \]
   where `g^O_{\mu,x,i}:=\partial_{A^a_\mu(x)}a_i^O(0)`. For `O=O'` this is `g_0^{\,T}C(0)g_1`. Thus the entire quadratic tail-feedback functional `Q_0(R,R)` is a **`C(0)`-weighted Gram form in the linearized first variation of the fluctuation drift**-not a second-variation or covariance-response object. Exact rational verification on the coherent local SU(2) plaquette model (`m²=1`) reproduces `Q(S_W)=1/8`, `Q(S_W²)=0`, `Q(O_G)=361/2048`, `Q(S_W,O_G)=19/128` and shows the vectors satisfy `g^{O_G}=(19/16)g^{S_W}`, `g^{S_W²}=0`; this **proves why** A prior report's cross-`Q` matrix is rank one with a zero `S_W²` row (not an accident of the regulator).

3. **Sharpness (`PROVED` counterexample in the same local model).** The hypothesis `a^O(0)=0` is load-bearing. Adding a constant B-linear term `c B_0` (`c=1`) to the local tail gives `a(0)≠0`; then `Q(O)\ne g_0^TC(0)g_1` by an explicit amount built from `C_{00}` derivatives and `g`, computed exactly over `\mathbb Q` (`checks_output.txt`, Part A). Hence non-even old tails break the Gram reduction, and the theorem should not be quoted for them.

4. **Theorem 2 - block-size section cocycle (`PROVED` formal algebra; `COUNTEREXAMPLE` to a naive additivity reading).** Suppose an underlying exact RG flow `x(t)` with `\dot x=-a-b/x` (exact semigroup `x_{s+t}=x_t\circ x_s`) is reported in scale-dependent Wilson coordinates `u_s=x+\gamma s^2/x`. In the physical coordinate `u_s`, the induced map from scale `s` to `s+t` has `1/u` coefficient
   \[
   B_{\rm ind}(s,t)=b\,t+c_1(s)-c_1(s+t)=t\big(b-\gamma(2s+t)\big).
   \]
   Thus **exact block-size composability in the underlying flow does not by itself imply that the scalar map in a chosen coordinate section has `B_eff(s)/s` independent of `s`**: a non-affine `1/x` section cocycle adds `c_1(s)-c_1(s+t)`. Exact Laurent checks at `(s,t)=(0,1),(1,1),(2,1)` give `B_ind=3/2,1/2,-1/2` and `B_eff(s)=B_ind(s,s)/s=b-2\gamma s` values `2,1,0` (`γ=1/2`). A prior report's additivity theorem `a=\alpha s,b=\beta s` is true for a **semigroup-compatible scalar section** (or on the renormalized trajectory in a single coordinate), but not for an arbitrary scale-dependent section; actual Balaban/Smith section compatibility is not proved. Conversely, on a compatible `C^1` section `b(s)=\beta s` with `\beta=\partial_s b(0)`; identifying `\beta=c_*=17/(3\pi^4)` still needs the continuum two-loop matching/generator input (equivalently the `L→1` derivative of the exact block map), not additivity, `(O4c)`, or Gram structure.

5. **Exact residual for C16 after these results.** The chain is `PROVED-CONDITIONAL` through `(O4c)` and the quadratic tail law. `B_eff−c_2(0)=\ell_0(R_*^G)+Q_0(R_*^G)` has `Q_0` of the explicit Gram form (Theorem 1); `\ell_0` has no sign (`L(S_W)=-205/384<0`, `L(S_W^2)=+5/8>0`, `L(O_G)=-6155/12288<0`), and `Q_0` does not determine the sign of `B_eff−B_L` (the local Gram block can be positive while `L` overwhelms it, and its `x_\mu x_\nu` weights are not positive term-by-term). The remaining actual-Wilson inputs are exactly: (i) complex-B/lift readings and `(LOC2*)⇒(O4c)`; (ii) tail contraction/Theorem T with `(SI+)`; (iii) the single numerical value/sign of `B_eff−B_L`, or the section-compatible exact semigroup + two-loop generator match above. no breakthrough claim.

---

## 1. Theorem 1: proof and exact local certificate

### 1.1 Exact Wick setting

Use the notation of `a prior report/C2_RG.md` and `a prior report`: in Smith's `(B3)(b)`, `W(g,U,B)=g^{-2}\mathcal V_U(gB)+\mathcal W_U(gB)=\sum_{n\ge1}g^n\mathfrak W_{A,n}(B)` with `\mathfrak W_{A,1}=a_iB_i+\frac16v_{ijk}B_iB_jB_k` and `\mathfrak W_{A,2}=q_{ij}B_iB_j+\frac1{24}r_{ijkl}B_iB_jB_kB_l`. Splitting the old action `O` from the pure Wilson vertices, its B-Taylor coefficients are `a^O_i(A),q^O_{ij}(A)`, and the order-`g^2` fluctuation free energy is
\[
z_2(A)=E_A[W_{A,2}+\tfrac12W_{A,1}^2]
=E_A[\tfrac1{24}rK+\tfrac1{72}vv\,CCC]+q_{ij}C_{ij}+\tfrac12 a_i a_j C_{ij}+\tfrac16 a_i v_{jkl}K_{ijkl}(C),
\]
where `K_{ijkl}=C_{ij}C_{kl}+C_{ik}C_{jl}+C_{il}C_{jk}` (23 pairings; prior reports convention correction). The old-tail quadratic contribution is therefore exactly `z_2^{(2)}(A)=\frac12 a^O_i(A)a^O_j(A)C_{ij}(A)`, and its contribution to the two-loop coefficient is `D_2[z_2^{(2)}]=Q(O,O)`.

### 1.2 Proof of the factorization

Let `a_i^O(0)=a_j^{O'}(0)=0`. Differentiating `\frac12 a^O_i(A)a^{O'}_j(A)C_{ij}(A)` first in `A_\mu(0)` and then in `A_\nu(x)` at `A=0` gives four terms:
- `(\partial_0\partial_x a^O_i)a^{O'}_jC_{ij}`: vanishes since `a^{O'}(0)=0`;
- `(\partial_0 a^O_i)(\partial_x a^{O'}_j)C_{ij}`: survives = `g^O_{\mu,0,i}C_{ij}(0)g^{O'}_{\nu,x,j}`;
- `(\partial_0 a^O_i)a^{O'}_j(\partial_xC_{ij})`: vanishes since `a^{O'}(0)=0`;
- `a^O_i(\partial_x a^{O'}_j)(\partial_0C_{ij})` and `a^O a^{O'}\partial_0\partial_xC`: vanish since `a^O(0)=a^{O'}(0)=0`.

Symmetrizing `O\leftrightarrow O'` in the `\frac12(ab)` product yields the boxed formula. No differentiation of `C_A` remains; no second background derivative of `a^O` remains. `∎`

**Remarks.**
- For a C-even old action (`O(A,-B)=O(A,B)` at `A=0`, equivalently `a^O(0)=0`), the theorem applies. Pure SU(2) Wilson action and Wilson-type C-even old tails satisfy this; a non-even old tail does not.
- The same cancellation reduces the `avCC` part of the linear functional `L(O)=D_2[q^OC+\frac16a^OvK(C)]`: both terms containing `a^O(0)` drop, leaving first variations `g^O` and `\nabla K(C(0))` only; only `D_2[q^OC]` retains covariance derivatives.
- The formula also holds for cross polarization `Q(O,O')` used in a prior report's cross-`Q` matrix; this is what the exact script verifies on all `3\times3` entries.

### 1.3 Exact local certificate (`PROVED` finite local model)

`w38259_checks.py` Part A reimplements the coherent multiplicative SU(2) single-plaquette model (`U_k=U_Ae^{iB}`, `m²=1`, exact `Fraction` jets through `A_0A_1` and B-degree≤2; 12 fluctuation coordinates). It reproduces exactly:
```
c2^pure = 6725/18432,  L(S_W)=-205/384,  Q(S_W)=1/8,
L(S_W^2)=5/8, Q(S_W^2)=0, L_G=-6155/12288, Q_G=361/2048,
Q matrix on (S_W,S_W^2,O_G) = [[1/8,0,19/128],[0,0,0],[19/128,0,361/2048]]
```
and additionally extracts the 12-vectors `g0,g1`. The output verifies:
- `Q(O_a,O_b)=1/2(g0_a^T C0 g1_b+g1_a^T C0 g0_b)` for all 9 entries, and `Q(O)=g0^TC0g1` on the diagonal;
- `a^{S_W}(0)=a^{S_W^2}(0)=a^{O_G}(0)=0`;
- `g0^{O_G}=(19/16)g0^{S_W}` and `g1^{O_G}=(19/16)g1^{S_W}`; `g^{S_W^2}=0`; hence `Q` on `(S_W,O_G)` is the rank-one matrix `(1,19/16)^T(1,19/16)\cdot Q(S_W)` and its square/determinant identity `(19/128)^2=(1/8)(361/2048)` is a Gram identity, not a tuning coincidence;
- **sharpness:** replacing the S_W B-linear coefficient by `V_1+cB_0` (`c=1`) gives `a(0)\ne0` and `Q\ne g_0^TC(0)g_1` (the exact difference is printed; it contains the nonzero `C_{00}` derivative and `g0` terms).

`RED FLAG` scope: the one-plaquette model is a four-link truncated local model with mass regulator `m²=1`; its exact rational numbers are not 4D Balaban block-covariance data and are not compared to `B_L`.

---

## 2. Theorem 2: section cocycle and what additivity does not prove

### 2.1 Exact statement (`PROVED` formal algebra)

Let `x_s` be an exact one-parameter semigroup flow `x_{s+t}=x_t\circ x_s`, `0≤s,t`, with `x_s(x)=x-a s-b s/x+O(x^{-2})`; for the autonomous ODE `\dot x=-a-b/x`, explicit integration of `e=1/x` gives
\[
e(t)=e+at\,e^2+(a^2t^2+bt)e^3+O(e^4),\qquad
x_t(x)=x-at-\frac{bt}{x}+O(x^{-2}),
\]
which composes exactly. Now let the Wilson coordinate at scale `s` be a slope-one analytic section `u_s=h_s(x)=x+c_1(s)/x+O(x^{-2})` (with `c_0` absorbed into renormalization of `a`). Then `x=h_s^{-1}(u)=u-c_1(s)/u+O(u^{-3})`, and the induced map `u_s\mapsto u_{s+t}` is
\[
u_{s+t}=u_s-a t+\frac{-bt-[c_1(s+t)-c_1(s)]}{u_s}+O(u_s^{-2}),
\]
so its `1/u` coefficient is `B_{\rm ind}(s,t)=b t+c_1(s)-c_1(s+t)`. Exact `Fraction` Laurent arithmetic (`w38259_section_checks.py` Part B) checks the formula at `(s,t)=(0,1),(1,1),(2,1)` for `c_1(s)=\gamma s^2`, `a=1,b=2,\gamma=1/2`, giving `B_ind=3/2,1/2,-1/2`, and `B_eff(s)=B_{\rm ind}(s,s)/s=b-2\gamma s` takes three distinct values `2,1,0`. Thus exact semigroup composition plus continuity does **not** imply `B_eff(s)/s` constant unless `c_1(s+t)-c_1(s)` is affine in `t` (equivalently `c_1(s+t)-c_1(s)=\gamma t` on the chosen section).

### 2.2 Relation to a prior report and to the actual chain

- a prior report's Theorem 1 assumes scalar maps already satisfy `\Phi_s\circ\Phi_t=\Phi_{s+t}` in the chosen coordinate; under that assumption `a=\alpha s,b=\beta s` is correct. The theorem above says this is an **extra section-compatibility hypothesis**, not a consequence of exact block pushforward composition. In particular, comparing maps defined by different scale sections can produce a nonconstant `B_eff(s)/s` even if the underlying RG is an exact semigroup.
- On a compatible section (`c_1(s)=const`), the semigroup gives `a(s)=\alpha s`, `b(s)=\beta s` with `\beta=\partial_s b(0)`. The time-`t` flow of `du/dt=-c_G-c_*/u+\dots` has `1/u` coefficient `c_*t`; so if one **also** proves that the exact block map's infinitesimal generator at `L=1` is the continuum Yang-Mills beta vector field, then `\beta=c_*` and `B_eff(L)=c_*\log L=B_L`. The two remaining actual-Wilson inputs are explicit: existence/`C^1` regularity of the exact block-pushforward semigroup and the two-loop generator matching; neither follows from `(O4a-c)`, `(LOC2*)`, or the Gram identity.

---

## 3. Consequences for the C16 chain and red-team notes

1. **Feedback decomposition is now structurally transparent.** Under the prior reports quadratic tail law,
   `c_2(R_*)=c_2(0)+\ell_0(R_*)+Q_0(R_*,R_*)`
   with `Q_0(R,R')` the Gram/linearized-drift form of Theorem 1. Hence any proposed proof of `B_eff≤B_L` or `B_eff=B_L` must control the linear term `\ell_0(R_*^G)` and the sign/magnitude of the Gram factor; it cannot come from analyticity, covariance positivity, or `Q` alone. The local exact table `L(S_W)<0, L(S_W²)>0, L(O_G)<0` and Gram-block rank one shows both signs are realized in a gauge-invariant Wilson local model, so no sign theorem is available from these identities.

2. **Exact residual (no overclaim).**
   - `(O4c)`/`(LOC2*)` remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL),(B5')`; complex-B holomorphy is inside `(A)/(TL)`, not re-proved from literal print here.
   - `B_eff=B_L` remains `OPEN`. After this report, even the additivity route must separately assume a semigroup-compatible coordinate section (or proved renormalized-trajectory compatibility) **and** `\partial_s b(0)=c_*`.
   - History independence of raw `c_2(j)` remains `COUNTEREXAMPLE` in the local/analytic model classes and `OPEN` for actual Smith RG; only attractor/coboundary statements are conditional.

3. **Errata / red-team checks.** No counterexample to Theorem 1 was found; the exact local recomputation independently confirms prior reports finite local rationals and adds the Gram explanation. The additivity statement in a prior report §2 should be read with the scale-compatible-section qualification of Theorem 2; its `b(s)=b_0 s` conclusion is not contradicted on a compatible section. The local determinant tail `L_G,Q_G` values and the sign-changing cascade remain finite-model facts only.

---

## 4. Reproducibility

From `the working archive` run:
```
python3 w38259_checks.py          # Part A (slow exact local plaquette jets, ~480 s)
python3 w38259_section_checks.py  # Part B (fast exact Laurent checks)
```
Output: `checks_output.txt` (`COMBINED SUMMARY PASS=16 FAIL=0`: 9 Part A + 7 Part B), pure Python 3 stdlib, exact `Fraction` arithmetic throughout the assertions. Part A checks: reproduction of local `c2^pure,L,Q,L_G,Q_G`; `a(0)=0` for all three C-even tails; 3×3 Gram factorization; two same-tail identities; collinearity `19/16` and rank-one explanation; non-even sharpness. Part B checks: exact time-map coefficient `-b`; semigroup `x_2=x_1\circ x_1`; three section-cocycle points; nonconstant `B_eff(s)=b-2\gamma s`.

**Labels (once):** Theorem 1 (`PROVED` exact Wick algebra; local verification `PROVED` finite model); Theorem 2 (`PROVED` formal algebra; `COUNTEREXAMPLE` to the unrestricted additivity reading); local sharpness (`COUNTEREXAMPLE` finite local model); actual 4D `B_eff≤B_L`/`B_eff=B_L`/`c_2^∞=B_L`/literal `(E1)` (`OPEN`; no breakthrough or mass-gap claim).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
