# Repaired Cutoff-Scaling Chain for Constructive Yang-Mills Mass-Gap Proofs: Nontriviality Obstruction and Subsequential Sharpness

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Lemma 1: finite-volume transfer gap gives exponential temporal clustering with constant `||f||_infty ||g||_infty` and exponent `Delta_{N,s} tau` | `PROVED` | any reflection-positive, positivity-improving self-adjoint transfer operator with normalized simple Perron eigenvalue `1` and gap `gamma=-log r_1` | Sec. 2 |
| Lemma 2: discrete-time Laplace/OS spectral lemma; exponential decay at integer times at rate `m` forces OS Hamiltonian spectrum in `(0,m)` to be empty | `PROVED` | positive finite spectral measure on `[0,infty)` with integer-time exponential bound | Sec. 2 |
| Integer-time repair: integer physical times `tau=j` give exact lattice separations `t=jN_k` for every `N_k`, eliminating rational-time continuity and floor clauses | `PROVED` | any scaling sequence with integer `N_k` | Sec. 2 |
| Repaired cutoff-scaling gap theorem: `(SL)+(UG-W)_sub+(NT)` imply simple zero eigenvalue, `spec(H) cap (0,c)=empty`, and nonzero spectrum `>=c` | `PROVED` (abstract theorem); `PROVED-CONDITIONAL` for Clay closure on the three actual-Wilson inputs | abstract reflection-positive transfer/OS families; not an actual-Wilson estimate | Sec. 3 |
| Nontriviality obstruction: exact rational symmetric strictly positive `2x2` matrices `T_N` with `Delta_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)]` for all `N`, tensor powers `T_{N,s}`, scaling limit `delta_{all+}` with `Var=0` and `H=0` | `COUNTEREXAMPLE` (abstract rational-transfer class, exact) to `(E-OS)+(U1) => nontrivial massive QFT` without `(NT)` | 0+1 / 1+1D rational transfer family; not 4D SU(2) Wilson | Sec. 4.1; checks.py B |
| Same-spectrum nontrivial contrast `T'_N` with identical eigenvalues `1,r_N` and gap, Perron vector `(1,1)/sqrt(2)`, `Var=1`, correlation `r_N^{jN} -> e^{-j}` | `PROVED` (exact rational) | same rational-transfer model class | Sec. 4.2; checks.py C |
| Subsequential sharpness: all-boxes uniform gap bound can be weakened to a bound along the scaling sequence; exact rational family with diagonal `Delta_{k,k}>1` and off-diagonal `s=2k`, `Delta_{k,2k}<=k/(4k^2-1)->0` | `PROVED` theorem; `COUNTEREXAMPLE` to necessity of all-boxes bound | abstract rational-transfer class | Sec. 4.3; checks.py D |
| Certified pure-stdlib exact rational checks | `PROVED` (certified computation) | exact `Fraction` plus certified rational `log/exp` interval bounds; deterministic, no file reads, no network | checks.py; `SUMMARY PASS=49 FAIL=0` |
| Precise failing lemmas for actual 4D SU(2) Wilson: `(SL)` scaling limit, `(UG-W)_sub` rescaled gap along the scaling sequence, `(NT)` nonzero limit variance | `OPEN` | actual 4D SU(2) Wilson lattice gauge theory | Sec. 5 |
| Full Clay statement (existence + mass gap for 4D SU(2) Yang-Mills) | `OPEN` | actual target | no actual-Wilson proof or counterexample claimed |

