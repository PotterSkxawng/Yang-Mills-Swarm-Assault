# Fibre-margin consumer bridge: exact effective quotient, H2/E/mass-gap cards, and overclaim corrections

**Scope and labels:** `PROVED` (exact finite block algebra or finite/model-class statement only), `PROVED-CONDITIONAL`, `COUNTEREXAMPLE` (named operator/model class, not actual Wilson), audit/erratum, `OPEN` (actual 4D SU(2) Wilson). Nothing below is an actual finite-coupling 4D SU(2) Wilson theorem. Actual-Wilson fibre margin, weighted coherence, SDPI margin, coarse excess, all-tori coarsest-scale BP, Smith E, (H2), BP_loc, mass gap and Clay remain `OPEN`.

## 1. Verdict: sufficient, conservative, not necessary

Let `T = [[A,C],[C*,D]] >= 0` be the block form of the cube Dirichlet operator on coarse plus fibre spaces, with `A,D > 0`, `D = D_block`, `alpha_D = ||D^{-1}|| = 1/lambda_min(D)`, `W = n'^2 ||C* A^{-1/2}||^2`, and `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`. Put `Z = C* A^{-1/2}`. Then `W = n'^2 ||Z||^2`, `kappa = ||D^{-1/2} Z||^2`, and for `W > 0`
\[
q(T):=\frac{n'^2\kappa}{W}=\frac{\|D^{-1/2}Z\|^2}{\|Z\|^2}\in[0,\alpha_D].
\tag{1}
\]
The last inequality is the Rayleigh principle for `D^{-1}`; equality holds iff the range of `Z` meets the bottom eigenspace of `D`. Hence `kappa = q(T) W / n'^2`.

**Corrected uniform criterion (`PROVED` finite block algebra).** For a class of positive blocks closed under `C -> t C` (`0 < t <= 1`), uniform `(W) => M2` with finite constants holds iff
\[
\sup_{T:\,W(T)>0} q(T) < \infty,
\tag{2}
\]
with optimal M2 constant `K_1 = K_W sup q`. Fibre margin `alpha_D <= a_0` is sufficient because `q <= alpha_D`, but it is only a worst-case certificate: over arbitrary couplings of a fixed `D` one has `sup q = alpha_D`, attained by scalar blocks such as `A=1`, `C=1/n'`, `D=1/n'^2` (`W=1`, `kappa=1`, `q=alpha_D=n'^2`).

**Not necessary even with `W > 0` and M2 holding (`PROVED` counterexample in the positive-block class).** At `n'=4`, take `A=1`, `C=(0,1/16)`, `D=diag(eps,1)`. Then
\[
T=\begin{pmatrix}1&0&1/16\\0&\varepsilon&0\\1/16&0&1\end{pmatrix}\ge 0,\quad T\le 2I,
\]
and
\[
W=\frac1{16}>0,\qquad \kappa=\frac1{256},\qquad q=1,\qquad \alpha_D=\frac1\varepsilon\to\infty.
\]
Thus `(W)` holds with `K_W=1` and M2 holds with `K_1=1/16`, while `alpha_D` is unbounded. The soft direction of `D` is untouched by `Z`. The trivial class `C=0` (`W=kappa=0`, M2 with `K_1=0`, `alpha_D=1/eps`) already refutes the literal claim "`(W) <=> M2` iff `sup alpha_D < infinity`". The correct criterion is (2); `alpha_D` is conservative, sharp only over arbitrary `C`.

**SDPI threshold versus fibre margin (`PROVED` algebra).** With `S_V = D - C* A^{-1} C = D^{1/2}(I-K)D^{1/2}`, `K = D^{-1/2}C*A^{-1}CD^{-1/2} >= 0`, `||K|| = kappa <= 1`, one has `I-K >= (1-kappa)I`, hence
\[
\boxed{\ \alpha_D \le \alpha_{\mathrm{SDPI}} := \lambda_{\min}(S_V)^{-1} \le \frac{\alpha_D}{1-\kappa}\ }
\tag{3}
\]
when `kappa < 1`. Equality in the upper bound is attained by `T_c = [[1,c],[c,1]]` (`A=D=1`, `C=c`): `alpha_D=1`, `kappa=c^2`, `S_V=1-c^2`, `alpha_SDPI=1/(1-c^2) -> infinity` as `c -> 1`. Thus fibre margin alone does not bound the SDPI threshold. Combined with an M2 bound `kappa <= K_1/n`, it does give `alpha_SDPI <= a_0/(1-K_1/n)`, but that is not automatically the small margin `(S)` used by the Gram closure, so `(S)` must still be supplied separately.

**Answer to the bridge question.** Fibre margin is (i) sufficient only jointly with weighted coherence, SDPI margin, coarse excess, coarsest-scale BP and stated side conditions for the H2 -> BP -> mass-gap chain; (ii) conservative (not necessary) for `(W) => M2`, with the exact replacement `q`; (iii) not sufficient alone for the SDPI margin; and (iv) not an input to Smith E, which sits on the mass-gap route and is connected to H2 only by the two open Wilson-specific bridges (single-slice spatial-fibre/Schur control, and finite-box thermal/multiplicity plus unique-vacuum control).

## 2. Consumer-ready theorem cards

Let `n_j = 2^j n_0` be the dyadic fine cube side (`n'_j = n_j`, coarse step `n_{j-1}`), `L_j = 2^j L_0`, and let `mu^{(j)}` denote the intermediate tower laws. For each rung `j`, write the block data `(A_j,C_j,D_j)`, `alpha_{D,j}`, `W_j`, `kappa_j`, `alpha_{SDPI,j}`, and coarse excess `beta_{0,j} = ||A_j^{-1/2} B_{c,j} A_j^{-1/2}||`. Let `ell = n_0 a_lat`, where `a_lat` is the lattice-spacing parameter (`a_k = 2^{-k} a_lat`, `n_k a_k = ell`); `ell` is a physical tuning scale, independent of the fibre-margin constant.

### Card H2 (`PROVED-CONDITIONAL`)

Assume uniformly over every rung `j=1..k` and every intermediate law:
- **(F)** `alpha_{D,j} <= a_0` (or the exact effective replacement `q_j <= a_0`);
- **(W)** `W_j <= K_W`;
- **(S)** `alpha_{SDPI,j} <= u - m` for `m > 0`, `u > m`; put `r = u/m > 1` (boundary optimum `u=2`, `m=1-a`, `r=2/(1-a)` for `0 <= a < 1`);
- **(B)** `beta_{0,j} <= 1 + K_0/n_{j-1}`;
- **side conditions** `n_{j-1} > K_1` for all `j`, and `n_0 >= 2 K_1` for the closed-form product bound, where
\[
K_1 := \frac{a_0 K_W}{4 n_0}
\]
is the sharp level-uniform choice. The commonly quoted `K_1 = a_0 K_W/8` is valid for `n_0 >= 2` but conservative by the factor `n_0/2` when `n_0 > 2`.

Then `(H2)` holds at every rung with `C_A = u` and
\[
C_{B,j} = C_B^*(n_{j-1}) := \Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{r K_1}{n_{j-1}-K_1}\Bigr),
\tag{4}
\]
and, if `n_0 >= 2 K_1`, with `K_inf := K_0 + r K_1`,
\[
\Gamma_k := \prod_{j=1}^k C_{B,j} \le \exp(\Gamma_{\rm bd}),\qquad
\Gamma_{\rm bd} := \frac{2K_\infty}{n_0} + \frac{8 r K_1^2}{3 n_0^2}.
\tag{5}
\]
The hypothesis `n_0 >= 2K_1` is necessary for (5) as displayed: at `n_0=1000`, `K_1=999`, `r=11/10`, `K_0=0` (so `n_0 > K_1` but `n_0 < 2K_1`), one has `Gamma_bd = 6406587/1250000 = 5.1252696`, `e^{Gamma_bd} < 168.22` (exact rational upper bound), while the first-step factor is `C_B^*(n_0) = 10999/10 = 1099.9`. Use the exact finite product or start the tower at a level with `n >= 2K_1` if the side condition fails.

