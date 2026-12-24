# Kernel-checked rational core for exact-product SDPI thresholds and Cor. 102 constants

This report adds a machine-checked finite-rational core for the exact-product
boundary thresholds and Cor. 102 arithmetic in the SDPI Gram chain. All new
statements are exact rational theorems in an Init-only Lean 4 module importing
the public rational SDPI tower core; no Mathlib is used. A separate pure-stdlib
Python certificate checks every rational bracket from scratch and audits the
Lean source, axioms, and statement mapping.

## 1. Exact-product boundary threshold brackets

For the dyadic exact-product optimizer at `a=0`, `n0=2`, `K0=0`, the boundary
`m=1-a` is optimal exactly when

  q1(K1) = 2 K1 * sum_{k>=0} 1/(2^{k+1}+K1) <= 1.

The new module proves finite-prefix tail bounds and, for every prefix length M,

  2*(5941/10000) * sum_{k=0}^{15+M} 1/(2^{k+1}+5941/10000) < 1,
  1 < 2*(5942/10000) * sum_{k=0}^{15+M} 1/(2^{k+1}+5942/10000).

The proof uses sixteen rounded rational term bounds at denominator 10^8 plus
the proven geometric tail `sum_{k>=N} 1/2^{k+1} <= 1/2^N`. Since every summand
is increasing in K1, the exact-product boundary threshold satisfies

  5941/10000 < K1** < 5942/10000,
  K1** = 0.5941737945637519... .

For the n^{-2} leakage branch the boundary equation is

  q2(K1) = 2 K1 * sum_{l>=0} 1/(4^{l+1}+K1) <= 1.

With nine rounded terms at denominator 10^8 and the proven geometric tail
`1/4^9`, the module proves for every M:

  2*(20834/10000) * sum_{l=0}^{8+M} 1/(4^{l+1}+20834/10000) < 1,
  1 < 2*(20835/10000) * sum_{l=0}^{8+M} 1/(4^{l+1}+20835/10000),

hence

  20834/10000 < K1**(n^{-2}) < 20835/10000,
  K1**(n^{-2}) = 2.083448863991305... .

Both brackets are exact rational certificates; the decimal roots are numerical
labels only.

## 2. Cor. 102 rational propagation constants

Define `mImp w E l = w/(16*E*l)` and `mCor w E l = 16*w/(625*E*l)`. The module
proves the exact ratio identity `256*mImp w E l = 625*mCor w E l`, and with
`w = 6324/100000` (a certified lower bound on the benchmark Phi), `E = 739/100`
(a rational upper bound on e^2, with e < 27182819/10000000 verified by an exact
partial exponential sum), and `l = 2`:

  mImp > 267/1000000,   mCor > 109/1000000.

It also proves the rational comparisons

  8/(625*(739/100)) < 61407/23338112,
  9/3416 - (1/2)*(9/3416)^2 = 61407/23338112,
  61407/23338112 < 1/(32*(739/100)),
  311/1000 < 16*(739/100)*(61407/23338112).

Thus literal Cor. 102 cannot reach the Smith rational target for any Gamma>=1,
while matching it with the repaired constant requires Phi > 311/1000; the
benchmark value is below this threshold.

For the benchmark `(K0,K1,n0,a,m) = (0,1,2,0,7/5)`, the exact-product factors
obey `C_B*(n_k) <= 1 + (12/7)/2^k`. Using the public dyadic product bound with
a tail split at `M=15`, exact Fraction arithmetic gives

  Gamma_inf <= 6806191816883305631446782934603382571421696 /
               1033056145552226526340039634283707427429875,
  Phi(7/5) >= 5165280727761132631700198171418537137149375 /
               81674301802599667577361395215240590857060352
             > 6324/100000.

`M=15` is the first valid tail shift reaching this bound; all smaller shifts
fail the sensitivity check.

## 3. Explicit rational counterexamples and calibration

The module proves, for the diagonal block `A=D=I2`, `C=diag(1/2,0)`,
`Bc=diag(1,2)`, exact values `beta=2`, `beta0=2`, `kappa=1/4`, hence
`beta = 2 < 8/3 = beta0/(1-kappa)`. Only the inequality
`beta <= beta0/(1-kappa)` holds for general blocks; scalar blocks satisfy
equality. For `A=diag(1,1)`, `D=diag(1,2)`, `C=diag(0,1/2)`, `Bc=I`, the module
certifies `beta=8/7`, `deltaSq=4/49`, `kappa=1/8`, `beta(2)=6/5` and the strict
gap `6/245 = 60/49 - 6/5`. The scalar calibration block
`(A,C,D,Bc)=(1,1/3,10/9,11/10)` has `beta=11/9`, `deltaSq=11/90` and frontier
`77/60` at `CA=3`.

## 4. Verification, axioms, and scope

- New Lean module: 34 theorems, 0 `sorry`, 0 custom axioms, 0 `native_decide`,
  0 `unsafe`; compiles exit 0 with the pinned Lean toolchain.
- Axiom audit: all 34 declarations depend only on
  `[propext, Classical.choice, Quot.sound]`; no `sorryAx` or compiler trust
  axioms.
- Independent certificate: pure Python 3 stdlib, deterministic, exact
  `Fraction` arithmetic; all checks pass, including corruption controls for
  both threshold brackets, rounded-digit certificates, the benchmark shift,
  the Cor. 102 bounds, and injected forbidden Lean tokens.
- Acyclicity check: the Cor. 102 dependency graph (15 nodes) is acyclic; the
  open Wilson inputs `(M1)-(M4)`, `(H1)`, diagonal limit/regularity appear only
  as unproved roots, never as proved nodes.
- Inherited documentation flag: the public tree still contains two files with
  code `sorry` placeholders while its formalization note asserts sorry-avoidance;
  this report does not modify them.

All statements here are exact rational algebra/finite-prefix certificates or
conditional consumer arithmetic. No actual 4D SU(2) Wilson estimate, continuum
mass gap, or Clay-problem statement is proved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
