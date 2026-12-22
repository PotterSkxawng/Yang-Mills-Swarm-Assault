# BOREL_WORLDSHEET - higher-spin/area and multi-plaquette contributions to the `t=2` Borel branch, and the full-H2 obstruction

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Higher-spin closure theorem (`PROVED`, formal Borel algebra).** Let `R_j(z)=I_{2j+1}(1/z)/I_1(1/z)=S_{2j+1}(z)/S_1(z)`, so `R_j(0)=1`. Its leading `t=2` log coefficient depends only on parity of `2j`:
   \[
   C(R_j)=\lim_{k\to\infty}\Bigl(-k2^k\frac{[z^k]R_j}{k!}\Bigr)=\frac{(-1)^{2j}-1}{\pi}
   =\begin{cases}-2/\pi,&2j\ \text{odd (half-integer spin)},\\ 0,&2j\ \text{even (integer spin)}.\end{cases}
   \]
   More generally, for any rational `Φ({R_j})` analytic at all `R_j=1`,
   \[
   C_\Phi=-\frac{2}{\pi}\sum_{j:\,2j\ \text{odd}}\frac{\partial\Phi}{\partial R_j}\Big|_{\{R_j=1\}}, \qquad
   \mathcal B\Phi(t)=C_\Phi\log(1-t/2)+\text{analytic}.
   \tag{1}
   \]
   For Wilson character ratios `r_j=(2j+1)R_j`, any monomial `∏ r_j^{m_j}` has
   `C=-(2/π)(∏(2j+1)^{m_j})∑_{2j\ odd}m_j`. This exactly reproduces the `4D_SERIES_HIGHER.md` mixed-spin Cases A/B: unscaled `-93312/π`, `-917504/π`; scaled by `10/81`, `3/256`: `-11520/π`, `-10752/π` (`QUOTE` `4D_SERIES_HIGHER.md` tables; `PROVED` closure; reproduced in `checks_output.txt` §C). All leading coefficients computed through cost 16 have the **same negative sign**.

2. **Integer spins cancel only the leading log, not the `t=2` branch (`PROVED`).** For every integer `j≥1`, the `u log u` (`u=1-t/2`, equivalently `(t-2)log(1-t/2)`) coefficient of `R_j` is
   \[
   E_u(R_j)=-\frac{8j(j+1)}{\pi}\ne0,\qquad E_u(R_j)=+\frac{3}{\pi}\quad(2j\ \text{odd}),
   \tag{2}
   \]
   derived from the zero-balanced hypergeometric expansion and the product rule (§1). Thus `Q=I_3/I_1` has `C=0`, `E_u=-16/π`; `rho_1=3Q` has `E_u=-48/π`; `rho_1^6` has `E_u=-69984/π` (`PROVED` algebra; `NUMERICAL` slow-convergence checks in §C/checks). Integer-spin factors can hide the leading log but cannot move the Borel radius above 2.

3. **Higher-area corrections (`QUOTE` `4D_SERIES_HIGHER.md` working tables; `PROVED` arithmetic conditional on those counts).** the corrected higher-order spin-network enumeration in `4D_SERIES_HIGHER.md` gives (bulk `L≥6`, no wrapping):
   | area `A` | supports | amplitude sum | `c_R` in `c_R R^A` | `C_A=-2A c_R/π` |
   |---:|---:|---:|---:|---:|
   | 4 | 1 | `1/8` | `2` | `-16/π` |
   | 8 | 16 | `1/8` | `32` | `-512/π` |
   | 10 | 96 | `21/32` | `672` | `-13440/π` |
   | 12 | 308 | `77/512` | `616` | `-14784/π` |
   | 14 | 3424 | `89/64` | `22784` | `-637952/π` |
   Cumulative through area 14: `C_num=-666704` (`C=-666704/π`). On the `4^4` torus area 12 has 309 supports (`c_R=1233/2`, `C_num=-14796`), area 14 has 3408 supports (`c_R=22656`, `C_num=-634368`), cumulative `-663132/π`. Adding mixed cost-16 Cases A+B (`-22272/π`) gives `-688976/π` bulk and `-685404/π` on `4^4`; lateral ambiguity `2|C_num|e^{-2β}=1,377,952 e^{-2β}` (bulk) or `1,370,808 e^{-2β}` (`4^4`) up to `1+O(β^{-1})`. **Audit flag:** these corrected tables supersede the numbers `2,32,224` used in `BOREL_CANCELLATION.md` (`area 10` coefficient changes `224→672`; `4D_SERIES_HIGHER.md` records old-vs-new evaluator discrepancies `8/308` at area 12 and `288/3424` at area 14 and support-count changes at area 10). The enumeration itself is `QUOTE` `4D_SERIES_HIGHER.md` working data, not re-enumerated here; the counts are quoted from that report.

