# Exact coarse actions, all-L block-spin equivariance, and a sharp RG-LIM classification in 2D Wilson gauge

## Integrator card

- **Exact claims and labels:**
  1. **Weight-powering lemma (`PROVED`).** For a 2D gauge theory with positive class-function weight on `U(1)`, `SU(2)`, or a finite group, the straight-path `L x L` block pushforward (`L >= 2` arbitrary, odd or even) sends every normalized character coefficient `q` to `q^{L^2}`. Hence `B_M B_L = B_{LM}` and `Tr(R_coarse^t) = Tr(R_fine^{tL})` hold for all `L >= 2` on exact rescaled tori; no odd-`L` exception exists.
  2. **Sharp ray RG-LIM classification (`PROVED`).** For exact 2D `U(1)` Wilson coarse actions along a floor-compatible ray `N_K = L^K N_0`, `N_0 s in Z`, with `beta_{N_K} -> infinity`, put `gamma_K = N_K^2 / beta_{N_K}`. Then all-sector coarse traces converge for every `t > 0` if and only if `gamma_K` converges to some `gamma in (0, infinity]`. At finite `gamma` the coarse weights converge uniformly in `C^r` (all `r`) to the explicit analytic weight with coefficients `exp(-gamma m^2/(2N_0^2))`; at `gamma = infinity` the weights tend uniformly to `1` and all traces tend to `0`; at `gamma = 0` every trace diverges. The same classification holds for 2D `SU(2)` Wilson with `q_j = I_{2j+1}(beta)/I_1(beta)` and limit energies `4 s gamma j(j+1)`.
  3. **Rigidity of the tightness exponent (`PROVED`).** For any exact blocked 2D `U(1)` or `SU(2)` Wilson ray, `t_U = inf{t > 0 : sup_K L_K(t) < infinity}` satisfies `t_U = 0` iff `liminf_K gamma_K > 0`, and `t_U = infinity` iff `liminf_K gamma_K = 0`. In particular no finite positive `t_U` occurs in this exact Wilson class, in contrast to the sharp abstract/Poisson counterexamples of the UV-tail literature.
  4. **Positive-density all-ray counterexample in actual 2D Wilson (`COUNTEREXAMPLE`, 2D model).** Set `beta_N = N^2 / gamma_N` with `gamma_N = gamma_0` on non-squarefree `N` and `gamma_N = gamma_1 != gamma_0` on squarefree `N`. Since `L^K N_0` is divisible by `L^2` for every `K >= 2`, every geometric ray has the same limit `gamma_0`; every floor-compatible ray satisfies exact `(RG-LIM)` for all `t > 0`; yet squarefree cutoffs have natural density `6/pi^2` and produce a second limit `gamma_1`. Thus full `(CTL)_s`, `(P)_s`, and `(FV-LIM)` fail for every `s > 0`. This is an actual 2D `U(1)` and `SU(2)` Wilson obstruction, not an abstract spectral family.
  5. **4D scope (`OPEN`).** Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, and Smith `E` remain `OPEN`. No 4D Wilson proof or counterexample is claimed; the 4D bridge is stated conditionally with its exact missing inputs.