- **Constants:** `c_trace=1/8192=2^-13`; `2c_trace-1/4097=1/16781312`; `delta=e^{c_trace}-1 in [1.2207776e-4,1.22078e-4]`; `a_*=log(1/delta) in (9.0108,9.0109)`; `epsilon_c=log(1+delta^2) in (1.49e-8,1.491e-8)`; scaling family `r_N=(2N-1)/(2N+1)`, `p_N=1/(2N+1)`, `Delta_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)] -> 1`; visible-family variance `V_N=4N^2/(N^2+1)^2 <= 4/N^2 -> 0`; balanced-family correlation `r_N^{jN} -> e^{-j}`; off-diagonal family `Delta_{N,2N} <= N/(4N^2-1) -> 0`.
- **One-line public summary:** Independent re-derivation shows the constructive-QFT mass-gap chain needs an explicit nontriviality hypothesis: without it, exact rational transfer matrices with rescaled gaps `>1` converge to the trivial vacuum; adding nonzero limit variance and using only a subsequential gap bound yields a repaired theorem with exact constants and three precisely named open Wilson inputs.
- **Opening exploited:** prior cutoff-scaling blueprint (`(E-OS)+(UG-W)` conditional, Lemmas 1-2, five killed weaker quantifiers), its continuity clarification, the independent referee pass, the consumer contract keeping every actual-Wilson input OPEN, the constant/erratum ledger, and exact rational transfer-matrix counterexample methodology.
- **Result:** proved a repaired conditional theorem; refuted the dropped-nontriviality claim with an exact rational family; exhibited a same-spectrum nontrivial contrast; sharpened the all-boxes gap quantifier to a subsequential one with an exact counterexample; repaired the time-continuity step; certified 49 exact checks.
- **Ledger status change:** the constructive-QFT proof lane moves from the prior `(E-OS)+(UG-W)` blueprint (missing nontriviality and over-strong all-boxes quantifier) to the shortest repaired chain `(SL)+(UG-W)_sub+(NT)`, with `(NT)` proved independent and necessary by an exact rational counterexample and all three actual-Wilson inputs explicitly `OPEN`.

---

## 1. Verdict and what changed

**Actual 4D SU(2) Wilson existence, mass gap and Clay remain `OPEN`.** Nothing below is an actual 4D Wilson continuum theorem or an actual-Wilson counterexample; all counterexamples are exact rational transfer-matrix families in an abstract reflection-positive model class.

The prior blueprint reduced the constructive-QFT mass-gap chain to `(E-OS)+(UG-W)`. Independent adversarial re-derivation finds two defects and proves a repaired theorem:

1. **Missing nontriviality hypothesis (new obstruction).** `(E-OS)+(UG-W)` does not imply a nontrivial massive QFT. The proof only gives `spec(H) cap (0,c)=empty`, which is vacuously true for the trivial state (`1`-dimensional GNS Hilbert space, `H=0`). We construct an exact rational symmetric strictly positive transfer family `T_N` (and its spatial tensor powers) such that:
   - `T_N` has eigenvalues `1` and `r_N=(2N-1)/(2N+1)`, so `gamma_N=-log r_N` and `Delta_{N,s}=N gamma_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)]` for every `N` and `s`, i.e. even the all-boxes uniform bound holds with `c=1`;
   - the unique Perron eigenvector is `(N,1)/sqrt(N^2+1) -> (1,0)`, so the scaling limit along any sequence is the pure character `delta_{all+}` (all spins `+`), with `Var=0` for every local observable and `H=0`.
   Hence the nontriviality assumption `(NT)` cannot be dropped.
2. **Quantifier over-strength (sharpening).** The theorem only needs the rescaled gap bound along the same scaling sequence where the limit state is taken; all-boxes uniformity is not necessary. We prove the theorem with `(UG-W)_sub` and give an exact rational family that satisfies `(SL)+(UG-W)_sub+(NT)` while violating all-boxes uniformity (diagonal `Delta_{k,k}>1`, off-diagonal `s=2k` with `Delta_{k,2k}<=k/(4k^2-1)->0`).
3. **Time-continuity repair.** Evaluating the finite-volume bound at **integer physical times** `tau=j` uses lattice separation `t=jN_k`, always integral for every `N_k`; passing to the limit along `(SL)` gives the exponential bound at all integers `j>=1`, exactly the sequence needed by the Laplace/OS spectral lemma. No strong-continuity, floor or nearest-lattice-time clause is needed.
4. **Repaired theorem.** Under `(SL)` (scaling-limit convergence), `(UG-W)_sub` (`liminf_k Delta_{N_k,s_k}>=c>0`) and `(NT)` (some bounded local gauge-invariant `f` has `Var_omega(f)>0`), the OS Hamiltonian has simple zero eigenvalue and no spectrum in `(0,c)`, and its nonzero spectrum is nonempty with bottom `>=c`. For actual Wilson the three inputs `(SL)`, `(UG-W)_sub`, `(NT)` remain `OPEN`.

