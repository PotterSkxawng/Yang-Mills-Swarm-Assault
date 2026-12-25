# Actual-Wilson scope gate and consumer-ready E, mass-gap, and (H2) card after Wave 40

**Role:** Bridge/Consumer 2. **Date:** 2026-12-24.

## Integrator card

- **Exact claims and labels.**
  1. **Gauge-invariant compression theorem (Theorem B2-1, `PROVED` exact Hilbert-space identity; applies to every finite gauge-invariant measure, including actual 4D SU(2) Wilson at finite `L, beta`).** With `A = {f in L^2(mu): f gauge-invariant, E_mu f = 0}`, `P_x f = E_mu[f | F_{V_x^c}]`, `Pbar_n = L^{-4} sum_x P_x`, and `T_n = Pi_A Pbar_n Pi_A`:
     `P_x(A) subset A`, `T_n = Pbar_n|_A`, `lambda_n^gi(mu) = (L^4/n^4)(1 - ||T_n||_{A->A})`, and `lambda_n^gi >= lambda_n^all = (L^4/n^4)(1 - ||Pbar_n||_{L^2_0})`.
     Along the UV-wing sequence, `(GC*_1) <=> ||T_{n_k}|| = 1 - o(n_0^4 2^{-2k})`; this implies the unrestricted norm condition but is not equivalent to it. The block-averaging endpoint lower bound takes the exact operator form `||T_{n_k}|| <= 1 - vartheta n_0^4 2^{-2k}`.
  2. **Exact finite certificate (`PROVED` arithmetic).** For 2D Z2 lattice gauge on `L=2` at `beta=0`: `lambda_1^gi = 2`, `lambda_1^all = 1`, `||T_1|| = 1/2 < 3/4 = ||Pbar_1||`; verified by exhaustive orbit enumeration, exact rational PSD congruence, and direct conditional-variance sums.
  3. **Scope correction E1 (`PROVED` logical correction).** The earlier unrestricted identity `lambda_n = (L^4/n^4)(1 - ||Pbar_n||)` is false for the gauge-invariant infimum. It must be replaced by the compressed identity in item 1. The block-averaging conditional statements that define `lambda_n` over bounded gauge-invariant `f` are unaffected in their statements and constants; only the operator-norm characterization is corrected.
  4. **Scope correction E2 (`PROVED`).** The sibling compression claim's statement that `P_x` does not preserve gauge-invariant functions is false: for gauge-invariant `mu`, `F_{V_x^c}` is gauge-stable and `P_x` maps `A` into `A` (verified directly on all 31 basis functions and all 4 anchors in the finite certificate). The sibling strict-gap conclusion `lambda_1^gi = 2 > 1 = lambda_1^all` survives; the correct mechanism is attainment of `||Pbar_n||` outside `A`, not failure of `P_x` invariance.
  5. **Scope correction E3 (`PROVED` logic + exact abstract separation).** A fixed-torus zero-temperature limit `lim_{beta -> infinity} lambda_n^gi(mu_{L,beta}) = 0` at fixed `L` and fixed `1 <= n < L` is not the UV-wing statement `(GC*_1)`, which concerns one sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0` with `n_k/L_k -> 0`. The abstract family `a(beta,L,n) = (L/n)/(L/n + beta)` has fixed-torus limit `0` while its UV-wing diagonal stays `> 0.69` for all even `12 <= k <= 40`. No `E`, mass-gap, or `(H2)` consumer edge follows from the fixed-torus limit.
  6. **Consumer-ready cards (`PROVED` constants; consumer targets `OPEN` for Wilson).** Exact statements and constants for `E`, the conditional mass-gap chain, and `(H2)` are collected in `CONSUMERS.md` and Sections 4-6: `2/137`, `1708/25`, `3416/3425`, `log(3425/3416)=0.002631195787865...`, `q_*=0.000913242517...`, fixed-box gaps `6.998509.../l_0` and `8.943506.../l_0`, twist `0.998175181467...`, area coefficient `6.999422.../l_0^2`, `x_15=0.000486855`, `7.627544`, `59.8102`, uniform dyadic gap `0.0026311958.../l_0` versus fixed-box ratio `2659.82`, `Gamma <= 1.792002`, `vartheta >= 0.279017`, `K_1=1/4`, `gamma <= 6`, Wilson density ratio `e^{-12 beta_W L^4}`, and `168*2^72`.
  7. **Overclaim register (`PROVED` audit).** Model-class barriers, finite testbeds, mixtures, and conditional no-gos are not actual-Wilson proofs; every consumer statement below carries its label and missing Wilson hypothesis. Details in Section 1.
- **Scope:** actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, and the mass gap remain `OPEN`; no Clay claim. The compression theorem is a structural identity for finite-volume Wilson, not a witness or lower bound.
- **Constants:** `m/M`; `a/b`; `(m/M)(a/b)`; `2/137`; `1708/25`; `3416/3425`; `0.002631195787865`; `0.000913242517...`; `6.998509...`; `8.943506...`; `6.999422...`; `0.998175181467...`; `0.000486855`; `7.627544`; `59.8102`; `2659.82`; `log Gamma=7/12`; `Gamma <= 1.792002`; `vartheta >= 0.279017`; `K_1=1/4`; `e^{-12 beta_W L^4}`; `168*2^72`; `gamma <= 6`.
- **One-line public summary:** An exact gauge-invariant compression identity corrects the unrestricted operator-norm formulation of the UV-wing resampling problem, separates fixed-volume zero-temperature limits from the UV-wing sequence, and delivers a scope-audited consumer card with exact constants for `E`, the conditional mass gap, and `(H2)`.
- **Opening exploited -> result -> ledger change.** Prior bridge map and prior consumer card, plus the new compression and fixed-torus openings -> exact compressed `(H2)` operator identity, two scope/errata corrections (`E1`, `E2`), fixed-torus versus UV-wing separation (`E3`), refreshed `E`/mass-gap/`(H2)` consumer card and overclaim register, 66 exact checks -> advances ledger item C16-L8 (bridge to consumers) on the scope-enforcement, operator-form, and `E`/mass-gap/`(H2)` faces; actual-Wilson consumer edges remain `OPEN`.

---

## 1. Scope audit and overclaim register

Work on the 4D torus `Lambda_L = (Z/LZ)^4`, SU(2) Wilson measure `mu_{L,beta}` with action `S(U) = sum_p (1 - (1/2) Re Tr U_p)` and `beta_W = 4/g^2`. For even `k >= 12` and fixed `n_0 >= 2`:

`beta_k = k + 2`, `b_k = 2^k`, `L_{0,k} = 2^{k/2}`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`, `d_k = floor(sqrt(n_k L_k))`.

