# Actual-Wilson scope enforcement and consumer-ready statements and constants for E, the mass gap, and (H2)

**Role:** Bridge/Consumer 2 (B2), campaign on the UV-wing `(GC*)/(CD-poly-W)` witness/barrier problem.
**Date:** 2026-12-24.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`.

## Integrator card

- **Exact claims / labels.**
  1. **Scope audit and errata (`PROVED` logical/exact corrections; no change to the leading model-class theorems).** The Gaussian all-chaos barrier `E_n(f) >= (m/M) Var(f)`, the bounded-density barrier `E_n(f) >= (a/b) Var(f)`, and the smooth/separated-parity non-Gaussian counterexamples are `PROVED` only for their stated model classes; **no actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E` or mass-gap theorem is proved, and none is refuted.** Errata/corrections delivered: (E1) the phrase "no Gaussian field can witness `(GC*_1)`" is a category slip because `(GC*_1)` is defined for the Wilson sequence; corrected wording given. (E2) The smooth-counterexample report's phrase that "finite density ratios" do not imply a positive resampling lower bound is false as written: a fixed bounded density ratio `0<a<=dmu/dnu<=b` gives `lambda_n >= a/b>0`; the smooth family escapes because its density ratio to a Gaussian/product reference is unbounded, not because finite ratios fail. (E3) The tilt constant `alpha^3/beta^4` (`e^{-7B}`) is valid but strictly weaker than the sharp-in-class `a/b` (`e^{-2B}`); consumer constants must use `a/b`. (E4) Several smooth/separated-parity counterexamples display the unbounded witness `f=x_a`; the official infimum is over bounded functions. Repair `f_2=clip(f,-2,2)` is 1-Lipschitz, preserves the conditional-variance bound `<=3eps^2+eps^4`, and gives `Var(f_2(X_1)) >= 0.936158 > 0.89` for `eps<=1/4` (`PROVED`). (E5) The odd Rademacher mixture is a random-environment counterexample whose component covariances are scalar but whose mixture covariance is `(1-b^2)I+b^2 11^T`; its exact density range is `B_N=log((p^N+q^N)/(pq)^{(N-1)/2})`.
  2. **Consumer card for `E` (`PROVED` statements/constants; `E` itself `OPEN` for Wilson).** Exact statement `D_N(h;S)=16 log Z_N(S)-log Z_N(2S)`, `exists l_0, K: D_N(h;l_0)<=2/137` for all `N>=K`. Certified constants: `C_*=1708/25`, `q=C_*delta_0<=3416/3425`, dyadic doubling `delta_{j+1}<=C_*delta_j^2`, `delta_j<=C_*^{-1}q^{2^j}`; uniform dyadic-torus gap consequence `>= l_0^{-1} log(3425/3416)=0.0026312/l_0`; one-cutoff form `D_K<=3/274` and `C_B e^{-dK}<=1/274`; sharp fixed-box `T_0` trace consequences `q_*=f^{-1}(1/548)=0.0009132425`, zero-flux gap `>=6.998509/l_0`, flux gap `>=8.943506/l_0`, twist ratio `>=0.99817518`, area-law exponent `6.999422/l_0^2`, table `q_i` for weights `(8,4,2,1)`. Separations: `2/137` is `59.81x` weaker than the literal `1/4097` threshold, and gap+twists do not imply `E` (single neutral mode at `7/l_0` gives `D=0.0273315>2/137`; sharp single-mode threshold `x=0.000486855`, `log(1/x)=7.627544`). C16 barriers give **zero** arrow to `E`.
  3. **Consumer card for the mass gap (`PROVED-CONDITIONAL` on `E` plus the existence/OS interface `(I)`; actual Wilson `OPEN`).** Chain: `E => Lemma 10.75 => Proposition 10.76 => Hypothesis 10.16`, with the uniform dyadic-torus constant `Delta >= l_0^{-1} log(1/(C_* delta_0)) >= 0.0026312/l_0`; sharper constants `6.998509/l_0` (zero-flux) and `8.943506/l_0` (flux) hold on the fixed box `T_0` only and must **not** be quoted as the uniform dyadic or continuum mass-gap constant.
  4. **Consumer card for `(H2)` (`PROVED-CONDITIONAL` on quoted Cor. 166/Cor. 102 and full-range `(H2)_diag`; actual Wilson `OPEN`).** Exact `BP(n,varpi)`, split inequality `S(n',n;C_A,C_B)`, endpoint `varpi=min(1/2,1/C_A)/Gamma`; certified sample constants `log Gamma<=7/12`, `Gamma<=1.792002`, `varpi>=0.279017`, `K_1=1/4<=1/2`. Implication ladder: `(CD-poly-W) => (CD-subexp-subseq-W) => (GC*_1) <=> (BP-fail_1) => (with Cor. 166/102) not (H2)_diag`; conversely full-range `(H2)_diag` forbids `(GC*_1)` and `(CD-)`. C16 barriers contribute only necessary conditions: Gaussian comparisons need `m_k/M_k -> 0`, bounded-density comparisons need `a_k/b_k -> 0`; actual SU(2) Wilson at the UV-wing has exact density ratio `a/b=e^{-12 beta_W L^4}` relative to product Haar for even `L` (`PROVED`, explicit all-minus-plaquette configuration below), at `k=12` exponent `168*2^{72}=7.93e23`.
