# E_WILSON: exact fixed-box defect theorem, shortest conditional proof chain, and the crossover failing lemma

## Summary

We give a source-faithful exact statement of the Smith seed `E_WILSON` (one-sided `E^+`) for four-dimensional `SU(2)` lattice Yang-Mills theory, its exact transfer-matrix characterization, the shortest complete conditional proof chain from the seed to a continuum mass gap, and an exact isolation of the unique open analytic input: the uniform-in-cutoff fixed-box crossover defect bound (`F-E`). We prove that the quantifier order cannot be relaxed, that the strict continuum-limit form is not equivalent at the boundary, and that fixed-coupling strong-coupling control cannot reach the exact-shooting sequence because the bare coupling diverges linearly along it. All actual-Wilson statements remain open; all counterexamples are explicitly in the abstract positive-partition or positive-transfer classes.

## 1. Exact theorem and quantifiers

Fix `G = SU(2)` in the fundamental representation, an odd block factor `L >= 13`, localization modulus `M_B`, `h >= h_F >= h_1 >= e^{20}`, cutoff depth `N`, lattice spacing `a_N = L^{-N}`, and the exact-shooting bare inverse coupling sequence `beta_N(h)` (independent of box side). Let `Z_N(S) > 0` be the periodic four-torus Wilson partition function of physical side `S` at spacing `a_N` and coupling `beta_N(h)`, and define

```
D_N(h; S) := 16 log Z_N(S) - log Z_N(2S).
```

The source-faithful atom is

```
E_WILSON = E^+ :  there exist an admissible ell_0 in 2 M_B N and K >= 1
                  such that for every N >= K:  D_N(h; ell_0) <= 2/137.
```

All five quantifier features are load-bearing: `ell_0` is fixed before `N`; the bound is eventual for every `N` (not a subsequence or average); it is one-sided (no absolute value); both boxes use the same cutoff and coupling; the bulk `S^4` term cancels exactly. The threshold `2/137` is tuned so that `C_* (2/137) = (1708/25)(2/137) = 3416/3425 < 1`; the algebraic wall is `25/1708 = 0.014637...`, above `2/137 = 0.0145985...` by `9/233996 > 0`.

The stronger variant `E^{±}` (`|D_N| <= 2/137`) is strictly stronger in the abstract positive-partition class (witness `log Z ≡ -1/15` gives `D ≡ -1`), but on the actual Wilson class transfer positivity gives `D_N >= 0`, so `E^+` and `E^{±}` coincide there.

## 2. Transfer-spectrum form and positivity

Let `T_i` be the normalized positive self-adjoint Wilson transfer operator on the spatial three-torus `T_i(ell_0)` with `i` sides `2 ell_0` and `3 - i` sides `ell_0` (`i = 0,1,2,3`), with simple Perron eigenvalue `1`, and let `theta_i(t) = Tr(T_i^{t/a_N}) - 1 >= 0`. Put `w = (8,4,2,1)` and

```
b_i = 2 log(1 + theta_i(ell_0)) - log(1 + theta_i(2 ell_0)).
D_N(h; ell_0) = sum_{i=0}^3 w_i b_i,     b_i >= 0.
```

The nonnegativity follows from `theta_i(2 ell_0) <= theta_i(ell_0)^2`, which gives `b_i >= log(1 + theta_i(ell_0)) >= 0`. For `beta > 0` the Wilson transfer matrix is positivity improving, so `theta_i > 0` and `D_N > 0`. If `q = C_* sup_{N>=K} D_N` vanishes, then all `b_i` vanish and every transfer operator is rank one on the gauge-invariant sector, so the gap is infinite and Smith's formula `m = ell_0^{-1} log(1/q)` is needed only in the branch `q > 0`.

Under `E^+`, each `b_i <= 2/(137 w_i) =: delta_i`; since `f(t) = 2 log(1+t) - log(1+t^2)` is increasing on `[0,1]` and `f(theta_i) <= b_i`,

```
theta_i(ell_0) <= t_i := f^{-1}(2/(137 w_i)),    theta_i(2 ell_0) <= t_i^2.
```

