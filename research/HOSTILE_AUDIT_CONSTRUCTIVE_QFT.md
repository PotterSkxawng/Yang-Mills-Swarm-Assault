# Hostile Audit of the Constructive-QFT and Refutation Claims

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Seed trace-only transfer-matrix no-go: Thue-Morse pair has equal traces n=1..K, exact first difference `(-1)^(K+1)(K+1)! 2^((K+1)K/2)`, different gaps; K=2 positive rational 4x4 pair | `PROVED` core (model class); `ERRATUM` on dimension | abstract rational PSD transfer matrices; nearest-neighbor 1D chain; no 4D Wilson claim | Independent audit A1-A11: 58 PASS / 0 FAIL; own strictly positive rational pair `H diag(0,3,5,6) H^T`, `H diag(1,2,4,7) H^T` with `H^T H=I`, min entries 0.023663 and 0.070989; traces 14,14; traces of squares 70,70; third powers 368 vs 416; exact gap factor `log(7/4)/log(6/5) > 3` |
| Two-dimensional exact-RG non-closure: `b_j=c_j^2/d_j` is not Wilson form; forced `y(x)`, j=1 mismatch starts `-x^4/24`, j=3/2 starts `-x^6/72` | `PROVED` (2D SU(2) two-plaquette model); 4D analog `OPEN` | 2D two-plaquette decimation only | Independent audit B1-B8: exact rational series through degree 24, fusion identity through degree 24, `y` coefficients through x^12, mismatch coefficients verified; 4D lift is heuristic only |
| Finite loop-moment spuriosity: positive 4-atom class measure matches Haar W_1..W_5 and differs at W_6 by +1/2 | `COUNTEREXAMPLE` (single plaquette, zero coupling) | finite winding moments; not a full Schwinger-Dyson solution | Independent audit C1-C6: Catalan moments, Chebyshev polynomials, Haar W_1..W_8, measure moments, total mass and support verified exactly |
| Single-plaquette heat-bath gap: `1-I_2(2x)/I_1(2x)`, small-x `1-x/2+x^3/12-x^5/48`, brackets at x=1 and x=1/2 | `PROVED` + certified computation (single plaquette global walk) | global central heat-bath on one plaquette; not local link heat bath | Independent audit D1-D4: own positive-term rational Bessel bounds contain 0.566872573278 and 0.759806276130 with widths 4.342e-115 and 2.724e-142; `I_2>I_3`; series verified |
| Positive-transfer thresholds: `g(X)<=psi<=2X`; `eps_c=log(1+(e^(1/8192)-1)^2)`; `x_M=g^-1(1/4097)`; CB1 budget `2delta-C>=eps_c`; B-pattern not M at same box | `PROVED` (abstract positive-transfer class) + known monotonicity erratum confirmed | abstract positive trace-class transfer operators; actual Wilson OPEN | Independent audit E1-E9 (90-digit decimal): `eps_c=1.4902980201734588196281e-8`; `g(x)-1/4097=4.4687116210e-8`; `x_M=1.2204796621382701e-4`, margin `2.2346286173e-8`; N=100 margin `5.9441066609e-8`; CB1 instances `X_f-x=4.9520947e-9`, `2.4517894e-9`, `1.4902828e-12`; `g'(1)=-0.3634576607<0`; g increases only on `[0,ln 2]` |
| Cutoff-scaling blueprint: clustering constant `||f||_infty ||g||_infty`, Laplace-gap lemma, abstract conditional theorem on `(E-OS)+(U1)`, six quantifier items Q1-Q6, failing lemma `(UG-W)` | `PROVED` (abstract/model); `PROVED-CONDITIONAL` on `(E-OS)+(UG-W)`; `(UG-W)` `OPEN`; audit `SURVIVES` | abstract reflection-positive transfer/OS families, free scalars, rational 2x2 stochastic transfer matrices; actual 4D SU(2) Wilson OPEN | Audit F1-F3 and proof audit: current certificate PASS=26 FAIL=0; independent inequality `1 < N log((2N+1)/(2N-1)) <= 2N/(2N-1)` for N=1..120; early-snapshot trace-check defect caught and repaired (erratum E2) |
| Single-link decimation no-go: every small nonzero beta, the single-link marginal of the actual 4D SU(2) Wilson weight is not single-plaquette Wilson form; 15 six-link loops coefficient `beta^2/8` | `PROVED` / `COUNTEREXAMPLE` (actual finite-torus 4D SU(2) Wilson, L>=4, `0<|beta|<eps`) | local finite-torus theorem only; not continuum, thermodynamic limit, mass gap or Clay | Independent audit G1-G9: own torus enumeration for d=4 L=3,4,5 gives 6 incident plaquettes, 15 pair loops, each 6 distinct links, distinct edge sets, avoids g, max remaining-plaquette intersection 2 (min missing 4); pair-fusion `q[2]=1/2` and `beta^2/8`; word identity `chi(g B_p)=chi(U_p)`; 64 trace monomials on 6 slots; current certificate PASS=54 FAIL=0 |
| Minimality theorems: minimal trace dimension K+1, minimal loop atoms `ceil((N+1)/2)`, 3-atom N=5 witness `nu_3` | `PROVED` model-class; `ERRATUM` on inherited seed dimension | finite-dimensional PSD trace data and single-plaquette moments at zero coupling | Independent audit H1-H2, I1-I3: `nu_3` mass 1, support in [-2,2], moments 1,1,2,4,8, W_1..W_5=0,-1,0,0,0, W_6=-1; dimension erratum below |
| Full Clay statement: independent from-scratch constructive/rigorous QFT proof | `OPEN` | actual 4D SU(2) Wilson existence and mass gap | no actual-Wilson estimate in prior or live corpus; precise failing lemma `(UG-W)` named; external handoff has no 4D weak-coupling gap input |
| Adversarial audit verdict | `SURVIVES` with explicit errata E1-E3 and reconfirmed E4 | statement fidelity, quantifiers, constants, inherited source fidelity | Independent audit 58 PASS / 0 FAIL; no overclaim of actual Wilson found |

