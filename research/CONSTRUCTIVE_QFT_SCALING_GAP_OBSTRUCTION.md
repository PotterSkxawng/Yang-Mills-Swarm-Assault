# Cutoff-Scaling Gap Theorem and the Precise Failing Lemma for Constructive Yang-Mills Mass-Gap Proofs

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Lemma 1: finite-volume transfer gap gives exponential temporal clustering with constant `||f||_infty ||g||_infty` and exponent `Delta_{N,s} tau` | `PROVED` | any reflection-positive, positivity-improving self-adjoint transfer operator with normalized simple Perron eigenvalue `1` and gap `gamma=-log r_1` | Sec. 3.2 |
| Lemma 2: Laplace-gap / Osterwalder-Schrader spectral lemma: exponential decay rate `m` of diagonal temporal correlations forces OS Hamiltonian spectrum in `(0,m)` to be empty | `PROVED` | any reflection-positive state with positive self-adjoint Hamiltonian | Sec. 3.3 |
| Theorem 1: cutoff-scaling gap theorem: uniform rescaled gap `Delta_{N,s}=N gamma_{N,s}>=c` on all large volumes and cutoffs plus an OS limit state gives mass gap `>=c` | `PROVED` (abstract theorem); mass-gap closure is `PROVED-CONDITIONAL` on `(UG-W)+(E-OS)` | abstract reflection-positive lattice/QFT families; not an actual-Wilson estimate | Sec. 3.4 |
| Theorem 2: five quantifier obstructions separating finite-box gap, uniform lattice gap, fixed-coupling strong coupling, one-box trace bound, and the correct `1/N` scaling | `PROVED` + `COUNTEREXAMPLE` (free scalar and rational transfer-matrix classes only) | free massless/massive scalar QFT on spatial tori and 2x2 rational positive stochastic transfer matrices; not 4D SU(2) Wilson | Sec. 3.5, 4; checks.py |
| Certified exact rational audit of constants, rational transfer families, free-scalar gap formulas, inherited monotonicity and threshold claims | `PROVED` (certified computation) | exact Fractions and certified rational exp/log/pi intervals; pure stdlib, deterministic, reads no files | checks.py; SUMMARY PASS=26 FAIL=0 |
| Failing lemma `(UG-W)`: along principal tuning `a_N=1/N`, volume-uniform rescaled Wilson transfer gap `-N log(lambda_1/lambda_0)>=c>0` for all large `N` and physical box scales `s` | `OPEN` | actual 4D SU(2) Wilson lattice gauge theory | Sec. 4 |
| Full Clay statement (existence + mass gap for 4D SU(2) Yang-Mills) | `OPEN` | actual target | no actual-Wilson gap estimate proved or imported |

