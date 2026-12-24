# Exact Borel-Stokes Jet through `u² log u` and Nonlinear Descendant Stokes Coefficients on the Corrected Spin-Network Series

## Integrator card

- **One-line public summary:** The exact `u² log u` coefficient and the lateral Stokes jump through `β⁻²` are computed for three nonlinear descendants of the corrected cost≤16 spin-network activity, with a new exact `Q₂(Φ(G))` composition rule and a no-cancellation decision for the truncated Stokes prefactor.
- **Claims and labels:**
  - `PROVED` (exact rational Borel algebra): the product-rule composition identity
    `Q₂(Φ(G)) = Φ'(G₀)Q₂ − Φ''(G₀)Q₁G₁ + 2Φ''(G₀)Q₀G₂ + Φ'''(G₀)Q₀G₁²`
    for jets `Bf(t)=analytic+Σ A_N u^N log u`, `Q_N=πA_N`, `u=1−t/2`; verified against direct truncated power-series composition and generic exact jets.
  - `PROVED-CONDITIONAL` (exact rational arithmetic on the corrected connected-odd monomial inventory; β¹⁰/β¹² exhaustive, β¹⁴/β¹⁶ carry the stated connected-odd-support residual caveat): exact corrected cost≤16 and corrected-partial cost≤18 descendant jets `(Q₀,Q₁,Q₂)` and lateral Stokes coefficients through `O(β⁻²)` for `log(1+G)`, `G/(1+G)`, and `2G/(1+G)²`; all three Stokes coefficients share a common sign and the truncated quadratic prefactor has no real root (no cancellation through second order).
  - `OPEN`: complete corrected cost≤18 jet (missing cost-18 even-spin insertions not enumerated here); all-area/all-spin Borel cancellation; legal-torus `2∈V_crit`; closed-support positivity; actual 4D SU(2) Wilson existence, `(H2)`, `O4c`, or mass gap.
- **Scope:** exact finite strong-coupling spin-network series and formal Borel-Stokes algebra on the `8⁴` torus; **not** an actual 4D SU(2) Wilson theorem.
- **Key constants:** corrected cost≤16 `G₀=342,938`, `G₁=−8,234,652`, `G₂=94,982,406`; `(Q₀,Q₁,Q₂)=(−10,477,264, −457,158,936, −4,768,567,617)`; corrected-partial cost≤18 `G₀=1,000,234`, `G₁=−25,981,644`, `G₂=325,693,302`, `(Q₀,Q₁,Q₂)=(−34,139,920, −1,628,460,408, −18,677,772,597)`; exact descendant values in §3.
- **Files:** `checks.py` (pure-stdlib exact `Fraction` computation and audits) → `checks.log` (44 PASS / 0 FAIL); `REPORT.md`.
- **Opening exploited:** the corrected connected-odd cost≤16/partial-cost≤18 Borel jets and the missing even-spin counterexample; prior descendant tables stopped at `u log u` and the old-support series is superseded.
- **Ledger item moved:** C17-L2 (nonlinear `u² log u`/second-order Stokes jump and no-cancellation decision on the corrected series), with consumer relevance to C17-L7 and errata to old-support descendant constants.

---

## 1. Setting and exact product rule

Use `z=1/β`, `u=1−t/2`, and near `t=2`
\[
\mathcal B f(t)=\text{analytic}+\sum_{N\ge 0}A_N u^N\log u+\cdots,\qquad Q_N:=\pi A_N\in\mathbb Q,\qquad a_m:=\text{coeff. of }u^m\text{ in analytic part}.
\]
With `ρ_{n/2}=(n+1)S_{n+1}/S_1`, exact hypergeometric logarithms give `Q_N(S_ν)=(-1)^{ν+1}(ν+½)_N(½−ν)_N/(N!)²` and the all-order product rule
\[
Q_N^{fg}=\frac1{N!}\sum_{n+m=N}(-1)^m2^m n!\bigl(Q_n^f a_m^g+Q_n^g a_m^f\bigr).
\]
For `N=0,1,2` this is
\[
\begin{aligned}
Q_0^{fg}&=Q_0^f a_0^g+Q_0^g a_0^f,\\
Q_1^{fg}&=Q_1^f a_0^g+Q_1^g a_0^f-2(Q_0^f a_1^g+Q_0^g a_1^f),\\
Q_2^{fg}&=Q_2^f a_0^g+Q_2^g a_0^f-(Q_1^f a_1^g+Q_1^g a_1^f)+2(Q_0^f a_2^g+Q_0^g a_2^f).
\end{aligned}
\tag{1}
\]
The code reimplements these rules from definitions and reproduces the old-support cost≤16/18 jets and the missing even-spin shift exactly.

