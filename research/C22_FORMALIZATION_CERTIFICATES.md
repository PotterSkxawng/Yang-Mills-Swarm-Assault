# report - F1 Formalization/Reproducibility: C22 wall bridges, finite-group separators, and BP_loc

**Slot:** report · **Wave:** report · **Campaign:** C22 · **Role:** F1 Formalization/Reproducibility 1
**Deliverables:** `REPORT.md`, `C22Core.lean` (+ `C22Core.olean`, `AxiomCheck.lean`, `lean_check.log`, `axioms.log`), `certificate.py` + `certificate.json` + `certificate.log` (**148 PASS / 0 FAIL**), `verify_certificate.py` + `verify.log` (independent verifier, 20 groups + exact certificates PASS), `audit_public.py` + `audit_public.{json,log}` (public Lean snapshot audit), `Test.lean`/`Test2.lean`/`dbg_alt.py` scratch proofs retained.

---

## 0. Verdict at a glance

1. **New kernel-checked Lean 4 core `C22Core.lean` (`PROVED`, exact rational/combinatorial statements).** Self-contained over `Init` only (29 declarations, imports `Init`; no `sorry`, no custom `axiom`, no `native_decide`, no Mathlib). It formalizes: (i) the rational core of the literal-`FT-W` counterexample A (`ftw_counterexample_A`); (ii) the finite-group defect arithmetic (`finite_group_defect_arith`: `L ≥ 1/2 ⇒ 15L > 2/137`); (iii) the report boundary optimizer certificate and report erratum (`boundary_poly_nonneg`, `optimizer_boundary_cross`: `16(1+a)K1 ≤ n0(1-a)^2` and `u ≥ 2` imply `8K1(1+a)u ≤ n0(u-(1+a))^2`; `Kof 0 (1/8) 0 2 = 5/4`, printed `K0+6K1 = 3/4` wrong); and (iv) kernel-evaluated commuting-4-tuple counts `countComm4 2 z2mul = 16`, `countComm4 3 z3mul = 81`, `countComm4 8 q8mul = 736` plus `N_G ≥ 2|G|` instances. Compiles `exit 0` under pinned `leanprover/lean4:v4.37.0-rc2`; all 10 probed declarations report only `[propext, Classical.choice, Quot.sound]` (the three `decide` counts report none or `[propext, Classical.choice]`; see `axioms.log`).
2. **Certified finite-group census and universal separator bounds (`PROVED` finite algebra; `COUNTEREXAMPLE` in the constrained pure-link class).** `certificate.py` + independent `verify_certificate.py` verify 20 explicit group tables (axioms, conjugacy classes, centralizers, `N_G = |Hom(Z⁴,G)|` by the class-sum formula, brute-force `comm4` cross-check for all groups of order `≤ 8`). Every tested group satisfies `N_G ≥ |G| k(G) ≥ 2|G|` and the new elementary bound `N_G ≥ 3|G|-2`; hence `D = 15 log(N_G/|G|) ≥ 15 log 2 > 2/137`. New table entries beyond report: `A5: N=5820, k=5`; `GL(2,3)` order 48: `N=18816, k=8`; `Heis3` order 27: `N=26001, k=11`; extraspecial `2^{1+4}` order 32: `N=54016, k=17`; `C6: 1296`; `Dic4: 5056`.
3. **Exact rational/big-integer certificates for the three literal `FT-W` counterexamples A/B/C (`PROVED` rational certificates; `COUNTEREXAMPLE` abstract positive spectra).** Using Taylor-certified brackets `−1: r ∈ (367/1000,368/1000)`, `−0.1: r ∈ (904/1000,905/1000)` and `e² < 15/2`, exact integer inequalities prove `D>2/137` for A (`D=7.493930460`), B (`D=28.223246219`; corrected flux multiplicity `θ(2)=7e^{-2}`, not `49e^{-2}`), C (`D=10.359816761`); no floating-point trust is used. Repaired uniform budget rejects A/B/C and accepts the sample `(Θ,m,τ)=(0.87,3,2.5)` (`X=4.81e−4`, `D_bound=0.01443203`).
4. **Sharpened trace-multiplicity roots and level-uniform SC-W constants (`PROVED` arithmetic).** Roots `x_min(M)` of `15[2log(1+M e^{-x})−log(1+M e^{-2x})]=2/137`: `7.627544, 8.320813, 8.726319, 9.237177, 9.930349, 12.232956, 14.535543` for `M=1,2,3,5,10,100,1000` (70-digit Decimal verified in verifier). Level-uniform products: exact `∏_{j=1}^{12}(1+11/(2^j·2)) = 27.9358 ≤ e^{5.5}`; `K=4` product `4.766134`; level-dependent `K_j=n_j` gives `2^{12}=4096`. Optimizer boundary derivative-sign certificate checked on exact Fractions for `(a,K1,n0)=(0,1/8,2), (1/4,1/16,3), (1/2,1/64,3)`.
5. **Statement-fidelity finding on public Lean (`PROVED` static audit).** Current `public repository/lean` snapshot: **101 files, 30,441 lines, 2,273 declarations**, only 3 waived code-level `sorry` placeholders (`ChallengeV02/YMChallengeV02.lean:625`; `report/Target.lean:57,75`), 0 unwaived banned tokens. **Defect/ambiguity F1-C22-1:** public `CompactSimpleGroup` (`report/Definitions.lean:90-111`) has no connectedness/Lie/simplicity field; every finite group structurally instantiates it (discrete compact T2 topology, counting Haar, regular permutation representation into unitary matrices) despite its own docstring saying it "must not be instantiated by a finite abstract group". Hence abstract `[CompactSimpleGroup G]` theorems also apply to finite `G`; the Clay statement needs an enforced connected-simple-Lie hypothesis. `BPloc` matches Definition 83(a); no public Lean file formalizes the report/340 finite-group separators, FT-W counterexamples or optimizer erratum - this slot supplies their rational cores.

