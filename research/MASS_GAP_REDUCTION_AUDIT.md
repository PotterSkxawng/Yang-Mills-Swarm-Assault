# Mass-gap reduction audit: exact finite-box equivalences, uniformity boundary, and scope separation for 4D SU(2) Wilson theory

**Purpose.** Audit the strongest candidate exact equivalences that reformulate the mass-gap problem for the actual 4D SU(2) Wilson measure, test both directions for hidden uniformity gaps, and separate genuine equivalences from one-way implications and model-class counterexamples.

**Labels.** `PROVED` (exact algebra or rigorous rational-bounds verification), `PROVED-CONDITIONAL` (explicit open hypotheses named), `QUOTE` (source theorem used as input), `COUNTEREXAMPLE` (explicit abstract or low-dimensional class, never actual 4D SU(2) Wilson), `OPEN`.

---

## 0. Verdict

1. **Strongest proved exact equivalence.** On Smith's exact-shooting SU(2) Wilson sequence, the finite-box defect statement `E` (defined below) is exactly equivalent to (i) the four-torus weighted purity identity `(WPI)` (weighted product of the four torus purities with weights 8, 4, 2, 1), (ii) the single-cubic-torus excited-trace bound `(B_*(x))` for every fixed threshold `x` in `(0, x_*]`, with `x_* = 0.002711571818314...`, and (iii) the finite-volume confinement package on a dyadic dilation of the box. The equivalences are `PROVED` from quoted Smith telescoping and dyadic doubling, audit-verified convex elongation, and positivity of the Wilson transfer operator. All directions hold with one fixed box side independent of the cutoff `N` and one fixed threshold `K`.
2. **Not a mass-gap equivalence.** `E` implies a spectral and Osterwalder-Schrader mass gap along Smith's dyadic extraction only `PROVED-CONDITIONAL` on Smith's existence and reconstruction package. The converse, mass gap implies `E`, is `OPEN` and is not a consequence of reflection positivity: explicit reflection-positive and positive-transfer examples satisfy a gap while violating `E` or its one-box form. Hence there is no theorem of the form "Clay mass gap if and only if `(B_*)`".
3. **Not strictly easier.** `(B_*)`, `(WPI)` and the dyadic finite-volume package are equivalent reformulations of the same open finite-box trace bound `E`. They add no analytic estimate for weak-coupling actual Wilson. They are consumer-ready contract statements with exact constants, not a solution of a named open step.
4. **Uniformity is the content.** `E`, `(WPI)` and `(B_*(x))` require a single box side chosen before `N`: `exists s, exists K, for all N >= K`. If the side `s_N` is allowed to depend on `N`, the bound becomes trivial for every finite-volume positive transfer spectrum, because the excited trace tends to zero as the box time tends to infinity at fixed cutoff. Both the fixed-side statement and the moving-side counterexample are verified by exact checks.
5. **No cross-wall equivalence.** The finite-box purity wall (`E`, `(B_*)`, finite-volume confinement) and the block-spin cube-resampling wall (diagonal split inequalities `(H2)_diag` plus all-tori coarse mixing `(H1)`) are logically independent: class-level separators exist in both directions. No theorem transfers one to the other, and no actual-Wilson counterexample is known to either.

---

## 1. Pinned definitions, quantifiers and constants

Fix `G = SU(2)`, fundamental representation, odd block factor `L >= 13`, odd localization modulus `M_B`, terminal `h >= h_F`, lattice spacing `a_N = L^{-N}`, exact-shooting inverse coupling `beta_N(h)` (Smith, Theorem 4.8), and the raw periodic Wilson partition function `Z_N(S)` on the four-torus of physical side `S` in `2 M_B N` (all centre sectors, no twist, no sources). Along the tuning, `beta_N(h) = h + c_G N log L + O((log N)^21)` with `c_G = 11/(3 pi^2)`, so `beta_N(h) >= exp(20)/2 = 2.4258e8` at large `N`.

| Symbol | Definition |
|---|---|
| `D_N(h;S)` | `16 log Z_N(S) - log Z_N(2S)` |
| `(E)` | `exists l0 in 2 M_B N, exists K: for all N >= K, D_N(h;l0) <= 2/137` |
| `w_i` | `2^(3-i) = (8,4,2,1)`, sum `15`, `w_3 = 1` |
| `T_i(S)` | spatial three-torus with `i` sides `2S` and `3-i` sides `S`, `i = 0,1,2,3` |
| `theta_i(t)` | `Tr(T_{T_i(S)}^t) - 1 = sum_{j>=1} r_{i,j}^t`, top eigenvalue `1` simple, `0 <= r_{i,j} < 1` |
| `b_i(S)` | `2 log(1+theta_i(S)) - log(1+theta_i(2S)) = -log Tr rho_i(S)^2 >= 0` |
| purity identity | `D_N(h;S) = sum_{i=0}^3 w_i b_i(S)` |
| `(WPI)` | `exists l0, exists K: for all N >= K, sum_{i=0}^3 w_i b_i(l0) <= 2/137`; equivalently `prod_{i=0}^3 (Tr A_i^2/(Tr A_i)^2)^{w_i} >= exp(-2/137)` with `A_i = T_i^n P_{0,i}`, `n = l0/a_N` |
| `(M0_nec)` | per-torus thresholds `b_i <= 2/(137 w_i)` for all `i = 0..3` (equivalently `Tr A_i^2 >= exp(-2/(137 w_i)) (Tr A_i)^2`) |
| `(B_*(x))` | `exists s in 2 M_B N, exists K: for all N >= K, Tr(T_{(2 S_N)^3}^{S_N}) - 1 <= exp(x) - 1`, `S_N = s L^N` |
| `Phi_*(x)` | `2 sum_{i=0}^3 2^(3-i) log(1 + (exp(3^i x) - 1)^2)` |
| `x_*`, `s_*` | unique positive root of `Phi_*(x) = 2/137`: `x_* = 0.002711571818314234894...`; `s_* = exp(x_*) - 1 = 0.002715251454291249...`; rational bracket `271157/10^8 < x_* < 271158/10^8` |
| rational threshold | `x_0 = 13/5000 = 0.0026 < x_*`; `s_0 = exp(x_0) - 1 = 0.002603382931...`; exact rational proof `Phi_*(x_0) < 2/137` |
| `C_*`, `q_max` | `C_* = 1708/25 = 68.32`; `q_max = C_* (2/137) = 3416/3425 < 1`; `log(3425/3416) = 0.002631195788...` |
| Smith dyadic bounds | `delta_j^max = C_*^{-1} q_max^(2^j)`: `delta_9 = 3.8052e-3`, `delta_10 = 9.8926626483e-4`, `delta_11 = 6.6861213784e-5` |
| confinement thresholds | `q* = f^{-1}(1/548) = 0.0009132425...` with `f(t) = 2 log(1+t) - log(1+t^2)`; `r_min* = 0.9981751815...`; `log(1/q*) = 6.998509...`; `eta_* = exp(1/2055) - 1 = 4.867364e-4` |
| one-box threshold | `eta_0 = exp(1/8192) - 1 = 1.22077763e-4`; `m_B = log(1/eta_0) = 9.0108523...` |