- **Scope.** All actual 4D SU(2) Wilson targets above remain `OPEN`; no Clay claim. All finite/model computations are model-class statements.
- **Constants:** `m/M`; `a/b`; `2/137`; `1708/25`; `3416/3425`; `log(3425/3416)=0.0026311958`; `q_*=0.0009132425`; `6.998509`; `8.943506`; `6.999422`; `q_i=(0.000913243,0.001828158,0.003663036,0.007353207)`; `x_{15}=0.000486855`; `7.627544`; `59.8102`; `log Gamma=7/12`; `Gamma<=1.792002`; `varpi>=0.279017`; `e^{-12 beta_W L^4}`; `168*2^{72}`; thresholds `k=80,90,106,120`; clip bound `0.936158`.
- **One-line public summary:** An independent scope audit and certified constant card separate the model-class resampling barriers from actual 4D SU(2) Wilson, repair five overclaims, and deliver exact consumer statements and constants for Smith's `E`, the conditional mass-gap chain, and the `(H2)` endpoint.
- **Opening exploited -> result -> ledger change:** prior-wave Gaussian all-chaos, bounded-density, smooth-counterexample, tilt and consumer-DAG reports, plus the Smith `E`/transfer-trace and `(H2)`/Cor. 102 audits -> scope errata E1-E5, certified `E`/mass-gap/`(H2)` consumer card, explicit Wilson density-ratio configuration, and 52 exact checks -> advances C16-L8 (bridge to C05/C06/C08/E) on the scope and `E`/mass-gap face, with cross-checks on C16-L1/L2/L3; actual-Wilson edges remain `OPEN`. (Overlap with the sibling bridge report, which owns the `(H2)` endpoint DAG: this report differs by delivering the `E`/mass-gap constants, independent errata, and fresh certificates.)

---

## 1. Scope audit and errata

The campaign's actual-Wilson targets are properties of the sequence `mu_k = mu^{Wilson}_{Lambda_{L_k}, beta_k}` along `beta_k=k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, `d_k=floor(sqrt(n_k L_k))`. Model measures (Gaussian, product, tilted, finite mixtures, U(1)/Z_2 link models) are not members of that sequence. The following corrections are exact statements about what the prior reports prove.

### E1. Category slip in the Gaussian barrier wording (`AUDIT`)
The Gaussian report concludes that "no centered Gaussian field with uniformly bounded covariance condition number can witness `(GC*_1)`". Since `(GC*_1)` is defined only for the Wilson sequence `mu_k`, the literal sentence is category-incorrect. Corrected statement (`PROVED`): *for every centered Gaussian field on the torus with `mI <= C <= MI`, `lambda_n >= m/M`; hence the BP-failure analogue `lambda_{n_k}->0` fails in the Gaussian surrogate class whenever `m_k/M_k >= c_0>0`, and a Gaussian comparison route to the actual-Wilson `(GC*_1)` must exhibit `m_k/M_k -> 0`.* The proof and constant `m/M` are unaffected.

