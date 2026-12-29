# Smith E / Mass-Gap / (H2) / BP_loc Consumer DAG: Exact Constants and Missing Hypotheses

## Summary

This bridge card assembles the accepted conditional route from the finite-volume estimate `E` and the One-Cube block-spin inequality `(H2)` to a continuum mass gap, together with the independent cutoff-scaling route, and records every exact constant and every OPEN actual-Wilson hypothesis. No actual 4D SU(2) Wilson existence, uniqueness, continuum, mass-gap or Clay theorem is claimed: all load-bearing Wilson leaves remain OPEN.

## 1. Consumer DAG refinement

The coarse six-leaf consumer graph has open leaves `E`, `H2_DIAG`, `DEF44_LIMIT`, `AC_REGULARITY`, `SMITH_EXISTENCE_STACK`, `SMITH_OS_WIGHTMAN`. Its minimal sufficient route bundles are

- `R_E = {E, SMITH_EXISTENCE_STACK, SMITH_OS_WIGHTMAN}` (3 leaves),
- `R_H2 = {H2_DIAG, DEF44_LIMIT, AC_REGULARITY, SMITH_EXISTENCE_STACK, SMITH_OS_WIGHTMAN}` (5 leaves),

and its five minimal cut sets are `{SMITH_EXISTENCE_STACK}`, `{SMITH_OS_WIGHTMAN}`, `{E,H2_DIAG}`, `{E,DEF44_LIMIT}`, `{E,AC_REGULARITY}`. The six-leaf union is complete and sufficient but not inclusion-minimal.

