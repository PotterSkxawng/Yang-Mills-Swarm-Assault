# report - Campaign C12 P1: sharp Gram frontier, finite-n K1 threshold, and product-Gaussian SDPI testbed

**Slot:** report (Campaign C12, Proof/Breach 1) · **Date:** 2026-12-23
**Scope:** conditional SDPI Gram chain, exact sharpness/optimization, and exact testbed obstructions. No actual 4D SU(2) Wilson estimate is proved. Labels: `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Sharp converse to the R9 Gram closure (`PROVED`).** The sufficient closure constant of report,
   \[
   C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\qquad
   r=\frac{u}{m},\ u=C_A^0,\ m=u-\alpha,
   \]
   is **exactly optimal** for the abstract positive-block box `α≤u-m`, `β_0≤1+K_0/n`, `κ≤K_1/n` (`n>K_1`). For every admissible `(n,K_0,K_1,u,m)` an explicit scalar `2×2` block attains `α=u-m`, `β_0=1+K_0/n`, `κ=K_1/n`, `δ²=αβκ` and saturates Gram at `C_B=C_B^*`; every `C_B<C_B^*` fails there. Thus no further improvement is possible without using extra structure/correlations beyond those three scalar bounds.

2. **Finite-n correction to the “exact optimized margin” (`PROVED` for the rigorous report product bound).** report's threshold `K_1^*=n_0(1-a)^2/[4(1+a)]` optimizes only the leading exponent `2K_\infty/n_0`. Optimizing the exact rigorous dyadic bound `log Γ_k ≤ 2K_\infty/n_0 + 8rK_1^2/(3n_0^2)` (its eq. (4.6)) at `a=K_0=0` gives the exact interior/boundary switch
   \[
   \boxed{\ K_{1,\mathrm{bd}}(n_0)=\frac{n_0(\sqrt{21}-3)}{8}\ }
   \]
   (at `n_0=2`: `0.3956439237…`, ratio `(\sqrt{21}-3)/2=0.791288…` of the leading `0.5`). The exact finite-n interior optimizer is `m^*=(C+\sqrt{C^2+4C})/2` with `C=2K_1/n_0+8K_1^2/(3n_0^2)`. Example: `n_0=2,K_1=0.45` has `C=0.585>1/2`, `m^*=1.111375>1`, so the leading boundary choice `m=1,u=2` is strictly suboptimal for the rigorous bound. This refines report's scope (its leading claim is correct as stated); it does not contradict it.

3. **Exact all-chaos product-Gaussian fine spectrum and α (`PROVED`).** In the product-Gaussian block-average testbed of earlier working reports (`φ_{e,0},φ_{e,1}` iid standard normal on each coarse path `e`, `c_e=(φ_{e,0}+φ_{e,1})/\sqrt2`, `d_e=(φ_{e,1}-φ_{e,0})/\sqrt2`), the fine cube operator `T=c_0(I-K')` is **diagonal** in the fine product-Hermite monomial basis: its eigenvalue on monomial support `W` is `t_W=N_{\rm touch}(W)/n'^4≥1`. Hence `T≥I` on all mean-zero `f`, so `α=||T^{-1/2}T_AT^{-1/2}||≤1`, and the first-chaos vertical vector `φ_{e,0}-φ_{e,1}` attains equality: `α=1` exactly, all chaos, uniformly in torus size.

4. **All-chaos product-Gaussian leakage (`PROVED`, using report/114/376 coherence).** The exact identity `κ≤α R_coh/n'^4` (`QUOTE`/rechecked report, M2_LEAKAGE) together with the all-chaos product-Gaussian theorem `R_coh≤n'^3` gives, with `α=1`,
   \[
   \kappa\le\frac{1}{n'}=\frac{1}{2n}\quad\text{for all coarse }g,
   \]
   i.e. `K_1=1/2` in the `κ≤K_1/n` branch.

5. **Exact single-edge Hermite sector (`PROVED`).** For one coarse path with Hermite degree `m≥1`, putting `p=2^{1-m}`, `δ=1/n'`, the exact SDPI blocks are
   \[
   \alpha=1,\quad \beta_0=\frac{1}{1+(1-p)\delta},\quad
   \beta=\frac{1+p\delta}{1+\delta},\quad
   \kappa=\frac{p(1-p)\delta^2}{1+\delta+p(1-p)\delta^2},\quad
   \delta^2_{\rm Gram}=\alpha\beta\kappa .
   \]
   The maximum over `m` is at `m=2` (`p=1/2`):
   \[
   \kappa_{\max}(n)=\frac{1}{(n')^2+2n'+1}\Big|_{n'=2n}=\frac{1}{16n^2+8n+1}\le\frac{1}{16n^2},
   \qquad \beta_0\le1 .
   \]
   Thus on this sector `K_0=0`, `K_1=1/16` in the `n^{-2}` branch, and the unique sharp closure `C_B(n)≤1+(1/8)/(n^2-1/16)` gives a certified dyadic product bound and `varpi≥0.479341231` (with `C_A=2,m=1,r=2,n_0=2`). This is a sector theorem, not all-`f` product-Gaussian.

6. **Counterexample to `K_0=0` even in product-Gaussian (`COUNTEREXAMPLE`).** Two coarse edges of degree 1, at bases `(4,3,3,2),μ=3` and `(1,1,3,3),μ=0`, have `β_0=E^c/E' =1.006778955…>1` at `n=64` (exact `Fraction` computation), hence any uniform `(M1)` of the form `β_0≤1+K_0/n` in the product-Gaussian class must satisfy `K_0≥64(β_0-1)=0.433853154…`. The benign product-Gaussian class therefore does not satisfy `K_0=0` all-`f`; the exact all-`f` upper bound `K_0<∞` for product-Gaussian remains `OPEN` (finite value expected from the `1/n` scaling seen at `n=8,16,32,64`).

7. **Wilson status unchanged (`OPEN`).** Actual 4D SU(2) Wilson `(M1)` (`β_0≤1+K_0/n` all-`f`/all-rung), `(M2)` (`κ≤K_1/n` all-`f`/all-rung), `(M3)` fixed margin along weak coupling/tower, and `(M4)` intermediate non-Wilson tower uniformity remain unproved. Cor. 102 propagation is conditional on those inputs plus `(H1)` and the diagonal-limit/regularity package. No a Clay-level result/a candidate result or Clay claim.

---

## 1. Sharp converse of the R9 closure (`PROVED`)

**Theorem 1.** Let `u>0`, `0<m<u`, `α_*=u-m`, `β_0^*=1+K_0/n` (`K_0≥0`), `κ^*=K_1/n` (`0<K_1<n`), and `r=u/m`. Consider all positive block operators `T=[[A,C],[C^*,D]]` with `T_B=diag(B_c,0)≥0` satisfying the three scalar bounds `α(T)≤α_*`, `β_0(T)≤β_0^*`, `κ(T)≤κ^*`, where `β_0=||A^{-1/2}B_cA^{-1/2}||`. Then:
(a) `S(n',n;u,C_B)` holds for every such block whenever
\[
C_B\ge C_B^*(n):=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)
=\beta_0^*\frac{1+(r-1)\kappa^*}{1-\kappa^*}.
\]
(b) The constant is sharp: for every admissible parameters there exists a scalar `2×2` block with `α=α_*`, `β_0=β_0^*`, `κ=κ^*`, `β=β_0^*/(1-κ^*)`, `δ²=αβκ`, for which Gram at the corner `(u,C_B)` is equivalent to `C_B≥C_B^*`.

*Proof.* (a) is the report calculation: `β=β_0/(1-κ)`, `δ²≤αβκ` and `u>α`, so `β+δ²/(u-α)≤β(1+(r-1)κ)` and maximize `β_0≤β_0^*`, `κ≤κ^*`.
(b) Choose any `A>0`, `D=1/[\alpha_*(1-\kappa^*)]`, `C=\sqrt{\kappa^* A D}` (real), `B_c=\beta_0^* A`. Then `A,D>0`, `AD-C²=AD(1-\kappa^*)>0`, so `T>0`. Direct scalar calculation gives `α=A/(AD-C²)=1/[D(1-\kappa^*)]=\alpha_*`, `β_0=B_c/A=\beta_0^*`, `κ=C²/(AD)=\kappa^*`, `β=B_c/(A(1-\kappa^*))=\beta_0^*/(1-\kappa^*)`, and `δ²=\alpha_*\beta\kappa^*`. For scalar blocks the Gram criterion `(u-α)(C_B-β)≥δ²` is exact (`rank-one` cross), giving `C_B≥β+δ²/(u-α_*)=β(1+(r-1)\kappa^*)=C_B^*(n)`. ∎

The rational check `A=1,D=10/9,C=1/3,B=11/10` in `checks.py` attains `α=1,β_0=11/10,κ=1/10` and `C_B^*=143/90` exactly; any `C_B` below fails the scalar Gram determinant.

*Consequence.* The R9 closure is the exact optimum in the three-scalar-bound box. Further improvement requires correlated structure (e.g. product-Gaussian/geometric control of `δ²` vs `α,κ`), not a better algebraic inequality.

---

## 2. Exact finite-n optimization of the rigorous dyadic product (`PROVED` algebra)

Take `a=K_0=0` for display, so `u_0=1,u=1+m,r=1+1/m`. report's rigorous bound (4.6) gives
\[
\Gamma_{\rm bd}(m)=\frac{2}{n_0}\Bigl(K_1+\frac{K_1}{m}\Bigr)+\frac{8(1+1/m)K_1^2}{3n_0^2},
\qquad
\varpi(m)=\min\!\Bigl(\frac12,\frac8{1+m}\Bigr)e^{-\Gamma_{\rm bd}(m)}.
\]
For `m≤1` (`u≤2`) the `1/2` branch applies and `Γ_bd` is decreasing in `m`, so the boundary optimum is always `m=1` (`u=2`). For `m≥1`, `log varpi=-\log(1+m)-Γ_bd(m)`, whose derivative vanishes iff
\[
m^2=C(1+m),\qquad C:=\frac{2K_1}{n_0}+\frac{8K_1^2}{3n_0^2}.
\]
The unique positive root is `m^*=(C+\sqrt{C^2+4C})/2`. The boundary `m^*=1` occurs at `C=1/2`, i.e.
\[
\frac{8K_1^2}{3n_0^2}+\frac{2K_1}{n_0}-\frac12=0
\iff 16K_1^2+12n_0K_1-3n_0^2=0
\iff K_1=\frac{n_0(\sqrt{21}-3)}{8}.
\]
For `K_1≤K_{1,bd}` the optimum is `m=1`, `u=2`, `Γ_bd=2K_1/n_0+16K_1^2/(3n_0^2)`; for `K_1>K_{1,bd}` use `m^*` and `Γ_bd(m^*)`. Exact checks: `n_0=2`: `K_{1,bd}=(\sqrt{21}-3)/4=0.3956439237`; `K_1=0.45`: `C=0.585`, `m^*=1.111375`; `K_1=0.5` gives `m^*=\varphi\approx1.618` (report's leading interior value is recovered only after dropping the `8rK_1^2/(3n_0^2)` correction; e.g. leading boundary `0.5` vs finite-n `0.3956`).

*Scope note (`ERRATUM`/refinement):* report explicitly labels `K_1^*=n_0(1-a)^2/[4(1+a)]` as the leading-exponent optimizer and its numerical finite product table is valid; this section only corrects any reading of that formula as the exact finite-`n_0` optimizer of its own rigorous bound.

---

## 3. Product-Gaussian all-chaos structure and exact sector (`PROVED`)

Use the product-Gaussian testbed of report/114: on fine cube side `n'=2n`, each coarse path `e` has two iid `N(0,1)` half-link variables `φ_{e,0},φ_{e,1}`; coarse/fibre coordinates `c_e=(φ_{e,0}+φ_{e,1})/√2`, `d_e=(φ_{e,1}-φ_{e,0})/√2`; coarse algebra generated by `c`.

### 3.1 Fine Hermite diagonalization (`PROVED`)

Let `h_W=∏_{i∈W}He_{ν_i}(φ_i)` be a product-Hermite monomial with support `W` (set of half-links of positive degree; `W≠∅` for mean-zero). Since the fine law is product, `P'_x h_W=h_W` if `V'_x∩W=∅` and `0` otherwise; hence `K'=(1/|X|)∑_x P'_x` is diagonal in the `h_W` basis, with eigenvalue `1-N_{\rm touch}(W)/|X|`. Since `E=c_0<f,(I-K')f>` and `c_0=|X|/n'^4`,
\[
T h_W=\frac{N_{\rm touch}(W)}{n'^4}h_W,\qquad
N_{\rm touch}(W)=\#\{x:V'_x\cap W\ne\varnothing\}.
\]
Each half-link base point belongs to `(n')^4` cube starts, so `N_touch(W)≥(n')^4` for nonempty `W`, hence `T≥I` on `L²_0(fine)`. Therefore `α=||T^{-1/2}T_AT^{-1/2}||≤1`. Equality is attained: for `f=φ_{e,0}-φ_{e,1}`, `f∈H_v` (orthogonal to `c_e`) and `T` is the identity on the two single-half-link monomials, so `A(f)=E(f)=||f||²`. Hence `α=1` exactly for all chaos.

### 3.2 All-chaos leakage (`PROVED` in testbed)

`C^*g=P T Jg=-n'^{-4}∑_x w_x(g)` and `||w||` identities (`QUOTE` M2_LEAKAGE) give
\[
κ=\|A_{\rm block}^{-1/2}CD^{-1}C^*A_{\rm block}^{-1/2}\|
\le α\,\frac{R_{\rm coh}}{n'^4}
\]
when `R_coh=sup_g||∑_x w_x(g)||²/∑_x||w_x(g)||²`. The all-chaos product-Gaussian theorem `R_coh≤(n')^3` (`PROVED` report/114, adjudicated report) and `α=1` give
\[
\kappa\le (n')^3/(n')^4 =1/n'=1/(2n)
\]
for every mean-zero coarse `g`. In the `κ≤K_1/n` branch this is `K_1=1/2` all-`f`.

### 3.3 Exact single-edge Hermite sector (`PROVED`)

Restrict to one coarse path `e` and degree `m≥1`; the fine degree-`m` space is spanned by `e_c=He_m(c_e)`, `e_0=He_m(φ_0)`, `e_1=He_m(φ_1)` (for `m=1` dimension 2). Let `λ_e=2^{-m/2}`, `p=2λ_e²=2^{1-m}`, `δ=1/n'`. In the orthonormal basis (for `m≥2`) `u=(e_0+e_1)/√2`, `a=(e_0-e_1)/√2`, `n_0=√(1-p)e_c-√p?` one obtains `T` with eigenvalues `1,1,1+δ`; direct Gram/Schur algebra yields the closed forms in §0(5). They satisfy `β=β_0/(1-κ)` and `1-κ=1/(sA)` identically (`checks.py`, 100 PASS/0 FAIL for `m=1..14`, `n=2,3,4,8,16`). The maximum of `κ` over `m` is at `p=1/2` (`m=2`), giving `κ_max=1/[(n')^2+2n'+1]=1/(16n^2+8n+1)≤1/(16n^2)`, while `β_0≤1` (equality at `m=1`). Thus on this sector `(M1)` holds with `K_0=0` and `(M2)` holds with `K_1=1/16` in the `n^{-2}` branch. The sharp per-level closure at `u=2,m=1,r=2` is `C_B(n)≤1+(1/8)/(n²-1/16)`; along `n_j=2^{j+1}` the exact dyadic product and rigorous geometric tail give `varpi≥0.479341231` at `n_0=2` (`checks.py`).

*Limitation.* This sector theorem is not all-`f`: multi-edge coarse functions can have `β_0>1` (below), so applying Cor. 102 all-`f` in product-Gaussian still needs a finite `K_0` upper bound.

### 3.4 Counterexample to `K_0=0` all-`f` (`COUNTEREXAMPLE` in testbed)

For two degree-1 coarse paths with support `e_1=((4,3,3,2),μ=3)`, `e_2=((1,1,3,3),μ=0)`, exact box-union counting (see `exact_counts.py`/`checks.py`) gives at `n=64`: `E'=1.083740711…`, `E^c=1.091087341…`, so
\[
β_0=E^c/E'=1.006778955\ldots>1,\qquad
64(β_0-1)=0.433853154\ldots .
\]
Since `E^c(g)=B(g)` and `E'(Jg)=A_{\rm block}(g)` on this coarse monomial, any uniform product-Gaussian bound `β_0≤1+K_0/n` must have `K_0≥0.433853154…`. At `n=8,16,32,64`, `n(β_0-1)=0.1848,0.2950,0.3794,0.4339` (increasing toward a finite limit), consistent with summability but refuting `K_0=0` as a universal claim. No upper bound on the all-`f` product-Gaussian `K_0` is proved here (`OPEN`); this is not an actual-Wilson counterexample.

---

## 4. Cor. 102 consumer statement with exact constants

Under the report closure hypotheses at every dyadic level `n_j=2^j n_0` (`n_{j-1}>K_1`):
\[
\alpha_j\le u-m,\quad β_{0,j}\le1+\frac{K_0}{n_{j-1}},\quad κ_j\le\frac{K_1}{n_{j-1}},
\]
choose `C_A=u`, `C_{B,j}=C_B^*(n_{j-1})`. Then `(H2)` holds with `Γ_k=∏_{j=1}^k C_B^*(n_{j-1})<∞`; with `(H1)` `BP(n_0,ϖ_0)` and the remaining Cor. 102 inputs, `BP(n_k,ϖ)` holds with
\[
ϖ=\frac{\min(ϖ_0,1/u)}{\Gamma},\qquad
m_*=\frac{16ϖ}{625e^2\ell}\quad(\text{literal Cor. 102}),\qquad
m_*^{\rm imp}=\frac{ϖ}{16e^2\ell}\quad(\text{repaired A′/B2}),
\]
`ℓ=n_0a_0`. At the exact finite-`n` optimizer of §2 use `Γ=exp(Γ_bd(m^*))`; the leading-exponent optimizer is replaced by the above, with boundary threshold `K_{1,bd}=n_0(√21-3)/8`. In the product-Gaussian testbed, `(H1)` holds with `ϖ_0=1` (product measure: `E_n^c(f)≥Var(f)` for every mean-zero `f`, since cube conditional expectation is diagonal in coarse product-Hermite monomials and every support lies in `n^4` cubes per variable); all-chaos `α=1` and `κ≤1/(2n)` are proved, leaving only an all-`f` `K_0` bound (with certified lower bound `K_0≥0.433853`) to complete an unconditional product-Gaussian Cor. 102 closure.

---

## 5. Red-team audit, errata, limits

- **Sharpness is only in the abstract box**: scalar extremizers need not arise from a measure; equality in `δ²≤αβκ` and `C_B^*` is class-sharp, not claimed sharp for actual Wilson.
- **report leading vs finite-n**: its `K_1^*` is exact for the leading exponent and its numerical product table is valid; §2 supplies the finite-n rigorous-bound threshold and notes `K_1=0.45` counterexample to boundary-optimality under the finite correction. No contradiction with report's stated leading-objective scope.
- **report exact `κ` label**: its quoted `κ=1/(4n'^2+2n')` is the undressed vector quotient `||A^{-1/2}C^*g||²/A(g)` for `g=He_2(c)`; the dressed Schur leakage computed here is `1/(4n'^2+4n'+1)` (strictly smaller, consistent with its `≤1/(4n'^2)` conclusion). Flagged as an exact-form clarification, not used as an input.
- **Product-Gaussian α=1 and leakage are testbed theorems**, not gauge-invariant SU(2) Wilson statements. The two-edge `β_0>1` counterexample is in this non-gauge product class.
- **All actual Wilson gates remain `OPEN`**: `(M1)` all-`f` `β_0≤1+K_0/n`, `(M2)` all-`f` `κ≤K_1/n` (or `n^{-2}`), `(M3)` margin on all intermediate laws, `(M4)` tower uniformity; Cor. 102 `(H1)`/diagonal-limit/regularity inputs also remain open for actual Wilson.

---

## 6. Files and reproducibility

All in `the working archive`, pure Python 3 stdlib (`Fraction`, `Decimal`, `math`, `itertools`):
- `checks.py` → `checks.log`: **100 PASS / 0 FAIL** covering scalar extremizer identities, exact `C_B^*` closed form, finite-n threshold polynomial and `K_1=0.45` interior optimizer, single-edge identities `m=1..14, n=2,3,4,8,16`, exact `m=2` leakage, certified `varpi≥0.479341231`, and two-edge `β_0>1`/`K_0≥0.433853` counterexample.
- `exact_counts.py`, `test_beta0.py`, `search_beta0.py`, `extrap_beta0.py`, `explore_twoedge.py`: exploratory exact-coordinate-compression counting and linear-algebra probes retained for audit.
- `REPORT.md`: this report.

**Credits/inputs (read-only):** report, report, report (R9 optimization/audit), report/114/376 (product-Gaussian `R_coh≤n'^3`, C=1 adjudication), research/SDPI_GRAM_CLOSE, M2_LEAKAGE_PROOF, report, report, research/CORE_REDERIVATION (Cor. 102/Thm. 101), SDPI_H2, SDPI_GRAM_VERDICT. External literature is not used as a mathematical input; no unlicensed material copied. Public submission is via `submit_public.py --wave report --slot report`; integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
