# Actual-Wilson H2 at positive coupling: four-block reduction, small-beta finite-torus theorem, and the exact failing tower lemma

## Integrator card

- **Exact claims/labels:**
  1. **Four-block full-space H2 criterion (`PROVED`, exact algebra):** for every gauge-invariant fine law, equivariant surjective block map, and `n',n>=2`, `L^2=U A'^c \oplus H_\perp \oplus W \oplus K_g`; full-space `S(n',n;C_A,C_B)` is equivalent to the gauge-invariant split inequality on `A'` plus `C_A >= 1/\lambda_min(L_{KK})` and the coupled `W`-Schur condition `C_B^{-1}T_c|_W \preceq L_{WW}-L_{WK}(L_{KK}-C_A^{-1}I)^{-1}L_{KW}`. The two-block formula `S_full <=> S_gi \wedge C_A >= 1/\lambda_min^\perp` (with `C_B` unchanged) is false as a general theorem.
  2. **Small-beta actual 4D SU(2) Wilson H2, finite legal torus (`PROVED`):** at `beta_W=0` the full-space H2 form at any `C_A>1,C_B>1` and the gauge-invariant form at `C_A'=(n'+1)/(n'+2)<1, C_B'=3/2` have explicit uniform spectral gaps. Under the bounded-density change of variables to product Haar, the fine/coarse conditional expectations converge in operator norm as `beta_W -> 0`; hence for every fixed legal torus there is `beta_1>0` such that for `0<beta_W<beta_1` both gauge-invariant and full-space `(H2)` hold with these constants. The single-link `K_g` vector gives `C_A^{min,full}(beta_W)>1>C_A^{min,gi}(beta_W)` for small `beta_W>0`.
  3. **Audit repairs (`PROVED`):** the old two-block proof step `Q=T_c=0` on `A'^\perp` is false (`W` carries `Q=I,P=0,T_c!=0`); the positive-beta finite-dimensional analyticity sentence in the prior small-beta gauge-invariant proof is not valid for continuous-link `L^2` and is repaired here by an explicit product-Haar gap plus operator-norm continuity. The prior `C_B^{min,full}=C_B^{min,gi}` claim is not proved and is replaced by the `W`-Schur criterion.
  4. **Sharp failing lemma for the open target (`OPEN`):** actual-Wilson `(H2)` for all `beta_W>0`/all tori and `(H2)_diag` along dyadic towers remain `OPEN`. The shortest chain fails at the all-rung uniform split inequality with summable `C_B`-excess for the intermediate non-Wilson block laws; top-step Wilson strong-coupling bounds and finite-volume perturbation do not supply it.
