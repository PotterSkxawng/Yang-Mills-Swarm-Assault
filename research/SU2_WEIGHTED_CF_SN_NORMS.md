# Weighted SU(2) spin-network norms and the sign(cos theta) obstruction to unweighted (CF)_SN

## Integrator card

- **Exact claims and labels.**
  1. `PROVED`: weighted Plancherel contraction theorem on gauge-invariant spin-network Hilbert spaces `L^2(G^E)^G` (any compact group, in particular `SU(2)`): for any orthonormal spin-network basis `{e_alpha}` and weights `w_alpha >= 0` with `C_w^2 = sum_alpha w_alpha^2 < infinity`,
     `sum_alpha w_alpha |<W,e_alpha>| <= C_w ||W||_2 <= C_w ||W||_infinity`,
     sharp in `L^2`; the `L^2` (Hilbert-Schmidt) norm is basis-independent. For `SU(2)` class functions the canonical constant-1 weights are `w_d = (pi^2/6 - 1)^(-1/2) / d` on irreps of dimension `d >= 2` (`sum_{d>=2} w_d^2 = 1`); finite-group analogue `w_rho = (m-1)^(-1/2)` recovered.
  2. `COUNTEREXAMPLE` (SU(2) one-site model class of bounded class functions; NOT actual 4D Wilson): `(UCA*)` does not imply unweighted character-basis `(CF)_SN`. Explicit `SU(2)` class function `phi = sign(cos theta) = sign(tr g)` (`theta` by `tr g = 2 cos theta`, values `+1/-1`, mean 0, sup 1) has exact character coefficients `a_{2k} = (8/pi)(-1)^(k-1) k/(4k^2-1)`, `a_d = 0` for `d=1` and odd `d >= 3`, with `|a_{2k}| >= (2/pi)/k`, hence `sum_k |a_{2k}| = infinity`. For `f_pm = 1 +/- phi/20`, `a = 5/2`, `theta_* = 5/8 = a/4`, the `(UCA*)` polymer/KP clause holds (`e^{5/2}/20 < 5/8`), while unweighted `(CF)_SN` fails for every fixed reference `g` and every budget `theta_0 + theta_W <= theta_* <= a/4` (also under the quadratic budget). Exact finite certificates: first 2 even modes contradict at `a=5/2`; first 7 even modes contradict for all `a`.
  3. `PROVED` (exact re-derivation and audit): exact recoupling signs (`{1/2 1/2 1; 1/2 3/2 1} = {1/2 1/2 1; 1 1 1/2} = -1/3`, `{1/2 1/2 0; 1/2 1/2 0} = -1/2`, positive control `+1/6`); exact 4-valent seam tensor equality in projector and pairing bases with absolute coefficient sums `4/3` vs `1`; inherited constants `17`/`32` wrapping, `1592/625 > 2/137`, `1/16781312`, `1/33562624`, composite-budget crossing, and Mobius amplitude arithmetic rechecked.
  4. `COUNTEREXAMPLE` to local recoupling coefficient positivity (exact negative `6j` and pairing-basis negatives); lattice-embeddable boundary-loop negativity at area 18 is quoted finite exact from the prior seed; closed-support positivity remains `OPEN`.
  5. `OPEN`: actual 4D `SU(2)` Wilson `(CF)_SN` (weighted or any other formulation), `(UCA*)`, `(CB0)/(CB1)`, seed `E`, closed-support positivity, mass gap. The precise failing lemma isolated here is the unweighted character/spin-network coefficient `l^1` formulation: it is not controlled by `L^infinity` / KP smallness and cannot be a consequence of `(UCA*)`; any viable `(CF)_SN` must use an `l^2` weight (or `L^2`/Hilbert-Schmidt norm), and the actual-Wilson weighted estimate is still missing.