## 2. Independent from-scratch proof chain

On a finite 4D lattice torus with spatial side `2T_N`, `T_N=floor(N s)`, `N` slices per unit physical length (`a_N=1/N`), link variables in `SU(2)`, Wilson weight `w_beta(U)=exp((beta/2) sum_P chi_{1/2}(U_P))` with real `beta>0` and `chi_{1/2}(U)=tr_fund(U)`, the normalized finite product Haar measure is a probability measure. The transfer operator `T_{N,s}` between time slices, restricted to gauge-invariant spatial wavefunctions and normalized by its top eigenvalue, is self-adjoint, reflection-positive and positivity-improving; it has simple Perron eigenvalue `1`, ordered eigenvalues `1=r_0>=r_1>=...`, and gap `gamma_{N,s}:=-log r_1>0`, `Delta_{N,s}:=N gamma_{N,s}`.

**Lemma 1 (`PROVED`).** For bounded gauge-invariant local `f,g` separated by `t in Z_{>=0}` lattice steps,

    |<f(0)g(t)>_{N,s} - <f>_{N,s}<g>_{N,s}| <= ||f||_infty ||g||_infty r_1^t
                                                 = ||f||_infty ||g||_infty exp(-Delta_{N,s} tau),

where `tau=t/N` is the physical separation.

*Proof.* Let `P_0=|Omega><Omega|` be the Perron projection onto the normalized top eigenvector and `P_perp=I-P_0`. The transfer representation and self-adjointness give

    <f(0)g(t)>_{N,s} - <f>_{N,s}<g>_{N,s}
      = <P_perp f Omega, T_{N,s}^t P_perp g Omega>.

On `P_perp`, `T_{N,s}` has operator norm `r_1`. Cauchy-Schwarz and `||P_perp||<=1` give `||f Omega|| ||g Omega|| r_1^t <= ||f||_infty ||g||_infty r_1^t`. Substituting `r_1=e^{-gamma_{N,s}}`, `t=N tau` completes the proof. No volume factor enters. ∎

**Lemma 2 (`PROVED`, discrete-time form).** Let `mu` be a finite positive Borel measure on `[0,infty)` such that for some `m>0`, `C>=0`, `int_{[0,infty)} e^{-t E} dmu(E) <= C e^{-m t}` for every integer `t>=1`. Then `mu([0,E_0])=0` for every `0<=E_0<m`; taking `E_0 -> m` gives `mu([0,m))=0`.

*Proof.* For `0<=E_0<m` and integer `t>=1`, `e^{-tE}>=e^{-tE_0}` on `[0,E_0]`, so `e^{-E_0 t} mu([0,E_0]) <= int_{[0,E_0]} e^{-tE} dmu(E) <= C e^{-m t}`, hence `mu([0,E_0]) <= C e^{-(m-E_0)t} -> 0` as `t -> infty` through integers. Thus `mu([0,E_0])=0`. ∎

**OS consequence.** For a reflection-positive translation-invariant state `omega` with GNS Hilbert space `H_omega`, vacuum `Omega` and OS Hamiltonian `H_omega>=0`, every centered local `f_0=f-omega(f)` has a positive finite spectral measure `mu_f` with `<f_0 Omega, e^{-t H_omega} f_0 Omega> = int e^{-tE} dmu_f(E)` for integers `t>=0`. If the diagonal bound `|omega(f^* tau_t f)-omega(f^*)omega(f)| <= C_f e^{-m t}` holds for all integers `t>=1` and all `f` in a dense subspace of local observables, then `mu_f({0})=0` for centered `f`, so `Omega` is a simple vacuum eigenvalue, and `mu_f([0,m))=0` for all centered `f`; density gives `P_{[0,m)}(H_omega)=0`.