### E2. "Finite density ratios" overclaim in the smooth counterexample report (`COUNTEREXAMPLE` to the wording)
The smooth isotropic report says an extension must not rely on "covariance bounds, density positivity, or finite density ratios". The bounded-density theorem (`PROVED`, `lambda_n >= a/b` for `0<a<=dmu/dnu<=b` relative to a product measure) shows that a finite ratio with a fixed positive lower bound does imply a positive resampling-Poincare constant. Corrected statement: *full-support smooth density and covariance condition number `1` alone do not give a barrier; a finite ratio `a/b` does give `lambda_n >= a/b`, but it is not uniform when `a/b -> 0`, and the smooth mixture family lies outside every bounded-ratio class relative to a Gaussian/product reference (its ratio is unbounded at infinity and degenerates as `eps -> 0`).*

### E3. Non-sharp tilt constant (`AUDIT`, constant supersession)
The bounded-log-density tilt report proves `lambda_n(mu) >= c_nu alpha^3/beta^4` (`e^{-7B}` for `alpha=e^{-B}, beta=e^B`). The proof is valid. The bounded-density report's `lambda_n(mu) >= (a/b) c_nu` (`e^{-2B}`) is strictly stronger for every `B>0`; consumer statements must use `a/b` (equality `e^{-7B} < e^{-2B}`). No claim in the tilt report is false; its constant is simply not the sharp-in-class one.

### E4. Unbounded witness in smooth/separated-parity counterexamples (`PROVED` repair)
Several smooth counterexample reports display `f(x)=x_a` and compute `E_n(f)/Var(f) <= (3eps^2+eps^4)/(1+eps^2)` or its `m`-site analogue. The official `lambda_n` infimum is over bounded real functions, whereas `x_a` is unbounded. Repair: replace `f` by `f_2=clip(f,-2,2)`. Since `clip` is 1-Lipschitz, for any conditioning sigma-field and any measurable `g`, `E[(f_2-g_2)^2] <= E[(f-g)^2]`; with `g=clip(X_b X_c,-2,2)` (or `clip(prod_{j>=2}X_{p_j},-2,2)` for the `m`-site separated parity code) this gives the same conditional-variance upper bound `3eps^2+eps^4` (or `R_m(eps)`). Lower bound on the variance: `X=Y+Z`, `Y in {+1,-1}`, `Z~N(0,eps^2)`, `eps<=1/4`. By symmetry `E f_2(X)=0`; on `|Z|<=1`, `|X|<=2` so `f_2(X)=X`; using `(1+|Z|)^2 <= 2+2Z^2` on `|Z|>1` and `P(|Z|>1) <= 2e^{-8}`,
`Var(f_2(X)) = E[X^2] - E[(X^2-4)1_{|X|>2}] >= 1+eps^2 - 2P(|Z|>1) - 2eps^2 >= 1 - eps^2 - 4e^{-8} >= 0.936158 > 0.89`.
Hence `lambda_1^{bounded}(mu_eps) <= (3eps^2+eps^4)/0.936158 -> 0`. The counterexample theorems survive within the bounded-test class; only the displayed witness was outside it.

### E5. Random-environment mixture covariance and density range (`PROVED` clarification)
For the odd-`N` Rademacher mixture (`N=2m+1`, `p=(1+b)/2`, `q=(1-b)/2`): each **component** law has mean `+/- b 1` and covariance `(1-b^2)I_N` (condition number `1`), but the **mixture** covariance is `(1-b^2)I_N + b^2 11^T`, with eigenvalues `1-b^2` (multiplicity `N-1`) and `1-b^2+N b^2`. The exact density relative to the unbiased product measure satisfies
`w(x)=2^{-(N-1)}(p^{n_+}q^{n_-}+q^{n_+}p^{n_-})`, `w_max/w_min = (p^N+q^N)/(pq)^m`,
so `B_N=log(w_max/w_min)=log((p^N+q^N)/(pq)^m) = Theta(N)` (at `b=1/2`, `N=5`: `w_max/w_min=61/9`, `a/b=9/61`). Exact singleton ratios: `E_1(f_N)/Var(f_N)=N*C(2m,m)(pq)^m`; at `N=5,7,9` these are `135/128, 945/1024, 25515/32768`, all `>= a/b=e^{-B_N}`, consistent with the bounded-density barrier.

### E6. Independent replication of sibling red-team repairs (`AUDIT`, confirmed)
The smooth counterexample's bounded-witness erratum, the exact parity-tilt constant `lambda_1(mu_eps)=1-eps` versus `a/b=(1-eps)/(1+eps)` on `{+/-1}^2` (ratio `1+eps>1`), the Gaussian and bounded-density barriers, and the `(CD-)` little-o budget are reproduced by `checks.py` with 0 FAIL.

