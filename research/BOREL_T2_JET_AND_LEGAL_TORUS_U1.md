# report (C09 E4) - Exact `t=2` Borel singular expansion to 16 orders, no worldsheet cancellation through cost 16, and a legal-torus U(1) critical-value exclusion at `a≤2`

**Slot:** report (Campaign C09, Computation/Certification 4) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All results are exact finite/formal-series algebra, exact discrete lattice identities, or finite-dimensional real critical-value exclusions; **no actual 4D SU(2) Wilson mass-gap/existence/`(H2)` theorem is proved or refuted.**

---

## 0. Verdict at a glance

1. **Exact all-order `t=2` singular expansion of the cost≤16 graph polynomial (`PROVED`, exact rational algebra; inputs are the audited report exact graph coefficients).** For the corrected bulk strong-coupling one-step coarse activity through total cost 16,
   \[
   \Phi_{16}(z)=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}+240112R^{16}
   +1440R^4Q^6+384R^{13}R_{3/2},
   \]
   with `R=I_2/I_1`, `Q=I_3/I_1`, `R_{3/2}=I_4/I_1` as functions of `z=1/β`, the Borel transform has the exact local form
   \[
   \mathcal B\Phi_{16}(t)=\sum_{r\ge0} \frac{a_r}{\pi}\,u^r\log u+\text{(analytic in }u\text{)},\qquad u=1-\frac t2 ,
   \]
   and we determine `π a_r ∈ Q` exactly for `r=0,…,16`. The leading coefficient is `π a_0=-8372560` (reproducing the earlier working reports cost≤16 cumulative `-8372560/π`), and **all 17 coefficients are nonzero**. Signs are strictly negative for `0≤r≤14`, then `π a_{15}=+8702633683225006533731/22571126882304000>0`, `π a_{16}=-1635716512463940256784279/3852138987913216000<0`. Hence there is **no worldsheet cancellation at `t=2` through order `u^{16}log u`**; in particular no coefficient vanishes through 16 subleading orders. Exact values: `π a_0=-8372560`, `π a_1=-360278232`, `π a_2=-3703710921`, `π a_3=-32160712089/2`, `π a_4=-2374556581485/64`, …, `π a_{16}=-1635716512463940256784279/3852138987913216000` (full 17-row table in `logs_borel_singular.txt`).
2. **Exact large-order and lateral-jump series (`PROVED`, same algebra).** With `a_r=π a_r/π` as above,
   \[
   E_k:=k\,2^k\frac{[z^k]\Phi_{16}}{k!}
   =-\sum_{r\ge0}\frac{(-1)^r r!\,a_r}{k^r}+O(\rho^k),\qquad
   \Delta\Phi_{16}^{\rm lat}(\beta)
   =2\pi i\,e^{-2\beta}\sum_{r\ge0}\frac{(-1)^r r!\,a_r}{(2\beta)^r}+\cdots
   \]
   with the first 17 coefficients exact rationals (e.g. `π β_0=8372560`, `π β_1=-360278232`, `π β_2=7407421842`, `π β_3=-96482136267`, `π β_4=7123669744455/8`, …). The exact weak-coupling `z`-series of `Φ_{16}` starts `266042 -6316284 z +71983686 z^2 -(1045482663/2) z^3+…`; exact `E_{20}=284344.417…`, `E_{30}=598898.219…` agree with the 16-order asymptotic partial sum to `1.65%`/`1.27%` (remaining gap is the expected contribution of non-`t=2` singularities of `\mathcal B\Phi_{16}`, e.g. zeros of `\mathcal B S_1` and `t≥4`); the asymptotic expansion is not a convergent equality at fixed small `k` (`NUMERICAL` sanity only; exact coefficients are `PROVED`).
3. **Independent product/ratio rule for the full singular jet (`PROVED`).** Writing `Bf(t)=Σ a_n^f u^n log u+analytic`, `f(z)=Σ f_n z^n`, the exact product and ratio recursions are
   \[
   c_r(fg)=\sum_{n+m=r}\frac{(-2)^m n!}{r!}\bigl(c_n(f)\,g_m+c_n(g)\,f_m\bigr),
   \qquad
   c_r(f/g)=c_r(f)-c_r(g)-\sum_{n<r}\frac{(-2)^{r-n} n!}{r!}\bigl(c_n(f/g)\,g_{r-n}+c_n(g)\,(f/g)_{r-n}\bigr),
   \]
   with base `B S_ν(t)={}_2F_1(ν+½,½-ν;1;t/2)` giving `π c_n(S_ν)=(-1)^{ν+1}(ν+½)_n(½-ν)_n/(n!)^2`. All operations are over exact `Q` after clearing the single factor `1/π`; this is a reusable exact convolution/singularity engine (pure stdlib).
