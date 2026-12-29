# Exact Rational Certification of the Leading-Order Wilson Cross-Cut Gram and Seam Non-Orthogonality

## Scope and summary

We give a fully exact rational certification of the leading small-coupling cross-cut Gram matrix for the actual 4D SU(2) Wilson lattice gauge theory on a finite no-wrap torus, for one gauge-invariant coarse observable: the trace of the coarse 2x2 plaquette formed by a straight two-step block map from the fine lattice. All numbers below are exact rationals; the computation uses neither floating point, nor a finite group design, nor rational reconstruction.

The results confirm the previously reported leading-order structure and strengthen its boundaries:

1. the first nonvanishing leakage `W_x(beta) = beta_W Q_{1,x} + O(beta_W^2)` has exactly `5 n'^2` nonzero anchors in five cut states, 17 distinct functions, and an exact 17x17 Gram matrix with entries in `(1/16) Z` (table below);
2. old A-seam orthogonality fails already for actual 4D SU(2) Wilson at small `beta_W > 0`: two explicit anchors with disjoint singleton cut sets have exact inner product `beta_W^2/16 + O(beta_W^3)`, and the disjoint-cut state aggregate has `beta_W^2 n'^4/16 + O(beta_W^3)`;
3. the result holds for every even `n' >= 2` (not only `n' >= 4`) on a finite torus of even side `M > 2n'`, and `M > 2n'` is the exact injectivity threshold for the coordinate window;
4. finite-group testbeds (quaternion group Q8 and binary tetrahedral group 2T) reproduce all Gram entries and all 231 unique Gram monomials while differing in higher moments, showing that the leading-order Gram is fixed by the pseudoreal two-point/Fierz channel;
5. the exact product-Gaussian cross-cut Gram identity is independently confirmed on 1863 state pairs, including the `+1/8`, `-1/8`, `-1/16`, `3/16`, `1/4` witnesses.

## 1. Setup and exact integration

Fine link variables `U_{x,mu}` lie in SU(2). A coarse link is the ordered product of two consecutive fine links along a straight path, `C_{y,mu} = U_{2y,mu} U_{2y+e_mu,mu}`. For a cube anchor `x` of fine side `n'`, let `P'_x` be conditional expectation holding all fine links outside the cube fixed and averaging the links based in the cube. The Wilson measure is

```
mu_beta(dU) = Z(beta)^{-1} exp(beta_W F_1(U)) dU,
F_1(U) = sum_p (1/2) Tr_fund(U_p),
```

with normalized single-plaquette expansion `1 + (beta_W/2) chi_{1/2}(U_p) + O(beta_W^2)`. For the coarse gauge-invariant observable `g_P = Tr_fund(V_{d[0,2]^2})`, the leakage is `W_x(beta) = P_beta P'_{x,beta} Jg_P`. The sign symmetry sending `F_1 -> -F_1` while fixing every coarse link shows that the first-order term is `beta_W Q_{1,x}` with `Q_{1,x} = E_0[Jg_P F_1 | ext(x)]`, and analyticity of finite-lattice Wilson expectations at `beta_W=0` makes the leading square term stable for small nonzero `beta_W`.

All Haar integrals are evaluated exactly. Parameterize a link by a unit quaternion `q=(a,b,c,d)` on `S^3`:

```
U = [[a + i d, c + i b], [-c + i b, a - i d]].
```

For uniform `q` on `S^3`,

```
E[a^{2k1} b^{2k2} c^{2k3} d^{2k4}]
  = (prod_i (2k_i - 1)!!) / (4 * 6 * ... * (4 + 2K - 2)),  K = k1+k2+k3+k4,
```

and zero if any exponent is odd. Expanding each matrix entry into at most two monomials and contracting loop-corner indices with exact `Fraction` arithmetic gives exact loop integrals. Self-tests: `int chi^2 = 1`, `int chi^4 = 2`, `int chi^6 = 5`, `int chi^8 = 14`; `int chi = 0`; disjoint plaquette traces are orthogonal.

## 2. Exact 17x17 Gram matrix and boundary at n'=2

