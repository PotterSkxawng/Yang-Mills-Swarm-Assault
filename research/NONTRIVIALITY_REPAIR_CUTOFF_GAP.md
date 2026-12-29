# Nontriviality Repair of the Cutoff-Scaling Gap Theorem and an Exact Trivial-Limit Transfer Counterexample

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Lemma A (finite-volume spectral-variance identity and exact one-step Poincare equivalence): `C_f(t)=sum_{j>=1} lambda_j^t w_j`, `Var(f)=sum w_j`, and `gamma=-log lambda_1 >= c/N` iff `C_f(1) <= exp(-c/N) Var(f)` for all bounded real local f | `PROVED` | any reflection-positive, positivity-improving self-adjoint transfer operator with simple Perron eigenvalue `1`, positive spectrum, and bounded local observables cyclic for the vacuum | Sec. 3; checks B1-B3 |
| Lemma B (Laplace-gap / OS spectral lemma, sharpened): exponential diagonal decay at rate `c` forces `P_{[0,c)}(H)=|Omega><Omega|` (unique vacuum and excited spectrum in `[c,infinity)`); if in addition `Var_omega(f)>0` for some bounded local f, the reconstructed theory is nontrivial with mass gap `>=c` | `PROVED` | any OS-admissible reflection-positive state with positive self-adjoint Hamiltonian and cyclic bounded local observables | Sec. 4; checks D1-D3 |
| Theorem 1 (repaired subsequential cutoff-scaling gap theorem): `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial reflection-positive continuum theory with unique vacuum and mass gap `>=c` | `PROVED` (abstract theorem); `PROVED-CONDITIONAL` for actual 4D SU(2) Wilson on the three named hypotheses | abstract reflection-positive lattice families, not an actual-Wilson estimate | Sec. 5 |
| Theorem 2 (exact rational trivial-limit counterexample): a 2-state reversible positive transfer family has `Delta_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)] -> 1`, satisfies `(E-OS)_sub`, `(UG-W)_sub(1)`, and even the one-box trace bound `X_N(10)<1/8192`, yet converges to the trivial one-dimensional state; `(NT)` fails | `COUNTEREXAMPLE` (finite-state 0+1D abstract rational transfer class; not actual 4D Wilson) | exact rational matrices, detailed balance, eigenvalue and correlation identities | Sec. 6; checks C1-C5 |
| Theorem 3 (nontrivial companion family): same exact eigenvalues and gap as Theorem 2, `p_N=q_N=1/(2N+1)`, with `Var=1/4`, `C_N(N)->e^{-1}/4`, and limit mass gap exactly `1` | `PROVED` (abstract rational transfer class; not actual 4D Wilson) | exact rational matrices and limit computation | Sec. 7; checks B1-B3, C3-C3b |
| Inherited constants and claims audit: `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)`, `epsilon_c=log(1+delta^2)`, `2c>1/4097`, trace consequence `E_1>=(N/T)a_*>=(a_*/s)`, monotonicity erratum, and prior checks replay | `PROVED` (certified exact computation); prior replay `26 PASS / 0 FAIL` | exact rationals and certified rational bounds for `log`, `exp`; no network, no file reads | Sec. 8; `SUMMARY PASS=27 FAIL=0` |
| Precise failing hypotheses for actual 4D SU(2) Wilson: `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT-W)` all `OPEN` | `OPEN` | actual 4D SU(2) Wilson lattice gauge theory | Sec. 9 |
| Full Clay statement (existence + mass gap for 4D SU(2) Yang-Mills) | `OPEN` | actual target | no actual-Wilson gap or continuum input proved or imported |

- **Constants:** `c=1/8192=2^-13=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `a_*=log(1/delta)=9.010852311502...`; `epsilon_c=log(1+delta^2)=1.490298020...e-8`; `2c=1/4096>1/4097` with exact difference `1/16781312`; `Delta_100=100 log(201/199)=1.000008...`; `r_100^100=0.367876...`; trivial-family `C_100(100)=0.003642...`; nontrivial-family `C_100(100)=0.09196909...`; fixed-coupling threshold `beta_c=0.00183686636...` quoted only, not used.
- **One-line summary:** The constructive-QFT proof chain for the 4D SU(2) Wilson mass gap is reduced to a subsequential rescaled transfer-gap estimate, an exact one-step Poincare inequality, and a separate nontriviality hypothesis; an exact rational transfer family satisfies the gap and trace bounds while collapsing to the trivial state, so the nontriviality hypothesis cannot be dropped.
- **Opening exploited:** the inherited cutoff-scaling `(E-OS)+(UG-W)` conditional blueprint with Lemmas 1-2 and five quantifier obstructions; an unclaimed opening that `(E-OS)+(UG-W)` admits a trivial scaling-limit state and that the all-boxes gap hypothesis can be weakened to a subsequence; scope-typed consumer audits.
- **Result:** proved the spectral-variance identity and exact one-step Poincare equivalence; sharpened the OS spectral lemma to isolate the rank-one vacuum and separate nontriviality; proved the repaired subsequential cutoff-scaling gap theorem with exact hypotheses; constructed exact rational trivial-limit and nontrivial companion transfer families sharing the same eigenvalues and gap; proved the trivial family also satisfies the one-box trace bound; re-derived every inherited constant; certified 27 exact checks.
- **Status change:** the constructive-QFT lane moves from an `(E-OS)+(UG-W)` conditional blueprint to the repaired, sharper conditional theorem `(E-OS)_sub+(UG-W)_sub(c)+(NT)`, with `(NT)` proved logically necessary by an exact counterexample; the gap hypothesis is weakened to the exact subsequence needed; the single-box trace bound is proved unable to supply `(NT)`; actual 4D SU(2) Wilson mass gap and Clay statement remain `OPEN`.