4. **Legal-torus real U(1) critical-value exclusion at the `t=2` threshold (`PROVED`, new theorem).** On any 4D periodic torus `L^4` with `L≥2` (in particular every legal `L≥8` H2 torus), **every real U(1)-valued (common maximal-torus) critical configuration of the Wilson action with `A≤2` is flat**: all plaquette holonomies are `I`, `A=0`. Consequently **no nonzero real abelian critical value lies in `(0,2]`, and `A=2` is not attained in this sector**. This closes the real 4D U(1) question left `PROOF SKETCH WITH GAPS` in `BOREL_SADDLES` §2.4/§3 at the threshold `2` (it strengthens the previous 2D-only U(1) classification and the `{0,π}` cube-parity result). Combined with the already proved `{0,π}` minimum nonzero action `12` and constant abelian flux `>16`, all explicit real saddle channels on legal tori miss `a=2`.
5. **What remains open.** Complex non-unitary critical values with `A_C=2` on legal `L^4` (and uniform in `L≥8`), atypical values/pinches at `a=2` at infinity, H2-specific convolution/zero coincidences producing `2`, and non-abelian real critical points with `A≤2` outside the common-torus sector are not decided here (`PROOF SKETCH WITH GAPS`/`OPEN`). The graph-level `t=2` branch persists with all coefficients nonzero through order 16, but the full all-area/spin character sum is nonuniform at weak coupling (O-C1), so this does not assert unconditional persistence/cancellation in the exact 4D H2 forms; no actual Wilson theorem is claimed.
6. **Audit of inherited constants.** The leading `t=2` coefficient `-8372560/π`, all eight cost≤16 monomials, and the exact corrected weak-coupling leading coefficients were re-derived from the report exact graph polynomial and Bessel ratio series; the leading coefficient checks exactly. New sign/vanishing facts: `a_r≠0` for `0≤r≤16`; `a_15>0` is the first positive coefficient (so a blanket “all subleading coefficients negative for all `r`” claim would be false; state the exact range `0≤r≤14`). No errata in the inherited cost-16 graph coefficients or leading Borel coefficient were found.

---

## 1. Exact `t=2` singular jet: definitions, algebra, and certified values

### 1.1 Conventions and the exact product/ratio rule (`PROVED`)

We use earlier working reports conventions: `S_ν(z)` is the `1/β` asymptotic series of `I_ν(β)` after factoring `e^β/√(2πβ)`, with Taylor coefficients `b_k^{(ν)}=(ν+½)_k(½-ν)_k/(k!\,2^k)`, and (report)
\[
\mathcal B S_\nu(t)={}_2F_1(\nu+\tfrac12,\tfrac12-\nu;1;t/2)
=\sum_{n\ge0}\frac{(-1)^{\nu+1}(ν+\frac12)_n(\frac12-ν)_n}{(n!)^2}\,u^n\log u+\text{analytic}(u)
\]
near `u=1-t/2=0` (zero-balanced hypergeometric; `C_{S_ν}=(-1)^{ν+1}/π`, `D_{S_ν}=-(ν²-¼)C_{S_ν}`). Write `c_n(f):=π\,[u^n\log u]\mathcal B f` (so `c_n(f)∈Q` for all finite products/ratios of `S_ν`).

