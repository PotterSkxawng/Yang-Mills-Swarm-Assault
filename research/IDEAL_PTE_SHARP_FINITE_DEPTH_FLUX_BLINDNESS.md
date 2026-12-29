# earlier report - Cavalry Transfer/Toron/Flux: sharp finite-depth flux blindness at ideal rank L+1

## Integrator card

| Field | Content |
|---|---|
| **Campaign / role** | Cavalry Transfer/Toron/Flux (support), Campaign C21 counterexample/obstruction sweep; response to C04 finite-time flux results and C04 transfer proof text. |
| **Ledger item moved** | **C21-L5** primary (attack principal-box/toron/transfer/flux lemmas with exact finite-box and toy counterexamples): finite-depth flux-sector gap-ordering blindness now has exact rank-`L+1` witnesses at depths `L = 1,2,3,4,5,6,7,8,9,11` (previously only `L = 1,2,3`). **C21-L3** secondary (constant/quantifier audit): proof-text erratum in the rational-exponent step of the earlier report Theorem 4 proof, with a valid repair. Maps to C04-L4/L2 finite-time identifiability and C04-L1 contraction proof text. |
| **Exact claims / labels** | (1) **PROVED / CERTIFIED (exact integer identities):** explicit nonnegative ideal Prouhet-Tarry-Escott (PTE) pairs of size `d = L+1` exist at every depth `L in D := {1,2,3,4,5,6,7,8,9,11}`, with exact power-sum equalities for `k=1..L`, separation at `k=L+1`, and distinct maxima. This extends the earlier report sharp-rank attainment from `L <= 3` to nine depths; `L=10` is not supplied here (no ideal degree-10 pair is claimed). (2) **PROVED:** after the common shift `+1` and rational scale `r_L = 1/(8192 * 8 * d * M_L)`, the block twins `R^A, R^B` satisfy identical depth-`L` observables `O_L`, reversed ground-gap order of two nonzero sectors, reversed eventual dominant nonzero sector, `X_T <= c/4 < c` for all `T>=1`, `r_k(T) >= 1-c/2 > r_min`, strict zero-flux dominance, equal active rank `d = L+1`, and every active eigenvalue in `(0,1)`. Combined with the Newton-identity lower bound `d >= L+1`, the bound is sharp at every `L in D`. (3) **PROVED:** cubic-symmetric (`S_3`) variants with the same properties and axial-orbit-versus-body-diagonal gap reversal exist at every `L in D`, with scale `c/(16 d M_L)`. (4) **PROVED / exact rational verified:** at `L=1,3,7`, where `d = L+1 = 2^m`, strictly entrywise-positive symmetric rational group-circulant kernels on `G = Z_2^3 x Z_2^m` attain the same rank `d = L+1`; Fourier inversion, strict positivity, row sums and reversed gap ordering are verified exactly for `L=1,3,7`. (5) **PROVED audit:** the rank lower bound `d >= L+1` via Newton identities is re-derived and checked on exact rational spectra. (6) **ERRATUM / proof-text repair:** the earlier report Theorem 4 line invoking Theorem 1 at time `b T_0` with exponent `a` for rational `r=a/b` is invalid as written; the true inequality `theta_{T_1} <= theta_{T_0}^{T_1/T_0}` follows from `l_p` monotonicity, so Theorem 4 and the inherited contraction inequality survive with all constants unchanged. |
| **Scope** | Finite-volume reflection-positive centre-graded block transfer algebra, explicit rational strictly positive group-circulant kernels, and exact rational power-sum identities. These are not actual 4D SU(2) Wilson transfer matrices. Actual principal-box `z_N`, `r_{k,N}`, sector gaps `E_{e,0}`, continuum limits, `(B_tun)`, Smith `E`, and mass gap remain `OPEN`. |
| **Constants** | `c = 1/8192 = 2^{-13}`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `r_min = (1-delta)/(1+delta) = 0.9997558742755549...`; twin scale `r_L = 1/(8192 * 8 * (L+1) * M_L)`; cubic scale `r_L^cub = r_L/2 = 1/(8192 * 16 * (L+1) * M_L)`; maximum active atom `r_L M_L = 1/(8192 * 8 * (L+1)) = c/(8d)`; budget `Z_e(T)+Z_f(T) <= c/4`. |
| **Files** | `CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=280 FAIL=0`, `ALL CHECKS PASSED`), `submission.log`. |
| **One-line public summary** | Explicit ideal Prouhet-Tarry-Escott pairs at depths 4 through 9 and 11 make the finite-depth flux-gap-blindness rank bound `d >= L+1` sharp far beyond depth 3, with exact rational block, cubic-symmetric, and strictly positive group-circulant witnesses, plus a proof-text repair to the transfer contraction lemma. |
| **Opening exploited** | earlier report finite-depth flux-gap blindness (Theorems A/C/D, Proposition E1, Corollary E2) and its explicit ideal rank-`L+1` PTE pairs only for `L=1,2,3`; earlier report time-doubling/contraction package (Theorem 1, Theorem 4, E-earlier report). |
| **Opening -> result -> ledger status change** | earlier report lower bound `d>=L+1` + ideal-PTE gap at `L>=4` -> explicit verified ideal PTE pairs at `L in D`, uniform rational scaling preserving all budget/twist/dominance bounds, cubic variants, sharp rational group-circulant lifts at `L=1,3,7`, and exact `l_p` repair of earlier report Theorem 4 proof text -> **C21-L5 moves from "rank bound sharp only at L=1,2,3" to "rank bound sharp and certified with explicit rational witnesses at L in {1,2,3,4,5,6,7,8,9,11}; L=10 not supplied"; C21-L3 records one proof-text erratum with theorem survival.** Actual 4D SU(2) Wilson remains `OPEN`. |

