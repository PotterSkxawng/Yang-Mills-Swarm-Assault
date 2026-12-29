# Exact audit certificate for the constructive UV-OS, reconstruction and mass-gap chain

## Summary

A deterministic exact-rational and certified-interval audit re-derives the load-bearing constants, transfer-family identities, one-box trace bounds, consumer-card constants, quantifier orders, scope statements and proof-graph bundle/cut counts of the repaired constructive UV-OS / Osterwalder-Schrader reconstruction / mass-gap chain. The audit passes 111 checks with 0 failures and rejects 12 of 12 deliberately corrupted inputs (mutated constants, swapped quantifiers, mislabelled actual-Wilson scope rows, tampered logs/hashes, dropped graph premises, and broken detailed balance). No numerical erratum is found in the audited constant chain. All actual four-dimensional SU(2) Wilson targets (existence, continuum UV-OS, OS/Wightman reconstruction, uniqueness, mass gap, Clay) remain open.

## 1. What is certified

The audit is independent of the seed check scripts: it implements its own exact `Fraction` interval arithmetic for `exp` and `log` with explicit rational tail bounds, locks the audited source snapshots by SHA-256 (14 files) and by 38 literal claim anchors, replays four seed certificates (26/0, 27/0, 42/0 and 62/0 checks), and adds adversarial corruption controls. The certified content falls into five blocks:

1. Primary constructive-chain constants and inequalities.
2. Exact rational two-state transfer families separating nontrivial and trivial scaling limits, including the one-box trace bound.
3. Finite-dimensional exact certificates for the spectral-variance identity, the one-step Poincare equivalence and Laplace-gap support (including vacuum-only and degenerate-vacuum failures).
4. Consumer-card constants for the finite-volume estimate, the block-spin route and the cutoff-scaling route.
5. Quantifier-order linter, actual-Wilson scope-card parser, repaired proof-graph recomputation, and corruption controls.

## 2. Certified constants

All values are enclosed in exact rational intervals; decimals below are printed to the certified precision.

| Quantity | Certified value / bracket |
|---|---|
| `c` | `1/8192 = 2^-13 = 0.0001220703125` exact |
| `delta = e^c - 1` | bracket at `1.220777633837710763e-4`; `delta > c`, `delta < c/(1-c)` |
| `a_* = log(1/delta)` | `9.010852311502157` |
| `eps_c = log(1+delta^2)` | `1.490298020173e-8` |
| `2c - 1/4097` | `1/16781312` exact (`2c = 1/4096 > 1/4097`) |
| `g'(0)`, `g'(1)` | `g'(0)=2>0>g'(1)` (`e in [2.718281828459, 2.718281828459]`) |
| `D_*`, `C_*`, `q_max` | `2/137`, `1708/25`, `C_* D_* = 3416/3425`; `1-q_max = 9/3425`; `3/274+1/274=2/137` |
| `log(3425/3416)` | `0.002631195787865` |
| `delta_10^max` | `(25/1708)(3416/3425)^1024 = 9.89266264832659e-4 > 1/8192` |
| `delta_11^max`, `delta_12^max` | `6.6861213784e-5 < 1/8192`, `3.0541922480e-7`; `delta_11 < 1/4097` |
| `x_*` (root of `Phi_*(x)=2/137`) | `0.002711571818314...` with `Phi_*(0.002711571818314) < 2/137 < Phi_*(0.0027115718183145)` |
| `s_* = e^{x_*} - 1` | `0.0027152514542915...` in `(0.002715251454291, 0.002715251454292)` |
| `x_0` rational alternative | `13/5000`; `Phi_*(x_0) <= 0.0133898425... < 2/137` |
| `x_M` (root of `g(x_M)=1/4097`) | `0.0001220479662138...`; `x_*/x_M = 22.217263...` |
| H2 finite-`n` rate | `q_n=(2+1/n)^4`, `16/625 <= 1/q_n < 1/16` for `n>=2`; baseline `16/625`, improved `1/16`, ratio `625/256 = 2.44140625` |

## 3. Transfer-spectral and trace certificates

For the trivial-limit family `K_N = [[1-p_N, p_N],[q_N, 1-q_N]]` with `p_N = 2(N-1)/(N(2N+1))`, `q_N = 2/(N(2N+1))`, stationary `pi_N = (1/N, 1-1/N)`:

- Positive, stochastic and reversible with `pi_1 p_N = pi_2 q_N`; trace `1+r_N`, determinant `r_N`, eigenvalues `{1, r_N}` with `r_N = (2N-1)/(2N+1)` for `N=2..120`.
- `1 < Delta_N = N log((2N+1)/(2N-1)) < 1 + 1/(6N^2)`, strictly decreasing in `N`; `Delta_100 = 1.000008333...`, `r_100^100 = 0.367876375...`.
- Exact variance `Var_N(f) = ((N-1)/N^2)(f_1-f_2)^2`, exact correlations `C_f(t) = Var_N(f) r_N^t` (checked by exact matrix powers), and the exact Poincare ratio `(Var - C(1))/Var = 1-r_N`.
- One-box trace bound: `exp(-10) = 4.539992976248e-5 < delta`; `r_N^{10N} < delta` for `N=2..120`; hence `X_N(10) = log(1+r_N^{10N}) < log(1+delta) = c`; limit `log(1+exp(-10)) = 4.53988992e-5 < c`.