---

## 2. Theorem 1: exact finite-box equivalence (`PROVED`, conditional only on quoted inputs)

**Theorem 1.** Fix Smith SU(2) exact-shooting data as in Section 1. For the actual finite-cutoff, finite-volume SU(2) Wilson transfer operators at `beta_N(h)`, the following statements are equivalent, with the quantifiers as written (`l0` and `s` are fixed and do not depend on `N`; `K` is fixed):

1. `(E)`: `exists l0 in 2 M_B N, exists K: for all N >= K, D_N(h;l0) <= 2/137`.
2. `(WPI)`: `exists l0, exists K: for all N >= K, sum_{i=0}^3 w_i b_i(l0) <= 2/137`, equivalently `prod_{i=0}^3 (Tr A_i^2/(Tr A_i)^2)^{w_i} >= exp(-2/137)` with `A_i = T_i^n P_{0,i}`, `n = l0/a_N`, `w_i = 2^{3-i}`. (The per-torus inequalities `b_i <= 2/(137 w_i)` for every `i` are necessary but not sufficient; see errata E8.)
3. `(B_*(x))`, for any fixed `x in (0, x_*]`: `exists s in 2 M_B N, exists K: for all N >= K, Tr(T_{(2 S_N)^3}^{S_N}) - 1 <= exp(x) - 1`, `S_N = s L^N`.
4. The finite-volume confinement package (zero-flux gap, shorter-time neutral and flux thermal traces, and flux gap with multiplicity or twist ratio, satisfying the sharp weighted inequality `sum_i w_i 2 log(1+X_i) <= 2/137`) on a dyadic box `2^j l0`, `j >= 12`.

**Dilation maps.** For `(E) => (B_*(x))`, choose `j(x) = min{j >= 0: delta_j^max <= x}` (finite because `delta_j^max -> 0`), set `s = 2^{j(x)} l0`. Then `log(1 + theta_cub) <= b_3 <= D_N(h; 2^{j(x)} l0) <= delta_{j(x)}^max <= x`, using the purity sandwich `log(1+theta) <= b_3 <= D`. Explicitly: `j = 10` suffices for every `x` in `[9.8927e-4, 2.7116e-3]`; `j = 11` suffices for `x = 1/8192 = 1.2207e-4`; `j = 10` suffices for `x_0 = 13/5000`. For `(B_*(x)) => (E)` with `x <= x_*`, set `l0 = 2s`: convex elongation `X_{t_i}(S) <= 3^i x` for the doubled tori, positivity time-squaring `theta(2S) <= (exp(X(S)) - 1)^2`, and `b_i(2S) <= 2 log(1 + v_i^2)` give `D(2 S_N) <= Phi_*(x) <= Phi_*(x_*) = 2/137`; the exact coupling identity `D(2 S_N) = D_N(h; 2s)` converts this to `E`. The equivalence (1) <=> (2) is exact because `exp(-D_N) = prod_i (Tr A_i^2/(Tr A_i)^2)^{w_i}`; the per-torus thresholds `b_i <= 2/(137 w_i)` for all `i` give only `D <= 8/137` and are necessary only (errata E8).

**Why the range is `(0, x_*]`.** The forward direction holds for every fixed `x > 0` by taking `j(x)` large enough. The reverse direction uses `Phi_*(x) <= 2/137`, which holds exactly when `x <= x_*` because `Phi_*` is strictly increasing from `0` to infinity. For `x > x_*`, `(B_*(x))` is a priori weaker and is not known to imply `E`.

**Quoted inputs.** Smith Proposition 4.36 (telescoping identity `D_N = sum w_i b_i`), Smith Lemma 10.75 (dyadic doubling `D_N(h; 2^j l0) <= C_*^{-1} q^{2^j}` whenever `D_N(h; l0) <= 2/137`), the audit-verified convex elongation lemma for positive transfer systems (One Cube note, Lemma 34), Wilson transfer-operator positivity and simple Perron eigenvalue (One Cube Proposition 29), and the universal positive-torus inequality `D(2S) <= Phi_*(X_{(2S)^3}(S))`.

**Label.** `PROVED` as an equivalence of statements on the actual Wilson family; no analytic estimate for actual weak-coupling Wilson is proved. `(E)`, `(WPI)`, `(B_*(x))` and the confinement package all remain `OPEN`.

---

## 3. Both-direction hidden-uniformity audit

| Direction | Step | Uniformity check | Verdict |
|---|---|---|---|
| `E => WPI` | `exp(-b_i) = Tr A_i^2 / (Tr A_i)^2`, `A_i = T_i^n P_{0,i}`; `D = sum w_i b_i` | same `K` for all four `i`; `n = l0/a_N` integer since `l0 in 2 M_B N`; no dilation | `PROVED` |
| `WPI => E` | `sum_i w_i b_i <= 2/137`, equivalently `prod_i (Tr A_i^2/(Tr A_i)^2)^{w_i} >= exp(-2/137)` | exact exponential form of `E`, same box | `PROVED` |
| per-torus thresholds alone | `b_i <= 2/(137 w_i)` for all `i` gives only `D <= 8/137` | n/a | `COUNTEREXAMPLE` to the per-torus iff: all `b_i = 2/(137 w_i)` gives `D = 8/137 = 0.0584 > 2/137`; sufficient per-torus budgets are `b_i <= 1/(274 w_i)` (weighted sum `= 2/137`) or uniform `b_i <= 2/2055` |
| `E => B_*(x)` | `j = j(x)` fixed; `s = 2^j l0` fixed; `X <= b_3 <= D <= delta_j^max <= x` | `j` independent of `N`; `S_N = s L^N` integer; `S_N >= 3` eventually | `PROVED` for all `x > 0` |
| `B_*(x) => E`, `x <= x_*` | `l0 = 2s`; elongation, time-squaring, `Phi_*(x) <= 2/137` | `s` fixed implies `l0` fixed; `Phi_*` strictly increasing | `PROVED` for `x <= x_*`; fails for `x > x_*` |
| `E <=> confinement` | same box for one direction; dyadic box `2^j l0`, `j >= 12` for the other | fixed `j >= 12`; dilation built in; no proper subset of the package suffices | `PROVED` (quoted finite-volume confinement theorem) |
| moving side `s_N` | at fixed cutoff the finite-volume spectrum has `theta_N(s) -> 0` as `s -> infinity`; similarly `b_i(S) -> 0` and `D_N(h;S) -> 0` as `S -> infinity` | **trivial**: any finite positive spectrum passes for large `N`-dependent side | `COUNTEREXAMPLE` to the moving-box reading; the fixed-side quantifier is essential |