### Card BP and mass gap (`PROVED-CONDITIONAL`)

Add the coarsest-scale hypothesis `(H1) BP(n_0, varpi_0)` on the block-variable law, plus the diagonal continuum limit and regularity/nontriviality inputs. Corollary 102 gives
\[
BP(n_k,\varpi),\qquad \varpi = \frac{\min(\varpi_0,1/u)}{\Gamma_k}
\ge \frac{\min(\varpi_0,1/u)}{\exp(\Gamma_{\rm bd})},
\tag{6}
\]
and every continuum limit satisfies
\[
\sigma(H) \subset \{0\}\cup [m_*^{\rm Cor102},\infty),\qquad
m_*^{\rm Cor102}=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}\,m_*^{\rm Cor102},
\tag{7}
\]
with `ell = n_0 a_lat` independent of fibre margin. For actual finite-coupling Wilson, `(H1)` on all tori is open (the proven Cor. 166 window gives `varpi_0=1/2` only for block factor `2^k`, `k>=12`, `0<=beta_k<=k+2`, and even `2n_0+4 <= L_0 <= e^{2^k/(17k)}`), and all `(F),(W),(S),(B)` and continuity inputs are open.

**Certified sample.** `n_0=2`, `K_0=0`, `alpha_SDPI <= 1`, `u=2`, `m=1`, `r=2`, `a_0=2`, `K_W=1`: `K_1=1/4`, `K_1^*=1/2`, `K_inf=1/2`, `Gamma_bd=7/12`, `e^{7/12} in [1.792001826,1.792001826]`, `varpi in [0.2790175729,0.2790175729]`, certified lower bound `varpi >= 0.279017` (a previously quoted `0.279018` rounded up), exact 60-level product `1.651198 <= e^{7/12}`, and at the independent physical scale `ell=2`, `m_*^{imp} >= 0.001180029`.