- **Scope:** exact coarse actions `A_K = B_L^K A_{W,beta_{N_K}}`, ray `(RG-LIM)`, and its sharp separation from full `(CTL)_s/(FV-LIM)`. The positive theorems are analytic statements about exact 2D lattice-gauge models; the counterexample is inside the actual 2D `U(1)` and `SU(2)` Wilson principal-box families.
- **Constants:** `c = 1/8192 = 2^{-13}`, `delta = e^c - 1 = 1.2207776338377108e-4`, `log(1/delta) = 9.010852311502157`, `2/137 = 0.0145985401459854`, squarefree density `6/pi^2 = 0.6079271018540266`, `E_{1/2}(SU(2)) = 2 sigma s`, limit `E_j(SU(2)) = (8 sigma s/3) j(j+1) = 4 s gamma j(j+1)`, `E_m(U(1)) = s gamma m^2`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (32 PASS / 0 FAIL, pure stdlib, deterministic, reads no files).
- **One-line public summary:** Exact straight-path all-L block-spin weight powering classifies ray RG-LIM in 2D Wilson gauge and yields a positive-density squarefree-cutoff obstruction to upgrading all-ray RG-LIM to full FV-LIM.
- **Opening exploited:** prior all-`L >= 2` straight-path sectorwise spectrum/power-trace equivariance and composition `B_M B_L = B_{LM}`; the floor-alignment lemma (`T_{L^K N_0} = L^K T_{N_0}` for all `K` iff `N_0 s in Z`); the exact 2D `U(1)`/`SU(2)`/finite-group principal-box spectra; the tightness exponent `t_U` and Schatten-tail analysis; the prime all-ray common-limit obstruction; the exact reduced-model `Z_q` finite-atom theorem.
- **Ledger item moved:** C02-L3 (`(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance): adds an exact ray classification of `(RG-LIM)` with explicit coarse weights, a `t_U` dichotomy for exact blocked Wilson rays, and a positive-density squarefree all-ray counterexample in actual 2D Wilson; actual 4D Wilson target remains `OPEN`.

---

## 1. Setting and inherited facts

Let `s > 0`, `N >= 1`, `T_N = floor(N s)`, and `beta_N -> infinity` be a principal-tuning sequence. On the lattice torus of side `2T_N` with spacing `1/N`, the normalized positive trace-class Wilson transfer operator has eigenvalues `exp(-E_{e,j}^{(N,s)}/N)` in centre sectors `e`, with excited traces

\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e} e^{-tE_{e,j}^{(N,s)}} \quad (t>0), \qquad
X_N(s):=\log\!\bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\bigr),\quad s_N:=T_N/N\to s .
\]

The principal-box targets are `(CTL)_s` (all sector traces converge finitely for all `t > 0`), `(P)_s` (all ordered levels converge to finite limits), `(FV-LIM)_tr = (CTL)_s`, `(FV-LIM)_inf = (CTL)_s \wedge (P)_s`, and `(B_tun)` (`X_N(s) <= c` eventually for some `s > 0`). These identifications and the split of `(FV-LIM)` into its trace and infinite-atom readings are inherited exact facts.

For a block factor `L >= 2` and `N_0 >= 1`, put `N_K = L^K N_0` and define the exact coarse actions on the fixed coarse torus of spacing `1/N_0` by

\[
A_K^{(N_0)} := \mathcal{B}_L^K A_{W,\beta_{N_K}}, \qquad K\ge 1,
\]

where `\mathcal{B}_L` is the straight-path block-spin pushforward. `(RG-LIM)_{s,L,N_0}` is the statement that all sector traces `L_{e,N_0}^{(s)}(t; A_K^{(N_0)})` converge finitely for every `e` and every `t > 0`. The previously proved all-`L` straight-path identities give, for every integer `L >= 2` (including even `L`),

\[
\operatorname{spec}_{\ne 0}\!\bigl(T_A(LS)^L\bigr)_e
  = \operatorname{spec}_{\ne 0}\!\bigl(T_{\mathcal{B}_L A}(S)\bigr)_e,
\qquad
L_{e,N_0}^{(s)}(t;\mathcal{B}_L A)=L_{e,LN_0}^{(s)}(t;A),
\tag{1.1}
\]

with centre-sector label preserved (aligned plane twist intertwining and equality of coarse/fine Polyakov loops as group elements). The composition law `\mathcal{B}_M\mathcal{B}_L=\mathcal{B}_{LM}` holds as an identity on actions.

The two geometric facts used below are:

- **Floor alignment (restated, prior lemma).** For `T_N = floor(Ns)` and any `L >= 2`, `N_0 >= 1`,
  \[
  T_{L^K N_0}=L^K T_{N_0}\quad\text{for all }K\ge 1
  \iff N_0 s\in\mathbb{Z}.
  \tag{1.2}
  \]
  Thus for rational `s=p/q` exact all-`K` periodic coarse towers exist exactly on rays with `q | N_0`; for irrational `s` no positive `N_0` gives an exact infinite tower. The arithmetic classification is owned by the floor lane; here (1.2) is only the geometric admissibility condition for `A_K`.
- **Ray equivalence (prior).** On a floor-compatible ray, `(RG-LIM)_{s,L,N_0}` is equivalent to `(CTL)_s` restricted to `{N_K}` by (1.1). All-ray convergence alone does not imply full `(CTL)_s`; the prior obstruction used prime cutoffs (natural density `0`). Theorem 3 below upgrades this to actual 2D Wilson with the squarefree anomaly set (natural density `6/pi^2`).

Actual 4D `SU(2)` Wilson values of all these limits remain `OPEN`.

---

## 2. Weight powering under straight-path blocking

Fix a 2D lattice gauge theory on a spatial cycle of `S` links with a positive class-function one-plaquette weight `f`. For `U(1)`, expand

\[
f(\theta)=1+2\sum_{m\ge 1} q_m \cos(m\theta),\qquad q_m\in(0,1],
\]

and for `SU(2)` in class angle, expand in characters `\chi_j` (`j\in\frac12\mathbb{Z}_{\ge0}`, `d_j=2j+1`),

\[
f(g)=\sum_{j\ge 0} c_j \chi_j(g),\qquad q_j:=\frac{c_j}{d_j c_0}\in(0,1],\quad q_0=1
\]

after normalizing `c_0=1` (multiplicative constants of the action are irrelevant). For an abelian finite group the same formula uses all characters with `d_\rho=1`; for a general compact group `q_\rho=(c_\rho/d_\rho)/c_0`.

### Lemma 1 (blocking power law; `PROVED`)

For every integer `L >= 2`, all sectors, and every character `\rho`,

\[
\boxed{\ q_\rho\bigl(\mathcal{B}_L f\bigr) = q_\rho(f)^{L^2}\ }
\tag{2.1}
\]

whenever the block map is defined on exact rescaled tori (`T_{LS}=L T_S`). Consequently `\mathcal{B}_M\mathcal{B}_L=\mathcal{B}_{LM}`, and for every cycle size `S` and every `t>0` (or positive integer `t` for trace powers),

\[
\operatorname{spec}_{\ne0}\bigl(T_A(LS)^L\bigr)_e
 =\operatorname{spec}_{\ne0}\bigl(T_{\mathcal{B}_L A}(S)\bigr)_e,
 \qquad
\operatorname{Tr}\bigl(R_{\text{coarse}}^t\bigr)-1
 =\operatorname{Tr}\bigl(R_{\text{fine}}^{Lt}\bigr)-1
\tag{2.2}
\]

sectorwise. There is no odd-`L` exception.

**Proof.** On a spatial cycle of `S` links, the normalized transfer eigenvalues in character sector `\rho` are `q_\rho^S` (for `U(1)`, `S`-fold convolution has Fourier multipliers `q_m^S`; for `SU(2)`, central convolution acts diagonally on the character basis with multiplier `c_\rho/d_\rho` per link, normalized by `c_0`). By the exact straight-path block identity (1.1), `(\mathcal{B}_L f)` on `S` links has the same nonzero spectrum as `f` on `LS` links raised to the `L`-th power, namely `(q_\rho^{LS})^L=q_\rho^{L^2 S}`. Hence its normalized coefficient `q'_\rho` satisfies `(q'_\rho)^S=q_\rho^{L^2 S}` for every `S>=1`, so `q'_\rho=q_\rho^{L^2}`. Composition gives `q_\rho\mapsto q_\rho^{L^2 M^2}=q_\rho^{(LM)^2}`; trace powers give (2.2). QED.