**Moving-box witness.** Take one neutral excited mode with ratio `r = 1/2`, so `theta(s) = 2^{-s}` and `b(s) = 2 log(1 + 2^{-s}) - log(1 + 2^{-2s})`. At fixed `s = 1`, `D = 15 b(1) = 8.8168 > 2/137` (fails), while with the moving side `s_N = 10 + 2N`, `D = 15 b(12) = 7.32e-3`, `D = 15 b(30) = 2.79e-8`, and `D <= 2/137` for every `N >= 1`. The same holds for any finite set of positive excited energies. Thus allowing a cutoff-dependent box in `E` or `(B_*)` would empty both statements of dynamical content.

---

## 4. Non-equivalences, sharp one-way bounds, and model-class counterexamples

### 4.1 Transfer spectrum and sector decomposition (`PROVED` identities)

- Exact Hamiltonian form: with `H_i = -a_N^{-1} log T_i`, `Z_i(t) = Tr exp(-t H_i)`, `rho_i(S) = exp(-S H_i)/Z_i(S)`,
  `D_N(h;S) = sum_i w_i b_i(S)`, `b_i(S) = 2 log Z_i(S) - log Z_i(2S) = -log Tr rho_i(S)^2 >= 0`.
- Sector resolution: `gamma_all = min(gamma_0, gamma_f)` (zero-flux versus electric-flux gap); local gauge-invariant observables are centre-neutral, so local correlation decay sees only `gamma_0`, while `E` and all-sector gaps need both.
- Exact sector identity: `exp(-b_i) = sum_e pi_{i,e}^2 / m_{i,e}` with effective multiplicities `m_{i,e} = z_{i,e}^2 / z_{i,e}^{(2)} >= 1`. Reflection positivity gives only `m_{i,e} >= 1`; bounding `b_i` from above requires **upper** bounds on the multiplicities and excited trace.
- Sharp consequence `E =>` gaps: with `phi(m) = 2 log(1+m) - log(1+m^2)` strictly increasing on `[0,1]`, `phi(1) = log 2`, `phi^{-1}(b) = (exp(b)-1)/(1 + sqrt(1 - (exp(b)-1)^2))`:
  `D_N(h;S) >= sum_i w_i phi(exp(-S gamma_{i,N}))`, hence under `E`, `gamma_{i,N} >= S^{-1} log(1/phi^{-1}(2/(137 w_i)))`, with constants `(6.99851, 6.30445, 5.60946, 4.91262)/S` for `i = 0,1,2,3`.
- Sharp gap-plus-reference-trace sufficient condition: with `Theta_i = theta_i(t_*)`, `x_i = Theta_i exp(-gamma_i (S - t_*))`, `b_i(S) <= 2 log(1+x_i)`, so `D_N <= sum_i w_i 2 log(1+x_i) <= 30 log(1 + Theta exp(-gamma(S-t_*)))`; asymptotically optimal coefficient `30`; uniform threshold `Theta exp(-gamma(S-t_*)) <= exp(1/2055) - 1 = 4.867364e-4`.

### 4.2 Gap and twist data alone do not imply `E` (`COUNTEREXAMPLE`, abstract positive graded transfer class, not actual Wilson)

Take one vacuum state at energy `0`, `1094` neutral excited states and `2` odd-sector excited states, all at energy `7`. Then `Z(t) = 1 + 1096 exp(-7t)`. All-sector gap, neutral gap and flux gap equal `7 >= log(1/q*) = 6.998509`; twist ratio `r = 1 - 2 exp(-7)/Z(1) = 0.999088 >= r_min* = 0.998175`; flux weight `Q - 1 = 2 exp(-7)/Z(1) = 9.121e-4 <= q* = 9.132e-4`; yet
`D = 15 [2 log(1 + 1096 exp(-7)) - log(1 + 1096 exp(-14))] = 20.772 >> 2/137 = 0.014599`.
So gaps, twist suppression and flux weight at one box do not bound `E`; the missing input is small excited trace or bounded effective multiplicity.

### 4.3 Single-time trace does not decide `E` (`PROVED` sharpness)

With `f(t) = 2 log(1+t) - log(1+t^2)` and `t_3 = f^{-1}(2/137) = 0.0073532072...`, `2 log(1+t_3) - 2/137 = 5.4068e-5 > 0`. The same single-time trace `theta_3 = t_3` is realised by a rank-one excited spectrum with `b_3 = f(t_3)` (so `D = 2/137`, `E` holds) and by a many-mode spectrum with `theta_3(2 l0) -> 0` (so `D -> 2 log(1+t_3) > 2/137`, `E` fails). Any condition using only single-time traces is not equivalent to `E`.

### 4.4 The short-time condition `S1_5` is strictly stronger than `E` (`PROVED` + `COUNTEREXAMPLE`)

Let `eta_* = exp(1/2055) - 1` and `s_5 = eta_*^(1/32) = 0.7879123951...`. The condition `theta_i(l0/32) <= s_5` implies `E` and the full finite-volume confinement package. The converse fails already for two neutral excited modes with `exp(-l0 E) = eta_*/2`: then `theta(l0) = eta_*`, `theta(2 l0) = eta_*^2/2`, `D = 15[2 log(1+eta_*) - log(1+eta_*^2/2)] = 0.014596763 < 2/137` (so `E` holds), while `theta(l0/32) = s_5 * 2^(31/32) = 1.542058 > s_5`. At `t = l0/32` the inverse temperature is `32/l0`; a free massive glueball gas already gives a trace far above `0.788`, so `S1_5` is over-strong and retired as a target.