Derivation of the product rule: `\mathcal B(fg)=\frac d{dt}\int_0^t\mathcal Bf(s)\mathcal Bg(t-s)\,ds`; the `t=2` log singularity comes from the endpoints `s→2` (`\mathcal Bf` singular) and `s→0` (`\mathcal Bf` analytic, `\mathcal Bg` singular at `t-s=2`). Expanding `\mathcal Bg(2(u_f-u))=\sum_m g_m 2^m(u_f-u)^m/m!` with `g_m=[z^m]g` and integrating `u_f^n(u_f-u)^m\log u_f` gives exactly
\[
c_r(fg)=\sum_{n=0}^{r}\frac{(-2)^{r-n} n!}{r!}\left(c_n(f)\,g_{r-n}+c_n(g)\,f_{r-n}\right).
\tag{1.1}
\]
For `r=0` this gives `c_0(fg)=c_0(f)g_0+c_0(g)f_0`; for `r=1` it reproduces the report formula `E_{fg}=f_0E_g+g_0E_f-2C_gf_1-2C_fg_1` under `c_0=πC`, `c_1=πE`. For `h=f/g` use `f=hg` and triangular inversion (`g_0=h_0=1`):
\[
c_r(h)=c_r(f)-c_r(g)-\sum_{n=0}^{r-1}\frac{(-2)^{r-n}n!}{r!}\left(c_n(h)\,g_{r-n}+c_n(g)\,h_{r-n}\right).
\tag{1.2}
\]
No `log²` or higher log powers occur at `t=2` for products: two factors with `t=2` branch convolve to the next singularity at `t=4`, not at `t=2`; hence the local form (1) with only `u^r log u` at `t=2` is exact for every finite monomial. (`g_m,h_m` are exact Taylor coefficients of the `z`-series at zero, computed by exact power-series division.)

### 1.2 Exact table for `Φ_{16}` (`PROVED`; log `logs_borel_singular.txt`)

The earlier working reports/report corrected bulk cost≤16 polynomial (confirmed exact independent lengths) is
\[
\Phi_{16}=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}+240112R^{16}+1440R^4Q^6+384R^{13}R_{3/2},
\]
where `R=I_2/I_1=S_2/S_1`, `Q=I_3/I_1=S_3/S_1`, `R_{3/2}=I_4/I_1=S_4/S_1`. The first ratio jets are exact:
- `π c(R)=(-2, 3, -21/8, 29/16, -585/512, 3699/5120, -19833/40960, 200763/573440, …)`
- `π c(Q)=(0, -16, 12, -7, 29/8, -117/64, 1233/1280, -19833/35840, …)`
- `π c(R_{3/2})=(-2, 3, -789/8, 797/16, -11337/512, 48243/5120, -169593/40960, 1147707/573440, …)`

Exact total coefficients `π a_r` of `Φ_{16}` (full table in `logs_borel_singular.txt`):
| `r` | `π a_r` | sign |
|---:|---|---|
| 0 | `-8372560` | − |
| 1 | `-360278232` | − |
| 2 | `-3703710921` | − |
| 3 | `-32160712089/2` | − |
| 4 | `-2374556581485/64` | − |
| 5 | `-6583650371991/128` | − |
| 6 | `-236297768462573/5120` | − |
| 7 | `-287939704303137/10240` | − |
| 8 | `-15728514677363409/1310720` | − |
| 9 | `-40233878786257111/11010048` | − |
| 10 | `-23512283881315343/29360128` | − |
| 11 | `-2027670660210611957/16148070400` | − |
| 12 | `-21979227824460222139/1550214758400` | − |
| 13 | `-1964495492718686667/2687038914560` | − |
| 14 | `-11833548407790066135/30094835843072` | − |
| 15 | `+8702633683225006533731/22571126882304000` | + |
| 16 | `-1635716512463940256784279/3852138987913216000` | − |

Per-term leading coefficients reproduce the report table: area4 `-16`, area8 `-512`, area10 `-13440`, area12 `-14784`, area14 `-637952`, area16 `-7683584`, mixed A `-11520`, mixed B `-10752` (`π a_0` sum `-8372560`). Notice that individual terms can change sign at higher `r` (e.g. area4 `π a_4=+135/64`), yet the total `Φ_{16}` has no zero and stays negative through `r=14`; this is a genuine multi-term cancellation check, not a trivial positivity statement.

### 1.3 Large-order and lateral-jump consequences (`PROVED` plus `NUMERICAL` sanity)

