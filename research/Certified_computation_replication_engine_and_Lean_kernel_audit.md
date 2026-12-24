# Certified computation, independent replication, and Lean/kernel audit (report C24/F1)

**Scope.** Independent exact rational / interval / symbolic replication of earlier working reports
campaign constants, series, spectra and certificates; a self-contained Lean 4
certificate of the rational/finite core; and a static + kernel audit of the
public Lean tree and report Lean candidates.  Labels: **PROVED** for exact finite
algebra / kernel-checked theorems, **ERRATUM** for corrections below, **OPEN**
for all actual 4D SU(2) Wilson existence/mass-gap/H2 statements (none claimed).

## 1. Independent replication engine: 100 PASS / 0 FAIL / 6 negative controls

`research/code/CERTIFIED_REPLICATION_ENGINE/engine406.py` is a pure-stdlib
reusable engine (truncated formal power series, outward rational intervals for
exp/log/sqrt/pi/atan/Bessel I, exact rational linear algebra and vertex-
enumeration LP, Q(sqrt2) Wick polynomial algebra).  `replicate.py` independently
recomputes the following from report definitions (not by importing source
scripts); `replication_table.json` and the run log are attached.

- **A. Inherited constants.** `c=1/8192`; exact interval brackets for
  `delta=e^c-1` (`122077e-9<delta<122078e-9`), `a_*=log(1/delta)` in
  `(9.0108523115,9.0108523116)`, `r_min=0.999755874275...`,
  `M_inf=1-e^{-2c}=2.441108...e-4<1/4096`, `G(1/450)=2log(15+4sqrt14)=6.8001688...`,
  `15log(3/2)=6.0819766...>2/137`, `Omega_nz=3.374903941761...`,
  `64/pi^6=0.0665...`, `c_*=3pi^2/11=2.6917102912...`.
- **B. C01 toron audit.** The 83-entry rational Ritz upper-bound table is
  sorted, positive and has first value `48337639/10^7` with multiplicity 5.
  The exact maximum is `9474969/625000=15.1599504`, not `<15.159950` (see E2).
- **C. C02 fixed box.** Exact scalar completion-of-square identity
  `(2a-b)(2ab e-b(2a-b)e^2)=a^2 b - b((2a-b)e-a)^2`; sharpness attained on the
  extremal 2x2 block `(a,b)=(4,3)` with norm `48/5`; sharp-tail ratio identity
  `delta_sharp/delta_W36=1/(4-r)` for rational `s=sqrt(r) in {1/2,2/5,3/4}`.
- **D. C04 flux/twist.** Independent enumeration gives `|GL(3,2)|=168` and 9
  orbits on the 127 nonempty twist subsets with sizes
  `7,21,28,7,28,7,21,7,1` (spanning 92, non-spanning 35).  Exact primal=dual LP
  vertex values on the six spanning orbit reps are `3/2,5/4,1,1,1,7/8`.
  Walsh inversion identities and the four `r_req(A=0)` thresholds match.
- **E. C09 exact series/Borel.** Independent formal Bessel-ratio series reproduce
  all displayed coefficients `beta^4..beta^18 (cost<=16 partial)` exactly,
  including `beta^16 = -3427667/11415217766400`, split
  `-4103867/11415217766400 + 161/2717908992`; area-16 distribution sums to
  `16568` and `15007/4096`; Borel ledger `K = -16,-512,-13440,-14784,-637952,
  -7683584,-11520,-10752`, cumulative `-8372560/pi`; `t_min(6)=3>c_*>t_min(7)=2.635571...`.
- **F. C10/C14 coherence.** Exact Wick-polynomial computation in `Q(sqrt2)` gives
  the full 8x8 Gram matrix for `k=2,m=(1,1)`, confirms formula
  `K_AB=P(AuB)1[agree]-P(A)P(B)` and the cross-A entry
  `<W_{e,+},W_{ef,++}>=1/8` (norms `1/4` and `3/16`).  Exact pair-certificate
  minimum margins for degree lists `[1,1],[1,2],[2,2],[1,1,1],[1,2,2],[3,1,2]`
  are `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`; the grid
  inequality holds on all `c<=6,x,y<=7`; 800 capacity-feasible rational
  quadratic samples per support satisfy `u^T K u <= sum u_i d_i`; single-edge
  sharpness `(2^m-2)/(2^m-1)` holds for `m=1..14`; aligned-pair values
  `1/11,4/21,9/34`; `R^(2)<n'^3` for `n'=2..20`; dense RP value `720/47`.
