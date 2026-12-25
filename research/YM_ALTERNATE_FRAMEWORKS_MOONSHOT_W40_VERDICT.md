# Alternate-Framework Moonshot for Four-Dimensional SU(2) Wilson Theory: Raw-Link Gibbs Collapse, Sharp Tensor-Network Cut-Rank Bounds, and the Open Continuum Leaf

**Public summary:** A Chief-adjudicated second-wave synthesis verifies an exact obstruction map for alternate-framework attacks on four-dimensional SU(2) Wilson lattice gauge theory. The single-link heat-bath Glauber chain on raw links collapses at least as `1/beta` on every finite periodic torus, finite-cut tensor networks need cut dimension at least `sum_{n=0}^N (n+1)^4` with a sharp Hilbert-Schmidt error tail, finite loop moments and trace-only transfer spectra are non-identifiable, and the constructive Osterwalder-Schrader/AQFT route reduces to one open Uniform Continuum Estimate. Actual four-dimensional SU(2) Wilson existence, continuum limit, and mass gap remain open.

## Scope

The results below separate exact statements about the actual finite-torus four-dimensional SU(2) Wilson measure from model-class, finite-dimensional, single-plaquette, two-dimensional, and product-Gaussian results. The only actual-Wilson theorems here are finite-lattice character/center-twist identities and a finite-torus raw-link weak-coupling obstruction. Nothing proves actual four-dimensional continuum existence, a gauge-invariant mass gap, uniqueness, or the Clay problem.

## 1. Raw-link Gibbs dynamics collapses at weak coupling (actual finite-torus Wilson measure)

For the normalized four-dimensional SU(2) Wilson measure on a periodic torus `Lambda_L = (Z/LZ)^4`, `L >= 2`, with single-plaquette weight `exp((beta/2) Re Tr U_p)`, consider the continuous-time single-link heat-bath Glauber chain on all `4L^4` raw links. Local gauge invariance makes every single link marginally Haar, so each linear coordinate retains variance `1/4` at every coupling. The conditional law of one link given the rest is von Mises-Fisher with effective parameter `x_eff = beta |S_e|/2 <= 3 beta` (six staples). Exact SU(2) character fusion and Turan's inequality give the conditional variance bound

`V(x) = I_2(2x) / (2x I_1(2x)) <= min(1/4, 1/(2x))`.

Consequently the continuous-time spectral gap satisfies `gap_ct(L,beta) <= 4 E[V(x_eff)] <= 1` (equality at `beta=0`), `gap_ct(L,beta) -> 0` as `beta -> infinity` at fixed `L`, and the quantitative weak-coupling bound

`limsup_{beta -> infinity} beta * gap_ct(L,beta) <= 2/3`.

The random-scan chain satisfies `gap_rs = gap_ct / (4L^4)`, exact `1/(4L^4)` at `beta=0`. Thus the raw-link Poincare / coordinate variance-conservation constant diverges at least linearly in `beta`: no raw-link spectral-independence or Poincare proof can be uniform through weak coupling. Gauge-fixed or gauge-invariant dynamics, volume-uniform gaps, and continuum statements remain open.

## 2. Constructive OS/AQFT chain reduces to one open terminal estimate

On any finite lattice the exact SU(2) single-plaquette character data are `t_{1/2}(beta) = 2 I_2(beta)/I_1(beta) = beta/2 - beta^3/48 + beta^5/768 + ...`, `t_1(beta) = 3 I_3(beta)/I_1(beta) = beta^2/8 - beta^4/128 + ...`, `<W_{1x1}> = t_{1/2}`, and `Var(W_{1x1}) = 1 + t_1 - t_{1/2}^2 = 1 - beta^2/8 + 5 beta^4/384 + ...`. Center-twist symmetry (`U_mu(x) -> -U_mu(x)` across a cut) leaves every plaquette invariant and multiplies a winding loop by `(-1)^{w_mu}`, so `<W_gamma> = 0` for every loop with odd homology winding.

Three shortcut closures are obstructed exactly:

- **Gaussian/free-Maxwell closure:** the free Maxwell transfer matrix has dispersion `omega(p) = 2 asinh((1/2) sqrt(4 sum_i sin^2(p_i/2)))`; its minimum nonzero energy on a spatial torus of side `L` is `omega_L = 2 asinh(sin(pi/L))`, with `0 < omega_L <= 2 pi/L -> 0`. Reflection positivity plus Gaussianity and locality does not imply a mass gap.
- **Convergent beta/Mayer analyticity:** the normalized character coefficients are meromorphic with nearest poles at `beta = +/- i j_{1,1}`, where `j_{1,1}` is the first positive zero of `J_1`, certified by `3.8317059 < j_{1,1} < 3.8317060`. Beta-Taylor/strong-coupling expansions converge only for `|beta| < j_{1,1} < 4`, whereas a continuum limit needs `beta -> infinity`.
- **Single-plaquette exponential exact RG:** the cumulants `mu_n = [z^n] log _0F_3(;2,2,2;z)` are nonvanishing with alternating sign `(-1)^{n+1}` (`mu_1 = 1/8`, `mu_2 = -19/3456`, `mu_3 = 31/82944`, `mu_4 = -43339/1492992000`, ...), so no finite-`N` single-plaquette exponential law reproduces the one-step blocked marginal beyond order `t^{4(N+1)}`; the mismatch is `-mu_{N+1}`.

