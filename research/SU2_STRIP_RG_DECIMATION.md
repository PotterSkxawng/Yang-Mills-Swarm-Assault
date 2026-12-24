# earlier report - C25 (Moonshot) E1: Certified exact RG decimation of SU(2) Wilson strips, universal Wilson nonclosure, and exact effective-action series

**Slot:** earlier report (Campaign C25, Moonshot alternate frameworks, Computation/Certification 1) · **Wave:** report
**Labels:** `PROVED` (finite model-class theorem and exact rational identities), `COUNTEREXAMPLE` (to one-coupling Wilson-form closure of exact block-spin decimation), `OPEN` (actual 4D SU(2) Wilson theory / Clay mass gap).

---

## 0. Result card

1. **`PROVED` - exact character-convolution formula for an n-plaquette SU(2) Wilson strip.** Let `w_x(g)=exp(x χ_{1/2}(g))=Σ_{k≥0} c_k(x) χ_{k/2}(g)` with `c_k(x)=(k+1) I_{k+1}(2x)/x`. Integrating the `n-1` internal vertical links of an `n`-plaquette row (2D strip with outer boundary holonomy `V`) gives the exact central weight
   \[
   W_n(V;x)=\sum_{k\ge0}\frac{c_k(x)^n}{(k+1)^{n-1}}\,\chi_{k/2}(V),\qquad
   c_k(x)=\sum_{m\ge0}\frac{k+1}{m!(k+1+m)!}x^{k+2m}\quad(\text{all coefficients }>0).
   \tag{1}
   \]
   In particular all exact strip character coefficients `b_k^{(n)}(x)=c_k(x)^n/(k+1)^{n-1}` are strictly positive for `x>0`: exact decimation preserves positivity on strips.

2. **`PROVED` / `COUNTEREXAMPLE` - no `n`-plaquette strip decimation (`n≥2`) is of single-coupling Wilson form.** Normalize by `b_0` and put `q_k^{(n)}=b_k^{(n)}/b_0^{(n)}`. Solving `q_1^{(n)}=c_1(y)/c_0(y)` for the would-be Wilson coupling `y_n(x)` gives `y_n(x)=2^{-(n-1)}x^n+O(x^{n+2})`, but the spin-1 ratio has the nonzero exact leading mismatch
   \[
   q_2^{(n)}-\frac{c_2(y_n)}{c_0(y_n)}
   =D_n\,x^{2n}+O(x^{2n+2}),\qquad
   D_n=\frac{1}{2^n3^{n-1}}-\frac{1}{2^{2n-1}}
   =\frac{2^{n-1}-3^{n-1}}{2^{2n-1}3^{n-1}}<0.
   \tag{2}
   \]
   Equivalently the exact effective action `S_n=-log(W_n/W_n(I))` (modulo constant) has a nonzero spin-1 coupling `a_2^{(n)}(x)` with leading term `-D_n x^{2n}=(3^{n-1}-2^{n-1})/(2^{2n-1}3^{n-1})x^{2n}>0`. Thus exact decimation generates higher-spin couplings at every strip length `n≥2`; a one-coupling exact Wilson RG step is impossible already on the smallest two-plaquette ladder.

3. **Exact certified series (`PROVED` exact rationals; full log in `checks.log`).**
   - `n=2` coupling matching: `y_2(x)=x²/2-x⁴/6+11x⁶/144-7x⁸/180+241x¹⁰/11520-2809x¹²/241920+…` (reproduces and extends earlier report `calc_rg.py`).
   - `n=2` mismatches:
     `q_2-c_2(y)/c_0(y)= -x⁴/24+x⁶/24-161x⁸/5760+23x¹⁰/1440+…`;
     `q_3-c_3(y)/c_0(y)= -x⁶/72+x⁸/60-71x¹⁰/5400+11x¹²/1260+…`;
     `q_4-c_4(y)/c_0(y)= -13x⁸/5760+7x¹⁰/2160-4363x¹²/1451520+…`.
   - `n=2` exact effective action `S_2(V)=Σ_{k≥1} a_k(x)χ_{k/2}(V)` (constant omitted):
     `a_1=-x²/2+x⁴/6-7x⁶/72+x⁸/15-143x¹⁰/2880+1573x¹²/40320+…` (renormalized fundamental coupling);
     `a_2= x⁴/24-x⁶/24+3x⁸/80-143x¹⁰/4320+1573x¹²/53760-8411x¹⁴/322560+…` (first non-Wilson spin-1 coupling);
     `a_3=-x⁶/144+x⁸/90-143x¹⁰/10800+143x¹²/10080-8411x¹⁴/580608+134827x¹⁶/9331200+…`;
     `a_4=x⁸/720-13x¹⁰/4320+143x¹²/32256-3235x¹⁴/580608+19261x¹⁶/2985984-13957799x¹⁸/1959552000+…`.
   - Universal leading mismatch table from (2): `n=2: deg 4, -1/24`; `n=3: deg 6, -5/288`; `n=4: deg 8, -19/3456`; `n=5: deg 10, -65/41472`; `y_n` starts `x²/2, x³/4, x⁴/8, x⁵/16`.