### Card feasibility and boundary optimum (`PROVED` algebra)

In the boundary branch `0 <= a < 1`, `alpha_SDPI <= 1+a`, `m=1-a`, `u=2`, `r=2/(1-a)`, the optimal Gram threshold is `K_1^* = n_0(1-a)^2/[4(1+a)]`. The sharp fibre-margin consumer `K_1 = a_0K_W/(4n_0)` satisfies `K_1 <= K_1^*` iff
\[
\boxed{\ a_0 K_W \le \frac{n_0^2(1-a)^2}{1+a}\ }.
\tag{8}
\]
The older universal `K_1=a_0K_W/8` gives the weaker condition `a_0K_W <= 2n_0(1-a)^2/(1+a)`. At equality in (8), the leading optimum is
\[
\varpi_{\max}=\frac12\exp\!\Bigl[-\frac{2K_0}{n_0}-\frac{1-a}{1+a}\Bigr].
\tag{9}
\]
For `n_0=2`, `a=0`, `K_0=0`: `a_0K_W <= 4`; the sample `a_0K_W=2` is feasible; the threshold `a_0=4` gives `K_1=1/2=K_1^*` and `varpi_max = e^{-1}/2 = 0.1839397...`. At `n_0=4`, the sharp budget allows `a_0K_W <= 16` (the `/8` choice only `8`); at `a_0=16` the sharp `K_1=1=K_1^*` while the `/8` constant gives `2 > K_1^*`.

### Card E and the two open wall bridges

