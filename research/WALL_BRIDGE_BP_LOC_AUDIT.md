# Wall-bridge separators: nonabelian `BP_loc`, single-class controls, layered hidden modes, and a finite-`n` constant audit

**Scope.** Constrained pure-link/layered gauge classes and finite algebra; no actual finite-β 4D SU(2) Wilson step is closed. Labels: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 1. Nonabelian `BP_loc` in the flat-refinement separator (`PROVED`)

Let `G` be any finite group, `|G|>1`, `n_0≥2`, even `L_0≥2n_0+4`, `b=2^k`, fine torus `Λ_{bL_0}`, `L_f=bL_0`, `n_k=bn_0`. Let `c_b` be the straight-path block map and
\[
d\mu_G(U)=Z_0^{-1}\mathbf 1\{c_b(U)\text{ flat}\}\,d\mathrm{Haar}(U).
\]
Let `Z(U)=[h(c_b(U))]` be the simultaneous-conjugacy-class label of the coarse holonomy. Then `µ_G` satisfies `(H2)(1,1,1)`, has `D=15\log(N_G/|G|)` (`N_G=|Hom(Z^4,G)|`), fails full `BP` and `(H1)` for every positive constant, and
\[
BP_{\rm loc}(n_k,1)\quad\text{holds with }\varepsilon=(n_k/L_f)^4=(n_0/L_0)^4 .
\]

**Proof.** (i) The cube-resampling operator `K=L_f^{-4}\sum_x P_x` is an average of conditional-expectation projections `P_x`, hence `0≤K≤I` and `K\mathbf1=\mathbf1`. (ii) `Z` is measurable from links outside every fine cube: a cube of side `bn_0` meets coarse block base indices in windows of at most `n_0+1` consecutive values per coordinate, and `L_0≥2n_0+4` leaves a complementary coarse basepoint whose four coordinate loops avoid the cube. (iii) Every zero-mean local gauge-invariant `f` (support box side `≤L_f/2`) lies in `V_0=L^2(σ(Z))^\perp`: its coarse projection is contractible, every flat connection on it is pure gauge, and for nonabelian `G` lifting a coarse trivializing gauge blockwise to fine vertices preserves straight-path products and the Haar fibre law; gauge invariance makes `E[f|c_b=V]` constant over all flat `V`. (iv) Hence `E[f|Z]=0`, and for every `g∈V_0` the gauge-invariant coarse conditional expectation satisfies `E[g|c_b]=0` by the tower property. (v) The straight-path Haar refinement split inequality with `(1,1)` holds for every compact `G`, so
\[
E'_{n_k}(g)\ge \mu_G(\operatorname{Var}(g|c_b))+E^c_{n_0}(E[g|c_b])=\|g\|_2^2,
\]
while `E'_{n_k}(g)=(L_f/n_k)^4\langle g,(I-K)g\rangle`. Thus `\langle g,(I-K)g\rangle\ge(n_k/L_f)^4\|g\|_2^2` on `V_0∩L_0^2`. (vi) Since `K≥0`, its spectrum on this subspace lies in `[0,1-(n_k/L_f)^4]`, giving `\|K^t g\|_2\le(1-\varepsilon)^t\|g\|_2` for all `t≥0`, i.e. `BP_loc(n_k,1)`. ∎

The positivity `K≥0` (not merely self-adjoint contraction) is essential to the power-contraction conclusion. This resolves an earlier nonabelian `BP_loc` proof-sketch flag; earlier `K=11` `Gamma_inf(5.5)=181.826416658` constants are checked safe.

## 2. Single-conjugacy-class restricted flat family (`PROVED`)

Conditioning `µ_G` on the coarse based holonomy lying in one simultaneous conjugacy class `C` gives `|F_C|=|G|^{V-1}|C|`, `D=15\log(|C|/|G|)≤0`. For nonabelian `G`, a commuting 4-tuple generates an abelian subgroup contained in its centralizer, so `|C|≤|G|/2` and `D≤-15\log2<0`; for abelian `G`, `|C|=1` and `D=-15\log|G|<0`. Every coarse gauge-invariant function is constant on `C`, so `(H1)` holds, the split with `(1,1)` gives `E'_{n_k}(g)≥Var(g)` for all `g`, hence full `BP(n_k,1)`, `BP_loc(n_k,1)` with `\varepsilon=(n_0/L_0)^4`, `(H2)(1,1,1)`, and algebraic `E` (`D≤0<2/137`). These controls have negative defect (non-reflection-positive) and do not refute `(H1)+(H2)+BP_loc⇒E`.

