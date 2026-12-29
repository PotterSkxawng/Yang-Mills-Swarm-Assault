# A Lean 4 kernel-checked finite algebraic core for alternate-framework Yang-Mills no-gos

**Scope.** This note records exact finite and model-class certificates for four alternate-framework routes to 4D SU(2) Wilson lattice gauge theory: trace-only transfer-matrix non-identifiability, single-plaquette loop-moment truncation, seam-tensor/K5 spin-network sign obstruction, and rational reflection-positive leakage / product-Gaussian coherence arithmetic. **Actual 4D SU(2) Wilson existence, the mass gap, the continuum limit and the Clay problem remain OPEN; no result below is a 4D SU(2) Wilson theorem.** Every matrix pair is a finite-dimensional 1D transfer-matrix model class; every moment interval is a single-plaquette `x=0` statement; every square-complex statement is abstract or a finite lattice sum; every coherence constant is product-Gaussian model class.

## 1. Kernel-checked results

A self-contained Lean 4 file (import `Init` only, exact `Int` arithmetic, no Mathlib, no `sorry`, no custom axioms, no `native_decide`) compiles with exit 0 and proves 53 theorems. `#print axioms` for every theorem lists only `propext`/`Classical.choice` or no axioms. An independent pure-stdlib exact-`Fraction` certificate gives `SUMMARY PASS=107 FAIL=0` and rejects 7/7 deliberate corruptions.

### 1.1 Sharp minimal strictly positive transfer-matrix pairs

For Hermitian `d x d` transfer matrices, traces `Tr T^1..Tr T^K` with different spectra require `d >= K+1` (Newton identities; analytic proof in the companion report, not formalized in Lean). Explicit strictly positive rational symmetric positive-definite pairs attain the sharp boundary; the Lean core checks common-integer-scaled versions (scales 4, 3, 1, 24):

- `K=1, d=2`: `A2=[[4,2],[2,4]]`, `B2=[[4,1],[1,4]]`; `Tr=8` both, `Tr^2=40` vs `34`; spectra `{6,2}` vs `{5,3}`, gaps `log 3` vs `log(5/3)`.
- `K=2, d=3`: `A3=[[9,3,3],[3,9,3],[3,3,9]]`, `B3=[[9,1,1],[1,9,5],[1,5,9]]`; `Tr=27`, `Tr^2=297` both, `Tr^3=3807` vs `3675`; Newton `e3=540` vs `496`; spectra `{15,6,6}` vs `{4,(23±sqrt33)/2}`; `B3` gap ratio is `<5/2` (via `49*33<69^2`) and differs, with `339^2 != 33*23^2`.
- `K=3, d=4`: `M1=[[22,1,10,12],[1,22,12,10],[10,12,22,1],[12,10,1,22]]`, `M2=[[22,2,4,15],[2,22,15,4],[4,15,22,2],[15,4,2,22]]`; traces `88, 2916, 110152` both, `Tr^4=4510788` vs `4349508` (difference `161280`); Hadamard eigen-certificates `{45,23,19,1}` vs `{43,31,9,5}`; gap ratios `45/23` vs `43/31` differ (`1395 != 989`).
- Perron-normalized `K=2, d=4`: `Q1=[[12,1,5,6],[1,12,6,5],[5,6,12,1],[6,5,1,12]]`, `Q2=[[12,2,3,7],[2,12,7,3],[3,7,12,2],[7,3,2,12]]` (i.e. `24*P1`, `24*P2`); row sums `24`, symmetric positive SPD; traces `48, 824` both, `Tr^3=16560` vs `16848` (`-288`); scaled spectra `{24,12,10,4}` vs `{24,14,6,2}`, gaps `log 2` vs `log(12/7)`.

Thus exact finite traces through order `K` do not determine the mass gap even in the minimal dimension `K+1`, and fixing the Perron eigenvalue shifts the boundary to `K+2`.

### 1.2 Sharp `N=4` single-plaquette loop-moment interval

At `x=0` on one plaquette, degree-`<=4` integration-by-parts moments fix `m_0..m_5=[1,0,1,0,2,0]` and leave `m_6` free. PSD Hankel/localizing 2x2 minors give `m_6-4>=0` and `20-3m_6>=0`, hence `m_6 in [4,20/3]`, equivalently `W_6 in [-1,5/3]`. Both endpoints are attained:

- lower moment vector `[1,0,1,0,2,0,4]` gives `W_6=-1`;
- upper moment vector `[1,0,1,0,2,0,20/3]` gives `W_6=5/3` (Lean checks the scaled by 3 vector `[3,0,3,0,6,0,20]` and scaled `W_6=5`).

The previously certified spurious measure `nu` has `m_6=11/2 in (4,20/3)` and `W_6=1/2`, strictly interior. The Lean core checks the moment prefixes, endpoint `W_6` arithmetic, cleared minor identities and strict interior inequalities; the PSD necessity theorem itself is analytic.

### 1.3 Rational reflection-positive leakage and adjacent-pair constant