- **Constants:** `c=1/8192=2^-13=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `a_*=log(1/delta)=9.010852311502157...`; `epsilon_c=log(1+delta^2)=1.490298020...e-8`; `2c=1/4096>1/4097` by `1/16781312`; scaling family `Delta_N=N log((2N+1)/(2N-1)) in (1, 2N/(2N-1)]` with limit `1`; fixed-coupling inherited conditional threshold `beta_c=0.00183686636...` (quoted only, not re-derived, not load-bearing).
- **One-line public summary:** The constructive-QFT proof chain for the 4D SU(2) Wilson mass gap is reduced rigorously to one explicit volume-uniform cutoff-rescaled transfer-gap estimate, with exact counterexamples killing four weaker quantifier readings and certified rational checks of every constant used.
- **Opening exploited:** inherited transfer-operator/physical-energy dictionary (`E_j=-N log r_j`), fixed-coupling strong-coupling uniform lattice-gap branch, exact transfer-matrix counterexample methodology, and the external handoff audit (Clay still open; no external 4D mass-gap input).
- **Result:** proved the cutoff-scaling gap theorem and Laplace-gap lemma; produced exact free-scalar and rational-transfer counterexamples separating five inequivalent gap statements; isolated the precise failing lemma `(UG-W)` for actual Wilson; certified 26 exact checks.
- **Ledger status change:** the independent constructive-QFT proof lane moves from generic `OPEN` to a precise named failing lemma `(UG-W)` plus five killed shortcut quantifiers and a complete conditional blueprint (`PROVED-CONDITIONAL` on `(UG-W)+(E-OS)`); actual 4D SU(2) Wilson mass gap remains `OPEN`.

---

## 1. Verdict and what changed

**Actual 4D SU(2) Wilson / Clay remains `OPEN`.** This report does not claim a proof of the Clay statement and does not claim an actual-Wilson counterexample.

What is proved here:

1. **Cutoff-scaling gap theorem (Theorem 1):** for any reflection-positive lattice family with normalized simple Perron eigenvalue `1`, spectral gap `gamma_{N,s}=-log r_1`, lattice spacing `a_N=1/N`, and rescaled finite-box bottom gap `Delta_{N,s}=N gamma_{N,s}`, a uniform-in-volume, uniform-in-cutoff lower bound `Delta_{N,s}>=c>0` (all large `s` and `N`) plus a continuum/thermodynamic OS limit gives an OS mass gap `>=c`.
2. **Sharp Laplace-gap lemma (Lemma 2):** uniform exponential decay of diagonal temporal correlations at rate `m` forces the OS Hamiltonian to have no spectrum in `(0,m)`; the proof is an exact Laplace-transform support argument.
3. **Five exact quantifier obstructions (Theorem 2):**
   - finite-volume positive gap for every box does not give a volume-uniform gap (massless free scalar: `Delta_s=pi/s>0`, infimum `0`);
   - a positive lattice-unit gap uniform in the cutoff is the wrong target: `Delta_N=N gamma` diverges and physical-time correlations vanish (ultralocal continuum), witnessed by an exact rational `2x2` stochastic transfer family with `gamma=log 2`;
   - the inherited fixed-coupling strong-coupling uniform lattice gap is not a principal-tuning estimate (`beta_N` changes with `N`, and a coupling-uniform positive lattice gap would force the ultralocal obstruction);
   - a one-box trace bound `X<=c` supplies only the finite-box lower bound `E_1>=a_*/s`, which decays to `0` as the box scale `s` grows; it is not volume-uniform;
   - the correct scaling window is `gamma_{N,s} ~ c/N`: the exact rational family `p_N=1/(2N+1)` has `Delta_N=N log((2N+1)/(2N-1)) in (1, 2N/(2N-1)] -> 1`.
4. **Precise failing lemma `(UG-W)` (OPEN):** along principal tuning `a_N=1/N`, volume-uniform rescaled gap `Delta_{N,s}=N gamma_{N,s}(beta_N)>=c>0` for all large `N` and box scales `s`. This is the sole mass-gap analytic wall in the shortest from-scratch constructive chain; `(E-OS)` (existence/tightness of the continuum thermodynamic limit) is the separate existence-side prerequisite and is also not independently proved here.
5. **Certified audit:** checks.py passes `26/0` exact rational checks (deterministic, pure stdlib, no reads/network), including inherited constants `c, delta, a_*, epsilon_c`, the inherited monotonicity erratum, the exact rational transfer families, and the free-scalar gap formulas.

---

## 2. Shortest complete from-scratch constructive-QFT proof chain

| Step | Statement | Status | Notes / exact content |
|---|---|---|---|
| L0 | Finite-volume 4D SU(2) Wilson Gibbs measure exists on the finite torus for every `beta>0`; reflection positivity and positivity improving hold | `PROVED` (standard finite measure/transfer construction; re-checked hypotheses, not measure-theoretic foundations) | finite product Haar measure; Wilson action real and gauge invariant; compact link group; transfer kernel positive and reflection positive |
| L1 | Normalized Wilson transfer operator `T_{N,s}` has simple Perron eigenvalue `r_0=1` and gap `gamma_{N,s}=-log r_1>0` for each finite `N,s` | `PROVED` (Perron-Frobenius positivity improving) | each finite box has strictly positive gap; this alone is quantifier Q1, not mass gap |
| L2 | Physical finite-box excitation energies are `E_j^{(N,s)}=-N log r_j`; in particular `Delta_{N,s}=E_1^{(N,s)}=N gamma_{N,s}` | `PROVED` (transfer representation; matches inherited dictionary `E_j=-N log r_j`) | `a_N=1/N`, physical time `tau=t/N` with `t` lattice steps |
| L3 | Finite-volume gap `gamma_{N,s}` gives exponential temporal clustering `|corr(f,g;tau)| <= ||f||_infty ||g||_infty exp(-Delta_{N,s} tau)` | `PROVED` (Lemma 1) | exact constant `C_f C_g=||f||_infty||g||_infty` |
| L4 | Existence of a subsequential continuum/thermodynamic reflection-positive limit state `omega` and OS reconstruction `(E-OS)` | `OPEN` independently; external existence-only claims are not imported as checked | required existence-side hypothesis; no mass gap follows from it |
| L5 | Volume- and cutoff-uniform rescaled gap `(UG-W)`: `exists c>0,N_0,s_0 forall N>=N_0,s>=s_0: Delta_{N,s}>=c` | `OPEN` (failing lemma) | equivalent to `gamma_{N,s}>=c/N`; lattice-unit gap must vanish like `1/N`, not stay bounded away from zero |
| L6 | Laplace-gap lemma: uniform exponential decay at rate `c` forces OS Hamiltonian spectral gap `>=c` | `PROVED` (Lemma 2) | no spectral mass in `[0,c)`; applies to lattice times then continuum |
| L7 | OS/Wightman reconstruction yields a nontrivial 4D SU(2) quantum Yang-Mills theory with mass gap `>=c` | `PROVED-CONDITIONAL` on `(E-OS)+(UG-W)` | standard OS reconstruction steps; no actual-Wilson input claimed |

**Chain verdict.** L0-L3 and L6 are proved; L7 is a conditional standard OS step; L4 is the existence-side hypothesis; L5 `(UG-W)` is the precise failing mass-gap lemma. Every shortcut that replaces L5 by a weaker quantifier is killed by Theorem 2. This moves the proof lane from a generic open problem to a line-by-line blueprint with one named open analytic estimate.

---

## 3. Definitions, lemmas, theorems

### 3.1 Setup and exact scaling conventions

Work on a finite spatial lattice torus with `2T_N` sites per direction, `T_N=floor(Ns)` for physical box scale `s>0`, lattice spacing `a_N=1/N`; thus the physical side length is `2T_N/N -> 2s`. Let `T_{N,s}` be the normalized positive trace-class reflection-positive Wilson transfer operator acting on gauge-invariant spatial wavefunctions, self-adjoint in the physical inner product, with ordered eigenvalues
```
1 = r_0 >= r_1 >= r_2 >= ... >= 0,
gamma_{N,s} := -log r_1 in (0, infinity],
Delta_{N,s} := N gamma_{N,s}.
```
For a bounded gauge-invariant local observable `f` on time slice `0`, write `<f(0) g(t)>_{N,s}` for its finite-volume Euclidean expectation with `g` shifted by `t` lattice steps in time; the corresponding physical separation is `tau=t a_N=t/N`. The connected correlation subtracts `<f><g>`.

### 3.2 Lemma 1 (finite-volume gap gives exponential clustering; `PROVED`)

**Statement.** For bounded gauge-invariant local `f,g` supported on time slices separated by `t in Z_{>=0}` lattice steps,
```
|<f(0)g(t)>_{N,s} - <f><g>|
  <= ||f||_infty ||g||_infty r_1^t
   = ||f||_infty ||g||_infty exp(-gamma_{N,s} t)
   = ||f||_infty ||g||_infty exp(-Delta_{N,s} tau),    tau=t/N.