4. **Multi-plaquette connected subtraction (`PROVED` algebra + `NUMERICAL`).** For translation-related plaquettes with unnormalized denominator `Z`, single moments `N_1,N_2`, and joint numerator `N_{12}`, the connected correlator is `C_{12}=N_{12}/Z-N_1N_2/Z^2`; its leading log is `C(C_{12})=-(2/π)D(N_{12}^{\rm conn}/Z)|_1` with `D=∑_{2j\ odd}∂_{R_j}`, where `N_{12}^{\rm conn}=N_{12}-N_1N_2/Z`; the disconnected `t=2` branch cancels **identically** in the subtraction, leaving the connected excess. In an explicit two-plaquette indicator model with partition `Z=1+2g+(1+δ)g²` (`g=λG_bulk` built from the corrected area≤14 polynomial, `λ=1/G(1)`), `Cov=δg²/Z²` has nonzero leading log: for `δ=1`, `C=666704/(1506625π)=0.14085687` (opposite sign to the unnormalized `-666704/π`, because of normalization saturation); the two-plaquette variance at `δ=1` has `C=6000336/(1506625π)=1.26771179`. For `δ=0` (independent plaquettes, `λ` unit activity) the variance `2g/(1+g)²` has derivative zero at `R=1` (`C=0`) but the branch persists at `(t-2)log` (numerically `E_k→0`, `kE_k≈8.18` at `k=90` for the `R^4` truncation); `phi(Q)=Q²/(1+Q²)` likewise has `C=0` with `kE_k→-8/π=-2.5465`. Explicit `COUNTEREXAMPLE` to "multi-plaquette/variance/normalization cancels `t=2`": it can cancel the *leading* log only by a non-generic derivative condition, and the branch survives at higher order. Model details are in §4; these are finite-support models, not a 4D two-plaquette graph enumeration.

5. **Full H2 forms: no unconditional cancellation or persistence proved (`PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS`).** Finite-support H2-type objects inherit (1)-(2): persistence unless the exact derivative combination vanishes; even then higher-order branch persists generically. For the exact finite-torus H2 forms, `BOREL_CANCELLATION.md`'s conditional theorem remains the sharp statement: cancellation at `t=2` holds under (C1) no singularity of each pushforward density `ρ_h` at `a=2` (no relevant complex critical value at action 2) and (C2) no lower singularities convolve to 2 in products/ratios/logs/variances. New data sharpen the obstruction: every enumerated graph/mixed contribution through area 14 / cost 16 has the same negative log coefficient, so no cancellation occurs in that range, but the all-area/spin character sum is nonuniform at weak coupling (`R_j(β)→1`), tail signs are unproved, and complex critical values at `a=2`, convolution coincidences, and zero-mode/log sectors remain open. Real `{0,π}` cube-parity saddles start at action 12 and abelian flux at `≈19.74` (`QUOTE`/`PROVED` in `BOREL_SADDLES.md`); neither produces a real saddle at 2. **Bottom line:** the `t=2` branch persists in every finite-support/higher-spin/area/multi-plaquette object computed here; in the full 4D H2 forms it is conditional on excluding/producing an `a=2` complex critical value (or lower-singularity convolution), and the all-order tail cancellation is not proved.

---

## 1. Conventions, hypergeometric singular coefficients, and product/ratio rules

Use the conventions of `BOREL_CANCELLATION.md`: `z=1/β`, `c_n=2I_{n+1}/β`, `ν=n+1`,
\[
S_\nu(z)\sim\sum_{k\ge0}b_k^{(\nu)}z^k,\qquad
b_k^{(\nu)}=\frac{(\nu+\tfrac12)_k(\tfrac12-\nu)_k}{k!\,2^k},
\]
so `I_m(β)` after factoring `e^β/\sqrt{2πβ}` is `S_m(z)` (`m=ν`). The exact Borel transform (`QUOTE` `4D_SERIES_HIGHER.md`)
\[
\mathcal B S_\nu(t)={}_2F_1\!\Bigl(\nu+\tfrac12,\tfrac12-\nu;1;\frac t2\Bigr)
\tag{3}
\]
is zero-balanced and has the standard expansion at `u:=1-t/2→0` (DLMF/zero-balanced hypergeometric; `PROVED` algebra):
\[
\mathcal B S_\nu(t)=C_\nu\log u+D_\nu\,u\log u+O(u^2\log u),\qquad
C_\nu=\frac{(-1)^{\nu+1}}{\pi},\qquad
D_\nu=-(\nu^2-\tfrac14)\,C_\nu .
\tag{4}
\]
Check: `ν=1` gives `C_1=+1/π`, `D_1=-3/(4π)`; `ν=2` gives `C_2=-1/π`, `D_2=+15/(4π)`; both match direct expansion of `_2F1`.