**Integer-time repair (`PROVED`).** The prior blueprint evaluated the bound at rational physical times and had to address whether `tau N_k` is integral and whether `omega(f tau_{t_k/N_k} g)` converges as `t_k/N_k -> tau`. This is unnecessary: fix an integer `j>=1` and set physical time `tau=j`. For every `N_k`, the lattice separation is `t_k=j N_k in Z` exactly. Lemma 1 gives

    |<f(0)g(j N_k)>_{N_k,s_k} - <f>_{N_k,s_k}<g>_{N_k,s_k}| <= ||f||_infty ||g||_infty e^{-Delta_k j},

with `Delta_k:=Delta_{N_k,s_k}`. Thus the only convergence needed is along exact lattice separations `jN_k`, which is precisely `(SL)` below. No floor, no rational approximation, no strong-continuity clause is required.

## 3. Repaired cutoff-scaling gap theorem

**Setup.** Let `{T_{N,s}}` be a family of self-adjoint reflection-positive, positivity-improving transfer operators with normalized simple Perron eigenvalue `1`, second eigenvalue `r_{N,s} in [0,1)`, gap `gamma_{N,s}=-log r_{N,s}`, and rescaled gap `Delta_{N,s}=N gamma_{N,s}`.

**Hypotheses.**

- **(SL) Scaling-limit convergence.** There exist a sequence `(N_k,s_k)` with `N_k->infty`, `s_k->infty`, and a reflection-positive, translation-invariant state `omega` on the local gauge-invariant algebra such that for all bounded local gauge-invariant `f,g` and all integers `j>=0`, `lim_{k->infty} <f(0)g(j N_k)>_{N_k,s_k} = omega(f tau_j g)`. (The earlier `(E-OS)` plus convergence at all scaled lattice times implies `(SL)`.)
- **(UG-W)_sub Subsequential rescaled gap.** There is `c>0` with `liminf_{k->infty} Delta_{N_k,s_k} >= c`.
- **(NT) Nontriviality.** There exists a bounded local gauge-invariant `f` with `Var_omega(f) := omega(|f|^2)-|omega(f)|^2 > 0`.

**Theorem (`PROVED`, abstract transfer/OS class).** Under `(SL)`, `(UG-W)_sub`, `(NT)`:

1. Exponential clustering: for all bounded local gauge-invariant `f,g` and all integers `j>=0`, `|omega(f tau_j g)-omega(f)omega(g)| <= ||f||_infty ||g||_infty e^{-c j}`.
2. The OS reconstruction of `omega` has a simple vacuum eigenvalue `0`, `spec(H_omega) cap (0,c)=empty`, and by `(NT)` the GNS Hilbert space contains a nonzero vector orthogonal to `Omega` (so `H_omega` is not identically zero): the theory is nontrivial with mass gap at least `c`.

*Proof.* Fix bounded local `f,g` and integer `j>=0`. For each `k`, Lemma 1 applied to `T_{N_k,s_k}` at lattice time `t=jN_k` gives

    |<f(0)g(jN_k)>_{N_k,s_k} - <f>_{N_k,s_k}<g>_{N_k,s_k}|
       <= ||f||_infty ||g||_infty exp(-Delta_{N_k,s_k} j).

Since `liminf Delta_{N_k,s_k}>=c`, taking `k->infty` gives `limsup exp(-Delta_{N_k,s_k} j) <= e^{-c j}`; `(SL)` passes the left side to `omega(f tau_j g)-omega(f)omega(g)`, proving (1). Set `g=f^*` and center `f_0=f-omega(f)`: then `|<f_0 Omega, e^{-j H_omega} f_0 Omega>| = |omega(f_0^* tau_j f_0)| <= C_f e^{-c j}` for all integers `j>=1`. Lemma 2 with `m=c` gives `mu_f([0,c))=0` for centered `f`, so `P_{[0,c)}(H_omega)=0` for all local observables and by density on `H_omega`. In particular `mu_f({0})=0` for every centered `f`, so `P_0=|Omega><Omega|` and the zero eigenvalue is simple. By `(NT)` choose `f` with `Var_omega(f)>0`; then `f_0=f-omega(f)` satisfies `||f_0 Omega||^2=Var_omega(f)>0` and `f_0 Omega perp Omega`, so `H_omega` has nonzero spectrum, and by (2) its bottom is `>=c`. ∎