**Exact action along a floor-compatible ray.** Iterating (2.1) `K` times on a floor-compatible ray (`N_0 s\in Z`, so `S_K:=2T_{N_K}=2 L^K N_0 s` and `L^K | S_K`),

\[
q_\rho^{(K)} = q_\rho(\beta_{N_K})^{L^{2K}},
\qquad
L_{e,N_0}^{(s)}(t;A_K)
 = \sum_{\rho\in e} \bigl(q_\rho^{(K)}\bigr)^{S_0 N_0 t},
 \qquad S_0:=2T_{N_0}=2N_0 s .
\tag{2.3}
\]

The exponent `S_0 N_0 t` is exact: the coarse transfer eigenvalue is `(q_\rho^{(K)})^{S_0}`, the coarse energy is `-N_0\log` of it, and `e^{-tE}=r^{N_0 t}`. Using `S_0=L^{-K}S_K`, `S_K N_K = (L^K S_0)(L^K N_0)=L^{2K}S_0N_0`, so (2.3) is identical to the fine trace on `N_K`. In `U(1)` the modes `m\in\mathbb{Z}\setminus\{0\}` are counted with their natural multiplicity; in `SU(2)` the sectors are `e=0` (integer `j\ge1`, vacuum `j=0` removed) and `e=1` (half-integer `j\ge 1/2`).

**Finite-group cross-check.** On `G=(\mathbb{Z}/2)^3` with the positive rational weight `w=(9,5,5,5,3,3,3,1)`, all characters are rational and `0<q_\chi\le1`; exact `Fraction` checks verify `q'_\chi=q_\chi^{L^2}` for `L=2,3,4`, composition `(\mathcal{B}_M\mathcal{B}_L w)=w^{*(LM)^2}`, and the trace identity (2.2) for `S=1,2,3`, `t=1,2,3` (`checks.log` §2). This is an abelian algebra check complementary to the nonabelian finite-group practical testbeds.