---

## 1. Machine-checked Lean core (`C22Core.lean`)

**File:** `working archive/report/C22Core.lean` · namespace `YM.W38F1.C22` · imports `Init` only · compile command:
`~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean -o C22Core.olean C22Core.lean` → `exit 0`.

### 1.1 Declarations (`PROVED`)
- Rational order/field helpers: `rat_div_pos`, `rat_div_le_iff`, `rat_le_div_iff`, `rat_lt_of_lt_of_le`, `rat_div_le_div_cross`.
- `ftw_counterexample_A`: for `r,L1,L2 : Rat`, `367/1000 ≤ r ≤ 368/1000`, `r/(1+r) ≤ L1`, `L2 ≤ r²`, proves `2/137 < 15(2L1 − L2)`. For `r=e^{-1}`, the elementary log bounds `log(1+r) ≥ r/(1+r)` and `log(1+r²) ≤ r²` supply the hypotheses. This is the exact rational skeleton of the literal-FT-W failure for spectrum `{1}` in zero flux plus one flux state at `E=1` (`ℓ0=1,t*=1/2,m=1,Θ=1`).
- `finite_group_defect_arith`: `1/2 ≤ L ⇒ 2/137 < 15L`. Since `N_G ≥ 2|G| ⇒ log(N_G/|G|) ≥ log 2 ≥ 1/2` (elementary `log 2 ≥ (2−1)/2`), this yields `D ≥ 15 log 2 > 2/137` for every nontrivial finite group once the count is supplied.
- `Kof K0 K1 a u := K0 + 2K1 + 4uK1/(u−(1+a))`.
- `boundary_poly_nonneg`: `u≥2, 1≤u0≤2 ⇒ u(2−u0)²/2 ≤ (u−u0)²`. Proof: identity
  `(u−u0)² − u(2−u0)²/2 = (u−2)² + (u−2)(2−u0²/2) ≥ 0`,
  both summands nonnegative since `u≥2` and `u0²≤4`; kernel-checked over `Rat`.
- `optimizer_boundary_cross`: `a≥0, a<1, K1≥0, n0>0, u≥2`, and boundary threshold `16(1+a)K1 ≤ n0(1−a)²` imply `8K1(1+a)u ≤ n0(u−(1+a))²`. Dividing by positive denominators gives the sign of `d/du log ϖ(u) = −1/u + 8K1(1+a)/(n0(u−(1+a))²) ≤ 0` on `u≥2`; hence the boundary optimizer sits at `u=2` (the exp-monotonicity step itself is analytic and is not encoded in core `Init`).
- `Kof_boundary_value : Kof 0 (1/8) 0 2 = 5/4` and `K_printed_wrong : 0 + 6·(1/8) = 3/4` (exact rational confirmation of report's repair of report's printed formula).
- `countComm4 (n) (m)` via structural fuel recursion; kernel-evaluated:
  `z2_comm4_count = 16`, `z3_comm4_count = 81`, `q8_comm4_count = 736`, and inequalities `2|G| ≤ N_G` for Z2, Z3, Q8.

