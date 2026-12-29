# Sharp K=4 Trace Boundary, Determinant and Gap Boundaries, and PTE Transfer-Matrix Counterexamples

**Scope.** This note concerns finite-dimensional transfer matrices and finite-volume trace data. All arithmetic is exact rational arithmetic. Nothing here proves or refutes actual 4D SU(2) Wilson lattice gauge theory, its continuum limit, or a mass gap; the Clay problem remains open, and locality-constrained 3D/4D transfer-matrix bootstrap assumptions are not addressed.

## 1. Setup and result summary

For a Hermitian `d×d` transfer matrix `T` with eigenvalues `λ_1≥...≥λ_d≥0`, the periodic time-`n` partition functions are `p_n=Tr(T^n)` and the mass gap is `log(λ_1/λ_2)` when `λ_1>λ_2` (infinite if `λ_2=0`). A strictly positive symmetric matrix is an irreducible nearest-neighbor 1D Boltzmann transfer matrix, so its top eigenvalue is simple by Perron-Frobenius.

By Newton identities, `p_1..p_d` determine a `d×d` Hermitian spectrum; hence equal traces through order `K` with different gaps require `d≥K+1`. Earlier work gave sharp strictly positive rational pairs at `K=1,2,3` (`d=2,3,4`) and explicitly left `K=4` sharpness open. We settle `K=4` at `d=5`, prove the corresponding determinant-aware boundary `d≥K+2`, and show that gap bounds, conditioning bounds, and rank knowledge do not restore finite-trace identifiability.

## 2. Sharp K=4 boundary at d=5=K+1

### 2.1 Ideal PTE(5,4) pair

Take `A_0={0,4,8,16,17}`, `B_0={1,2,10,14,18}`. Exact evaluation gives equal `p_1..p_4=(45,625,9585,153409)` and `p_5(A_0)=2502225`, `p_5(B_0)=2527425`, difference `-25200`. Translating by `+1` gives `A_1={1,5,9,17,18}`, `B_1={2,3,11,15,19}` with
- equal `p_1..p_4 = 50, 720, 11600, 195684`;
- `p_5=3371600` vs `3396800`, difference **`-25200`**;
- spectra strictly positive and full rank; gaps `log(18/17)` and `log(19/15)`, distinct since `18·15=270<323=19·17`.

**Credit.** The integer identity `[0,4,8,16,17] =_4 [1,2,10,14,18]` is listed in Chen Shuwen's Prouhet-Tarry-Escott tables at `https://eslpower.org/TarryPrb.htm` (accessed 2026-12-24). No external code is used; all identities are independently certified below.

### 2.2 Explicit strictly positive rational SPD 5×5 realization

For skew-symmetric integer `S`, the Cayley transform `Q=(I-S)(I+S)^{-1}` is rational orthogonal. With
```
S_A = [[ 0,-3, 0, 0,-3],
       [ 3, 0,-2, 2, 3],
       [ 0, 2, 0,-1, 3],
       [ 0,-2, 1, 0, 3],
       [ 3,-3,-3,-3, 0]]
S_B = [[ 0,-1, 2, 3, 2],
       [ 1, 0,-2,-1, 0],
       [-2, 2, 0, 1, 3],
       [-3, 1,-1, 0, 0],
       [-2, 0,-3, 0, 0]]
```
and `λ_A=(1,5,9,17,18)`, `λ_B=(2,3,11,15,19)`, setting `T=Q diag(λ) Q^T` gives

```
T_A =
 [157837/17689  43440/17689   648/2527  26232/17689    12/2527]
 [ 43440/17689 133389/17689   972/2527  69672/17689    18/2527]
 [   648/2527     972/2527    989/361    1944/2527   1830/361 ]
 [ 26232/17689  69672/17689  1944/2527  258113/17689   36/2527]
 [    12/2527      18/2527   1830/361     36/2527    5850/361 ]

T_B =
 [1059/289  2364/1445  2976/1445  3152/1445  3368/1445]
 [2364/1445 24274/1445  1664/1445  2502/1445   982/1445]
 [2976/1445  1664/1445 14023/1445  6072/1445  1424/1445]
 [3152/1445  2502/1445  6072/1445  7671/1445  3236/1445]
 [3368/1445   982/1445  1424/1445  3236/1445 20987/1445]
```

Both matrices are rational, symmetric, entrywise strictly positive (minima `12/2527` and `982/1445`), and positive definite (all leading principal minors positive). The Cayley matrices are exactly orthogonal, so the spectra are exactly `λ_A,λ_B`. Exact traces are `(50,720,11600,195684,3371600)` and `(50,720,11600,195684,3396800)`, and characteristic polynomials reconstructed from traces match the root polynomials. This gives a sharp `K=4,d=5=K+1` strictly positive rational SPD counterexample. Achievability of `d=K+1` for every `K≥5` remains open (the general ideal PTE existence question).