## 2. New composition rule through `u² log u`

**Proposition (`PROVED`).** Let `G(z)=G₀+G₁z+⋯` have a Borel jet as above with analytic coefficients `a₀=G₀`, `a₁=G₁`, `a₂=G₂`, and let `Φ` be analytic at `G₀` with `p=Φ'(G₀)`, `q=Φ''(G₀)`, `r=Φ'''(G₀)`. Then
\[
Q_0(\Phi(G))=p\,Q_0,\qquad Q_1(\Phi(G))=p\,Q_1-2q\,Q_0G_1,
\tag{2}
\]
\[
\boxed{\,Q_2(\Phi(G))=p\,Q_2-q\,Q_1G_1+2q\,Q_0G_2+r\,Q_0G_1^2\,}.
\tag{3}
\]
The first two formulas recover the inherited composition rule.

**Proof.** Put `H=G−G₀`, so `a₀^H=0`, `a₁^H=G₁`, `a₂^H=G₂`, and `Q_i^H=Q_i`. Applying (1) to `H²` gives `Q₀(H²)=Q₁(H²)=0`, `Q₁(H²)=−4Q₀G₁`, `Q₂(H²)=−2Q₁G₁+4Q₀G₂`; to `H³` gives `Q₀(H³)=Q₁(H³)=0`, `Q₂(H³)=6Q₀G₁²`; and inductively `Q₂(H^m)=0` for `m≥4` because `H^m` has `a₀=a₁=Q₀=Q₁=0`. Expanding `Φ(G)=Φ(G₀)+pH+(q/2)H²+(r/6)H³+⋯` yields (3). ∎

`checks.py` verifies (2)-(3) both by direct truncated jet composition for all six descendant cases and for generic exact jets with independent rational seeds. The previously unavailable analytic `u²` coefficients are exact integers:
\[
G_2^{(\le16)}=94\,982\,406,\qquad G_2^{(\le18,\mathrm{partial})}=325\,693\,302.
\]

## 3. Exact descendant jets and Stokes jumps through `β⁻²`

The corrected connected-odd monomial sums through cost 16 (old boundary-support terms plus the nine missing even-spin monomials; costs 10/14/16) and the known old-support area-18 all-half term `41081/16384` give the baseline jets
\[
\begin{array}{c|ccc|ccc}
 &Q_0&Q_1&Q_2&G_0&G_1&G_2\\ \hline
\text{corrected }\le16&-10\,477\,264&-457\,158\,936&-4\,768\,567\,617&342\,938&-8\,234\,652&94\,982\,406\\
\text{corrected partial }\le18&-34\,139\,920&-1\,628\,460\,408&-18\,677\,772\,597&1\,000\,234&-25\,981\,644&325\,693\,302
\end{array}
\]
(the partial≤18 row omits only the unenumerated cost-18 missing even-spin insertions). With `C_Φ=Q₀/π`, `E_Φ=Q₁/π`, `F_Φ=Q₂/π`, the lateral jump across the positive cut is
\[
\Delta\Phi(\beta)=\frac1z\int_2^\infty e^{-t/z}\operatorname{Disc}\mathcal B\Phi(t)\,dt
=2\pi i\,e^{-2\beta}\Bigl[C_\Phi-\frac{E_\Phi}{2\beta}+\frac{F_\Phi}{2\beta^2}+O(\beta^{-3})\Bigr].
\tag{4}
\]
Equivalently `ΔΦ/(2i e^{-2β})=Q₀−Q₁/(2β)+Q₂/(2β²)+O(β⁻³)`.

Exact results (`x=1/β`; the three coefficients are `[Q₀, −Q₁/2, Q₂/2]` in the bracket of (4), with `1/π` factored into `π`):