For `n' = 2,4,6,8` the exact enumeration gives `5 n'^2` contributing anchors (20, 80, 180, 320), 17 distinct Q1 functions, and multiplicity blocks `n'^2` (corner-pair state) plus four blocks with multiplicities `(n'-1)^2, n'-1, n'-1, 1`. The exact Gram matrix `16 * <Q_i, Q_j>` is the same integer matrix at every `n'`:

```
[ 1  0  0  0  0 | 0  0  0  0 | 0  0  0  0 | 0  0  0  0 ]
[ 0  1  1  1  1 | 0  0  0  0 | 0  0  0  0 | 0  0  0  0 ]
[ 0  1  2  1  2 | 0  0  0  0 | 0  0  0  0 | 0  0  0  0 ]
[ 0  1  1  2  2 | 0  0  0  0 | 0  0  0  0 | 0  0  0  0 ]
[ 0  1  2  2  3 | 0  0  0  0 | 0  0  0  0 | 0  0  0  0 ]
----------------+-------------+-------------+------------
[ 0  0  0  0  0 | 1  1  1  1 | 0  0  0  0 | 1  1  1  1 ]
[ 0  0  0  0  0 | 1  2  1  2 | 0  0  0  0 | 1  1  1  1 ]
[ 0  0  0  0  0 | 1  1  2  2 | 0  0  0  0 | 1  1  1  1 ]
[ 0  0  0  0  0 | 1  2  2  3 | 0  0  0  0 | 1  1  1  1 ]
----------------+-------------+-------------+------------
[ 0  0  0  0  0 | 0  0  0  0 | 1  1  1  1 | 0  0  0  0 ]
[ 0  0  0  0  0 | 0  0  0  0 | 1  2  1  2 | 0  0  0  0 ]
[ 0  0  0  0  0 | 0  0  0  0 | 1  1  2  2 | 0  0  0  0 ]
[ 0  0  0  0  0 | 0  0  0  0 | 1  2  2  3 | 0  0  0  0 ]
----------------+-------------+-------------+------------
[ 0  0  0  0  0 | 1  1  1  1 | 0  0  0  0 | 1  1  1  1 ]
[ 0  0  0  0  0 | 1  1  1  1 | 0  0  0  0 | 1  2  1  2 ]
[ 0  0  0  0  0 | 1  1  1  1 | 0  0  0  0 | 1  1  2  2 ]
[ 0  0  0  0  0 | 1  1  1  1 | 0  0  0  0 | 1  2  2  3 ]
```

(block row/column order: corner-pair `C_BL`; top-half1; top-half0; right-half0; right-half1). Diagonal type norms are five `1/16`, eight `1/8`, four `3/16`. The explicit anchors

```
x_* = (1, 2, -n'+1, -n'+1)  [cut set {top}],
y_* = (2, 1, -n'+1, -n'+1)  [cut set {right}]
```

satisfy `<Q_{1,x_*},Q_{1,y_*}> = 1/16` and `||Q_{1,x_*}||^2 = ||Q_{1,y_*}||^2 = 1/16`, hence

```
<W_{x_*}(beta), W_{y_*}(beta)>_beta = beta_W^2 / 16 + O(beta_W^3) != 0.
```

For cut-state aggregates `S_state = sum_{x in state} Q_{1,x}`:

```
||S_CBL||^2 = n'^4/16,
||S_edge||^2 = n'^2(n'^2+2)/16  for each of T_1,T_0,R_0,R_1,
<S_T0, S_R1> = n'^4/16  (only nonzero off-diagonal),   all other pairs 0.
```

Thus `<S_T0(beta),S_R1(beta)>_beta = beta_W^2 n'^4/16 + O(beta_W^3) != 0`. The total leakage norm is `||sum_x Q_{1,x}||^2 = (7n'^4+8n'^2)/16`, giving 9, 120, 585, 1824 at `n'=2,4,6,8`.

All of this holds at `n'=2` as well under the same conventions: 20 anchors, 17 types, the same table, and the same `1/16` witness. The earlier `n' >= 4` restriction is therefore unnecessary; even `n' >= 2` suffices (with no-wrap torus `M > 2n'`, smallest even `M=6`).