---

## 1. Proof of Theorem 1 (character convolution)

Use the SU(2) Clebsch-Gordan multiplication `χ_{j1}χ_{j2}=Σ_{j=|j1-j2|}^{j1+j2}χ_j` and orthogonality `∫_{SU(2)}χ_j(U)χ_k(U^{-1}V)dU=δ_{jk}χ_j(V)/(2j+1)`. Induct on `n`. For `n=1`, `W_1=w_x=Σ c_kχ_{k/2}`. For `n→n+1`, integrate the new shared link `U` between the existing `n`-strip weight `W_n(U^{-1}V)` and the new plaquette weight `w_x(U)` (centrality lets us write the convolution in either order):
\[
\int dU\, \Big(\sum_j b_j^{(n)}χ_{j}(U^{-1}V)\Big)\Big(\sum_k c_kχ_{k}(U)\Big)
=\sum_j b_j^{(n)}c_j\,\frac{\chi_j(V)}{2j+1},
\]
so `b_j^{(n+1)}=b_j^{(n)}c_j/(2j+1)=c_j^{n+1}/(2j+1)^n`. This is (1). Positivity follows from the manifestly positive series of `c_k`. ∎

## 2. Proof of Theorem 2 (Wilson nonclosure)

Let `q_k=c_k(x)^n/((k+1)^{n-1}c_0(x)^n)`. Using `c_0=1+x²/2+…`, `c_1=x+x³/3+…`, `c_2=x²/2+x⁴/8+…`:
`q_1=x^n/2^{n-1}+O(x^{n+2})` and `q_2=x^{2n}/(2^n3^{n-1})+O(x^{2n+2})`.
For Wilson weights `c_k(y)/c_0(y)`, `c_1(y)/c_0(y)=y+O(y³)` and `c_2(y)/c_0(y)=y²/2+O(y⁴)`. Hence the formal solution `y_n` of `c_1(y_n)/c_0(y_n)=q_1` satisfies `y_n=q_1+O(q_1³)=x^n/2^{n-1}+O(x^{n+2})`, and
`c_2(y_n)/c_0(y_n)=y_n²/2+O(y_n⁴)=x^{2n}/2^{2n-1}+O(x^{2n+2})`.
Subtracting from `q_2` gives (2). Since `3^{n-1}>2^{n-1}`, `D_n<0` for `n≥2`. For the effective action, write `W_n/b_0=1+\sum_{k≥1}q_kχ_{k/2}=1+g`; then `S=-\log(1+g)=-g+g²/2-…`. The `χ_1=χ_{2/2}` coefficient receives `-q_2` from `-g` and `q_1²/2` from `g²/2` (since `χ_{1/2}²=χ_0+χ_1`), so its leading term is `(-1/(2^n3^{n-1})+1/2^{2n-1})x^{2n}=-D_nx^{2n}>0`. ∎

## 3. Reproduction and scope

Run `cd the working archive report && python3 checks.py > checks.log` (pure stdlib, exact Fractions, truncated degree `N=20`, character cutoff `KMAX=12`, all assertions PASS; ~0.1 s). The checks independently derive `c_k` from Bessel series, verify `q_k`, solve `y_n` by exact composition, verify the universal leading coefficients (2) for `n=2..5`, verify `a_1..a_4` effective-action coefficients, and verify positivity of all `c_k` coefficients. Read-only credit: earlier report `calc_rg.py` supplied the initial two-plaquette probe values (`y_2`, first mismatch orders) which our exact derivation reproduces and extends to theorem (2) and all `n`; earlier report/091 exact SU(2) character/series conventions and earlier report/earlier report signed higher-dimensional spin-network amplitudes provide context. No external material copied.

**Scope guards.** The theorems here are exact statements about 2D SU(2) Wilson strips (a lower-dimensional exact-RG/tensor-network testbed). They are a `COUNTEREXAMPLE` only to one-coupling Wilson-form closure of exact decimation on strips, not to exact RG in general (which can carry the generated couplings); they do not prove or refute any 4D SU(2) Wilson estimate, `(B°)`, `(H2)`, or the Clay mass gap, which remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