For formal series `f,g` with `Bf(t)=C_f\log u+E_f\,u\log u+…` (`f_0=Bf(0)=f(0)`, `f_1=[z]f`), the Borel product formula `B(fg)=d/dt∫_0^t Bf(s)Bg(t-s)ds` gives the exact endpoint rules (`PROVED` formal algebra; also checked by series coefficient asymptotics):
\[
C_{fg}=f_0C_g+g_0C_f,\qquad
E_{fg}=f_0E_g+g_0E_f-2C_gf_1-2C_fg_1. \tag{5}
\]
In particular `E_{fg}=f_0E_g+g_0E_f` when both leading logs vanish (`C_f=C_g=0`). For a ratio `h=f/g` (`g_0=1`), `C_h=C_f-C_g`.

**Derivation of (2) (`PROVED`).** Write `R_j=S_{\nu}/S_1` with `ν=2j+1`, so `(R_j)_1=b_1^{(\nu)}-b_1^{(1)}=-(ν²-1)/2` and `(S_1)_1=-3/8`. From `R_j S_1=S_\nu` and (5):
\[
E_{R_j}=D_\nu-D_1+2C_1(R_j)_1+2C_{R_j}(S_1)_1.
\]
If `ν` is odd (integer `j`): `C_\nu=C_1=+1/π`, `C_{R_j}=0`, `D_\nu-D_1=-(ν²-1)/π`, so `E_{R_j}=-(ν²-1)/π-(ν²-1)/π=-2(ν²-1)/π=-8j(j+1)/π`.
If `ν` is even (half-integer `j`): `C_\nu=-1/π`, `C_{R_j}=-2/π`, `D_\nu-D_1=(ν²+1/2)/π`, and `2C_1(R_j)_1+2C_{R_j}(S_1)_1=-(ν²-1)/π+3/(2π)`, summing to `3/π`. The algebra is asserted in `borel_worldsheet_checks.py` §B for `j=1/2,1,3/2,2,5/2`. ∎

**Consequence (`PROVED`).** Every `R_j` has Borel radius exactly 2; integer `j` has zero leading log but nonzero `E_u`, proving the branch at `t=2` persists beyond leading order. Products/ratios preserve singularity location at 2 (endpoint convolution cannot create a singularity inside `|t|<2`); hence no higher-spin/area term introduces a Borel singularity at `t<2`.

---

## 2. Higher-spin/area contributions to the `t=2` log coefficient

### 2.1 Multi-spin derivative rule (`PROVED`)

By induction using (5) on monomials and rational functions (partial fractions/Taylor expansion at `R_j=1`), for any rational `Φ({R_j})` analytic at `1`:
\[
C_\Phi=\sum_j C(R_j)\frac{\partial\Phi}{\partial R_j}\Big|_{\{1\}}
=-\frac{2}{\pi}\sum_{j:2j\ \text{odd}}\partial_{R_j}\Phi(1). \tag{6}
\]
For `Φ=∏_j r_j^{m_j}` with `r_j=(2j+1)R_j`:
\[
C_\Phi=-\frac{2}{\pi}\Bigl(\prod_j(2j+1)^{m_j}\Bigr)\sum_{j:2j\ \text{odd}}m_j . \tag{7}
\]
The derivative rule is checked with exact multivariate jets in `borel_worldsheet_checks.py` §E for the two mixed monomials.

### 2.2 Mixed-spin cases A and B (`QUOTE` `4D_SERIES_HIGHER.md`, `PROVED` closure + `NUMERICAL` check)