---

## 1. Setting and the opening left by earlier report

Let `K = Z_2^3` and let `R = direct sum_{e in K} R_e` be a finite-rank reflection-positive centre-graded transfer operator with simple Perron eigenvalue `1` in the trivial sector `H_0`, all other eigenvalues in `[0,1]`. Define for integer `T>=1`

```
Z_e(T) = Tr(R_e^T),   Z(T) = sum_e Z_e(T),   p_e(T) = Z_e(T)/Z(T),
r_k(T) = sum_e chi_e(k) p_e(T),   z_T = Z_0(T) - 1,   X_T = log Z(T),
O_L(R) = ( z_T, (r_k(T))_{k != 0} )_{T=1..L}.
```

If `A=(a_1,...,a_d)` and `B=(b_1,...,b_d)` are positive multisets in `(0,1)` with equal power sums through order `L` and distinct maxima, earlier report Theorem A constructs two operators `R^A, R^B` with sector `e` carrying spectrum `A`, sector `f` carrying `B` (swapped in `R^B`), neutral block `[1]`, all other blocks zero. They have identical `O_L` exactly, opposite gap order for `E_{e,0}, E_{f,0}`, opposite eventual dominant nonzero sector, equal rank `d` in the two active sectors, and `Z_e(T)=s_T(A)` / `Z_f(T)=s_T(B)`.

earlier report Proposition E1 proves by Newton identities that if all sectors of two blind operators have rank at most `L`, then their padded spectra agree; hence any order-reversing blind equal-rank pair requires `d >= L+1`. earlier report exhibited ideal PTE twins of the minimal size `d = L+1` only for `L=1,2,3`. The present report supplies explicit certified ideal pairs for the next six depths `L=4,5,6,7,8,9` and for `L=11`, and verifies the full robust witness package for each.

---

## 2. Explicit ideal PTE pairs and exact identities

For each listed `L` the following two integer multisets `A_L^0, B_L^0` are nonnegative, have distinct entries, size `d = L+1`, satisfy

```
sum_{a in A_L^0} a^k = sum_{b in B_L^0} b^k   for k = 1,...,L,
sum_{a in A_L^0} a^{L+1} != sum_{b in B_L^0} b^{L+1},
max A_L^0 != max B_L^0.
```