### 4.5 Reflection positivity, positivity improving, simple spectrum and arbitrary gap do not imply `E` (`COUNTEREXAMPLE`, reflection-positive transfer class, not actual Wilson)

For `r in (0,1)` let `K_{N,r} = (1-r) 11^T/N + r I`. It is strictly positive, symmetric, positivity improving, with simple top eigenvalue `1`, physical gap `-log r > 0`, and excited trace `theta(t) = (N-1) r^t`. Taking `r = 0.9`, `t = 5`: gap `= 0.10536 > 0`, while
`D(N=2) = 9.434`, `D(N=10) = 33.981`, `D(N=100) = 68.724`, `D(N=1000) = 103.609 >> 2/137`.
At fixed gap, `D` is unbounded in the excited multiplicity `N`. Reflection positivity and positivity improving supply qualitative positivity only; they give no upper bound on the excited trace and no uniform physical gap along a continuum tuning.

### 4.6 Osterwalder-Schrader dictionary and one-box spectral form (`PROVED`)

- On the cylinder `T^3_S x Z`, with `H_{S,N} = -a_N^{-1} log T_{S,N}` on the zero-charge subspace, for `m > 0`:
  `gap(H_{S,N}) >= m` if and only if `|omega(Theta Fbar tau_t F) - |omega(F)|^2| <= C_F exp(-m t)` for all `t >= 0` and all cylinder observables `F`, with `C_F = ||v_F - omega(F) Omega||^2`. Restricting to local contractible gauge-invariant observables gives the zero-flux gap. Periodic-torus thermal correlations differ from the vacuum matrix element by `(5 theta + 4 theta^2) ||F||_inf^2`, so a gap alone does not bound the torus thermal trace.
- One-box spectral form on the fixed physical box `(2 t_0)^3 x t_0`: with physical energies `E_j(N) = -N log r_j(N)` and `mu_N = sum_j delta_{E_j(N)}`,
  `X_{(2T_0)^3}(T_0) <= 1/8192` at `T_0 = N t_0` is equivalent to `limsup_N integral exp(-t_0 E) d mu_N(E) <= eta_0 = exp(1/8192) - 1 = 1.22077763e-4`. Equivalently, all excited physical energies are at least `m_B/t_0` with `m_B = log(1/eta_0) = 9.0108523...`; sharp conditional criteria: gap `>= m` plus shorter-time trace `Theta` at `t_1 <= t_0` gives the bound if and only if `Theta exp(-m(t_0 - t_1)) <= eta_0`; gap `>= m` plus counting `nu(m+u) <= A exp(gamma u)` gives `integral exp(-t_0 E) d mu_N <= A t_0/(t_0 - gamma) exp(-t_0 m)`.
- A single finite-volume gap does not determine the infinite-volume Osterwalder-Schrader mass gap: finite-volume gaps `gamma_all(S) > 0` with `gamma_all(S) -> 0` are compatible with a massless mode, and flux sectors can close the all-sector gap while the neutral gap stays positive. Uniform-in-volume neutral gaps at fixed cutoff do pass to every torus-limit Hamiltonian. Along a continuum tuning the physical gap requires the rescaled quantity `a_N^{-1} gamma_lat` bounded below; a fixed lattice-unit gap forces a trivial continuum.

### 4.7 Block-spin cube-resampling route (`QUOTE`, `PROVED-CONDITIONAL`, `OPEN`)

- On the diagonal dyadic tower (`k >= 12`, `0 <= beta_k <= k+2`, even `L_{0,k}` in `[2 n_0+4, exp(2^k/(17k))]`, `n_0 >= 2`), the coarse block-variable law satisfies `BP(n_0, 1/2)` (One Cube Corollary 166, quoted). The diagonal split inequalities `(H2)_diag`, uniform `C_{A,j} <= C_A` and summable `prod C_{B,i} <= Gamma < infinity` at all steps including intermediate non-Wilson laws, together with `(H1)` imply diagonal `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma` (Corollary 102 / finite bootstrap theorem). Diagonal `BP` plus a diagonal limit with existence, nontriviality, and bounded regularization yields a continuum gap `m_* = 16 varpi/(625 e^2 ell)` (composition of One Cube Theorems 64/66/84 with `q_n = (2+1/n)^4 <= 625/16`; a repaired consumer theorem quotes `varpi/(16 e^2 ell)`, which is `625/256 = 2.4414` times larger and is not used here).
- `(H2)_diag` is `OPEN`. The full-range version over `0 <= beta <= k+2` is contradicted conditionally on a fine or fibre covariance lower bound (`GC*` or polynomial covariance bound), neither of which is proved for actual Wilson; the weak-coupling exact-shooting wing is untouched. Current reductions of the remaining input are operator inequalities (averaged split `(X_avg)` with boundary-layer estimate `(BL)`; SDPI-Gram targets `(M1),(M2),(M3)` via diagonal coherence `R_coh <= C n'^2`), all open; generic reflection-positive or coarse-law arguments are excluded by explicit counterexamples.
- No implication between this wall and `E` is known in either direction. A time-product pure-link SU(2) gauge measure with rank-one slice transfer satisfies `theta = 0`, `D = 0` (all of `E`) and all lower split steps with constants `(1,1)` yet forces the top split constant `C_A >= (9/16) L_0/n_0`, which diverges along `L_{0,k} = 2^k`: `E` does not imply `(H2)`. Conversely a flat-Haar-refined Z2 model satisfies `(H2)` with `(1,1,1)` and `BP_loc(n_k,1)` yet has `D = 45 log 2 = 31.19 > 2/137`, and an extended-label model has reflection positivity, simple vacuum, uniform gap, `BP_loc` and `(H2)` while `D_k` diverges: `(H2) + BP_loc` does not imply `E`. These are constrained-class separators, not actual 4D SU(2) Wilson counterexamples.

---

## 5. Consumer chain and named open hypotheses

### Route A: finite-box purity wall (consumes Theorem 1)

