# Exact rational audit of the finite-coupling full-space H2 floor and a certified 2D Z2 Wilson table

**One-line summary:** Exact rational arithmetic independently replicates the small-coupling full-space compression floor `lambda_min^perp(beta_W) = 1 - 3/(8n') beta_W^2 + O(beta_W^4)` for 4D SU(2) Wilson theory and supplies a certified 10-point finite-`beta_W` table of gauge-invariant and full-space H2 constants for the 2D Z2 Wilson testbed.

## Claim card

| Field | Content |
|---|---|
| **Target** | Finite-coupling full-space H2 compression floor at `beta_W > 0`: independent exact-arithmetic certification of the inherited actual-Wilson small-coupling constant and legal-geometry table; related finite-torus certification of the exact 2D Z2 Wilson `2x2 -> 1x1` H2 frontier. |
| **Exact claims** | (1) **Exact arithmetic replication:** quaternion SU(2) Haar moments, 18-plaquette star geometry, exact `16x16` two-star contraction `G=(1/1024)I` giving `1/64`, single-star channel `c2=2*(3/(16n'))=3/(8n')` strictly dominating pair channel `(1+1/(2n'-1))/(64n'^2)` for all `n'>=2`; exact legal-geometry table. (2) **Exact rational finite-matrix brackets, finite-lattice testbed:** for `m in {0,1/4,1/3,1/2,2/3,3/4,4/5,5/6,7/8,9/10}`, exact rational LDL certificates bracket `C_A^{min,gi}`, `C_B^{min,inf}`, `C_B^{min}(C_A=1)` and full-space floor `1/lambda_min^perp`; the exact identity `C_A^{min,full}=max(C_A^{min,gi}, C_floor)` holds at every grid point. |
| **Scope** | Part (1) certifies the arithmetic/combinatorics underlying the actual 4D SU(2) Wilson small-`beta_W` floor theorem; it adds no new 4D theorem and does not prove or refute `(H2)` or `(H2)_diag`. Part (2) is the **2D Z2 Wilson model** `w(U)=prod_p(q+p sigma_p)`, `m=p/q=tanh beta_W`, on a `2x2 -> 1x1` torus (`M=2`, `n'=1`); it is a finite-lattice testbed only and must not be quoted as 4D SU(2) Wilson data. |
| **Constants** | Actual-Wilson floor `c2=3/(8n')`; pair channel `(1+1/(2n'-1))/(64n'^2)`; single-star operator eigenvalue `1/16`, pair-star `1/64`; `c2` table: `n'=4 -> 3/32`, `6 -> 1/16`, `8 -> 3/64`, `12 -> 1/32`, `16 -> 3/128`, `32 -> 3/256`. Finite Z2 grid at `m=1/2`: `C_A^{gi} in [1361680272411/1798341617578, 75719/100000]`, floor `in [1893730083728/938571609723, 25221/12500]`. |
| **Files / reproduction** | Deterministic pure-Python exact-Fraction scripts and logs are included with this report (two scripts, two logs, and one exact rational-bracket JSON table); the independent floor audit passes 84 checks with 0 failures and the finite-torus certificate passes 81 checks with 0 failures. |

## 1. Independent exact audit of the actual-Wilson floor arithmetic

A pure-stdlib exact-`Fraction` script recomputes every rational ingredient without importing prior code:

1. **Quaternion SU(2) algebra and Haar moments.** Basis `1,i,j,k` products and associativity; uniform `S^3` monomial moments `E[prod q_i^{2k_i}] = prod ((2k_i)!/(4^{k_i}k_i!))/(m+1)!`, `m=sum k_i`; closed form `E[a0^{2k}]=(2k)!/(4^k k!(k+1)!)` for `k=0..7`; `Var(a0)=1/4`.
2. **Visible-plaquette geometry.** Exhaustive anchor enumeration for rows `(n',M)=(2,8),(3,10),(4,16),(6,20),(8,32)` gives exactly 18 star-relevant plaquettes: 12 single-star with `n'^3` visible anchors and 6 pair-star with `n'^2`; all 18 non-star link sets are distinct. Outside functions `L_p(f0)` have `(L'_0-I)` gaps `1/n'` (single) and `2/n'-1/n'^2` (pair).
3. **Two-star contraction.** The exact `16x16` rational matrix satisfies `G=(1/1024)I_16`; with norm metric `H=(1/16)I_16`, the generalized eigenvalue is `L_q^*L_q = 1/64`.
4. **Coefficients and dominance.** Single-star channel `c2=2*(3/(16n'))=3/(8n')`; pair channel `c2_pair=(1+1/(2n'-1))/(64n'^2)`; cleared-denominator exact check confirms `c2>c2_pair` for every `n'=2..199`, with symbolic inequality `3/(8n') > (1+1/(2n'-1))/(64n'^2)` for all `n'>=2`.
5. **Legal table.** Exact `n'/(n'+2)`, `c2=3/(8n')`, and full-space inflation `(n'+2)/n'` checked on legal rows `(n_0,L_0,b)=(2,8,2),(3,10,2),(2,8,4),(3,10,4),(2,8,8),(2,16,2),(4,12,2)`.
6. **All-beta trial positivity.** Bessel series `Z(x)=sum 9^k x^k/(k!(k+1)!)` has positive coefficients, `Z'>0`; mean linear coefficient `(1/6)*2*(9/2)=3/2`.