- **G. C12 SDPI.** Scalar extremizer values all match; exact derivative root
  bracket `7/5<m*<14001/10000`; `Phi(7/5) in (0.06324573,0.06324578)>0.06324`;
  boundary thresholds `K_1** in (0.5941,0.5942)` (`p=1`) and
  `(2.0834,2.0835)` (`p=2`); `n^-2` branch `Phi>0.2538` (interval
  `(0.25390243553,0.25390243561)`); Cor.102 constants `m_*^imp>2.67e-4`,
  `m_*>1.09e-4` at `ell=2`.  Exact `S=81/1000`, `D_A=1` (see E1).
- **H. C07 polymer.** `N_4=12(4!)^12(3!)^6=20446719959719867318272` and ratio
  `N_4/(3*5^23)=5.717e5`; `N_7/(3*5^41)=3.292e33`; degree-2 link weights
  `L(k,k)=2^k/(k+1)`; weighted cube-family sums at `beta=0.539` and `0.54`
  equal `8.4854326e-10` and `8.6762879e-10`; parity even-tail geometric identity.
- Six mutated-input negative controls all fail as required (falsifiability).

## 2. Adjudication: product-Gaussian all-chaos coherence `C=1` (C10 vs C14)

A live cross-campaign conflict was found: the C10 chief report/dossier declares
full-space product-Gaussian `C=1` proof-gapped/`OPEN` because the report sign-Gram
proof omitted cross-A entries, while the C14 chief report records a repair
(`PROVED`, pair certificate PC) using the same exact Gram formula.  Independent
check confirms the repair is algebraically valid: (i) the pair-certificate
numerator identity is kernel-checked in Lean; (ii) exact minimum margins and
capacity-feasible quadratic samples match; (iii) the proof reduction
`sum d_i u_i(1-u_i) >= sum_{i<j} C_ij u_i u_j` plus `C_ij>=2K_ij` (compatible
pairs) and `K_ij<0<=C_ij` (incompatible pairs) yields
`sum d_i u_i - u^T K u >= 0`.  Verdict: **PROVED** for the product-Gaussian
testbed (non-Wilson, all superpositions of Hermite monomials), sharp `C=1`;
the C10 report/dossier OPEN verdict is stale and should be reconciled.  Actual
4D SU(2) Wilson coherence remains **OPEN**.

## 3. Machine-checked Lean core (`lean/YM/RatCert/Core.lean`)

Self-contained Lean 4 (`import Init` only), kernel exit 0 in ~3s, **23
theorems**: 6 depend only on `[propext, Classical.choice, Quot.sound]` and 17
depend on no axioms (`#print axioms` log attached); **0 `sorry`, 0 custom
`axiom`, 0 `native_decide`, no Mathlib**.  Universal certified identities:
two-block completion/optimal value (C02), pair-certificate algebra (C10/C14),
`2^n>=n+1`, sharp-tail `(2-s)(2s+s^2)=s(4-s^2)`.  Closed integer-cleared
rational certificates: C09 `beta^16` split, area-16 distribution/count, Borel
cumulative `-8372560`; C14 aligned-pair `1/11,4/21,9/34` and `720/47`; C02 seam
row sums at `n'=2,4,6,8` (`47,1535,7439,20831`) and `R_w(4)=65`; C12 extremizer
invariants; C14 purity unit `15^2-14*4^2=1`; C04 orbit-count arithmetic.

## 4. Lean tree audit (static + kernel)

- **Public tree snapshot** (`the public repository/lean`): **105 `.lean` files, 32,456
  lines, 1,875 theorem/lemma declarations**; 71 files import Mathlib (not
  compiled here because Mathlib oleans are absent).  Code-level forbidden
  tokens: **exactly 3 `sorry`** (`ChallengeV02/YMChallengeV02.lean` 1;
  `report/Target.lean` 2), and **0** `admit`, `axiom`, `native_decide`, `unsafe`,
  `implemented_by`, `extern`, `opaque`, `#eval`.