Refining the two coarse Smith rows to the repaired atomic existence bundle
`B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves) gives:

- `R_E` refines exactly to `B_ex`;
- `R_H2` refines to the non-minimal 11-leaf superset `B_ex ∪ {H2_DIAG, DEF44_LIMIT, AC_REGULARITY}`;
- the full Clay target has the unique minimal bundle `B_ex` (size 8) and eight singleton cuts; the gap-only target keeps two atomic bundles `{E_WILSON}` and `{H2_DIAG, DEF44_LIMIT, AC_REGULARITY}` (and, with the full Wall-II menu, 7 bundles / 18 cuts; every cut contains `E_WILSON`).

**Source-fidelity warning.** The literal coarse item list ("Smith existence stack" = Balaban B1-B3, OPE input, increment-birth/stress, transfer/L10; "Smith OS/Wightman extras" = covariance/clustering, stress-tensor/OPE short-distance law, reconstruction) is insufficient against the repaired graph: it omits `R47` and the four frame/sharp-time leaves `{AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` and over-counts the OPE input `I1_OPE`, which feeds only `OPE_WORD`. Adding `R47` alone still leaves existence underivable; adding `R47` plus the four frame/sharp-time leaves makes the list sufficient.

## 2. E-card (`PROVED-CONDITIONAL` on quoted Smith inputs; `E` OPEN)

Setting: `G=SU(2)`, fundamental representation, odd block factor `L>=13`, odd modulus `M_B`, terminal `h>=h_F`, spacing `a_N=L^{-N}`, exact-shooting coupling `beta_N(h)`, periodic 4-tori of side `S`, raw Wilson partition functions `Z_N(S)`.

`D_N(h;S) := 16 log Z_N(S) - log Z_N(2S)`.
`(E)`: exists `ell_0` and `K` with `D_N(h;ell_0) <= 2/137` for all `N>=K`.
`Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`.
`x_*^E`: unique positive root of `Phi_*(x)=2/137`.
`(B_*(x))`: exists `s` and `K` with `theta_N^cub(s) <= e^x-1` for all `N>=K`.

**Theorem (conditional on quoted Smith Prop. 4.36, Lemma 10.75, v4 Lemma 34/PSTS positivity):** `(E) <=> (B_*(x))` for every `x in [delta_10^max, x_*^E]`.

Exact constants:

| Constant | Value / bracket |
|---|---|
| `D_*` | `2/137 = 0.0145985401459854...` |
| `C_*` | `1708/25 = 68.32` |
| `q_max = C_* D_*` | `3416/3425 = 0.9973722627...`, `1-q_max=9/3425` |
| `log(1/q_max) = log(3425/3416)` | `0.002631195787...` |
| `delta_9^max` | `3.80525e-3 > x_*^E` |
| `delta_10^max = (25/1708)(3416/3425)^1024` | `9.892662648326594e-4` |
| `delta_11^max` | `6.686121378e-5 < 1/8192 < 1/4097` |
| `delta_12^max` | `3.054192247e-7` |
| `x_*^E` | `0.002711571818314...`; rational bracket `[2711571818314/10^15, 2711571818315/10^15]` |
| `s_* = e^{x_*^E}-1` | `0.002715251454291...` |
| `x_0 = 13/5000` | `0.0026`; `Phi_*(x_0) <= 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441... < 2/137`; `(E) <=> (B_*(x_0))` |
| `x_M = g^{-1}(1/4097)` | `1.22047966213e-4`; `g'(1) = -0.36345766... < 0`; `g` increasing only on `[0,ln 2]` |
| `c=1/8192`, `delta=e^c-1` | `1.220703125e-4`, `1.2207776338377108e-4`; `eps_c=log(1+delta^2)=1.4902980...e-8`; `2c-1/4097=1/16781312` |

Ordering: `delta_11^max < 1/8192 < 1/4097 < delta_10^max < 13/5000 < x_*^E < delta_9^max`. Hence `j=11` is the first dyadic level below both `1/8192` and `1/4097`, and `j=10` is the first below `x_*^E`.

Consumer corollary (conditional on quoted Smith Prop. 10.76/Thm. 10.18 and the existence stack): `E` at `ell_0` yields uniform dyadic transfer gap `m_{ell_0} := ell_0^{-1} log(1/q) >= ell_0^{-1} log(3425/3416)`, `ker H = C Omega`, `spec H subset {0} union [m_{ell_0}, infinity)` on the constructed Smith Hilbert space. `E` is a finite-volume sufficient estimate, not a mass-gap equivalence; the converse `mass gap => E` is unproved.

**Class-only guardrail.** For positive gauge-invariant `K` with `mI <= K <= MI` (`m=e^{-beta P}`, `M=e^{beta P}`) and diagonal link operator `D` with spectrum `d_0>=d_1>=...`, the exact class infimum is `min X_T = log(1 + e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)`, attained by `K_* = mI+(M-m)P_0`. At `beta=1,L=1`, `A_2=1.713115041e-5 < 0.141 delta`, `A_3 in (6.526207878e-9,6.526223088e-9) < 5.35e-5 delta`, while `e^{-6}Q_1 = 2.81592899e-3 > delta` (`Q_1 in (1.136,1.137)`). Any proof of the tuned-box ceiling using only `mI<=K<=MI` and the spectrum of `D` therefore fails at `T>=2`; a proof must use Wilson-specific structure of `K` or certify an actual finite box at `T>=2`.

## 3. H2 / BP_loc card (`PROVED-CONDITIONAL`; `(H2)_diag` OPEN)

With `(H1)` (`BP(n_0,varpi_0)`, `varpi_0=1/2` for Cor. 166 diagonal tori/couplings) and `(H2)` for `j=1..k` with uniform `C_A`, `prod C_{B,i} <= Gamma`, one obtains `BP(n_k,varpi)` with
`varpi = min(varpi_0, 1/C_A)/Gamma`, and `BP_loc(n_k,varpi)`. With the diagonal `Def.-44` limit (`H != C Omega`) and uniform `Z`/AC regularity, `sigma(H) subset {0} union [m, infinity)` with `0` simple, where
`m(n) = varpi/(e^2 q_n ell)`, `q_n = (2+1/n)^4`.

- Baseline (any `n_k>=2`): `m_* = 16 varpi/(625 e^2 ell)` - exactly the `n=2` value, sharp for bounded `n_k`.
- Improved (only if `n_k -> infinity`): `m_*^{imp} = varpi/(16 e^2 ell)`; ratio `625/256 = 2.44140625`.
- For all `n>=2`: `16/625 <= 1/q_n < 1/16`, strictly increasing; `1/q_2 = 16/625`; `1/q_100 = 100^4/201^4`.
- `varpi` attains its maximum `1/2` iff `C_A <= 2` and `Gamma = 1`.

Quantifier warnings: `(H1)` is quoted on diagonal tori/couplings in its stated range; `E` uses exact-shooting `beta_N(h)`; `BP_loc` uses all large tori with `n_k a_k <= ell`; mixing cutoff families needs a named tuning/geometry bridge. `(H2)` alone gives no coarsest-scale control (flat-Haar refinement satisfies it with `C_A=C_B=Gamma=1` while `(H1)`/`BP` fail). Neither `E => H2` nor `H2 => E` is proved; bridges `FB`/`RB` are separate open hypotheses.

## 4. Route C: cutoff-scaling gap theorem and nontriviality

Hypotheses along `N_k->infinity`, `s_k->infinity`, `a_k=1/N_k`, `gamma_k=-log lambda_{1,k}`, `Delta_k=N_k gamma_k`:

- `(E-OS)_sub`: a subsequential OS-admissible reflection-positive scaling-limit state `omega` (weak convergence of bounded local observables, convergence of time-separated correlations at physical separation `t_k/N_k -> tau`, translation invariance, Euclidean invariance, standard OS regularity/cyclicity).
- `(UG-W)_sub(c)`: exists `c>0` with `Delta_k >= c` eventually along the sequence.
- `(NT)`: exists bounded local real `f` with `Var_omega(f)>0` (equivalently finite-volume `Var_{omega_k}(f) >= v>0` eventually, `(NT-W)`).

**Lemma A.** `Var_omega(f) = sum_{j>=1} w_j`, `C_f(t) = sum_{j>=1} lambda_j^t w_j`, and `gamma >= c/N` iff `C_f(1) <= e^{-c/N} Var_omega(f)` for all bounded real `f`. Thus `(UG-W)_sub(c)` is exactly a uniform one-step Poincare inequality.

**Lemma B.** Exponential decay `|omega(f tau_tau f)-omega(f)^2| <= C_f e^{-c tau}` forces `P_{[0,c)}(H) = |Omega><Omega|`; with `(NT)`, `H` restricted to `Omega^{perp}` is nonzero with spectrum in `[c, infinity)`.

**Theorem 1.** `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial translation-invariant reflection-positive continuum theory with unique vacuum and mass gap at least `c`.

**Theorem 2 (exact rational trivial-limit family; counterexample).** For `N>=2`, set
`p_N = 2(N-1)/(N(2N+1))`, `q_N = 2/(N(2N+1))`, `K_N = [[1-p_N,p_N],[q_N,1-q_N]]`, `pi_N=(1/N,1-1/N)`. Then `K_N` is strictly positive, stochastic, reversible and positive semidefinite with eigenvalues `1` and `r_N=(2N-1)/(2N+1)`. Its rescaled gap `Delta_N = N log((2N+1)/(2N-1))` satisfies `1 < Delta_N <= 2N/(2N-1) -> 1`, so `(UG-W)_sub(c)` holds for every `0<c<=1`. `Var_{omega_N}(f) = ((N-1)/N^2)(f_1-f_2)^2` and `C_{f,N}(t)=Var r_N^t -> 0` at physical separation, so the limit state is the trivial one-dimensional state and `(NT)` fails. The one-box trace bound also holds: `X_N(10) = log(1+r_N^{10N}) <= log(1+e^{-10}) < log(1+delta) = c = 1/8192`. At `N=100`: `Delta_100=1.000008...`, `r_100^100=0.367876...`, trivial `C_100(100)=0.0036419...`.

**Theorem 3 (nontrivial companion).** `p_N=q_N=1/(2N+1)` with `pi=(1/2,1/2)` has the same eigenvalues `1,r_N` and gap `Delta_N`, `Var=1/4`, `C_{f,N}(t)=(1/4) r_N^t`, limit `(1/4)e^{-tau}`, mass gap exactly `1`, and `(NT)` holds; at `N=100`, `C_100^{nt}(100)=0.091969...`. Thus `(NT)` is logically necessary and cannot be replaced by the one-box trace bound; spectral data alone do not determine nontriviality.

## 5. Missing-hypothesis register (all OPEN for actual 4D SU(2) Wilson)

- `E` / `B_*` / FVC (finite-volume estimate class).
- `(H2)_diag` with uniform `C_A` and summable `Gamma`.
- `Def.-44` diagonal limit existence and nontriviality (`H != C Omega`).
- Uniform `Z`/AC regularity.
- Smith existence bundle atoms: `BALABAN_B1_B3`, `R47`, `I2_STRESS`, together with transfer/L10 containment (`I1_OPE` is OPE-only, non-load-bearing for Clay).
- Smith OS/Wightman atoms: `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME` (and E1 covariance/E4 clustering, stress-tensor/OPE short-distance law, full reconstruction/nontriviality).
- Route C: `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT-W)`.
- Quoted inputs not verified here: Smith Prop. 4.36, Lemma 10.75, v4 Lemma 34/PSTS positivity, Prop. 10.76/Thm. 10.18; One-Cube Cor. 166, Cor. 102, Thm. 84(i), repaired Thm. A'/B2; standard OS reconstruction.
- Unproved bridges: `E <-> H2`, `FB`/`RB` between `E` and `BP_loc`, and Route C vs Smith/One-Cube.

## 6. Errata carried into the consumer card

1. Quote `E <=> B_*(x)` as conditional on quoted Smith inputs, never as unconditional or as `mass gap <=> B_*`.
2. The six-leaf consumer set is complete but not inclusion-minimal; five minimal cuts.
3. Separate `x_*^E=0.002711571818314...` from `x_M=1.22047966213e-4` (factor 22.22).
4. Use `m(n)=varpi/(e^2(2+1/n)^4 ell)`; quote the improved `1/16` coefficient only if `n_k -> infinity`.
5. Retire factor-7 flux gaps: generic `log(1/q_*)=6.998509...`, orbit-3 `8.097121...`, sevenfold `8.944419...`.
6. `S1_5` is strictly stronger than `E`, not equivalent; retired as target (`D=0.0145967633...<2/137`, ratio `2^{31/32}>1.9`).
7. `g` increases only on `[0,ln 2]`; `g'(1)<0`; thresholds stay in `[0,x_M]`; `eps_c=1.4902980...e-8`.
8. The older 8-leaf existence bundle lacking `R47`, the frames/sharp-time leaves and `E_WILSON` is insufficient; `B_ex` is the repaired unique Clay bundle.
9. Use the formal Route C hypotheses with `(NT)` separate from `(E-OS)_sub`.
10. No class-only proof of `E` from `mI<=K<=MI` plus the spectrum of `D` at `T>=2` can work.

## 7. Verification

Pure Python 3 standard library checker: exact rational arithmetic for all identities and graph enumerations, 120-digit decimal arithmetic with explicit margins for transcendental brackets. Result: `SUMMARY PASS=99 FAIL=0`, including 15/15 mutated-claim corruption controls rejected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