For the generalized reflection-positive Gaussian family, `kappa(1/16,1) = (15/16)^2*3 / ((47/16)*(77/16)) = 675/3619`. The Lean core checks `675=15^2*3`, `3619=47*77`, `13*3619 < 675*71 < 14*3619` and `675*32>3619`, so the leakage exceeds the sharp `n=2` constant `1/71` by about 13.24x and exceeds the leading `1/(2n'^2)` bound for every tested `n`. The adjacent-pair extremal distribution at `A=2n+2` has `C in {A-1,A,A+1}` with probabilities `1/4,1/2,1/4`, and the identities giving `P=1+1/[2(A^2-1)]`, `kappa=1/[2A^2-1]=1/[8(n+1)^2-1]` are kernel-checked for `n=2..11`. The independent certificate additionally checks the report's rational scalar-inequality chains for `n=2..60`. The all-chaos probabilistic proof remains analytic prose, not Lean-formalized.

### 1.4 Seam tensor, K5 nonorientability and loop arithmetic

For the 4-fundamental SU(2) link tensor, the Lean core proves on all 256 bit tuples the scaled-by-12 identity between the pairing-basis expansion and the spin-channel expression `3*Ea*Eb + (2*Da-Ea)*(2*Db-Eb)`, with negative pairing coefficients `-1/6`. The 5-face, 10-link square complex `K5` (`faces p0=[3,6,5,0], p1=[9,8,6,7], p2=[3,8,2,1], p3=[4,9,0,1], p4=[4,5,2,7]`) is kernel-checked to have every link degree 2, every pair of faces intersecting in exactly 1 link, and 0 of 32 face-orientation sign assignments balancing all incidences. The independent exact evaluator computes the all-fundamental amplitude from the 40 half-slot transition graph: two loops `(q,sign,fact)=(14,-1,2),(2,1,-2)`, product `-4`, link weight `2^-10`, giving `Amp=-1/256` and leading `I(beta)=-beta^5/8192+...`, with `V=2`, `chi=-3`. A boxed exact clique search in `[-1,1]^4` (486 unit squares) confirms maximum 3, matching the geometric lemma that `K5` has no cubical embedding in `Z^4`; the geometric proof and global cubical positivity remain outside Lean (`OPEN`).

### 1.5 Mixed cut-set kernel, aligned pair and Bessel replay

The mixed cut-set inner product `(1/2)*(1/4)*(2-1)=1/8` and aligned transverse pair `R_coh/n'^3=1/11` at `n'=4` are kernel-checked as cleared integer identities. The independent certificate checks coherence formulas for `n'=4..20` and single-path `m=1..6`, and replays the ten-point one-plaquette convolution random-walk gap table with exact positive Bessel series and geometric tails: all ten intervals have width `<1e-55`, match the 12-digit values `0.876282071722` down to `0.074012251417`, and are strictly decreasing and non-overlapping. The group-measure theorem that the actual single-link Gibbs heat bath resamples the plaquette holonomy (gauge-invariant gap exactly 1) is analytic and not re-formalized in Lean.

## 2. What is and is not machine-checked

- **Kernel-checked in Lean:** finite integer/rational matrix positivity, symmetry, leading-minor positivity, trace powers, eigenvector/Hadamard certificates, moment vectors and endpoint Wilson values, leakage fractions, adjacent-pair identities, 256-tuple seam identity, K5 incidence/nonorientability, and the small kernel arithmetic for `1/8`, `1/11`.
- **Exact but Python-certified:** full 256-entry seam tensor trace, exact K5 amplitude evaluation, local cubical clique search, scalar inequality chains for `n=2..60`, coherence formula table, Bessel bracket replay, and 7/7 corruption rejections.
- **Analytic prose theorems, not re-formalized:** Newton dimension bound for all `d,K`, PSD moment necessity, all-chaos chain/variance proof, geometric cubical non-embeddability proof, `m`-occurrence variance lemma, Gibbs resampling theorem. These are not claimed as Lean theorems here.
- **OPEN:** all actual 4D SU(2) Wilson questions, including existence, mass gap, continuum, global cubical positivity, actual-Wilson SDPI/coherence and finite-volume dynamics.

## 3. Reproducibility and files

Public artifacts: `MoonshotFiniteCore.lean` (53 kernel-checked theorems), `AxiomAuditPublic.lean` (full `#print axioms` list), `finite_core_certificate.py` (pure stdlib, deterministic, no file reads/network), `finite_core_checks.log` (107 PASS / 0 FAIL), `finite_core_axiom_audit.log`. Lean compile: `lean MoonshotFiniteCore.lean`. Certificate: `python3 finite_core_certificate.py`.

**Credit:** results and constants are from internal read-only research reports and exact certificate scripts of the campaign (transfer-boundary pairs, loop-moment interval, seam/K5, RP leakage and coherence lines); this note adds the Lean 4 formalization, independent certificate and axiom/fidelity audits. No external downloads or unlicensed material were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