For `\mathcal Bf(t)=\sum a_r u^r\log u+\text{analytic}`, singularity analysis of `(1-t/2)^r\log(1-t/2)` gives `[t^k]\sim a_r(-1)^r r!\,2^{-k}/k^{r+1}`, so
\[
E_k:=k2^k\frac{[z^k]f}{k!}=-\sum_{r\ge0}(-1)^r r!\,a_r\,k^{-r}+\text{(contributions of other singularities)}.
\tag{1.3}
\]
The Borel-Laplace discontinuity is `Disc\,\mathcal Bf(t)=2π i\sum_r a_r u^r` on `t>2`, giving the lateral jump `2πi e^{-2β}\sum_r a_r(-1)^r r!(2β)^{-r}` (the `r=0` term is the report `2πi C e^{-2β}`). For `Φ_{16}`, scaled coefficients `π β_r=-(-1)^r r!\,π a_r` are exact rationals; first values:
`π β=(8372560, -360278232, 7407421842, -96482136267, 7123669744455/8, -98754755579865/16, 2126679916163157/64, -18140201371097631/128, …)` (full through `r=16` in log). `π j_r=r!\,π a_r` has signs opposite/alternating accordingly; e.g. `π j_0=-8372560`, `π j_1=+360278232`, `π j_2=-7407421842`, … `π j_{15}=-2114739985023676587696633/4194304`, `π j_{16}=-1192437337586212447195739391/134217728`. This gives the exact polarization/ambiguity prefactor series for any uniform Borel-Laplace remainder argument: the leading ambiguity magnitude is `2|a_0|e^{-2β}=16745120 e^{-2β}/π` with exact `1/(2β)` corrections (all first 17 nonzero), and `t=2<c_*=3π²/11=2.691710…`, so no `c_r>c_*` lateral remainder can hold for the graph polynomial itself.

`verify_asym.py` (exact `Fraction` `z`-series division through `k=30`) gives exact `E_20=284344.417…`, `E_30=598898.219…` versus 16-term asymptotic values `279654.316…`, `606524.044…` (relative residuals `1.65%`, `-1.27%`); the leading ratio `E_20/(8372560/π)=0.1067` matches the report `E_k/target` row. The residual is `NUMERICAL` consistency only and reflects the `1/k`-asymptotic nature plus other singularities; the exact `a_r` are independent of it.

---

## 2. Legal-torus real U(1) critical values at `a≤2`: theorem and proof

**Setting.** On `\Lambda_L=(\mathbb Z/L\mathbb Z)^4`, `L≥2`, consider link variables in a common maximal torus `U_e=\exp(i\alpha_e\sigma_3)` with periodic `\alpha_e∈\mathbb R/2π\mathbb Z`. Every plaquette holonomy is `U_p=\exp(i\theta_p\sigma_3)` with `\theta_p∈[-π,π]`, `A(U)=\sum_p(1-\cos\theta_p)`. Criticality in the U(1) variables is
\[
\sum_{p\ni e}\epsilon_{e,p}\sin\theta_p=0\quad\text{for every link }e,
\tag{2.1}
\]
(and any such configuration is critical for the full SU(2) action too, since the off-diagonal first variation has zero trace against a diagonal plaquette; hence the theorem covers the whole common-maximal-torus real critical sector).

**Lemma 2.1 (six-angle bound; `PROVED`).** If `\theta_1,\ldots,\theta_6∈[-π,π]` and `\sum_{i=1}^6\theta_i=2π` (or `-2π`), then `\sum_i(1-\cos\theta_i)>2` (in fact `≥2+2/5=2.4`).
*Proof.* By symmetry take sum `2π`. On the compact constraint set, a minimum is either interior or boundary. Interior Lagrange equations `\sin\theta_i=\lambda` give, for some `a∈[0,π/2]`, `k` angles equal `a` and `6-k` equal `π-a`. The sum condition `ka+(6-k)(π-a)=2π` gives `a=(4-k)π/(2k-6)` for `k≠3`; checking `k=0,1,2,3,4,5,6` only `k=4,a=0` is admissible (and lies on the boundary, action `4`), while `k=3` gives sum `3π`. On the boundary some `|\theta_i|=π`: if `\theta_1=π`, the remaining five sum to `π`, and using `1-\cos\theta≥2\theta²/π²` on `[-π,π]` plus Cauchy gives `\sum_{i=2}^6(1-\cos\theta_i)≥(2/π²)(π²/5)=2/5`, total `≥2.4>2`; if `\theta_1=-π`, remaining sum `3π` gives `≥(2/π²)(9π²/5)=18/5`, total `>5`. ∎