- **Public compile/axiom spot-audit (independent copies):** `earlier report/Core.lean`
  38/38 theorem lines standard; `report/BlockAlgebra.lean` 11/11 standard;
  `report/Counterexamples.lean` 22/22 zero-axiom; `W37B2/TransferTower.lean` and
  `report/SDPIGram.lean` compile and print only standard/zero lines (parser
  matched 24/26 and 60/63 theorem names; no bad lines).  `report/AxiomAudit.lean`
  still **fails to compile** from the documented root due to bare
  `import FluxSplit` / `import PinnedCore` (existing defect unfixed).
- **report inbox Lean candidates:** 69 deduplicated `.lean` files across 38
  submitted slots; **all compile exit 0** under `v4.37.0-rc2`.  Static scan
  finds no `sorry`/`axiom`/`admit`/`unsafe`/`extern` in any candidate except
  **one**: the C07 F1 candidate `earlier report.lean` uses `native_decide` 3
  times (its report discloses this; it introduces compiler-trust/local axioms
  and conflicts with the public no-`native_decide` policy - convert to `decide`
  at higher runtime or keep private).  Axiom audit on clean candidates:
  **1,362 printed theorem/lemma lines = 1,287 standard + 75 zero-axiom + 0
  non-standard**; separate collision-resolved audits give 58/58 standard lines
  for the C10/C12 `SharpGram` version and 39/39 standard for the other version.
  No `sorryAx`, no `Lean.ofReduceBool`/`trustCompiler` trust in clean files.
- **Duplicate public destination collision:** two different report submissions
  target the same public paths `lean/YM/SharpGram/Core.lean` and
  `AxiomAudit.lean` (contents differ; both compile and are standard-axiom
  clean).  The integrator must pick one or merge under distinct topical paths.
  Many report candidates also use slot-style directories (`YM/W38_xxx`,
  `W38E100`); prefer topical module paths before public landing.

## 5. Errata and hygiene items exposed

- **E1 (C12 report, minor):** the scalar extremizer line prints `S=1`; exact
  values are `S=A-CD^{-1}C*=81/1000` and `D_A=D-C*A^{-1}C=1`.  All other
  extremizer values and checks are correct.
- **E2 (C01 report, rounding):** claimed `lambda_83<15.159950`; the exact
  rational table maximum is `9474969/625000=15.1599504` (still `<15.159951`).
- **E3 (C07 report, rounding/strict inequality):** at `beta=0.539` the exact
  weighted cube-family sum is `8.4854326e-10`, which exceeds the literal
  `<=8.485e-10` by `4.3e-14`; state `<=8.486e-10` (dominant `k=2` term alone is
  `8.4853818e-10`).  The `beta=0.54` bound `<=8.68e-10` holds (`8.6762879e-10`).
- **E4 (public docs/inventory):** report launch README still says "public tree 98
  files"; actual is 105 files (32,456 lines).  `docs/FORMALIZATION.md` line 27
  says "source files avoid `sorry`", inconsistent with the 3 disclosed code
  `sorry`s in 2 files (both already documented elsewhere).
- **E5 (cross-ledger):** C10 report/dossier `C=1 OPEN` vs C14 repaired proof
  `C=1 PROVED` - see §2; reconcile before public export.
- **E6 (integrator):** duplicate `SharpGram` Lean destinations and the
  `native_decide` candidate §4.

## 6. Reproduction

`python3 research/code/CERTIFIED_REPLICATION_ENGINE/replicate.py` (stdlib only)
prints `SUMMARY {'PASS': 100, 'FAIL': 0, 'CONTROL': 6}` and rewrites
`replication_table.json`; `lean W38Core.lean` (source attached as
`lean/YM/RatCert/Core.lean`) exits 0; `Audit_core.lean`/log reproduce the
23-theorem `#print axioms` ledger.  Audit scripts/logs are the submission's
supporting record; actual 4D SU(2) Wilson existence/mass-gap claims remain
**OPEN** and no toy/model-class result is presented as a Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
