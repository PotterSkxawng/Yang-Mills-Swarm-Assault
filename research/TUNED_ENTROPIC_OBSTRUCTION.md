# Integrator card

- **Public title:** Entropic relative-spectrum duality and a post-asymptotic-freedom obstruction for the tuned-box multiplicity-gap criterion.
- **One-line public summary:** The tuned-box criterion `q_T - log M_eff >= a_* = 9.010852311502...` is exactly a free-energy/entropy inequality over all excited-state probability profiles; the continuum lifting has a sharp boundary obstruction, and along a principal/post-asymptotic-freedom sequence the entropic route is blocked precisely by two open Wilson inputs (a uniform Poincare/spectral-gap lower bound and an integrable relative-spectrum entropy tail).
- **Claims and labels:**
  1. `PROVED`: exact entropic/Gibbs variational duality `d_B := q_T - log M_eff = -log theta_T = inf_mu [ s_N <E>_mu - H(mu) ]`, unique minimizer at the Gibbs profile `mu*_j = e^{-s_N E_j}/theta_T`.
  2. `PROVED` + explicit abstract `COUNTEREXAMPLE`: the necessary uniform-profile constraints `(1/n) sum_{j<=n} s_N E_j >= a_* + log n` for all `n` do **not** imply the criterion; the minimal saturating "harmonic" spectrum has divergent exponential sum (`M_eff = infinity`, `d_B = -infinity`). Pointwise staircase `s_N E_k >= a_* + log k` is likewise necessary but not sufficient.
  3. `PROVED` + explicit abstract `COUNTEREXAMPLE`: boundary non-liftability. Under spectral convergence to a continuum spectrum with `d_B(s) = a_*` exactly, the finite-`N` sign is undecidable from convergence alone: two positive simple analytic spectra with identical continuum limit, one satisfying the criterion at every `N` and one failing at every `N`. The strict-margin hypothesis in the continuum lifting theorem is sharp.
  4. `PROVED-CONDITIONAL` on the quoted box-upscaling inequality (`u_0 = 32/63`, `T_1 = 15 T_0`) and on spectral convergence: any tuned-box witness upgrades to a strict continuum margin `d_B - a_* >= log(delta/(e^x - 1)) = 0.22847337922563...`, `x = u_0^{15/2}/64 = 9.7138354535...e-5 < 1/8192`; exact integer certificate `32^15 * 2^26 < 64^2 * 63^15`.
  5. `PROVED-CONDITIONAL` on spectral convergence `(P)_s` at the chosen box: exact trichotomy and, under `(P)` at all `s>0`, `(B_tun) <=> exists s>0: d_B,cont(s) > a_*` (strict).
  6. **Exact obstruction for the route:** the entropic route closes iff one proves (D1) a uniform Poincare/spectral-gap lower bound `1 - r_1 >= gamma_0/N` at one fixed box, and (D2) an integrable relative-spectrum entropy tail (uniform `log M_eff` control, not merely finitely many uniform-profile averages). Neither is known for actual 4D SU(2) Wilson at crossover; the only rigorous weak-coupling gap estimate (fixed-box Dirichlet-form bound) is an *upper* bound in the wrong direction and its window quantity `16 T_N^4 eps(beta_N/2)` diverges on every principal box. Actual 4D SU(2) Wilson inequality along any principal/post-asymptotic-freedom sequence remains **OPEN**; no actual-Wilson counterexample is claimed.