The current mixed-scan table (`table_mixed_coeffs.csv`, `table_mixed_borel.csv`) gives two cost-16 mixed-spin structures:
- **Case A:** 80 supports, amplitude sum `80×(1/648)=10/81`, monomial `rho_{1/2}^4 rho_1^6`. Here `rho_{1/2}=2R` has `C=-4/π` and value `2` at 0; `rho_1=3Q` has `C=0` and value `3` at 0. Formula (7): `C_un=-(2/π)·(2^4·3^6)·4=-93312/π`; scaled: `(10/81)(-93312/π)=-11520/π` (`E_lim=11520/π=3666.9298888`).
- **Case B:** 24 supports, amplitude sum `24×(1/2048)=3/256`, monomial `rho_{1/2}^{13} rho_{3/2}`. `rho_{3/2}=4R_{3/2}` has half-integer spin, `C=-8/π`, value `4`; sum of half-integer multiplicities `13+1=14`, product of dimensions `2^13·4`. Formula (7): `C_un=-(2/π)·2^13·4·14=-917504/π`; scaled: `(3/256)(-917504/π)=-10752/π` (`E_lim=10752/π=3422.4678962`).

Our independent series rebuild in `borel_worldsheet_checks.py` §C matches the table's `E_k80,E_k90`: A `1516.2785, 1679.0327`; B `1843.0635, 1975.9347` (numerical convergence is slow because the limit is approached through higher-order `(t-2)^n log` corrections; exact hypergeometric singularity fixes the limit independently). Both cases have negative `C`, adding to the all-fundamental negative log coefficient.

### 2.3 Integer-spin-only and mixed forms: leading-log zeros (`PROVED` + `NUMERICAL`)

the `table_integer_only_borel.csv` data of `4D_SERIES_HIGHER.md` show that `Q=I_3/I_1`, `rho_1=3Q`, and `rho_1^6` have leading log coefficient 0, and subleading `kE_k` approaching `-16/π`, `-48/π`, `-69984/π`. Our exact formula (2) gives `E_u(Q)=-16/π`, `E_u(rho_1)=3·(-16/π)=-48/π`, and `E_u(rho_1^6)=(3^6)·6·(-16/π)=-69984/π` (since `C=0` and `rho_1(0)=3`). Numerical check: `kE_k(80,90)=(-5.2589,-5.2398)` for Q vs `-5.09296`; `(-15.7768,-15.7193)` for `rho_1` vs `-15.2789`; `(-13706.8,-14489.3)` for `rho_1^6` vs `-22276.6` (slow, but the exact algebra fixes the value). Thus integer-spin factors do not remove the branch; they shift it to `(t-2)log`.

---

## 3. Higher-area all-fundamental corrections and cumulative `t=2` coefficient

### 3.1 Exact arithmetic (`QUOTE` `4D_SERIES_HIGHER.md` working tables; arithmetic `PROVED`/checked)

From `4D_SERIES_HIGHER.md` tables `table_graph_higher.csv`, `table_4_graph_coeffs.csv`, `table_bulk_graph_coeffs.csv` (supports/amplitudes `QUOTE`; `C_num=-2A c_R` recomputed with Fraction in our §D):

| mode | area | supports | amplitude sum | `c_R` | `C_num` (`C=C_num/π`) | cumulative `C_num` |
|---|---:|---:|---:|---:|---:|---:|
| bulk `L≥6` | 4 | 1 | `1/8` | 2 | `-16` | `-16` |
| bulk | 8 | 16 | `1/8` | 32 | `-512` | `-528` |
| bulk | 10 | 96 | `21/32` | 672 | `-13440` | `-13968` |
| bulk | 12 | 308 | `77/512` | 616 | `-14784` | `-28752` |
| bulk | 14 | 3424 | `89/64` | 22784 | `-637952` | `-666704` |
| `4^4` torus | 12 | 309 | `1233/8192` | `1233/2` | `-14796` | (cum 14 `-663132`) |
| `4^4` torus | 14 | 3408 | `177/128` | 22656 | `-634368` | `-663132` |

At areas 4,8,10 the `4^4` and bulk coefficients coincide (`2,32,672`). `4D_SERIES_HIGHER.md`'s `verify_all.py` checks boundary/connectivity and amplitude consistency (`checks_output.txt`: 0 failures/mismatches; a single extra area-12 wrapping support on `4^4`; 16 area-14 bulk-to-torus collisions), and flags old report `spinint` discrepancies (`area 10` support count `40` vs `96`; old amplitudes differ at area 12/14). These are quoted verification results, not re-run here. an earlier working report's finite-support `-5008/π` (for `2,32,224`) is **superseded** by report's `-13968/π` through area 10, and `-666704/π` through area 14 (bulk), pending report final report; report both numbers with provenance if citing older drafts.