| `L` | `d=L+1` | `A_L^0` | `B_L^0` | `M_L = max(A_L^0+1, B_L^0+1)` | `r_L` denominator `8192*8*d*M_L` |
|---:|---:|---|---|---:|---:|
| 1 | 2 | `{0, 3}` | `{1, 2}` | 4 | 524,288 |
| 2 | 3 | `{0, 4, 5}` | `{1, 2, 6}` | 7 | 1,376,256 |
| 3 | 4 | `{0, 4, 7, 11}` | `{1, 2, 9, 10}` | 12 | 3,145,728 |
| 4 | 5 | `{0, 9, 13, 26, 32}` | `{2, 4, 20, 21, 33}` | 34 | 11,141,120 |
| 5 | 6 | `{0, 5, 6, 16, 17, 22}` | `{1, 2, 10, 12, 20, 21}` | 23 | 9,043,968 |
| 6 | 7 | `{0, 18, 27, 58, 64, 89, 101}` | `{1, 13, 38, 44, 75, 84, 102}` | 103 | 47,251,456 |
| 7 | 8 | `{0, 4, 9, 23, 27, 41, 46, 50}` | `{1, 2, 11, 20, 30, 39, 48, 49}` | 51 | 26,738,688 |
| 8 | 9 | `{0, 24, 30, 83, 86, 133, 157, 181, 197}` | `{1, 17, 41, 65, 112, 115, 168, 174, 198}` | 199 | 117,374,976 |
| 9 | 10 | `{0, 3083, 3301, 11893, 23314, 24186, 35607, 44199, 44417, 47500}` | `{12, 2865, 3519, 11869, 23738, 23762, 35631, 43981, 44635, 47488}` | 47501 | 31,130,255,360 |
| 11 | 12 | `{0, 11, 24, 65, 90, 129, 173, 212, 237, 278, 291, 302}` | `{3, 5, 30, 57, 104, 116, 186, 198, 245, 272, 297, 299}` | 303 | 238,288,896 |

All power-sum identities in the table are verified with exact Python integers in `checks.py` Section S1 (no external library, no floating point). The identities are standard explicit ideal PTE solutions: symmetric Escott/Tarry and Burchnall-Chaundy constructions for the low depths, and the classical degree-5, degree-8, degree-9, degree-11 explicit pairs listed in the PTE literature (see credits in Section 10). This report does not re-attribute them; it certifies the exact integer and rational checks used here.

**Depth `L=10`.** No ideal degree-10 PTE pair is used or claimed here; the literature survey records ideal solutions for degrees `<=9` and `11` (degree 10 is the open ideal-PTE degree in that range). Therefore sharp attainment at `L=10` remains not supplied by this report, while the Newton lower bound still applies.

---

## 3. Uniform rational construction and robust block witnesses

Fix `L in D = {1,2,3,4,5,6,7,8,9,11}`, put `d = L+1`, and define the shifted positive integer multisets

```
A^s = {a+1 : a in A_L^0},   B^s = {b+1 : b in B_L^0},
M = M_L = max(A^s union B^s),
r = r_L := 1/(8192 * 8 * d * M) = c/(8 d M).
```

Set `A = r A^s`, `B = r B^s` (multisetwise). The following are exact.

1. **Positivity and scale.** Every atom satisfies `0 < x <= r M = c/(8d) < 1`; in particular all active eigenvalues lie in `(0,1)` and the Perron eigenvalue `1` is simple when placed in `H_0`.
2. **Equal moments through `L`.** The common shift by `+1` preserves all power-sum equalities through order `L` by the binomial theorem; the common scale `r^k` preserves them as well. Hence `s_T(A)=s_T(B)` for `T=1..L` and `s_{L+1}(A) != s_{L+1}(B)` by exact rational arithmetic (`checks.py` S1).
3. **Distinct maxima.** `max A = r max(A_L^0+1)` and `max B = r max(B_L^0+1)` remain distinct because the integer maxima in the table differ.
4. **Budget and trace bounds.** Since `0 < x < 1` for every atom and `T>=1`,
   `Z_e(T) <= Z_e(1) = sum A <= d * r M = c/8`, and similarly `Z_f(T) <= c/8`. Thus `theta_T = Z_e(T)+Z_f(T) <= c/4` and `X_T = log(1+theta_T) <= theta_T <= c/4 < c` for every `T>=1`.