---

## 1. Verdict and what changed

**Actual 4D SU(2) Wilson / Clay remains `OPEN`.** Nothing here is an actual-Wilson mass-gap proof or an actual-Wilson counterexample. The new content is a hostile audit and repair of the shortest constructive-QFT bridge:

1. The inherited bridge claims that finite-volume uniform rescaled gap plus an OS limit state gives a mass gap. As an abstract spectral statement `spec(H) intersect (0,c) = empty` this is correct, and the inherited Laplace-gap lemma is correct. But a scaling limit can be the **trivial one-dimensional state** (`H=0`, no local fluctuations, no nontrivial QFT). The bridge needs an explicit nondegeneracy/nontriviality clause `(NT)`.
2. We prove a finite-volume **spectral-variance identity** and derive the exact **one-step Poincare equivalence**: the rescaled gap `Delta_k >= c` is equivalent to the uniform inequality `C_f(1) <= exp(-c/N_k) Var(f)` for every bounded real local observable `f`. This gives an exact analytic form of the failing lemma.
3. We prove a sharpened OS spectral lemma: exponential diagonal decay at rate `c` forces the spectral projection on `[0,c)` to be exactly the rank-one vacuum projector `|Omega><Omega|`. Thus vacuum uniqueness is a consequence, not an extra assumption; nontriviality is the separate missing clause.
4. We prove the **repaired subsequential cutoff-scaling gap theorem**: `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial translation-invariant reflection-positive continuum theory with unique vacuum and mass gap `>= c`. All-boxes uniformity is weakened to a single scaling subsequence, which is all the proof uses.
5. We construct an exact rational 2-state reversible positive transfer family with the same eigenvalues `1, r_N=(2N-1)/(2N+1)` and rescaled gap `Delta_N -> 1` that converges to the trivial state: `(E-OS)_sub`, `(UG-W)_sub(1)`, and even the one-box trace bound `X<=1/8192` hold, while `(NT)` fails. A companion family with the same eigenvalues and gap satisfies `(NT)` and has limit mass gap exactly `1`.
6. Every inherited constant and inequality is re-derived in pure-stdlib exact rational arithmetic, and the inherited check script is replayed: `26 PASS / 0 FAIL`. Our new check script passes `27 PASS / 0 FAIL`.

---

## 2. Setup, conventions, and hypotheses

Let `N_k -> infinity` be the cutoff (lattice spacing `a_k=1/N_k`) and `s_k -> infinity` the physical box scale. On the spatial torus with `2 M_k` sites in each of the three directions, `M_k = floor(N_k s_k)`, so the physical side length is `2 M_k/N_k -> 2 s_k`; the Euclidean time direction is infinite in the transfer-operator representation.

Let `T_k` be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant spatial wavefunctions with ordered eigenvalues

```
1 = lambda_{0,k} > lambda_{1,k} >= lambda_{2,k} >= ... >= 0,
gamma_k := -log lambda_{1,k} > 0,
Delta_k := N_k gamma_k.
```

Let `omega_k` be the finite-volume Wilson Gibbs expectation; for bounded local gauge-invariant observables `f,g` write `omega_k(f(0) g(t))` for the expectation with `g` shifted by `t` lattice steps in Euclidean time. For real bounded `f` write `Var_{omega_k}(f) = omega_k(f^2) - omega_k(f)^2` and `C_{f,k}(t) = omega_k(f(0) f(t)) - omega_k(f)^2`.

**Hypotheses (exact).**

- **(E-OS)_sub.** There exists a sequence `(N_k,s_k)` with `N_k -> infinity`, `s_k -> infinity` and a state `omega` on the local algebra of bounded gauge-invariant Euclidean observables such that:
  (a) `omega_k(f) -> omega(f)` for every bounded local `f`;
  (b) for all bounded local `f,g` and every `tau >= 0`, `omega_k(f(0) g(t_k)) -> omega(f tau_tau g)` whenever integers `t_k >= 0` satisfy `t_k/N_k -> tau`;
  (c) `omega` is Euclidean-time reflection positive, translation invariant, and obeys the standard OS regularity and Euclidean invariance hypotheses needed for OS reconstruction.
- **(UG-W)_sub(c).** There exists `c>0` and `k_0` such that `Delta_k >= c` for all `k >= k_0`.
- **(NT).** There exists a bounded local real gauge-invariant observable `f` with `Var_omega(f) > 0`.
- **(NT-W)** (finite-volume form, equivalent under (E-OS)_sub(a)). There exist a bounded local real gauge-invariant `f` and `v>0` such that `Var_{omega_k}(f) >= v` for all sufficiently large `k`.

Equivalence of `(NT)` and `(NT-W)`: under (a), `Var_{omega_k}(f) = omega_k(f^2) - omega_k(f)^2 -> omega(f^2) - omega(f)^2 = Var_omega(f)`. If the limit is positive, eventually the variance is at least half of it; conversely a uniform lower bound `v` passes to the limit. Thus `(NT)` is exactly the statement that the limit state is not a single evaluation/trivial state.

---

## 3. Lemma A (spectral-variance identity and one-step Poincare equivalence; PROVED)

**Statement.** Let `T` be a positive self-adjoint trace-class transfer operator on a real Hilbert space with orthonormal eigenbasis `(Omega_j)_{j>=0}`, eigenvalues `1=lambda_0 > lambda_1 >= lambda_2 >= ... >= 0`, normalized Perron vector `Omega=Omega_0` with strictly positive components, and state `omega(A)=<Omega, A Omega>`. For every bounded real observable `f`, set `f_0 = f - omega(f) 1`. Then:

1. `Var_omega(f) = ||f_0 Omega||^2 = sum_{j>=1} w_j`, where `w_j = |<Omega_j, f_0 Omega>|^2 >= 0`.
2. For every integer `t >= 0`, `C_f(t) = omega(f(0) f(t)) - omega(f)^2 = sum_{j>=1} lambda_j^t w_j`. In particular `0 <= C_f(t) <= lambda_1^t Var_omega(f) <= exp(-gamma t) ||f||_infinity^2`, with `gamma=-log lambda_1`.
3. For bounded real `f,g`, `|omega(f(0) g(t)) - omega(f) omega(g)| <= lambda_1^t sqrt(Var(f) Var(g)) <= exp(-gamma t) ||f||_infinity ||g||_infinity`.
4. **One-step Poincare equivalence:** for any `c>0` and `N>0`, the following are equivalent (using that bounded local observables applied to `Omega` are dense in the Hilbert space):
   (i) `gamma >= c/N`, i.e. `lambda_1 <= exp(-c/N)`;
   (ii) `C_f(1) <= exp(-c/N) Var_omega(f)` for every bounded real `f`;
   (iii) `Var_omega(f) - C_f(1) >= (1 - exp(-c/N)) Var_omega(f)` for every bounded real `f`.

**Proof.** Expand `f_0 Omega = sum_{j>=1} <Omega_j, f_0 Omega> Omega_j` (the `j=0` coefficient is `<Omega, f_0 Omega>=omega(f)-omega(f)=0`). Then (1) is Parseval. Since `T^t Omega_j = lambda_j^t Omega_j` and `f_0 Omega` is orthogonal to `Omega`,

```
C_f(t) = <f_0 Omega, T^t f_0 Omega> = sum_{j>=1} lambda_j^t |<Omega_j, f_0 Omega>|^2.
```

For (2), use `lambda_j <= lambda_1` and `Var_omega(f) <= omega(f^2) <= ||f||_infinity^2`. For (3), write the cross-correlation as `<f_0 Omega, T^t g_0 Omega>`, expand in the eigenbasis, and apply Cauchy-Schwarz: `|sum_{j>=1} lambda_j^t a_j b_j| <= lambda_1^t (sum |a_j|^2)^{1/2}(sum |b_j|^2)^{1/2}`. For (4), (i) implies (ii) by (2). Conversely, `Var(f)-C_f(1)=sum_{j>=1}(1-lambda_j)w_j >= (1-lambda_1) Var(f)`; dividing by `Var(f)>0`, taking the supremum over bounded `f` and using density of `{f_0 Omega}` in `Omega^{perp}` gives `1-lambda_1 <= sup_f (Var(f)-C_f(1))/Var(f) = 1-lambda_1` (the reverse inequality is trivial), so (iii) implies `1-lambda_1 >= 1-exp(-c/N)`, i.e. (i). Equivalence of (ii) and (iii) is algebraic. QED

**Remarks.**
- The inherited Lemma 1 constant `||f||_infinity ||g||_infinity` is recovered; for diagonal correlations the sharper exact factor is `Var_omega(f)`, not `||f||_infinity^2`.
- The equivalence (i) <=> (ii) is exact for finite-volume Wilson at each `k`; taking it along the scaling sequence gives a clean equivalent form of `(UG-W)_sub(c)`: for all large `k` and all bounded local real `f`,
  `C_{f,k}(1) <= exp(-c/N_k) Var_{omega_k}(f)`.
  This is a uniform one-step Poincare inequality with exact constant `1 - exp(-c/N_k)` in the Dirichlet form.
- For small `c/N`, `1 - exp(-c/N) = c/N - c^2/(2N^2) + ...`; the linearized sufficient condition `Var(f)-C_f(1) >= (c/N) Var(f)` is slightly stronger by `O(N^{-2})`. For `c=1/8192` the difference is not the obstruction.

---

## 4. Lemma B (Laplace-gap / OS spectral lemma, sharpened; PROVED)

**Statement.** Let `omega` be an OS-admissible reflection-positive, time-translation-invariant state with OS reconstruction `(H, Omega, e^{-tau H_op})`, where `H_op >= 0` and `Omega` is the unit cyclic vacuum with `H_op Omega = 0`. Suppose that for every bounded local real observable `f` and all `tau >= 0`,

```
|omega(f tau_tau f) - omega(f)^2| <= C_f exp(-c tau)
```

for some `c>0` and finite `C_f` (in our application `C_f=||f||_infinity^2`). Then:

1. `P_{[0,c)}(H_op) = |Omega><Omega|`; in particular the vacuum is unique (`P_{0}=|Omega><Omega|`) and `spec(H_op) subset {0} union [c,infinity)`.
2. If in addition `(NT)` holds (some bounded local real `f` has `Var_omega(f)>0`), then `H_op` restricted to `Omega^{perp}` is nonzero with spectrum contained in `[c,infinity)`, so the theory is nontrivial and has mass gap at least `c`.

**Proof.** Fix a bounded local real `f` with `omega(f)=0` (replace `f` by `f_0=f-omega(f)1`; the connected correlation is unchanged). By OS reconstruction there is a positive finite Borel spectral measure `mu_f` on `[0,infinity)` such that

```
omega(f tau_tau f) = <f Omega, exp(-tau H_op) f Omega> = integral_{[0,infinity)} exp(-E tau) dmu_f(E).
```

For any `0 <= E_0 < c` and all `tau >= 0`, monotonicity `exp(-E tau) >= exp(-E_0 tau)` on `[0,E_0]` gives

```
exp(-E_0 tau) mu_f([0,E_0]) <= integral_{[0,E_0]} exp(-E tau) dmu_f(E)
<= integral_{[0,infinity)} exp(-E tau) dmu_f(E) <= C_f exp(-c tau).
```

Hence `mu_f([0,E_0]) <= C_f exp(-(c-E_0) tau) -> 0` as `tau -> infinity`; so `mu_f([0,E_0])=0` for every `E_0<c`, and taking the union over `E_0 < c` gives `mu_f([0,c))=0`. Since `f` was an arbitrary bounded local observable with zero mean and such vectors are dense in `Omega^{perp}` (cyclicity of the local algebra), `P_{[0,c)}(H_op)` annihilates `Omega^{perp}`. It fixes `Omega` because `H_op Omega=0`, so `P_{[0,c)}(H_op)=|Omega><Omega|`. This proves (1). For (2), `(NT)` gives a bounded local `f` with `||f_0 Omega||^2 = Var_omega(f)>0`; then `f_0 Omega` is a nonzero vector in `Omega^{perp}` whose spectral measure is supported in `[c,infinity)`, so `[c,infinity)` meets the spectrum of `H_op|_{Omega^{perp}}` and the infimum is at least `c`. QED

**Relation to the inherited Lemma 2.** The inherited proof already takes `E_0=0` implicitly when it states `P_{[0,m)}(H)=0`; the abstract content is correct. We make the zero-energy/rank-one conclusion explicit and separate the nontriviality clause that `P_{[0,c)}=|Omega><Omega|` alone does not supply: on the trivial one-dimensional theory `H_op=0`, the projection statement holds, but there is no nonzero vector in `Omega^{perp}` and no nontrivial QFT.

---

## 5. Theorem 1 (repaired subsequential cutoff-scaling gap theorem; PROVED abstract, PROVED-CONDITIONAL for Wilson)

**Statement.** Assume `(E-OS)_sub`, `(UG-W)_sub(c)` for some `c>0`, and `(NT)`. Then the OS reconstruction of the scaling-limit state `omega` is a nontrivial, translation-invariant, reflection-positive quantum theory with unique vacuum `Omega` and mass gap at least `c`:

```
P_{0}(H_op)=|Omega><Omega|,  spec(H_op) subset {0} union [c,infinity),  H_op != 0 on Omega^{perp}.
```

**Proof.** Fix a bounded local real gauge-invariant observable `f` and any `tau > 0`. For each large `k`, choose an integer `t_k >= 0` with `|t_k/N_k - tau| <= 1/N_k` (nearest integer to `N_k tau`). For all sufficiently large `k`, `t_k>=0` and by Lemma A(2) applied at finite volume,

```
|omega_k(f(0) f(t_k)) - omega_k(f)^2| = |C_{f,k}(t_k)|
 <= exp(-gamma_k t_k) ||f||_infinity^2
 = exp(-Delta_k (t_k/N_k)) ||f||_infinity^2
 <= exp(-c (t_k/N_k)) ||f||_infinity^2.