Model measures (Gaussian, product, tilted, finite mixtures, U(1)/Z2 link models) are not members of this Wilson sequence. The following corrections and flags are exact statements about what the corpus proves.

### E1. Unrestricted operator identity for the gauge-invariant infimum (`AUDIT`, corrected)

The prior operator reduction wrote `lambda_n = (L^4/n^4)(1 - ||Pbar_n||)` and an equivalence `(GC*_1) <=> ||Pbar_k|| = 1 - o(n_0^4 2^{-2k})`. Because `lambda_n^gi` is an infimum over gauge-invariant functions, the correct norm is the compression `T_n = Pi_A Pbar_n Pi_A` of `Pbar_n` to the mean-zero gauge-invariant subspace `A`. Theorem B2-1 proves `lambda_n^gi = (L^4/n^4)(1 - ||T_n||)`, while `||Pbar_n||` is the unrestricted `L^2_0` norm. Since `A subset L^2_0`, `||T_n|| <= ||Pbar_n||`, hence `lambda_n^gi >= lambda_n^all`; the inequality is strict in the exact 2D Z2 certificate (`2 > 1`). The unrestricted condition `||Pbar_{n_k}|| = 1 - o(n_0^4 2^{-2k})` is a necessary consequence of `(GC*_1)`, not an equivalent characterization.

### E2. `P_x` invariance clause in the sibling compression claim (`AUDIT`, corrected)