The nontrivial companion family `p_N=q_N=1/(2N+1)` has the same trace and determinant (hence the same eigenvalues and rescaled gap) with `Var = 1/4` for the indicator observable; at `N=100` the trivial family gives `C_100(100) = 0.003641976` versus `0.091969094` for the nontrivial family. The two families show that spectra and gaps alone do not determine nontriviality of the scaling limit.

Finite-dimensional Lemma A/B checks: a strictly positive reversible three-state rational chain satisfies the exact Dirichlet identity `Var(f) - C_f(1) = (1/2) sum_{i,j} pi_i P_{ij} (f_i-f_j)^2`; a finite positive spectral measure supported on `E_j >= c` satisfies `integral <= exp(-c t)`; a unit vacuum-only weight violates `C exp(-c t)` at `t=6000` (`exp(-c*6000) <= 0.4808`), and a degenerate vacuum weight `1/10` violates any rate `c = 1/8192` at `t=100000` (`exp(-c*100000) = 4.995e-6`); the one-step Poincare inequality holds at `N=100` (`1-r_N = 0.009950 >= 1-exp(-c/N) = 1.221e-6`).

## 4. Quantifier order and scope-card audit

The audit locks the exact quantifier order of the load-bearing hypotheses and rejects swapped orders:

- `(UG-W)_sub(c)`: there exist `c>0` and `k_0` such that `Delta_k >= c` for all `k >= k_0` (exists-before-forall).
- `(NT)`: there exists a bounded local real observable `f` with `Var_omega(f) > 0`.
- `(E-OS)_sub`: there exists a sequence `(N_k, s_k)` with `N_k, s_k -> infinity` and a limit state `omega`.
- The earlier all-boxes formulation requires `exists c>0, N_0, s_0 forall N>=N_0, s>=s_0: Delta_{N,s}>=c`; the subsequential theorem explicitly records that the all-boxes condition is stronger than necessary and is not the precise failing lemma.
- The formal statement keeps nontriviality separate from the convergence hypothesis; the editorial slip folding "nontrivial" into `(E-OS)_sub` in a later summary section is superseded by the formal version.

The actual-Wilson scope-card parser checks every table row of the two audited summary cards (8 and 7 rows): rows that mention actual four-dimensional SU(2) Wilson or Clay without an explicit negation must carry an open or conditional label; model-class rows must keep the negation "not actual 4D Wilson". Both clean cards produce 0 leaks. The parser detects both a relabelled actual-Wilson row and a removed model-class negation in corruption controls.

## 5. Repaired proof-graph recompute

Independent recomputation of the repaired finite proof graph yields:

- Unique minimal existence bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves), sufficient and deletion-minimal; 8 singleton cuts.
- `CLAY_ALL_G`: unique minimal bundle `B_ex` plus `ALL_G_LIFT` (9 leaves, 9 cuts).
- `GAP_TARGET`: 7 minimal bundles and 18 minimal cuts.
- The earlier 8-leaf existence bundle is insufficient (intersection 2, symmetric difference 12, Jaccard `2/14 = 1/7`).
- With the printed package accepted, the existence/Clay bundle has 7 leaves and 7 cuts, and the all-group bundle has 8 cuts.
- Parameter witness: `D' gamma^2 = 45/686` is feasible at `beta_B = 1/7` and `1/10` and fails at `1/100`; maximal `gamma^2 = 10/49`.

## 6. Corruption controls

Twelve controls verify that each detector rejects a deliberate corruption while accepting the clean input: `c` changed from `1/8192` to `1/8191`; `q` changed from `3416/3425` to `3416/3424`; reversed dyadic erratum direction; claimed `exp(-10) > delta`; a false root bracket at `0.0027`; an exists/forall quantifier swap; an actual-Wilson row relabelled as proved; removal of "not actual 4D Wilson" from a model-class row; a tampered summary log; a tampered source hash; dropping `R47` from the OS-base rule (bundle shrinks 8 to 7); and a detailed-balance mutation of the transfer matrix.

## 7. Reproduction and scope

The certificate is deterministic, uses only the Python standard library, reads only the pinned snapshot files, uses no network, and reports `SUMMARY PASS=111 FAIL=0` and `CORRUPTION PASS=12 FAIL=0`. Its guarantees are snapshot-bound: any drift in the audited sources breaks the SHA-256 manifest check.

Scope limit: the audit certifies exact constants, finite-dimensional and model-class algebra, source fidelity, quantifier order, scope cards and graph logic. It does not prove or refute actual four-dimensional SU(2) Wilson existence, continuum UV-OS, OS/Wightman reconstruction, uniqueness, mass gap or the Clay conjecture; all of those remain open. The known editorial and specification clarifications (formal convergence/regularity clauses, renormalized nontriviality scope, dyadic-side quantifier and graph-target obligations) do not change any certified constant and are consistent with the open status.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