- **Scope:** finite-`N` identities and counterexample spectra are exact finite algebra / positive-transfer-class (`PROVED`/`COUNTEREXAMPLE` in that restricted class); statements about actual 4D SU(2) Wilson along a principal sequence are `OPEN` or explicitly conditional.
- **Constants:** `c = 1/8192`; `delta = e^c - 1 = 1.2207776338377107650...e-4`; `a_* = log(1/delta) = 9.010852311502157306090...`; `a_* + log 2 = 9.703999492062...`; `a_* + log 8192 = 18.021765658781...`; margin `0.22847337922563...`.
- **Files:** `checks.py`, `checks.log` (33 PASS / 0 FAIL, pure Python 3 standard library, deterministic, no file reads); public-safe standalone copy `TUNED_ENTROPIC_OBSTRUCTION_CHECKS.py` and its log.
- **Opening exploited:** exact tuned-box multiplicity identity (`X <= 1/8192 <=> q_T - log M_eff >= a_*`), the sector-resolved convex certificate / sharp compression-tail ceiling, the single-plaquette `L^2` tail, and the fixed/slow-box Dirichlet-form obstruction from the prior wave.
- **Ledger item moved:** tuned-box multiplicity-gap criterion `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence: status changed from a bare target to **OPEN with an exact obstruction classification** (entropic dual, sharp boundary non-liftability, sharp insufficiency of uniform-profile/staircase tests, exact required inputs D1+D2, quantitative vacuity of the available fixed-box gap estimate on principal boxes).

---

# Entropic relative-spectrum duality and post-AF obstruction

## 1. Setup and exact dictionary

Fix a cutoff `N >= 1`, a physical aspect parameter `s > 0`, lattice time `T_N = floor(N s)` (or `T_N = N s` in the floor-free idealization; floors shift `s` by `O(1/N)`), spatial side `2 T_N`, and `s_N := T_N/N`. Let `R_{N,s}` be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant wavefunctions on the spatial torus, with spectrum

```
1 = r_0(N,s) >= r_1(N,s) >= r_2(N,s) >= ... >= 0,
E_j^{(N,s)} := -N log r_j(N,s),   j >= 1,
theta_T := sum_{j>=1} r_j(N,s)^{T_N} = sum_{j>=1} e^{-s_N E_j^{(N,s)}}.
```

The exact finite-`N` zero-flux trace identity is `X_N(s) = log Tr R_{N,s}^{T_N} = log(1 + theta_T)`. With

```
q_T := -T_N log r_1 = s_N E_1,      M_eff := sum_{j>=1} e^{-s_N (E_j - E_1)} = theta_T / r_1^{T_N},
```

one has `theta_T = e^{-q_T} M_eff` and the exact equivalence

```
X_N(s) <= c := 1/8192   <=>   theta_T <= delta := e^c - 1
   <=>   d_B := q_T - log M_eff = -log theta_T >= a_* := log(1/delta).
```

Here `c = 1/8192`, `delta = 1.2207776338377107650...e-4`, and `a_* = 9.010852311502157306090797...`. The pinned-box statement is equivalent to `(B_tun)` up to fixed box upscaling and floors.

## 2. New exact theorem: entropic relative-spectrum duality

Sort the excited energies `0 < E_1 <= E_2 <= ...` and write `b_j := e^{-s_N E_j} > 0`, `theta := sum_j b_j < infinity`. For a probability vector `mu` on the excited states (i.e. `mu_j >= 0`, `sum_j mu_j = 1`, finite support or finite Shannon entropy `H(mu) = -sum_j mu_j log mu_j`), define the profile free energy

```
V(mu) := sum_j mu_j s_N E_j - H(mu) = sum_j mu_j log(mu_j / b_j).
```

**Theorem 2.1 (entropic duality; `PROVED`).** For every finite-`N` box,

```
d_B = q_T - log M_eff = -log theta = inf_mu V(mu).
```

The infimum is uniquely attained at the Gibbs profile `mu*_j = b_j / theta = e^{-s_N E_j}/theta`, and for every `mu`,

```
V(mu) - d_B = D(mu || mu*) >= 0,
```

with `D` the Kullback-Leibler divergence. Consequently the tuned-box criterion at the box is exactly the uniform entropic-gap inequality

```
B°  <=>  for every probability law mu on excited states:   s_N <E>_mu - H(mu) >= a_*.
```

*Proof.* `sum_j mu_j log(mu_j/b_j) = sum_j mu_j log(mu_j/mu*_j) - log theta`, because `b_j = theta mu*_j`; the first term is `D(mu||mu*) >= 0` with equality iff `mu = mu*`, and `-log theta = d_B`. In particular `mu*` is admissible since `sum_j b_j = theta`. QED.

**Corollaries (`PROVED`).**
1. *(Uniform subset law)* For every finite nonempty subset `A` of excited states, `sum_{j in A} s_N E_j >= |A| (a_* + log |A|)`. For the `n` lowest states this is strongest:
   `(1/n) sum_{j=1}^n s_N E_j >= a_* + log n` for all `n >= 1`.   (2.1)
2. *(Single-state and staircase)* Taking `n=1` gives `s_N E_1 >= a_*`; the staircase consequence is `#{j: E_j <= E} <= delta e^{s_N E}` and `s_N E_k >= a_* + log k` for every `k`.
3. *(Sharp entropy budget)* For every profile `mu`, `s_N <E>_mu >= a_* + H(mu)`.
4. *(Gap + integrable density is sufficient)* If `E_j >= m` and `#{j: E_j <= m + E} <= A e^{gamma E}` with `0 <= gamma < s`, then the measure `dN(E)` has exponential sum bounded by `[A/(1 - gamma/s)] e^{-(s-gamma)m}`, giving the sufficient condition `(s - gamma)m - log(A/(1 - gamma/s)) >= a_*` (the known gap+density certificate, recovered here from the dual; the harmonic example below shows that density integrability, not just marginal counting, is essential).