**Scope.** This is an abstract reflection-positive transfer/OS theorem; it is not an actual 4D SU(2) Wilson estimate. For actual Wilson, `(SL)`, `(UG-W)_sub` and `(NT)` are the three named open analytic inputs.

## 4. Sharpness: hypotheses are independent or cannot be dropped

### 4.1 Nontriviality counterexample (`COUNTEREXAMPLE`, exact rational)

For `N>=1` put `r_N := (2N-1)/(2N+1) in (0,1)`, `u_0 := (N,1)`, `u_1 := (-1,N)`,

    T_N := (u_0 u_0^T + r_N u_1 u_1^T)/(N^2+1)
         = 1/(N^2+1) [[ N^2+r_N, N(1-r_N) ], [ N(1-r_N), 1+N^2 r_N ]].

Exact rational identities: `T_N` is symmetric with all four entries strictly positive; `u_0,u_1` are orthogonal and both have squared norm `N^2+1`; `T_N u_0=u_0` and `T_N u_1=r_N u_1`; hence eigenvalues `1` and `r_N`, simple Perron eigenvalue `1`, gap `gamma_N=-log r_N`, and `Delta_N=N gamma_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)]`. For every spatial size `s>=1`, the tensor power `T_{N,s}:=T_N^{tensor s}` is symmetric, strictly positive, reflection-positive and positivity-improving, has simple Perron eigenvalue `1`, and second eigenvalue `r_N` (eigenvalues are `r_N^a`, `a=0,...,s`; second largest is `r_N`). Therefore `Delta_{N,s}=Delta_N in (1,2N/(2N-1)]` for all `N,s`, so even all-boxes uniformity holds with `c=1`.

The Gibbs chain on a spatial ring of `s` sites with transfer matrix `T_{N,s}` is a product over sites of the 2-state chain with transfer `T_N`. Its stationary one-site marginal is `P(+)=N^2/(N^2+1) -> 1`. For `sigma=diag(1,-1)`, the mean is `(N^2-1)/(N^2+1)` and the exact centered time correlation is

    C_N(t) = <sigma(0)sigma(t)>_{N,s} - <sigma>^2
           = r_N^t * (4N^2/(N^2+1)^2)   for every t>=0,

with variance `V_N=C_N(0)=4N^2/(N^2+1)^2 <= 4/N^2 -> 0`. Indeed `T_N^t = (u_0u_0^T + r_N^t u_1u_1^T)/(N^2+1)` and `u_0^T sigma u_1=-2N`.

**Limit state.** For any fixed finite set of spatial sites and times, the joint distribution of the spins converges as `N->infty` to the point mass on `sigma=+1` everywhere. Spatially distinct sites are independent; at one site the marginal is `(N^2/(N^2+1), 1/(N^2+1)) -> (1,0)`; centered time correlations are `<=4/N^2` uniformly in `t>=0`; expanding any finite product of spin variables and applying the Markov property gives expectation `->1`. Hence `(SL)` holds along any sequence `(N_k,s_k)` with `N_k->infty`, with `omega(f)=f(all +)`. This state is a character: `Var_omega(f)=0` for every `f`, its GNS Hilbert space is one-dimensional, and `H_omega=0`. Thus `(SL)+(UG-W)` (even all-boxes uniformity) hold while `(NT)` fails and the reconstructed theory is trivial.

### 4.2 Same-spectrum nontrivial contrast (`PROVED`, exact rational)