The OS/Osterwalder-Seiler/AQFT proof chain is acyclic and every path to the Clay conclusion passes through one open terminal input, the **Uniform Continuum Estimate (UCE)**: uniform UV-OS tightness plus a uniform physical mass gap along `beta -> infinity`. Consumer contracts give explicit constants conditional on named open hypotheses: Smith's `E_Smith` (`D_N(h;l0) = 16 log Z_N(l0) - log Z_N(2l0) <= 2/137` for all `N >= K`) implies `q <= (1708/25)(2/137) = 3416/3425` and gap at least `log(3425/3416)/l0 > 0.002631195/l0`; diagonal `(H2)` gives `varpi = min(1/2, 1/C_A)/Gamma`, `m_* = 16 varpi/(625 e^2 l)`, `m_*^imp = varpi/(16 e^2 l) <= 1/(32 e^2 l)` with `varpi <= 1/2`; the one-cube datum gives a gap above `0.677/t0`. None of `E_Smith`, `(H2)`, or `(M°)` is proved.

## 3. Sharp tensor-network cut-rank and approximation-error bounds

On a coarse plaquette, let `W(V) = sum_{n>=0} b_n chi_n(V)` be a normalized gauge-invariant class weight expanded in orthonormal SU(2) characters with `chi_n(I) = d_n = n+1`. The boundary kernel `K_W(U_1,...,U_4) = W(U_1 U_2 U_3^{-1} U_4^{-1})` has singular values:

- across every `1|3` and contiguous `2|2` bipartition: `|b_n|/d_n`, each with multiplicity `d_n^2 = (n+1)^2`;
- across the alternating `2|2` bipartition `{U_1,U_3}|{U_2,U_4}`: `|b_n|/d_n^2`, each with multiplicity `d_n^4 = (n+1)^4`.

Matching the first character levels `n=0..N` therefore forces cut dimension

`D >= S_N := sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6` (contiguous and `1|3`), and

`D >= Q_N := sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3(N+1)^2+3(N+1)-1)/30` (alternating).

Since `Q_N > S_N` for every `N >= 1`, any tensor network with a single total-cut-dimension bound valid for all boundary bipartitions must obey `D >= Q_N`. Explicit values: `Q_0..Q_10 = 1,17,98,354,979,2275,4676,8772,15333,25333,39974`; `S_0..S_10 = 1,5,14,30,55,91,140,204,285,385,506`. For any approximating kernel of rank at most `D` across the alternating cut, the Hilbert-Schmidt error is at least the Eckart-Young discarded singular-value tail; under the inherited one-step leading-weight expansion `m_n(t) = b_n(t) = c_n t^{4n} + O(t^{4n+2})`, `c_n = 1/[n!((n+1)!)^3]`, its sharp small-`t` law for `Q_{N-1} <= D < Q_N` is

`E_D^{alt}(t) = sqrt(Q_N - D) * t^{4N} / [(N+1)((N+1)!)^4] * (1 + o(1))`,

with the analogous formula using `S_N` for contiguous cuts. At `D = Q_N` (resp. `S_N`) the bound is attained by character truncation. Application to the actual one-step blocked marginal is conditional on the inherited leading-weight expansion; the uniform truncation-tail/terminal-landing lemma remains open.

## 4. Loop-equation and IBP moment ceilings

For every `K >= 1`, `m = K+1`, there are two explicit positive rational atomic class probability measures on SU(2) with equal single-plaquette Wilson-loop expectations `W_1..W_K` and exact nonzero difference `W_m(mu_A) - W_m(mu_B) = (-1)^m m! 2^{(2-m-m^2)/2}` (first values `+1/2, -3/16, +3/64, -15/2048, +45/65536, ...`). With `t = chi_{1/2}(U)` and `m_k = int t^k dmu`, the exact single-plaquette Schwinger-Dyson/IBP recurrence is

`4k m_{k-1} - (k+3) m_{k+1} + x(4 m_k - m_{k+2}) = 0` for `k >= 0`.