- **Scope:** finite-graph compact-group `L^2` Hilbert spaces; `SU(2)` one-site (0-dimensional) model class; finite/exact recoupling and arithmetic; all actual 4D Wilson targets stay `OPEN`. No toy/model counterexample is presented as an actual-Wilson theorem.
- **Constants:** `C_w = (sum w_alpha^2)^{1/2}`; `SU(2)` weights `w_d = (pi^2/6 - 1)^(-1/2)/d`; `eps = 1/20`, `a = 5/2`, `theta_* = 5/8 = a/4`; `L = log(21/19) > 1/10`; `R_7 = sum_{k=1}^7 8k/(4k^2-1) = 268192/45045`; `S_7 = R_7/pi > 5/27`; `L S_7 > 1/(2e)`; `(5/4)e^{-5/2} < 5/48 < L S_2`; `2/137`; `1/8192`, `1/4097`, `1/8194`; wrapping `17` iff `e^{-c a n_0} <= 1/16`, else `32`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log`. Reproduce: `python3 checks.py > checks.log`; summary `PASS=52 FAIL=0` (pure Python 3 standard library, deterministic, no file reads, no network).
- **One-line public summary:** An explicit bounded `SU(2)` class function shows unweighted character-basis `(CF)_SN` is infinite/uncontrolled even when `(UCA*)` holds, while an exact weighted Plancherel contraction theorem with constant `C_w = (sum w_alpha^2)^{1/2}` gives the sharp `SU(2)` repair (`C_w = 1` weights) and leaves actual-Wilson `(CF)_SN` open.
- **Opening exploited:** prior constructive-RG seed dossier and reports: finite-group Q8 `(UCA*)` vs unweighted `(CF)_SN` counterexample and weighted finite-group contraction theorem; spectral-envelope and `(CF)_SN` chain specification; basis-dependence `4/3` vs `1`; lattice-embeddable Mobius negative amplitudes and closed-support openness.
- **Ledger item moved:** spin-network cumulant-norm and recoupling-positivity item for `(CF)_SN`: norm obstruction settled for `SU(2)` model class, weighted contraction theorem proved, recoupling-positivity subclaim refuted locally/inherited lattice boundary class, actual-Wilson weighted `(CF)_SN` left `OPEN` with the exact failing lemma named.

---

## 1. Weighted Plancherel contraction theorem (`PROVED`)

### 1.1 General spin-network Hilbert-space form

Let `G` be a compact group with normalized Haar measure, `Gamma = (V,E)` a finite graph, and
`H = L^2(G^E; dg^E)^G` the gauge-invariant subspace at the vertices. `H` is a separable Hilbert space with inner product `<f,h> = integral f \bar h dg^E`. Let `{e_alpha}_{alpha in A}` be any orthonormal basis of `H`; for a lattice gauge theory this may be the spin-network basis with a fixed orthonormal intertwiner basis at each vertex (the fixed-basis clause needed for any coefficient-wise definition). For `W in H intersect L^infinity` and weights `w_alpha >= 0`, define

```
||W||_{w,1} := sum_alpha w_alpha |<W, e_alpha>|,     C_w^2 := sum_alpha w_alpha^2.
```

**Theorem 1 (weighted Plancherel contraction).** If `C_w < infinity`, then

```
||W||_{w,1} <= C_w ||W||_2 <= C_w ||W||_infinity.        (1)
```

**Proof.** Cauchy-Schwarz on `l^2(A)` gives `sum w_alpha |c_alpha| <= (sum w_alpha^2)^{1/2} (sum |c_alpha|^2)^{1/2}`, and Parseval gives `(sum |c_alpha|^2)^{1/2} = ||W||_2`. Since Haar measure is a probability measure, `||W||_2 <= ||W||_infinity`. QED.

Sharpness: if `w != 0`, choose a finite subset `F` and coefficients `c_alpha = w_alpha` on `F`; then `W_F = sum_{alpha in F} c_alpha e_alpha` satisfies `||W_F||_{w,1} = sum_F w_alpha^2` and `C_w ||W_F||_2 = (sum_F w_alpha^2)^{1/2} (sum_F w_alpha^2)^{1/2}`, so the first inequality is an equality (Cauchy-Schwarz equality) and the constant `C_w` in the `L^2` form is sharp. The unweighted choice `w_alpha = 1` has `C_w = infinity` whenever `H` is infinite-dimensional, and then (1) is false (Section 2 gives an explicit `SU(2)` bounded function with infinite unweighted `l^1` coefficient norm). The `L^2` norm `||W||_2` is independent of the choice of orthonormal basis, so replacing the coefficient `l^1` norm by the Hilbert-Schmidt/`L^2` norm is the basis-independent alternative to fixing a recoupling basis.

### 1.2 Single-site `SU(2)` class functions and exact weights

For `G = SU(2)`, irreps are labelled by spins `j = 0, 1/2, 1, ...` with dimensions `d = 2j+1 in {1, 2, 3, ...}` and characters `chi_d = chi_{d/2}` (orthonormal in `L^2(SU(2))`). A class function `f` has expansion `f = sum_{d>=1} a_d chi_d` with `a_d = integral_{SU(2)} f \bar chi_d dmu`. Excluding the trivial character `d=1`, (1) becomes

```
sum_{d>=2} w_d |a_d(f)| <= (sum_{d>=2} w_d^2)^{1/2} ||f||_2 <= (sum_{d>=2} w_d^2)^{1/2} ||f||_infinity.   (2)
```

Two exact instances:
- **Constant-1 `SU(2)` weights:** `sum_{d>=2} 1/d^2 = pi^2/6 - 1`, so
  `w_d = (pi^2/6 - 1)^(-1/2)/d` gives `sum_{d>=2} w_d^2 = 1` and contraction constant `C_w = 1` in (2). This is the exact infinite-irrep analogue of the finite-group normalization `w_rho = (m-1)^(-1/2)`; for an infinite group the weights must decay (they vanish like `1/d`).
- **Rational weights:** `w_d = 1/(2d)` satisfies `sum w_d^2 = (pi^2/6 - 1)/4 < 13/80 < 1/4`, so `C_w <= 1/2` (exact checked with certified `pi < 3.14160`).

For a finite group with `m` irreps, the same theorem gives `sum_{rho != 1} w_rho |a_rho| <= (sum_{rho != 1} w_rho^2)^{1/2} ||f||_2 <= ... ||f||_infinity`; with `w_rho = 1` the constant is `sqrt(m-1)`, and with `w_rho = (m-1)^(-1/2)` the constant is `1`. The `Q_8` special case (`m=5`) is rechecked exactly in `checks.py` (`PASS`, including all `3^5 = 243` class functions with coefficients in `{-1,0,1}`).

---

## 2. Explicit `SU(2)` counterexample: `phi = sign(cos theta)` (`COUNTEREXAMPLE`)

### 2.1 The class function and its exact character series

Let `g in SU(2)` have eigenvalues `e^{+/- i theta}`, so `tr g = 2 cos theta`, `theta in [0, pi]`, and Haar class measure is `dmu(theta) = (2/pi) sin^2 theta dtheta`. Define the conjugation-invariant bounded class function

```
phi(theta) := sign(cos theta) = +1 for theta in [0, pi/2),  -1 for theta in (pi/2, pi].
```

Then `phi^2 = 1` almost everywhere, `sup |phi| = 1`, `min phi = -1`, and `integral phi dmu = 0` because `mu([0,pi/2]) = mu([pi/2,pi]) = 1/2` (symmetry `theta -> pi - theta`). For integer `d >= 2`,

```
a_d = integral phi \overline{chi_d} dmu
    = (2/pi) integral_0^pi phi(theta) sin(d theta) sin(theta) dtheta
    = (4/pi) integral_0^{pi/2} sin(d theta) sin(theta) dtheta,     (3)