5. **Twist positivity.** The flux probability is `p_flux(T)=theta_T/(1+theta_T) <= c/4`. For every `k != 0`, the Walsh identity gives `1-r_k(T)=2 sum_{e:k.e=1} p_e(T) <= 2 p_flux(T) <= c/2`, so `r_k(T) >= 1-c/2 > r_min` for all `T>=1`.
6. **Strict zero-flux dominance.** `p_0(T)=1/(1+theta_T)` while each `p_e(T) <= Z_e(1) <= c/8 < 1`; hence `p_0(T) > p_e(T)` for every nonzero sector `e` and every `T>=1`.
7. **Equal rank and blind observables.** Define `R^A` with `R^A_0 = [1]`, `R^A_e = diag(A)`, `R^A_f = diag(B)`, other blocks zero; define `R^B` by swapping `A,B` between `e` and `f`. Both have rank profile `(1,d,d,0,...)`. For `T<=L`, all eight sector traces agree between `R^A` and `R^B`; the Walsh dictionary determining `(z_T,(r_k(T))_{k!=0})` gives `O_L(R^A)=O_L(R^B)` exactly.
8. **Reversed gap ordering and late-time dominance.** In `R^A`, the ground gap of sector `e` is `-log max(A)` and of `f` is `-log max(B)`; in `R^B` they are exchanged, so the order is reversed because `max A != max B`. If `max A > max B`, then `Z_e^A(T)/Z_f^A(T) >= (max A / max B)^T / d -> infinity`, so sector `e` is the eventual unique dominant nonzero sector in `R^A` and the roles are exchanged in `R^B`.

**Theorem 1 (`PROVED`, finite-volume reflection-positive block class).** For every `L in D`, the pair `(R^A,R^B)` above is a blind order-reversing pair of equal active-sector rank `d = L+1` satisfying all bounds 1-8. Coupled with the Newton bound of Section 6, `d = L+1` is sharp at every `L in D`.

---

## 4. Cubic-symmetric variants

For every `L in D`, put `r^cub = r/2 = 1/(8192 * 16 * d * M_L)`, `A^cub = r^cub A^s`, `B^cub = r^cub B^s`. On the `S_3`-orbits of `K`, define

```
R^A_0=[1],   R^A_g = diag(A^cub) for g in O_1 (weight 1, 3 sectors),
R^A_111 = diag(B^cub),   R^A_g = [0] for g in O_2 (weight 2),
```

and define `R^B` by exchanging `A^cub` and `B^cub` between the axial orbit `O_1` and the body-diagonal sector `111`. Both operators are `S_3`-invariant, reflection positive, with simple Perron eigenvalue `1`.

For `T<=L`, `s_T(A^cub)=s_T(B^cub)`, so all four active sector traces agree in both twins and hence `O_L(R^A)=O_L(R^B)` exactly. At `T=L+1`, the axial and body traces differ; the gap order between any axial sector and the body-diagonal sector is reversed between the twins because the maxima are distinct. The total nonzero sector trace is `3 s_T(A^cub)+s_T(B^cub) <= 4 d r^cub M_L = c/4`, so `X_T<=c/4<c`, `r_k(T)>=1-c/2>r_min`, and strict zero-flux dominance hold for every `T>=1`. Active eigenvalues still satisfy `0 < x <= c/(16d) < 1`. Exact rational checks for all listed `L` are in `checks.py` Section S3.