| Step | Statement | Status | Missing hypothesis |
|---|---|---|---|
| A0 | `(B_*(x))` for one fixed `x in (0,x_*]` (e.g. `x_* = 0.0027115718...` or rational `x_0 = 13/5000`), `exists s in 2 M_B N, exists K, for all N >= K: Tr T_{(2 s L^N)^3}^{s L^N} - 1 <= exp(x) - 1` | `OPEN` | cutoff-uniform excited trace at one fixed physical cubic box along `beta_N(h)`; equivalent to `E`, `(WPI)`, and the confinement package |
| A1 | `(B_*(x)) <=> E` (`x <= x_*`) | `PROVED` | quoted Smith telescoping and dyadic doubling, convex elongation, positivity |
| A2 | Smith Lemma 10.75: `D_N(h; 2^j l0) <= C_*^{-1} q^(2^j)`, `q <= 3416/3425` | `QUOTE` | A1 |
| A3 | Smith Proposition 10.76: uniform transfer gap `>= m_{l0} = l0^{-1} log(1/q) >= 0.0026312/l0` and thermal condition on the dyadic family `l_N = 2^{j_N} l0`, `N 2^{-j_N} -> 0` | `QUOTE` | A1 plus the stated hypotheses |
| A4 | Smith Theorem 10.18: `ker H = C Omega`, `spec H subset {0} U [m_{l0}, infinity)`, clustering | `QUOTE` | A3 |
| A5 | existence half: subsequential Osterwalder-Schrader-Schwinger family, scalar short-distance law, nontriviality | `PROVED-CONDITIONAL` | Balaban inputs `(B1)-(B6)` verified in print, exact-shooting containment (Theorem 4.8; one-loop chain conditional on `(B1)-(B3)`), UV-transfer Remark 4.7, `(I1)` joining-scale local operator product expansion, `(I2)` increment-birth/stress tensor, `(SP)` bridge, literal two-loop `L10` flow (`OPEN`) |
| A6 | full Wightman theory: O(4) covariance, clustering, sharp-time fields, stress tensor and operator product expansion | `PROVED-CONDITIONAL` | `E1` and `E4` depend on the gap hypothesis; Wightman fields and stress tensor require `(I1)` and `(I2)`; contact terms separate |
| A7 | nontriviality and short-distance asymptotic-freedom law | `OPEN` | coupling not zero; matching of renormalized lattice fields to gauge-invariant polynomials in curvature and covariant derivatives; trajectory identification if importing an alternative tuning |
| A8 | all compact simple gauge groups `G` and all Clay clauses | `OPEN` | group-uniform lift of the SU(2) core; refereed publication and acceptance |

### Route B: block-spin cube-resampling wall (independent)

| Step | Statement | Status | Missing hypothesis |
|---|---|---|---|
| B1 | coarse law satisfies `BP(n_0, 1/2)` on diagonal towers | `QUOTE` (One Cube Corollary 166) | none on this tower |
| B2 | diagonal split inequalities `(H2)_diag`, uniform `C_{A,j} <= C_A`, summable `prod C_{B,i} <= Gamma`, all intermediate laws | `OPEN` | averaged split `(X_avg)`, boundary layer `(BL)`, `(BP_f)`, SDPI `(M1),(M2),(M3)` all open |
| B3 | diagonal `BP(n_k, varpi)`, `varpi = min(1/2, 1/C_A)/Gamma` | `PROVED-CONDITIONAL` | B1 + B2 |
| B4 | diagonal limit with existence and nontriviality, observable regularization | `OPEN` | separate hypotheses, not supplied by `(H2)` |
| B5 | continuum gap `m_* = 16 varpi/(625 e^2 ell) = 16 min(1/2, 1/C_A)/(625 e^2 Gamma ell)` | `PROVED` (composition One Cube Theorems 64/66/84; conservative) | B3 + B4 |

### Route C: strong-coupling pressure seed (same finite-box wall, stronger sufficient input)

`(P) => (M-degree) <=> (B-degree)` along a tuning; `(B-degree)` plus the sharp theorem of the One Cube sequence and the universal positive-torus inequality give `(B_*(x))` and `E` at a fixed larger side (`t_1 >= 5.17079 t_0`). Missing: weak-coupling `(P)` or `(B-degree)` along the actual tuning (strong-coupling proofs stop at `beta_W <= 0.3633` conditional, `0.3626` unconditional, versus `beta_N >= 2.4258e8`), trajectory match to Smith shooting, and continuum-limit trace hypotheses for the continuum-box form.

**Status of all leaves.** A0, B2, B4 and C-pressure remain `OPEN` for actual 4D SU(2) Wilson. No exact equivalence in this note closes any of them.

---

## 6. Errata for consumers

- **E1 (dyadic bound versus `1/8192`).** Earlier wording stated `delta_10^max < 1/8192 < x_*`. This inequality is false:
  `delta_11^max = 6.6861213784e-5 < 1/8192 = 1.220703125e-4 < delta_10^max = 9.8926626483e-4 < x_* = 2.7115718183e-3`.
  Consequences: `(B_*(1/8192))` is covered by the `j = 11` dilation (`s = 2^11 l0`), not by `j = 10`; and `E <=> (B_*(x))` holds for every fixed `x in (0, x_*]` with `j(x) = min{j: delta_j^max <= x}`. The main theorem and constants `x_*`, `s_*`, `x_0 = 13/5000` are unaffected (verified by exact rational arithmetic).