---

## 3. Sharp RG-LIM classification for exact 2D Wilson coarse actions

We use the standard Bessel ratios (`I_m` modified Bessel). For `beta -> infinity`:

- `U(1)`: `q_m(beta)=I_m(beta)/I_0(beta)` satisfies, for each fixed `m>=1`,
  \[
  -\log q_m(\beta)=\frac{m^2}{2\beta}+O_m(\beta^{-2}).
  \tag{3.1}
  \]
  Uniformly for `beta >= 2`, `m>=1`, `q_m(\beta) <= exp(-m^2/[2(\beta+m)])`; and there are absolute `c,C>0` such that `q_m(\beta) >= exp(-C m^2/\beta)` whenever `m^2 <= \beta/C`. (Numerically checked for `C=4`, `m \le \sqrt\beta/2`.)
- `SU(2)`: `q_j(\beta)=I_{2j+1}(\beta)/I_1(\beta)`, `j\in\frac12\mathbb{Z}_{\ge0}`, satisfies, for each fixed `j`,
  \[
  -\log q_j(\beta)=\frac{(2j+1)^2-1}{2\beta}+O_j(\beta^{-2}),
  \tag{3.2}
  \]
  with the same Gaussian upper/lower bounds in the variable `n=2j+1` (`q_0=1`).

Equations (3.1)-(3.2) follow from the standard Bessel asymptotic expansion `\log I_n(\beta)=\beta-\frac12\log(2\pi\beta)-\frac{4n^2-1}{8\beta}+O(n^4/\beta^2)` and the integral representation; the uniform Gaussian bounds are the standard ratio bounds used in the UV-tail report (the upper bound is the same inequality `I_n/I_0 <= e^{-n^2/(2(\beta+n))}`, and the lower bound follows from the von Mises variance bound `E_\beta[\theta^2]\le C/\beta` and `\cos(n\theta)\ge 1-n^2\theta^2/2` on `|n\theta|\le \frac12`, with tail control). All constants are absolute; no unlicensed external material is used.

### Theorem 1 (U(1) ray RG-LIM trichotomy; `PROVED`)

Let `s>0`, `L>=2`, `N_0>=1` with `N_0 s\in\mathbb{Z}` (floor-compatible ray), `N_K=L^K N_0`, and let `beta_{N_K}->\infty` as `K->\infty`. Put

\[
\gamma_K:=\frac{N_K^2}{\beta_{N_K}}\in(0,\infty), \qquad
c_m^{(K)}:=q_m(\beta_{N_K})^{L^{2K}},\qquad m\ge1 .
\]

Then the exact coarse action `A_K=\mathcal{B}_L^K A_{W,\beta_{N_K}}` has weights `c_m^{(K)}` and traces given by (2.3). Moreover:

1. **Finite positive limit.** If `\gamma_K\to\gamma\in(0,\infty)`, then for every `m>=1`,
   \[
   c_m^{(K)}\longrightarrow \exp\!\Bigl(-\frac{\gamma m^2}{2N_0^2}\Bigr),
   \tag{3.3}
   \]
   the coarse weights `f_K` converge to `f_\gamma(\theta)=1+2\sum_{m\ge1}e^{-\gamma m^2/(2N_0^2)}\cos(m\theta)` uniformly in `C^r` for every `r>=0` (`f_\gamma>0` analytic), and
   \[
   L_{0,N_0}^{(s)}(t;A_K)\longrightarrow 2\sum_{m\ge1}e^{-\gamma s t m^2}<\infty
   \qquad(\forall t>0).
   \tag{3.4}
   \]
   Thus `(RG-LIM)_{s,L,N_0}` holds, the coarse action has a nontrivial analytic limit, and the fine-box levels converge to `E_m^{(s)}=s\gamma m^2`.
2. **Escape to infinity.** If `\gamma_K\to\infty`, then `c_m^{(K)}\to0` for every `m`, `f_K\to1` uniformly, and `L_{0,N_0}^{(s)}(t;A_K)\to0` for every `t>0`. Thus `(RG-LIM)` holds with trivial coarse action and total trace escape.
3. **UV divergence.** If `\gamma_K\to0`, then `c_m^{(K)}\to1` for every fixed `m`, `f_K` does not converge in `C^0` (its value at identity diverges), and
   \[
   L_{0,N_0}^{(s)}(t;A_K)\longrightarrow+\infty\qquad(\forall t>0).
   \tag{3.5}
   \]
   Hence `(RG-LIM)` fails at every `t>0`.