For `N>=1` put `T'_N := (1/2) [[1+r_N, 1-r_N], [1-r_N, 1+r_N]]`. It is symmetric stochastic with eigenvalues `1` and `r_N` (same `r_N`, same gap `Delta_N`), Perron vector `(1,1)/sqrt(2)`. For `sigma=diag(1,-1)`, `omega_N(sigma)=0`, `Var(sigma)=1`, and the centered correlation is exactly `r_N^t`. At physical integer time `j`, `t=jN`, so `C_N(jN)=r_N^{jN}` and since `N log(1/r_N)=Delta_N -> 1`, `r_N^{jN} -> e^{-j}`. Its scaling limit is a nontrivial two-state system with mass gap `1` and `Var=1`, satisfying `(SL)+(UG-W)_sub+(NT)`. The pair `(T_N,T'_N)` has identical eigenvalues and rescaled gaps but opposite limit behavior; the discriminator is exactly Perron-vector visibility / `(NT)`.

### 4.3 Subsequential quantifier sharpness (`PROVED` + exact counterexample)

For `(N,s)` define `r_{N,s}:=r_N` if `s=N`, and `r_{N,s}:=(2Ns-1)/(2Ns)=1-1/(2Ns)` otherwise. Let `T_{N,s}:=T(r_{N,s})^{tensor s}`, where `T(r)=[[1-p,p],[p,1-p]]` with `p=(1-r)/2` is symmetric stochastic with Perron vector `(1,1)/sqrt(2)` and eigenvalues `1,r`. Then `T_{N,s}` has gap `-log r_{N,s}` and `Delta_{N,s}=N(-log r_{N,s})`.

- Along the diagonal sequence `(N_k,s_k)=(k,k)`: `r_{k,k}=r_k=(2k-1)/(2k+1)`, `Delta_{k,k}>1` for all `k` (checked for `k=1..120`), Perron vector equal mixture, time correlation `r_k^{j k} -> e^{-j}`, `Var=1`. So `(SL)` holds along the diagonal with nontrivial limit and gap `>=1`; `(UG-W)_sub` holds with `c=1`.
- Along `s=2N`: `r_{N,2N}=1-1/(4N^2)`, and for `0<x<1`, `-log(1-x)<=x/(1-x)` gives

      Delta_{N,2N} <= N * (1/(4N^2))/(1-1/(4N^2)) = N/(4N^2-1) -> 0.

  In particular `Delta_{26,52}<1/100` and `Delta_{100,200}<1/100`. All-boxes uniformity fails for every `c>0`.

This shows the exact optimal gap hypothesis for the repaired theorem is `(UG-W)_sub` along the `(SL)` sequence, not all-boxes uniformity.

## 5. Precise failing lemmas for actual 4D SU(2) Wilson (`OPEN`)

For actual 4D SU(2) Wilson on principal boxes (`a_N=1/N`, spatial side `2T_N`, `T_N=floor(Ns)`, principal weak-coupling tuning `beta_N`), the shortest complete from-scratch chain is:

| Step | Statement | Status |
|---|---|---|
| L0 | Finite-volume Wilson Gibbs measure exists for every `beta>0`; reflection positivity and positivity improving hold | `PROVED` (standard finite measure/transfer input) |
| L1 | Normalized Wilson transfer operator has simple Perron eigenvalue `1` and gap `gamma_{N,s}=-log r_1>0` | `PROVED` (Perron-Frobenius, finite box) |
| L2 | Physical energies `E_j=-N log r_j`; rescaled bottom gap `Delta_{N,s}=N gamma_{N,s}` | `PROVED` |
| L3 | Lemma 1: finite-box gap gives exponential clustering with constant `||f||_infty ||g||_infty` at lattice times | `PROVED` |
| L4 | `(SL)`: scaling-limit convergence along a sequence `(N_k,s_k)`, `N_k,s_k->infty`, to a reflection-positive translation-invariant state `omega` | `OPEN` (existence side) |
| L5 | `(UG-W)_sub`: `liminf_k Delta_{N_k,s_k} >= c>0` along that sequence | `OPEN` (mass-gap analytic wall) |
| L6 | `(NT)`: some bounded local gauge-invariant `f` has `Var_omega(f)>0` | `OPEN` (non-degeneracy of continuum limit) |
| L7 | Lemma 2 + Theorem: OS Hamiltonian has simple zero and nonzero spectrum in `[c,infty)`; nontrivial massive theory | `PROVED-CONDITIONAL` on `(SL)+(UG-W)_sub+(NT)` |