### 1.2 Axioms and hygiene (`axioms.log`, `lean_check.log`)
Every probed declaration depends only on the standard three axioms `[propext, Classical.choice, Quot.sound]` (the `decide` counts depend on none or at most `[propext, Classical.choice]`); there are no `sorry`, `admit`, custom `axiom`, `native_decide`, `implemented_by`, `extern`, or `unsafe` tokens in `C22Core.lean` (comment/string-aware scan in `audit_public.py`). No Mathlib import.

**Honest limits of the Lean file.** (i) It is a rational/finite core; it does not import `Real.exp`/`Real.log`, and the log-inequality hypotheses are supplied to the theorem or proved outside Lean in `certificate.py`. (ii) Exp monotonicity in the optimizer objective is not formalized; only the derivative-sign polynomial and exact rational values are. (iii) General `N_G ≥ |G| k(G)` over all finite groups is proved mathematically + certified over 20 explicit tables, not formalized as a general group-theory theorem in core Lean.

---

## 2. Certified finite-group census and universal bounds (`certificate.py`, `verify_certificate.py`)

### 2.1 Statements (`PROVED`; `COUNTEREXAMPLE` in the constrained pure-link flat-refinement class)
For every nontrivial finite group `G`, let `N_G = |Hom(Z⁴,G)|` (commuting ordered 4-tuples) and `k(G)` be the number of conjugacy classes. report proved
`N_G = Σ_{[g]} (|G|/|C(g)|)·|Hom(Z³,C(g))| ≥ |G| k(G) ≥ 2|G|`,
hence the flat-constraint defect satisfies `D = 15 log(N_G/|G|) ≥ 15 log k(G) ≥ 15 log 2 > 2/137` for every nontrivial finite group.

**New elementary bound (F1).** `N_G ≥ 3|G|−2`: map each commuting pair `(a,b)` to the commuting 4-tuple `(a,b,b,b)` (injective). For every `g`, `|C(g)|≥1`; for `g≠e`, both `e` and `g` lie in `C(g)` and are distinct, so `|C(g)|≥2`. Therefore
`#{(a,b): ab=ba} = Σ_g |C(g)| ≥ |G| + 2(|G|−1) = 3|G|−2`,
and `3|G|−2 ≥ 2|G|` for `|G|≥2`. This gives an alternative proof of the universal lower bound without conjugacy classes; `certificate.py` checks `N_G ≥ 3|G|−2` for all 20 groups.

The class-sum formula `N_G = Σ_{[g]} |[g]|·H3(C(g))` with `H3(H)=Σ_{h∈H}H2(C_H(h))`, `H2(K)=Σ_{b∈K}|C_K(b)|` is exact; it is brute-force cross-checked for every tested group of order `≤8` (`C2,C3,C4,C5,C6,C8,V4,C2×C4,S3,D8,Q8`), and also `N_G ≥ 3|G|−2` is verified throughout.

### 2.2 Certified table (`N_G/|G|`, `D=15 log(N_G/|G|)`)
| G | \|G\| | abelian | k(G) | N_G | N_G/\|G\| | D |
|---|---:|---|---:|---:|---:|---:|
| C2 | 2 | yes | 2 | 16 | 8 | 31.191623 |
| C3 | 3 | yes | 3 | 81 | 27 | 49.437553 |
| C4 | 4 | yes | 4 | 256 | 64 | 62.383246 |
| V4 | 4 | yes | 4 | 256 | 64 | 62.383246 |
| C5 | 5 | yes | 5 | 625 | 125 | 72.424706 |
| C6 | 6 | yes | 6 | 1296 | 216 | 80.629176 |
| C8 | 8 | yes | 8 | 4096 | 512 | 93.574869 |
| C2×C4 | 8 | yes | 8 | 4096 | 512 | 93.574869 |
| S3 | 6 | no | 3 | 126 | 21 | 45.667837 |
| S4 | 24 | no | 5 | 2016 | 84 | 66.462252 |
| A4 | 12 | no | 4 | 576 | 48 | 58.068015 |
| A5 | 60 | no | 5 | 5820 | 97 | 68.620665 |
| D8 (order 8) | 8 | no | 5 | 736 | 92 | 67.826829 |
| Q8 | 8 | no | 5 | 736 | 92 | 67.826829 |
| Dic3 | 12 | no | 6 | 2016 | 168 | 76.859460 |
| Dic4 | 16 | no | 7 | 5056 | 316 | 86.336133 |
| 2T=SL(2,3) | 24 | no | 7 | 5856 | 244 | 82.457523 |
| GL(2,3) | 48 | no | 8 | 18816 | 392 | 89.568928 |
| Heis3=UT3(F3) | 27 | no | 11 | 26001 | 963 | 103.050801 |
| ES32=2^{1+4} | 32 | no | 17 | 54016 | 1688 | 111.469495 |