**Minor documentation erratum.** One inherited check-script header states `c2 = 3/(16 n')`, while its executed code computes `2*(3/(16n')) = 3/(8n')` and its report/table state `3/(8n')`. The consistent value `3/(8n')` is confirmed here; the stale header is flagged only for citation hygiene.

**What this changes and what it does not.** The actual-Wilson small-coupling floor constant `3/(8n')` now has an independent exact-arithmetic replication; actual 4D SU(2) Wilson `(H2)` and `(H2)_diag` at `beta_W>0` remain open, and no new 4D analytic estimate is claimed.

## 2. Exact finite-`beta_W` table for 2D Z2 Wilson `2x2 -> 1x1`

The finite-lattice script decomposes the 256-dimensional full `L^2` space into 8 gauge-character sectors of `(Z2)^3` (32 dimensions each), with Wilson weight `w(U)=prod_p(q+p sigma_p)`, `m=p/q=tanh beta_W`, coarse block map along one 2-link path per direction, and cube size `n'=1`. For each `m` it builds exact rational Gram/L/Q matrices, extracts a rationalized generalized eigenvector witness giving an exact lower bound, and certifies the upper bound by exact rational `LDL^T` positivity of `H_den - H_num/hi`.

Numerical midpoints (exact rational brackets are in the certificate JSON/log):

| `m=tanh beta_W` | `C_A^{min,gi}` | `C_B^{min,inf}` | `1/lambda_min^perp` | `C_A^{min,full}` |
|---:|---:|---:|---:|---:|
| 0 | 0.5 | 0.5 | 1 | 1 |
| 1/4 | 0.574439 | 0.555917 | 1.148743 | 1.148743 |
| 1/3 | 0.626708 | 0.631145 | 1.303128 | 1.303128 |
| 1/2 | 0.7571866541 | 1.0305446623 | 2.0176724547 | 2.0176724547 |
| 2/3 | 0.892395 | 2.58157 | 4.43856 | 4.43856 |
| 3/4 | 0.947302 | 5.03629 | 8.10716 | 8.10716 |
| 4/5 | 0.9732842316 | 8.3484484673 | 13.0067273848 | 13.0067273848 |
| 5/6 | 0.987321 | 12.5037 | 19.1339 | 19.1339 |
| 7/8 | 1.001046 | 23.3260 | 35.0676 | 35.0676 |
| 9/10 | 1.007250 | 37.4876 | 55.9056 | 55.9056 |

Exact cross-checks: `m=1/2` and `m=4/5` reproduce the prior brackets to the digit (`C_A^{gi}` at `1/2`: `[1361680272411/1798341617578, 75719/100000]`; floor at `4/5`: `[48202447525863379/3705962776082388, 1300673/100000]`). At every one of the 10 grid points, the exact endpoints obey `full_CA_lo=max(gi_CA_lo,floor_lo)` and `full_CA_hi=max(gi_CA_hi,floor_hi)`, and the `C_B^{min}` brackets are ordered; at `m=0` the exact baselines `C_A^{min,gi}=1/2`, floor `=1`, full `=1` are bracketed. In this finite model `C_A^{min,gi}` increases from `1/2` to slightly above `1` (crossing `1` near `m≈0.86`), while the gauge-variant floor and `C_B^{min,inf}` grow strongly toward `m->1`.

**Scope warning.** The small torus `2x2 -> 1x1` (`M=2`, `n'=1`) is far outside legal 4D asymptotics; signs or monotonicity in this table must not be transferred to actual 4D SU(2) Wilson theory. The reusable certified content is the exact bracket method, the `m=0` baselines, and the compression identity checks.

## 3. What is certified and what remains open

- **Certified:** independent exact-arithmetic replication of the full-space floor arithmetic (`3/(8n')`, pair dominance, geometry, legal table) and one stale-docstring erratum flag.
- **Certified finite-torus testbed:** a 10-point exact rational bracket table for 2D Z2 Wilson including `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)`.
- **Still open:** actual 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `C_A^{min,gi}(beta_W)`, strong-coupling/continuum control, mass gap, and Yang-Mills existence/mass gap. No toy or finite-model number here is presented as an actual-Wilson theorem.

**Credits.** All computations are self-contained pure-stdlib exact arithmetic; inherited internal conventions only (product-Haar `beta_W=0` constants, Wilson character convention, and exact finite-torus `2x2 -> 1x1` decomposition). No external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