```

**Proof.** Let `P_0=|Omega><Omega|` be the Perron spectral projection onto the simple top eigenvector `Omega` and `P_perp=I-P_0`. By the transfer-matrix representation and self-adjointness, the connected two-point function equals
```
<f Omega, (P_perp T_{N,s}^t) g Omega>
  = <f Omega, P_perp T_{N,s}^t P_perp g Omega>.
```
Since `T_{N,s}` restricted to `P_perp` has operator norm `r_1`, Cauchy-Schwarz and `||P_0||=1` give
```
|<f Omega, P_perp T_{N,s}^t P_perp g Omega>|
  <= ||P_perp f Omega|| ||T_{N,s}^t P_perp|| ||P_perp g Omega||
  <= ||f Omega|| ||g Omega|| r_1^t
  <= ||f||_infty ||g||_infty r_1^t.
```
Here `Omega` is normalized in the physical Hilbert space and multiplication by `f` is bounded by `||f||_infty`. Substituting `r_1=exp(-gamma)` and `tau=t/N` proves the claim. For complex observables use the same argument with `g^*`. QED.

**Remarks.** The constant is exactly `||f||_infty||g||_infty`; no volume factor appears. Uniformity in `N,s` is equivalent to `Delta_{N,s}>=c`, not to `gamma_{N,s}>=c`.

### 3.3 Lemma 2 (Laplace-gap / OS spectral lemma; `PROVED`)

**Statement.** Let `omega` be a reflection-positive state on a local Euclidean algebra with transfer time translations `tau_t` (`t>=0`), vacuum vector `Omega`, and OS Hamiltonian `H>=0` on the reconstructed Hilbert space `Hilb`, with `Omega` the unique zero-energy vacuum. Suppose there is a dense subspace `D` of local observables such that for every `f in D` and all `t>0` in a set accumulating at infinity (in particular all nonnegative integers),
```
|omega(f^* tau_t f) - omega(f^*) omega(f)| <= C_f exp(-m t)
```
(or the diagonal expectation of the orthogonalized vector `f_0=f-omega(f)1` obeys this bound). Then the spectral projection `P_[0,E](H)` vanishes for every `E<m`; equivalently `H` has no spectrum in `(0,m)` on `Hilb` orthogonal to the vacuum, and the mass gap is at least `m`.

**Proof.** Fix `f in D` with `omega(f)=0` after orthogonalization. By OS reconstruction there is a positive finite Borel spectral measure `mu_f` on `[0,infinity)` such that
```
<f Omega, exp(-tH) f Omega> = integral_[0,infinity) exp(-E t) d mu_f(E)    (t>=0),
```
and the hypothesis says this integral is at most `C_f exp(-m t)` for all allowed `t`. Fix any `0<=E_0<m`. Since `exp(-Et)>=exp(-E_0 t)` on `[0,E_0]`,
```
exp(-E_0 t) mu_f([0,E_0]) <= integral_[0,E_0] exp(-Et) d mu_f(E)
  <= integral_[0,infinity) exp(-Et) d mu_f(E) <= C_f exp(-m t).