| series | `Φ(G)` | `Q₀` | `Q₁` | `Q₂` |
|---|---|---|---|---|
| corrected ≤16 | `log(1+G)` | `−10,477,264/342,939` | `5,258,539,183,784/39,202,385,907` | `−907,663,749,678,649,201/4,481,342,340,186,891` |
| corrected ≤16 | `G/(1+G)` | `−10,477,264/117,607,157,721` | `62,776,287,818,536/13,444,027,020,560,673` | `−97,381,799,461,157,449,297/1,536,827,060,801,352,212,649` |
| corrected ≤16 | `2G/(1+G)²` | `7,186,082,968,736/40,332,081,061,682,019` | `−14,352,131,186,752,007,152/1,536,827,060,801,352,212,649` | `22,263,542,302,962,428,084,498,374/175,679,311,801,384,975,484,545,137` |
| corrected partial ≤18 | `log(1+G)` | `−6,827,984/200,047` | `29,035,879,812,216/200,094,011,045` | `−43,007,819,433,730,608,009/200,141,033,137,595,575` |
| corrected partial ≤18 | `G/(1+G)` | `−6,827,984/200,094,011,045` | `383,840,378,863,608/200,141,033,137,595,575` | `−5,567,109,386,498,949,530,601/200,188,066,280,382,909,960,125` |
| corrected partial ≤18 | `2G/(1+G)²` | `13,659,149,840,544/200,141,033,137,595,575` | `−153,571,641,625,154,047,152/40,037,613,256,076,581,992,025` | `11,136,754,075,949,003,504,388,975,906/200,235,110,475,958,799,943,965,629,375` |

The `Q₀,Q₁` entries reproduce the inherited exact descendant fractions for the corrected-partial≤18 series; `Q₂` is new. For the corrected≤16 series the leading Stokes magnitudes are `2|Q₀|=20,954,528/342,939` for `log` and `G/(1+G)`, and `14,372,165,937,472/40,332,081,061,682,019` for the variance model.

### No-cancellation decision through `β⁻²`

For every one of the six rows, the quadratic prefactor `p(x)=Q₀−(Q₁/2)x+(Q₂/2)x²` has negative discriminant and same-sign leading/constant terms:

- `log(1+G)` and `G/(1+G)`: `Q₀<0`, `Q₁>0`, `Q₂<0`, so `Q₀`, `−Q₁/2`, `Q₂/2` are all strictly negative; `p(x)<0` for every real `x`.
- `2G/(1+G)²`: `Q₀>0`, `Q₁<0`, `Q₂>0`, so all three Stokes coefficients are strictly positive; `p(x)>0` for every real `x`.

Thus the truncated second-order Stokes prefactor never vanishes or changes sign on `β>0` for any of the three descendants, on either the corrected≤16 or corrected-partial≤18 series. This sharpens the previous leading-sign statement: the correction through `β⁻²` is sign-aligned, not alternating.

## 4. Ledger status and scope

- **C17-L2:** advances from corrected-linear-only jet/log decision to the exact nonlinear `u² log u` composition rule and second-order Stokes coefficients for the three descendants, with exact no-cancellation proof for the truncated prefactor. The complete cost≤18 linear/nonlinear jet remains `OPEN` only because cost-18 missing even-spin insertions are not enumerated; all known corrections are sign-aligned.
- **C17-L7:** the H2-type descendant models acquire exact second-order Stokes constants; they remain finite formal Borel-algebra statements, not actual-Wilson `(H2)` statements.
- **Errata:** old-support cost≤18 descendant `Q₀,Q₁` tables and the old-support Stokes ratio are superseded; any consumer still using them must switch to the corrected-partial values above.
- **Scope guard:** exact finite strong-coupling graph/spin-network algebra on the `8⁴` torus. No actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `O4c`, or legal-torus bifurcation conclusion is claimed.

## 5. Reproducibility and credits

Run `python3 checks.py` (pure Python 3 stdlib, exact `Fraction`, <2 s). `checks.log` records **44 PASS / 0 FAIL**: rho-jet product rules; old-support cost≤16/18 reproduction; missing even-spin jet shift; corrected≤16 and corrected-partial≤18 `Q₀..Q₃,G₀,G₁` assertions; new `G₂`; closed-form-vs-direct composition for all six cases; twelve generic exact-jet identity seeds; inherited descendant fractions; sign/discriminant certificates; and a 19-mutation corruption suite with 0 escapes. Read-only credits: preceding independent support/amplitude enumeration and missing even-spin counterexample, exact Borel product-rule lineage, corrected-partial jet audit, and linear Stokes certificate. No external unlicensed material copied.

**Final labels:** `PROVED` for the exact `Q₂` composition identity and sign/discriminant algebra; `PROVED-CONDITIONAL` for the corrected connected-odd series-derived descendant jets and Stokes coefficients (exact rational arithmetic conditional on the stated connected-odd-support enumeration caveat at cost≥14); `OPEN` for complete cost≤18 corrected jet, all-order Borel cancellation, legal-torus general membership, closed-support positivity, and every actual 4D SU(2) Wilson statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
