# Public Note - C16 adversarial red-team: repeated-angle multiplicity, weighted-harmonic boundary, and O4c exponent audit

**Scope:** hostile audit of the existence-side renormalization chain (O4c/LOC2, complex-B holomorphy, 23-pairing/N_b, c2^∞=B_L, history independence, B_eff). All finite-dimensional statements are model-class results, not actual 4D SU(2) Wilson theorems. **Actual Wilson, Clay, mass gap: OPEN.**

## New result: repeated-angle multiplicity correction (PROVED + COUNTEREXAMPLE, affine tail-cascade class)

For affine tail cascades `R_{j+1}=MR_j+G`, `c_2(j)=c_0+ℓ(R_j)+Q(R_j,R_j)` (real symmetric `Q`) in the bounded unit-circle regime, decompose the unit-circle spectrum into isotypic components `W_θ` for angles `θ∈(0,π)` (real dimension `2m_θ`) and `E_{−1}`. The orbit-average coefficient is
`B_eff = c_0+ℓ(V_*)+Q(V_*,V_*)+ℓ(A_1)+2Q(V_*,A_1)+Q(A_1,A_1)+Q(A_{−1})+Σ_θ \bar Q_θ(A_θ)`,
where `\bar Q_θ` is the `M`-invariant orbit-averaged quadratic form on `W_θ`. History independence in that sector requires `\bar Q_θ≡0` **as a quadratic form on `W_θ`** (all `m_θ²` invariant coefficients), not merely `Tr(P_θ Q P_θ)=0`.

**Explicit counterexample to the trace criterion:** `M=J90⊕J90`, `J90=[[0,−1],[1,0]]`, `G=0`, `Q(x_1,y_1,x_2,y_2)=x_1x_2+y_1y_2`. The symmetric matrix of `Q` has trace 0 and vanishes on each 2D plane, yet for `A=(1,0,1,0)` one has `Q(M^jA)≡1` (`B_eff=1`), while for `A'=(1,0,−1,0)` one has `Q(M^jA')≡−1` (`B_eff=−1`); both pass the trace criterion. For multiplicity 1 (an orthogonal single plane) the old formula `½Tr(Q|_plane)|A|²` is correct; the `θ=π` full-`Q(A_{−1})` correction is also correct.

## Other exact audit results

- **Weighted-harmonic bulk counterexample:** `Δ_j^{(N)}=1` on `N−⌊√N⌋≤j<N` has zero bulk on `[εN,(1−ε)N]` for every fixed `ε>0`, yet `Σ_{j<N}Δ_j/(h+A(N−j))∼(1/(2A))log N`. The repaired criterion is the Abel bounded-partial-sum theorem `|W_N(e)|≤2M/(h+A)` (and upper-boundary control), not middle-bulk convergence.
- **O4c/LOC2 combinatorics:** independently verified 23 connected Wick pairings (`1+3+1+3+15`), `463=4+27+9+48+375` labeled product-rule monomials, `63` unlabeled, `437→463` difference `26`, sharp Cauchy-min constant `M/(2r)`, `p_0=24` box-chain obstruction (`C(16,6)^4>(41)^6` at `D=10`), and row-sum Gaussian expectation `O(N_b)` versus pointwise shell ratio `D²/15`.
- **Non-propagating exponent erratum:** for the `j≥6` term `N_b^{6+j/2}g^j` relative to `N_b³g⁴` under `N_b≤g^{−1/8}`, the ratio is `≤g^{(15j−70)/16}`, not `g^{(7j−35)/8}`; both are positive for all `j≥6`, so the conditional `O4b+` remainder `K₄'N_b³g⁴` (`a=3`) and O4c log exponent `32→20` (`4·3+2+6`) survive, conditional on `(LOC2*)` row-sum bounds plus printed `B3(a,b)` and cutoff/tail inputs. Stale `a=6/M=32` quotes should not be presented as sharp.
- **Theorem T/(SI) tests:** local Gaussian model `c_{2,k}(R)=θ+N_kR+s` with `N_k=7/20` (even), `3/20` (odd), `s=1/20`, `R_*=1` has `c_{2,k}(0)=1/20` for every `k` but `B_eff=2/5` vs `1/5` (reference `3/10`), refuting the at-`R=0` fallback; uniform-on-tube `O(1/u_k)` closeness (`(SI++)`) is the needed repair. Saturated exact-`(SI++)` model `B_0=B_L−2`, `c_2=B_0+R`, `R_*=2` has `B_eff=B_L` yet literal original-coordinate `(E1)` fails (`c_{2,k}=B_L−2^{1−k}`). Scheme coboundary shifts `c_2(0)` by `−bG` while keeping `B_eff` invariant.
- **Conditional status:** complex-B holomorphy from printed RG2 proof-body (OCR reading) and `(LOC2*)⇒(O4c)` on `(W),(H),(A),(TL),(B5')` remain `PROVED-CONDITIONAL`; `c_2^∞=B_L`, `B_eff≤B_L`/`=B_L`, actual history independence, `(SI++)`, literal `(E1)`, Smith E and mass gap remain `OPEN`.

## Reproducibility and precedence

Pure-stdlib exact checks: `research/w38_265_checks.py` (attached), 28 PASS / 0 FAIL, exact `Fraction` arithmetic. Precedence/credit: A prior report independently found the prior report Lemma 1 top-spike counterexample and the `θ=π` correction; this note adds the multiplicity≥2 repeated-angle trace counterexample and corrected criterion, the exponent-arithmetic correction, and independent exact replication of the remaining chain. Internal prior-wave results are credited as audited inputs; no external unlicensed material is used or copied. Actual 4D SU(2) Wilson status and Clay problem: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