## 3. Sharp separation: uniform-profile and staircase tests are necessary but not sufficient

The following explicit positive sequence shows that even the *full infinite family* of uniform lowest-`n` constraints (2.1) - a natural "test every finite low-lying block uniformly" criterion - cannot certify the bound.

**Theorem 3.1 (harmonic saturation; `PROVED` + abstract `COUNTEREXAMPLE`).** Define the dimensionless energies

```
X_1 := a_*,      X_k := a_* + k log k - (k-1) log(k-1)  (k >= 2),
b_k := e^{-X_k}.
```

Then for every `n >= 1`, `sum_{k=1}^n X_k = n a_* + n log n`, so `(1/n) sum_{k=1}^n X_k - log n = a_*` exactly: every uniform lowest-`n` test passes with equality. Nevertheless

```
theta_K := sum_{k=1}^K b_k = delta * sum_{k=1}^K (k-1)^{k-1}/k^k,
```

with `(k-1)^{k-1}/k^k = (1/k)(1 - 1/k)^{k-1} >= 1/(4k)` for all `k >= 2` (exact rational check `4 (k-1)^{k-1} >= k^{k-1}`). Hence `theta_K >= delta (1 + H_K/4) -> infinity`, `M_eff = theta/delta = infinity` in the limit, and `d_B = -infinity`; already `K=2` gives `theta_2 = (5/4) delta > delta`, so the criterion fails at every cutoff `K >= 2`.

*Proof.* Summation by parts gives `sum_{k=1}^n [k log k - (k-1) log(k-1)] = n log n`; algebra of `b_k` gives the exact terms. QED.

**Remark 3.2 (same edge exponent).** Compare two simple positive spectra with the *same* edge exponent `q_T = a_*`: (a) rank-one (one excited level, `b_1 = delta`) gives `M_eff = 1`, `d_B = a_*` and satisfies B° (boundary); (b) the `K=2` harmonic spectrum has `X_1 = a_*`, `X_2 = a_* + 2 log 2`, `M_eff = 5/4`, `d_B = a_* + log(4/5) = a_* - 0.223143... < a_*`, and fails B°. Both have simple positive spectra and positive analytic partition functions; the edge exponent alone does not decide the criterion.

**Remark 3.3 (pointwise staircase alone).** The boundary spectrum `X_k = a_* + log k` satisfies `s_N E_k >= a_* + log k` for every `k` with equality, yet `theta_K = delta H_K > delta` for every `K >= 2`. Thus the pointwise staircase bound is necessary but not sufficient; only the full exponentially weighted sum / the variational infimum is exact. The nonuniform Gibbs profile `mu*_j = b_j/theta` is the worst case, not the uniform profiles.

