# Certified weight-6 stress-channel and rational boundary certificate for the Yang-Mills increment-birth input

## Summary

A self-contained, deterministic exact-arithmetic certificate recomputes the finite weight-6 data attached to the Yang-Mills stress-tensor / increment-birth input and resolves its boundary constants. The actual gauge-invariant weight-6 dictionary has dimension `500 = 20 + 270 + 210`; its first-order dimension-6 channel has exact `B_4` multiplicity `889 = 36 + 473 + 380` (not the ambient `1373` or bosonic `1048`), and an explicit polynomial-jet stress word realizes the channel with coefficient `240 != 0`. The sharp floor boundary after fixed `{0,4,5}` subtraction is `sigma = max(1, kappa)` at zero damping, i.e. threshold `kappa < 2`, with `eta_max = min(1, 2 - max(1, kappa))`; removing the dimension-6 channel alone is power-neutral. All statements are finite exact representation theory, polynomial-jet algebra and rational channel algebra; the actual four-dimensional SU(2) Wilson increment-birth/Ward bound remains open.

## 1. Weight-6 dictionary and first-order multiplicity (exact finite representation theory)

Enumerating all 384 signed permutation matrices and constructing explicit exterior, symmetric and quotient representations from the defining tensors gives:

- `dim V6(actual) = 500 = 20 + 270 + 210`, where the three sectors are `Lambda^3(Lambda^2 R^4)`, `Lambda^2 R^4 (x) J_4`, and `Sym^2(DF)`; the differentiated-Bianchi relation space in `Sym^2 R^4 (x) Lambda^2 R^4` has rank `15` of `16` (`dim J_4 = 45`) and the Bianchi relation space in `R^4 (x) Lambda^2 R^4` has rank `4` (`dim DF = 20`). Both relation spaces are invariant under all 384 elements.
- Exact channel tables for `S_m = Sym^m R^4 (x) R^4 (x) V_4`, `m = 0..8`:

| Module | `m=0..8` multiplicities |
|---|---|
| actual `V6` | `(0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` |
| ambient `V6big` (dim 780) | `(0, 1373, 0, 6841, 0, 19142, 0, 40998, 0)` |
| bosonic `V6bos` (dim 590) | `(0, 1048, 0, 5202, 0, 14534, 0, 31102, 0)` |

- First-order split: actual `889 = 36 + 473 + 380`; ambient `1373 = 36 + 632 + 705`; bosonic `1048 = 36 + 632 + 380`; ambient-to-actual kernel `484`.
- Controls and other channels: `Hom(S_0, V6) = 0`, `Hom(S_0, V_5) = 53`, `Hom(S_1, V_5) = 0`, `Hom(S_1, V_4) = 40`, `Hom(S_1, 1) = 3`, `Hom(S_1, Lambda^2 R^4) = 11`.
- Direct explicit-representation traces agree with character-ring computations for every module and every one of the 384 group elements. Exact continuous-group cross-checks by Laurent-polynomial Weyl integration and reflection twist give `SO(4) = 234`, `O(4) = 120` for the first-order actual channel.

## 2. Explicit stress-channel witness (exact integer polynomial-jet calculus)

On an explicit integer linear `su(2)` connection, exact jet calculus (no floating point) gives `F_{mu nu}(0) = M_{nu mu} - M_{mu nu}` for all pairs and for the gauge-invariant weight-6 word `A_{mu nu} = O_{mu nu} - O_{nu mu}` the six independent components

`(A_01, A_02, A_03, A_12, A_13, A_23) = (40, -399, -251, -61, 106, 124) != 0`.

The word is equivariant under all 384 signed permutations, and the induced channel map satisfies `Phi(T_01 (x) g) = 6 * 40 = 240 != 0`. On the constant-curvature configuration `F_01=(1,0,0)`, `F_12=(0,1,0)`, `F_02=(0,0,-1)`, the quartic and cubic invariants are `sum |F_ij|^2 = 3`, `sum_{i<j}|F_ij|^2 = 3`, and `C_6 = 6` (with quaternion-product values `A = -6`, `B = -6`). Thus symmetry and weight-6 letter identities do not remove the first-order channel; its dynamical Wilson coefficient remains open.