### 3.2 Adding mixed cost-16 contributions

Adding `4D_SERIES_HIGHER.md` Cases A (`-11520/π`) and B (`-10752/π`) to the all-fundamental cumulative:
\[
C_{\rm bulk,\le14+mixed16}=-\frac{688976}{\pi}\approx -219307.87,\qquad
C_{4^4,\le14+mixed16}=-\frac{685404}{\pi}\approx -218170.87.
\]
All `C_num` in the table and both mixed cases are negative: **no sign cancellation** through cost 16. The lateral jump magnitude is `2|C_num|e^{-2β} = 1,377,952 e^{-2β}` (bulk) or `1,370,808 e^{-2β}` (`4^4`) up to `1+O(β^{-1})`, far larger than the old `10016 e^{-2β}` from report. The same statements hold for individual `R^4,R^8,R^10,R^12,R^14` powers and for every mixed monomial in the table (`PROVED` closure).

**Interpretation (`PROVED` finite-support + `NUMERICAL` data; `CONJECTURE` tail).** Higher areas/spins do not cancel the `t=2` log; in the enumerated range they strengthen it by orders of magnitude. Because at weak coupling `R_j(β)→1` (`r_j→2j+1`) and the character expansion is not uniformly termwise summable at `β→∞`, this finite-support result does not prove that the exact full 4D weak-coupling series retains the branch. It does show that any exact cancellation must be **non-termwise**, involving the unenumerated tail and/or a different Laplace/complex-saddle representation; no sign flip is seen in the computed terms.

---

## 4. Multi-plaquette connected cumulants, variances, and explicit cancellation tests

### 4.1 General connected-subtraction formula (`PROVED` algebra)

For translation-related plaquettes (or any finite-support collection) with unnormalized partition/normalization `Z`, single insertions `N_1,N_2`, and joint numerator `N_{12}`,
\[
\mathcal C_{12}=\frac{N_{12}}{Z}-\frac{N_1N_2}{Z^2}.
\]
If `N_{12}=N_1N_2/Z` (pure disconnected product), `\mathcal C_{12}≡0`; the `t=2` branch of the naive product subtracts identically. Writing `N_{12}^{\rm conn}:=N_{12}-N_1N_2/Z`, the leading-log coefficient is
\[
C(\mathcal C_{12})=-\frac{2}{\pi}D\!\left(\frac{N_{12}^{\rm conn}}{Z}\right)\Big|_{\{R_j=1\}},\qquad D:=\sum_{j:2j\ \text{odd}}\partial_{R_j}. \tag{8}
\]
Thus connected multi-plaquette subtraction can cancel the branch only if the connected excess derivative cancels the normalization derivative at `R=1`; it is not an algebraic identity. This is the multi-plaquette counterpart of the report single-variable chain rule; with `Φ` arbitrary rational, (6) applies directly.

### 4.2 Explicit two-plaquette indicator model built from the corrected `G_bulk` (`PROVED` exact jets + `NUMERICAL`)

Take `G(R)=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}` (corrected bulk polynomial through area 14), `G(1)=24106`, `G'(1)=333352`, scale `g(R)=G(R)/G(1)` so `g(1)=1`, `g'(1)=166676/12053=13.8285904`. For binary plaquette indicators `O_1,O_2`, use
\[
Z=1+2g+H,\qquad H=(1+δ)g^2,\qquad N_i=g+H,\qquad N_{12}=H,
\]
so `δ=0` is independent `Z=(1+g)^2` and variance `2g/(1+g)^2`. Exact algebra:
\[
\mathcal C_{12}=\frac{H}{Z}-\frac{(g+H)^2}{Z^2}=\frac{δg^2}{Z^2}.
\]
At `δ=1`: `C=666704/(1506625π)=0.14085687` (`Cov(1)=1/25`, derivative `-333352/1506625`); for `δ=2`: `C=0.32605756`; `δ=1/2`: `C=0.04830482`. The two-plaquette sum variance `Var_X=N_{X^2}/Z-(N_X/Z)^2` with `N_X=2(g+H)`, `N_{X^2}=2g+4H` gives `δ=0`: `Var(1)=1/2`, derivative 0 at unit activity; `δ=1`: `C=6000336/(1506625π)=1.26771179`; `δ=2`: `C=2.28240291`. Exact jet arithmetic is in `borel_worldsheet_checks.py` §E.