- **E2 (equivalence is not strict simplification).** `E <=> (WPI) <=> (B_*(x)) <=> dyadic confinement` are reformulations of one open finite-box trace bound. They are not strictly easier than `E` and are not a proof of it.
- **E3 (mass-gap arrow is one-way and conditional).** `E` implies a spectral/Osterwalder-Schrader gap only `PROVED-CONDITIONAL` on Smith's existence chain; `gap => E` is `OPEN`. Do not state "mass gap if and only if `(B_*)`".
- **E4 (flux-gap factor).** The universal factor-7 bound `8.9435` or `8.9444` on `l0 Delta_flux` is invalid; generic bound is `log(m_f/q_i) >= log(1/q*) = 6.998509` for `m_f = 1`, `i = 0`; `8.097121` for a 3-fold orbit; `8.944811` only if `m_f = 7`.
- **E5 (`S1_5` direction).** `S1_5 => E => confinement`; the converse fails. `S1_5` is strictly stronger than `E` and physically over-strong.
- **E6 (full-range `(H2)_diag`).** The UV-wing refutation is conditional on open fine/fibre covariance lower bounds; it is not an unconditional no-go and supplies no actual-Wilson counterexample. The weak-coupling exact-shooting wing of `(H2)_diag` remains open.
- **E7 (model-class labels).** Every counterexample in Sections 3, 4.2, 4.4 and 4.5 (moving-box witness, graded transfer spectrum, two-mode `S1_5` witness, reflection-positive kernel) is an abstract positive, reflection-positive or finite-rank class, not actual 4D SU(2) Wilson.
- **E8 (per-torus purity thresholds are necessary only).** Earlier notes stated that `E` is equivalent to `Tr A_i^2 >= exp(-2/(137 w_i)) (Tr A_i)^2` for every torus `i = 0,1,2,3`. The forward direction is correct; the reverse is false. Setting `b_i = 2/(137 w_i)` on all four tori gives `D = sum_i w_i b_i = 8/137 = 0.0584 > 2/137`. The exact equivalence is the weighted purity identity `(WPI)`: `sum_i w_i b_i <= 2/137`, equivalently `prod_i (Tr A_i^2/(Tr A_i)^2)^{w_i} >= exp(-2/137)`. Sufficient per-torus budgets: `b_i <= 1/(274 w_i)` for all `i` (weighted sum exactly `2/137`) or uniform `b_i <= 2/2055`.
- **E9 (continuum gap constant on the block-spin route).** The composition of One Cube Theorems 64/66/84 with `varpi = min(1/2, 1/C_A)/Gamma` gives `m_* = 16 varpi/(625 e^2 ell)`. A repaired consumer theorem quotes `varpi/(16 e^2 ell)`, larger by the factor `625/256 = 2.44140625`; the conservative composition is used here.

---

## 7. Reproducible checks

A pure Python 3 standard-library script (`fractions`, `decimal`, `math`; no file reads, no network, deterministic) was run with 31 PASS and 0 FAIL. It verifies:
- exact constants and weights; exact rational dyadic bounds `delta_9, delta_10, delta_11^max`; the correction `delta_11^max < 1/8192 < delta_10^max`;
- exact rational certificate `Phi_*(13/5000) < 2/137` (upper bound equals `4510755686051960411795948830 / 315434892055266535668205698961 = 0.014300116441... < 2/137`) and rigorous rational bracket `Phi_*(271157e-8) < 2/137 < Phi_*(271158e-8)` using rational Taylor bounds for `exp` and `log1p`;
- high-precision `x_* = 0.002711571818314235`, `s_* = 0.002715251454291249`, `s_0 = 0.002603382931238`, ratios `x_*/delta_10^max = 2.7410` and `x_*/(1/8192) = 22.2132`, `log(3425/3416) = 0.0026311958`, `eta_0` and `log(1/eta_0) = 9.0108523`;
- sharp per-torus gap constants `(6.99851, 6.30445, 5.60946, 4.91262)` and `phi(1) = log 2`;
- the `S1_5` counterexample (`D = 0.014596763 < 2/137`, `theta(l0/32) = 1.542058 > s_5 = 0.787912395`), the single-time envelope gap `5.4068e-5`, the graded-spectrum counterexample `D = 20.772`, the reflection-positive kernel `D(2) = 9.434 < D(10) = 33.981 < D(1000) = 103.609`, and the moving-box trivialization witnesses `D(1) = 8.8168`, `D(12) = 7.32e-3`, `D(30) = 2.79e-8`;
- the per-torus purity counterexample `D = 8/137 > 2/137` for `b_i = 2/(137 w_i)`, the sufficient per-torus budgets `b_i <= 1/(274 w_i)` and `b_i <= 2/2055` (both weighted sum `2/137`), and the exact constant ratio `625/256 = 2.44140625` between the repaired block-spin consumer constant and the conservative composition `16 varpi/(625 e^2 ell)`.

---

## 8. Credits and references

- Jaffe and Witten, Quantum Yang-Mills Theory, Clay Mathematics Institute problem description (official statement and scope).
- Smith, quantum Yang-Mills existence and mass-gap manuscript (Zenodo deposit 2026): exact-shooting Theorem 4.8, transfer-operator Proposition 3.5, purity telescoping Proposition 4.36, dyadic Lemma 10.75, Proposition 10.76, Theorem 10.18.
- One Cube Estimate note, arXiv:2610.00341v7: Proposition 29 (Wilson positive transfer system), Lemma 34 (convex elongation), Corollary 102 / Theorem 101 (block bootstrap), Corollary 166 (coarse block mixing), Theorem 64 (covariance decay).
- Osterwalder and Seiler (1978), Osterwalder and Schrader (1973, 1975), Seiler (1982), Glimm and Jaffe (1987), Balaban (1984-1988) for reflection positivity, reconstruction, and renormalization-group inputs.
- Companion public notes in this corpus on the single-cubic-torus equivalence, finite-volume confinement, transfer gap and trace geometry, reflection-positive spectral bounds, block-spin equivalence separators, and the master implication ledger; all quoted inputs keep their original labels.

**Non-claims.** No proof or disproof of actual 4D SU(2) Wilson existence, mass gap, confinement, Smith `E`, block split inequalities, or any Clay clause. No strictly easier equivalent of the mass gap is proved. The only new verification here is the exact equivalence contract, its uniformity audit, the erratum `delta_11^max < 1/8192 < delta_10^max`, and the explicit model-class separation witnesses.

---

## Addendum (post-publication audit): T2N gate screening of boundary, subsequence, neutral-sector and torus-trace candidates

1. **Gate adopted.** The nine-condition gate T2N-0..8 is applied to every candidate: T2N-0 novelty, T2N-1 named route/target, T2N-2 exact theorem, T2N-3 actual-Wilson instantiation, T2N-4 load-bearing on a live actual-Wilson route, T2N-5 strictly easier concrete target, T2N-6 unconditional label (no unproved external input), T2N-7 independent verification, T2N-8 scope honesty. No candidate passes T2N-5 and T2N-6 simultaneously.