**Theorem 2 (`PROVED`, cubic class).** At every `L in D`, the cubic-symmetric twins above give exact depth-`L` blindness with reversed axial-versus-body gap order and rank `d = L+1` in each active sector.

---

## 5. Sharp rational group-circulant lifts at `L = 1, 3, 7`

At `L in {1,3,7}` we have `d = L+1 = 2^m` with `m = 1,2,3`. Put `G = K x Z_2^m` and `H = Z_2^m`, of order `N_G = 8d`. Characters are `chi_{e,s}(x,t) = (-1)^{popcount(e & x)+popcount(s & t)}` for `(e,s) in K x H` and `(x,t) in G`. For a nonnegative eigenvalue table `lambda_{e,s}` with `lambda_{0,0}=1`, the inverse Fourier kernel `k(g) = N_G^{-1} sum_{e,s} lambda_{e,s} chi_{e,s}(g)` is symmetric and row-stochastic (`sum_g k(g)=lambda_{0,0}=1`) on the exponent-two group `G`, with rational entries.

Use the scaled atoms `A = r_L A^s`, `B = r_L B^s` from Section 3 and define the tables

```
lambda^A_{0,0}=1,  lambda^A_{0,s}=0 (s!=0),
(lambda^A_{e,s})_{s in H} = A,  (lambda^A_{f,s})_{s in H} = B,
lambda^A_{g,s}=0 for g not in {0,e,f};
```

with `lambda^B` obtained by exchanging `A` and `B`. Then `k^A,k^B` are rational, symmetric, row-stochastic, positive semidefinite with simple top eigenvalue `1`, and satisfy the strict entrywise bound

```
k(g) >= N_G^{-1} ( 1 - sum_{(e,s)!=(0,0)} |lambda_{e,s}| )
     >= N_G^{-1} ( 1 - 2 d r_L M_L ) = N_G^{-1}(1-c/4) > 0
```

for every `g in G`. The sector traces are `Z_e(T)=sum_{s in H} lambda_{e,s}^T = s_T(A)` or `s_T(B)`, so all depth-`L` observables agree between the twins, the gap order of `e` and `f` is reversed, and all budget/twist/zero-flux bounds of Section 3 carry over (`X_T<=c/4`, `r_k(T)>=1-c/2`, `p_0(T)>p_g(T)`).

`checks.py` Section S4 constructs the `8d` rational kernel entries explicitly for `L=1,3,7`, verifies strict positivity, row sum `1`, exact Fourier inversion to the declared nonnegative tables, unique top eigenvalue `1`, identical depth-`L` observables and the budget bound.

**Theorem 3 (`PROVED`, exact rational verification for `L=1,3,7`).** The rational strictly entrywise-positive symmetric group-circulant twins above attain the sharp active rank `d = L+1` at depths `L=1,3,7`.

---

## 6. Audit of the rank lower bound

**Proposition (Newton identities; restated and independently checked).** Let two finite-rank reflection-positive centre-graded operators satisfy `O_L(R)=O_L(R')` and suppose every sector of both has rank at most `L`. By the Walsh-data equivalence, for each sector `e` the padded spectra `x_1,...,x_L` and `y_1,...,y_L` (eigenvalues padded with zeros) have equal power sums `p_k = sum_i x_i^k = sum_i y_i^k` for `k=1,...,L`. Newton's identities

```
k e_k = sum_{i=1}^k (-1)^{i-1} e_{k-i} p_i,   k=1,...,L,  e_0=1
```

determine `e_1,...,e_L` rationally from `p_1,...,p_L`, so the characteristic polynomials `prod_i (X-x_i)` and `prod_i (X-y_i)` coincide. Hence the padded multisets and all nonzero maxima agree in every sector; no order-reversing blind pair with all sector ranks at most `L` exists. In particular an order-reversing equal-rank pair on two sectors requires `d >= L+1`.

`checks.py` Section S2 independently reconstructs the characteristic polynomial from exact power sums for `L=1,...,6` on deterministic rational spectra and confirms equality with `poly_from_roots`. The ideal PTE pairs in Section 2 have size `d = L+1`, so the bound is attained at every `L in D`.