**Precise named failing lemmas (actual Wilson):**

- **(SL) Existence/scaling limit.** There exist `N_k,s_k->infty` and a reflection-positive translation-invariant state `omega` with `omega(f tau_j g)=lim_k <f(0)g(jN_k)>_{N_k,s_k}` for all bounded local gauge-invariant `f,g` and integers `j>=0`. `OPEN`.
- **(UG-W)_sub Subsequential rescaled Wilson gap.** `liminf_{k->infty} -N_k log(lambda_1(T_{N_k,s_k}(beta_{N_k}))/lambda_0) >= c > 0`. `OPEN`.
- **(NT) Continuum nondegeneracy.** `sup_f Var_omega(f) > 0` for the limit state `omega` of (SL). `OPEN`. Positivity of every finite-volume variance for nonconstant `f` (the finite Gibbs measure has full support) does not imply `(NT)`: the family in Sec. 4.1 has strictly positive finite-volume weight and variance `V_N>0` for each `N`, yet `V_N->0` and the limit has `Var=0`.

All weaker substitutes (finite-box gap only, lattice-unit gap uniform in the cutoff, fixed-`beta` strong-coupling gap, one-box trace `E_1>=a_*/s`, trace-only spectra) are separated by the prior-wave quantifier counterexamples and independently re-audited here. None implies `(UG-W)_sub` or `(NT)`.

**What would close the lane:** proof of `(SL)+(UG-W)_sub+(NT)` for actual Wilson along a principal tuning (with the separate OS/Wightman regularity assumptions), or a theorem replacing one of these by another sufficient condition. **What would refute the bridge:** an actual-Wilson family satisfying `(SL)+(UG-W)_sub` with `(NT)` false (trivial continuum limit) or a genuine actual-Wilson violation of `(UG-W)_sub`; none is constructed here.

## 6. Inherited-claim and constant audit

- **Prior Lemmas 1 and 2:** independent re-derivations agree; both are `PROVED` and correctly scoped.
- **Prior cutoff-scaling theorem:** the spectral conclusion `spec(H) cap (0,c)=empty` conditional on `(E-OS)+(UG-W)` survives; the proof is simplified using integer physical times, removing the continuity clarification. **New erratum to the prior nontriviality row:** the conclusion "nontrivial 4D SU(2) quantum Yang-Mills theory with mass gap" is not implied without `(NT)`; the exact rational counterexample in Sec. 4.1 satisfies convergence and all-boxes uniformity but has trivial limit (`H=0`, `Var=0`).
- **Inherited constants rechecked:** `c_trace=1/8192`, `2c_trace-1/4097=1/16781312`; `delta=e^{c_trace}-1` bracket; `a_*=log(1/delta) in (9.0108,9.0109)`; `epsilon_c=log(1+delta^2) in (1.49e-8,1.491e-8)`; `g'(1)<0<g'(0)` confirming the inherited monotonicity erratum; `1<Delta_N<=2N/(2N-1)` for `N=1..120` (with `N=1,100,120` explicit brackets). No inherited constant is contradicted.
- **Prior refutation/audit results:** the 4D single-link no-go (15 six-link loops, coefficient `beta^2/8`, local finite-torus scope) and the sharp finite-data boundary theorems are compatible with this report; the dimension off-by-one erratum is irrelevant to this lane. No actual-Wilson overclaim found in the audited prior claims except the missing `(NT)` in the conditional nontriviality row, repaired here.
- **Scope fidelity:** all new counterexamples are exact rational transfer-matrix families (0+1 / 1+1D product-chain model class), explicitly not actual 4D SU(2) Wilson.

## 7. Certified computation (`checks.py`)

