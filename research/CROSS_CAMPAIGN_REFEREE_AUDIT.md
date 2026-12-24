# Cross-Campaign Referee Audit: Exact Series Constants, Statement Fidelity, and Public Errata

## Scope

This audit covers the C17-C20 reports and early public submissions of the current wave. It reconciles the corrected strong-coupling series and Borel jet constants by exact rational arithmetic, checks statement fidelity against the official Clay statement and the local statement-fidelity target, audits public submission safety, and issues line-locked errata. It proves no new theorem about four-dimensional SU(2) Wilson theory. Actual continuum existence, the mass gap, and the official problem remain open.

## 1. Exact C17 constant reconciliation

The C17 reports agree once the cost window is named. All entries below were verified with exact rational arithmetic:

| Window | Leading-log `Q0 = pi A0` | Status |
|---|---:|---|
| old boundary-support cost at most 16 | -8,372,560 | superseded for the connected-odd coarse activity; valid only as boundary-support algebra |
| corrected cost at most 16 (old plus nine missing monomials) | -10,477,264 | proved conditional on the connected-odd enumeration and the cost at least 14 disconnected-component caveat |
| old boundary-support cost at most 18 | -32,035,216 | valid for the old ansatz only; not the connected-odd jet |
| old cost at most 18 plus known cost at most 16 missing insertions | -34,139,920 | corrected partial jet; all-in cost at most 18 remains open |
| full connected-odd cost at most 18 | open | missing cost 18 even-spin insertions plus disconnected closed odd components of area at least 8 at cost at least 14 |

The accompanying corrected values are `Q1 = -457,158,936`, `Q2 = -4,768,567,617`, `G0 = 342,938`, `G1 = -8,234,652`, and Stokes ratio `57,144,867/2,619,316` for cost at most 16; and `Q1 = -1,628,460,408`, `Q2 = -18,677,772,597`, `G0 = 1,000,234`, `G1 = -25,981,644`, and Stokes ratio `203,557,551/8,534,980` for the corrected partial cost at most 18.

The apparent beta^18 difference is the positive area-18 contribution: `-3,455,397,773/136,982,613,196,800 + 5,240,908,575/547,930,452,787,200 = -8,580,682,517/547,930,452,787,200`. No C17 constant conflict survives.

## 2. Statement fidelity

Every reviewed C17-C20 report separates finite, model-class, or testbed results from actual 4D SU(2) Wilson theory. None claims a continuum mass gap or the Clay problem. Two finite-torus local theorems are genuine actual-Wilson statements and are correctly scoped: the single-link decimation non-closure theorem (nonzero beta^2/8 coefficient on fifteen six-link loops; epsilon non-explicit but existential) does not refute general non-Wilson constructive RG; the raw-link heat-bath gap collapse applies to unfixed link coordinates on a fixed torus and excludes gauge-invariant-sector, infinite-volume, and continuum claims. The official statement quantifies over every compact simple gauge group; no report claims to discharge that quantifier. No toy-to-Wilson overclaim was found in the reviewed reports. The defects below are wording and statement-fidelity errata.

## 3. Errata register

**E1. Trace-bootstrap seed dimension.** The Thue-Morse construction uses `m = K+1` and parity classes of size `2^(m-1) = 2^K`, so for `K=1,2,3` the seed dimensions are `2,4,8`, not `4,8,16`. The earlier referee statement that the erratum affects the seed and one comparison only is too narrow: the stale `2^(K+1)` also appears in the trace-bootstrap boundary report, its public file `research/TRACE_BOUNDARY_FIXED_DIMENSION.md`, the alternate-framework consumer-DAG report and public file, and the finite-data sharp-boundaries report and checks. Correct comparison: sharp minimal dimension `K+1 = 2,3,4` against seed `2^K = 2,4,8`; at `K=1` the seed dimension `2` already equals `K+1`, so improvements are `K=2: 4 to 3` and `K=3: 8 to 4`. Theorems, pairs, traces, and gaps are unaffected. The strictly positive 8 by 8 pair at `K=3` already uses the correct `2^K = 8`.