---

## 2. Consumer card for `E` (Smith's fixed-box defect)

**Statement (`QUOTE`, status `OPEN` for Wilson).** Fix `G=SU(2)` (or any compact simple group), block factor `L>=13`, localization constant `M_B`, terminal coupling `h>=h_F`, spacing `a_N=L^{-N}`, exact-shooting `beta_N(h)` independent of box sides, admissible `S in 2M_B N`, and `Z_N(S)` the Wilson torus partition function at side `S`. Define
`D_N(h;S) := 16 log Z_N(S) - log Z_N(2S)`.
`E` asserts: there exist admissible `l_0` and `K>=1` such that `D_N(h;l_0) <= 2/137` for all `N>=K`. Equivalent forms: the continuum limit `D_infty(h;l_0)<2/137`, or the one-cutoff form `D_K(h;l_0)<=3/274` and `C_B(l_0,h)e^{-dK}<=1/274`.

**Certified constants (`PROVED` from `E`; `checks.py` S3-S4).**
- Trace split: `D_N(h;l_0) = sum_{i=0}^3 w_i b_i`, `w=(8,4,2,1)`, `b_i=2log(1+theta_i(l_0))-log(1+theta_i(2l_0))`, where `theta_i(t)=Tr(T_i^t P_0)-1` on the four transverse tori (`i` sides `2l_0`, `3-i` sides `l_0`).
- Purity-flux lemma: `b_i >= f(q_i)` with `f(q)=2log(1+q)-log(1+q^2)`, `q_i=Q-1`; for weight `w_i`, `f(q_i)<=2/(137 w_i)`. Hence `q_0 <= q_* := f^{-1}(1/548) = 0.000913242517...`; `log(1/q_*)=6.998509086...`.
- Table (fixed-box `T_0` and transverse tori):

| `i` | torus sides | `w_i` | `q_i` | twist `(1-q_i)/(1+q_i)` | `l_0 Delta_0 >= log(1/q_i)` | `l_0 Delta_flux >= log(7/(q_i(1+q_i)))` |
|---:|---|---:|---:|---:|---:|---:|
| 0 | `(l_0,l_0,l_0)` | 8 | 0.000913243 | 0.99817518 | 6.99851 | 8.94351 |
| 1 | `(2l_0,l_0,l_0)` | 4 | 0.001828158 | 0.99635036 | 6.30445 | 8.24853 |
| 2 | `(2l_0,2l_0,l_0)` | 2 | 0.003663036 | 0.99270066 | 5.60946 | 7.55172 |
| 3 | `(2l_0,2l_0,2l_0)` | 1 | 0.007353207 | 0.98540094 | 4.91262 | 6.85120 |

- Twist identity: `(1-q_*)/(1+q_*)=sqrt(2e^{-1/548}-1)=0.998175181467...`. Area-law bound on `T_0`: `W[C] <= 2(q_*/(1+q_*))^{|A_C|/l_0^2}=2e^{-6.999422|A_C|/l_0^2}`.
- Dyadic doubling (Smith Lemma 10.75): with `C_*=1708/25=68.32`, `q:=C_* delta_0 <= 3416/3425 = 0.997372262...<1`, `delta_{j+1}<=C_* delta_j^2`, `0<delta_j<=C_*^{-1}q^{2^j}`, and on every dyadic spatial torus `T^{(j)}` of side `2^j l_0`, `gap(H_{T^{(j)}}) >= l_0^{-1} log(1/q) >= l_0^{-1} log(3425/3416) = 0.002631196.../l_0`. The ratio of the sharp fixed-box constant to this uniform dyadic constant is `2659.82`.