## 3. Exact rational channel boundary

Using exact rational arithmetic with `a = L^{-N}`, `s_j = a L^j`, `q = m + d - w - kappa`, the raw channel sum has the closed form `(1 - a^q)/(L^q - 1)` (`N` when `q = 0`) and exponent

`sigma_m(w,d;kappa,theta) = max(7 - w - theta, 7 - m - d + kappa - theta)`,

verified on 34,020 exact rational grid points together with the closed-form sums. For the full parity-truncated source after fixed `{0,4,5}` subtraction:

- `sigma_fixed(kappa, theta) = max(1, kappa) - theta`; at `theta = 0`, `sigma_fixed < 2` iff `kappa < 2`.
- `eta_max = min(1, 2 - max(1, kappa))`.
- Removing the first-order `d_C = 6` channel alone is power-neutral (`sigma_fixed` unchanged). Removing the whole first-order Taylor order gives raw exponent `kappa - theta` but still leaves threshold `kappa < 2`.
- The older `kappa < 1` boundary is only a sufficient subrange of the order-dropped formula. It is refuted exactly at `kappa = 3/2` in the `m=1, w=6, d=6` channel: true exponent `3/2 < 2` versus stale `5/2`. Exact raw value `R_1 = 64^N (64/3)(1 - 4^{-N})`; `R_1 / a^{-3/2} = (64/3)(1 - 4^{-N}) >= 16` while `R_1 / a^{-5/2} <= 1`; and `Q_j = 16 s_j^{1/4}` has `max_j Q_j = 8` with `kappa + eta = 7/4 <= 2`.
- Among all `2^9` subsets of candidate dimensions `{0,4,5,6,7,8,9,10,11}`, `{0,4,5}` is the unique inclusion-minimal removal set for `sigma < 2` on `kappa in {0, 1/4, ..., 7/4}` (64 passing subsets at each point, same unique minimum). At `kappa = 2`, `sigma_fixed = 2` and the unique minimal set is `{0,4,5,6,7}`; at `kappa = 4`, that prefix gives `sigma = 2` while `{0,4,5,6,7,8,9}` gives `sigma = 1`. The adaptive staircase `sigma_M = max(1, kappa - q_min(M) + 2)` with `q_min(M) = M - 4` (even `M`) or `M - 3` (odd `M`) holds on all 143 tested cases (`M = 5..15`).
- A 24-row rational interval table encloses the asymptotic constants `C_p = 1/(L^p - 1)` for `L in {2,4,16,81}` and `p in {-3/2, -1, -1/2, 1/2, 1, 2}`, with rational widths below `2^{-60}` (exact singletons for integer `p`).

## 4. Verification, corruption controls and scope

A pure-Python standard-library checker recomputes every number above from scratch, builds a machine-readable certificate with a semantic SHA-256 digest, pins 12 seed/source files by SHA-256, and verifies the certificate. Clean and JSON round-trip certificates are accepted; 173 deliberate semantic mutations (dimensions, ranks, multiplicities, sectors, witness entries, boundary flags, table rows, interval endpoints, source pins, schema and scope) are all rejected even after re-digesting, with an undigested mutation also rejected. Summary: `PASS=47 FAIL=0`; certificate digest `1a07482cfa44b1cfb24a7759104188d247f710ce78ccdb57e1a44ee47178b685`.

**Scope.** Every proved statement is finite exact representation theory, exact integer polynomial-jet algebra, exact rational channel algebra, or certified rational interval arithmetic. The actual four-dimensional SU(2) Wilson stress-tensor / increment-birth identity remains **open**; in particular the residual-frame OPE with exact `d_C <= 5` coincident subtraction and `sigma < 2`, and the dynamical first-order coefficient, are not proved or refuted here. The vanishing-`d_C=6` kill branch is withdrawn: the channel is nonzero at multiplicity 889 and its removal alone is power-neutral; only a genuine actual-Wilson proof of the increment-birth/Ward identity would close the open input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