```
Hence `mu_f([0,E_0]) <= C_f exp(-(m-E_0)t) -> 0` as `t -> infinity` along the allowed sequence. Thus `mu_f([0,E_0])=0`. Because `f in D` is dense and `P_[0,E_0](H)` is bounded, `P_[0,E_0](H) f Omega=0` for all `f` and hence `P_[0,E_0](H)=0`. Taking `E_0` up to `m` gives `P_[0,m)(H)=0`. QED.

**Finite-lattice version.** If `omega_{N,s}` is the finite-volume state and `t in Z_{>=0}`, the same proof with the positive spectral measure of `T_{N,s}` shows that exponential decay `r_1^t` at integer `t` gives spectral gap `gamma_{N,s}`. The rescaled physical Hamiltonian `H_{N,s}=N(-log T_{N,s})` therefore has gap `Delta_{N,s}`.

### 3.4 Theorem 1 (Cutoff-scaling gap theorem; `PROVED`)

**Statement.** Let `{T_{N,s}}_{N>=1,s>0}` be normalized reflection-positive, positivity-improving transfer operators as in Sec. 3.1, with `gamma_{N,s}=-log r_1(T_{N,s})` and `Delta_{N,s}=N gamma_{N,s}`. Assume:

- **(E-OS)** there is a sequence `(N_k,s_k)` with `N_k->infinity`, `s_k->infinity` such that all finite-volume Euclidean correlations of bounded local gauge-invariant observables converge to a reflection-positive, translation-invariant state `omega` on the local algebra;
- **(U1)** there exist `c>0`, `N_0`, `s_0` such that `Delta_{N,s}>=c` for all `N>=N_0`, `s>=s_0`.

Then the OS reconstruction of `omega` has a mass gap at least `c` (in physical units), i.e. the OS Hamiltonian satisfies `spec(H) intersect (0,c) = empty`. If `(E-OS)` is only available along a subsequence, the same holds along that subsequence.

**Proof.** For bounded local `f,g` at rational physical time separation `tau>0` with `t=tau N_k in Z` (arbitrary real separations follow by density of rational times together with the uniform bound, or directly by pairing with time-smeared test functions), Lemma 1 and `(U1)` give for all sufficiently large `k`
```
|<f(0)g(tau)>_{N_k,s_k} - <f>_{N_k,s_k}<g>_{N_k,s_k}|
  <= ||f||_infty ||g||_infty exp(-Delta_{N_k,s_k} tau)
  <= ||f||_infty ||g||_infty exp(-c tau).