These are counterexamples in the abstract positive-spectrum class (positive, simple, real-analytic `Tr R^z = sum_j e^{-z s_N E_j}`, zero-free for `Re z >= 0`); they are not 4D Wilson counterexamples.

## 4. Sharp boundary non-liftability of spectral convergence

The standard continuum-lifting route proves the criterion at large `N` from a strict inequality in the continuum limit. The next result shows the strictness is not an artifact: at exact equality, spectral convergence cannot decide the finite-`N` sign, even with analytic, simple, positive spectra and all trace limits existing.

**Theorem 4.1 (boundary non-liftability; `PROVED` + abstract `COUNTEREXAMPLE`).** Let

```
s E_j(s) := a_* + j log 2,     j = 1, 2, ...
```

Then `b_j(s) = e^{-s E_j(s)} = delta * 2^{-j}`, `sum_{j>=1} b_j(s) = delta`, `q_T = a_* + log 2`, `M_eff = 2`, and `d_B(s) = -log delta = a_*` exactly. For any `kappa > 0` and every `N >= 1`, define two finite-cutoff spectra

```
E_j^{+,N} := E_j(s) + kappa/N,        E_j^{-,N} := E_j(s) - kappa/N     (all j >= 1).
```

Then:

1. Both sequences converge spectrally to the same continuum spectrum `(E_j(s))_{j>=1}` (and in trace at every inverse time `t > 0`).
2. Their relative gaps are unchanged, `M_eff,N = 2`, so their margin is
   `d_B,N^{±} = a_* ± s kappa/N` (with `s_N = s`).
3. For all `N >= 1`, the `+` sequence satisfies `d_B,N^{+} > a_*` (hence B°) and the `-` sequence satisfies `d_B,N^{-} < a_*` (hence fails B°), while both have strictly positive simple spectra, positive weights, and partition functions `sum_j e^{-z s E_j}` zero-free in `Re z >= 0` (for the geometric spectrum, `Z(z) = e^{-z(a_*+log 2)}/(1 - 2^{-z})` is meromorphic with no zeros).

Consequently the strict-margin hypothesis in the continuum lifting theorem is sharp and cannot be dropped. (The construction is a uniform spectral shift `±kappa/N`; positivity holds for `N > kappa/E_1(s)`.)

## 5. Exact trichotomy and the post-AF reduction

Write `(P)_s` for the finite-box continuum spectral convergence hypothesis at box size `s`: `E_j^{(N,s)} -> E_j(s)` for every `j` and trace convergence at `t=s` (no escape). Define `d_B(s) := -log sum_{j>=1} e^{-s E_j(s)}` (possibly `-infinity`). Let `(B°)` mean `X_N(s) <= 1/8192` eventually at the pinned box, and `(B_tun)` the existential tuned-box statement.

**Theorem 5.1 (trichotomy; `PROVED-CONDITIONAL` on `(P)_s`).**
- If `d_B(s) > a_*`, then `B°` at box `s` holds for all sufficiently large `N`.
- If `d_B(s) < a_*`, then `B°` at box `s` fails for all sufficiently large `N`.
- If `d_B(s) = a_*`, neither conclusion follows from `(P)_s` alone (Theorem 4.1).

**Theorem 5.2 (strict-margin upgrade; `PROVED-CONDITIONAL` on quoted box upscaling and `(P)_{15 t_0}`).** If `(B_tun)` holds with parameter `t_0`, then the quoted upscaling inequality (`if X(T_0) <= c then X(T_1) < u_0^{T_1/(2T_0)}/64` with `u_0 = 32/63`, valid for `T_1 >= T_0`) applied at `T_1 = floor(15 N t_0)` gives, under `(P)_{15t_0}`, a continuum witness at `s = 15 t_0` with

```
X_cont(15 t_0) <= x := u_0^{15/2}/64 = 9.713835453504...e-5 = 0.795757... * c < c,
d_B(15 t_0) >= a_* + m_*,     m_* := log(delta/(e^x - 1)) = 0.22847337922563...
```

The inequality `x < c` is certified exactly by the integer statement `32^15 * 2^26 < 64^2 * 63^15`.