- **Files:** this report and the attached deterministic standard-library audit script (58 checks, 0 failures).
- **Key constants (independently recomputed):** `1/8192=1.220703125e-4`; `delta=1.2207776338377108e-4`; `a_*=log(1/delta)=9.0108523115...`; `eps_c=1.4902980201734588196281e-8`; `g(x)=2.4412572201979827e-4`; `1/4097=2.4408103490358799e-4`; `x_M=1.2204796621382701e-4`; margin `2.2346286173e-8`; `g'(1)=-0.3634576607`; `ln 2=0.6931471806`; `Delta_N=N log((2N+1)/(2N-1))`; `beta^2/8`; trace dimensions `2^K` for K=1,2,3 are `2,4,8`.
- **One-line summary:** A hostile independent audit confirms the prior model theorems and both live constructive-QFT/refutation reports by exact recomputation, and issues explicit errata on the trace-matrix dimension (`2^K`, not `2^(K+1)`) and its propagation plus two minor clarifications.

## 1. Method and scope

This is an adversarial audit, not a new proof lane. The attached script is pure Python 3 standard library (exact `Fraction`, 90-digit `Decimal`, own torus enumerator, own Bessel bounds, own rational orthogonal search, no imports from source reports, no file reads, no network). It reconstructs every audited constant and identity from scratch. Output: **SUMMARY PASS=58 FAIL=0**.

Audited items: the prior moonshot model theorems, the prior positive-transfer thresholds and erratum, the final synthesis constant table, and the live cutoff-scaling, single-link decimation, and minimality reports with their check scripts. The wave is live: two issues seen in early snapshots were repaired upstream before this report was finalized (the cutoff-scaling trace check and a word-level check in the decimation script). They are recorded below as E2 and a resolved note.

## 2. Explicit errata

### E1 (inherited source-fidelity erratum, propagated): trace no-go dimension is `2^K`, not `2^(K+1)`

- **Seed error:** the prior moonshot report says the two matrices have dimension `2^(K+1)` in its headline table, and says `T_A,T_B` have dimension `2^m` with `m=K+1`; the campaign dossier repeats `2^(K+1)`.
- **Correction:** for `m=K+1`, `A_m` and `B_m` partition `{0,...,2^m-1}` by popcount parity, so `|A_m|=|B_m|=2^(m-1)=2^K`. The constructed matrices have dimension **`2^K`**. For K=1,2,3 dimensions are **2,4,8**, not 4,8,16 (audit H1). The seed's own explicit K=2 pair is 4x4, i.e. `2^K=4`, contradicting `2^(K+1)=8` (audit H2).
- **Propagation:** the live minimality report repeats the wrong dimension at lines 7, 10, 17, 57, 95; line 57 ("4, 8, 16 for K=1,2,3") is internally inconsistent because the same sentence says the explicit K=2 pair has dimension 4.
- **Effect:** the qualitative exponential-versus-linear distinction survives for K>=2 (`2^K` vs `K+1`, equality at K=1: 2=2). Theorems claiming minimal dimension K+1 remain valid; only the seed dimension and stated contrast factor need correction. No actual-Wilson impact.