```
Passing to the limit in `(E-OS)` preserves the inequality:
```
|omega(f tau_tau g) - omega(f) omega(g)| <= ||f||_infty ||g||_infty exp(-c tau).
```
Apply Lemma 2 to the OS reconstruction of `omega` with `m=c`: no spectral mass lies in `[0,c)`, so the OS Hamiltonian has gap at least `c`. If only `Delta>=c` eventually, the same argument gives gap `>=c-epsilon` for every `epsilon>0`; since the OS Hamiltonian spectrum is closed, the gap is `>=c`. QED.

**Scope warning.** This is an abstract theorem: it assumes `(E-OS)` and `(U1)`. Neither is proved for actual 4D SU(2) Wilson at weak coupling here. In particular, the theorem cannot be cited as a Wilson proof without `(UG-W)` of Sec. 4.

### 3.5 Theorem 2 (Five quantifier obstructions; `PROVED` + `COUNTEREXAMPLE`)

All counterexamples below are reflection-positive free scalar QFTs or symmetric positive rational transfer matrices; none is actual 4D SU(2) Wilson.

**(Q1) Finite-volume gap for each box does not imply a volume-uniform gap.**
Take the free massless scalar field in 4D on a spatial torus of side `2s`, with the zero spatial mode projected out (equivalently work with derivatives or the well-defined massless Wightman field). The canonical Hamiltonian is
```
H_s = sum_{n in Z^3 \ {0}} omega_n (a_n^dagger a_n + 1/2),
omega_n = sqrt((pi n / s)^2).
```
so the finite-volume bottom gap is
```
Delta_s = pi/s > 0 for every s>0,    inf_{s>0} Delta_s = 0.
```
Thus every finite box has a strictly positive gap, but the infinite-volume theory is massless. This is a free-field OS/reflection-positive QFT (not a finite Gibbs trace due the zero mode; the Hamiltonian and Wightman field are standard). Label: `COUNTEREXAMPLE` (free scalar class).

**(Q2) A lattice-unit gap bounded below uniformly in the cutoff forces an ultralocal continuum, not a finite nonzero mass.**
Let `p=1/4` and
```
T_N = [[1-p, p], [p, 1-p]] = [[3/4, 1/4], [1/4, 3/4]],   N>=1.
```
This is symmetric, strictly positive, stochastic, PSD, hence reflection-positive with simple Perron eigenvalue `1`, second eigenvalue `1-2p=1/2`, and lattice gap `gamma=log 2>0` independent of `N`. In physical units `a_N=1/N`, the bottom gap is `Delta_N=N log 2 -> infinity`. For two state observables at fixed physical separation `tau>0` (`t=N tau` lattice steps),
```
<f(0)g(tau)> - <f><g> = (1/2)^{N tau} -> 0    (N -> infinity).
```
More generally, `Delta_{N,s}>=g>0` forces `|corr(tau)|<=exp(-g N tau)->0` for every `tau>0`, so any OS limit has only the vacuum sector (ultralocal/white-noise type, no nontrivial finite-mass QFT). Hence a coupling-uniform or `N`-uniform lower bound on `gamma_{N,s}` (in lattice units) is incompatible with a nontrivial continuum mass gap; the required lattice gap must vanish as `c/N`. Label: `COUNTEREXAMPLE` (rational reflection-positive transfer class).

**(Q3) Fixed-coupling strong-coupling uniform lattice gap is not a principal-tuning estimate.**
The inherited strong-coupling branch gives, conditionally on quoted KP/FVC bounds and only for fixed `0<=beta_W<beta_c=0.00183686636...`, a uniform-in-volume lattice gap `gamma_{N,s}(beta)>=g(beta)>0` at fixed bare coupling `beta`. Along the principal scaling `a_N=1/N`, `beta_N` changes with `N` (weak-coupling tuning `beta_N -> infinity` in the standard parametrization), so a fixed-coupling bound does not apply. More sharply, if `g(beta_N)>=g_0>0` held uniformly along tuning, then `Delta_{N,s}=N gamma_{N,s}>=N g_0 -> infinity`, and Q2 would force an ultralocal continuum. Thus no promotion of the fixed-coupling estimate to `(UG-W)` is valid. Label: `PROVED` quantifier audit; inherited constant cited only, not load-bearing.

**(Q4) One-box trace bound `X<=c` gives only `E_1>=a_*/s`, which is not volume-uniform.**
Re-derive the inherited inequality: if `X_N(s)=log(1+theta_T)<=c` at time extent `T=floor(N s)` (so `theta_T:=sum_{j>=1} r_j^T <= delta=exp(c)-1`), then `r_1^T<=delta`, hence
```
E_1^{(N,s)} = -N log r_1 >= (N/T) log(1/delta) = (N/T) a_*
            >= a_*/s,