**Sign observation.** The connected covariance leading coefficient is positive while the unnormalized `G` coefficient is negative (`-666704/π`): normalization saturation can flip the sign of a multi-plaquette contribution, but it does not make it vanish for `δ>0`. At `δ=0, g(1)=1`, the variance derivative vanishes because `2g/(1+g)^2` is stationary at `g=1`; using the explicit `R^4` truncation `g=R^4`, `Φ=2R^4/(1+R^4)^2`, high-order extraction gives `E_k=0.2191,0.1404,0.1030,0.0908` and `kE_k=8.77,8.43,8.24,8.18` at `k=40,60,80,90` (`NUMERICAL`), i.e. `E_k→0` but `kE_k` nonzero: the branch persists at `(t-2)log` (`PROVED` branch existence by report Prop 2.1(3) for nonconstant single-variable `Φ` with `Φ'(1)=0`; `NUMERICAL` coefficient check here).

For the `R^4` truncation at `δ=1`, exact derivatives give `C_Cov=16/(125π)=0.04074367` and `C_Var=144/(125π)=0.36669299` (`E_lim=-C` negative); series extraction at `k=40,60,80,90`: Cov `-0.00426,-0.01898,-0.02542,-0.02741` → `-0.04074`; Var `-0.03760,-0.16814,-0.22575,-0.24377` → `-0.36669` (slow `1/k` corrections; sign and trend match exact targets).

### 4.3 Integer-only rational forms (`PROVED` leading zero + `NUMERICAL` branch persistence)

`Q^2/(1+Q^2)` is a normalized rational function of the integer-spin ratio `Q=I_3/I_1`; by (1) it has `C=0` because no half-integer `R_j` appears. Yet `Q` has nonzero `E_u=-16/π` and derivative `(dΦ/dQ)(1)=1/2`, so the `(t-2)log` coefficient is predicted as `(1/2)(-16/π)=-8/π=-2.54648`; numerical `kE_k(80,90)=(-2.886,-2.848)` approaches this (`NUMERICAL`). Thus a leading-log-only test falsely reports cancellation for integer-spin-only H2-type forms; the `t=2` branch persists at `(t-2)log`.

---

## 5. Full H2 forms: conditional cancellation and sharp obstruction

### 5.1 Finite-support H2 corollary (`PROVED` structural)

At any finite support/spin truncation, each of the H2 forms `A(f)=μ(Var(f|c))`, `B=E^c_n(Qf)`, `C=E'_{n'}(f)` (and block ratios) is a rational function `Φ({R_j})` of finitely many spin ratios, with coefficients depending on the trial `f`/support; denominators are nonzero at `R_j=1` after separating zero modes. Applying (6):
- if `DΦ(1)≠0`, the `t=2` log branch is present with exact coefficient `C_Φ`; normalization, free energy, connected cumulant subtraction, or variance subtraction do not remove it generically;
- if `DΦ(1)=0` (accidental symmetry/tuning, or only integer-spin ratios), the leading log cancels, but (2) and the explicit forms in §4 show the branch persists at `(t-2)log` for nonconstant forms (`R^4` variance, `Q^2/(1+Q^2)`). Only a genuinely constant/analytic-in-`z` truncation has no branch.
Thus every nonconstant finite-support approximation to the H2 forms carries the `t=2` branch; **cancellation in the full H2 forms cannot be an algebraic consequence of normalization/multi-plaquette/variance structure** (`PROVED` for finite support; examples are finite-support models, not a full 4D graph enumeration).

### 5.2 Exact finite-torus conditional criterion (`PROVED-CONDITIONAL`, quoted/restated from `BOREL_CANCELLATION.md`)

For any unnormalized integral `I_h(β)=∫e^{-βA(U)}h(U)dμ_Haar=∫_0^{2P}e^{-βa}ρ_h(a)da` (`PROVED` Laplace identity, earlier working reports §4.1), the pure-power Borel transform is formally `∫_0^t ρ_h(s)ds`; a `t=2` log branch requires a singularity of the analytic continuation of `ρ_h` at `a=2` (complex critical value of `A_C`/pinch/cut) or a convolution of lower singularities producing 2 in the nonlinear operations defining the H2 forms. Hence:
- **Proposition (`PROVED-CONDITIONAL`).** If (C1) for every numerator/insertion `h` entering the H2 form, `ρ_h` has no singularity at `a=2` (no relevant complex critical value at action 2), and (C2) no finite sum of lower Borel singularities of the inputs equals 2 in the products/ratios/logs/variances, then the exact finite-torus weak-coupling Borel transforms of `A,B,C` have no `t=2` logarithmic branch.
- **Conversely**, a singularity of `ρ_h` at `a=2` (or a convolution coincidence `t_1+t_2=2` with nonzero Stokes coefficient) produces a `t=2` branch unless the contributing Stokes/coefficient sum cancels among terms.