### E2 (live certificate regression, caught in early snapshot and repaired)

- **Defect caught:** an early revision of the cutoff-scaling certificate required `trN == 2` for `T_N=[[1-p_N,p_N],[p_N,1-p_N]]`, `p_N=1/(2N+1)`. The trace is `2(1-p_N)=4N/(2N+1)`, never 2; eigenvalues are `1` and `r_N=(2N-1)/(2N+1)`, so correct identities are `trN=1+r_N`, `detN=r_N`. The early log ended `SUMMARY PASS=25 FAIL=1` (B2 FAIL) while the report claimed 26/0.
- **Repair:** the current certificate tests `trN == 1 + rN`; current log is `SUMMARY PASS=26 FAIL=0`. Audit F1-F3 independently verifies the eigenvalue identities for N=1..120 and proves with certified rational log bounds `1 < N log((2N+1)/(2N-1)) <= 2N/(2N-1)` for all N=1..120. No live erratum remains; keep this as a regression test.

### E3 (minor quantifier/continuity clarification, non-refuting)

- In the cutoff-scaling theorem, `(E-OS)` as displayed states convergence of fixed-time correlations. Passing from lattice times to an arbitrary fixed physical separation tau needs strong continuity of the Osterwalder-Schrader translation (automatic for `e^{-tau H}`, H>=0) or an explicit continuity clause in `(E-OS)`. Adding it makes the abstract theorem airtight; labels, constants and the scope warning survive.

### E4 (known erratum reconfirmed, no new action): monotonicity of g

- The prior positive-transfer report says `g'(u)>0` on `[0,1]`. Exact `g'(u)=2(2-e^u)/(1+(e^u-1)^2)` is positive only on `[0,ln 2]`, and `g'(1)=-0.3634576607<0` (audit E5-E6). The final synthesis already recorded this; all main conclusions use `u<=x_M=1.2204796621e-4<ln 2` and are unaffected.

### Resolved minor evidence note

- An early revision of the single-link decimation script lacked an explicit word-level `chi_{1/2}(g B_p)=chi_{1/2}(U_p)` check although its report mentioned one; the current script includes `cyclic_equiv([g]+B,w) or cyclic_equiv([g]+B,inv_word(w))`. Independent cyclic/inverse word checking (audit G9) passes for all six incident plaquettes at L=4. No live erratum.

## 3. Confirmed survivals

### 3.1 Trace theorem core

- Thue-Morse power sums for m=1..12: equality for r<m, exact first difference `(-1)^m m! 2^(m(m-1)/2)` at r=m, and `D_m=sum A_m=sum B_m=2^(m-2)(2^m-1)` for m=2..12 (audit A1-A2).
- Gap ratios `lambda_2/lambda_1` differ for every m=2..12; K=2 ratios 5/6 vs 4/7 (gaps log(6/5), log(7/4)); K=3 ratios 4/5 vs 13/14 (gaps log(5/4), log(14/13)); K=2 gap factor >3 exactly since `7/4 > (6/5)^3=216/125` (audit A3-A6).
- Independent strictly positive rational pair: deterministic Givens search (fixed seed) plus exact Fractions gives `H^T H=I`; `T_A=H diag(0,3,5,6) H^T` and `T_B=H diag(1,2,4,7) H^T` are symmetric, all entries strictly positive (min 0.023663 and 0.070989), traces 14,14; 70,70; 368 vs 416, and `H^T T_A H=diag(0,3,5,6)`, `H^T T_B H=diag(1,2,4,7)` (audit A7-A11). A different H from the seed pair independently certifies existence.
- Scope: model-class non-identifiability; no embeddability into actual 4D Wilson transfer matrices claimed.

### 3.2 Two-dimensional exact RG