```

since `integral_0^pi sin(d theta) sin(theta) dtheta = 0` for `d >= 2`. The remaining integral is evaluated exactly by product-to-sum:
`integral_0^{pi/2} sin(d theta) sin(theta) dtheta = (1/2)[sin((d-1)pi/2)/(d-1) - sin((d+1)pi/2)/(d+1)]`.

- For odd `d >= 3`, both `(d-1)` and `(d+1)` are even, so both sine terms vanish: `a_d = 0`.
- For `d = 2k`, `sin((2k-1)pi/2) = (-1)^{k-1}` and `sin((2k+1)pi/2) = (-1)^k`, so
  `I_{2k} = (-1)^{k-1} 2k/(4k^2 - 1)` and

```
a_{2k} = (8/pi) (-1)^{k-1} k/(4k^2 - 1),     k = 1, 2, 3, ... .        (4)
```

- For `d = 1`, the trivial coefficient is `integral phi dmu = 0`.

Examples: `a_2 = 8/(3 pi) = 0.848826...`, `a_4 = -16/(15 pi) = -0.339531...`, `a_6 = 24/(35 pi) = 0.218270...`, `a_8 = -32/(63 pi) = -0.161681...`; numerical Simpson quadrature agrees to `< 1e-9` (sanity check only; the exact formula (4) is the proof). Because `4k^2 - 1 <= 4k^2`,

```
|a_{2k}| = (8/pi) k/(4k^2-1) >= (2/pi)(1/k),    hence sum_{k>=1} |a_{2k}| = infinity.       (5)
```

So `phi` is a bounded (`L^infinity`), mean-zero class function on `SU(2)` whose unweighted character expansion is not in `l^1`. This is not a basis-fixing artifact: distinct spins label orthogonal subspaces, and the same divergence rules out any unweighted coefficient `l^1` norm on spin-network functions (Corollary in Section 2.4).

### 2.2 The two positive densities satisfying `(UCA*)`

Put `eps = 1/20`, `a = 5/2`, `theta_* = 5/8 = a/4`, and

```
f_+(g) = 1 + eps phi(g),      f_-(g) = 1 - eps phi(g).
```

Each `f_pm` takes only the values `19/20` and `21/20`, is positive, and is normalized (`integral f_pm dmu = 1 +/- eps integral phi dmu = 1`). Relative to the fixed reference `g_0 = 1` (normalized Haar density), the one-site polymer activities are `w_pm = f_pm - 1 = +/- eps phi`, with `sup |w_pm| = 1/20`; using `e^5 < 625/4` (certified by rational Taylor bounds `e < 2.72`, `(2.72)^5 = 148.88... < 156.25 = 625/4`),

```
||w_pm||_{KP,a} = e^{5/2} sup |w_pm| = e^{5/2}/20 < (25/2)/20 = 5/8 = theta_* <= a/4.
```

Thus the polymer/KP clauses of `(UCA*)` hold uniformly for both parities in this one-site `SU(2)` model class.

### 2.3 Unweighted character-basis `(CF)_SN` fails for every reference

Assume, for contradiction, that some fixed positive normalized reference `g` and some `a > 0`, `theta_0, theta_W >= 0` with `theta_0 + theta_W <= theta_* <= a/4` (or with the composite budget `theta_0 + theta_W + theta_0 theta_W <= a/4`, which implies `theta_W <= a/4`) satisfy unweighted character-basis `(CF)_SN` for both parities. On the one-site model the connected character cumulants of `W_pm := -log(f_pm/g)` are its nontrivial character coefficients `a_d(W_pm) = integral W_pm \bar chi_d dmu`, and `(CF)_SN` requires

```
e^a sum_{d>=2} |a_d(W_pm)| <= theta_W        (m = +, -).          (6)
```

Since `phi in {+1,-1}` a.e. and `phi^2 = 1`, all odd powers satisfy `phi^{2m+1} = phi`, so

```
W_+ - W_- = -log(f_+/f_-) = -log((1+eps phi)/(1-eps phi)) = -2 artanh(eps) phi = -L phi,
L := log(21/19) = 2(1/20 + 1/(3*20^3) + ...) > 1/10.                (7)
```

The reference `g` cancels exactly. For every `K >= 1`, write `S_K := sum_{k=1}^K |a_{2k}| = R_K/pi`, `R_K := sum_{k=1}^K 8k/(4k^2-1)`. By (4), (6), (7) and the triangle inequality,

```
L S_K = sum_{2<=d<=2K} |a_d(W_+ - W_-)| <= sum_{2<=d<=2K} (|a_d(W_+)| + |a_d(W_-)|)
      <= e^{-a} (theta_W + theta_W) <= 2 e^{-a} (a/4) = (a/2) e^{-a} <= 1/(2e),      (8)