The real `{0,π}` cube-parity analysis of `BOREL_SADDLES.md` is unchanged (`QUOTE`/`PROVED` there): a single `π` plaquette is not a realizable 4D link configuration (every cube has an even number of `-I` faces); the minimal nonzero `{0,π}` cocycle has action 12 (single link flip), wrapping `Z_2` planes have action `2L^2`, and constant abelian flux saddles have `A=L^4(1-\cos(2πn/L^2))→2π^2≈19.74`; none gives a real critical action at 2. So the local Bessel `t=2` mechanism has no real `{0,π}` lift in 4D; any persistence must come from complex critical values/cuts or nonlinear convolution, or from the non-termwise tail of the spin/area sum.

### 5.3 Sharp obstruction catalogue after higher-spin/area/multi-plaquette data

1. **Same-sign finite-support data through cost 16 (`QUOTE` `4D_SERIES_HIGHER.md` + `PROVED` arithmetic).** All enumerated `C_num` at areas `4,8,10,12,14` and mixed Cases A/B are negative (cumulative `-688976/π` bulk, `-685404/π` on `4^4`); no cancellation is visible up to support area 14/cost 16, while the full character sum is nonuniform at weak coupling (`R_j→1`, `r_j→2j+1`). Any cancellation must involve the unseen tail with sign changes or a non-character mechanism; the tail sign is not proved (`CONJECTURE`/`PROOF SKETCH WITH GAPS`).
2. **Complex critical values at `a=2` / lower convolution coincidences (`PROOF SKETCH WITH GAPS`).** Neither `BOREL_SADDLES.md` nor this report classifies complex critical values of the complexified 4D lattice action on legal tori with value 2, nor excludes a pair of lower complex singularities `t_1+t_2=2` in H2 product/ratio/log/convolution operations. This is the sharp remaining obstruction (O-B3/O-C2).
3. **Zero-mode/log sector (`QUOTE` `BOREL_CANCELLATION.md`).** On a finite torus `log Z=-(9V-3)/2 logβ+loglogβ+log c_Λ+O(1/logβ)`; the fixed-torus large-`β` expansion is not a pure integer-power `z` series, so a pure-power Borel transform of the full H2 forms is not even well-defined until zero-mode/log sectors are separated (O-B4). The `t=0` log-Borel sector can interact with `t=2` definitions.
4. **Uniform all-`f`/large-cube control (`PROOF SKETCH WITH GAPS`/`CONJECTURE`).** Even with (C1)-(C2), the uniform Stokes/all-chaos bounds (B1)-(B3) and fixed-`β` `O(1/n)` bound (B4) needed for the dyadic H2 theorem remain open (`QUOTE` `BOREL_CANCELLATION.md` and earlier working reports).

**Sharp criterion / what would settle it.** Prove either (a) for every H2 insertion `h`, the pushforward density `ρ_h` has no singularity at `a=2` and no lower-singularity convolution hits 2 (then `t=2` cancels in full H2 forms, `PROVED-CONDITIONAL`), or (b) exhibit a relevant complex critical point of `A_C` at action 2 (or a controlled convolution coincidence / explicit nonzero Stokes jump) on a legal torus (then `t=2` persists in the exact finite-torus weak-coupling Borel sector). Neither is established here; no unconditional claim of full 4D cancellation or persistence is made.

---

## 6. Status table