## 3. Independent validation of the conditional-expectation step

Building Q1 integrates the one or two shared interior links of the 2x2 loop and a fine plaquette analytically using SU(2) pseudoreality. To rule out a bias from that shortcut, for every type and every contributing plaquette at `n'=4` and `n'=6`, and for every monomial `h` of degree at most two in the split exterior words (a spanning set of the relevant exterior trace algebra), the exact identity

```
<P, h>_Haar = int g_P q h dU
```

was checked directly. All 297 tests at `n'=4` and all 297 at `n'=6` passed exactly.

## 4. Finite-group testbeds and scope

Replacing SU(2) by the finite subgroups Q8 (order 8) and 2T (binary tetrahedral, order 24) with uniform average:

- both have the same exact two-point link tensors as SU(2);
- both reproduce the entire exact 17x17 Gram matrix (289/289 entries each);
- all 231 unique monomials in the Gram expansion integrate identically over SU(2), Q8 and 2T (33 nonzero in SU(2), maximum link multiplicity 4);
- nevertheless their higher moments differ: `int chi^4` = 2, 4, 2 and `int chi^6` = 5, 16, 6 for SU(2), Q8, 2T.

So the leading-order Gram and the `1/16` seam value are fixed by the pseudoreal two-point/Fierz channel; a high-strength design is sufficient but not necessary. **These finite-group models are testbeds only, not actual 4D SU(2) Wilson statements.** The actual-Wilson result here is leading order in `beta_W`, one observable, no-wrap torus, and does not address all-order coherence.

## 5. Finite-torus no-wrap boundary

The coordinate spans of contributing anchors, cube sites and all `g_P`/plaquette link positions are:

| `n'` | span dims 0,1 | span dims 2,3 | smallest even `M` with injectivity |
|---:|---:|---:|---:|
| 2 | 4 | 2 | 6 |
| 4 | 8 | 6 | 10 |
| 6 | 12 | 10 | 14 |
| 8 | 16 | 14 | 18 |

For even torus side `M`, injective reduction modulo `M` requires `M > 2n'`, i.e. `M >= 2n'+2`. Thus `M > 2n'` is the exact threshold for the no-wrap coordinate certificate. At `M=n'=4`, a side-4 cube is the whole torus and cut states vanish (0 instead of `5n'^2=80`); at `M=2n'=8`, sites `-3` and `5` coincide modulo 8, so injection fails.

## 6. Exact product-Gaussian identity recheck

For independent product-Gaussian fine laws with Hermite coarse factors, direct polynomial integration in independent standard normals in exact `Q(sqrt(2))` arithmetic confirms the cross-cut Gram identity

```
<W_{A,sigma}, W_{A',sigma'}> = alpha! [ p_{A union A'} 1_{agree on A cap A'} - p_A p_{A'} ],
p_e = 2^{-m_e},  alpha! = prod_{e in S} m_e!
```

on 1863/1863 state pairs for degree/support cases `(1,1),(2,1),(1,2),(2,2),(3,2),(1,1,1),(2,1,1)`. Witnesses at `(1,1)`: single diagonal `1/4`, pair diagonal `3/16`, cross seam `+1/8` (agree) / `-1/8` (disagree), sign-flipped pair `-1/16`, disjoint cuts `0`. The factorial runs over the full support `S` (at `m=(2,1)`, single diagonal `3/8 = 2!*(1/4)*(3/4)`).

## 7. Certification and corruption checks

The reproducible standard-library Python check executes 51 exact tests (engine moments, `n'=2,4,6,8` enumeration and tables, 594 direct-Haar validation tests, finite-group testbeds, torus spans, product-Gaussian identity, and corruption tests mutating a Gram entry, dropping the factorial, and corrupting a finite-group entry). Result: **51 PASS / 0 FAIL**, deterministic, no file reads. Every actual-Wilson statement here remains scoped to leading small-coupling order for the coarse-plaquette trial on finite no-wrap tori; all-order coherence, weighted constants for actual Wilson, mass gap and continuum existence remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