All satisfy `N_G ≥ |G| k(G) ≥ 2|G|` and `N_G ≥ 3|G|−2`; all `D ≫ 2/137`. The verifier re-derives each count from the serialized multiplication tables, checks all group axioms (associativity, identity at 0, inverses), and checks all rational/big-int certificates independently; `certificate.json` sha256 is recorded in `verify.log`.

---

## 3. Exact rational certificates for literal `FT-W`; repaired budgets; optimizer

### 3.1 Literal `FT-W` counterexamples A/B/C (`COUNTEREXAMPLE`, exact rational certificates)
For an excited spectrum with `z_i=0` (no zero-flux excited state), total short-time trace `Θ`, full/zero-flux gap choices as in report, literal `FT-W` imposes no quantitative FVC budget. With `r=e^{-1}`:
- **A** (one flux state at `E=1`, `m=1`, `Θ=1`): `D=15[2log(1+r)−log(1+r²)]=7.493930460`.
- **B** (seven flux states at `E=1`, `z=0`, `Θ=0`): `D=15[2log(1+7r)−log(1+7r²)]=28.223246219`. (The two-time trace is `θ(2)=7r²`, not `49r²`; corrected relative to my first draft, matching report's `28.223246`.)
- **C** (zero-flux gap `+∞`, one flux state at `E=0.1`, `m=1`, `Θ=1`): with `r=e^{-0.1}`, `D=15[2log(1+r)−log(1+r²)]=10.359816761`.

Exact certificates (`certificate.py`, rechecked by `verify_certificate.py`): alternating Taylor series `N=30/34` certify `367/1000<e^{-1}<368/1000` and `904/1000<e^{-0.1}<905/1000`; positive-series + geometric tail certify `e²<15/2`. For each of A/B/C, `D>2/137 ⇔ (A²/B)^{2055}>e²`; exact integer arithmetic verifies `A_lo^{4110} > (15/2)·B_hi^{2055}` (`A_lo=1+α·r_lo`, `B_hi=1+β·r_hi²` with `(α,β)=(1,1),(7,7),(1,1)`), so no floating-point trust is needed.

### 3.2 Repaired `FT-W*` budget and trace-multiplicity roots (`PROVED` arithmetic)
Uniform repaired budget `Θ e^{-m(ℓ0-t*)} ≤ η* = e^{1/2055}−1`; `30 log(1+η*)=2/137` to `1e-14`. A, B, C are rejected (`X=0.6065, 4.246, 0.9512 > η*≈4.867e−4`). Sample `(Θ,m,ℓ0−t*)=(0.87,3,2.5)` has `X=0.00048118 ≤ η*`, `D_bound=0.01443203 ≤ 2/137` - accepted. Sharp multiplicity roots `D_ex(M,x)=15[2log(1+M e^{-x})−log(1+M e^{-2x})]=2/137` (`70`-digit Decimal bisection):

| M | 1 | 2 | 3 | 5 | 10 | 100 | 1000 |
|---|---:|---:|---:|---:|---:|---:|---:|
| x_min(M) | 7.627544 | 8.320813 | 8.726319 | 9.237177 | 9.930349 | 12.232956 | 14.535543 |

These reproduce report/340 to `<2e-5`; all satisfy `D_ex(M,x_min)=2/137` to `<1e-40`.

### 3.3 Boundary optimizer and report erratum (`PROVED` rational core)
With `K(u)=K0+2K1+4uK1/(u−(1+a))`, the report boundary threshold is `K1 ≤ K1* = n0(1−a)²/[16(1+a)]`, giving `K_bdy=K0+2K1+8K1/(1−a)` at `u=2`. Exact checks: at `(K0,K1,a,n0)=(0,1/8,0,2)` (threshold equality), `K(2)=5/4`, while the report printed formula `K0+6K1=3/4` is wrong; `Kof_boundary_value` and `K_printed_wrong` are kernel-checked in Lean. The derivative-sign inequality `8K1(1+a)u ≤ n0(u−(1+a))²` is proved in Lean (`optimizer_boundary_cross`) and checked on 5,001 grid points; additional exact points `(1/4,1/16,3)`, `(1/2,1/64,3)` pass. Level-uniform product checks: `∏_{j=1}^{12}(1+11/(2^j·2))=27.9358<e^{5.5}`; `∏(1+4/(2^j·2))=4.766134`; level-dependent `K_j=n_j` gives `C_{B,j}=2`, product `2^{12}=4096→∞`.

---

## 4. Public Lean statement-fidelity and coverage audit (`audit_public.py`)

Snapshot: `public repository/lean` = **101 `.lean` files, 30,441 lines, 2,273 declarations**, manifest sha256 `a5f0f887…c0b1`; banned-token scan (comment/string-aware) finds only the three known waived `sorry` placeholders (`YM/ChallengeV02/YMChallengeV02.lean:625`; `YM/report/Target.lean:57,75`), 0 unwaived findings, 0 custom axioms. `public repository` git status remained clean; no writes.

| ID | Location | Finding | Label |
|---|---|---|---|
| F1-C22-1 | `YM/report/Definitions.lean:90-111` | `CompactSimpleGroup` lacks connectedness/Lie/simplicity fields; finite groups instantiate it (discrete topology, counting Haar, regular permutation rep into unitary matrices), contradicting its own docstring warning. Abstract `[CompactSimpleGroup G]` theorems therefore also apply to finite `G`; the Clay statement needs an enforced connected-simple-Lie hypothesis. | `PROVED` static statement-fidelity defect |
| F1-C22-2 | `YM/report/Definitions.lean:150-239` | `BPloc` is exactly the `K^t` contraction with `ε=ϖn⁴/L⁴` on `IsLocal` functions supported in boxes side `≤L/2`, matching Definition 83(a)/`BTUN_CUBE` line 33; `report/Target.lean` carries the two `sorry` targets. | `PROVED` static alignment |
| F1-C22-3 | public `lean/YM` coverage | Public tree has flux-split, pinned/defect, SDPI Gram/upgrades and the conditional `BP_loc⇒gap` placeholder, but **no** formalization of report/340 finite-group separators, literal FT-W counterexamples, or the report optimizer erratum. New `C22Core.lean` provides their rational cores. | `PROVED` coverage gap filled |
| F1-C22-4 | `YM/report/Target.lean:42-57` | `hBP` quantifies over all `k,L∈Lset k` and all Wilson measures `μ`, matching `BP_loc` on infinitely many even `L≥2n+4`; torus-limit hypothesis `hω` is explicitly not encoded (no `StateZ4` type). | `PROVED` quantifier audit |

No new defects in the public tree were found beyond known F1-C22-1 and the pre-existing waivers/`Target` placeholders; the report `report/BlockAlgebra.lean:82` line content has changed in the current snapshot (integrator-side update), so no claim about that historical line is repeated here.

---

## 5. Red-team audit

1. **Independent verifier.** `verify_certificate.py` shares no code with `certificate.py`; it re-checks group axioms from serialized tables, recomputes conjugacy classes, centralizers, `N_G` and `D`, brute-force enumerates `comm4` for every group of order `≤8`, and independently re-runs the Taylor brackets, big-int inequalities, optimizer identities, and root table. All PASS.
2. **Corrections caught during self-audit.** (a) Counterexample B initial draft used `B=1+49r²` instead of the correct `1+7r²`; fixed and verified `D_B=28.223246219` matches report. (b) Trace-root check initially confused `x_min` with `log(M/x_min)`; fixed: `x_min(M)` is already `log M − log θ_c(M)`, matching report/340. (c) Optimizer grid point `(a=1/4,K1=1/16,n0=2)` violated the boundary threshold (`1.25>1.125`) and was replaced by admissible points `(1/4,1/16,3)`, `(1/2,1/64,3)`. (d) Extraspecial `2^{1+4}` initial cocycle was symmetric and produced an abelian group; corrected to a genuine nonabelian extraspecial group (`order 32, k=17, N=54016`).
3. **Scope honesty.** Every finite-group separator remains in the constrained pure-link flat/layered class (not a finite-β 4D SU(2) Wilson Gibbs measure). Literal FT-W counterexamples are abstract positive transfer spectra; repaired `FT-W*` is a consumer of `E`, not a Wilson proof. No 4D SU(2) Wilson existence, mass gap, `SC-W*`, or `FT-W*` input is closed; Clay remains `OPEN`.
4. **Residual formalization gaps.** General `N_G ≥ |G|k(G)` is proved mathematically and certified table-by-table in Python, not formalized as a general Lean theorem; Lean does not encode real exp/log or the exp-monotonicity step of the optimizer; finite-group brute-force cross-check covers order `≤8` only (larger groups rely on the class-sum formula, cross-checked where feasible against report tables).

---

## 6. Consumer bridge

- **C22 ledger:** `C22Core.lean` gives machine-checked rational anchors for literal `FT-W` refutation (A), the universal finite-group defect lower bound, the optimizer boundary `K_bdy`/report erratum, and Q8/Z2/Z3 counts. `certificate.py` + `verify_certificate.py` are reusable for C24 certified-computation replication and for report C22 siblings (E1 census an earlier working report, trace-optimization an earlier working report).
- **mass-gap and block-averaging routes and SC-W/FT-W:** the new `CompactSimpleGroup` fidelity flag F1-C22-1 means any public Lean theorem stated with only `[CompactSimpleGroup G]` must either add connected-simple-Lie hypotheses or be reinterpreted at finite groups; this directly affects public uses of `BPlocOn`/`BPOn` and `CompactSimpleGroup` in wall-bridge formalizations. The constrained separators (`N_G` bound, `D=15log(N_G/|G|)`) explain why no structural proof can close `(H2)+BP_loc⇒E` without Wilson-specific thermal/multiplicity control.
- **Actual-Wilson target unchanged:** `SC-W*` (`E/FVC + locality ⇒ (H2)_diag`) and `FT-W*` (`(H2)+BP_loc + Wilson thermal/multiplicity ⇒ E/FVC`) remain `OPEN`; the rational cores here do not prove or refute an actual finite-β 4D SU(2) Wilson input.

---

## 7. Exact labels and reproducibility

**Labels.** `PROVED`: `C22Core.lean` rational/combinatorial/core theorems; finite-group class-sum/universal-bound algebra, 20-table census, exact big-int certificates for FT-W counterexamples A/B/C, trace roots, optimizer boundary/erratum, public-Lean static audit. `COUNTEREXAMPLE`: literal `FT-W` abstract spectra A/B/C; finite-group flat/layered separators (constrained pure-link class). `OPEN`: actual finite-β 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H2)`, `BP_loc`, and the Clay mass gap. `PROVED-CONDITIONAL`: the wall-bridge consumer implications (`FT-W*⇒E`, SC-W rate closure) are unchanged from earlier working reports and are not newly advanced for Wilson here.

**Reproduce (from `working archive/report`):**
```sh
python3 certificate.py > certificate.log         # 148 PASS / 0 FAIL, writes certificate.json
python3 verify_certificate.py > verify.log       # independent verifier PASS
python3 audit_public.py > audit_public.log       # public Lean scan + manifest
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean -o C22Core.olean C22Core.lean
LEAN_PATH=. ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean AxiomCheck.lean > axioms.log
```
**Credits (internal prior inputs, quote-only):** report/282/284/285/286/287/289; report/339/340/343/344/345/429; report/SDPI_GRAM_CLOSE, report flat-Haar Z2 separator, report extended-label model; public Lean archive files cited by path. External results are not needed for any new result here and are credited in report/340 (an external public claim `yang-mills-group/YM` @ `319ecd5…` Apache-2.0; Shoal issues #8/#11; Alpoge-Sussman cite-only; Goldstein-Guevara QED3 Apache-2.0; etc.); no external files copied, no unlicensed material used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