```

Let `k -> infinity`. By `(E-OS)_sub`(b), the left side tends to `|omega(f tau_tau f) - omega(f)^2|`; by `(UG-W)_sub(c)` and `t_k/N_k -> tau`, the limsup of the right side is at most `||f||_infinity^2 exp(-c tau)`. Hence the exponential decay bound of Lemma B holds for every bounded local real `f` and every `tau > 0` (and for `tau=0` trivially since `Var_omega(f) <= ||f||_infinity^2`). Lemma B(1) gives `P_{[0,c)}(H_op)=|Omega><Omega|`. By `(NT)`, some bounded local `f` has `Var_omega(f)>0`; Lemma B(2) gives `H_op` nonzero on `Omega^{perp}` with spectrum in `[c,infinity)`. QED

**Corollaries and exact scope.**
- `(NT)` may be replaced by the finite-volume equivalent `(NT-W)`.
- Only the subsequence `(N_k,s_k)` carrying `(E-OS)_sub` is used. The inherited all-boxes quantifier is stronger than necessary and is not the precise failing lemma.
- The constant `c` is arbitrary; in applications one proves some `c>0` and obtains a mass gap of at least that `c`. No inherited numerical constant enters the abstract proof.
- The theorem remains conditional for actual 4D SU(2) Wilson because `(E-OS)_sub`, `(UG-W)_sub(c)`, and `(NT-W)` are all open there. It cannot be cited as a Wilson proof without all three.

---

## 6. Theorem 2 (exact rational trivial-limit counterexample; COUNTEREXAMPLE, model class)

**Statement.** For every integer `N >= 2`, define

```
p_N = 2(N-1)/(N(2N+1)),      q_N = 2/(N(2N+1)),
K_N = [[1-p_N, p_N], [q_N, 1-q_N]],
pi_N = (1/N, 1-1/N).
```

Then:

1. `K_N` is strictly positive, stochastic, reversible with stationary distribution `pi_N`, self-adjoint and positive semidefinite on `L^2(pi_N)`, with simple top eigenvalue `1` and second eigenvalue `r_N = 1-p_N-q_N = (2N-1)/(2N+1) in (0,1)`. Hence it is a valid finite-state reflection-positive transfer family.
2. Its rescaled gap is `Delta_N = N(-log r_N) = N log((2N+1)/(2N-1))`, satisfying `1 < Delta_N <= 2N/(2N-1) -> 1`. Thus `(UG-W)_sub(c)` holds for every `0<c<=1` (in particular `c=1`).
3. For every observable `f=(f_1,f_2)`, `omega_N(f) = f_2 + (f_1-f_2)/N -> f_2` and

```
Var_{omega_N}(f) = pi_{N,1} pi_{N,2} (f_1-f_2)^2 = ((N-1)/N^2)(f_1-f_2)^2 <= (f_1-f_2)^2/N.
```

The exact autocorrelation is `C_{f,N}(t) = Var_{omega_N}(f) r_N^t`, so `|C_{f,N}(t)| <= (f_1-f_2)^2/N` for every `t >= 0`. Along any `t_N/N -> tau >= 0`, `C_{f,N}(t_N) -> 0`; all limiting correlations factorize: the limit state is evaluation at state `2`, the trivial one-dimensional state. Its OS/transfer reconstruction has `H_op = 0` on a one-dimensional Hilbert space.
4. **One-box trace bound also holds:** at box scale `s=10` (time extent `T=floor(10N)=10N`), the trace sum is `Z_T=1+r_N^{10N}` (only one nonzero excited eigenvalue), so

```
X_N(10) = log(1 + r_N^{10N}) = log(1 + exp(-10 Delta_N))
 <= log(1 + exp(-10)) < log(1+delta) = c = 1/8192,