**Lemma 2.2 (cube parity and no large plaquettes; `PROVED`).** If `A≤2` and (2.1) holds, then `|\theta_p|<π` for all `p`, and the oriented sum of the six lifted angles around every elementary cube is exactly `0` (not `±2π`).
*Proof.* If some `|\theta_p|=π`, its action is `2`, so `A≤2` forces all other plaquettes to have `\theta=0`. On `L≥2` this single `-I` face sits in four elementary cubes; the product of the six face holonomies around each such cube is `-I\ne I`, violating the Bianchi identity `\prod_{\partial c}U_p=I` (`p` belongs to four cubes since both transverse directions have length `L≥2`). Thus `|\theta_p|<π`. Around a cube, the oriented sum is a multiple of `2π`; if it is `±2π`, Lemma 2.1 gives cube action `>2`, contradicting total `A≤2`. Hence every cube sum is `0`. ∎

**Lemma 2.3 (zero fluxes; `PROVED`).** Under the hypotheses of Lemma 2.2, every torus period `\sum_{\text{plane }(\mu\nu)}\theta_p` is `0` (hence `θ` is an exact real 2-cochain, `\theta=d\alpha` for a periodic real 1-cochain `\alpha`).
*Proof.* Cube sums zero make `θ` a closed 2-cochain; its periods in `H²(T^4;\mathbb R)` are `N_{\mu\nu}` equal to the sum over any `\mu\nu`-plane, and U(1) holonomy around a 2-torus gives `N_{\mu\nu}=2π n_{\mu\nu}` with `n_{\mu\nu}∈\mathbb Z`. Suppose one `n=n_{\mu\nu}\ne0`. The `L²` parallel `\mu\nu`-planes are homologous, so each has angle sum `2πn`. On one plane with `L²` plaquettes, replacing each `\theta` by `|\theta|` preserves cost and only increases the sum, so by Cauchy and `1-\cosθ≥2θ²/π²`,
\[
\sum_{\text{plane}}(1-\cos\theta_p)\ge\frac{2}{\pi^2}\frac{(2\pi n)^2}{L^2}=\frac{8n^2}{L^2}.
\]
Summing over the `L²` parallel planes in that orientation gives `A≥L²\cdot 8n²/L²=8n²≥8>2`, contradiction. Hence all periods vanish, and exactness on the torus gives `\theta=d\alpha`. ∎

**Theorem 2.4 (`PROVED`).** On `\Lambda_L=(\mathbb Z/L\mathbb Z)^4`, `L≥2`, every real U(1)-valued critical configuration with `A≤2` is flat (`U_p=I` for all `p`, `A=0`). Equivalently, the real U(1) (common maximal-torus) critical-value set intersects `(0,2]` trivially; `A=2` is not attained.
*Proof.* By Lemmas 2.2-2.3, `\theta=d\alpha` with periodic real `\alpha` and all `|\theta_p|<π`. At a critical point `∂A/∂\alpha_e=0` for every link `e`. Contracting with `\alpha` and summing by parts on the periodic torus,
\[
0=\sum_e\alpha_e\frac{\partial A}{\partial\alpha_e}
=\sum_p\theta_p\sin\theta_p .
\]
(The identity is exact; it is checked numerically to `1.4×10^{-14}` on a random `L=2` field in `logs_u1_check.txt`.) Since `|\theta_p|<π`, `\theta\sin\theta\ge0` with equality iff `\theta=0`. Hence every `\theta_p=0`. ∎

**Consequences for the `a=2` question (`PROVED` for the stated sectors).** On legal `L≥8` tori (indeed all `L≥2`):
- real `{0,π}` critical values are `≥12` (cube-parity cocycle; single-link star at `12`, wrapping planes `2L²`);
- real U(1)/common-torus critical values in `(0,2]` do not exist (Theorem 2.4); nonzero constant fluxes have `A=L^4(1-\cos(2πn/L^2))≈2π²n²>16` (`L=2,4,8,16`: `16, 19.48684, 19.72336, 19.738218`);
- the explicit `(2,2,1,1)` action-2 saddle lifts to `(2,2,L_3,L_4)` with action `2L_3L_4`, hence to `L^4` as `2L^2=128` at `L=8` (already known), not `2`.
What remains `PROOF SKETCH WITH GAPS`/`OPEN`: non-U(1) real critical points with `A≤2`; **complex** non-unitary critical values with `A_C=2` on legal `L^4`; atypical values/pinches at `a=2` at infinity; H2-specific convolution/zero coincidences producing `2`; and all nonzero Stokes/observable projections. Theorem 2.4 does not close the complex `a=2` membership question.