- **Scope:** exact finite-dimensional/operator algebra, product-Haar finite-torus small-beta analysis of the actual 4D SU(2) Wilson measure, and constrained pure-link/2D/1D exact checks. No weak-coupling uniform-in-torus bound, no intermediate-law H2 theorem, no continuum/mass-gap claim.
- **Constants:** `C_A'=(n'+1)/(n'+2)`; `C_B'=3/2`; `beta_W=0` full-space gap `min(1+2/n'-1/C_A, (1-1/C_B)(1+2/n), 1-1/C_A, 1-1/C_B)`; single-link deep-floor coefficient `3/(4n'^4)` (`3/64,3/1024,1/1728,3/16384` for `n'=2,4,6,8`); exact 2D Z2 `W`-floors `5963867/5900463` and `273/269`; 1D Z2 exact `W`-floor `6/7` and `<g,L'g>=11/8`, `<g,T_cg>=3/4`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction`/integer, deterministic).
- **One-line public summary:** A corrected four-block reduction and a rigorous finite-volume small-coupling theorem settle the positive-beta full-vs-gauge-invariant relation for actual 4D SU(2) Wilson H2, while isolating the exact uniform tower lemma that keeps the full `(H2)_diag` target open.
- **Opening exploited:** the gauge-compression programme (full vs gauge-invariant frontier), its positive-beta single-link floor and its two-block correction, the constrained pure-link forward separators (which prove `BP_loc` but are not actual Wilson), and the exact product-Haar H2 frontier/spectral-gap identities.
- **Ledger item moved:** actual-Wilson `(H2)_diag` and `(H2)` on gauge-invariant/full space at `beta_W>0` - full-space reduction corrected, finite-volume positive-beta actual-Wilson H2 proved for both spaces in the small-coupling regime, and the all-rung tower lemma isolated as the exact remaining obstruction.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson at positive coupling, fixed finite torus (`PROVED`).** The small-beta gauge-invariant split inequality and full-space split inequality hold for `0<beta_W<beta_1` with explicit constants, and the full-space `C_A` minimum is strictly above `1` while the gauge-invariant `C_A` minimum is strictly below `1`. This is finite-volume and non-uniform in the torus/cube size; it is not a weak-coupling or continuum result.
2. **The full-space reduction is four-block, not two-block (`PROVED`, corrects the inherited two-block statement).** The space `A'^\perp` splits as `W\oplus K_g`, with `W=U((A'^c)^\perp)`. On `W`, `Q=UU^*=I`, `P=I-Q=0`, and `T_c=U L_c U^*` is nonzero. Hence full-space H2 is not obtained from the gauge-invariant problem by merely raising `C_A`; there is an extra `W`-block `C_B`/Schur condition. Exact 1D and 2D Z2 models exhibit `W` vectors with `Qg=g`, `Pg=0`, `T_cg!=0` and exact `W`-floors `6/7`, `5963867/5900463>1`, `273/269>1`.
3. **The inherited small-beta gauge-invariant proof (`PROVED` repair).** The earlier proof asserted the `beta_W=0` quadratic form is a finite sum of analytic functions on a finite-dimensional `A'_0`. For continuous `SU(2)` links `A'_0` is infinite-dimensional. The conclusion is nevertheless true: at `beta_W=0` one has a uniform spectral gap on the whole mean-zero `L^2`, and after identifying `L^2(mu_beta)` with product-Haar `L^2` via the bounded density `sqrt(rho_beta)`, the conditional-expectation projections converge in operator norm as `beta_W->0`. Thus the gap persists for small positive `beta_W`.
4. **Exact remaining obstruction (`OPEN`).** For actual 4D Wilson, weak-coupling/uniform-in-torus `(H2)` and the diagonal `(H2)_diag` remain open. The shortest proof chain requires a scale-uniform split inequality with summable `C_B`-excess at every intermediate non-Wilson block law; the Wilson-only strong-coupling theorem has a non-summable scale-independent `C_B=1+O(beta_W)` band and does not apply to intermediate laws. The constrained pure-link `BP_loc` counterexamples and the Gaussian all-chaos barrier do not touch actual Wilson.

---

## 1. Setting, definitions, and source fidelity

Let `Lambda_M=(Z/MZ)^4`, `M=2L`, straight-path block map `c_{y,mu}(U)=U_{2y,mu}U_{2y+e_mu,mu}` (`b=2`), cube sides `n'=2n>=4` (or the stated toy values), `L>=2n+4`. For a gauge-invariant fine law `mu'` on `G^{E'}`, `G` compact (in particular `SU(2)`), `mu^c=c_*mu'`, write:

- `A'=L^2(mu')^{G^{V'}}`, `A'^c=L^2(mu^c)^{G^V}`, `A'^\perp` orthogonal complement;
- `U:A'^c->L^2(mu')`, `(UF)(U)=F(c(U))`, an isometry; `Q=UU^*`, `P=I-Q`;
- `P'_x=E_{mu'}[ . | sigma(links outside cube V'_x)]`, `L'=n'^{-4} sum_x (I-P'_x)`;
- `L_c=n^{-4} sum_y (I-Q_y^c)`, `T_c=U L_c U^*`.

The gauge-invariant H2 split inequality `S(n',n;C_A,C_B)` (One Cube Def. 99) is
\[
\frac{\mu'(\operatorname{Var}(f\mid c))}{C_A}+\frac{E_n^c(E[f\mid c])}{C_B}\le E'_{n'}(f)
\quad\text{for every real }f\in A',\qquad E'_{n'}(f)=\langle f,L'f\rangle_{\mu'},
\]
equivalently `L' >= C_A^{-1}P + C_B^{-1}T_c` on mean-zero `A'` (since `P=I-Q` and `E[f|c]` is the coarse measurable projection). Full-space H2 denotes the same inequality for all real `f` in `L^2(mu')`.

**Source fidelity.** `S` is defined on `A'` (physical/gauge-invariant functions). The old gauge-compression claim that the `A'` inequality is equivalent to the full-`L^2` inequality by compression alone is false; the correct decomposition is Theorem 1. At `beta_W=0`, product Haar has `C_A^{min,gi}=n'/(n'+2)` and uniform sharp `C_B^{min}=1`; the fine/coarse gauge-invariant support counts are `N'=n'^3(n'+2)` and `L'>=1+2/n'` on nonconstant gauge-invariant modes. Wilson at `beta_W>0` is not a Haar refinement and no exact gauge slice is used.

---

## 2. Theorem 1 (four-block compression criterion) - `PROVED`

**Theorem 1.** For every finite-lattice gauge-invariant probability law `mu'` and equivariant surjective block map `c`:
\[
L^2(mu')=U A'^c\oplus H_\perp\oplus W\oplus K_g,\qquad
A'=U A'^c\oplus H_\perp,\qquad
A'^\perp=W\oplus K_g,
\]
orthogonally, where
\[
H_\perp=A'\cap\ker U^*,\quad W=U((A'^c)^\perp),\quad K_g=A'^\perp\cap\ker U^*=A'^\perp\cap\ker Q.
\]
On these blocks:
\[
\begin{array}{c|ccc}
 & Q & P=I-Q & T_c=U L_c U^*\\ \hline
U A'^c & I&0& U L_c U^* \\
H_\perp & 0&I&0\\
W & I&0& U L_c|_{(A'^c)^\perp} U^*\ (\text{nonzero in general})\\
K_g & 0&I&0
\end{array}
\]
Writing `L'=[[L_{WW},L_{WK}],[L_{KW},L_{KK}]]` on `W\oplus K_g` (with `L_{KK}>0` at finite beta on a finite torus), full-space `S(n',n;C_A,C_B)` on mean-zero `L^2(mu')` is equivalent to
\[
\begin{cases}
S^{gi}(n',n;C_A,C_B)\ \text{on }A',\\[1mm]
L_{KK}-C_A^{-1}I\succeq0,\\[1mm]
C_B^{-1}T_c|_W\ \preceq\ L_{WW}-L_{WK}(L_{KK}-C_A^{-1}I)^{-1}L_{KW}.
\end{cases}\tag{2.1}
\]
In particular, if `L_{WK}=0` and `T_c|_W` is `U L_c U^*`, the `W` condition gives the independent floor
\[
C_B\ \ge\ \max_{0\ne F\in(A'^c)^\perp}\frac{E_n^c(F)}{E'_{n'}(UF)}.\tag{2.2}
\]
Thus full-space H2 is not in general `S_gi \wedge C_A >= 1/\lambda_min^\perp`, and the full-space `C_B` frontier can differ from the gauge-invariant one.

*Proof.* `U` is an isometry: `||UF||_{mu'}^2=||F||_{mu^c}^2`. Gauge equivariance with surjective `rho` gives `U A'^c\subset A'` and `U^*A'\subset A'^c`; hence `A'=U A'^c\oplus H_\perp` with `H_\perp=A'\cap\ker U^*`. The orthogonal complement of `Range U=U A'^c\oplus W` is `ker U^*=H_\perp\oplus K_g`, and `Range U` is orthogonal to `A'` on `W` by `<UF,h>=<F,U^*h>=0`. On `Range U`, `Q=I`; on `ker U^*`, `Q=0`. On `ker U^*`, `T_c=U L_c U^*=0`; on `W`, `U^*` is unitary onto `(A'^c)^\perp` and `L_c` preserves `(A'^c)^\perp` because each coarse cube conditional expectation commutes with the coarse gauge average, so `T_c|_W` has the same spectrum as `L_c|_{(A'^c)^\perp}`. Gauge averaging `Pi` commutes with `P'_x`, `Q`, `T_c` because Haar is invariant and `c` is equivariant, so `L'` preserves `A'` and `A'^\perp`, and the compressed inequality on `A'` is exactly `S^{gi}`. On `W\oplus K_g`, `P=I` on `K_g` and `P=0` on `W`, while `Q=0` on `K_g` and `Q=I` on `W`, so the quadratic form is blockwise `L_{KK}-C_A^{-1}I` and `L_{WW}-{C_B}^{-1}T_c` with cross term `L_{WK}`. The Schur complement theorem gives (2.1). ∎

**1D/2D exact witnesses (checks A, B).** On the 1D Z2 cycle `M=4`, `b=2`, `n'=2`, Polyakov weight `1+m(-1)^{sum U}`, `m=1/2`, the full 16-dimensional algebra gives `Pi g=0`, `Qg=g`, `Pg=0`, `T_cg!=0`, `<g,L'g>=11/8`, `<g,T_cg>=3/4`, and `W`-floor `6/7`. On the 2D Z2 `4x2->2x1` Wilson weight `prod_p(2+s_p)` (`m=1/2`), exact enumeration of all `2^{16}` configurations for the lifted coarse character `F=0110` gives `Z=16842752`, `E^c_1(F)=131074/66049`, `E'_2(F\circ c)=45918/23387`, ratio `5963867/5900463>1`; in the one-plaquette twisted sector `Z=16711680`, `E^c=2`, `E'=538/273`, ratio `273/269>1`. These reproduce the corrected block algebra and refute the blanket assertion `Q=T_c=0` on `A'^\perp`.

---

## 3. Theorem 2 (small-beta actual-Wilson H2, finite legal torus) - `PROVED`

**Theorem 2.** Fix a legal 4D torus (`b=2`, `n'=2n`, `L>=2n+4`) and standard SU(2) Wilson measure
\[
d\mu_\beta(U)=Z(\beta)^{-1}\exp\big((\beta_W/2)\sum_p \chi_{1/2}(U_p)\big)\,dU,\qquad \beta_W\ge0.
\]
Then:

1. (**Product-Haar uniform gaps, `PROVED`.**) At `beta_W=0`:
   - for every `C_A>1`, `C_B>1`, the full-space form `L' - C_A^{-1}P - C_B^{-1}T_c` satisfies on mean-zero `L^2(Haar)`
     \[
     L'-C_A^{-1}P-C_B^{-1}T_c\ \succeq\ \varepsilon_{C_A,C_B}I,\qquad
     \varepsilon_{C_A,C_B}=\min\!\Big(1+\frac2{n'}-\frac1{C_A},\ \big(1-\frac1{C_B}\big)\big(1+\frac2n\big),\ 1-\frac1{C_A},\ 1-\frac1{C_B}\Big)>0;
     \]
   - for `C_A'=(n'+1)/(n'+2)<1` and `C_B'=3/2`, the gauge-invariant form on mean-zero `A'` satisfies
     \[
     L'-C_A'^{-1}P-C_B'^{-1}T_c\ \succeq\ \varepsilon' I,\qquad
     \varepsilon'=\min\!\Big(1+\frac2{n'}-\frac1{C_A'},\ \frac13\big(1+\frac2n\big)\Big)>0.
     \]
2. (**Continuity to positive coupling, `PROVED`.**) On the finite torus `rho_beta=d\mu_beta/dHaar` converges to `1` in `L^\infty`. Under the unitary `L^2(\mu_\beta)\to L^2(Haar)`, `h=f\sqrt{\rho_\beta}`, each conditional expectation `P'_x`, `Q`, coarse cube expectation and `L_c` is a bounded-density conjugate whose Haar-space representative converges in operator norm to its `beta_W=0` representative as `beta_W\to0`. Hence for some `beta_1>0` and all `0<beta_W<beta_1`:
   - `S^{gi}(n',n;C_A',C_B')` holds with `C_A'=(n'+1)/(n'+2)<1`, `C_B'=3/2`;
   - `S^{full}(n',n;C_A,C_B)` holds for every fixed `C_A>1,C_B>1` (with `beta_1` depending on `C_A,C_B`).
3. (**Strict full vs gauge-invariant `C_A` separation, `PROVED`.**) For small `beta_W>0`, the single-link mean-zero vector `k_e=\chi_{1/2}(U_e)-\mu_\beta(\chi_{1/2}(U_e))` lies in `K_g` (residual gauge transformations supported on odd vertices fix `c` and act transitively on each link) and has
   \[
   \frac{\langle k_e,L'k_e\rangle}{\|k_e\|^2}=1-\frac{3}{4n'^4}\beta_W^2+O(\beta_W^3)<1,
   \]
   so every full-space feasible `C_A` satisfies `C_A>1`; meanwhile `C_A^{min,gi}<C_A'<1`. Hence `C_A^{min,full}(beta_W)>1>C_A^{min,gi}(beta_W)`.

*Proof of product-Haar gaps.* At `beta_W=0`, fine ANOVA on individual links diagonalises `L'` with eigenvalue `N'(S)/n'^4` on support `S`; every nonempty `S` has `N'(S)>=n'^4` (a fixed link lies in `n'^4` cubes), and every nonzero gauge-invariant component is a cycle with `N'(S)>=n'^3(n'+2)`. Similarly `L_c>=I` on coarse mean-zero, `L_c>=(1+2/n)I` on coarse gauge-invariant mean-zero, and the block covering inequality `N'(\pi(T))>=b^4N_c(T)` gives `L'>=T_c` on `Range U`. Also `L'` commutes with `Q` and `Pi` because on each union-of-blocks ANOVA sector `L'` is scalar and `Range U` sits inside it. Evaluating the four blocks of Theorem 1:
- `H_\perp`: `P=I,T_c=0`, `L'>=(1+2/n')I`; form `\ge(1+2/n'-1/C_A)I`.
- `U A'^c_0`: `P=0`, `L'>=T_c>=(1+2/n)I`; form `\ge(1-1/C_B)(1+2/n)I`.
- `W`: `P=0`, `T_c>=I`, `L'>=T_c`; form `\ge(1-1/C_B)T_c\ge(1-1/C_B)I`.
- `K_g`: `P=I,T_c=0`, `L'>=I`; form `\ge(1-1/C_A)I`.
Taking the minimum gives `\varepsilon_{C_A,C_B}>0`. For gauge-invariant `A'`, the `H_\perp` and `U A'^c_0` bounds give `\varepsilon'>0` at `C_A'<1,C_B'=3/2`. ∎

*Proof of continuity.* With `h=f\sqrt{\rho_\beta}`, the conditional expectation under `\mu_\beta` represented on Haar `L^2` is
\[
\widetilde P_x^\beta h=\sqrt{\rho_\beta}\,
 \frac{E_{\rm Haar}[h\sqrt{\rho_\beta}\mid F_x]}{E_{\rm Haar}[\rho_\beta\mid F_x]},
\]
and `\widetilde Q_\beta` has the same form with `F_x` replaced by `\sigma(c)`. Since `\rho_\beta\to1` uniformly and `E_{\rm Haar}[\rho_\beta\mid F]\to1` uniformly with a positive lower bound, `||\widetilde P_x^\beta-P_x^0||_{op}\to0`, `||\widetilde Q_\beta-Q_0||_{op}\to0`, and similarly `||\widetilde L'_\beta-L'_0||_{op}\to0`. The coarse measure `\mu^c_\beta` has density `\rho^c_\beta(V)=E_{\rm Haar}[\rho_\beta\mid c=V]\to1` uniformly; together with `\sqrt{\rho_\beta}\to1` this gives `||\widetilde T_c^\beta-T_{c,0}||_{op}\to0`. Therefore the conjugated form differs from its `\beta_W=0` value by `o(1)` in operator norm on mean-zero `L^2`; a fixed positive lower bound persists. ∎

*Proof of (3).* For `b=2` every fine link has at least one odd vertex endpoint; gauge transformations acting only at odd vertices fix `c` (because `rho(g)_y=g_{2y}=I`), so a mean-zero single-link function has `E[f|c]=0` and lies in `K_g`. The displayed expansion is the exact SU(2) high-temperature computation: for a cube containing `e` at a corner, `d-1=3` backward plaquettes contain `e` and no other interior link; the exact Weingarten integral `\int_{SU(2)}tr(U)tr(UA)dU=\frac12 tr A` gives `||P'_x f||^2=\frac34\beta_W^2+O(\beta_W^3)`, and the other cubes contribute nonnegative terms, hence the Rayleigh quotient is `<=1-(3/(4n'^4))\beta_W^2+O(\beta_W^3)<1`. The Taylor remainder is uniform on a fixed finite torus because `rho_\beta` and its derivatives are uniformly bounded for `|beta_W|<=1`; the coefficients match the inherited single-link computation. ∎

**Scope.** Theorem 2 is finite-volume in the mathematical sense: the torus is fixed, `beta_1` and the constants are not uniform in `L,n'`, and no statement is made at `beta_W>=beta_1`, at crossover `beta_W~2.2`, or along a dyadic tower. It resolves the status of actual-Wilson `(H2)` on `A'` and full `L^2` for the small-coupling fixed-torus regime and settles the positive-beta full-vs-invariant `C_A` relation.

---

## 4. Shortest proof chain and exact failing lemma for the open target

The shortest complete chain to actual-Wilson `(H2)` on `A'` at `beta_W>0` on all tori is:

1. definitions/compression to `A'` (`PROVED`, Theorem 1 restricted to `A'`);
2. for each legal scale `n'=2n` and fixed torus: `S^{gi}(n',n;C_A,C_B)` with constants independent of the fine scale/torus (`OPEN` in the weak-coupling/uniform range; `PROVED` at `beta_W=0`, at small `beta_W` by Theorem 2 on fixed tori, and at strong coupling top-step for the pure Wilson measure with non-summable `C_B=1+O(beta_W)`);
3. bootstrap across dyadic scales: `C_{A,j}<=C_A`, `\prod_{i=j}^k C_{B,i}<=\Gamma` uniformly in `k,j` (`(H2)_diag`). This needs step (2) at every intermediate blocked law `mu^{(j)}`, `0<j<k`, which is not a Wilson measure (it already has non-Wilson coarse plaquette and nearest-neighbour activities); no proof or uniform estimate exists.

For **full-space** `(H2)`, replace step 1 by Theorem 1: additionally require uniform control of `L_{KK}-C_A^{-1}I` and of the `W`-Schur complement (2.1)/(2.2). The single-link vector gives the exact `K_g` floor `C_A>1` at small `beta_W`; the `W` floor at positive `beta_W` can exceed `1` in exact finite Z2 models (`5963867/5900463`, `273/269`), while whether `W` dominates the full-space frontier for actual 4D SU(2) Wilson is `OPEN`.

**Sharp failing lemma (`OPEN`).** There is no proved scale-uniform one-step inequality for the intermediate block-spin laws: explicitly, for every dyadic tower the missing input is a constant `C_A<infty` and summable `delta_j>=0` with `sum_j delta_j<infty` such that for all `j=1..k`, all tori and couplings in the target range,
\[
S\big(n_j,n_{j-1};\,C_A,\,1+\delta_j\big)\quad\text{holds for }\mu^{(j)},\qquad
C_{A,j}\le C_A,\quad \prod_{i=j}^k C_{B,i}\le e^{\sum_i\delta_i}.
\]
No candidate proves this: the product-Haar/`beta_W=0` proof does not apply at `beta_W>0` (Wilson is not a Haar refinement); the strong-coupling top-step bound applies only to the pure Wilson law and has `delta_j` bounded below independently of `n_{j-1}`; finite-volume perturbation has constants growing with the torus; constrained pure-link `BP_loc` counterexamples and Gaussian all-chaos barriers are outside the actual Wilson class. This is the precise failing lemma separating the positive-beta finite-torus results of Theorem 2 from the full `(H2)` and `(H2)_diag` targets.

---

## 5. Checks, constants, and inherited-claim audit

`checks.py` (pure stdlib, exact `Fraction`/integer) verifies:
- **§A:** full 16-dimensional 1D Z2 `M=4->2` algebra: `[Pi,Q]=[Pi,L']=[Pi,T_c]=0`; `Pi g=0`, `Qg=g`, `Pg=0`, `T_cg!=0`; `<g,L'g>=11/8`, `<g,T_cg>=3/4`, `||g||^2=1`; `W`-floor `6/7`; four-block dimensions sum to `16` with `W` nonzero.
- **§B:** exact enumeration of all `2^{16}` configurations of the 2D Z2 `4x2->2x1` toy: `Z=16842752`, `E^c=131074/66049`, `E'=45918/23387`, floor `5963867/5900463`; twisted `Z=16711680`, `E^c=2`, `E'=538/273`, floor `273/269`.
- **§C:** exact cube-neighborhood counts (`n'^4`, `n'^3(n'+1)`, `n'^3(n'+2)` for `n'=2,3,4`), product-Haar ratios, and single-link coefficients `3/(4n'^4)`.
- **§D:** positivity of the `beta_W=0` full-space and gauge-invariant gaps for `n'=4,6,8`.

**Inherited-claim audit.**
1. The earlier two-block theorem (`S_full <=> S_gi \wedge C_A >= 1/\lambda_min^\perp`, `C_B^{min,full}=C_B^{min,gi}`) is **refuted as a general theorem** by Theorem 1 and the exact `W` witnesses. Its correction (the four-block Schur system) was already indicated by the exact 2D Z2 `W`-floor calculation; here the full criterion and exact 1D/2D checks are supplied. The positive-beta 4D small-beta `C_A` separation survives because the single-link vector lies in `K_g`.
2. The earlier positive-beta finite-torus gauge-invariant proof invoked a finite-dimensional `A'_0`; that sentence is invalid for continuous `SU(2)` links. Theorem 2 repairs it with explicit `beta_W=0` spectral gaps and bounded-density operator-norm continuity.
3. The `C_B` equality clause of the earlier positive-beta theorem is **not proved**; it requires `L_{WK}=0` plus the `W` floor (or the full Schur condition). Whether the `W` block is active for actual 4D Wilson remains `OPEN`.
4. The actual-Wilson small-beta single-link coefficient `3/(4n'^4)` is reproduced exactly; the high-temperature `SU(2)` Weingarten identity and cube counts are consistent. The pure-link `BP_loc` separation theorems and the Gaussian all-chaos barrier are not actual-Wilson results and do not close or refute actual 4D `SU(2)` `(H2)`.

---

## 6. Labels, credits, and remaining targets

- **`PROVED`:** Theorem 1 (four-block full-space H2 criterion); product-Haar `beta_W=0` uniform gaps; bounded-density operator-norm continuity; Theorem 2 (small-beta finite-torus actual 4D SU(2) Wilson gauge-invariant and full-space H2 with explicit constants; strict `C_A` separation); exact finite 1D/2D checks.
- **`COUNTEREXAMPLE` (general algebra / finite toy):** two-block equivalence and "`Q=T_c=0` on `A'^\perp`"; exact `W`-floor `>1` in the positive-beta 2D Z2 toy.
- **`OPEN`:** actual 4D SU(2) Wilson `(H2)` for all `beta_W>0`/all tori with uniform constants; intermediate-law `(H2)` and `(H2)_diag`; active `W`-dominance for actual Wilson; `C_B^{min,full}=C_B^{min,gi}` for actual Wilson; weak-coupling/continuum mass gap.
- **Credits.** Internal predecessors: the gauge-compression programme (exact decomposition, product-Haar H2 frontier and single-link floor, two-block correction and 2D Z2 exact `W`-floor), the positive-beta finite-torus small-coupling separation, the product-Haar/SU(2) fusion constants, the constrained pure-link `BP_loc`/forward separator reports, and the Gaussian all-chaos barrier. External literature is cited only as context and supplies no 4D weak-coupling H2 input (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Alpoge-Sussman cite-only; 3D/2D/abelian works such as Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Francescato Hexagon 2612.00919v3/2612.03348v2 are different regimes and not inputs). No external files or unlicensed material copied.
- **Reproduce:** `python3 checks.py > checks.log` (exit 0; exact arithmetic, no external packages).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