**What `E` does not imply (`PROVED` separations).**
- Literal v4 thresholds: `D>=b_3=psi_S>=X`, and `D<=2/137` gives only `psi_S<=2/137`, which is `(2/137)/(1/4097)=59.8102` times weaker than `1/4097` (and `~59.8x` from `1/8192`). Thus `E` alone does not imply literal `(M^o)` or `(B^o)`; a stronger threshold `<=1/4097` (resp. `<=1/8192`) would.
- Gap + trivial twists do not imply `E`: one neutral excited mode at energy `7/l_0` on each of the four transverse tori has `theta_i=e^{-7}`, `r=1`, `Q-1=0`, hence `D=15 f(e^{-7})=0.0273315 > 2/137=0.0145985`. The sharp single-mode threshold solves `15 f(x)=2/137`: `x_{15}=0.000486855`, `log(1/x_{15})=7.627544`. Note `7/l_0` exceeds the fixed-box zero-flux gap lower bound `6.9985/l_0` and still fails `E`: the thermal/multiplicity term is indispensable.

**C16 contribution to `E`.** Zero arrow in either direction exists in the audited consumer graph. C16 controls `E_n^mu(f)` on finite tori at UV-wing couplings and aspect ratios `n_k/L_k = n_0 2^{-k/2}`; it does not control transfer-trace purity `D_N(h;l_0)`, twist moments, or finite-box gaps. No C16 constant (`m/M`, `a/b`, `m/M*a/b`, eta) enters `2/137`, FVC, L10, `(O4c)`, `(I1)/(I2)`, or OS inputs. `E` remains `OPEN` for actual Wilson.

---

## 3. Consumer card for the mass gap

**Conditional chain (`PROVED-CONDITIONAL` on `E`; actual Wilson `OPEN`).** Under the existence/OS interface `(I)` (a nontrivial continuum-limit object with OS reconstruction along the chosen tuning), Smith's deterministic chain gives
`E => Lemma 10.75 => Proposition 10.76 (thermal condition + uniform gap) => Hypothesis 10.16 => ker H = C Omega and Delta_perp >= m_{l_0}`.
The guaranteed constant from `E` alone, uniformly over the dyadic family `l_N=2^{j_N}l_0` with `N 2^{-j_N}->0`, is
`m_{l_0} = l_0^{-1} log(1/q) = l_0^{-1} log(1/(C_* delta_0)) >= l_0^{-1} log(3425/3416) = 0.002631196.../l_0`.
Here `delta_0 = D_N(h;l_0) <= 2/137`; if `delta_0` is smaller the bound improves as `log(1/(C_*delta_0))`.

**Sharpened fixed-box constants (`PROVED` from `E`, scope `T_0` only).** On the all-`l_0` spatial torus `T_0`, the trace-splitting lemma improves the zero-flux and electric-flux gaps to
`Delta_0 >= l_0^{-1} log(1/q_*) = 6.998509086.../l_0`, `Delta_flux >= l_0^{-1} log(7/(q_*(1+q_*))) = 8.943506409.../l_0`, with finite-volume string tension `sigma_l l_0^2 >= 8.943506...`. The table in Section 2 gives the analogous necessary bounds on `T_1,T_2,T_3`. These sharper bounds are **not** propagated uniformly to all dyadic tori: at torus side `2^j l_0`, the direct trace bound is `(log C_* + log 16)/(2^j l_0) + log(1/q)/l_0`, whose worst case as `j -> infinity` is Smith's `0.002631196/l_0`. Do not quote `6.9985/l_0` as the uniform dyadic-torus or continuum mass-gap constant.

**Scope warning.** `E`, `(B^o)`, FVC, and every weak-coupling gap input for actual 4D SU(2) Wilson remain `OPEN`. The mass-gap conclusion is conditional on `(I)` plus `E`; no Clay claim is made.

---

## 4. Consumer card for `(H2)`

**Definitions (`QUOTE`).** For a measure `mu` on `Lambda_L` and cube side `n`,
`BP_mu(n,varpi): varpi Var_mu(f) <= E_n(f) := n^{-4} sum_x mu(|f-P_x f|^2)` for all real gauge-invariant `f`.
For a block map `c` with coarse law `mu^c`, `F_f` defined by `E[f|c]=F_f o c`,
`S(n',n;C_A,C_B): mu'(Var(f|c))/C_A + E^c_n(F_f)/C_B <= E'_{n'}(f)` for all `f`.
Full-range `(H2)_diag`: there exist `C_A<infinity`, `Gamma>=1` such that for all `k>=12`, all `0<=beta_k<=k+2`, all even `L_{0,k}` in the Cor. 166 range, and all `1<=j<=k`, the tower satisfies `S(n_j,n_{j-1};C_{A,j},C_{B,j})` with `C_{A,j}<=C_A` and `prod_{i=j}^k C_{B,i}<=Gamma`.