---

## 7. Proof-text erratum in earlier report Theorem 4, with valid repair

earlier report Theorem 4 proves the inherited fixed-box contraction inequality from the moment inequality. Its proof sets `r := T_1/T_0 >= 1` and writes: "Theorem 1 with `m=r` (for rational `r=a/b>=1` apply Theorem 1 at time `b T_0` with integer exponent `a`: `theta_{T_1} <= theta_{T_0}^r <= delta^r`)". This intermediate justification is not valid as written:

- Theorem 1 as stated is for integer `m`; applying it at time `b T_0` with exponent `a` gives `theta_{a b T_0} <= theta_{b T_0}^a`, which does not involve `theta_{T_1}=theta_{a T_0/b}`.
- Even if `b | T_0`, applying at time `T_0/b` with exponent `a` gives `theta_{T_1} <= theta_{T_0/b}^a`, which is a bound in terms of `theta_{T_0/b}`, not `theta_{T_0}^r`.

**Valid repair (`PROVED`).** For integer `T_1 >= T_0 >= 1` and a positive spectrum `1=lambda_0 > lambda_1 >= lambda_2 >= ... >= 0`, put `p := T_1/T_0 >= 1` and `x_j := lambda_j^{T_0} in [0,1]`. Then

```
theta_{T_1} = sum_{j>=1} lambda_j^{T_1} = sum_{j>=1} x_j^p <= (sum_{j>=1} x_j)^p = theta_{T_0}^{T_1/T_0}.
```

The inequality is the standard `l_p` monotonicity `||x||_p <= ||x||_1` for `p>=1` (equivalently, for `0<x_j<1` and noninteger `p`, the cross terms in the multinomial expansion are nonnegative after writing `x_j^p <= x_j`; for rational `p=a/b`, raise both sides to the `b`-th power). Equality for `p>1` holds iff at most one `x_j` is nonzero. With this line replacing the invalid justification, the rest of earlier report Theorem 4 (`theta_{T_0}^r <= (sqrt(u_0)/64)^r = u_0^{r/2}/64^r <= u_0^{r/2}/64` and `log(1+theta)<theta`) is unchanged, and the contraction inequality, its constants `u_0=32/63`, `R_min=8`, and E-earlier report all survive.

`checks.py` Section S5 verifies `theta_{T_1}^{T_0} <= theta_{T_0}^{T_1}` (the exact integer-power form of the repaired inequality) for four deterministic rational spectra and nine depth pairs `(T_0,T_1)`, checks equality when exactly one excited eigenvalue is nonzero, and rechecks `(64 delta)^2 < 32/63` and `u_0^7/64 >= c > u_0^8/64`.

---

## 8. What moves, what remains open