**Theorem 5.3 (exact post-AF equivalence; `PROVED-CONDITIONAL` on `(P)` for all `s > 0`).** Under spectral convergence at all `s > 0`,

```
(B_tun)   <=>   exists s > 0:  d_B(s) > a_*,
```

and any witness upgrades to a strict margin at least `m_* = 0.228473379...` at the rescaled box `15 t_0`.

*Proof.* `(<=)` is Theorem 5.1 plus the pinned-box replacement. `(=>)`: `(B_tun)` gives a pinned witness at `s = 15 t_0` with `X_N(s) < u_0^{15/2}/64` eventually; passing to the limit with `(P)_s` gives `X_cont(s) <= x < c`, so `d_B(s) = -log(e^{X_cont(s)} - 1) >= a_* + m_* > a_*` (monotonicity of `X -> -log(e^X - 1)`). QED.

## 6. The attempted entropic/gap-minus-multiplicity route and its exact obstruction

The natural alternative proof of `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence decomposes into two separately named finite-box inputs at one fixed `s > 0`:

- **(D1) Uniform Poincare/spectral-gap lower bound.** There is `gamma_0 > 0` with `1 - r_1^{(N,s)} >= gamma_0/N` for all large `N` (equivalently, via `T_N gamma <= q_T = -T_N log(1-gamma) <= T_N gamma/(1-gamma)`, a uniform positive lower bound on `q_T = s_N E_1`).
- **(D2) Integrable relative-spectrum entropy tail.** There is `K < infinity` (or a uniform candidate bound `q_T >= a_* + log M_eff` with margin) such that `log M_eff,N(s) <= K` eventually; equivalently `theta_N = e^{-q_T} M_eff` is uniformly bounded below `delta` with margin. By Theorem 2.1 / 3.1, this is *not* implied by finitely many or even all uniform first-`n` average tests (2.1), nor by the pointwise staircase; it needs control of the full Gibbs sum / an integrable density-of-states tail.

Both are necessary for the decomposition, and by Theorem 5.1 the strict-margin version `(D1)+(D2)` at one fixed box (or the direct uniform entropic inequality `inf_mu [s_N <E>_mu - H(mu)] >= a_* + rho` for some `rho > 0`) is sufficient for `(B_tun)`.

**Why the route fails at actual 4D SU(2) Wilson (exact obstruction).**

1. **Continuum input absent.** `(P)_s` (spectral convergence of the renormalized 4D SU(2) Wilson transfer operator at a fixed physical box) is open along the asymptotic-freedom tuning. Theorem 4.1 shows that even granting `(P)_s`, a boundary limit `d_B(s) = a_*` decides nothing; one must prove a strict margin (`Theorem 5.2/5.3`), which is the crossover/mass-gap-plus-multiplicity problem itself.
2. **No uniform gap lower bound (D1).** The only rigorous weak-coupling gap estimate in the chain, the fixed-box Dirichlet-form bound, is an *upper* bound on `1 - r_1` (wrong direction for `(D1)`), and its applicability condition `16 T^4 eps(c) < 3` (`eps(c) = 12(log c + 5.42)/c`, `c = beta/2`) fails on every principal box: with `T_N = N s` and beta_N ~ c_1 log N (`c_1 = 11/(3 pi^2)`),

```
16 T_N^4 eps(beta_N/2) ~ (384 s^4 / c_1) N^4 (log(beta_N/2) + 5.42) / log N  -> +infinity.
```

At `s=1`, numerical values are `1.15e11` at `N=1e2`, `4.66e26` at `N=1e6`, `2.60e50` at `N=1e12` (monotone; far above `3/32`). The fixed-box upper bound is quantitatively vacuous there, not merely unproved. The rigorous strong-coupling/polymer window `beta_W <= 0.3626` exits at cutoff `N ~ 2.65`, so it supplies nothing asymptotically along the tuning.
3. **Entropy tail (D2) not obtainable from profile tests.** Theorem 3.1 exhibits a simple positive spectrum whose edge exponent is `a_*` and which satisfies all uniform-profile constraints (2.1) with equality, yet has `M_eff = infinity` and fails every finite cutoff. Remark 3.3 shows the staircase is likewise insufficient. Any proof must control nonuniform Gibbs profiles / the full Laplace sum (equivalently an integrable thermal density bound), which is exactly the missing Wilson-specific crossover estimate.
4. **No abstract PF/PSTS shortcut.** The two spectra of Remark 3.2 and Theorem 4.1 share the prescribed edge gap `q_T = a_*`, simple positive spectra and analytic zero-free partition functions but lie on opposite sides of the criterion. The second-law structure alone therefore cannot decide it; non-abelian Wilson dynamics at `beta ~ O(1)` essentially enters.

**Verdict.** The entropic/relative-spectrum route to `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence does not close. Its exact obstruction is the pair `(D1)+(D2)` at one fixed box (equivalently a strict-margin continuum entropic inequality at one box, plus `(P)_s`), with the strict boundary behavior certified by Theorem 4.1 and the insufficiency of uniform-profile/staircase surrogates certified by Theorem 3.1. Actual 4D SU(2) Wilson along any principal/post-asymptotic-freedom sequence remains `OPEN`; no actual-Wilson counterexample is claimed.

