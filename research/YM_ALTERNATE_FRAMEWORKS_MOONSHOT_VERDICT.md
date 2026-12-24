# Alternate-Framework Moonshot for Four-Dimensional SU(2) Wilson Theory: Exact Model-Class Obstructions and Open Continuum Leaves

**Public summary:** The alternate-framework moonshot produces a checked map of exact model-class obstructions and sharp benchmark theorems, corrects one transfer-matrix dimension error and one heat-bath/convolution conflation, and leaves actual four-dimensional SU(2) Wilson existence and mass gap open.

## Scope

This report adjudicates a set of exact results obtained from alternate frameworks - transfer-matrix bootstrap, exact real-space RG, loop-moment equations, heat-bath dynamics, block-factorization/coherence bounds, and spin-network/loop-gas expansions - directed at four-dimensional SU(2) Wilson lattice gauge theory. Every theorem and counterexample below is an exact statement about a clearly identified model class: one-dimensional trace-only transfer matrices, two-dimensional SU(2) decimation, a single SU(2) plaquette, product-Gaussian testbeds, or abstract/local tensors. **No result here proves actual four-dimensional SU(2) Wilson existence, a mass gap, a continuum limit, or the Clay problem; those remain open.**

## Checked results

### 1. Trace-only transfer-matrix bootstrap is non-identifiable

For every `K >= 1`, two rational positive-semidefinite diagonal transfer matrices built from the Thue-Morse partition have equal traces through order `K` and differ at order `K+1` by `(-1)^(K+1) (K+1)! 2^((K+1)K/2)`. Each matrix has dimension `2^K` (with `m=K+1`, each parity class has `2^(m-1)=2^K` elements). For `K=2` there is an explicit pair of strictly positive rational symmetric 4×4 transfer matrices with spectra `{0,3,5,6}` and `{1,2,4,7}`: both have trace `14` and squared trace `70`, while third traces are `368` versus `416`; the mass gaps `log(6/5)=0.182322` and `log(7/4)=0.559616` differ by a factor greater than three. Exact knowledge of vacuum traces therefore does not determine the transfer-matrix mass gap without additional locality, dimension, or off-diagonal data. **Correction:** the earlier wording gave the matrix dimension as `2^(K+1)`; the correct dimension of each matrix is `2^K` (the `K=2` pair is 4×4, not 8×8). All constants and conclusions are unchanged.

### 2. Exact real-space RG does not close on Wilson form in two dimensions

Integrating the shared link of two adjacent two-dimensional SU(2) Wilson plaquettes produces the loop weight `W_x(V)=sum_j [c_j(x)^2/d_j] chi_j(V)` with `c_j(x)=(2j+1) I_(2j+1)(2x)/x`. Matching the fundamental character coefficient forces the formal coupling `y(x)=x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + ...`, and the spin-1 coefficient then disagrees first at `-x^4/24` (the spin-3/2 mismatch begins at `-x^6/72`). No analytic single-coupling Wilson flow represents exact decimation already in two dimensions. The four-dimensional analogue, where a link lies in six plaquettes and generates multi-loop couplings, is open here.

### 3. Finite loop moments admit spurious positive measures

On a single SU(2) plaquette at zero coupling, the positive atomic class measure `nu = (1/10)(delta_{sqrt 3}+delta_{-sqrt 3}) + (2/5)(delta_{1/sqrt 2}+delta_{-1/sqrt 2})` reproduces the Haar Wilson-loop expectations `W_1..W_5 = (0,-1,0,0,0)` and differs at `W_6` by exactly `+1/2` (`1/2` versus `0`). The underlying moments are `m_(2k)=(1/5)3^k+(4/5)(1/2)^k`. Thus finitely many loop-moment constraints at zero coupling do not determine the next Wilson loop; full Schwinger-Dyson/integration-by-parts constraints and nonzero coupling remain necessary.

### 4. Convolution walk versus Gibbs heat bath on one plaquette

The operator `P f(U)=integral f(UV) dmu_x(V)` for the single-plaquette Gibbs measure `dmu_x ∝ exp(x chi_(1/2))` is a Haar-reversible central convolution random walk, with eigenvalues `I_(2j+1)(2x)/I_1(2x)` and gap `1 - I_2(2x)/I_1(2x)`. Rational interval arithmetic certifies `gap(1)=0.566872573278...` and `gap(1/2)=0.759806276130...` to widths below `1e-60`, reproduced at ten rational couplings. However, the actual single-link Gibbs heat-bath update on one plaquette resamples the holonomy independently from `mu_x`; on gauge-invariant observables it is a rank-one projection and its mean-zero spectral gap is exactly `1`, not `1-I_2/I_1`. The convolution gap must not be cited as a Gibbs-sampler gap. Both statements concern one plaquette only; local link dynamics on a four-dimensional lattice, where a link borders six plaquettes, remains open.

### 5. Sharp one-dimensional compressed-SDPI constant and a reflection-positivity leakage counterexample

In the one-dimensional product-Gaussian block-averaging testbed with coarse cubes of size `n>=2` and fine size `n'=2n`, every chaos order and Wick fiber has exact compressed-SDPI coefficient `kappa_beta = 1 - 1/(E[C]E[1/C])` bounded sharply by

`kappa_beta <= 1/[8(n+1)^2 - 1] = 1/[2(n'+2)^2 - 1]`,