4. **No limit.** If `\gamma_K` does not converge in `[0,\infty]`, then `(RG-LIM)` fails for every `t>0`. In fact, for each `t>0` the function `F_t(\gamma):=2\sum_{m\ge1}e^{-\gamma s t m^2}` is continuous and strictly decreasing on `(0,\infty)` with `F_t(0+)=\infty`, `F_t(\infty)=0`; distinct subsequential limits of `\gamma_K` give distinct subsequential limits of the trace.

Therefore

\[
\boxed{\ (RG\text{-}LIM)_{s,L,N_0}\ \Longleftrightarrow\ \gamma_K\ \text{converges in }(0,\infty].\ }
\tag{3.6}
\]

**Proof.** Insert `\beta_{N_K}=N_K^2/\gamma_K=L^{2K}N_0^2/\gamma_K` into (3.1): `-\log q_m(\beta_{N_K})=m^2\gamma_K/(2L^{2K}N_0^2)+O_m(\beta_{N_K}^{-2})`. Multiplying by `L^{2K}` gives `-L^{2K}\log q_m=\gamma_K m^2/(2N_0^2)+O_m(L^{2K}N_0^4/(L^{4K}N_0^4))=...= \gamma_K m^2/(2N_0^2)+O_m(\gamma_K^2/N_K^2)`, so `c_m^{(K)}=e^{\gamma_K m^2/(2N_0^2)+o(1)}` for fixed `m`; this proves (3.3) when `\gamma_K\to\gamma`, and the `\gamma_K\to\infty`/`0` fixed-`m` statements. For finite `\gamma`, standard uniform Gaussian bounds for `\gamma_K` in a compact subset of `(0,\infty)` give `|c_m^{(K)}|\le C e^{-c\gamma m^2}` with derivative factors of polynomial growth in `m`, so dominated convergence yields `C^r` convergence for every `r` and the trace limit (3.4). For `\gamma_K\to\infty`, split `m\le\beta_{N_K}` and `m>\beta_{N_K}` in the upper bound `q_m\le e^{-m^2/(2(\beta+m))}`: the first part is bounded by a Gaussian sum `O(\lambda_K^{-1/2})` with `\lambda_K=L^{2K}/\beta_{N_K}=\gamma_K/N_0^2\to\infty`; the second is exponentially small; uniform convergence `f_K\to1` and trace convergence to `0` follow. For `\gamma_K\to0`, use the lower bound `q_m\ge e^{-C m^2/\beta}` on `m^2\le\beta/C` and choose `M_K=\lfloor \kappa/\sqrt{\gamma_K s t}\rfloor` (which satisfies `M_K^2\le \beta_{N_K}/C` for large `K` because `\beta_{N_K}/\gamma_K^{-1}=L^{2K}N_0^2`), giving `L_{0,N_0}(t;A_K)\ge 2 M_K e^{-C\kappa^2}\to\infty` with a fixed `\kappa>0`; hence (3.5). Item 4 follows from monotonicity of `F_t` and the subsequential characterization of convergence. QED.

### Theorem 2 (SU(2) ray classification; `PROVED`)

Use the same hypotheses with the 2D `SU(2)` Wilson action, `q_j(\beta)=I_{2j+1}(\beta)/I_1(\beta)`, `j\in\frac12\mathbb{Z}_{\ge0}`, and set again `\gamma_K=N_K^2/\beta_{N_K}`. Then with `c_j^{(K)}:=q_j(\beta_{N_K})^{L^{2K}}`:

1. If `\gamma_K\to\gamma\in(0,\infty)`, then `c_j^{(K)}\to\exp(-\gamma((2j+1)^2-1)/(2N_0^2))`, the coarse central weights converge uniformly in `C^r` (all `r`), and for every `t>0` and centre sector `e=0,1`,
   \[
   L_{e,N_0}^{(s)}(t;A_K)\longrightarrow
   \sum_{j\in e,\ j\ne0} e^{-4\gamma s t\,j(j+1)} <\infty,
   \tag{3.7}
   \]
   where the sum runs over `j\in\{1,2,3,\ldots\}` for `e=0` and `j\in\{\frac12,\frac32,\frac52,\ldots\}` for `e=1` (the vacuum `j=0` is omitted); each level converges to `E_j=s\gamma((2j+1)^2-1)=4s\gamma j(j+1)`.
2. If `\gamma_K\to\infty`, weights tend uniformly to `1` and both sectors' traces tend to `0` for all `t>0`.
3. If `\gamma_K\to0`, every sector trace diverges for every `t>0` and weights do not converge in `C^0`.
4. No limit of `\gamma_K` in `[0,\infty]` implies failure of `(RG-LIM)` at every `t>0`.

