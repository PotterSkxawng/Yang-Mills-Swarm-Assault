# SU(2) counterexample to a claimed n'-link response norm and per-cube bound in layered separators

**Scope:** exact compact-group / SU(2) operator algebra in the full-support latent-parity layered pure-link model, finite-group/cubic-anchor exact enumeration, and finite-group counting. Nothing here is a 4D SU(2) Wilson lattice-Gibbs or continuum theorem; all actual-Wilson targets remain open.

## Counterexample to the claimed response norm

For the full-support layered measure on a 4-torus with compact group `G`, real central mean-zero class function `g`, and cube side `n'`, define the `n'`-link response operator

```
(R_g phi)(D) = integral conj(phi(U_1,...,U_{n'})) g(U_1 ... U_{n'} D) dU_1...dU_{n'}.
```

A recent analysis claimed `||R_g|| = max_rho |c_rho| / d_rho^{(n'+1)/2}` (where `g = sum c_rho chi_rho`) and, for `SU(2)` and `g = Tr_fund`, `beta_{n'}^2 = 2^{-(n'+1)}`, giving a local Poincare rate `127/128` at `m=1/2, n'=4`.

Take `G = SU(2)`, `g = chi_{1/2} = Tr_fund` (`c_{1/2}=1`, `d=2`, variance `v=1`), and for every `n' >= 1` the normalized mode

```
phi_{n'}(U_1,...,U_{n'}) = chi_{1/2}(U_1 U_2 ... U_{n'}).
```

The product of independent Haar variables is Haar, so `||phi_{n'}||_2 = 1`. Schur orthogonality for the fundamental representation gives

```
(R_g phi_{n'})(D) = integral overline{chi_{1/2}(W)} chi_{1/2}(W D) dW = (1/2) chi_{1/2}(D),
||R_g phi_{n'}||_2^2 = 1/4.
```

Thus `||R_g||^2 >= 1/4` for every `n'`, contradicting the claimed `2^{-(n'+1)}` (which is `1/8` at `n'=2`, `1/32` at `n'=4`, and tends to 0). The intermediate spin index in the product character combines coherently; a computation using individual chain modes misses this sum. The identity is also verified exactly on the binary tetrahedral subgroup `2T` of `SU(2)` by enumerating all pairs and all group elements in exact rational arithmetic.

The correct operator norm is the single-link convolution norm `Lambda(g) = max_rho |c_rho|/d_rho`, independent of `n'`. For `SU(2)`, `g = Tr_fund`, `Lambda = 1/2`.

## Counterexample to the claimed sharp per-cube ceiling

For a cube hitting one full `n'`-link inside segment and a time slice with `K` non-hit lines, the conditional expectation of the same mode is

```
P_x phi_{n'} = m delta_K(D) (R_g phi_{n'})(D) phi_out,
||P_x phi_{n'}||^2 = m^2 E[delta_K^2] ||R_g phi_{n'}||^2 = m^2 rho_K (1/4).
```

For `K=1`, `rho_1 = m^2 v`; since `delta_K` is a posterior mean martingale, `rho_K` is nondecreasing, so `rho_K >= m^2 v`. At `m=1/2`, `v=1`, and the legal geometry `n'=4` (`K >= 240`), this gives

```
||P_x phi_4||^2 >= (1/4)(1/4)(1/4) = 1/64,
```

whereas the claimed sharp per-cube ceiling at `n'=4` is `m^2 beta_4^2 = (1/4)(1/32) = 1/128`. Hence `1/64 > 1/128` refutes the claimed sharp per-cube ceiling for `n'=4` (and for every `n' >= 4`).

## Consequence for the advertised SU(2) rate

The valid compact-group rate is `1 - m^2 Lambda(g)^2 rho_K`. For `SU(2)`, `g = Tr_fund`, `Lambda=1/2`, at `m=1/2` this is at most `63/64` for `K=1` (`rho_1=1/4`) and has uniform-in-geometry value `15/16`. Both are strictly weaker than the claimed `127/128 = 1 - 1/128`. The advertised `127/128` rate and the `beta_{n'}` response parameter must not be used. The forward-separator conclusion (`C_A -> infinity` and failure of the composite split) does not rely on the false response bound and survives with the corrected rate.

## Robustness checks on other load-bearing statements

The following exact checks found no counterexample:

- **Cut-interior inequality** `(n'-1) N_cut <= 8 N_I`: verified by exact 4D cube-anchor enumeration for single, collinear, perpendicular, 4-star, 8-star and unit-plaquette supports at `n'=2,4,6`, for all 255 nonempty subsets of the 8-star at `n'=4`, and all 15 nonempty subsets of a plaquette at `n'=4,6`.
- **Flat-layer phase staircase:** exact rational Taylor bounds give `1027 e^{2/2055} < 1028` and `1029 < 1028 e^{2/2055} < 1030`, certifying the first failing holonomy counts `1028` and `1030` at orders `1027` and `1028`, and `15 log(1028/1027) > 2/137 > 15 log(1029/1028)`. The nonabelian realizations `C_79 semidirect C_13` and `C_257 semidirect C_4` have the required free orbit sizes 13 and 4. Minor source erratum: the text prints the two-tuple count `(79^2-1)/13 = 480`; the needed four-tuple orbit reservoir is `(79^4-1)/13 = 2,996,160` (still at least 79; the theorem is unaffected). A first failing union of size `1030` in `C_257 semidirect C_4` is realizable as one size-257 orbit, 193 size-4 orbits and the identity.
- **Finite-group flat-sector census:** brute-force commuting 4-tuple counts for `C2,C3,C4,C5,V4,C6,S3,D8,Q8,A4` equal `16,81,256,625,256,1296,126,736,736,576`; all satisfy `N_4 >= 15|G|-14 >= 8|G|`, and nonabelian `kappa_3 = N_4/|G|` equals `21` for `S_3`, `92` for `D_8` and `Q_8`, and `48` for `A_4`.
- **Parity posterior constants:** `rho_K(1/2) = 1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033` for `K=1,2,3,4,6,8`, monotone through `K=12`; for `K=240`, `d_max = (3^240-1)/(3^240+1)` gives `1/16 < m^2 d_max^2 < 1/4` and repaired crossing-mode rate above `3/4`.
- **Scalar forcing frontier:** numerical summation at `N=60000` is consistent with `T_N ~ (ln N)^{1-q}` for `q in (0,1)` (ratio `1.06` at `q=1/2`), confirming removal of a spurious `1/(1-q)` factor and `T_N ~ 1` at `q=1` (value `1.07`).

## Reproduction

A self-contained pure-Python standard-library script with exact rational/integer arithmetic (one labelled floating-point sanity check for the frontier) returns 190 passed and 0 failed checks.

## What is not claimed

No actual finite-beta 4D SU(2) Wilson `E`, `(B_tun)`, `(H1)`, `(H2)_diag`, `BP_loc`, coherence, mass-gap or continuum statement is proved or refuted here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