**E2. Cost at most 18 completeness caveat.** The cost-18 jet erratum report calls the connected-odd cost at most 18 jet blocked by exactly one unenumerated input and labels its correction proved without qualification. The nine monomial shift is exact arithmetic, but the enumeration is exhaustive only over connected odd-face supports, with a residual disconnected closed odd-component caveat at cost at least 14. Full cost at most 18 has two residuals: cost 18 even-spin insertions and disconnected closed odd components. The old boundary-support constants remain valid only for that ansatz.

**E3. Gibbs heat bath versus convolution gap.** The Lean finite-core report and its public note call `1 - I2(2x)/I1(2x)` the heat-bath gap. It is the Haar-reversible central convolution random-walk gap. The actual one-plaquette single-link Gibbs heat bath is a rank-one projection on gauge-invariant observables with mean-zero gap exactly 1. Rename the quantity and state the Gibbs gap 1. The same stale naming appears in the hostile-audit report and in the scope-typed consumer contract notes ("single-plaquette heat-bath gap"), and must be corrected in those cards too. The finite Lean and rational content is unaffected.

**E4. Two stale notes in the adversarial audit.** First, the claim that the C19 lane board listed the adversarial slot against another item is a misread: the lane board assigns that slot to the exact-RG and constructive-QFT items, and the C19 Chief already recorded this. Remove the claimed lane-board mismatch. Second, the snapshot alert that the constructive-QFT certificate crashed is superseded: the current script fixes the Bessel shift and its log records 41 passes and 0 failures. The two genuine errata raised by that audit remain valid: the corrected Schmidt rank-sum for the tensor-network report and the upper-index pairing error in the precursor seam tensor, with coefficients and sign obstruction unchanged.

**E5. Tensor-network cut wording.** The tensor-network cut-rank report claims the class-function flattening rank `sum (n+1)^2` across any bipartition of the four boundary links. The proof writes the holonomy as a product of one subset and its complement, which holds only for a contiguous cyclic bipartition. A crossing cut has per-block rank `d_n^4`, not `d_n^2`. Restrict the claim and bond-dimension bound to contiguous boundary cuts. The proved label survives for that cut, conditional on the inherited leading-weight reduction.

**E6. Duplication and novelty notes.** The trace-bootstrap threshold `d >= K+1` with minimal pairs for `K=1,2,3` is proved twice, once in the alternate-framework transfer-matrix lane and once in the hostile finite-data report; the latter is a rediscovery without the Perron-known boundary and should be cited once. Its three-atom loop-moment measure with `report = -1` is the lower-endpoint measure already contained in the sharp interval `report in [-1,5/3]` from the loop-equation lane; the minimal-atom theorem `r_N = ceil((N+1)/2)` is an add-on consistent with that interval. The strictly positive 8 by 8 pair at `K=3` and the four-dimensional minimal pair are different valid constructions.

## 4. Public audit

The public ERRATA file records only the earlier `-5008/pi` to `-13968/pi` correction. The newer connected-odd correction, superseding the old beta^10 to beta^18 coefficients and the old cost at most 16 leading log `-8,372,560/pi`, is not yet recorded. Historical public research files still quote the old-support values as the coarse activity; they need an ERRATA entry before reuse. The public CSV and stale-constant audit lane owns the full patch.

Automated public-file auditing of the C17-C20 packages present in the inbox found at least one finding in every package: forbidden internal wall labels in text and attached scripts, em or en dashes, slot identifiers in attached scripts, log files as disallowed extras, and stale dimension wording. No package passed clean as submitted; each needs the public-safe fixes before commit.

## 5. Verdict

C17 exact constants: pass. C17-C20 scope and labels: pass with errata E1 to E6. Public submission hygiene: every audited package needs public-safe fixes, and the public ERRATA needs the connected-odd entry. Actual 4D SU(2) Wilson existence, mass gap, and the official problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