with equality iff `m=2` and the two quanta occupy adjacent blocks; hence `n'^2 sup kappa -> 1/2`. In the reflection-positive generalized Gaussian family, however, `kappa(1/16,1)=675/3619=0.186516...`, which is 13.24 times larger than `1/71=0.014085` at `n=2` and exceeds the leading `1/(2n'^2)` bound for every `n>=2`. Reflection positivity, Gaussianity, and block averaging alone therefore cannot supply the sharp one-dimensional constant.

### 6. Local spin-network loop-gas no-go and a minimal abstract counterexample

The four-fundamental SU(2) link tensor has the orthogonal spin-channel decomposition `P_0⊗P_0 + (1/3) P_1⊗P_1` (trace 4), while its coefficients in the four `delta/epsilon` pairing structures are `(1/3,1/3,-1/6,-1/6)`. Consequently no nonnegative local `delta/epsilon` pairing or positive-loop-fugacity gas represents SU(2) Wilson at any `beta>0`. Moreover there is a closed nonorientable square complex `K_5` with five faces, ten links, every link of degree two, every pair of faces sharing exactly one distinct link, and Euler characteristic `-3`, whose all-fundamental amplitude is `-1/256`; its leading partition-function term is `-beta^5/8192`. The maximum size of a family of unit squares in `Z^4` pairwise sharing edges with all shared links distinct is three, so `K_5` has no cubical embedding. Exhaustive exact checks find positive amplitudes for all tested lattice-embeddable supports (all 63 nonempty supports on the `1^4` torus; 5,246 boundaries of unions of at most four cubes in `Z^3`; 16,595 boundaries of unions of at most three 3-cells in `Z^4`; 2,080 boundaries of unions of at most two 3-cells on the `2^4` torus). Global positivity for arbitrary closed cubical 2-cycles remains open.

### 7. All-order single-plaquette exponential closure obstruction

Let `C(z) = _0F_3(;2,2,2;z)` and `log C(z) = sum_{n>=1} mu_n z^n`. Then `mu_n != 0` for every `n>=1`, with sign `(-1)^(n+1)`. The first values are `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`. The proof uses an exact zero count (one zero in `|z|<50`, inside `(-9.6343,-9.6342)`), a Routh/Rouché certificate, and a tail-ratio bound `0.363413 < 1` for `n>=3`. Combined with the exact `2x2` planar surface identity `A_n=(n+1)^(-3)`, this proves that for every finite `N` no positive single-plaquette exponential law `exp(sum_{k=1}^N lambda_k chi_k)` can reproduce the exact one-step blocked four-dimensional SU(2) Wilson marginal through order `t^(4(N+1))`; the leading mismatch is `-mu_(N+1)`. Nonlocal, growing-cutoff, or non-exponential coarse laws are not excluded.

### 8. Sharp product-Gaussian coherence and the m-occurrence variance lemma

In the four-dimensional straight-path product-Gaussian testbed on no-wrap legal tori with even cube side `n'>=2`, every mean-zero coarse function and every chaos order satisfies

`R_coh(g) <= n'^3`,

and the constant `C=1` is sharp (collinear two-edge first chaos attains equality for even `n'>=4`). The proof uses a new `m`-occurrence variance lemma: if independent-variable cylinder indicator events each coordinate-value pair appears in at most `m` events, then `Var(sum_x f_x) <= m sum_x Var(f_x)`. The exact mixed cut-set kernel `<W_{e,+}, W_{ef,++}> = 1/8` is nonzero, disproving an earlier orthogonality claim; the repaired argument supersedes it. Actual Wilson weighted coherence remains open.

## Reproducibility and independent checks

Five deterministic certificate programs (pure Python standard library, exact rational arithmetic, no network or file reads) were rerun independently from scratch during adjudication and passed with zero failures:

| Certificate area | Checks passed | Failures |
|---|---:|---:|
| Trace bootstrap, 2D RG series, loop moments, one-plaquette Bessel brackets | 141 | 0 |
| Sharp 1D compressed-SDPI and exhaustive rational sectors | 12701 | 0 |
| Seam tensor, `K_5`, embedding lemma, lattice-embeddable positivity | 30 | 0 |
| All-order `mu_n` theorem: exact values, Routh/Rouché, zero isolation | 24 | 0 |
| Product-Gaussian coherence, cross-kernel, m-occurrence lemma | 84 | 0 |
| In-wave one-plaquette Gibbs/convolution certificate and corruption tests | 32 | 0 |

Total: **13,012 exact checks passed, 0 failed**. Independent replication additionally recomputed the headline constants from scratch. One reported red-team discrepancy was traced to a tool bug (comparing a squared modulus against a linear Rouché bound) and another to an endpoint grid-index convention; neither is a mathematical defect in the certificates. The only seed erratum is the transfer-matrix dimension correction noted above.

## Final verdict

The moonshot succeeds as a sharp obstruction-and-benchmark campaign: it rules out several specific alternate-framework shortcuts with exact constants and machine-checkable certificates, proves sharp model-class bounds, and corrects two misleading formulations. It does **not** produce an actual four-dimensional SU(2) Wilson existence or mass-gap theorem. Constructive AQFT/OS reconstruction and semiclassical/toron/weak-coupling routes remain open, with the precise missing hypotheses: a uniform continuum estimate (UV tightness plus uniform physical mass gap), a local six-plaquette link heat-bath and volume-uniform spectral-independence bound, a full nonzero-coupling loop-equation hierarchy, nonlocal/growing-cutoff exact RG control, locality-constrained transfer-matrix bootstrap, global cubical positivity for loop-gas duals, and actual Wilson reflection-positivity/Gaussian-domination control.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