2. **Boundary and subsequence screening (`E_sub`).** Smith's Cauchy bound `|D_N(h;S) - D_K(h;S)| <= C_B(S,h) e^{-dK}` implies `|D_N - D_inf| <= C_B e^{-dN}` at each fixed admissible box, so `liminf = limsup = D_inf` and the subsequence/liminf defect `E_sub` (exists `l0`: `liminf_N D_N(h;l0) <= 2/137`) is exactly `exists l0: D_inf(h;l0) <= 2/137`. Consequences (`PROVED`): (i) `E_sub => E_s` for every threshold `s > 2/137` (choose `K` with `C_B e^{-dK} <= s - 2/137`), in particular for every `s` in `(2/137, 25/1708)` and at optimized `s_0 = 1469/100000`; (ii) `E_sub and not E` holds iff every `E_sub` witness has `D_inf(h;l0) = 2/137` and `D_N(h;l0) > 2/137` for infinitely many `N`; (iii) `D_inf = 2/137` occurrence is `OPEN` for actual Wilson, and no printed Smith inequality forces or excludes exact equality; (iv) `E_sub` implies a mass-gapped subsequential continuum limit only `PROVED-CONDITIONAL` on Smith's existence package, via a threshold extension of dyadic doubling with explicit rational certificates: fixed certificate `theta_mid = 6841/467992`, `q = 6841/6850 < 1`, rate `1.3147325e-3 / l0`; optimized certificate `s_0 = 1469/100000`, `C = 17015619/250000`, `q = 24995944311/25000000000 < 1`, rate `1.6224072e-4 / l0`; the rate `m_0 = l0^{-1} log(3425/3416) = 0.0026312 / l0` is recovered only in the limit `eps -> 0`, not at a fixed uniform `s > 2/137`. Single-cubic liminf equivalence: `E_sub <=> B_*^sub(x)` for every `x in (0, x_*]`; the extensions to `x_max = 0.002715040734557` (root of `Phi_*(x) = 25/1708`) and `x_opt = 0.002719812750` (optimized constants) change the threshold by at most `+0.304%`. Verdict: logical theorems `PROVED` / `PROVED-CONDITIONAL`, but `NOT-TIER-2`: the boundary relaxation is strictly weaker only at `D_inf = 2/137` from above, fails novelty/constant-tweak gates, and remains `OPEN` for actual Wilson.

3. **Neutral-sector candidate (`E_0`) screened and refuted as stated.** Define `D_{0,N}(h;l0) = sum_i w_i [2 log(1 + z_i(l0)) - log(1 + z_i(2 l0))]` using the zero-flux projection along one slicing direction, and `E_0`: exists `l0`, `K` with `D_{0,N} <= 2/137` for all `N >= K`. The claim that Smith's dyadic doubling works verbatim for `D_0` is false as stated: the zero-flux projected partition function depends on the slicing direction on anisotropic tori. Exact 3D Z2 lattice gauge witness (`w(0)=1, w(1)=1/2`): `Z_full = 14473/64` is direction-symmetric, while `Z_0 = 36121/256` for spatial `[2,2]` time `1` versus `44793/256` for spatial `[1,2]` time `2` (2D `(2,3)`, `(2,4)` are symmetric). In 4D Z2 gauge strong-coupling series on `L = (2,4,2,2)`, leading noncontractible coefficients are `2 t^4 + t^8 + ...` for one slicing versus `3 t^8 + ...` for another. Algebraically, the telescoping identities need a single-valued `f_0(v)` on shape space, and non-commuting neutral projections can violate directional Step 1: `P = diag(1,0)`, `A = [[1,1],[1,1]]` gives `Tr(PA) = 1`, `Tr(PA^2) = 2 > (Tr PA)^2`, so `2 log Tr(PA) - log Tr(PA^2) = -log 2 < 0`. Valid remnants (`PROVED`): `E => E_0` by the exact split `b_i = b_{i,0} + F_i` with `F_i >= 0` under `D <= 2/137 < 1/4`; `E_0` is strictly weaker in the centre-graded transfer class (neutral rank-one sector plus seven flux sectors with top eigenvalue `1/2` gives `D_0 = 0`, `D = 15 log(81/11) = 29.9483 > 2/137`); `E_0` alone does not control the flux thermal trace (centre-graded model with physical flux gap `2^{-N^2}/l0` gives dyadic flux trace `phi_N = 7 e^{-1/2} = 4.2457` constant and full defect tending to `15 log 8 = 31.19`; a weak flux thermal-trace condition or a cylinder/Def.-44 existence bridge is needed). Verdict: verbatim neutral-doubling route killed as stated (`ERRATUM` on claim 1); its repair (direction-symmetric neutral defect plus flux control) is `OPEN`, actual-Wilson, and not an achieved reduction. All models are model-class witnesses, not actual 4D SU(2) Wilson counterexamples.

4. **Torus-trace control (`(TC1)+(TC2)+(TC3)`) screening.** `(TC1)` identification of `D_inf(h;S)` with continuum all-sector finite-volume transfer traces is not supplied by Smith's estimates. Obstructions: cutoff-growing inert multiplicity `M_N = 2^N` at fixed physical gap 3 yields `D_N(S=5) = 0.0094, 8.35, 380.3, 831.8` at `N = 10,20,40,80`, going to infinity for every fixed `S`; multiplying the raw partition function by `e^{c_N}` leaves every normalized correlator and the gap unchanged but shifts `D_N` by `15 c_N` (`c_N = 1/100` gives `+0.15 > 2/137`). `(TC2)` free massive scalar torus defect decays and crosses `2/137` at `mS ≈ 8.3` (`PROVED` for the free field), but actual Wilson thermal/free-energy control is `OPEN`; flux-topological degeneracy (neutral gap 20, seven zero-energy flux vacua: `D = 15 log 8 = 31.19`) and a massless ghost factor (`D = 15 c_inf = 0.196`) obstruct factor-wise or visible-sector versions. `(TC3)` strict margin `D_cont(S_0) < 2/137` gives literal `E` at `S_0`. The equivalence `MG <=> E <=> E_sub <=> B_*(x)` is only `PROVED-CONDITIONAL` on `(EX)+(TC1)+(TC2)`; `MG => E` is `OPEN` for actual Wilson. Verdict `NOT-TIER-2`.