Certified brackets: `t_0 ≈ 0.0009132425`, `t_1 ≈ 0.0018281576`, `t_2 ≈ 0.0036630365`, `t_3 ≈ 0.0073532072`. These are necessary, not sufficient; no single-time upper-bound condition can be an iff over positive transfer spectra beyond the exact boundary `sum_i w_i 2 log(1+X_i) <= 2/137`.

Equivalently, `E_WILSON` is the single-cubic-torus excited-trace bound `B_*`: for some admissible `s` and all large `N`, `theta_N^{cub}(s) <= s_* = e^{x_*} - 1`, where `x_* = 0.002711571818314235...` is the unique positive root of `2 sum_i w_i log(1 + (e^{3^i x} - 1)^2) = 2/137` and `s_* = 0.002715251454291...`. The exact equivalence holds for every `x` in `[delta_10^max, x_*]` with `delta_10^max = (25/1708)(3416/3425)^{1024} = 9.8926626483e-4`; the forward direction dilates by `2^{10}` and the reverse by `2`. Note `delta_10^max > 1/8192 > delta_11^max = 6.6861e-5`, so the standard `1/8192` seed is covered at dyadic level `j = 11`. The coarse sufficient bridge is `X <= 1/35072 => D(2S) <= 512/35072 = 2/137`.

## 3. Shortest conditional proof chain

The local deterministic chain is:

1. `E_WILSON` (`E^+`) at admissible `ell_0, K`, together with `0 <= D_N <= 2/137` for all `N >= K` (transfer positivity).
2. Smith Lemma 10.75 (dyadic doubling): with `delta_j = D_N(h; 2^j ell_0)`, `q_N = C_* delta_0 <= 3416/3425 < 1`, one has `delta_{j+1} <= C_* delta_j^2`, `delta_j <= C_*^{-1} q_N^{2^j}`, and gap lower bounds `ell_0^{-1} log(1/q_N)` with excited-trace bounds on the dyadic spatial tori.
3. Sharper exact-envelope constants: the greedy exact tuple at `2/137` gives `C_exp(2/137) in (68.0041, 68.00419)`, `q_exp = (2/137) C_exp < 1 - 0.007237`, and `-log q_exp > 363/50000 = 0.00726`.
4. Smith Proposition 10.76 and Theorem 10.18: under the open existence/Wightman package and the dyadic-side family `ell_N = 2^{j_N} ell_0` with `N 2^{-j_N} -> 0`, the Hamiltonian has `ker H = C Omega`, `Delta_perp >= m_{ell_0}`, and `spec H subset {0} union [m_{ell_0}, infinity)` with `m_{ell_0} >= ell_0^{-1} log(3425/3416) > 0.002631195/ell_0`, sharpened to `> 363/(50000 ell_0)`.

Every missing hypothesis is named: `E_WILSON`; the existence/Wightman/reading leaves (`B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`, `UV_FEAS`); and the dyadic-side choice. Closing `E_WILSON` closes only the `E_SEED` leaf of the shortest six-leaf OS-plus-gap chain; dictionary/algebraic equivalences (`E_WILSON <=> B_* <=> FVC` at dilated boxes) are not proofs of the seed. Alternative mass-gap gates `(H2)_diag` and `(M0)`/`(P)` are independent; no implication among them is proved.

## 4. The failing lemma and the crossover wall

**Failing lemma `F-E` (open):** there exist admissible `ell_0` and `K` such that `D_N(h; ell_0) <= 2/137` for all `N >= K`. Every step after `E_WILSON` is proved conditionally; every proposed shortcut from proved corpus tools is refuted in its stated class:

- **Subsequence** fails: a positive torus system with `D_N = 0` on even `N` and `D_N = 15 log 2 = 10.397... > 2/137` on odd `N` has an infinite good subsequence but satisfies no eventual bound.
- **Quantifier swap** `forall N exists ell_0` fails: on dyadic boxes `S_j`, set `log Z_N(S_j) = c` for `j < N` and `0` for `j >= N`, with `c = (2/137 + 1)/15`. Then for every `N`, `D_N(S_N) = 0`, while for every fixed `j` and every `N > j`, `D_N(S_j) = 2/137 + 1 > 2/137`. The family is positive, has zero pressure limit, and `log Z_N = o(S^4)` for each fixed `N`.
- **Gap only** fails: the 2D `SU(2)` heat kernel has both gaps positive for all `x > 0` yet `D_2 > 2/137` for `x < 5.61139`; a 3D `Z_2` torus at `beta = 0.6, n = 4` has positive zero-flux and flux gaps yet full defect `0.328 > 2/137`.
- **Zero-flux gap alone** fails: eight degenerate flux ground states give `D = 15 log 8 = 31.19...`.
- **Area law alone** fails: the 2D `Z_2` model at fixed weak bare coupling has `D -> 3 log 2 > 2/137`.
- **Strict limit `D_infinity < 2/137`** is not equivalent: the constant family `log Z ≡ delta/15` has `D ≡ delta`, so satisfies `E^+` while `D_infinity = delta`; the sequence `D_N = delta + 1/(N+1)` has `D_infinity = delta` and fails `E^+`. With a rate bound, `D_infinity < delta` does imply `E^+` with an explicit cutoff.
- **Fixed-coupling strong-coupling control** cannot reach the sequence: Smith's trajectory obeys `|beta_N(h) - h - A_L N| <= 2E + R(h,N)`, `R(h,N) = O((1+log(1+N))^{21})`, with `A_L = (11/(3 pi^2)) log L`; for odd `L >= 13`, `A_L >= A_L(13) = 0.952906914... > 0`, so `beta_N(h) -> infinity`. Every fixed strong-coupling neighbourhood is exited for large `N`. On a fixed finite torus `D(beta)` is analytic with `D(0) = 0`, so strong-coupling control does give the seed at fixed cutoff, but not uniformly along `beta_N(h) -> infinity`.
- **Tuned-box class extremum** concerns a different two-sided spectral-trace criterion `X_T <= c`, not `D_N <= 2/137`; its no-go does not refute `E_WILSON`, and fixed-slice ceilings do not either.

Hence the exact failing lemma is the uniform-in-cutoff crossover defect bound itself; it is open for actual four-dimensional `SU(2)` Wilson theory. No full-class actual-Wilson proof or counterexample is produced.

## 5. Verification

A deterministic pure-standard-library checker verifies all rational and interval inequalities: Smith constants `q = 3416/3425`, `1-q = 9/3425`, `log(3425/3416) in (0.002631195, 0.002631196)`; independent recertification of `C_exp(2/137) in (680041/10000, 6800419/100000)`, `q_exp < 1 - 7237/10^6`, `-log q_exp > 363/50000`, factor `242/155`; the `Phi_*` rational certificate at `13/5000`, bracket `x_* in (0.00271157, 0.00271158)`, `s_*` bracket, `delta_10^max > 1/8192 > delta_11^max`, `512/(2/137) = 35072`; exact bisection brackets for `t_i = f^{-1}(delta_i)`; endpoint-boundary and quantifier-separation witnesses; `A_L(13) in (0.952906, 0.952907)` and `pi^2` bracket; corruption controls that reject mutated constants `C = 70`, threshold `3/137`, the false `delta_10 < 1/8192` claim, the naive `D_infinity < delta` equivalence, and the quantifier swap. Result: **58 checks passed, 0 failed**.

## Credits and scope

External source: A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094978/24094979, CC-BY-4.0, unrefereed preprint), for the exact-shooting setting, the defect `D_N`, Lemma 10.75, Proposition 10.76, and constants `C_* = 1708/25`, `2/137`. Osterwalder-Seiler reflection positivity / transfer-matrix positivity underlies the transfer operators. Earlier derivations of the purity identity, the single-cubic-torus equivalence, and the sharpened dyadic constant are credited as internal inputs; no external code or unlicensed text was copied.

Scope: exact definitions, finite-dimensional operator algebra, abstract positive-partition counterexamples, rational/interval arithmetic, and a conditional proof chain. Actual four-dimensional `SU(2)` Wilson `E_WILSON`, the crossover seed, existence/Wightman reconstruction, `(H2)_diag`, mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