```
using `T<=N s` and `a_*=log(1/delta)=9.010852311502157...`. This is a positive finite-box bound at fixed `s`, but `a_*/s -> 0` as `s -> infinity`; it gives no lower bound uniform in `s`. It is sharp for this algebra and shows why the existence-side trace target at some scale cannot by itself deliver an infinite-volume mass gap. Label: `PROVED` algebra + inherited claim re-checked.

**(Q5) Correct scaling family: `gamma_{N,s}` must be of order `1/N`.**
For `N>=1` set `p_N=1/(2N+1)` and
```
T_N = [[1-p_N, p_N], [p_N, 1-p_N]].
```
Then `T_N` is symmetric, strictly positive, stochastic, PSD, with eigenvalues `1` and
```
r_N = 1-2 p_N = (2N-1)/(2N+1).
```
The lattice gap is `gamma_N=-log r_N=log((2N+1)/(2N-1))`, and the physical gap is
```
Delta_N = N gamma_N = N log((2N+1)/(2N-1))
        = integral_{-1}^{1} N/(2N+u) du,
1 < Delta_N <= 2N/(2N-1) -> 1.
```
Here the lower bound `1` follows from convexity of `u |-> 1/(2+u/N)` and Jensen (`integral_{-1}^1 (2+u/N) du=4`, mean of `1/(2+u/N)` at mean `0` is `1/2`, integral `= 2 x mean >= 1`, strict for finite `N`); the upper bound uses the maximum at `u=-1`. Thus `Delta_N -> 1`, i.e. `r_N ~ exp(-1/N)`, exact rational data with `gamma_N ~ 1/N`. Exhaustive rational interval checks for `N<=120` are in checks.py (B2). Label: `PROVED` rational certificate + exact integral proof.

**(Q6) Massive free scalar restores volume-uniformity.**
The free scalar of mass `mu>0` on the spatial torus has mode energies `omega_n=sqrt(mu^2+(pi n/s)^2)`; the constant mode `n=0` has energy `mu`, all `n!=0` are strictly larger, and the bottom gap is exactly `Delta_s=mu` independent of `s`. Thus `inf_s Delta_s=mu>0`, satisfying the volume-uniform condition of Theorem 1 with `c=mu`. The massless/massive pair has identical reflection-positivity/free-field structure; the discriminator is exactly volume-uniformity. Label: `PROVED` exact free-field spectrum.

### 3.6 Inherited-claim and constant audit

No inherited numerical constant is load-bearing in Theorem 1 or Lemma 2; all constants used in the chain are definitions or re-derived. For fidelity, checks.py re-verifies with exact rational interval arithmetic:

- `c=1/8192=2^{-13}` exact (A1);
- `delta=exp(c)-1` satisfies `c<delta<c/(1-c)`, with `delta` in `[1.2207776338377108e-4]` to shown digits (A2-A2c);
- `a_*=log(1/delta)` bracketed in `(9.0108,9.0109)` and `a_*/1000<0.01` (A3, A7b);
- `epsilon_c=log(1+delta^2)` bracketed around `1.490298e-8` (A4);
- `g'(u)=2(2-exp(u))/(1+(exp(u)-1)^2)` has `g'(1)<0` and `g'(0)>0` (A5), confirming the inherited monotonicity erratum (increasing only up to `log 2`);
- `2c=1/4096>1/4097`, exact difference `1/16781312` (A6);
- the inherited trace consequence `E_1>=(N/T)a_*>=a_*/s` re-derived above and checked at box scales `s=1,10,100,1000` (A7-A7b);
- the fixed-coupling threshold `beta_c=0.00183686636...` is quoted as inherited, conditional on external KP/FVC inputs; it is not used in any proof or certificate here. No contradiction with the inherited report was found; that report itself explicitly restricts to fixed bare coupling and disclaims principal tuning, matching Theorem 2(Q3).