- Exact Fractions through degree 24: leading character series; fusion identity `sum_j c_j(x)^2=c_0(2x)`; `b_(1/2)/b_0=x^2/2-x^4/6+x^6/18-13x^8/720+...`; formal inverse `y=x^2/2-x^4/6+11x^6/144-7x^8/180+241x^10/11520-2809x^12/241920+...`; j=1 mismatch `-x^4/24+x^6/24-161x^8/5760+23x^10/1440`; j=3/2 mismatch `-x^6/72+x^8/60-71x^10/5400` (audit B1-B8). The 2D theorem survives; 4D lift remains separate and is not claimed as continuum.

### 3.3 Loop-moment measure

- Haar moments m_0..m_8 are Catalan; P_6=t^6-6t^4+9t^2-2; Haar W_1..W_8=0,-1,0,0,0,0,0,0; measure moments `(1/5)3^k+(4/5)(1/2)^k` match Haar at k=0,1,2 and give m_6=11/2; W_1..W_5 match and W_6 differs by +1/2; total mass 1, support in [-2,2] (audit C1-C6). Scope remains single-plaquette zero-coupling finite loop data.

### 3.4 Single-plaquette heat-bath gap

- Own 45-term positive Bessel bounds give gap(x=1) containing 0.566872573278, width 4.342e-115; gap(x=1/2) containing 0.759806276130, width 2.724e-142; `I_2>I_3` at z=2,1; recurrence `I_{n-1}-I_{n+1}=(2n/z)I_n>0` makes n=2 the maximizer; series `1-x/2+x^3/12-x^5/48+O(x^7)` verified through x^5 (audit D1-D4). Scope remains one-plaquette global heat bath; no local or volume-uniform gap claim.

### 3.5 Positive-transfer thresholds

- 90-digit decimal recomputation: `eps_c=1.4902980201734588196281e-8`; `g(x)>1/4097` margin 4.4687116210e-8; `x_M=1.2204796621382701e-4`, margin 2.2346286173e-8; N=100 margin 5.9441066609e-8; exact rational difference `1/4096-1/4097=1/16781312`; CB1 instances at `eps_*=5e-9, 1e-8, 1.49e-8` give `X_f-x=4.9520947e-9, 2.4517894e-9, 1.4902828e-12>0` within budget (audit E1-E9). Sharpness and repair statements survive; only E4 above needed correction.

### 3.6 Cutoff-scaling blueprint

- Clustering lemma: Cauchy-Schwarz on `P_perp T^t P_perp` gives exact constant `||f||_infty ||g||_infty r_1^t`; `||P_perp f Omega||<=||f Omega||<=||f||_infty`. Sound.
- Laplace-gap lemma: spectral-measure proof via `e^{-E_0 t} mu([0,E_0]) <= C e^{-m t}` establishes no spectrum in `[0,m)` after density; sound.
- Conditional theorem: with `(E-OS)` (plus E3 continuity) and `(U1)`, the gap `>=c` conclusion is standard; scope warning correctly says not an actual Wilson proof.
- Obstructions: Q1 massless scalar gap `pi/s -> 0`; Q2 2x2 stochastic family eigenvalues 1 and 1/2, gap log 2, physical correlation `2^{-N tau}->0`; Q3 fixed-beta versus principal tuning; Q4 `E_1 >= (N/T)a_* >= a_*/s`; Q5 exact `Delta_N` bounds and integral Jensen proof; Q6 massive scalar gap mu independent of s. All survive exact checking; Q6 is a positive contrast, not a sixth obstruction (wording note).
- Current certificate PASS=26 FAIL=0; independent F2 check confirms the inequality. Actual 4D Wilson `(UG-W)` remains OPEN.

### 3.7 Single-link decimation no-go

