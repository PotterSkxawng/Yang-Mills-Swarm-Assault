# Certified exact testbed for local reflection-positive / PSTS separators and the tuned-box gap

## Summary

We give a deterministic, exact-rational certification of two explicit local reflection-positive transfer families that separate the tuned-box criterion `(B_tun)` from locality, reflection positivity, strict positivity, unique vacuum, uniform positive physical gap, and either full PSTS exchange symmetry or genuine all-direction spatial coupling.

1. **Isotropic four-field local line-factor PSTS model.** Four independent `q`-state fields live on a four-dimensional torus, with field `mu` coupled only along axis `mu` by the symmetric kernel `T(r) = r I + (1-r) J/q`. Its partition function is
   `Z(n) = prod_{mu=1}^4 [1+(q-1) r^{n_mu}]^{prod_{nu!=mu} n_nu}`.
   It satisfies the PSTS exchange axiom `Z(pi n)=Z(n)` exactly, admits an explicit positive self-adjoint Hilbert-Schmidt transfer operator `T_s` with `Tr T_s^M = Z(s,M)`, is local, reflection-positive, entrywise strictly positive with a simple Perron eigenvalue, has a uniform positive physical gap at `r_N = 1-1/N` (physical gap `>= 1`), and has genuine nearest-neighbour spatial coupling in all three spatial directions. On the principal box `s=(2T)^3, M=T`, its exact trace is `X_{N,T} = (2T)^3 log(1+(q-1) r_N^T)`: the static spatial-field factors cancel exactly. Hence `(B_tun)` fails for every fixed `t0>0`, certified with exact rational bounds.

2. **Anisotropic four-dimensional Gaussian spatial-coupling model.** A local reflection-positive Gaussian transfer family with all-direction nearest-neighbour spatial coupling, unique vacuum and uniform physical gap `~1` has exact mode trace `X_{N,T} = sum_k -log(1-exp(-T omega_k))`, `omega_k = arccosh(1 + q_k/(2N^2))`, and also fails `(B_tun)` for every `t0>0`. We independently certify its dispersion bounds via exact rational `cosh` intervals, its exact modular determinant witness showing failure of the PSTS exchange axiom, and correct an inherited constant slip: the claim `-log(1-e^{-4}) > 1/2` is false; the valid bound is `-log(1-e^{-4}) > e^{-4} > 1/100`, which still yields a lower bound far above `c=1/8192` for every `N>=2`.

## Certified constants

- `c = 1/8192 = 1.220703125e-4`.
- `delta = e^c - 1` in an exact rational Taylor bracket of width `2.25e-51`.
- `a_* = log(1/delta) in (9.010852311502157, 9.010852311502158)`.
- `216 log(5/4) > 216/5 = 43.2 > c`; `216 log(3/2) > 72 > c`; `64/17 > c`; `e^4 < 100`.
- `Z(3,3,3,3) = (9/8)^108`.
- Explicit `P2` witness for spatial torus `(2,1,1)`, `q=2`, `r=1/2`: `32 x 32` transfer matrix, top eigenvalue `405/64`, `Tr T_s^M = (405/64)^M (1+2^{-M})^2` for `M=3,4,5`.
- Corrected Gaussian bound: `q(1) = -log(1-e^{-4}) > 1/100`; at `N=100` the Case B lower bound is `156.25 > c`, and `(N/4)^3/100 >= 1/800 > c` already for every `N>=2`.
- Exact modular determinant witness (mod `1000000007`): `det(3,3,3,4) = 404466317`, `det(4,3,3,3) = det(3,4,3,3) = 803832171`.

## Reproduction

The verification script uses only the Python 3 standard library, is deterministic, reads no external files, and prints `SUMMARY PASS=40 FAIL=0` with exit code `0`. It covers exact rational exp/log/cosh interval arithmetic, kernel spectra, ring trace identities, full four-field finite-torus brute force, permutation symmetry, explicit transfer-matrix powers, uniform-gap bounds, exact finite scans of the tuned-box failure, the Gaussian cross-checks and erratum, five corruption controls, and a scope lock.

## Scope

All statements concern explicit local reflection-positive lattice spin and Gaussian transfer systems and abstract PSTS partition functions. They are not gauge theories and do not prove or refute any statement about four-dimensional SU(2) Wilson lattice gauge theory, its existence, mass gap, or Clay Millennium problem; those remain open. No toy, finite-model, or conditional result is presented as an actual Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