5. **Gate verdict and reserve target.** No sub-deliverable of this campaign satisfies T2N-5 (strictly easier concrete target) and T2N-6 (unconditional) simultaneously. All exact equivalences are same-content reformulations of `E`; all weakenings are boundary-only or constant-level; all conditional bridges depend on `OPEN` actual-Wilson inputs; all separators are model-class. A reserve target is therefore required. Candidate reserve attacks, in order: (a) direction-symmetric neutral defect `E_0^sym` with dyadic recursion plus weak flux thermal-trace control `(FT_flux)` or a cylinder/Def.-44 bridge (kill if single-valuedness or dyadic recursion fails for the symmetric definition); (b) IR-band diagonal split inequalities on the Smith-matched weak-coupling tower; (c) fixed-box torus-trace identification `(TC1)` or an actual-Wilson obstruction sharper than cutoff-growing multiplicity; (d) weak-coupling neutral volume-uniform local clustering beyond `beta* ≈ 0.0117` (the only route with a proved strong-coupling endpoint).

6. **Post-publication errata and verification notes.** (i) Per-torus purity thresholds are necessary only (E8), and the block-spin continuum gap constant is `16 varpi/(625 e^2 ell)`, not `varpi/(16 e^2 ell)` (E9). (ii) An independent Route-2 script log contained one failed self-test because the expected bracket for `f(1/2)` was wrong; the true value is `f(1/2) = ln(9/5) = 0.5877866649`, and the analytic report is unaffected (`ERRATUM`, test harness only). (iii) The Route 4 certificate log is fixed at 49 PASS / 0 FAIL with a zero-sector corruption control, while its report text still needs the weighted-product correction E8. (iv) The Route 3 certificate suite is 33 PASS / 0 FAIL with 18/18 corruptions detected and confirms the ordering `delta_11^max < 1/8192 < delta_10^max` and the exact ratio `625/256`. (v) The Route 8 support note retains inline scratch text that should be removed before citation; its corrected formal content is summarized in item 3 above.

---

## Addendum 2 (2026-12-27): consumer errata, aspect-ratio correction, pinned versus tuned box forms, and verification status

1. **Positivity caveat for boundary witnesses.** The sequences `D_N = 2/137 - e^{-N}` and sign-alternating `D_N = 2/137 + (-1)^N e^{-N}` with raw amplitude `e^{-N}` are negative at small `N`: `N = 1..4` for the minus sequence, and odd `N = 1,3` for the canonical alternating sequence (which is even above, odd below). Since `D_N = sum_i w_i b_i >= 0`, such sequences are not realizable by positive transfer spectra at those `N`. Use the shifted amplitude `2/137 +/- 2^{-(N+6)}` (positive for all `N`, since `2^{-7} = 0.0078125 < 2/137`) or restrict the domain to `N >= 5` / `N >= 7`. All logical truth values of the boundary classification are unchanged: `D_inf = 2/137` approached from above has `E_sub` true and `E` false.

2. **Aspect-ratio correction (no aspect is optimal).** For every isotropic aspect `lambda >= 2` and every `x in (0, x_{*,lambda}]`, `E` is exactly equivalent to the single-cube-torus trace bound `B_lambda(x)` on spatial cube `(lambda S)^3` at time `S`, with convex factor `c_lambda = (2 lambda - 1)/(lambda - 1)` and threshold `x_{*,lambda}` the root of `Phi_lambda(x) = 2/137`, `Phi_lambda(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{c_lambda^i x} - 1)^lambda)`. The threshold `x_{*,lambda}` is strictly increasing in `lambda`: `x_{*,2} = 0.0027115718`, `x_{*,2.5} = 0.00647443`, `x_{*,3} = 0.01095738`, `x_{*,4} = 0.01996947`, `x_{*,10} = 0.05072206`, `x_{*,100} = 0.08235435` (limit approximately `0.0865`), while `c_lambda` decreases to `2`. Hence `lambda = 2` (the cubic pair used above) is the canonical minimal integer two-way aspect, not the threshold- or factor-optimal aspect. Every `lambda >= 2` variant is an equivalent restatement of `E` with no new analytic estimate; `1 < lambda < 2` is at best a sufficient condition, and `lambda <= 1` gives no equivalence.

3. **Pinned versus tuned one-box forms.** On Smith's exact-shooting sequence, the fixed-side pinned form `(B°_pin)`: `X_{(2 s L^N)^3}(s L^N) <= 1/8192` for all `N >= K` is exactly equivalent to `E` (forward at dyadic `j = 11`, `s = 2^{11} l0`, because `delta_11^max = 6.686e-5 < 1/8192`; reverse because `Phi_*(1/8192) = 2.79425e-5 < 2/137` and `Phi_*(1/4097) < 2/137`), and likewise for the pinned magnetic form `psi <= 1/4097`. By contrast, the moving-box/tuned versions with `T_0 = T_0(N) <= N t_0` require trajectory matching `M2` plus strict-margin box pinning (`u_0^{15/2}/64 = 9.7138e-5 < 1/8192` at `t_1 = 15 t_0`) plus MAC ascents; they are `PROVED-CONDITIONAL`/`OPEN`, not parameter-free equivalences. Consumers must state which version they use.

4. **Verification concurrence.** Independent audits and certificates agree with all rulings: exact check suites at 84/0 (clean-room, 16/16 corruptions rejected), 56/0 (reserve screening), 29/0 (aspect probe), 46/0, 37/0, 31/0, 29/0, 20/0, 17/0, 10/0, 8/0, and a public bridge at 100/0. Route 8 verbatim neutral dyadic doubling remains refuted as stated by the exact 3D Z2 direction-asymmetry witness (`Z_full = 14473/64` symmetric, `Z_0 = 36121/256` versus `44793/256`, difference `271/8 = 33.875`) and by the non-commuting neutral projection example (`Tr PA = 1`, `Tr PA^2 = 2 > 1`). `E` implies `E_0` by the small-trace monotonicity lemma, not by termwise nonnegativity: an exact counterexample has `R_0 = 11881/199 > R = 3249/56`, i.e. `D_0 > D`; `E_0` does not imply `E` (`D = 15 log(81/11) = 29.9483 > 2/137` with `D_0 = 0`), and `E_0` alone needs a flux thermal-trace bound or a cylinder/Def.-44 bridge.

5. **Reserve screening status.** The first reserve screening suite (9 candidate weakenings; exact standard-library checks except high-precision decimal Renyi-moment witnesses) finds none passes the strict-easier and unconditional gates simultaneously; its strongest row, the neutral-only candidate, passes literal strict-easier but fails the unconditional gate. Two further reserve probes (a direct one-box attack and an independent line-audit of the threshold extension) have no landed artifacts yet. All actual-Wilson targets remain `OPEN`; no strictly-unconditional, strictly-easier equivalence is proved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