`checks.py` is deterministic pure Python 3 standard library, reads no files, uses no network, and uses exact `Fraction` arithmetic plus certified rational `log`/`exp` interval bounds (atanh and Taylor series with explicit geometric tails). It verifies **49 PASS / 0 FAIL**:

- **A (inherited constants, integer-time repair, scaling family):** `c=1/8192`, `2c-1/4097=1/16781312`; `delta` two-sided bracket and `c<delta<c/(1-c)`; `a_*` and `epsilon_c` rational brackets; `g'(1)<0<g'(0)`; non-integrality of `(1/2)*3` versus integrality of `jN` for all integer `j,N`; `1<Delta_N<=2N/(2N-1)` for `N=1..120` and explicit brackets at `N=1,100,120`.
- **B (trivial-limit counterexample):** exact symmetry, positivity, characteristic identities `trace=1+r_N`, `det=r_N`, eigenvectors `u_0,u_1`; marginal and variance `V_N=4N^2/(N^2+1)^2<=4/N^2`; exact correlation formula `r_N^t V_N<=r^t` for `t=0..4`; equal-time marginals tending to `delta_+`; tensor-product gap unchanged.
- **C (same-spectrum contrast):** exact eigenvalues/eigenvectors of `T'_N`; centered correlation `r_N^t`; certified brackets `r_N^{jN}` around `e^{-j}` at `(N,j)=(50,1),(50,2),(100,1)`.
- **D (subsequential sharpness):** diagonal `s=N` is the prior scaling family; off-diagonal `s=2N` bound `Delta_{N,2N}<=N/(4N^2-1)` for `N=1..40`; explicit `<1/100` failures at `N=26,100`; combined diagonal/off-diagonal verdict.
- Final line: `SUMMARY PASS=49 FAIL=0` (exit 0).

Replay: `python3 checks.py`.

## 8. Scope, limitations, adversarial self-audit

1. **No actual Wilson theorem or counterexample.** The repaired theorem is abstract reflection-positive transfer/OS class; the counterexamples are rational `2x2` transfer matrices and their tensor powers. Actual 4D SU(2) Wilson existence, continuum limit and mass gap remain `OPEN`; Clay remains `OPEN`.
2. **Standard ingredients versus new content.** Perron-Frobenius, reflection positivity, OS reconstruction, and the Laplace spectral-support argument are standard. New content: identification and exact refutation of the missing nontriviality hypothesis in the prior blueprint, the integer-time repair of the time-continuity step, the subsequential quantifier sharpening with an exact counterexample, and exact rational certification of all families/constants.
3. **Is `(NT)` really missing?** The prior nontriviality row asserts a "nontrivial" theory from convergence plus a uniform gap; convergence is only to a reflection-positive state and permits the pure character `delta_{all+}`. A trivial vacuum state satisfies the spectral gap condition vacuously. Sec. 4.1 gives a concrete family inside the abstract hypotheses. So `(NT)` is logically independent and necessary for the stated conclusion.
4. **Limits of `(NT)`:** `(NT)` as stated (`sup_f Var_omega(f)>0`) is enough under the theorem because the clustering bound forces centered `f` to have no vacuum component; a nonzero-variance vector is then orthogonal to the vacuum and lives in the nonzero spectrum `>=c`. It is not a claim that finite-volume variance positivity implies limit variance positivity; the counterexample explicitly refutes that.
5. **Quantifier reading of `(SL)`:** `(SL)` is a clean scaling-limit clause along exact lattice times `jN_k`. If one assumes the stronger prior `(E-OS)` with convergence of all Euclidean correlations and strong continuity of OS time translations, `(SL)` follows; the theorem only needs `(SL)`.

**Final status line.** Repaired Theorem (`PROVED`, abstract; `PROVED-CONDITIONAL` on `(SL)+(UG-W)_sub+(NT)`); nontriviality counterexample and subsequential sharpness family (`COUNTEREXAMPLE`, exact rational transfer model class); precise failing lemmas for actual 4D SU(2) Wilson: `(SL)`, `(UG-W)_sub`, `(NT)`, all `OPEN`; actual 4D SU(2) Wilson / Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
