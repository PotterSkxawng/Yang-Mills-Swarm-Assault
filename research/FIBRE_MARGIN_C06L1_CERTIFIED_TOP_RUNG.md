# earlier report - C06-L1 direct attack: exact relative-gap criterion, strong-coupling top-rung theorem, and the failing intermediate-law lemma

## Integrator card

- **Slot:** earlier report - Campaign C06 (Fibre margin `alpha_D`, `D`-block spectrum, weighted M2), Proof/Breach 1 (P1).
- **Ledger item moved:** C06-L1 `Actual-Wilson uniform alpha_D / lambda_min(D_block) >= lambda_0 > 0 along the dyadic tower, or counterexample`.
- **Labels:** `PROVED` (exact relative-gap reformulation; finite-rung positivity; actual-Wilson top-rung strong-coupling corollary with exact audited constants); `OPEN` (full actual-Wilson tower target, named failing lemma `(F_int)`); `COUNTEREXAMPLE` (non-Wilson hidden-layer/local ordered-Gibbs witnesses showing general locality+RP+gauge+positivity is insufficient, credited to seeds).
- **Scope:** The only actual 4D SU(2) Wilson theorem here is the top fine rung in the strong-coupling window `|beta_W| <= 1/100`, `n' >= 8`: `lambda_min(D_block) >= 2211937/3056000 = 0.723801... > 100/139 = 0.719424... > 0`, uniform in torus size `L`, aspect ratio and `n' >= 8`. The full dyadic tower includes intermediate blocked non-Wilson laws; that uniformity remains `OPEN`. No toy, Gaussian, finite-group or product-group result is labelled an actual-Wilson theorem.
- **Opening exploited:** earlier report Thm 2.1/Cor 2.2 (exact `(W)<->M2` sandwich and hidden-layer counterexample), Thm 3.1/Cor 3.3 (`lambda_min(D_block) <= 96 r n'^4 e^{-2 beta_2}` for local `SU(2) x Z2`), §4 product-Haar spectrum; earlier report fibre-margin audit (sandwich, S2 non-realizability, hidden-layer scope); earlier report hidden-holonomy/BP_loc scope; earlier report fibre-margin dictionary/2D/4D counterexample catalogue; earlier report/earlier report/earlier report exact v7 Thm 120/Cor 121 strong-coupling constants; earlier report local ordered-Gibbs counterexample; earlier report/101 S1 admissibility flag.
- **Result / ledger status change:** (i) C06-L1 proofs now reduce exactly to a uniform relative cube-chain spectral gap `gamma_v(μ^{(j)}) >= lambda_0/c0` (`PROVED` identity); (ii) the actual-Wilson top rung at strong coupling is `PROVED` with certified rational lower bound `0.723801...` (previously only quoted qualitatively as `1+O(beta_W)`); (iii) the precise failing lemma is isolated as `(F_int)`: uniform fibre margin for intermediate blocked non-Wilson laws `μ^{(j)}`, `j >= 1`; full C06-L1 stays `OPEN`. Erratum restated: S1 with `c0=1` is not admissible for `T=L'` (`lambda_max(T)=1+1/n'^2>1`, credit earlier report/101).
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py` -> `the working archive report/checks.log` (**78 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, exit 0).
- **One-line public summary:** Exact relative-gap reduction for the fibre margin, a certified `lambda_min(D_block) >= 0.7238` actual-Wilson theorem at the strong-coupling top rung, and the precise failing intermediate-law lemma for the full dyadic tower.
- **Public submission:** `the release process/submit_public.py --wave report --slot earlier report --theme principal --src the working archive report/REPORT.md --dest research/FIBRE_MARGIN_C06L1_CERTIFIED_TOP_RUNG.md`.

---

## 1. Setting and exact relative-gap theorem (`PROVED`)

Let `Lambda_M = (Z/M)^4`, `M = 2L` even, `c` the straight-path `b=2` block map to `Lambda_L`, `n' = 2n < M` (base-in-cube convention), `Q = E[·|c]`, `P = I-Q`, `H_c = Ran Q`, `H_v = ker Q = Ran P`. For `x in Lambda_M` let `V_x = x + [0,n')^4` be the cube of base sites, `P'_x = E[·| sigma(links outside V_x)]`, and let `mu` be any positive probability measure on fine link configurations with `D_block = P T P|_{H_v}` positive. Put