---

## 3. Consequences for H2 / mass-gap routeI and campaign bridge

1. **Graph-level `t=2` branch (finite support, `PROVED` exact algebra).** `Φ_{16}` has a non-removable `t=2` logarithmic branch with exact leading coefficient `-8372560/π` and **no cancellation through 16 subleading log powers**; every `π a_r`, `0≤r≤16`, is a nonzero exact rational (sign flips only at `r=15`). The lateral ambiguity prefactor has exact rational `1/(2β)` expansion. Thus any argument that hopes for termwise cancellation at `t=2` by summing finite graph terms fails through cost 16, and the uniform Borel-Laplace rate is capped by `t=2<c_*=3π²/11` in this truncation.
2. **Exact-sector legal-torus `a=2` exclusions (`PROVED`).** The real `{0,π}`, constant abelian-flux, and now all real common-maximal-torus (U(1)) critical channels miss `a=2` on every legal torus; hence any legal-torus `t=2` singularity must come from non-abelian/complex critical points, atypical values at infinity, or nonlinear convolution/zero coincidences in normalized H2 forms. Theorem 2.4 removes the 4D real U(1) gap flagged in `BOREL_SADDLES` §2.4 at the threshold `2` and leaves the complex/non-abelian obstruction isolated.
3. **Exact tools delivered.** `src/borel_singular.py` (exact `Q` Borel singular-jet engine with product/ratio rules through any order; outputs `total_c.json` and full `logs_borel_singular.txt`), `src/verify_asym.py` (exact `z`-series / `E_k` check), `src/legal_torus_u1_check.py` (six-angle lemma scan, exact Euler-identity numerical check, flux/parity arithmetic). Pure stdlib; no external inputs used as proof inputs.

---

## 4. Status table

| Item | Result | Label |
|---|---|---|
| Exact `t=2` singular jet `Φ_{16}` `r=0..16` | 17 exact nonzero rationals `π a_r`; `π a_0=-8372560`; negative `r≤14`, `a_15>0`, `a_16<0` | `PROVED` exact algebra |
| Product/ratio Borel log-jet rules | formulas (1.1)-(1.2), exact `Q` recursion, reproduces report `E_u` check | `PROVED` |
| Large-order / lateral jump coefficients | exact `π β_r`, `π j_r` through `r=16`; `E_20,E_30` sanity residuals `1.65%`, `-1.27%` | `PROVED` algebra + `NUMERICAL` |
| No worldsheet cancellation at `t=2` through cost 16 | no zero coefficient `π a_r` for `0≤r≤16`; first sign flip at `r=15` | `PROVED` |
| Legal-torus real U(1) critical values `A≤2` | every critical configuration with `A≤2` is flat; no nonzero real common-torus critical value in `(0,2]` | `PROVED` |
| Real `{0,π}`/flux critical channels | `{0,π}` minimum `12`; constant flux `>16`; `(2,2,1,1)` action-2 lifts to `128` on `L=8` | `PROVED` / `QUOTE` |
| Complex `A_C=2` legal-torus membership, atypical values, H2 convolution zeros, Stokes weights | not excluded/constructed | `PROOF SKETCH WITH GAPS` / `OPEN` |
| Actual 4D SU(2) Wilson `(H2)`/mass gap/existence | unchanged | `OPEN` |

---

## 5. Files and reproducibility

All files in `the working archive`:
- `REPORT.md` (this report).
- `src/borel_singular.py` -> `logs_borel_singular.txt`, `src/total_c.json` (`python3 borel_singular.py` from `src/`, ~20 s).
- `src/verify_asym.py` -> `logs_verify_asym.txt` (exact `z`-series to `k=30`; uses `total_c.json`).
- `src/legal_torus_u1_check.py` -> `logs_u1_check.txt`.
- `src/enum_orbits.c` (exploratory area-18 orbit-canonical enumerator; not completed/used for claimed results, since the shared machine remained at load average ~300 and the 16 GB hash table cannot hold the projected ~10^9 area-18 states; no claims rest on it).

**External/credit:** No external source is used as a mathematical input; internal credits are report/087/090 corrected cost≤16 graph polynomial and series audits, earlier working reports/earlier working reports Borel/hypergeometric/saddle framework, and report exact Bessel Borel transform. Public-safe only via `submit_public.py`; no `the public repository` edit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