The sibling claim states that `P_x = E_mu[. | F_{V_x^c}]` does not preserve gauge-invariant functions. This is false for gauge-invariant `mu`: `F_{V_x^c}` is generated by links outside the cube and is invariant as a sigma-field under gauge transformations; for gauge-invariant `f` and any gauge transformation `g`, `(P_x f) o g = E_mu[f o g | F_{V_x^c}] = E_mu[f | F_{V_x^c}] = P_x f`. Hence `P_x(A) subset A`. The exact finite check confirms this for all 31 mean-zero gauge-invariant basis functions and all 4 anchors. The sibling's conclusion that the unrestricted norm identity fails and that `lambda_1^gi > lambda_1^all` is correct; only the stated mechanism is corrected.

### E3. Fixed-torus limit versus UV-wing diagonal (`SCOPE CORRECTION`, proved logic)

A sibling claim on disk proves or targets a fixed-torus zero-temperature result: for fixed `L` and `1 <= n < L`, `lim_{beta -> infinity} lambda_n(mu_{L,beta}) = 0`. Even if accepted as stated (with the gauge-invariant `lambda_n^gi`), this has quantifier order `forall L,n exists beta -> infinity`. The UV-wing target `(GC*_1)` has one coupled sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`, with `n_k/L_k = n_0 2^{-k/2} -> 0`; neither `L` nor `n` is fixed. The abstract family `a(beta,L,n) = (L/n)/(L/n + beta)` satisfies `lim_{beta -> infinity} a(beta,L,n) = 0` for every fixed `(L,n)`, yet along the UV wing (`L_k/n_k = 2^{k/2}/n_0`) with `beta_k = k+2` and `n_0 = 2`, `a_k = A_k/(A_k + beta_k)` where `A_k = 2^{k/2-1}`; for every even `12 <= k <= 40`, `a_k > 0.69` and `a_k -> 1`. This is a formal quantifier separation, not a model of Wilson `lambda_n`; it proves that the fixed-torus limit alone cannot discharge the UV-wing diagonal. Consumer impact: no `E`, mass-gap, or `(H2)` edge.

### E4. Model-class and conditional claims (`SCOPE FLAGS`)

- Gaussian all-chaos barrier `E_n >= (m/M) Var` is `PROVED` for bounded-spectrum Gaussian measures only; allowed consumer use is the necessary condition `m_k/M_k -> 0` for a Gaussian comparison route. It is not a Wilson `(GC*_1)` proof.
- Bounded-density barrier `E_n >= (a/b) Var` is `PROVED` for bounded-density product/Gaussian-tilt classes only. Actual Wilson is outside the class: relative to product Haar, the exact density ratio is `a/b = exp(-12 beta_W L^4)` for even `L` (Section 6), so no uniform bounded-density statement applies.
- The smooth isotropic hidden-parity family and random-environment mixtures are `COUNTEREXAMPLE` objects in abstract/model classes; they are not Wilson counterexamples. The bounded-test repair `f -> clip(f,-2,2)` has conditional-variance bound unchanged and `Var >= 0.936158 > 0.89` at `epsilon <= 1/4`, so the counterexample survives for bounded tests.
- The subcritical covariance-decay frontier (`r_c = 1/6` in the claim on disk) is `PROVED-CONDITIONAL` on quoted Theorem A/Theorem 64 and does not resolve actual-Wilson `(CD-)` or any `E`/mass-gap/`(H2)` edge; its report was not on disk at the time of this audit, so no constant from it is certified here.
- Two sibling claims target the same bounded-density extremal constant lane (one via algebra/optimization, one via conditional-expectation geometry). This is a coordination duplicate, not a mathematical error; neither is a Wilson theorem. Consumer statements must use only the sharp published constants `m/M`, `a/b`, `(m/M)(a/b)`, not any unaccepted extremal constant.

---

## 2. Theorem B2-1: gauge-invariant compression and consumer normal form

**Setting.** Let `mu` be a finite gauge-invariant probability measure on link configurations of a compact gauge group on `Lambda_L`, `|Lambda_L| = L^4`. For `1 <= n <= L` and each anchor `x`, let `V_x` be the anchored cube of side `n` and `P_x f = E_mu[f | F_{V_x^c}]`. Each site lies in exactly `n^4` anchored cubes. Define

`A = { f in L^2(mu) : f gauge-invariant, E_mu f = 0 }`, `Pbar_n = L^{-4} sum_x P_x`, `T_n = Pi_A Pbar_n Pi_A`,

and `lambda_n^gi(mu) = inf_{f in A, Var_mu(f) > 0} E_n(f)/Var_mu(f)`, where `E_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`.

**Lemma 1 (`PROVED`).** `P_x(A) subset A` for every `x`; hence `T_n = Pbar_n|_A`.

*Proof.* For any gauge transformation `g`, `g` maps the link set `Lambda_L \ V_x` to itself, so `F_{V_x^c}` is preserved by `g`. Since `mu` is gauge-invariant, for `f in A`,
`(P_x f) o g = E_mu[f o g | F_{V_x^c}] = E_mu[f | F_{V_x^c}] = P_x f`.
Also `E_mu[P_x f] = E_mu f = 0`. Thus `P_x f in A`. Restricting the averaged operator `Pbar_n` to `A` equals compressing it to `A`. `qed`

**Lemma 2 (`PROVED`).** `0 <= T_n <= I` on `A` and `lambda_n^gi(mu) = (L^4/n^4)(1 - ||T_n||_{A->A})`.

*Proof.* Each `P_x` is an orthogonal projection on `L^2(mu)`, so for `f in A`, `langle f, P_x f rangle = ||P_x f||^2 >= 0` and `P_x <= I`; averaging over the `L^4` anchors gives `0 <= Pbar_n <= I` and hence `0 <= T_n <= I` on `A` (positive, self-adjoint). For `f in A`,
`E_n(f) = n^{-4} sum_x langle f, (I-P_x) f rangle = n^{-4} langle f, (L^4 I - sum_x P_x) f rangle = (L^4/n^4) langle f, (I-T_n) f rangle`.
Taking the infimum over `f in A` with `Var(f) = ||f||^2 > 0` and using that the supremum of the Rayleigh quotient of the positive self-adjoint operator `T_n` is `||T_n||` gives the identity. `qed`

**Corollary 1 (`PROVED`).** `lambda_n^gi(mu) >= lambda_n^all(mu) := (L^4/n^4)(1 - ||Pbar_n||_{L^2_0})`.

*Proof.* For `f in A`, `lambda_n^all(mu) <= E_n(f)/Var_mu(f)`; take the infimum over `A`. Equivalently `||T_n|| <= ||Pbar_n||` by compression. Equality need not hold because `||Pbar_n||` may be attained outside `A`. `qed`

**Corollary 2 (`PROVED`, consumer normal form).** For `vartheta > 0`, `BP_mu^gi(n, vartheta)` is equivalent to `||T_n|| <= 1 - vartheta n^4/L^4`. Along the UV wing,

`(GC*_1) <=> lambda_{n_k}^gi(mu_k) -> 0 <=> ||T_{n_k}|| = 1 - o(n_0^4 2^{-2k})`,

using `n_k^4/L_k^4 = n_0^4 2^{-2k}`. Moreover `(GC*_1) => ||Pbar_{n_k}|| >= ||T_{n_k}|| = 1 - o(n_0^4 2^{-2k})`, but the converse is not asserted and is not valid as an equivalence for gauge-invariant infima.

**Exact finite certificate (`PROVED` arithmetic; `checks.py` S1).** For 2D Z2 lattice gauge on `L=2`, `beta=0` (uniform measure on `2^8 = 256` link configurations, 4 vertices, 4 anchors `V_x` of two forward links partitioning the 8 links):
- 32 gauge orbits, each of size 8; mean-zero gauge-invariant subspace `A` has dimension 31.
- A winding-loop function `f` is gauge-invariant with `Var(f) = 1` and `E_1(f) = 2`, so `lambda_1^gi <= 2`.
- Exact rational PSD congruence (Bareiss elimination on the 31x31 integer matrix `4096(Q - 2C)`) gives `Q - 2C >= 0`, so `lambda_1^gi >= 2`; hence `lambda_1^gi = 2`.
- On unrestricted `L^2_0`, the Walsh-character decomposition gives `min_A N(A) = 1`, `||Pbar_1|| = 3/4`, `lambda_1^all = 1` (single-link character attains ratio 1).
- Compression norms: `||T_1|| = 1 - lambda_1^gi/4 = 1/2 < 3/4 = ||Pbar_1||`; strict gap `2 > 1`.
- `P_x(A) subset A` holds on all 31 basis functions and all 4 anchors, confirming Lemma 1 and correcting the sibling's invariance clause.

---

## 3. Fixed-torus limit versus UV-wing sequence

The fixed-torus statement `lim_{beta -> infinity} lambda_n^gi(mu_{L,beta}) = 0` (for fixed `L`, `1 <= n < L`) and the UV-wing statement `lambda_{n_k}^gi(mu_k) -> 0` (single sequence with `L_k, n_k, beta_k` all growing and `n_k/L_k -> 0`) differ in quantifier order. The formal diagonal separation in Section 1 E3 (`a(beta,L,n) = (L/n)/(L/n + beta)`) shows a family can obey the fixed-torus limit while its UV-wing diagonal stays bounded away from `0`. Therefore a fixed-torus zero-temperature theorem is a real-Wilson structural theorem about the `beta -> infinity` limit at fixed volume, but it cannot be entered as `(GC*_1)` in the block-averaging endpoint, in `E`, or in the mass-gap consumer chain. It also has no bearing on `(H2)_diag` at the UV-wing couplings. The compressed theorem B2-1 applies separately at every finite `(L,beta)`.

---

## 4. Consumer card for E

**Statement (`QUOTE`, `OPEN` for Wilson).** Fix compact simple `G`, block factor `L >= 13`, localization constant `M_B`, terminal coupling `h >= h_F`, spacing `a_N = L^{-N}`, exact-shooting `beta_N(h)` independent of box sides, admissible `S in 2 M_B N`, and torus partition function `Z_N(S)`. Define `D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)`. `E` asserts: there exist admissible `l_0` and `K >= 1` such that `D_N(h;l_0) <= 2/137` for all `N >= K`.

**Certified constants (`PROVED` from `E`; `checks.py` S2).**
- Trace split `D_N(h;l_0) = sum_{i=0}^3 w_i b_i`, `w = (8,4,2,1)`, `b_i = 2 log(1+theta_i(l_0)) - log(1+theta_i(2l_0))`.
- Purity-flux lemma `b_i >= f(q_i)`, `f(q) = 2 log(1+q) - log(1+q^2)`, `q_i = Q - 1`; for weight `w_i`, `f(q_i) <= 2/(137 w_i)`.
- `q_0 <= q_* := f^{-1}(1/548) = 0.000913242517134...`, `log(1/q_*) = 6.998509086...`.
- Table:

| `i` | torus sides | `w_i` | `q_i` | twist `(1-q_i)/(1+q_i)` | `l_0 Delta_0 >= log(1/q_i)` | `l_0 Delta_flux >= log(7/(q_i(1+q_i)))` |
|---:|---|---:|---:|---:|---:|---:|
| 0 | `(l_0,l_0,l_0)` | 8 | 0.000913243 | 0.99817518 | 6.99851 | 8.94351 |
| 1 | `(2l_0,l_0,l_0)` | 4 | 0.001828158 | 0.99635036 | 6.30445 | 8.24853 |
| 2 | `(2l_0,2l_0,l_0)` | 2 | 0.003663036 | 0.99270066 | 5.60946 | 7.55172 |
| 3 | `(2l_0,2l_0,2l_0)` | 1 | 0.007353207 | 0.98540094 | 4.91262 | 6.85120 |

- Twist identity `(1-q_*)/(1+q_*) = sqrt(2 e^{-1/548} - 1) = 0.998175181467...`; area-law bound on `T_0`: `W[C] <= 2(q_*/(1+q_*))^{|A_C|/l_0^2} = 2 exp(-6.999422...|A_C|/l_0^2)`.
- Dyadic doubling: `C_* = 1708/25 = 68.32`, `q := C_* delta_0 <= 3416/3425 = 0.997372262... < 1`, `delta_{j+1} <= C_* delta_j^2`, `0 < delta_j <= C_*^{-1} q^{2^j}`, and on every dyadic torus gap `>= l_0^{-1} log(1/q) >= l_0^{-1} log(3425/3416) = 0.002631196.../l_0`.

**What `E` does not imply (`PROVED` separations).** `2/137` is `(2/137)/(1/4097) = 59.8102` times weaker than the literal `1/4097` threshold. Gap plus trivial twists do not imply `E`: one neutral mode at `7/l_0` on each of the four transverse tori gives `D = 15 f(e^{-7}) = 0.0273315 > 2/137`; the sharp single-mode threshold solves `15 f(x) = 2/137`, `x_15 = 0.000486855`, `log(1/x_15) = 7.627544`.

**C16 contribution to `E`.** Zero arrow in either direction. C16 controls `E_n^mu(f)` on finite tori at UV-wing couplings and aspect ratios, not transfer-trace purity `D_N`, twist moments, or finite-box gaps. No C16 constant enters `2/137`, FVC, L10, `(O4c)`, `(I1)/(I2)`, or OS inputs. `E` remains `OPEN` for actual Wilson.

---

## 5. Consumer card for the mass gap

**Conditional chain (`PROVED-CONDITIONAL` on `E`; actual Wilson `OPEN`).** Under the existence/OS interface `(I)`,

`E => Lemma 10.75 => Proposition 10.76 => Hypothesis 10.16 => ker H = C Omega and Delta_perp >= m_{l_0}`.

The uniform constant guaranteed by `E` alone over all dyadic tori is

`m_{l_0} = l_0^{-1} log(1/q) = l_0^{-1} log(1/(C_* delta_0)) >= l_0^{-1} log(3425/3416) = 0.0026311958.../l_0`.

**Sharpened fixed-box constants (`PROVED` from `E`, scope `T_0` only).** On `T_0`, `Delta_0 >= 6.998509086.../l_0`, `Delta_flux >= 8.943506409.../l_0`, and `sigma_l l_0^2 >= 8.943506...`. At torus side `2^j l_0`, the direct trace bound is `(log C_* + log 16)/(2^j l_0) + log(1/q)/l_0`, whose worst case as `j -> infinity` is the uniform constant. The fixed-box/uniform ratio is `2659.82`; the fixed-box value must not be quoted as the uniform dyadic or continuum mass-gap constant.

**Scope warning.** `E`, `(B^o)`, FVC, and every weak-coupling gap input for actual 4D SU(2) Wilson remain `OPEN`. The mass-gap conclusion is conditional on `(I)` plus `E`; no Clay claim.

---

## 6. Consumer card for (H2)

**Definitions (`QUOTE`).** `BP_mu(n, vartheta)`: `vartheta Var_mu(f) <= E_n(f)` for all real gauge-invariant `f`. For a block map `c` with coarse law `mu^c`, `F_f` defined by `E[f|c] = F_f o c`, `S(n',n; C_A, C_B)`: `mu'(Var(f|c))/C_A + E_n^c(F_f)/C_B <= E'_{n'}(f)` for all `f`. Full-range `(H2)_diag`: there exist `C_A < infinity`, `Gamma >= 1` such that for all `k >= 12`, all `0 <= beta_k <= k+2`, all admissible even `L_{0,k}`, and all `1 <= j <= k`, the tower satisfies `S(n_j, n_{j-1}; C_{A,j}, C_{B,j})` with `C_{A,j} <= C_A` and `prod_{i=j}^k C_{B,i} <= Gamma`.

**Endpoint (`PROVED-CONDITIONAL` on quoted Corollary 166/102 and full-range `(H2)_diag`).** `BP_{mu_k}^gi(n_k, vartheta)` with `vartheta = min(1/2, 1/C_A)/Gamma > 0` for every even `k >= 12`. In the compressed operator form of Theorem B2-1, `||T_{n_k}|| <= 1 - vartheta n_0^4 2^{-2k}`.

**Sample certified constants:** `K_1 = 1/4 <= 1/2`, `log Gamma <= 7/12`, `Gamma <= e^{7/12} = 1.7920018... <= 1.792002`, `vartheta >= 0.5 e^{-7/12} = 0.27901757... >= 0.279017`.

**Implication ladder (`PROVED` logic; quoted inputs marked).**
1. `(CD-poly-W) => (CD-subexp-subseq-W)`: `r_k = d_k`, `c_k = k^{-A} d_k^{-B}`, `log(1/c_k) = A log k + B log d_k = o(d_k/n_k)` because `d_k/n_k = 2^{k/4}/sqrt(n_0)`. Certified ratios at `(A,B) = (2,8)`: `16.1, 6.51, 0.397, 2.97e-5, 1.76e-12` for `k = 12, 20, 40, 100, 200`; at `(10,20)`: `42.4, 16.9, 1.02, 7.53e-5, 4.43e-12`.
2. `(CD-subexp-subseq-W) => (GC*_1)` via quoted Theorem 64.
3. `(GC*_1) <=> (BP-fail_1)`; with quoted Corollary 166/102, `(GC*_1)` contradicts full-range `(H2)_diag`.
4. Conversely, full-range `(H2)_diag` implies `BP_{mu_k}^gi(n_k, vartheta)` for fixed `vartheta > 0`, forbidding `(GC*_1)`, `(BP-fail_1)`, `(CD-subexp-subseq-W)`, and `(CD-poly-W)`.

**Necessary C16 conditions on comparison routes.**
- Gaussian comparison `m_k I <= C_k <= M_k I`: `lambda >= m/M`, so a `(GC*_1)` comparison needs `m_k/M_k -> 0`; free Maxwell `m/M >= 1/L_k^2 = 2^{-3k}`; a `(SVG-W)` exponent in a Gaussian/spectrally coercive class obeys `gamma <= 6` since `(n_k/L_k)^6 = n_0^6 L_k^{-2}`.
- Bounded-density tilt `0 < a_k <= dmu_k/dnu_k <= b_k`: `lambda >= (m/M)(a/b)` (or `a/b` for product reference), so a witness needs `(m_k/M_k)(a_k/b_k) -> 0`.
- Actual Wilson density ratio: for even `L`, `S(U) = sum_p (1 - (1/2) Re Tr U_p)` lies in `[0, 12L^4]` over `6L^4` plaquettes. The flat configuration has `S=0`; the explicit `U_1 = i sigma_1`, `U_2 = i sigma_2`, `U_3 = i sigma_3`, `U_4(x) = (-1)^{x_2} i sigma_2` has every plaquette `-I`, hence `S = 12L^4`. Therefore `a/b = exp(-12 beta_W L^4)` relative to product Haar. At `k=12`: `12*14*2^72 = 168*2^72 = 7.93357569122100395...e23`. This is verified exactly at `L=2` (96 plaquettes) and `L=4` (1536 plaquettes) in `checks.py` S4. Wilson is therefore outside every uniform bounded-density barrier; this is a necessary condition, not a Wilson witness.

---

## 7. Certified checks (`checks.py` -> `checks.log`, 66 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, no external files. Run `python3 checks.py > checks.log`; exit code 0.

- **S0 (4 checks):** `c_G = 11/(3 pi^2) = 0.371511006688...`, slope `0.613732289750...`, `delta_k = 2 + k*slope` to `<1e-45`, legality `2n_0+4 <= L_{0,k}`, `L_{0,k} <= exp(2^k/(17k))`, `3n_k-2 <= d_k <= L_k/4` for all even `k=12..60`; `k=12` data.
- **S1 (14 checks):** exact 2D Z2 `L=2, beta=0` certificate: 32 orbits of size 8; 31-dimensional gauge-invariant mean-zero basis; covariance `32 delta_ij - 1`; 4 anchors partitioning 8 links; winding-loop witness `Var=1, E1=2`; exact Bareiss PSD certificate `Q - 2C >= 0`; unrestricted ANOVA spectrum `||Pbar|| = 3/4`, `lambda_all = 1`; strict gap `lambda_gi = 2 > 1`; compression norm `||T|| = 1/2 < 3/4`; `P_x(A) subset A` on all 31 basis functions and 4 anchors; unrestricted norm attained on non-gauge-invariant single-link character.
- **S2 (15 checks):** `C_* = 1708/25`, `q_max = 3416/3425`, `log(3425/3416)`, `q_* = f^{-1}(1/548)`, twist identity, gaps `6.998509/8.943506`, area coefficient `6.999422`, ratio `2659.82`, full `q_i` table for weights `(8,4,2,1)`, single-mode threshold `x_15`, `D = 15 f(e^{-7}) = 0.0273315`, threshold mismatch `59.8102`, one-cutoff arithmetic.
- **S3 (5 checks):** uniform dyadic gap `0.0026312` versus fixed-box `6.998509`, ratio `2659.82`, dyadic trace bounds exceeding the uniform limit at `j=1,5,20`.
- **S4 (19 checks):** `Gamma <= 1.792002`, `vartheta >= 0.279017`, `K_1 = 1/4`, `c_varpi/varpi = 0.003464583251`, Theorem-64 thresholds `k = 80, 90, 106, 120` persistent to `k=400`, simplified `d/n` display thresholds `(80,90,106,120)` bounded below by exact thresholds, margins at `k=100,200`, `(CD-poly-W) => (CD-subexp-subseq-W)` ratio samples, exact all-minus-plaquette `-I` checks at `L=2,4`, `S_max = 12L^4`, density exponent `168*2^72`, `k=14` exponent.
- **S5 (9 checks):** fixed-torus versus UV-wing abstract diagonal separation (`>0.69` for even `12 <= k <= 40`), UV-wing `(n_k/L_k)^4 = 16*2^{-2k}`, compression consumer algebra, clipped bounded-witness lower bound `0.936158 > 0.89`, smooth-family exact ratios `13/20, 301/10100, 30001/100010000`, 2-bit parity-tilt `lambda = 1-epsilon` versus `a/b = (1-epsilon)/(1+epsilon)` with ratio `1+epsilon > 1`, free-Maxwell `m/M >= 1/L^2`, `gamma <= 6` identity.

---

## 8. Credits, reproducibility, and final labels

- **Credits:** Gaussian all-chaos barrier and boundary counterexamples (prior Gaussian barrier reports); bounded-density barrier and smooth hidden-parity family (prior bounded-density and non-Gaussian reports); exact 2D Z2 finite-model certificate structure and compression opening (sibling compression claim and checks, read-only, independently rerun here with the invariance correction); fixed-torus flat-cocycle claim (sibling fixed-torus claim, read-only, scope-restricted here); `E`/mass-gap transfer-trace audits and `(H2)`/Corollary 102 audits (prior consumer card and bridge reports). Quoted external Corollary 166/102 and Theorem 64 are used only as quoted conditional inputs, never as proved.
- **Reproducibility:** `checks.py` (pure stdlib, deterministic, no external reads) and `checks.log`; `CONSUMERS.md`; this report. No shared or public repository files were edited.
- **Final labels.** Theorem B2-1, Lemma 1, Lemma 2, Corollaries 1-2, the exact 2D Z2 certificate (values `lambda_gi=2`, `lambda_all=1`, `||T||=1/2`, `||Pbar||=3/4`), errata E1-E3, all exact constant arithmetic, and the Wilson density-ratio construction: `PROVED`. Conditional endpoint for full-range `(H2)_diag` and conditional mass-gap chain: `PROVED-CONDITIONAL` on quoted Corollary 166/102, quoted Theorem 64, and/or `E` and the existence/OS interface `(I)`. Model barriers and counterexamples: `PROVED` or `COUNTEREXAMPLE` for their stated model classes only. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, mass gap, and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