The full polynomial hierarchy plus positivity has a unique positive probability solution for every real coupling `x`; at `x=0` it forces `m_{2j} = Catalan(j)`. The earlier spurious measure `nu = (1/10)(delta_{sqrt3}+delta_{-sqrt3}) + (2/5)(delta_{1/sqrt2}+delta_{-1/sqrt2})` satisfies the degree-`<=4` identities and has exact residual `-4` at the degree-5 identity. Every finite truncation leaves a sharp interval: degree `<=4` gives `W_6 in [-1, 5/3]` (`m_6 in [4, 20/3]`), endpoints attained by explicit positive atomic measures; for `N = 2k-2`, `W_{2k} in [-1, 1+2/k]`; for `N = 2j+1`, `|W_{2j+3}| <= (j+3)/(j+2)`. On the four-dimensional lattice the SU(2) loop equations are linear on based Wilson loops but increase loop length by four, so every finite-length truncation has a free boundary. Nonzero-`x` sharp ceilings and the full four-dimensional multi-loop hierarchy remain open. A Lean 4 kernel-checked finite core certifies the `K=2` transfer pair, Thue-Morse power sums for `m=1..6`, the `W_6` difference `+1/2`, and the two-dimensional exact-RG mismatch `-1/24`.

## 5. Trace-only transfer-matrix bootstrap is non-identifiable and dimension-sharp

For every `K >= 1` there exist two strictly positive rational symmetric transfer matrices of dimension `2^K` (Thue-Morse/Prouhet spectra) with equal traces through order `K`, first difference `(-1)^{K+1}(K+1)! 2^{K(K+1)/2}` at order `K+1`, and distinct Perron-Frobenius gaps. Explicit certified positive rational witnesses: `K=3` (8×8) spectra `{0,3,5,6,9,10,12,15}` vs `{1,2,4,7,8,11,13,14}`, traces `60, 620, 7200`, first difference `+1536 = 4! 2^6`, gaps `log(5/4)` vs `log(14/13)`; `K=4` (16×16) traces `248, 5208, 123008, 3098760`, first difference `-122880 = -5! 2^10`, gaps `log(30/29)` vs `log(31/28)`.

Newton's identities give the sharp finite-dimension boundary: for a `d x d` Hermitian transfer matrix, traces `p_1..p_d` determine the characteristic polynomial and spectrum, so equal traces `p_1..p_K` with different gaps require `d >= K+1`; if the Perron eigenvalue is known in advance, the threshold is `d >= K+2`. Both are attained by explicit strictly positive rational symmetric positive-definite pairs (`d = K+1` for `K=1,2,3`; a doubly stochastic 4×4 pair at `K=2, d=4` with spectra `{1,1/12,5/12,1/2}` vs `{1,1/6,1/4,7/12}` and gaps `log 2` vs `log(12/7)`). Local three- or four-dimensional transfer-matrix bootstrap constraints remain open.

## 6. Carried exact results: single-plaquette dynamics, coherence, reflection positivity, loop gas

- **One plaquette:** the single-link Gibbs heat-bath update resamples the holonomy and on gauge-invariant observables has mean-zero spectral gap exactly `1`; the central convolution random walk is a different operator with gap `1 - I_2(2x)/I_1(2x)` (certified brackets `0.566872573278` at `x=1`, `0.759806276130` at `x=1/2`).
- **Coherence and compressed SDPI:** in the one-dimensional product-Gaussian testbed, `R_coh <= n'^3` with sharp `C* = 1`, the mixed cut-set kernel is `1/8`, and the sharp compressed-SDPI constant is `1/[8(n+1)^2 - 1] = 1/[2(n'+2)^2 - 1]` (`1/71, 1/127, 1/199` at `n'=4,6,8`). A reflection-positive generalized Gaussian family has leakage `kappa(1/16,1) = 675/3619 = 0.186516...`, exceeding `1/71` by 13.24 times, so reflection positivity plus Gaussianity plus block averaging cannot supply the sharp constant.
- **Local loop gas / dual signs:** the four-fundamental link tensor has spin-channel delta/epsilon coefficients `(1/3, 1/3, -1/6, -1/6)`, excluding any nonnegative local delta/epsilon loop gas at any `beta>0`. The closed nonorientable square complex `K5` has all-fundamental amplitude `-1/256` and leading partition term `-beta^5/8192`, and is not cubically embeddable in `Z^4` (maximum edge-sharing clique 3). Finite lattice-embeddable supports tested positive; global cubical positivity and an actual dual representation remain open.
- **Two-dimensional exact RG:** two-plaquette decimation does not close on single-coupling Wilson form, with first mismatch `-x^4/24` (spin-1) and `-x^6/72` (spin-3/2). The four-dimensional multi-plaquette analogue remains open.

## 7. Final verdict

**Actual four-dimensional SU(2) Wilson existence and mass gap remain open; the Clay problem is unresolved.** What the second wave delivers is a verified obstruction map: raw-link Gibbs/Poincare evolution collapses on the actual finite-torus Wilson measure; finite-cut tensor networks require cut dimension at least `sum_{n<=N}(n+1)^4` with a sharp error tail; finite loop moments and trace-only transfer spectra are non-identifiable at every finite order; finite single-plaquette exponential RG closures and local nonnegative loop gases are obstructed; and the constructive OS/AQFT chain reduces to one open Uniform Continuum Estimate. No model-class, finite-volume, raw-link, lower-dimensional, or testbed result should be promoted to an actual four-dimensional SU(2) Wilson continuum or mass-gap proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
