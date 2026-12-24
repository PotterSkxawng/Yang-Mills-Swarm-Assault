# Ward/F3, gap clustering and scalar Wightman reconstruction: exact (IB_eta) robustness, minimal hypothesis cut sets, and finite countermodels

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (exact algebra): the sharp `(IB_eta)` window in both rival post-subtraction channel scenarios, `sigma=1` (first-order `d_C=6` channel present) and `sigma=0` (it absent), with a fixed `d_C<=5` subtraction and with adaptive subtraction. For floor exponent `kappa`, `eta_max = 1-kappa` in the `sigma=1` scenario, `eta_max = min(1, 2-kappa)` in the `sigma=0` scenario, and `eta_max = 1-frac(kappa)` at adaptive cutoff `m_min = 5 + floor(kappa)`; nonempty windows are `kappa<1`, `kappa<2`, and all finite `kappa>=0` respectively. Consequently `eta = (1-kappa)/2` works in both rival scenarios for every `kappa<1`, so the Ward/F3 to scalar-reconstruction conclusion is invariant under the disputed first-order `d_C=6` decision throughout `kappa<1`.
  2. `PROVED` (finite hypergraph computation on source-locked theorem-hypothesis edges): exact inclusion-minimal hypothesis cut sets for the targeted chain. Ward/F3 (`F3`): `{I2}` and `{I1_EXT,OPE_EXT,SUB,FLOOR}`; coordinate clustering: `{E}` or `{SEED}`; scalar `O(4)` covariance (`E1`) and scalar Wightman reconstruction: every union of one `E`-alternative (`E` or `SEED`) with one `I2`-alternative; nonscalar frame covariance: one `E`-alternative together with `{SD2,WFRAME,ANFRAME}`. The cardinality-minimal missing hypotheses are `{I2}` for Ward/F3 and `{E,I2}` for scalar `E1` and scalar reconstruction.
  3. `PROVED` (finite-dimensional/kinematic countermodels): (a) a two-vacuum reflection-positive transfer model has constant connected correlator `1` and a two-dimensional kernel of `H`, so reflection positivity plus symmetry alone cannot replace the gap/clustering input `E`; (b) the `B4`-covariant anisotropic Gaussian propagator `D(p) = 1/(1 + sum p_i^2 + sum p_i^4)` is translation and signed-permutation invariant and gapped, but `D(1,0,0,0)=1/3 != 625/1587=D(3/5,4/5,0,0)`, so `E` plus `B4` covariance does not imply scalar `O(4)` covariance; an independent canonical-contact/F3 input is genuinely needed.
  4. `PROVED-CONDITIONAL` source verdict: on the standing existence/local-field chain, `(I2) => (FT) => thm:ward => F3` with no `E` and no base `(I1)` on the path; `E + F3 =>` scalar `E1` on `D_0` and tests `S_{n,neq}`, hence `E + I2 =>` scalar Wightman reconstruction on `H_0` (scalar sector only); frame `E1` additionally requires `SD2`, `WFRAME`, `ANFRAME`; actual 4D SU(2) Wilson `(I2)` and `E` remain `OPEN`.