## 3. Determinant-aware boundary

**Theorem.** Let `T_A,T_B` be Hermitian `d×d` with equal traces `p_1..p_K` and equal determinant. If `K≥d-1`, then `p_1..p_{d-1}` determine `e_1..e_{d-1}` by Newton identities and `e_d=det T` determines the last coefficient, so the characteristic polynomial and spectrum agree. Hence equal traces through `K` with equal determinant and different gaps require **`d≥K+2`**.

Sharp examples:
- `K=1,d=3`: spectra `{1,8,12}` vs `{2,3,16}` have equal sum `21` and equal product `96`, but `p_2=209` vs `269`; gaps `log(3/2)` vs `log(16/3)`, both top eigenvalues simple.
- `K=2,d=4`: spectra `{2,2,11,21}` vs `{1,6,7,22}` have equal `p_1=36`, equal `p_2=570`, equal determinant `924`, but `p_3=10608` vs `11208` (difference `-600`); gaps `log(21/11)` vs `log(22/7)` (distinct since `21·7=147<242=22·11`). Using the Cayley transforms with
  `S_D4A=[[0,3,-2,0],[-3,0,3,1],[2,-3,0,2],[0,-1,-2,0]]` and `S_D4B=[[0,-2,-1,0],[2,0,3,3],[1,-3,0,0],[0,-3,0,0]]`,
  these spectra are realized by strictly positive rational symmetric SPD 4×4 matrices (minimum entries `109/46` and `272/363`; exact trace sequences `(36,570,10608,209154)` and `(36,570,11208,237954)`).

Thus knowing the determinant shifts the sharp threshold by one rather than restoring identifiability.

## 4. Spectral-geometry robustness failures

### 4.1 Arbitrary gap lower bound (known Perron eigenvalue 1)

Take the spectra `{1,1/12,5/12,1/2}` and `{1,1/6,1/4,7/12}`. Let `μ_A=(1/12,5/12,1/2)`, `μ_B=(1/6,1/4,7/12)`; both have sum `1` and sum of squares `31/72`. For `0<ε<1`, set `T(ε)=H_4 diag(1,εμ) H_4^T`, where `H_4` is the symmetric 4×4 Hadamard matrix with entries `±1/2`. The top eigenvector is `(1/2,1/2,1/2,1/2)`, so the top rank-one term is `J_4/4` and the perturbation has magnitude `<1/4`: both matrices are rational, symmetric, entrywise strictly positive, and doubly stochastic. Their traces match at `p_1=1+ε` and `p_2=1+ε²·31/72`, differ at `p_3`, and gaps are `log(2/ε)` and `log(12/(7ε))`. Given any `m_0>0`, choosing `ε≤2e^{-m_0}` makes both gaps at least `m_0`. No uniform gap lower bound, even with known Perron eigenvalue `1` and stochastic normalization, restores identifiability; the boundary stays `d≥K+2`.

### 4.2 Arbitrary gap upper bound and condition number

For any `c≥0`, shifting the 5×5 pair by `cI` preserves symmetry, strict positivity, equal `p_1..p_4`, and `p_5` difference `-25200` (because `p_n(T+cI)` is a fixed polynomial in `p_1..p_n(T)`). Gaps become `log((c+18)/(c+17))` and `log((c+19)/(c+15))`, which tend to `0` and are distinct for every `c≥0` since `(c+18)(c+15)<(c+19)(c+17)` (difference `3c+53>0`). Condition numbers `(c+18)/(c+1)` and `(c+19)/(c+2)` tend to `1`. At `c=1000`, both gaps are `<1/100`, both condition numbers `<1.02`, and the exact trace match through `p_4` with `p_5` difference `-25200` persists.

### 4.3 Known rank

If rank `r≤K` is known, Newton identities on the `r` nonzero eigenvalues recover them from `p_1..p_r`; ambiguity requires `r≥K+1`. The shifted 5×5 pair is positive definite with rank `5=K+1`, so full-rank knowledge does not evade the obstruction.

## 5. Certification

The accompanying pure-Python standard-library script `PTE_K4_TRACE_BOUNDARY_CHECKS.py` uses only `fractions.Fraction`, with no file, network, or random access. It verifies all PTE power sums, Cayley orthogonality, explicit matrices, positivity, leading principal minors, characteristic polynomials, traces, mismatches, gaps, determinant-boundary pairs, Hadamard gap-lower-bound pairs at `ε=1/10,1/100,1/1000`, the `cI` shift at `c=1000`, and corruption tests. Its output `PTE_K4_TRACE_BOUNDARY_CHECKS.log` ends with `SUMMARY PASS=61 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