Thus `(RG-LIM)` along the ray holds iff `\gamma_K` converges in `(0,\infty]`. In the standard `\sigma`-parametrization `\sigma_K:=N_K^2(-\log(I_2(\beta_{N_K})/I_1(\beta_{N_K})))`, (3.2) gives `\sigma_K/\gamma_K\to 3/2` because `\beta_{N_K}\to\infty`; thus convergence of `\sigma_K` in `(0,\infty]` is equivalent, and a finite limit `\sigma` gives `\gamma=2\sigma/3`, hence `E_j=(8\sigma s/3)j(j+1)` as inherited. Proof is word-for-word that of Theorem 1 with (3.2) in place of (3.1); the sector sums are over one state per spin `j`, split by central character `(-1)^{2j}`. QED.

### Corollary 3 (tightness exponent dichotomy; `PROVED`)

For any exact blocked 2D `U(1)` or `SU(2)` Wilson ray satisfying the hypotheses above, define `t_U:=\inf\{t>0:\sup_K L_{e,N_0}^{(s)}(t;A_K)<\infty\}` (same for each sector). Then

\[
\boxed{\ t_U=0\iff \liminf_{K\to\infty}\gamma_K>0,\qquad
        t_U=\infty\iff \liminf_{K\to\infty}\gamma_K=0.\ }
\tag{3.8}
\]

In particular `t_U` cannot take a finite positive value on such an exact blocked Wilson ray.

**Proof.** If `\gamma_K\ge\gamma_0>0` eventually, the upper Bessel bound gives `L_{e,N_0}(t;A_K)\le C\sum_{j} e^{-c\gamma_0 s t j(j+1)}<\infty` uniformly in `K`, with the finitely many remaining `K` harmless; hence `t_U=0`. If `\liminf\gamma_K=0`, a subsequence with `\gamma_K\to0` gives `L_{e,N_0}(t;A_K)\to\infty` for every `t>0` by (3.5); hence `\sup_K L_{e,N_0}(t;A_K)=\infty` for every `t>0`, so `t_U=\infty`. QED.

**Contrast with the literature.** The sharp UV-tail reports construct 2D `U(1)/SU(2)` gauge counterexamples with uniformly convergent `C^r` actions, `(P)` and finite positive `t_U=c`. Those are not exact block-spin orbits of Wilson actions at principal-tuned couplings: in the exact blocked Wilson class the same Gaussian coefficient structure forces the `0/\infty` dichotomy (3.8). Conversely, finite `t_U` requires leaving the exact blocked Wilson class or introducing non-Gaussian high-frequency perturbations.

---

## 4. Positive-density squarefree all-ray counterexample in actual 2D Wilson

The prime obstruction had anomalous set of primes (natural density `0`). The next theorem replaces it by a positive-density subset inside the actual 2D Wilson model.

### Theorem 3 (squarefree all-ray separation; `COUNTEREXAMPLE`, actual 2D Wilson)

Let `0<\gamma_0\ne\gamma_1<\infty` (for checks take `\gamma_0=1`, `\gamma_1=2`). Define

\[
\gamma_N:=\begin{cases}\gamma_0,& N\ \text{not squarefree},\\ \gamma_1,& N\ \text{squarefree},\end{cases}
\qquad \beta_N:=\frac{N^2}{\gamma_N}.
\tag{4.1}
\]

Then `\beta_N\to\infty` and `N^2/\beta_N=\gamma_N` stays in `[\min\gamma_0,\gamma_1,\max\gamma_0,\gamma_1]` (a bounded principal-tuning regime).

1. **Every geometric ray has a common finite limit.** For every `L>=2`, `N_0>=1`, and every `K>=2`, `L^2 | L^K N_0`, so `L^K N_0` is not squarefree and `\gamma_{L^K N_0}=\gamma_0`. Hence for every `s>0`, each ordered level of 2D `U(1)` (respectively `SU(2)`) along `N=L^K N_0` converges to the `\gamma_0` limit:
   \[
   E_m^{(L^K N_0,s)}\to s\gamma_0 m^2 \quad(U(1)),\qquad
   E_j^{(L^K N_0,s)}\to 4s\gamma_0 j(j+1)\quad(SU(2)),
   \]
   and every sector trace converges for all `t>0` to the same `\gamma_0` limit `2\sum_{m\ge1}e^{-s t\gamma_0 m^2}` (respectively `\sum_{j\in e}e^{-4s t\gamma_0 j(j+1)}`).
