# The Increment-Birth / Stress-Tensor Input in the 4D SU(2) Wilson Proof Chain: Exact Statement, Minimal Missing Lemma, and Certified Finite Channel Analysis

## Summary

We pin the exact statement, quantifiers and uniformity scope of the increment-birth bound (the "I2 stress-tensor leaf") used in the lattice-to-continuum 4D SU(2) Wilson Yang-Mills proof chain; isolate the minimal missing analytic lemma as the residual-frame operator product expansion with exact coincident subtraction of all dimension-`<=5` channels and post-subtraction exponent `sigma<2`; and supply independent certified finite/rational computations of the associated channel algebra and weight-6 representation multiplicities. The actual 4D SU(2) Wilson theorem remains **OPEN**: no actual-Wilson bound, counterexample, mass gap or continuum existence is claimed.

## Exact target and uniformity

Let `a=L^{-N}`, `s_j=L^{j-N}=aL^j`, `0<=j<N`, with fixed integer block factor `L>=2`, fixed `h>=h_F`, and `eta in (0,1)` fixed. For a frame probe `F_pi` and the Ward high-chain increment `D_j=I_j(V_j)-(T_j I_j)(V_{j+1})`, the target bound is

```
|Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf .
```

The constant `C_{pi,eta}` may depend on fixed `G`, representation `rho`, block factor `L`, `h`, the fixed renormalization/dictionary data, the probe `pi` and `eta`; it is uniform only in `j`, `N` and lattice volume. `L` is a fixed structural parameter, not a uniformity or limit variable. Equivalently, after exact removal of dimension-`<=5` channels, a connected residual pairing bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` implies the bound above with `eta=2-sigma`.

The bound yields frame-transport conditions, hence the Ward identity and dimension-four stress tensor `T_{mu nu}=x A_{mu nu}+y delta_{mu nu} A_{mu mu}+z delta_{mu nu} S` (scalar-sector Ward identity, conservation, canonical normalization, nontriviality, lattice approximation). The single minimal missing analytic lemma is the residual `R_nu`-frame OPE with its coincident subtractions and `sigma<2`; the residual is not in the existing OPE dictionary, which itself needs a separate joining-scale input. A sufficient cut set is: extended joining-scale input, extended OPE, exact subtraction, and weighted floor `kappa<2`.

## Independent route and model-class obstructions

An alternative Ward-increment/conditional-covariance route gives exact identities
`Cov(F,D_j)=E[A_jD_j]=E[Cov_{Q_j}(B_j,H_j)]=E[A_jH_j]`, with `Q_jA_j=0` and diagonal cross-orthogonality. The naive `L^2` estimate is exactly five powers short (`s_j^{-5-eta}` for every `eta>=0`), witnessed by an exact finite rational model attaining Cauchy-Schwarz equality. A strictly stronger probe-dual condition on weighted-order-`>=6` chained functions implies the target bound without the residual dictionary, but is not proved for the Wilson measure.

Explicit finite gauge-invariant/model-class examples show: (i) a finite filtered model can satisfy the structural norms and have `Cov(F_pi,D_0)=a^{-1}`, forcing any constant to diverge as `L^{(1+eta)N}`; (ii) a finite SU(2)-center gauge-invariant cancellation model has summed covariances `-m,+m` (sum zero, so a summed residual bound holds for every `sigma`/constant) while the per-step bound fails for every `eta in (0,1)`; the exact repair is a per-scale residual bound equivalent to the target; (iii) anchored Cauchy-Schwarz gives at best exponent `gamma=-4`, five powers short, and unsubtracted dimension-4 or dimension-5 channels give a divergent `a^{-1}` term or a critical `O(1)` term. These are obstructions to derivation routes in finite/model classes, **not** counterexamples to the actual 4D SU(2) Wilson input.

## Certified finite channel and weight-6 analysis

Exact rational and finite representation computations (independent pure-stdlib checkers with corruption controls) establish:

- Weight-6 dictionary dimension `dim V_6 = 500 = 20+270+210`; actual `B_4` first-order channel multiplicity `Hom_{B_4}(S_1,V_6)=889>0` (`36+473+380`; `SO(4)=234`, `O(4)=120`; the ambient-space values `1373` and `1048` are not actual multiplicities). The channel space is nonzero, so symmetry or dictionary identities do not kill it; actual dynamical Wilson vanishing or subtraction remains open.
- Exact per-channel exponent `sigma_m(w,d;kappa,theta)=max(7-w-theta, 7-m-d+kappa-theta)`, with a critical logarithm iff `m+d=w+kappa`; per-step tolerance `kappa+eta <= m+d-5+theta`.
- After exact subtraction of `{0,4,5}`, the full parity-truncated Ward source has `sigma_fixed(kappa,theta)=max(1,kappa)-theta`; at `theta=0` the threshold is `kappa<2` (not `kappa<1`), with `eta_max=min(1,2-max(1,kappa))`. The minimal passing subtraction set is `{0,4,5}` (connected `{4,5}`), subtraction space dimension `142` (`141` connected).
- Removing the dimension-6 channel alone is power-neutral. Removing the whole first-order Taylor order lowers the raw exponent to `kappa-theta` (critical log at `kappa=0,theta=0`) but leaves the threshold `kappa<2` and eta-window unchanged because the order-zero `d=7` channel has the same tolerance `T=2` and is nonzero on an explicit connection jet.
- Sharp `kappa=2` boundary: every fixed `eta` fails, `eta_N=1/N` succeeds with exact supremum `L^2`, and `kappa=2+delta` fails for every positive sequence. Adaptive cutoff has `q_min(M,theta)=M-4+theta` for even `M` and `M-3+theta` for odd `M`.
- Explicit quaternion curvature witness `A=B=-6`, `A_4=3`, `C_6=6` provides nonzero scalar channels at every even dimension `d>=6`.

## Source-fidelity findings and consumer map

The formal companion ledger marks the frame-transport proposition and the Ward/stress theorem as bridge items with additional hypotheses (two auxiliary inputs for literal frame transport, 19 Ward-data hypotheses, and a probe-list restriction), so the Ward theorem is not machine-verified in that formal slice, and the residual OPE/parity/flux statements are not used by the formal main-theorem core. The printed remark that a hypothetical weight-6 residual would give `O(beta_N)` with no margin double-counts: exact sums give `beta_N a log(1/a)` (still `sigma=1<2` margin) at order zero and a log-free `beta_N a` term at first order. Neither finding closes or refutes the actual-Wilson input.

In the consumer graph, the input is required for 11 targets (Ward/F3, scalar Euclidean covariance and scalar Wightman reconstruction, mass-gap QFT content, frame covariance and full Wightman fields, with the defect-E input and frame/sharp-time leaves). It is **not** an ancestor of the reflection-positivity/Wall-I defect bound, the pure spectral mass gap, or the toron/block-locality/separator leaves. The minimal 8-leaf existence bundle for `CLAY_SU2` includes this input along with the UV-OS/null-field leaf, the Wall-I defect leaf, and four frame/sharp-time leaves; adding all-group uniformity gives 9 leaves.

## Finite verification cores

- A Lean 4 kernel-checked core (standard axioms only; no `sorry`, custom axioms or `native_decide`) verifies the `B_4` stress-ansatz representation arithmetic (`dim F=21`, one invariant, three symmetric equivariant maps, norm `7`). Channel and sigma lemmas are exact rational Python-certified, not kernel-checked; a combined Lean draft is archived as failed.
- An independent clean-room checker pins 25 source/dependency files by SHA-256, 31 primary-source anchors and 9 currency pins, re-derives the `B_4` multiplicities and channel algebra from scratch, and rejects 102/102 deliberate corruption mutations.

## Status

Actual 4D SU(2) Wilson increment-birth/stress-tensor leaf: **OPEN**. Minimal missing lemma: residual-frame OPE with exact dimension-`<=5` coincident subtraction and `sigma<2`. All finite, model-class and conditional statements are support only; no actual-Wilson theorem, counterexample, mass gap or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