- Independent torus enumeration for d=4 at L=3,4,5: 6 incident plaquettes per link, 15 unordered pairs, each pair loop a closed 6-link loop with 6 distinct links avoiding the decimated link, 15 pairwise distinct edge sets; remaining plaquettes 480/1530/3744; max remaining-plaquette intersection with any loop =2, so every remaining plaquette misses at least 4 of 6 loop links (audit G1-G5). d=2 and d=3 L=4 spot checks also match.
- Exact series: leading c_j; fusion identity to degree 12; normalized pair weight `q[2]=1/2`, `q[4]=-1/6`; `x=beta/2` gives `beta^2/8` per loop (audit G6-G7); `trace(U_1...U_6)` has 64 distinct unit monomials on six matrix slots while plaquette characters use four slots (audit G8); word certificate `chi(g B_p)=chi(U_p)` passes for all six incident plaquettes (audit G9).
- Therefore the single-link marginal of the actual finite-torus 4D SU(2) Wilson weight has a nonzero Fourier mode on every one of the 15 six-link loops at order beta^2, which no constant plus single-plaquette fundamental-character combination can produce; for all sufficiently small nonzero beta at L>=4 the single-plaquette Wilson closure lemma is false. Scope guards (finite-torus local theorem only; not continuum, mass gap, Clay) are accurate.

### 3.8 Minimality witness spot check

- `nu_3=(1/4)(delta_{sqrt2}+delta_{-sqrt2})+(1/2)delta_0` has mass 1, support in [-2,2], moments 1,1,2,4,8, matches Haar W_1..W_5=0,-1,0,0,0 and has W_6=-1 (audit I1-I3). The minimality theorems are model-class; only the inherited seed dimension erratum E1 applies.

## 4. Statement-fidelity, quantifier and circularity verdict

| Item | Label / scope claimed | Fidelity verdict |
|---|---|---|
| Prior trace theorem | model-class exact non-identifiability | PASS core; ERRATUM E1 dimension `2^K` not `2^(K+1)` |
| Prior 2D exact RG | 2D two-plaquette; 4D open | PASS; no 4D Wilson inference; 4D single-link result is separately a local finite-torus no-go only |
| Prior loop-moment measure | single-plaquette zero-coupling | PASS; not a full Schwinger-Dyson solution |
| Prior heat-bath gap | single-plaquette global walk | PASS; no local/volume-uniform gap claim |
| Prior positive-transfer thresholds | abstract class | PASS constants/counterexample; known monotonicity erratum E4 |
| Cutoff-scaling blueprint | abstract theorem + conditional blueprint, `(UG-W)` OPEN | PASS with E2 repair and E3 continuity clause; no actual Wilson proof claimed |
| Single-link decimation | actual finite-torus 4D SU(2) Wilson local no-go | PASS; correctly separated from continuum/mass gap/Clay |
| Minimality theorems | model-class | PASS own theorems/spot check; ERRATUM E1 inherited dimension |
| Full Clay statement | actual 4D SU(2) Wilson existence and mass gap | PASS scope gate: OPEN; no audited claim promotes a model, 2D, single-plaquette, finite-torus or conditional result to actual 4D continuum Wilson; external handoff has no 4D weak-coupling gap input |

**Circularity and quantifier verdict.** The shortest chain is: finite-volume Wilson measure (standard) -> positive transfer operator with finite-box gap (standard) -> if uniform rescaled gap `(UG-W)` and OS limit `(E-OS)` hold -> OS Hamiltonian gap via the Laplace-gap lemma. No step assumes the conclusion; `(UG-W)` is not derived from any available input. Independent audit confirms the weaker substitutes do not imply it: finite-box gap (massless scalar pi/s), uniform lattice-unit gap (ultralocal 2x2 family), fixed-beta strong-coupling gap (different quantifier), one-box trace bound (`a_*/s` decays), trace-only spectra (prior non-identifiability). The exact failing lemma is `(UG-W)`: there exist `c>0,N0,s0` such that for all `N>=N0,s>=s0`, `-N log(lambda_1/lambda_0)>=c` along principal tuning. No actual-Wilson counterexample to `(UG-W)` exists in the corpus; the Clay problem remains OPEN.

## 5. Reproducibility

- Attached audit script: pure Python 3 standard library, deterministic, reads no files, no network; run `python3 <script> > <output>` from any directory. Result `SUMMARY PASS=58 FAIL=0`.
- No source-report files, campaign ledgers, or showcase files were edited; all outputs are in this report's package.

**Final status line:** Adversarial audit `SURVIVES` with explicit errata E1 (trace dimension `2^K` not `2^(K+1)`, propagated in the minimality report), E2 (cutoff-scaling check regression caught and repaired, current 26/0), E3 (conditional-theorem continuity clarification), E4 (known monotonicity erratum reconfirmed); the constructive-QFT Clay lane remains `OPEN` at named failing lemma `(UG-W)`; actual 4D SU(2) Wilson existence and mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