| Item | Result | Label |
|---|---|---|
| Higher-spin normalized `R_j=I_{2j+1}/I_1` | `C=-2/π` for `2j` odd, `0` for `2j` even; exact `E_u=+3/π` (odd) or `-8j(j+1)/π` (even); branch at `t=2` for all `j≥1` | `PROVED` (hypergeom + product rule) + `NUMERICAL` |
| Multi-spin leading-log chain rule | `C_Φ=-(2/π)∑_{2j odd}∂_{R_j}Φ(1)`; monomial formula (7); reproduces mixed Cases A/B `-11520/π`, `-10752/π` | `PROVED` + `QUOTE` `4D_SERIES_HIGHER.md` / `NUMERICAL` |
| Higher-area corrected working tables | bulk `c_R=(2,32,672,616,22784)`, cumulative through 14 `-666704/π`; `4^4` `-663132/π`; + mixed16 `-688976/π` bulk / `-685404/π` `4^4`; all negative, lateral `1.38e6 e^{-2β}` | `QUOTE` `4D_SERIES_HIGHER.md` (`verify_all` checks) + `PROVED` arithmetic |
| earlier working reports old finite-support numbers | `area10 c_R=224`, through 10 `-5008/π`; superseded by corrected `c_R=672`, `-13968/π`; old-vs-new evaluator discrepancies at 12/14 quoted | `QUOTE` correction/audit |
| Multi-plaquette connected formula | disconnected subtraction cancels identically; `C(C12)=-(2/π)D(N12^conn/Z)|_1`; explicit model `δ=1` `C=+0.140857`, variance `C=+1.26771`; `R^4` checks match exact derivatives | `PROVED` algebra + `NUMERICAL` |
| Leading-log cancellation tests | `2R^4/(1+R^4)^2`: `C=0`, `E_k→0`, `kE_k≈8.18`; `Q^2/(1+Q^2)`: `C=0`, `kE_k→-8/π`; branch persists at `(t-2)log` | `PROVED` branch existence (`BOREL_CANCELLATION.md` Prop. 2.1(3)) + `NUMERICAL` |
| Finite-support H2 forms | rational `Φ({R_j})`; nonzero `DΦ(1)` gives `t=2` log; `DΦ(1)=0` still higher-order branch generically | `PROVED` structural / examples |
| Exact 4D H2 forms | cancellation under (C1) no `a=2` density singularity + (C2) no lower convolution to 2; at `a=2` singularity or convolution gives persistence unless Stokes cancels | `PROVED-CONDITIONAL` (`BOREL_CANCELLATION.md` restated) |
| Real critical values at 2 | `{0,π}` cube parity min action 12; abelian flux `→2π^2`; no real mechanism at 2 | `QUOTE`/`PROVED` in `BOREL_SADDLES.md` |
| Complex critical value at `a=2`, lower convolution to 2, tail sign, zero-mode/log Borel | Not excluded/proved; full all-spin/area sum nonuniform at weak coupling | `PROOF SKETCH WITH GAPS` / `CONJECTURE` |
| Full 4D H2 forms unconditional status | Neither unconditional cancellation nor unconditional persistence proved | - |

---

## 7. Files, reproducibility, limits

- `BOREL_WORLDSHEET.md` - this report.
- `borel_worldsheet_checks.py` - pure-stdlib checks, runtime <1 s:
  - **A:** constants `c_*=3π²/11`, `t=2<c_*`, dyadic budget ratios;
  - **B:** exact `R_j` series/singular coefficients for `j=1/2,1,3/2,2`; exact `E_u` product-rule algebra for `j=1/2,1,3/2,2,5/2`;
  - **C:** mixed-spin monomials A/B series extraction (matches `4D_SERIES_HIGHER.md` tables) and integer-only `Q,rho_1,rho_1^6` subleading checks;
  - **D:** corrected higher-area table arithmetic, cumulative coefficients, mixed cost-16, supersession note vs the old truncation;
  - **E:** exact multivariate jet chain-rule checks, two-plaquette covariance/variance models for corrected `G_bulk` and `R^4`, multi-variable monomial check;
  - **F:** leading-log-cancellation forms `2R^4/(1+R^4)^2` and `Q^2/(1+Q^2)` with branch-persistence extraction.
- `checks_output.txt` - captured output of `python3 borel_worldsheet_checks.py` (exit 0).
- `run_all.sh` - runs the checks and prints exit status.

**Limits/caveats.** The quoted support counts, spin-network amplitudes, and mixed-spin sums are `QUOTE` working data (not independently re-enumerated here); our checks verify the exact Borel algebra, arithmetic, and series extraction around them. The enumeration report was still active at read time and its tables may be refined; the old coefficients are flagged as superseded. The two-plaquette indicator model is an explicit finite-support rational model built from the corrected single-plaquette polynomial, not an actual 4D two-plaquette support enumeration. No claim is made that the full actual 4D H2 forms have or lack a `t=2` branch: the exact statement remains conditional on (C1)-(C2) and uniform bounds; the sharp unresolved obstruction is a relevant complex critical value/convolution at 2 (and zero-mode/log-sector/uniformity control), plus the unproved tail sign/non-termwise cancellation of the higher-spin/area sum.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