Exact replication: `N_G` and `D` = `Z_2:16,31.191623; Z_3:81,49.437553; Z_4:256,62.383246; Z_8:4096,93.574869; S_3:126,45.667837; D_4:736,67.826829; Q_8:736,67.826829; A_4:576,58.068015; 2T:5856,82.457523; S_4:2016,66.462252`; every nontrivial finite group has `N_G≥2|G|-1` and `D≥15\log(3/2)=6.081977>2/137`.

## 3. Hidden modes are invisible to local observables in the full-support layered model (`PROVED`; `BP_loc` `OPEN`)

In the full-support latent-τ layered finite-group model (line joint law `P(U_1,\dots,U_M|τ)=|G|^{-M}(1+τ m g(U_1\cdots U_M))`, `g` a nontrivial mean-zero class function), the marginal on any proper subset of a line's links is exactly product Haar and independent of `τ` and the line product `σ_y` (sum over the remaining links; `∑_V g((∏U_i)V)=|G|^{M-k}E_{\rm Haar}g=0`). A local box of side `≤M/2` touches each non-path line in `≤M/2<M` links, so every local gauge-invariant `f` has product-Haar marginal and `E[f|τ,(σ_y)]=\mu(f)`. Therefore `Cov(f,h)=0` for every function `h` of the hidden field, in particular for the global test mode `f_4=|S|^{-1}\sum_y g(σ_y)`. The hidden mode cannot be the local/global witness pair for `BP_loc` failure; the forward-model `BP_loc` question remains `OPEN`.

## 4. Finite-`n` constant audit (`COUNTEREXAMPLE` to finite-`n_0` substitution; `PROVED` repair)

The exact Gram constant is `R_n=β_0(1-κ)^{-1}[1+a_+κ/(m(1-κ))]`, `a_+=C_A^0-m`, with `R_n=1+K_{\rm lead}/n+O(n^{-2})`, `K_{\rm lead}=K_0+K_1+a_+K_1/m`. At `K_0=0,K_1=1/8,C_A^0=2,m=1,n_0=2`: `K_{\rm lead}=1/4`, but `R_2=256/225=1.137777… > 1+K_{\rm lead}/2=9/8=1.125`, and the exact dyadic product is `∏_{j≥0}R_{2·2^j}=1.290981650… > exp(2K_{\rm lead}/n_0)=exp(1/4)=1.284025417…`. Thus `exp(2K_{\rm lead}/n_0)` is not a certified bound at `n_0=2`; use the exact `R_n` product or the non-asymptotic safe bound `K_safe=K_0+2K_1+4C_A^0K_1/m` (here `5/4`, giving `exp(2K_safe/n_0)=3.490343>1.290982`, with `R_n≤1+K_safe/n`). The asymptotic sharpness of `K_lead` survives; only its finite-`n_0` substitution fails.

## 5. Ledger

- Finite-group flat-refinement separator `(H2)(1,1,1)+BP_loc(n_k,1)`, `D=15\log(N_G/|G|)>2/137`, full `BP`/`(H1)` fail: `PROVED` for all finite `G≠1`.
- Single-class restricted controls `(H1)+(H2)+BP_loc+full BP`, `D≤0`: `PROVED`.
- `E+FVC+(H1)+RP⇏(H2)_diag` and `E+FVC+RP⇏BP_loc` in constrained/layered classes: `COUNTEREXAMPLE` (the latter currently in a compact `U(1)` Villain layered model; a finite-group layered `BP_loc` separator remains `OPEN`).
- `(H2)+BP_loc⇏E` in constrained pure-link: `COUNTEREXAMPLE`.
- Actual 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H2)_diag`, `BP_loc`, mass gap: `OPEN`.

All separators are constrained pure-link/layered or abstract transfer classes, not finite-β 4D SU(2) Wilson Gibbs measures. No external result supplied an actual-Wilson bridge input (Clay unsolved; external existence/conditional/lower-dimensional results carry their original scope only; citations as in the verified external survey). Reproducible pure-stdlib checks: 66 PASS / 0 FAIL.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