```

because `Delta_N>1` and certified rational bounds give `exp(-10) < 4.54e-5 < 1.22077e-4 < delta`.
5. Consequently this family satisfies `(E-OS)_sub`, `(UG-W)_sub(1)`, and the one-box trace bound, while `(NT)` fails. No nontrivial massive quantum theory is produced.

**Proof of the algebraic claims.** `p_N+q_N = 2/(2N+1) < 1`; all entries are positive for `N>=2`, row sums are `1`, and `tr K_N = 2-p_N-q_N = 1+r_N`, `det K_N = (1-p_N)(1-q_N)-p_N q_N = 1-p_N-q_N = r_N`; hence eigenvalues `1, r_N`. Detailed balance: `pi_1 p_N = (1/N) 2(N-1)/(N(2N+1)) = 2(N-1)/(N^2(2N+1)) = ((N-1)/N) 2/(N(2N+1)) = pi_2 q_N`. Reversibility makes `K_N` self-adjoint on `L^2(pi_N)`; positive eigenvalues make it positive semidefinite; strict positivity makes it positivity improving with simple top eigenvalue `1`. The variance formula follows from the two-point distribution `pi_N`, and `C_{f,N}(t)=Var r_N^t` follows because every mean-zero function on a two-point space is an eigenvector with eigenvalue `r_N` (direct check: `K_N(p_N,-q_N)^T = r_N (p_N,-q_N)^T`). For two bounded observables `f,g`, centered Cauchy-Schwarz gives `|C_{f,g,N}(t)| <= sqrt(Var_{omega_N}(f) Var_{omega_N}(g)) r_N^t <= |f_1-f_2||g_1-g_2|/N -> 0`, and equal-time covariances are `pi_{N,1}pi_{N,2}(f_1-f_2)(g_1-g_2)=O(1/N)`, so all limiting correlations factorize. The `Delta_N` bounds follow from `N log((2N+1)/(2N-1)) = 2N atanh(1/(2N)) > 1` and `log(1+2/(2N-1)) < 2/(2N-1)`, giving `Delta_N < 2N/(2N-1)` and limit `1`. The trace computation uses `Z_T = tr(K_N^T) = 1 + r_N^T` and `Z_infinity = 1`. QED

**What this counterexample does and does not refute.**
- It does **not** contradict the inherited Lemma 2 or the literal abstract spectral conclusion `spec(H) intersect (0,c) = empty`: on the trivial one-dimensional theory `spec(H)={0}`, so the intersection is empty. That is precisely why the literal spectral statement is too weak for Clay.
- It **does** refute the Clay-bridge reading that `(E-OS)+(UG-W)` alone yields a nontrivial massive theory, and proves that `(NT)` cannot be dropped from Theorem 1. It also shows that adding the one-box trace bound does not supply `(NT)`.
- It is a 0+1D finite-state rational transfer model, not actual 4D SU(2) Wilson. It can be embedded as a spatial product into an abstract 4D reflection-positive lattice model (preserving the gap and trivial limit), but it remains far from the actual Wilson Gibbs measure. Finite-volume nondegeneracy `Var_{omega_N}(f)>0` at each `N` is true here (`Var=1/N-1/N^2>0`) but vanishes in the limit; this is exactly why `(NT-W)` needs a uniform positive lower bound.

---

## 7. Theorem 3 (nontrivial companion family with the same gap; PROVED, model class)

For every `N >= 1` set `p_N=q_N=1/(2N+1)` and `K_N^{nt}=[[1-p_N,p_N],[p_N,1-p_N]]`, with `pi=(1/2,1/2)`. Then `K_N^{nt}` is symmetric, strictly positive, stochastic, positive semidefinite, with eigenvalues `1` and `r_N=(2N-1)/(2N+1)`: the **same trace and determinant** (hence the same eigenvalues and rescaled gap `Delta_N`) as in Theorem 2. For `f=1_{state 1}`, `Var=1/4` and `C_{f,N}(t)=(1/4) r_N^t`. At physical time `t_N/N -> tau`,

```
C_{f,N}(t_N) = (1/4) exp(-Delta_N (t_N/N)) -> (1/4) e^{-tau} != 0,
```

so the limit state is nontrivial (`Var=1/4`), and its OS reconstruction has mass gap exactly `1`. This family satisfies `(E-OS)_sub`, `(UG-W)_sub(1)`, and `(NT)`, so Theorem 1 applies with `c=1`. The pair of Theorems 2 and 3 shows that the spectral data (eigenvalues/gap) alone do not determine nontriviality of the scaling limit; the eigenvector/stationary distribution (the Perron weight) does. Exact rational checks: at `N=100`, `r_100^100=0.367876...`, `C_100(100)=0.091969...` for the nontrivial family versus `0.003642...` for the trivial family.

---

## 8. Inherited-claims and constant audit

Replay of the inherited check script: `SUMMARY PASS=26 FAIL=0`. No error was found in the inherited constants or in Lemma 1, Lemma 2, or the five quantifier obstructions. The audit found one missing hypothesis in the Clay bridge, recorded as an erratum/clarification:

| Inherited item | Status after audit | Evidence |
|---|---|---|
| Lemma 1 finite-volume exponential clustering, constant `||f||_infinity ||g||_infinity` | `PROVED`; sharpened diagonal form `C_f(t)<=lambda_1^t Var(f)<=exp(-gamma t)||f||_infinity^2` | Lemma A; checks B2 |
| Lemma 2 Laplace-gap spectral lemma | `PROVED`; sharpened to `P_{[0,c)}=|Omega><Omega|` (vacuum uniqueness) and separate `(NT)` clause | Lemma B; checks D1-D3 |
| Theorem 1 abstract conclusion `spec(H) intersect (0,c)=empty` | `PROVED` as spectral statement; Clay-bridge reading without `(NT)` is false (trivial limit satisfies hypotheses) | Theorem 2; checks C1-C5 |
| Theorem 2 Q1-Q6 quantifier obstructions | `PROVED` / `COUNTEREXAMPLE`; unchanged; Q4 one-box trace gives only `E_1 >= (N/T)a_* >= a_*/s`; additionally cannot supply `(NT)` | checks A7-A7b, C4; Theorem 2(4) |
| `c=1/8192=2^-13`, `delta=e^c-1`, `a_*=log(1/delta)`, `epsilon_c=log(1+delta^2)` | exact/re-derived, no discrepancy | checks A1-A4 |
| `g'(u)=2(2-e^u)/(1+(e^u-1)^2)` monotonicity erratum (increasing only to `ln 2`, `g'(1)<0`) | reconfirmed, not load-bearing | checks A5 |
| `2c=1/4096 > 1/4097`, gap `1/16781312` | exact | checks A6 |
| `beta_c=0.00183686636...` fixed-coupling threshold | quoted inherited only, not used in any proof/certificate | report note |

**Certified computation.** `checks.py` is deterministic, pure Python 3 standard library, reads no files, uses no network, exact `Fraction` arithmetic, and certified rational interval bounds for `log` and `exp` (atanh and Taylor series with explicit tails). Result: **`SUMMARY PASS=27 FAIL=0`**. Sections: A constants/inequalities (10 checks), B spectral identity/Poincare/nontrivial family (8), C trivial family/gap/trace bound/companion (9), D Laplace/zero-mode tests (3). Replay: `python3 checks.py`.

---

## 9. Precise failing lemma(s) for actual 4D SU(2) Wilson (OPEN)

After the repair, the shortest constructive-QFT chain for actual Wilson has three named open inputs, all actual-Wilson statements:

1. **`(E-OS)_sub`** (existence side, `OPEN`): there exists a sequence `N_k -> infinity`, `s_k -> infinity` and a nontrivial OS-admissible reflection-positive scaling-limit state `omega` on the local algebra of bounded gauge-invariant Wilson observables. This includes tightness, continuum limit of all Euclidean correlations at physical separations, Euclidean invariance/covariance, regularity, and OS reconstruction; no external existence-only claim is imported as checked.
2. **`(UG-W)_sub(c)`** (mass-gap analytic wall, `OPEN`): there exist `c>0` and a sequence `(N_k,s_k)` with `N_k,s_k -> infinity` along which the principal-tuning Wilson transfer gaps satisfy
   `Delta_k = N_k (-log(lambda_{1,k}/lambda_{0,k})) >= c` eventually. Equivalently by Lemma A, for all large `k` and all bounded local real gauge-invariant `f`,
   `C_{f,k}(1) <= exp(-c/N_k) Var_{omega_k}(f)`, or `gamma_k >= c/N_k`.
   This one-step Poincare inequality is the exact rescaled form of the failing lemma; it is weaker than all-boxes uniformity and stronger than any fixed-box or fixed-coupling estimate.
3. **`(NT-W)`** (nondegeneracy, `OPEN`): there exist a bounded local real gauge-invariant `f` and `v>0` such that `Var_{omega_k}(f) >= v` eventually along the same sequence. Pointwise finite-volume positivity `Var_{omega_k}(f)>0` for each `k` is not enough (Theorem 2 has `Var=1/N>0` at each finite `N` yet `Var->0`). This is logically independent of 1+2 by Theorem 2; it is implied, for example, by a uniform lower bound on the variance/susceptibility of a local gauge-invariant observable.

**Theorem 1 conclusion:** `(1) + (2) + (3) =>` nontrivial OS theory with unique vacuum and mass gap at least `c` (conditional on standard OS/Wightman reconstruction). **Actual 4D SU(2) Wilson mass gap and Clay remain `OPEN`**: none of (1)-(3) is proved here, and none is known from the verified external inputs.

**Revised proof chain.**

| Step | Statement | Status |
|---|---|---|
| L0 | Finite-volume 4D SU(2) Wilson Gibbs measure and positive reflection-positive transfer operator exist for each finite box and `beta>0` | standard finite-volume construction (not re-proved; finite boxes only) |
| L1 | Finite-volume transfer eigenvalues `1=lambda_0>lambda_1>=...>=0`; `gamma_k=-log lambda_{1,k}>0`; `Delta_k=N_k gamma_k` | standard finite-volume Perron-Frobenius/transfer representation |
| L2 | Lemma A: spectral-variance identity, autocorrelation bound, exact one-step Poincare equivalence | `PROVED` (abstract) |
| L3 | `(E-OS)_sub`: subsequential nontrivial OS-admissible scaling-limit state | `OPEN` (actual Wilson) |
| L4 | `(UG-W)_sub(c)`: subsequential rescaled gap `Delta_k>=c` / uniform one-step Poincare | `OPEN` (actual Wilson; precise failing analytic lemma) |
| L5 | `(NT-W)`: uniform positive local variance along the sequence | `OPEN` (actual Wilson; independent of L3+L4 by Theorem 2) |
| L6 | Lemma B: exponential diagonal decay at rate `c` gives rank-one vacuum and excited spectrum in `[c,infinity)`; `(NT)` gives nontriviality | `PROVED` (abstract) |
| L7 | OS/Wightman reconstruction yields a nontrivial 4D SU(2) quantum Yang-Mills theory with mass gap `>=c` | `PROVED-CONDITIONAL` on L3+L4+L5 plus standard OS reconstruction |

**What would close or refute the lane.**
- A proof of (1)+(2)+(3) for actual Wilson closes the constructive-QFT lane via Theorem 1.
- Proving (2) along a sequence but finding the limit trivial (variance to zero) does not yield a mass gap; Theorem 2 shows this is a real logical possibility, so any proof of `(UG-W)_sub` must be paired with a nontriviality/variance lower bound (3) or a pure-phase/unique-state argument.
- An actual-Wilson construction violating `(UG-W)_sub` along every nontrivial scaling sequence would refute the rescaled-gap mechanism; no such actual-Wilson counterexample is known or constructed here. All counterexamples in this report are finite-state rational transfer families, not actual Wilson.

---

## 10. Adversarial self-audit and limitations

1. **Actual Wilson vs model class.** Lemma A and Lemma B are abstract operator/OS theorems. Theorem 1 is abstract conditional; Theorem 2 and Theorem 3 are 0+1D finite-state rational transfer models. None is a 4D SU(2) Wilson existence, uniqueness, continuum, or mass-gap theorem. The only actual-Wilson content is the named open list in Sec. 9 and the exact finite-volume definitions.
2. **What is new relative to the inherited blueprint.** (i) The exact finite-volume spectral-variance identity and exact one-step Poincare equivalence for `(UG-W)_sub`; (ii) the sharpened Lemma B isolating `P_{[0,c)}=|Omega><Omega|` and the separate nontriviality clause; (iii) the repaired subsequential theorem with `(NT)`; (iv) the exact rational trivial-limit family sharing eigenvalues/gap with a nontrivial family and satisfying the one-box trace bound, proving `(NT)` cannot be dropped; (v) independent re-derivation and certification of all inherited constants.
3. **Why Theorem 2 is not an erratum to Lemma 2.** Lemma 2's spectral conclusion is true on the trivial state (`spec(H)={0}`). The defect is only in the Clay-bridge interpretation that absence of spectrum in `(0,c)` without nontriviality is a mass-gap QFT. We label this a missing hypothesis, not a false lemma.
4. **OS reconstruction assumptions.** We rely on standard Osterwalder-Schrader reconstruction (cyclic vacuum, positive transfer operator, self-adjoint Hamiltonian, spectral theorem) and do not reprove the general OS reconstruction theorem. The nontrivial OS axioms (Euclidean invariance, regularity, reflection positivity, etc.) are bundled into `(E-OS)_sub`(c). If a consumer uses a weaker form of `(E-OS)_sub`, the missing OS clauses must be restored before applying Theorem 1.
5. **Density/cyclicity.** Lemma A(4) and Lemma B use that vectors `f Omega` for bounded local real observables are dense in the Hilbert space (equivalently dense in `Omega^{perp}` after centering). This is standard for OS reconstruction with a cyclic vacuum and a positive Perron vector (multiplication by bounded functions is dense in `L^2` and `Omega>0` a.e.). A consumer with an unusual state/algebra must verify this explicitly.

---

## 11. Files and reproducibility

- `checks.py`: deterministic exact rational checks, `SUMMARY PASS=27 FAIL=0` (replay `python3 checks.py`).
- This report is the public mathematical report; scope labels keep actual 4D SU(2) Wilson and the Clay statement `OPEN`.

**Final status line.** Lemma A (`PROVED` abstract); Lemma B (`PROVED` abstract); Theorem 1 (`PROVED` abstract, `PROVED-CONDITIONAL` for actual Wilson on `(E-OS)_sub+(UG-W)_sub(c)+(NT)`); Theorem 2 (`COUNTEREXAMPLE`, finite-state rational transfer class); Theorem 3 (`PROVED`, finite-state rational transfer class); inherited audit (`PROVED` certified, 27/0); actual 4D SU(2) Wilson failing hypotheses `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT-W)` all `OPEN`; actual 4D SU(2) Wilson / Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