Smith `E` is the mass-gap-route condition on four transverse tori with weights `w=(8,4,2,1)`:
\[
D_N(h;S)=\sum_{i=0}^3 w_i\,[2\log(1+\theta_i(S))-\log(1+\theta_i(2S))]\le\frac{2}{137},
\tag{10}
\]
equivalently the FVC package or the single-cubic trace bound. Fibre margin does not imply `E`: in the constrained pure-link flat-Haar-refined `Z_2` model, `(H2)` holds with `(1,1,1)` and `BP_loc(n_k,1)` holds, yet `D = 15 log 8 = 45 log 2 = 31.19... > 2/137`. Conversely `E` does not imply `(H2)`: in the constrained pure-link forward separator, `E`, FVC, `(H1)`, reflection positivity/rank-one transfer and `BP_loc` hold, while on the top step `E'_{n'}(f_4)=0` and `Var(f_4)=v>0` with `E[f_4|c]=0`, so the split inequality forces `v/C_A <= 0`, impossible for every finite `C_A>0`. Actual-Wilson single-slice spatial-fibre/Schur control (`E => H2`) and finite-box thermal/multiplicity plus unique-vacuum control (`H2 => E`) both remain `OPEN`; fibre margin neither supplies nor replaces them.

## 3. Overclaim and erratum register

| ID | Defect | Corrected statement / certificate |
|---|---|---|
| E1 | Unqualified "uniform `(W) <=> M2` iff `sup alpha_D < infinity`" | False for general block classes, even with `W>0`: the `diag(eps,1)` family above has `W=1/16`, `kappa=1/256`, M2 and `(W)` holding, `alpha_D=1/eps -> infinity`. Correct criterion is `sup q < infinity` with `q=n'^2 kappa/W = ||D^{-1/2}Z||^2/||Z||^2`; `alpha_D` is the sufficient worst-case certificate. |
| E2 | Closed-form `Gamma_k <= exp(Gamma_bd)` stated without `n_0 >= 2K_1` | Missing hypothesis is load-bearing: `n_0=1000`, `K_1=999`, `r=11/10`, `K_0=0` gives `Gamma_bd=5.1252696`, `e^{Gamma_bd}<168.22`, but `C_B^*(n_0)=1099.9`. Add `n_0 >= 2K_1`, or use the exact finite product / later start level. |
| E3 | `ell = n_0 a_0` uses the same symbol `a_0` as both lattice spacing and fibre margin | The lattice spacing `a_lat` (`a_k=2^{-k}a_lat`, `n_k a_k=ell`) is independent of the fibre-margin bound. With `n_0=2`, `a_lat=1` gives `ell=2`, not `4` for fibre margin `a_0=2`; substituting the fibre margin halves the certified gap bound (`0.001180029` -> `0.000590014`). |
| E4 | Quoted `varpi >= 0.279018` in the sample | Rounded up: exact `0.5/e^{7/12}=0.2790175729... < 0.279018`. Certified correct bound: `varpi >= 0.279017`. |
| E5 | Sample lists `n_0=2, a=0 (u=2), K_0=0, a_0=2, K_W=1` and `r=2` without `m` or `alpha_SDPI` | The boundary branch needs `m=1`, `alpha_SDPI <= u-m = 1`; `r=u/m=2` requires `m=1`. State all of `alpha_SDPI<=1`, `u=2`, `m=1`, `r=2`. |
| E6 | Sharp scalar block `A=1, C=1/n', D=1/n'^2` quoted with `c_0=1` | `lambda_max(T)=1+1/n'^2>1`, so `T<=c_0 I` fails at `c_0=1` (only `D<=c_0` holds). Admissible iff `c_0 >= 1+1/n'^2`, true on legal tori (`c_0=(L/n)^4>16`). |

**Preserved non-errata:** exact sandwich `W/(c_0n'^2) <= kappa <= alpha_D W/n'^2`; `M2 => W` (`W <= c_0K_1`); `(W)+alpha_D<=a_0 => kappa <= a_0K_W/n'^2`; the upper-edge family `D=n'^2` is not realizable by `T=L'` since `lambda_max(D)<=lambda_max(T)<=c_0`; the local product `SU(2)xZ2` hidden-layer model has `lambda_min(D_block)<=96 r n'^4 e^{-2beta_2}->0` while leaving `W,kappa` unchanged (a model-class counterexample, not actual Wilson); product-Haar `lambda_min=(1+1/n')^2`; 2D `Z_2` strict `alpha_D < alpha_SDPI`; dense reflection-positive Gaussian `R_coh(720/47)` on `N=16,V=1,M=16`; scope of the common-mode layered separator.