**Endpoint constants (`PROVED-CONDITIONAL` on quoted Cor. 166/102 and full-range `(H2)_diag`).** With `(H1)` `BP(n_0,1/2)` supplied by quoted Cor. 166, Cor. 102 yields for every even `k>=12`
`BP_{mu_k}(n_k,varpi)` with `varpi = min(1/2, 1/C_A)/Gamma > 0`, hence `lambda_{n_k}(mu_k) >= varpi`.
Certified sample constants (from the sibling bridge report, rechecked here): `K_1=1/4<=1/2`, `log Gamma<=7/12`, `Gamma<=e^{7/12}=1.7920018...<=1.792002`, `varpi>=0.5 e^{-7/12}=0.27901757...>=0.279017`.

**Implication ladder (`PROVED` logic; quoted inputs marked).**
1. `(CD-poly-W) => (CD-subexp-subseq-W)`: with `r_k=d_k` and `c_k=k^{-A}d_k^{-B}`, `log(1/c_k)=A log k + B log d_k = o(d_k/n_k)` for all fixed `A,B>=0` because `d_k/n_k=2^{k/4}/sqrt(n_0)` grows exponentially while `log d_k=O(k)`. Certified ratios at `(A,B)=(2,8)`: `16.1, 6.51, 0.397, 2.97e-5, 1.76e-12` for `k=12,20,40,100,200`; at `(10,20)`: `42.4, 16.9, 1.02, 7.53e-5, 4.43e-12`.
2. `(CD-subexp-subseq-W) => (GC*_1)` via quoted Theorem 64 (`PROVED` implication; the sharpened subexponential/subsequence form is required because the fixed-`c_0` form is superseded).
3. `(GC*_1) <=> (BP-fail_1)` (`PROVED`). `(GC*_1)` plus quoted Cor. 166 plus Cor. 102 contradicts full-range `(H2)_diag` (`PROVED-CONDITIONAL` on the unreviewed external Cor. 166/102; the v7 document is quoted as unrefereed).
4. Conversely, full-range `(H2)_diag` implies `BP_{mu_k}(n_k,varpi)` for fixed `varpi>0`, so it forbids `(GC*_1)`, `(BP-fail_1)`, `(CD-subexp-subseq-W)` and `(CD-poly-W)`.

**C16 necessary conditions and exact Wilson density ratio.** The C16 barriers impose only necessary conditions on any comparison route:
- Gaussian comparison (`m_k I <= C_k <= M_k I`): `lambda >= m/M`, so `(GC*_1)` via the comparison requires `m_k/M_k -> 0` (free Maxwell Laplacian: `m/M >= 1/L_k^2 = 2^{-3k}`). Equivalently, the `(SVG-W)` rate exponent in a Gaussian/spectrally coercive class obeys `gamma<=6` (since `(n_k/L_k)^6 = n_0^6 L_k^{-2}`; certified).
- Bounded-density tilt `0<a_k<=dmu_k/dnu_k<=b_k` of a product or bounded-spectrum Gaussian reference: `lambda >= (m/M)(a/b)` (or `a/b` for product), so a witness requires `(m_k/M_k)(a_k/b_k)->0`; equivalently the multiplicative condition-number/density budget must diverge.
- **Actual Wilson is automatically outside this class.** For even `L`, relative to product Haar `w(U)=Z^{-1}e^{-beta_W S(U)}`, `S(U)=sum_p(1-1/2 ReTr U_p) in [0,12L^4]`: the flat configuration has `S=0`, while the explicit configuration
  `U_1=i sigma_1`, `U_2=i sigma_2`, `U_3=i sigma_3`, `U_4(x)=(-1)^{x_2} i sigma_2`
  (well-defined for even `L`) has every one of the `6L^4` plaquettes equal to `-I`, hence `S=12L^4`. Therefore the density ratio is exactly
  `a/b = exp(-beta_W S_max) = exp(-12 beta_W L^4)`.
  On the UV wing at `k=12` this exponent is `12*14*2^{72}=168*2^{72}=793357569122100395...` (`~7.93e23`). Thus actual Wilson has super-exponentially degenerate density ratio relative to product Haar and no bounded-density barrier applies; this is a necessary condition, not a proof of any Wilson witness.
  (The same construction certifies the `S_max=12L^4` constant used in the sibling bridge report; exact complex-integer matrix multiplication verifies all 96 plaquettes at `L=2` and all 1536 at `L=4`.)