- **Scope:** exact finite algebra, finite hypergraph enumeration, finite-dimensional/kinematic free Gaussian models, and line-locked conditional source implications. Nothing here proves an actual 4D SU(2) Wilson input, Ward/F3 for Wilson, Wightman reconstruction for Wilson, or the mass gap; Clay status is unchanged.
- **Constants:** `sigma=1: eta_max=1-kappa`; `sigma=0: eta_max=min(1,2-kappa)`; adaptive `m_min=5+floor(kappa)`, `sigma_adapt=1+frac(kappa)`, `eta_max=1-frac(kappa)`; shared choice `eta=(1-kappa)/2` for `kappa<1`; seed `C_*=1708/25`, `s_*=2/137`, `C_* s_*=3416/3425`, `3/274+1/274=2/137`, `61407/23338112 < log(3425/3416) < 104883399/39861495296`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=1597 FAIL=0`, pure Python 3 standard library, deterministic).
- **One-line public summary:** Exact `(IB_eta)` robustness across the competing `d_C=6` scenarios, minimal hypothesis cut sets, and finite countermodels isolate `(I2)` and `E` as the two independent open inputs to scalar Ward/F3, clustering and Wightman reconstruction.
- **Opening exploited:** seed conditional chain and B4 weight-6 channel table; weighted-norm/channel-margin report (Theorems 3C/5, Chain A); scale-adaptive consumer-DAG report (base-DAG correction, Theorems S/C); curvature-frame contact-space obstruction; Smith TeX locators `sec07.tex:2430,2690`, `sec08.tex:958,981`, `sec09.tex:834,905`, `sec10.tex:104,447`.
- **Ledger item moved:** Ward/F3 from `(I2)`, gap clustering and scalar Wightman reconstruction. Proposed verdict change from `OPEN` to `PROVED-CONDITIONAL` for the implication chain with exact minimal open cut sets, plus sharp obstructions showing no hidden shortcut; actual-Wilson `(I2)`, `(I1)`/floor, `E` and mass gap remain `OPEN`.

---

## 1. Opening exploited, result, ledger status change

The seed campaign left the chain `(H-I1-ext)+(H-OPE-ext)+... => (IB_eta) => (FT1)/(FT) => Ward/F3 => [with E] scalar E1 => scalar Wightman reconstruction`. Two syntheses disagreed on the post-subtraction worst channel: the order-zero B4 selection rule suggested `d_C=6` absent and `sigma=0` with `kappa<2`; the first-order `m=1,w=6` Ward-source channel has B4 multiplicity `1373` and restores `sigma=1` with `kappa<1` unless that channel is dynamically removed or adaptively subtracted. The consumer-DAG audit showed that base `(I1)` is not needed on the Ward/F3/reconstruction path, and the frame contact-space audit showed a 7-dimensional noncanonical contact gap invisible to scalar F3.

The result here is to close the logical bookkeeping of the targeted chain and isolate the exact open inputs. First, the `(IB_eta)` window is computed exactly in both rival channel scenarios and in the adaptive-subtraction version, proving the chain is robust across that dispute for `kappa<1`. Second, the source-locked hypothesis hypergraph is enumerated exactly, yielding inclusion-minimal cut sets and showing that the cardinality-minimal missing input is `(I2)` for Ward/F3 and the pair `{(I2),E}` for scalar `E1`/scalar Wightman reconstruction. Third, finite countermodels verify that neither the gap input `E` nor an independent F3/canonical-contact input can be removed from those cut sets. Ledger status change: the implication chain moves from unqualified `OPEN` to `PROVED-CONDITIONAL` with exact minimal open leaves; actual-Wilson inputs remain `OPEN`.

---

## 2. Line-locked source verdict for the chain

All line numbers refer to the Smith manuscript TeX sections (`sec07.tex` is the Ward section, `sec08.tex` Euclidean covariance, `sec09.tex` mass gap, `sec10.tex` reconstruction). `checks.py` section 0 re-checks 21 exact line/token locators against the source tree when present; all pass.

| Statement | Locator | Exact hypothesis / content | Verdict and missing leaf |
|---|---|---|---|
| What `(IB)` asserts | `sec07.tex:2430-2468`, `s07:rem:IB` | The residual-frame OPE with coincident subtraction of channels `d_C<=5`; remaining channels bounded with singularity `s_j^{d_C-11}`, giving `O(beta_N a)` up to logs and a bound `C_pi a^{-sigma}(log(1/a))^Q` with `sigma<2` on the connected pairing after removing dimension-`<=5` channels. Explicitly "This is not proved here" (`:2466`): the OPE dictionary lacks `R_nu` and itself uses `(I1)`. | `(I2)` is an `OPEN` analytic input; it is the single minimal missing hypothesis for F3. |
| Ward identity and stress tensor | `sec07.tex:2690-2737`, `thm:ward` | "Under the hypotheses of Theorem `thm:local-fields(ii)` and the input `(I2)`", i.e. `(IB)` in `s07:prop:FT`; then `(SD),(CAL),(LF),(FT)` hold. Conclusion: real `x,y,z`, `T = x A + y delta D + z delta S`; Ward identity `(W_{K,Q})` on every probe of every list of the scalar sector; conservation; canonical normalization; nontriviality; lattice approximation. | `PROVED-CONDITIONAL` on `(I2)` plus the standing local-field/existence chain. No `E` and no base `(I1)` enters this theorem. |
| F3 identification | `sec08.tex:958-966`, `s08:F3` | The stress tensor of `thm:ward` satisfies the scalar-sector Ward identity `(W_{K,Q})` of Definition `s08:def-ward` with `D_n = E_n \ Delta_n`, `K` B4-equivariant, vanishing on `F_0` and preserving `V_19`. | `PROVED-CONDITIONAL` on `(I2)`; literally Theorem `thm:ward(1)`. |
| Euclidean covariance | `sec08.tex:981-1029`, `thm:euclidean` | (i) translations and B4 unconditional; (ii) scalar-sector `O(4)` covariance on `S_{n,neq}` under `hyp:terminal`; (iii) frame covariance assumes in addition `(SD)` for two-frame lists, Ward identity on one-frame-plus-scalars lists, and `(AN)` there; (iv) coordinate clustering with rate `m` under `hyp:terminal`. Proof `:1096-1105`: twisted identity uses `s08:F3` and `s08:annulus`; on the scalar sector `K=0=dD`; spin-form gives `SO(4)` covariance. | Scalar `E1` is `PROVED-CONDITIONAL` on `E + (I2)`; coordinate clustering on `E`; frame `E1` needs the three extra leaves. |
| Terminal clustering and rate | `sec09.tex:834-840` `hyp:terminal`; `:905` `thm:rate` | There is `m>0` such that the native long-time decay test holds on `A_+`; equivalent to `ker H = C Omega` and `spec H subset {0} union [m,infty)`, with rates `0 < m <= inf spec(H|Omega^perp)`. | `E` is `OPEN` for actual Wilson. |
| OS axioms | `sec10.tex:103-149`, `s10:os-axioms` | Unconditional: `(E0')`, `(E2)`, `(E3)`, translations and B4 covariance, derivatives/contacts. Under `hyp:terminal`: `(E1)` scalar Euclidean covariance on `S_{n,neq}` and `(E4)` coordinate cluster property. Proof `:194-198`: `(E1)` cites `thm:euclidean(ii)`, hence depends on F3, hence on `(I2)`. | `(E1)` is `PROVED-CONDITIONAL` on `E+I2`; `(E4)` coordinate direction on `E`. |
| Scalar Wightman reconstruction | `sec10.tex:446-471`, `s10:reconstruction-thm` | Assumes `hyp:terminal` with rate `m>0`; proof `:473-530` invokes OS75 using `(E0')`, `(E2)`, `(E3)`, and `(E1)` from `s10:os-axioms`, on the scalar sector `D_0` and subspace `H_0`. Limit `:582-583`: neither restriction across spatial coincidences nor individual sharp-time fields is proved. | `PROVED-CONDITIONAL` on `E + I2` plus the standing existence/OS chain; scalar sector only. |

No circularity is introduced: `(I1)` is not an ancestor of F3, scalar `E1`, or reconstruction in this source reading. Base `(I1)` enters only the OPE branch; `(I1_EXT)+(OPE_EXT)+SUB+FLOOR` can serve as a sufficient refinement route to `(I2)`.

---

## 3. Exact `(IB_eta)` robustness across the `sigma=1`/`sigma=0` dispute

Let `L>=2`, `a=L^{-N}`, `s_j=a L^j=L^{-(j-N)}`, residual order `w=7`, floor `w_j >= c s_j^{kappa}` (`kappa>=0`), fixed subtraction of all `d_C<=5` channels, and log power `P>=0`. Smith's `(IB_eta)` per-step right side is `C' q_j beta_N a s_j^{eta-1}` with `q_j>=1` and `0<eta<1`.

**Theorem 1 (exact windows, `PROVED` algebra).**
1. **`sigma=1` scenario (the first-order `m=1,w=6,d_C=6` channel survives).** A remaining `d_C=6` channel contributes `B_j = C beta_N a^2 s_j^{-1-kappa} (1+log(1/s_j))^P`; its ratio to the `(IB_eta)` right side is `R_j = (C'/q_j) a s_j^{-kappa-eta} (1+(N-j)log L)^P`. The supremum over `j` is at `j=0`, where `a s_0^{-kappa-eta} = a^{1-kappa-eta} = L^{N(kappa+eta-1)}`. Hence `(IB_eta)` holds for every uniform constant iff `kappa+eta<1`, or `kappa+eta=1` with `P=0`; the window in `eta` is `(0,1-kappa)` (closed at `1-kappa` if `P=0`), and it is nonempty for some `eta in (0,1)` iff `kappa<1`.
2. **`sigma=0` scenario (the `d_C=6` channel is dynamically absent, so `d_C=7` is worst).** Then `B_j = C beta_N a^2 s_j^0 (1+log(1/s_j))^P` (times `s_j^{-kappa}` from the floor), and `R_j = (C'/q_j) a s_j^{1-eta-kappa} (1+(N-j)log L)^P`. Since `s_j in [a,1]`, the worst exponent is `min(1, 2-eta-kappa)` in `a`: the `j=0` endpoint gives `a^{2-eta-kappa}` and `j=N-1` gives `O(a)`. Thus `(IB_eta)` holds iff `eta+kappa<2` (or `=2` with `P=0`), the window is `(0,min(1,2-kappa))`, and it is nonempty for some `eta in (0,1)` iff `kappa<2`.
3. **Adaptive subtraction.** Subtracting all channels `d_C<=m` gives worst exponent `sigma(m,kappa) = 6+kappa-m`. The minimal integer cutoff is `m_min = floor(4+kappa)+1 = 5+floor(kappa)`; then `sigma_adapt = 1+frac(kappa) in [1,2)` and `eta_max = m_min-4-kappa = 1-frac(kappa)`. The window is `(0,1-frac(kappa)]` if the net log power `P-K<=0`, open at the endpoint otherwise, intersected with Smith's `(0,1)`; it is nonempty for every finite `kappa>=0`.
4. **Robustness corollary.** For every `0<=kappa<1`, the single choice `eta=(1-kappa)/2` belongs to `(0,1)` and satisfies `kappa+eta<1` and `kappa+eta<2`; hence both the corrected `sigma=1` chain and the hypothetical `sigma=0` chain supply some `eta in (0,1)` to Prop. `s07:prop:FT` and reach F3. For `1<=kappa<2`, the `sigma=1` fixed-subtraction chain fails but `sigma=0` succeeds (or the `sigma=1` chain succeeds after adaptive subtraction of `d_C<=6`, i.e. `m_min=6`). For `kappa>=2`, both fixed-subtraction chains fail and only adaptive subtraction of extra channels can help. The Ward/F3 chain itself only needs the existence of some `eta in (0,1)`, so it is insensitive to the `sigma` dispute throughout `kappa<1`.

**Checks.** `checks.py` section 1 runs exact `Fraction` exponent checks over `L in {3,4,5,7,13,16,81}` and `kappa` grid `{0,1/8,...,9/4}` (all 21 windows/endpoint/choice/adaptive identities pass), plus exact rational `ln L` positivity bounds and endpoint growth checks. This is algebra in the deterministic channel model, not an actual-Wilson estimate.

---

## 4. Exact minimal hypothesis cut sets and the minimal missing lemma

### 4.1 Source-locked hypergraph

Open leaves are the hypotheses not discharged by the standing existence/local-field chain for the actual-Wilson instance: `I2_DIRECT` (assume the increment-birth bound `(I2)` directly), `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR` (the sufficient refinement route to `(I2)`), `E_HYP` (assume `hyp:terminal`/Hypothesis 10.16 directly), `E_SEED` (the fixed-box seed route to `E`), and the three frame-extra leaves `SD2`, `WFRAME`, `ANFRAME`. The Horn-style rules, each tied to the source verdict of section 2, are:

```
I2            <- I2_DIRECT  |  I1_EXT + OPE_EXT + SUB + FLOOR
E             <- E_HYP      |  E_SEED
F3            <- I2
CLUSTER       <- E
SCALAR_E1     <- E + F3
SCALAR_RECON  <- E + SCALAR_E1
FRAME_E1      <- E + SD2 + WFRAME + ANFRAME
```

`I1` (the base joining-scale OPE input) is deliberately not a leaf of this subgraph: `thm:ward` and `thm:euclidean(ii)` do not use it.

### 4.2 Theorem 2 (minimal cut sets, `PROVED` finite hypergraph enumeration)

The dependency rules are acyclic (`I2 -> F3 -> SCALAR_E1 -> SCALAR_RECON`; `E -> CLUSTER` and `E -> SCALAR_E1/FRAME_E1`). Enumerating all subsets of the ten leaves and taking inclusion-minimal derivations gives exactly:

- **Ward/F3 (`F3`):** `{I2_DIRECT}` and `{I1_EXT, OPE_EXT, SUB, FLOOR}`. Cardinality-minimum cut: `{I2_DIRECT}` (unique singleton). Thus the single minimal missing lemma for Ward/F3 is `(I2)` itself; equivalently by `s07:rem:IB`, the residual-frame OPE with exact coincident subtraction of all `d_C<=5` channels and a bound `C_pi a^{-sigma}(log)^Q`, `sigma<2`.
- **Coordinate clustering (`CLUSTER`):** `{E_HYP}` and `{E_SEED}`. Minimum cut: `{E_HYP}`. No `(I2)` is needed for coordinate-direction clustering.
- **Scalar `O(4)` covariance (`SCALAR_E1`) and scalar Wightman reconstruction (`SCALAR_RECON`):** the four minimal cuts `{E_HYP,I2_DIRECT}`, `{E_SEED,I2_DIRECT}`, `{E_HYP,I1_EXT,OPE_EXT,SUB,FLOOR}`, `{E_SEED,I1_EXT,OPE_EXT,SUB,FLOOR}`. Cardinality-minimum cut: `{E_HYP,I2_DIRECT}` (size 2). Thus the minimal missing lemma is the pair `{E, (I2)}`, with the four-input refinement alternative only substituting for `(I2)`.
- **Nonscalar frame `E1` (`FRAME_E1`):** `{E_HYP,SD2,WFRAME,ANFRAME}` and `{E_SEED,SD2,WFRAME,ANFRAME}` (size 4 minimum). Even after `E` and scalar F3, frame covariance needs three extra hypotheses.

**Consequences for the minimal missing lemma.** (i) `E` cannot be dropped from scalar `E1`/reconstruction: it supplies `F4`, the scalar gap, the twisted-identity annulus and clustering `(AN)`, and unique vacuum. (ii) `I2` cannot be dropped either: it supplies F3 and canonical contact `K=0=dD` on the scalar sector; scalar `E1` proof `sec08.tex:1096-1105` explicitly uses the twisted identity from F3 and the annulus theorem. (iii) Base `(I1)` is not a missing lemma for this chain; only the refinement route to `(I2)` uses the extended OPE package. (iv) Frame `E1` is strictly farther from closure than the scalar theorem, consistent with the independent 7-dimensional contact-space obstruction.

**Checks.** `checks.py` section 2 verifies the acyclic topological order, the exact cut-set list for every target, the minimum cardinalities, and non-dependence on base `I1`; all pass.

---

## 5. Finite countermodels proving necessity of the cut inputs

### 5.1 Two-vacuum reflection-positive transfer model (`COUNTEREXAMPLE`, abstract finite-dimensional)

Take `H=Q^2` with positive-definite reflection form, transfer `T = I_2` (so `H_gen=0`), vector `Omega=(1,1)` (norm squared `2`), and local observable `A=diag(1,-1)`. Then `T` is reflection positive, translation invariant and symmetric; `A` is self-adjoint; `T^t=I` for all `t`. Direct exact computation gives `<Omega,A Omega>/<Omega,Omega> = 0` and `<Omega, A T^t A Omega>/<Omega,Omega> = 1` for every `t>=0`. Hence the connected correlator equals `1` for all `t`; it does not decay as `C e^{-m t}` for any `m>0`, so `(E4)` clustering fails, and `ker H = Q^2` is two-dimensional, so the unique-vacuum conclusion `ker H = C Omega` fails. Reflection positivity plus symmetry alone therefore cannot supply clustering or unique vacuum; the gap/clustering input `E` is independent and necessary in the cut sets. Scope: abstract finite-dimensional transfer model, not actual Wilson; `checks.py` section 3(a) verifies all matrix identities exactly.

### 5.2 `B4`-covariant gapped non-`O(4)` Gaussian model (`COUNTEREXAMPLE`, kinematic free Gaussian)

Take the free Gaussian Euclidean two-point function with inverse propagator

```
D(p)^{-1} = m^2 + sum_{i=0}^3 p_i^2 + lambda sum_{i=0}^3 p_i^4,   m^2 = 1, lambda = 1.
```

The denominator is strictly positive for all real `p` and invariant under every signed permutation of the four coordinates, i.e. under all 384 elements of `B4`; its minimum `1` at `p=0` gives a spectral gap `m=1`. For each fixed spatial momentum, `p_0 -> 1/(p_0^2 + E(p)^2)` with `E(p)^2 = 1 + |p|^2 + lambda sum_{spatial} p_i^4 > 0` is the reflection-positive two-point function of a harmonic oscillator; integrating over spatial momentum preserves reflection positivity. Yet `D(1,0,0,0) = 1/3` and `D(3/5,4/5,0,0) = 625/1587`, two points with equal Euclidean norm `1`; an `O(4)` rotation relating them would force equal values, which fails. Thus `E` (gap) plus translation and `B4` covariance does not imply scalar `O(4)` covariance; the F3/twisted-identity/canonical-contact input is genuinely independent. Scope: free anisotropic Gaussian model, not actual Wilson; it is not claimed to satisfy the Ward identity. `checks.py` section 3(b) verifies exact values, B4 invariance over all 384 signed permutations, and denominator positivity over an integer momentum grid.

---

## 6. Inherited constants and reproducibility

- Exact rational identities: `C_* = 1708/25`, `s_* = 2/137`, `C_* s_* = 3416/3425 < 1`, `1 - C_* s_* = 9/3425`, `3/274 + 1/274 = 2/137`.
- Exact alternating-series bracket for the seed rate: `61407/23338112 < log(3425/3416) < 104883399/39861495296`; the upper decimal `26312/10000000` and lower `26311/10000000` brackets are verified with exact `Fraction` arithmetic.
- `python3 checks.py` is deterministic, pure Python 3 stdlib, reads no external files unless the Smith TeX tree is adjacent for the optional locator check, and logs `TOTAL PASS=1597 FAIL=0`.

**Final exact labels.** `PROVED`: Theorem 1 windows/robustness (exact algebra); Theorem 2 cut sets (finite hypergraph enumeration on source-locked edges); the two finite/kinematic countermodels; exact seed and logarithm arithmetic. `PROVED-CONDITIONAL`: `(I2) => (FT) => thm:ward => F3`; `E + F3 =>` scalar `E1`; `E + I2 =>` scalar Wightman reconstruction on `D_0,H_0`; `E =>` coordinate clustering; frame `E1` on its added hypotheses; the alternative refinement route to `(I2)`. `OPEN`: actual 4D SU(2) Wilson `(I2)`, `(I1)`/extended OPE/floor, `E`/Hypothesis 10.16 and seed, actual Wilson Ward/F3, scalar/frame `E1`, Wightman reconstruction, mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