## 4. Exact missing actual-Wilson inputs

All nodes are `OPEN` for actual finite-coupling 4D SU(2) Wilson along the dyadic tuning; none is supplied here.

| Node | Exact statement needed | Consumed by |
|---|---|---|
| (F) | Uniform fibre margin `alpha_{D,j} <= a_0` (or weaker exact `q_j <= a_0`) on every rung and intermediate law; equivalently `lambda_min(D_block,j) >= 1/a_0 > 0` | Card H2 via `K_1`; `(W)=>M2` |
| (W) | Uniform weighted coherence `W_j = n_j^2||C_j^* A_j^{-1/2}||^2 <= K_W` | Card H2 via `K_1` |
| (S) | Uniform SDPI coarse margin `alpha_{SDPI,j} <= u-m`, `m>0`, `u>m` | Card H2 (`C_A=u`, `r=u/m`) |
| (B) | Uniform relative coarse excess `beta_{0,j} <= 1+K_0/n_{j-1}` | Card H2 (`C_B^*`) |
| (H1) | Coarsest-scale `BP(n_0,varpi_0)` on all tori for actual Wilson | Card BP via Cor. 102 |
| Side conditions | `n_{j-1} > K_1` for all `j`; `n_0 >= 2K_1` for the closed-form `Gamma` bound | Card H2 |
| `E => H2` bridge | Single-slice spatial fibre bound `alpha_j <= C_A-m` and Schur `beta_j-1, delta_j^2 = O(1/n_j)` uniform over tower and intermediate laws | Actual-Wilson `E/FVC => H2` |
| `H2 => E` bridge | Finite-box thermal/multiplicity plus unique-vacuum trace budget `sum_i w_i 2log(1+\Theta_i e^{-m(ell_0-t_*)}) <= 2/137` (or direct `D_N <= 2/137`) | Actual-Wilson `H2+BP_loc => E` |
| Continuum inputs | Diagonal continuum limit, nontriviality, bounded-`Z`/AC regularity, OS reconstruction inputs | `BP => mass gap` |

**Exact chain:** `(F)+(W)` alone gives the finite block bound `kappa_j <= a_0K_W/n_j^2` (`PROVED` algebra; actual Wilson open). Adding `(S)+(B)` and the side conditions gives `(H2)` with `C_A=u`, `C_{B,j}=C_B^*(n_{j-1})`, `Gamma_k<=exp(Gamma_bd)` (`PROVED-CONDITIONAL`). Adding `(H1)` and continuity inputs gives `BP(n_k,varpi)` and the gap constants of (7) (`PROVED-CONDITIONAL`). `E` remains a separate mass-gap-route node; the two cross-wall implications are open for actual Wilson, and fibre margin is neither sufficient nor necessary for `E` in the constrained classes.

## 5. Reproducibility

The accompanying exact-rational check script (`checks.py`, pure Python standard library, deterministic) logs 86 PASS / 0 FAIL and certifies: the effective-quotient identities and `q<=alpha_D`; the SDPI bracket and equality family; the `diag(eps,1)` counterexample (`W>0`, M2, `(W)`, `alpha_D->infinity`, `T>=0`, `T<=2I`); the missing-`n_0>=2K_1` counterexample (`C_B^*(n_0)=10999/10 > e^{5.1252696}` via exact rational exponential upper bound `168.219...`) and valid-regime rows; the sample constants `K_1=1/4`, `Gamma_bd=7/12`, exact 60-level product `1.651198 <= e^{7/12}`, `varpi in [0.2790175729,0.2790175729]`, the sharpened budget (8), the `n_0=4` comparison, the threshold `varpi_max=e^{-1}/2`, the gap ratio `625/256`, and the independent-`ell` gap bound; Smith weights `(8,4,2,1)`, `2/137`, flat-`Z_2` `45 log 2 > 2/137`, and the forward-separator `C_A=infinity` witness.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