```

using `max_{a>0} (a/2)e^{-a} = 1/(2e)` (from `log a <= a - 1`). On the other hand, exact certified rational bounds give, for `K = 7`:

```
R_7 = 268192/45045 = 5.953868...,
S_7 = R_7/pi >= R_7/pi_high > 1.895175... > 5/27 = 0.185185...,
L S_7 > 0.189675... > 0.183939... > 1/(2e),           (9)
```

where `pi_high = 3.141592...` is certified by Machin's series and `e_low > 27/10` by Taylor series; all rational inequalities are checked exactly in `checks.py`. Formula (9) contradicts (8). At the fixed feasible point `a = 5/2` one needs only the first two even modes: `S_2 = (8/3 + 16/15)/pi = 56/(15 pi) > 1.188`, so `L S_2 > 5/48`, while `e^5 > 144` gives `(5/4)e^{-5/2} < 5/48`, again contradicting (8). Therefore unweighted character-basis `(CF)_SN` fails for at least one parity for every fixed positive reference `g`, every `a > 0`, and every admissible budget.

**Scope guard.** This is a counterexample in the `SU(2)` one-site (0-dimensional) model class of bounded class functions, the direct nonabelian continuum analogue of the finite-group `Q_8` single-site seed counterexample. It does not construct a 4D Wilson terminal-density counterexample; actual-Wilson `(CF)_SN` remains `OPEN`.

### 2.4 Corollary on lattice gauge-invariant bounded functions

On any finite torus containing a plaquette `square`, set `W_square(U) := phi(tr U_square)`, where `U_square` is the plaquette holonomy. `W_square` is bounded and gauge-invariant. Expand `phi(tr U_square) = sum_{k>=1} a_{2k} chi_{2k}(U_square)`; each `chi_d(U_square)` is a unit-norm spin-network vector supported on the loop with spin `j = d/2` on its edges, and different `d` lie in mutually orthogonal spin sectors. In any fixed orthonormal spin-network basis, the coefficient `l^1` norm of `W_square` therefore satisfies

```
sum_alpha |<W_square, e_alpha>| >= sum_{k>=1} |a_{2k}| = infinity.          (10)
```

Hence the unweighted spin-network coefficient `l^1` norm is not finite (let alone controlled by `L^infinity`/KP smallness) on bounded gauge-invariant functions on the actual lattice torus. The smooth Wilson density itself has convergent unweighted coefficients, but no universal estimate of the form "KP/L^infinity smallness implies unweighted spin-network `l^1` smallness" can hold; `(CF)_SN` for `SU(2)` must be stated with `l^2`-weighted coefficients (Theorem 1) or in the basis-independent `L^2`/Hilbert-Schmidt norm.

---

## 3. Recoupling positivity, basis dependence, and inherited-claim audit

### 3.1 Exact recoupling facts (`PROVED` finite exact)

- **Exact `6j` signs** (80-digit Racah evaluation in `checks.py`): `{1/2 1/2 1; 1/2 3/2 1} = -1/3`, `{1/2 1/2 1; 1 1 1/2} = -1/3`, `{1/2 1/2 0; 1/2 1/2 0} = -1/2`, positive control `{1/2 1/2 1; 1/2 1/2 1} = +1/6`. Thus recoupling coefficients are sign-indefinite; any "recoupling positivity" claim in a standard orthonormal recoupling basis is false already at the lowest spins.
- **Exact seam tensor and basis dependence:** with `P_0, P_1` the singlet/triplet projectors on `C^2 tensor C^2`,
  `T = P_0(a,c;e,g) P_0(b,d;f,h) + (1/3) P_1(a,c;e,g) P_1(b,d;f,h)`
  equals `(1/3)(delta_ae delta_bf delta_cg delta_dh + delta_ag delta_bh delta_ce delta_df) - (1/6)(delta_ae delta_bh delta_cg delta_df + delta_ag delta_bf delta_ce delta_dh)` on all `2^8 = 256` index tuples (exact `Fraction` check). The projector expansion has positive coefficients `(1, 1/3)` with absolute sum `4/3`; the pairing expansion has `(1/3, 1/3, -1/6, -1/6)` with absolute sum `1`. So the link tensor is operator-positive (`P_0 tensor P_0 + (1/3) P_1 tensor P_1 >= 0`) but not coefficient-positive; unweighted coefficient `l^1` depends on the recoupling basis (`4/3` vs `1`), confirming the need for the fixed-basis clause or Theorem 1's `L^2`/weighted norm.
- **Lattice-embeddable negative amplitudes (prior seed, quoted finite exact):** the four nonorientable Mobius-band connected graph supports of area 18 on boundary `B0` have exact all-fundamental amplitude `-1/262144 = -2^{V-E}` (`V=22, E=40, F=18`), refuting boundary-class positivity; capping with the flat disk gives closed positive amplitude `+1/65536`. These numbers are rechecked arithmetically here; the spin-network enumeration is not re-run in this slot. Closed-support positivity on lattice-embeddable supports remains `OPEN`.

### 3.2 Inherited constants rechecked (exact rational)

- Wrapping lemma: `16(1 + e^{-c a n_0}) <= 32`; `17` holds iff `e^{-c a n_0} <= 1/16` (`16*(1+1/16) = 17`, `16*(1+1) = 32`).
- Literal `(UCA)` counterexample arithmetic: `256(1/100 - 1/20000) = 1592/625 > 2/137`.
- Spectral thresholds: `2/8192 - 1/4097 = 1/16781312`, `1/8192 - 1/8194 = 1/33562624`, `2/8194 = 1/4097`; the rank-2 `X = 1/8192` witness still violates `psi <= 1/4097` (inherited, not used in the norm proof).
- Composite KP budget: at `a=1`, `9e/100 < 1/4 < (3681/40000) e` (certified rational `e` bounds), confirming that `theta_0 + theta_W <= a/4` alone can cross after composition and that `theta_0 + theta_W + theta_0 theta_W <= a/4` is the safe budget.
- `Q_8` audit and erratum: the Q8 counterexample (`l^1` norm `3/2`; rational bounds `e^{5/2}/20 < 5/8`, `L*3/2 > 3/20 > (5/4)e^{-5/2}`) is confirmed. Minor printed erratum in the prior Q8 report: for its `phi`, `mean(phi^2) = (1+1+2+0+2)/8 = 6/8 = 3/4`, and `sum |a_rho|^2 = 3/4`, not `4/8 = 1/2` as printed in the Plancherel line; the counterexample proof uses only the `l^1` norm `3/2` and is unaffected. The weighted norm of `phi` is `3/4 <= ||phi||_2 = sqrt(3)/2 <= 1`.

---

## 4. Ledger status change and consumer bridge

**Opening exploited -> result -> ledger status change.**

- **Opening:** finite-group `Q_8` counterexample to `(UCA*) => unweighted (CF)_SN`, weighted finite-group contraction, `(CF)_SN` chain specification and basis-dependence flag, lattice-embeddable negative boundary-loop supports.
- **Result:** (i) exact weighted Plancherel contraction theorem on spin-network Hilbert spaces with sharp `C_w = (sum w_alpha^2)^{1/2}` and constant-1 `SU(2)` class-function weights `w_d = (pi^2/6-1)^{-1/2}/d`; (ii) explicit bounded `SU(2)` class function `phi = sign(cos theta)` with exact coefficient formula and divergent unweighted character `l^1` norm, giving an `SU(2)` model-class counterexample `(UCA*)` does not imply unweighted `(CF)_SN`, plus the actual-lattice corollary for `W_square = phi(tr U_square)`; (iii) exact recoupling-seam/basis audit and inherited-constant verification with `52 PASS / 0 FAIL`.
- **Ledger change (spin-network norm / recoupling item):** unweighted character-basis `(CF)_SN` is refuted for `SU(2)` model class and cannot be bounded by KP/`L^infinity` data; recoupling coefficient positivity is refuted (exact negative `6j`, negative pairing coefficients; boundary-loop lattice negativity inherited); weighted `l^2`/Hilbert-Schmidt formulation is proved as the sharp repair. **Remaining `OPEN` leaf:** prove the uniform weighted (`l^2`) KP bound on connected spin-network cumulants for the actual 4D Wilson terminal density relative to a fixed RG-evolved KP-small reference; no unweighted formulation should be used in the constructive-RG chain.

**Consumer bridge.**

- Constructive-RG chain remains `(REF)_KP + (CF)_SN(w or L^2) => (UCA*) => E`, conditional on standard Kotecky-Preiss/Mayer; actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap all remain `OPEN`.
- The weighted norm theorem supplies the exact `SU(2)` normalization compatible with the finite-group weighted contraction; it resolves the missing basis/norm clause flagged by the prior basis-dependence audit without changing the KP budget constants.
- For downstream sign/positivity threads: operator positivity of the link tensor does not imply coefficient positivity or absolute-value control; basis-fixed weighted `l^2`/`L^2` norms, not unweighted `l^1`, are the valid objects.

**Final labels.** Weighted Plancherel contraction theorem, canonical `SU(2)` weights, exact `phi` coefficient/divergence formula, exact `6j`/seam-tensor checks, rational certificates: `PROVED`. `(UCA*)` vs unweighted character-basis `(CF)_SN` on `SU(2)` one-site model class; local recoupling coefficient positivity; unweighted basis-free `l^1` norm: `COUNTEREXAMPLE` in the stated classes (lattice boundary-loop negativity at area 18 quoted finite exact from prior seed). Actual 4D `SU(2)` Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, closed-support lattice negativity/positivity, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