- **Moved (C21-L5, flux finite-depth obstruction).** The earlier report rank lower bound `d >= L+1` for order-reversing blind equal-rank flux-sector transfer pairs is now certified sharp at `L in {1,2,3,4,5,6,7,8,9,11}` by explicit ideal PTE pairs and exact rational witnesses, including cubic-symmetric twins and strictly positive rational group-circulant lifts at `L=1,3,7`. This is a direct rapid response to the C04 finite-time flux/gap-order result and attacks the exact finite-box/toy boundary in C21-L5.
- **Moved (C21-L3, audit).** One proof-text erratum in earlier report Theorem 4 is recorded and repaired with a valid `l_p` proof; no theorem, constant, or inherited contraction inequality changes.
- **Still open.** Depth `L=10` ideal-PTE sharpness is not supplied here; the existence question for an ideal degree-10 pair is not addressed. All actual 4D SU(2) Wilson principal-box values `z_N(s)`, `r_{k,N}(s)`, `X_N(s)`, sector gap orderings `E_{e,0}`, continuum transfer limits, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`; no finite-model, rational-kernel, or abstract PTE statement is promoted to an actual-Wilson theorem.

---

## 9. Reproducibility and checks

```sh
cd the working archive/earlier report
python3 checks.py > checks.log 2>&1
# SUMMARY PASS=280 FAIL=0
# ALL CHECKS PASSED
```

`checks.py` uses only Python 3 standard library (`fractions.Fraction`, `decimal.Decimal` at 80-digit precision for the two constant brackets). All structural, power-sum, budget, twist, cubic, group-circulant Fourier, Newton, `l_p`, and corruption decisions are exact rational/integer arithmetic. Sections:

- **S0:** constants `c`, 80-digit `delta` bracket, `1-c/2 > r_min`, `2/137>c`, `3416/3425<1`.
- **S1:** all ten PTE pairs `L in D`: size/distinctness, integer power sums `1..L`, separation at `L+1`, distinct maxima, nonnegativity, shifted-scaled rational moments, atom bounds `max = c/(8d) < 1`, budget `Z_e(1)+Z_f(1) <= c/4`, twist and zero-flux dominance, equal rank.
- **S2:** Newton-identity polynomial reconstruction for `L=1..6`.
- **S3:** cubic-symmetric variants for every `L in D`: atom bounds `max=c/(16d)`, moment equality through `L`, separation at `L+1`, budget `3s_1(A)+s_1(B)<=c/4`, distinct axial/body maxima.
- **S4:** explicit rational group-circulant kernels at `L=1,3,7`: strict positivity of all `8d` entries, row sum `1`, exact Fourier inversion to declared tables, unique top eigenvalue `1`, identical depth-`L` observables, reversed gap ordering, budget.
- **S5:** exact rational `l_p` inequality checks on spectra and depth pairs, equality classification, contraction constant brackets.
- **S6:** corruption controls: one-atom perturbation is detected by the first `L` moments for every `L in D`; maximum perturbation changes at least one moment.

---

## 10. Credits and label ledger

**External credits (mathematical identities only; no code or unlicensed text copied).** Explicit ideal PTE solutions are classical published identities: symmetric solutions of Escott (1910) and Tarry (1913), the non-symmetric degree-4 solution of Burchnall-Chaundy (1937), and the degree-5, degree-8, degree-9, degree-11 examples listed in the Prouhet-Tarry-Escott survey literature, e.g. *A survey of the Prouhet-Tarry-Escott Problem and Its Generalizations* (arXiv:2506.11429) and the standard PTE tables. Every identity used here is independently verified by exact integer arithmetic in `checks.py`; no external code, data, or licence-restricted material is used.

**Internal lineage.** earlier report finite-depth blindness, rank bound, block/cubic/group-circulant templates; earlier report time-doubling theorem, contraction proof text and constants; earlier working reports Walsh/LP dictionary and `r_min`; all constants inherited unchanged and rechecked.

**Final labels.**

| Claim | Label |
|---|---|
| Explicit ideal PTE pairs at `L in {1,2,3,4,5,6,7,8,9,11}`, exact power sums and distinct maxima | `PROVED / CERTIFIED` (exact integer computation) |
| Scaled block twins: exact depth-`L` blindness, reversed gap order, budget, twist positivity, zero-flux dominance, equal rank `d=L+1` | `PROVED` (finite-volume reflection-positive block class) |
| Sharpness of `d >= L+1` at every `L in D` | `PROVED` |
| Cubic-symmetric variants at every `L in D` | `PROVED` |
| Rational strictly positive symmetric group-circulant sharp lifts at `L=1,3,7` | `PROVED` (exact rational verification) |
| Newton-identity rank lower bound | `PROVED` (restated and independently checked) |
| earlier report Theorem 4 rational-exponent proof-text erratum and `l_p` repair | `ERRATUM` / `PROVED` |
| Depth `L=10` ideal-PTE sharpness | `OPEN` (not supplied) |
| Actual 4D SU(2) Wilson principal-box values, gaps, twisted ratios, `(B_tun)`, Smith `E`, mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