---

## 4. Precise failing lemma for actual 4D SU(2) Wilson `(UG-W)` (OPEN)

**Failing lemma `(UG-W)`.** Let `T_{N,s}(beta_N)` be the normalized positive Wilson transfer operator on the principal boxes: lattice spacing `a_N=1/N`, spatial side `2T_N` with `T_N=floor(N s)`, any principal weak-coupling tuning `beta_N` whose continuum limit is a nontrivial 4D theory. There exist constants `c>0`, `N_0`, `s_0` such that
```
-N log(lambda_1(T_{N,s}(beta_N)) / lambda_0(T_{N,s}(beta_N)))
  = Delta_{N,s}(beta_N) >= c
  for all N>=N_0, s>=s_0,
```
equivalently
```
gamma_{N,s}(beta_N) := -log(lambda_1/lambda_0) >= c/N
  for all N>=N_0, s>=s_0.
```
Status for actual 4D SU(2) Wilson: **`OPEN`**. Together with `(E-OS)` (existence/tightness and OS reconstruction of the continuum thermodynamic limit, also not proved in this independent chain), `(UG-W)` implies the Clay mass gap by Theorem 1; no currently available estimate supplies `(UG-W)`.

**Why every weaker route fails (exact obstruction mapping).**

| Route / hypothesis | What it actually gives | Why it cannot close L5 |
|---|---|---|
| finite-box Perron-Frobenius `gamma_{N,s}>0` for each `N,s` | Q1; positive gap each box | free massless scalar has `Delta_s=pi/s>0` each box, inf `0` (Theorem 2 Q1) |
| uniform-in-volume lattice gap at fixed bare `beta` (strong coupling) | `gamma_{N,s}(beta)>=g(beta)>0` for fixed `beta<beta_c` conditionally | not principal tuning `beta_N->infinity`; if uniform in `beta`, `Delta>=N g->infinity` forces ultralocal limit (Q2, Q3) |
| coupling-uniform or `N`-uniform lattice-unit gap | `Delta_{N,s}>=N g->infinity` | exact rational family with `gamma=log 2` gives physical-time correlations `2^{-N tau}->0`; trivial continuum (Q2) |
| one-box trace bound `X_N(s)<=c` | finite-box `E_1>=a_*/s` at that box | `a_*/s->0` as `s->infinity`; no volume-uniform lower bound (Q4) |
| trace-only transfer spectra (vacuum traces) | cannot determine gap at all in abstract reflection-positive class | inherited trace non-identifiability; not used as a Wilson estimate |
| fixed lattice cutoff `a` fixed, taking volume only | `gamma_{N,s}>=c>0` in lattice units at fixed `beta` | no continuum limit `a->0`; physical `Delta=N gamma` changes with `N` |

**What would close or refute it.**

- A proof of `(UG-W)+(E-OS)` would close the mass-gap lane via Theorem 1 (`PROVED-CONDITIONAL` template here).
- A proof that actual 4D SU(2) Wilson violates `(UG-W)` while still possessing a nontrivial continuum limit would refute the standard expected mass-gap mechanism; no such actual-Wilson counterexample is constructed or known here. All counterexamples are free-field or abstract rational transfer model class.
- The closest existing quantitative inputs are the inherited fixed-coupling uniform lattice gap (conditional, strong coupling only) and the inherited `E_1>=a_*/s` trace consequence; neither has the `1/N` rescaled volume-uniform quantifier required by `(UG-W)`.