---

## 5. Certified checks (`checks.py` -> `checks.log`, 52 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, no external files. Sections:
- **S0:** `c_G=11/(3 pi^2)`, slope `0.613732289750`, `delta_k=2+k*slope` to `<1e-45`, Cor. 166 legality (`2n_0+4<=L_{0,k}`, `L_{0,k}<=exp(2^k/(17k))`, `3n_k-2<=d_k<=L_k/4`) for every even `k=12..60` (`n_0=2`), `k=12` data `(L_0,L,n,d)=(64,262144,8192,46340)`.
- **S1:** Theorem-64 covariance-vs-polynomial-target thresholds (`c_k=k^{-2}d_k^{-8}`, `C_0=1`, `c_varpi=16 varpi/(625e^2)=0.003464583251*varpi`): first even `k=(80,90,106,120)` for `varpi=(0.5,0.1,0.01,0.001)`, persistent to `k=400`; exact-`kappa` and simplified-`d/n` displays agree; margins `log(1/c_{100})=705.1301, log(1+d_{100})=86.99, ratio=3.3385e-5`; `log(1/c_{200})=1399.6636, ratio=1.976e-12`.
- **S2:** `(CD-poly-W)=>(CD-subexp-subseq-W)` budget samples (above).
- **S3:** `C_*=1708/25`, `q_max=3416/3425`, `log(3425/3416)=0.002631195787865...`, `q_*` by 190-step Decimal bisection, `f(q_*)=1/548` to `<1e-48`, twist identity to `<1e-45`, gaps `6.998509/8.943506`, area coefficient `6.999422`, `2659.82`, and the full `q_i` table.
- **S4:** single-mode threshold `x_{15}=0.000486855`, `log(1/x_{15})=7.627544`, `D=15 f(e^{-7})=0.0273315>2/137`, threshold mismatch `59.8102`.
- **S5:** `exp(7/12)=1.7920018256<=1.792002`, `0.5exp(-7/12)=0.2790175728>=0.279017`, `K_1=1/4<=1/2`.
- **S6:** exact SU(2) complex-integer check of the all-minus-plaquette configuration at `L=2` (96 plaquettes) and `L=4` (1536); density exponents `168*2^{72}` and `k=14`.
- **S7:** exact 2-bit parity-tilt `lambda_1=1-eps` and PSD certificates at `eps=1/10,1/2,3/4,9/10`; parity `N=3` covariance `I` and `E_1(x_1)=0`; degenerate Gaussian boundary; Rademacher mixture ratios `135/128, 945/1024, 25515/32768`, `w_max/w_min=61/9` at `N=5`; smooth-mixture ratios `13/20, 301/10100, 30001/100010000`; bounded clip variance lower bound `0.936158`; `(n/L)^6=64/L^2`; free Maxwell `m/M>=1/L^2`.

---

## 6. Reproducibility, credits and labels

`python3 checks.py > checks.log` (expected exit 0, `SUMMARY: 52 PASS / 0 FAIL`). Inputs are quoted from: the Gaussian all-chaos barrier report; the bounded-density barrier report; the smooth isotropic counterexample and its red-team repairs; the bounded-log-density tilt report; the sibling bridge report; the Smith `E`/transfer-trace audits; the `(H2)`/Cor. 102 audits; the independent audits of the `(CD-)` targets and of the `(SVG-W)` exponent ceiling. External Cor. 166/Cor. 102 (v7, CC-BY-4.0, unrefereed/AI-generated) are used only as quoted conditional inputs, never as proved. No unlicensed material is copied.

**Final labels.** Scope audit and errata E1-E6, bounded-witness repair, Wilson density-ratio construction and exact constant `a/b=e^{-12 beta_W L^4}` (even `L`), exact arithmetic certificates, `E` constants/separations, `(H2)` scalar arithmetic: `PROVED`. Conditional no-go for full-range `(H2)_diag` and conditional mass-gap chain: `PROVED-CONDITIONAL` on quoted Cor. 166/102 and/or `E` and the existence/OS interface `(I)`. Finite/model barriers and counterexamples: `PROVED` for their model classes only. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, mass gap, and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