## 7. Reproducible checks

`checks.py` (pure Python 3 standard library: `decimal`, `fractions`, `math`, `random` with fixed seed; deterministic; no file reads; exit 0) produces `checks.log` with **33 PASS / 0 FAIL**:

1. High-precision constants `c`, `delta`, `a_*` (110-digit Decimal), threshold table `a_* + log m`, stale `9.010852311503` rejection, and the near-identity `a_* + log 8192 = 18.021765658781...`.
2. Variational duality on 40 rational spectra x 9 profiles: exact `d_B = -log theta = q_T - log M_eff`, Gibbs/KL identity `V(mu) - d_B = D(mu||mu*) >= 0`, equality at the Gibbs profile, and uniform-subset bounds.
3. Harmonic saturation: partial-average identity to `2e-106`, exact rational lower bound `(1-1/k)^{k-1} >= 1/4` for `2 <= k <= 6000`, growth of `theta_K/delta` (`2.754` at `K=120`), and the same-`q_T` pass/fail pair (rank-1 passes, harmonic `K=2` fails by `-0.22314355...`).
4. Boundary non-liftability: geometric continuum spectrum sum `= delta` to `1e-100`, `d_B = a_*` up to the `2^{-80}` tail, and uniform `±1/N` shifts flipping B° for `N = 10, 100, 1000, 10^6` with identical continuum limit.
5. Strict-margin upgrade: `x = u_0^{15/2}/64 < c` via exact integer certificate `32^15 * 2^26 < 64^2 * 63^15` (`log2` ratio `0.659199`), margin `0.22847337922563... > 0.228`.
6. Dirichlet-gap inequalities `T gamma <= -T log(1-gamma) <= T gamma/(1-gamma)` on rational `gamma`.
7. Principal-box fixed-box window vacuity table and asymptotic check `(384/c_1) N^4 (log(beta/2)+5.42)/log N` matching to `0.98` at `N=10^12`, with `Q` growing by `2.26e39` across `N=10^2..10^12`.
8. Corruption tests: replacing `c` by `2c` changes `a_*` by more than `0.5` and breaks the harmonic-average identity.

**Final labels.** Theorems 2.1, 3.1, 4.1, Corollaries and exact arithmetic: `PROVED` (finite algebra or exact/outward-rounded Decimal computation); the positive simple spectra of Sections 3-4 are explicit `COUNTEREXAMPLE`s inside the abstract positive-transfer/positive-spectrum class only. Theorems 5.1-5.3 and the margin upgrade: `PROVED-CONDITIONAL` on the stated spectral-convergence hypothesis `(P)` and the quoted fixed-box upscaling inequality (`u_0 = 32/63`). The window-vacuity table is `NUMERICAL` (formula and monotonicity `PROVED`). Actual 4D SU(2) Wilson `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence, `(B_tun)`, `(P)`, mass gap, and `E` remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