\[
T := L' = \frac1{n'^4}\sum_{x\in\Lambda_M}(I-P'_x),\qquad
c_0 := \frac{M^4}{n'^4}=\Bigl(\frac{L}{n}\Bigr)^4,\qquad
K := \frac1{M^4}\sum_{x\in\Lambda_M}P'_x .
\]

Then `T = c_0(I-K)` exactly on all of `L^2(mu)` (the sum has `M^4` anchors), and `0 <= T <= c_0 I`. For every `f in H_v`,

\[
\langle f,Tf\rangle = E_{n'}(f)
=\frac1{n'^4}\sum_x E_\mu[(f-P'_x f)^2]
=c_0\Bigl(\|f\|^2-\frac1{M^4}\sum_x\|P'_x f\|^2\Bigr),
\tag{1.1}
\]

because each `P'_x` is an orthogonal conditional-expectation projection in `L^2(mu)`. Since `Pf=f` on `H_v`,

\[
D_{\rm block}=P T P|_{H_v}=c_0(I-PKP)|_{H_v}.
\]

**Theorem 1.1 (exact relative-gap reformulation; `PROVED`).** With
\[
\gamma_v(K):=\inf_{0\ne f\in H_v}\frac{\langle f,(I-K)f\rangle}{\|f\|^2},
\qquad
\rho_{\rm ext}:=\sup_{0\ne f\in H_v}\frac{1}{M^4}\sum_x\frac{\|P'_x f\|^2}{\|f\|^2},
\]
one has
\[
\boxed{\ \lambda_{\min}(D_{\rm block})=c_0\,\gamma_v(K)
=c_0(1-\rho_{\rm ext}),\qquad \alpha_D=\frac1{c_0(1-\rho_{\rm ext})}.\ }
\tag{1.2}
\]
Equivalently, for every `g in L^2(mu)`,
\[
E_{n'}(Pg)\ \ge\ \lambda_0\, E_\mu[\operatorname{Var}(g\mid c)]
\tag{1.3}
\]
with `lambda_0 = c_0 gamma_v(K)` (since `Pg = g - E[g|c]`). Thus C06-L1 is exactly a uniform relative cube-chain Poincaré inequality on the fibre subspace `H_v`: on a fixed-aspect tower `c_0=(L/n)^4` is constant, so uniform `lambda_min(D_block) >= lambda_0 > 0` is equivalent to uniform `gamma_v(K_j) >= lambda_0/c_0 > 0`.

**Corollary 1.2 (sufficient full cube-chain gap; `PROVED`).** Let
\[
\gamma(K):=\inf_{g\perp 1}\frac{\langle g,(I-K)g\rangle}{\|g\|^2}
=\inf_{g\perp 1}\frac{E_{n'}(g)}{c_0\|g\|^2}.
\]
Since `H_v` is contained in the mean-zero subspace (`E[f|c]=0 => E[f]=0`), `gamma(K) <= gamma_v(K)`, hence

\[
\gamma(K)>0\quad\Longrightarrow\quad \lambda_{\min}(D_{\rm block})\ge c_0\,\gamma(K)>0,\qquad \alpha_D\le (c_0\gamma(K))^{-1}.
\tag{1.4}
\]

**Strictness of the sufficient condition (`PROVED` exact toy).** On the 2D `Z_2` flat-connection law (uniform over the four holonomy states `h in Z_2^2`), every cube exterior determines the holonomies, so `P'_x = I` on the gauge-invariant holonomy algebra, hence `E_{n'}(f)=0` for every nonconstant mean-zero holonomy character `f` (`gamma(K)=0`), while the coarse map sees all four holonomies, so `H_v={0}` and there is no fibre-margin violation. Thus `(CSG)` is a strictly stronger sufficient route, not a necessary condition; `checks.py` §D verifies this finite fact.

**Product-Haar baseline (`PROVED`/quoted).** At `beta_W=0`, in the full mean-zero space every nontrivial Fourier character supported on a nonempty set of link base sites is hit by at least `n'^4` cube anchors; a single-link character is hit by exactly `n'^4`, so its `T`-eigenvalue is `n'^4/n'^4=1`, giving `lambda_min(T|_{1^\perp})=1` and `gamma(K)=1/c_0` exactly (attained by single-link characters). In the gauge-invariant fibre sector, a unit-plaquette character is hit by `N_hit=(n'+1)^2 n'^2` cubes, giving `N_hit/n'^4=(1+1/n')^2`; this reproduces the quoted product-Haar values `lambda_min(D_block)=1` (full space) and `lambda_min(D_block^{gi})=(1+1/n')^2>1` (earlier report §4.2 / earlier report), with counts rechecked in `checks.py` §C.

**Finite 1D `Z_2` exact testbed (`PROVED` finite computation).** On `M=4`, `n'=2`, uniform product measure over `2^4=16` states, with `c_y=s_{2y}s_{2y+1}`: `checks.py` §A verifies `T=2(I-K)`, all 15 nonempty characters are `T`-eigenvectors with eigenvalue `hit/2`, `gamma(K)=1/2=1/c_0`, `lambda_min(D_block)=1` on the 12-dimensional fibre space `H_v` (coarse characters `{empty,{01},{23},{0123}}` removed), and the relative-gap identity `1=2(1-1/2)` exactly. This is a toy testbed only.

**Erratum to the inherited S1 witness (audit).** The abstract family `A=1, C=1/n', D=1/n'^2` has `T_S1=[[1,1/n'],[1/n',1/n'^2]]` with eigenvalues `0` and `1+1/n'^2>1`; it is not admissible against the automatic `0<=T<=c_0 I` for `c_0=1` in the cube-Dirichlet class (credit earlier report/earlier report; rechecked in `checks.py` §C). The upper edge `kappa<=alpha_D W/n'^2` remains an abstract block equality only.

---

## 2. Actual-Wilson top-rung theorem at strong coupling (`PROVED`, quoted v7 Thm 120/Cor 121 + exact constant audit)

Use the internal One Cube / v7 Thm 120-Cor 121 strong-coupling split inequality (as recorded in earlier report `H2_LINKED_CLUSTER` §1, earlier report §1, earlier report/earlier report): for actual 4D `SU(2)` Wilson on any legal torus (`M=2L`, `n'=2n<M`), with `beta_W >= 0`, set

\[
\xi:=\frac92\beta_W,\qquad q:=\frac{\xi}{1-\xi},\qquad
R_{n'}:=(2n'+3)^4+\frac{10(n'+2)^3\,\xi(8-5\xi+4\xi^2-\xi^3)}{(1-\xi)^5},
\]
\[
\alpha_{n'}:=\frac{(18n'-3)\beta_W}{4n'^2(1-\xi)},\qquad
\eta:=q\sqrt{\frac{R_{n'}}{(1-\alpha_{n'})\,n'^4}} .
\]
For `0 <= beta_W <= 1/100` and every `n' >= 8`, one has `xi <= 9/200 < 1`, `alpha_{n'} <= 141/24448 < 1`, `q <= 9/191`, and `q^2+eta < 1`. The split inequality `S(n',n;C_A,C_B)` holds with

\[
C_A=\frac{1}{(1-\eta)(1-\alpha_{n'})},\qquad C_B=\frac{1}{1-q^2-\eta}.
\tag{2.1}
\]
Restricting `C_A^{-1}\Pi_V+C_B^{-1}T_c \preceq L'=T` to `f in H_v` kills the coarse range `T_c` and yields `lambda_min(D_block) >= 1/C_A = (1-eta)(1-alpha_{n'})`; equivalently `alpha_D <= alpha_SDPI = 1/lambda_min(S_V) <= C_A`.

**Theorem 2.1 (actual 4D SU(2) Wilson top-rung fibre margin; `PROVED` via quoted v7 Thm. 120/Cor. 121).** On every legal torus `Lambda_M`, `M=2L`, `n'=2n<M`, at every `beta_W in [0,1/100]` and every `n' >= 8`,

\[
\boxed{\ \lambda_{\min}(D_{\rm block})\ \ge\ (1-\eta)(1-\alpha_{n'})
\ \ge\ \Bigl(1-\frac{272}{1000}\Bigr)\Bigl(1-\frac{141}{24448}\Bigr)
=\frac{2211937}{3056000}=0.723801374\ldots\ }
\tag{2.2}
\]
\[
\boxed{\ \alpha_D\le \alpha_{\rm SDPI}\le C_A<\frac{139}{100}=1.39\ }
\]
uniformly in `L`, aspect ratio and all `n' >= 8` (with `lambda_0 > 100/139 = 0.719424...`).

*Proof of the worst-case reduction and constants.* (i) `alpha_{n'}=\frac{\beta_W}{4(1-\xi)}(18/n'-3/n'^2)` is strictly decreasing in `n'` for `n'>=1`, so `alpha_{n'}<=alpha_8=(141/100)/(4*64*0.955)=141/24448`. (ii) `R_{n'}/n'^4=(2+3/n')^4+10c_1(1+2/n')^3/n'` with `c_1=\xi(8-5\xi+4\xi^2-\xi^3)/(1-\xi)^5>0`; both summands are strictly decreasing in `n'`, so `R_{n'}/n'^4` (and hence `eta^2`, with `alpha_{n'}` decreasing too) is strictly decreasing for `n'>=8`. (iii) `xi`, `alpha_{n'}`, `c_1`, `q` are increasing in `beta_W` on `[0,1/100]` (power-series coefficients of `c_1` are positive), so `eta^2` is increasing in `beta_W`; the worst case is `beta_W=1/100`, `n'=8`. Exact rational computation (`checks.py` §B) gives `eta_8^2=2774062654707657951/37764309024290713184`, `eta_8=0.2710299977... < 0.272`, and hence the rational bound displayed in (2.2), which is strictly larger than `100/139=0.71942446...`; `C_A<1/0.723801...<1.39`. ∎

*Scope.* `PROVED` only for the **top fine Wilson rung** in the stated strong-coupling window (`|beta_W|<=1/100`, `n'>=8`; the finitely many `n'<8` rungs are absorbed into a smaller `lambda_0` by finite-volume positivity below). At `beta_W=0` the exact product Haar value `lambda_min(D_block)=1` (full space) and `(1+1/n')^2` (gauge-invariant fibre) is stronger. Weak-coupling top-rung `beta_W>1/100` and all intermediate blocked laws are `OPEN` for actual Wilson; no `beta_W -> infinity` extrapolation is claimed. `checks.py` §B verifies `xi`, `q`, `alpha_8`, `R_8`, the rational inequality, monotonicity on `n'=8..64`, and monotonicity on `beta_W` grid `0.001..0.010`.

---

## 3. Tower extension, finite-rung positivity, and the precise failing lemma `(F_int)` (`OPEN`)

Consider a dyadic tower `L_j=2^j L_0`, `n_j=2^j n_0`, `n'_j=2n_j`, `M_j=2L_j`, `c_j` the block map at rung `j`, `mu^{(0)}` the actual fine Wilson law at a fixed coupling `beta_W` (or a telescoping coupling schedule), and `mu^{(j)}=(c_{j-1}\circ\cdots\circ c_0)_*\mu^{(0)}` for `j>=1`. At rung `j` define `K_j`, `H_{v,j}`, `gamma_v^{(j)}` as in §1 (`c_{0,j}=(L_j/n_j)^4=c_0` on a fixed-aspect tower). By Theorem 1.1:

\[
(F)\ \text{along the tower}\quad\Longleftrightarrow\quad
\exists\,a_0<\infty\ \text{with}\ \alpha_D(\mu^{(j)})\le a_0\ \forall j
\quad\Longleftrightarrow\quad
\exists\,\gamma_0>0\ \text{with}\ \gamma_v^{(j)}\ge\gamma_0\ \forall j .
\tag{3.1}
\]

**Lemma 3.1 (finite-rung strict positivity; `PROVED`).** For every finite torus and each finite rung `j>=0`, `mu^{(j)}` has a continuous strictly positive density with respect to product Haar on the coarse link group `SU(2)^{E_j}` (pushforward of the positive smooth Wilson density under the surjective smooth block homomorphism with compact fibres), and `H_{v,j}` contains no nonzero function measurable from the exterior of every translated cube; hence `lambda_min(D_block^{(j)})>0` and `alpha_D(mu^{(j)})<infty` at every fixed finite rung. The constant deteriorates with torus volume/rung; Lemma 3.1 is not uniform in `j,L`. (This extends earlier report/207 finite-volume positivity to all blocked laws.)

**Precise failing lemma `(F_int)`.**
> **`(F_int)`:** There exist constants `a_0<∞` (equivalently, on a fixed-aspect tower, `lambda_0>0` with `gamma_v^{(j)} >= lambda_0/c_0`) such that for **every** intermediate blocked law `mu^{(j)}`, `j>=1`, on every legal torus and every telescoping `beta_W`, one has `alpha_D(mu^{(j)})<=a_0`.

**Status of C06-L1.** By (3.1), the C06-L1 target is exactly the conjunction
\[
(F_0^{\rm weak})\ \wedge\ (F_{\rm int}),
\]
where `(F_0^{weak})` is top-rung uniform fibre margin for actual Wilson at general coupling (proved at `beta_W=0` exactly and for `beta_W<=1/100, n'>=8` by Theorem 2.1; `OPEN` for `beta_W>1/100`), and `(F_int)` is the **precise failing lemma**. No proof of `(F_int)` exists in the corpus and none is claimed here. The reason is structural: for `j>=1` the laws `mu^{(j)}` are not Wilson measures (they have no single-plaquette nearest-neighbour Wilson specification; v7 Remark 123), so the strong-coupling proof of v7 Thm 120 does not apply to them; finite-rung positivity (Lemma 3.1) gives no uniform constant; the inherited earlier report Cor 2.2/earlier report §4/earlier report chains only define/transport `alpha_D` and do not supply `(F_int)`.

**Sharp obstruction: general locality + positivity + RP + gauge invariance + Wilson plaquette form does not imply `(F_int)` (or `(F)`).**
- *Hidden-layer `SU(2) x Z2` (`COUNTEREXAMPLE` in the local product-Wilson Gibbs class; earlier report Thm 3.1/Cor 3.3, constants rechecked here):* with a forgotten ordered `Z2` layer and `m=tanh beta_2`,
  \[
  E'_{n'}(f_\gamma)\le 48rn'^4(1-m)\le 96rn'^4e^{-2\beta_2},\qquad r=M/n'=L/n,
  \]
  so along any fixed-aspect tower with `beta_{2,j}` growing like `2 log n_j'`, `lambda_min(D_block^{(j)})<= epsilon_j -> 0`. The Z2 layer is orthogonal to the SU(2) coarse map, so `W` and `kappa` are unchanged; `alpha_D -> infinity`. This model is not actual `SU(2)` Wilson.
- *Local 4D ordered Ising Gibbs (`COUNTEREXAMPLE` in the local finite-range positive Gibbs class; earlier report Thm 2.1):* block-product coarse variables `c_e=tau_a tau_b`, `f=sum_x tau_x in H_v`, `lambda_min(D_block) <= C(K,d)^2/M^d -> 0` in `d=4`. Again not actual Wilson.

Consequently any actual-Wilson proof of `(F_int)` must use a property specific to pure `SU(2)` Yang-Mills (curvature coupling / absence of a forgotten local topological layer or hidden local order; c.f. earlier report for the curvature-coupled route). `(CSG)` (Corollary 1.2) is an alternative sufficient hypothesis on every rung, but is strictly stronger than fibre margin and is likewise unproved for `mu^{(j)}`.

**Exact missing estimate list for C06-L1.**
1. `(F_0^{weak})`: actual-Wilson top-rung uniform fibre margin for `beta_W>1/100` along arbitrary legal tori/aspects (strong-coupling proof stops at `beta_W<=1/100`; low-temperature flat-sector visibility is only a sketch, earlier report).
2. `(F_int)` / uniform `gamma_v^{(j)}`: fibre margin for all blocked non-Wilson laws `mu^{(j)}`, `j>=1`, across all dyadic rungs (the named failing lemma).
3. Alternative stronger sufficient input: uniform cube-chain spectral gap `gamma(K_j)>=gamma_0>0` on all mean-zero functions of every `mu^{(j)}` (would give `lambda_0=c_0 gamma_0`; exact at `beta_W=0` with `gamma_0=1/c_0`).
4. Exact finite constants: `c_0=(L/n)^4`, `lambda_0=c_0 gamma_v`; for the top strong-coupling rung `lambda_0 >= 2211937/3056000` at `|beta_W|<=1/100, n'>=8`.

---

## 4. Checks and reproducibility

`the working archive report/checks.py` -> `the working archive report/checks.log`: **78 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, exit 0. Sections:
- **§A:** rational 3x3 block identities (`c0=5`, `D=[[3,1],[1,3]]`, `lambda_min(D)=2`, `lambda_max(PKP)=3/5`, `lambda_min(D)=c0(1-lambda_max(PKP))`, strict sandwich); exact 1D `Z_2` `M=4,n'=2,beta=0` 16-state testbed (`T=c0(I-K)`, character eigenvectors, `gamma(K)=1/c0`, `lambda_min(D_block)=1`, coarse projection `Q`).
- **§B:** exact v7 strong-coupling constants at `beta_W=1/100`: `xi=9/200`, `q=9/191`, `alpha_8=141/24448`, `R_8=34247687095156271/254194901951`, `eta_8^2=2774062654707657951/37764309024290713184 < (272/1000)^2`, certified `lambda_min > 2211937/3056000 > 100/139 > 0.7194`, monotonicities in `n'` and `beta_W`.
- **§C:** product-Haar cube-hit counts `(n'+1)^2n'^2/n'^4=(1+1/n')^2` and single-link count `n'^4`, `c0` identity, hidden-loop count `M n'^3=r n'^4`, hidden-layer energy algebra `4*n'^{-4}*count*24n'^4*(1-m)/2=48rn'^4(1-m)`, `1/(x+1)<=1/x` algebra for `1-tanh beta<=2e^{-2 beta}`, S1 `c0=1` admissibility erratum (`det=0`, `lambda_max=1+1/n'^2>1`).
- **§D:** 2D `Z_2` flat-sector toy showing `(CSG)` (`gamma(K)=0` on nonconstant mean-zero holonomy functions) is strictly stronger than fibre margin (`H_v={0}`).

**Credits / inputs (read-only):** earlier report (`REPORT.md`, `checks.py`), earlier report, earlier report, `campaigns/report/C11/DOSSIER.md`, earlier report, earlier report, earlier report, earlier report, earlier report (`H2_LINKED_CLUSTER` v7 Thm 119/120 constants), earlier report, earlier report, earlier report, earlier report/207 (finite-volume positivity), earlier report/earlier report (S1 admissibility flag), earlier report/earlier report/earlier report/earlier report/earlier report/earlier report/earlier report sibling claims (lane coordination, no proof duplication). External inputs: none new; no unlicensed material copied.

**Lane overlap:** No duplication: C06-L2 curvature-coupled estimates are earlier report; C06-L3 exact `(W)<->M2` constants/certificates are earlier report/earlier report/earlier report/earlier report; C06-L4 hidden-layer counterexample is earlier report/earlier report; C06-L5 small-torus spectra are earlier report/earlier report; C06-L8 missing-estimate DAG/ledger is earlier report/earlier report. This slot's unique outputs are the exact relative-gap reduction of C06-L1, the certified strong-coupling actual-Wilson top-rung theorem, and the precise failing intermediate-law lemma `(F_int)` with sharp non-Wilson obstructions.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