2. **Exact ray RG-LIM.** On every floor-compatible ray (`N_0 s\in Z`; these exist for every rational `s=p/q`, e.g. `N_0=q`), `\gamma_K:=\gamma_{L^K N_0}=\gamma_0` for all `K>=2`, so Theorem 1/2 gives `(RG-LIM)_{s,L,N_0}` with uniform coarse-weight convergence to the nontrivial analytic limit `f_{\gamma_0/N_0^2}`. This holds for every `L>=2` and every floor-compatible `N_0`.
3. **Full FV-LIM fails for every `s>0`.** Squarefree numbers have natural density `6/\pi^2>0` and are infinite, so there is a subsequence `N_j` of squarefree integers with `N_j\to\infty`. Along it, every fixed ordered level converges to the `\gamma_1` limit (e.g. `E_1\to s\gamma_1` for `U(1)`, `E_{1/2}\to 3s\gamma_1` for `SU(2)`), which differs from the `\gamma_0` limit; and for every `t>0` the trace has a second limit `F_t(\gamma_1)\ne F_t(\gamma_0)` because `F_t` is strictly decreasing on `(0,\infty)`. Hence `(CTL)_s`, `(P)_s`, `(FV-LIM)_tr`, and `(FV-LIM)_inf` all fail for every `s>0`.

**Proof.** `\beta_N\to\infty` is immediate from `N^2/\gamma_N` with `\gamma_N` bounded in a compact subset of `(0,\infty)`. For any geometric ray and `K>=2`, `L^K N_0` is divisible by `L^2`, hence not squarefree, so `\gamma_{L^K N_0}=\gamma_0`. The exact energy formulas are

\[
E_m^{(N,s)}=-2T_N N\log q_m(\beta_N) \quad(U(1)),\qquad
E_j^{(N,s)}=-2T_N N\log q_j(\beta_N) \quad(SU(2)),
\]

and `2T_N N=\frac{2T_N N}{N^2}\cdot N^2=\frac{2sN^2(1+o(1))}{1}`; substituting (3.1)-(3.2) gives the displayed limits with `\gamma_N` because `N^2/\beta_N=\gamma_N` and `T_N/N\to s`. For traces, sum the exponentials; uniform Gaussian bounds give convergence to the stated limits for every `t>0`. Squarefree density `6/\pi^2` is the classical Euler product `\prod_p(1-p^{-2})=1/\zeta(2)`; the sieve check at `X=200000` gives `0.6075` within `0.002` of `6/\pi^2` (see `checks.log`). The two subsequential limits are distinct by strict monotonicity of each term `e^{-c\gamma}` in `\gamma>0`. QED.

**Why this is sharp.** It strengthens the previous prime all-ray obstruction (density `0`) within actual 2D `U(1)` and `SU(2)` Wilson models: the exceptional set is squarefree cutoffs, of density `6/\pi^2`, and it is *ray-invisible* because every ray tail for `K>=2` lies in the non-squarefree complement. The all-`L` block-spin equivariance and the exact action composition law are identities along each fixed action/geometry; they are blind to changing the coupling along ray-invisible cutoffs. Any theorem upgrading all-ray `(RG-LIM)` to full `(CTL)_s/(FV-LIM)` must therefore add a uniformity/analyticity condition across multiplicatively primitive cutoffs (for example uniform convergence of the coarse actions or the hypotheses of the arithmetic-progression theorem), not merely exactness of blocking.

**Remarks on scope.**
- For irrational `s`, (1.2) shows that no exact all-`K` periodic coarse action tower exists; nevertheless item 1 of Theorem 3 still holds for fine-box traces along every geometric ray, while item 2 applies only to rational `s` where floor-compatible rays exist. This is another exact obstruction recorded by the floor lane, not a new claim here.
- The counterexample leaves the exact 4D `SU(2)` Wilson transfer operator untouched: it is a 2D lattice-gauge construction. It shows that no argument using only the exact block-spin semigroup, all-`L` equivariance, and ray convergence can prove 4D `(CTL)_s`/`(FV-LIM)`.

---

## 5. Exact coarse actions versus a semigroup orbit, and the conditional 4D bridge

### Proposition 4 (moving-coupling non-orbit; `PROVED`/`NUMERICAL` check)

Because `A_K=\mathcal{B}_L^K A_{W,\beta_{N_K}}` uses a different fine coupling `\beta_{N_K}` at each `K`, it is generally not an orbit of the single map `\mathcal{B}_L` on a fixed action:

\[
\mathcal{B}_L A_K
 = \mathcal{B}_L^{K+1}A_{W,\beta_{N_K}},
 \qquad A_{K+1}=\mathcal{B}_L^{K+1}A_{W,\beta_{N_{K+1}}},
\]

and equality on `U(1)` Wilson weights requires `q_m(\beta_{N_K})^{L^{2(K+1)}}=q_m(\beta_{N_{K+1}})^{L^{2(K+1)}}` for all `m`, i.e. `q_m(\beta_{N_K})=q_m(\beta_{N_{K+1}})` for all `m` (up to taking roots), which fails whenever `\beta_{N_{K+1}}\ne\beta_{N_K}` because `m\mapsto q_m(\beta)` is strictly decreasing. For example at `L=2`, `\beta_{N_K}=4^K`, `m=1`, the two coefficients differ (`checks.log` §3). Thus `(RG-LIM)` is a property of a moving-coupling coarse-action sequence, not convergence along a fixed semigroup trajectory; only the composition law on a fixed action is exact (`\mathcal{B}_M\mathcal{B}_L=\mathcal{B}_{LM}`).

### Conditional 4D bridge (no new 4D claim)

In actual 4D `SU(2)` Wilson gauge, all exact finite-`N` identities (1.1)-(1.2) and the ray equivalence `(RG-LIM)_{s,L,N_0} <=> (CTL)_s|_{{N_K}}` are valid. What is missing is a uniform analytic/spectral control of `A_K`. The exact conditional statement is:

- **If** along a floor-compatible 4D Wilson ray the coarse actions `A_K` converge uniformly on the fixed coarse torus (or their integer-time twisted traces converge) **and** a uniform tightness bound `sup_K L_{e,N_0}^{(s)}(t_0;A_K)<\infty` holds for every `t_0>0` (or along a sequence `t_0\downarrow0`), **then** the arithmetic-progression/tightness theorem upgrades convergence to all `t>0`, giving `(RG-LIM)_{s,L,N_0}` for all `L>=2`.
- Without the uniform tightness input, uniform convergence of coarse actions gives only `t>1` trace convergence (the boundary `t=1` can fail); without uniform control over all cutoffs, even all-ray `(RG-LIM)` does not imply full `(CTL)_s`, as Theorem 3 demonstrates in the actual 2D Wilson model.
- Verifying uniform coarse-action convergence or uniform tightness for actual 4D principal-tuned `SU(2)` Wilson remains `OPEN`; this report does not supply either estimate and does not claim any actual 4D Wilson theorem or counterexample.

---

## 6. Reproducibility and files

From this slot directory:

```sh
python3 checks.py > checks.log
```

`checks.log` records `SUMMARY CHECKS=32 FAILS=0`, deterministic, pure Python 3 stdlib, no file reads, no network. It covers:

- **§0** exact constants `c=1/8192`, `\delta=e^c-1` bracket, `\log 2>c`, `2/137>c`, `\log(3/\delta)` bracket;
- **§1** exact floor alignment over rational `s=p/q`, `L=2..5`, `N_0<=12`, ray compatibility `q|N_0`, irrational `\sqrt2` sample breaks, and the `s=7/10,L=3,N_0=2` witness;
- **§2** exact `Fraction` finite-group convolution powering `q_\chi^{L^2}`, composition, and trace equivariance for `L=2..5`;
- **§3** Decimal-precision Bessel ratios for `U(1)` and `SU(2)` (asymptotics, upper/lower bounds, monotonicity), exact coarse coefficients and trace limits for `\gamma_K\to\gamma`, `\infty`, `0`, finite-`N` coarse/fine trace identity at a floor-aligned box, and non-semigroup finite-`\beta` inequality;
- **§4** sieve to `X=200000` (squarefree density vs `6/\pi^2`), exact ray-invisibility for `K>=2`, piecewise `\gamma_N` ray-tail check, and strict separation of the `\gamma_0`/`\gamma_1` trace limits for all tested `t` in both `U(1)` and `SU(2)`;
- **§5** bounded vs escaping `\gamma_K` trace trends confirming the `t_U` dichotomy.

**Label summary.** Lemma 1, Theorems 1-2, Corollary 3: `PROVED` (analytic, exact 2D models and general straight-path block algebra). Theorem 3: `COUNTEREXAMPLE` in actual 2D `U(1)`/`SU(2)` Wilson principal-box families. Proposition 4 finite-`\beta` inequality: `NUMERICAL` arithmetic check plus exact strict monotonicity argument. Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