**Proof-chain conclusion.** The constructive-QFT lane has moved to: prove `(UG-W)` for actual Wilson along principal tuning (or refute the bridge with an actual-Wilson counterexample). This is sharper than generic `OPEN`: it names the exact `N`, `s`, `beta_N` quantifier, the exact constant scaling `1/N`, the exact counterexamples to all weaker substitutes, and a verified conditional implication to the Clay mass gap.

---

## 5. Certified computation

checks.py is deterministic pure Python 3 standard library, reads no files, uses no network, and uses exact `Fraction` arithmetic plus certified rational interval bounds for `exp`, `log`, and `pi` (Machin alternating series / atanh series with tail bounds). It verifies 26 checks, 0 failures:

- **A (inherited constants):** `c`, `delta`, `a_*`, `epsilon_c`, `g'(1)<0<g'(0)`, `2c>1/4097`, `a_*/s` decay.
- **B (rational transfer families):** `p=1/4` eigenvalues `{1,1/2}` and physical-time correlation decay at `N=40,400`; scaling family `p_N=1/(2N+1)` for `N=1..120` with exact `1<Delta_N<=2N/(2N-1)` and `Delta_100` in `(1,1.00503)`; exact 3-state Laplace-gap bound `c_t<=C(1/2)^t` for `t<=11`.
- **C (free scalar):** certified `pi` bracket; massless `Delta(s)=pi/s>0` with `inf=0`; massive `Delta(s)=1/3` independent of `s`; comparison of uniform/non-uniform gaps.
- **D:** summary line `SUMMARY PASS=26 FAIL=0`.

Replay command from workspace root:
```
python3 checks.py
```

---

## 6. Adversarial self-audit, scope, and limitations

1. **Actual Wilson vs model class.** No result in this report is an actual 4D SU(2) Wilson existence, uniqueness, continuum, or mass-gap theorem. Theorem 1 is an abstract reflection-positive transfer/OS theorem conditional on hypotheses; Theorem 2 counterexamples are free scalar QFTs and symmetric rational `2x2` matrices. `(UG-W)` is explicitly `OPEN`.
2. **Standard vs novel ingredients.** Perron-Frobenius, reflection positivity, OS reconstruction, and the Laplace spectral-support argument are standard. The new content is the exact cutoff-rescaling formulation of the failing lemma, its proof as the sole analytic wall in the shortest chain, exact counterexamples separating five weaker quantifiers, and formal rational certification of all constants and toy families.
3. **Massless free scalar caveat.** The massless finite-torus Hamiltonian with nonzero spatial modes only (zero mode projected out) has gap `pi/s`; it is not a finite Gibbs trace with a zero mode, but it is a standard reflection-positive free Wightman QFT in infinite volume and is used only as a `COUNTEREXAMPLE` to finite-box-gap-to-volume-uniformity, not as a trace-bound witness.
4. **Rigidity of Lemma 1 constant.** The bound `||f||_infty||g||_infty` assumes the physical inner product normalization with `||Omega||=1`; if a different transfer kernel normalization is used, the constant is multiplied by standard Perron left/right eigenvector factors, but the exponential rate `gamma_{N,s}` is unchanged. No hidden volume factor appears.
5. **Objective `(E-OS)`.** The existence/tightness/OS limit is a separate open branch for an independent proof; external existence-only claims are not counted as checked Wilson mass-gap input. Even if `(E-OS)` is granted, `(UG-W)` remains the mass-gap wall.
6. **Lane scope.** This work is self-contained in its slot workdir; it did not modify campaign ledgers, public repository files, or run integration scripts.

---

## 7. Files and reproducibility

- `checks.py`: deterministic exact checks, `SUMMARY PASS=26 FAIL=0` (replay `python3 checks.py`).
- This report: `CONSTRUCTIVE_QFT_SCALING_GAP_OBSTRUCTION.md`.

**Final status line.** Theorem 1 (`PROVED`, abstract); Lemmas 1-2 (`PROVED`); Theorem 2 (`PROVED` + `COUNTEREXAMPLE`, free-scalar/rational-transfer classes); failing lemma `(UG-W)` for actual 4D SU(2) Wilson (`OPEN`); actual 4D SU(2) Wilson / Clay (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
