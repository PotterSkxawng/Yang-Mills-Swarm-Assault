# Kernel-checked finite/rational core for C14: B4 OPE selection, channel margin/subtraction, weighted floor, and plaquette counting

## Integrator card

- **Claims and labels.**
  - **(F1-1, `PROVED`, Lean-kernel-checked finite arithmetic)** Exact B4 signed-permutation character arithmetic on all 384 signed 4x4 permutation matrices (with full 24x16 construction and no duplicates):
    `Hom_{B4}(R4⊗V4, 1)=0`, `Hom_{B4}(R4⊗V4, V4)=0`, `Hom_{B4}(R4⊗V4, V5)=53`, `Hom_{B4}(R4⊗V4, V6big)=0` on the **ambient** 780-dimensional `V6big` only; and first-order `Hom_{B4}(S1,1)=3`, `Hom_{B4}(S1,V6big)=1373` (ambient-only). Dimensions certified: `4, 6, 4, 21, 20, 120, 780, 84, 336` for `R4, Λ², Λ³, V4, DF, V5, V6big, R4⊗V4, S1`.
  - **(F1-2, `PROVED`, Lean-kernel-checked exact algebra)** `sigma(w,d;κ,θ)=max(7-w-θ, 7-d+κ-θ)`, `sigma_worst(w;m,κ,θ)=max(7-w-θ, 6-m+κ-θ)`, and the exact threshold equivalence `sigma_worst<2 ↔ w+θ>5 ∧ m+θ>4+κ`. Fixed `m=5,w=7,θ=0`: `sigma_worst = max 0 (1+κ)` and `sigma_worst<2 ↔ κ<1`. Among the seven downward-closed prefixes of `{0,4,5,6,7,8}`, exactly four pass at `(w,κ,θ)=(7,0,0)`; every passing prefix contains `{0,4,5}`, so `{0,4,5}` is the unique inclusion-minimal passing subtraction set. Exact geometric-sum identity `(r-1)Σ_{j=0}^{N-1}r^j = r^N-1`.
  - **(F1-3, `PROVED`, Lean-kernel-checked finite rational algebra)** Finite-family weighted floor criterion `(∃w, b≤w ∧ w≤Cp) ↔ b≤Cp` (pointwise and atom-indexed family form), and exact `m=k²` separator identities: with `p=1/k²`, `w=1/k` (`k>0`), `w/p=k` while `w²/p=1` for every `k`.
  - **(F1-4, `PROVED`, Lean-kernel-checked finite counting)** `24(n+1)^4 ≤ 384 n^4` for every natural `n≥1` (the crude plaquette-counting bound behind `ρ_B ≥ exp(-768βn'^4)`; equality at `n=1`).
  - **(F1-5, `PROVED` by Python audit outside Lean)** Actual-`V6` repair check: explicit invariant `C_6(F_0)=6 ≠ 0` and `C_6` invariant under all 384 B4 elements; combined with Lean `Hom(S1,1)=3` this certifies the finite linear-algebra lower bound `dim Hom_{B4}(S1,V_6) ≥ 3·1 = 3 > 0` (erratum E-C14-1 repair). The linear-algebra composition step itself is audited in prose/checks, not formalized in Lean.
  - **Scope guard.** All statements above are finite/rational/algebraic cores. Actual 4D SU(2) Wilson `(I1)`, weighted density floor, actual `V_6` quotient multiplicity (beyond `≥3`), exact coincident subtraction, `(I2)`, `E`/Hyp.10.16, Ward/F3 as Wilson theorems, scalar Wightman reconstruction, frame `E1`, mass gap, and Clay problem remain **OPEN**; no actual-Wilson theorem, counterexample, or toy-to-Wilson upgrade is claimed. The ambient multiplicity `1373` is never asserted as an actual-`V_6` multiplicity; the seed B4 report's full-source `sigma=0, κ<2` upgrade is not restated as proved (correct fixed-`d_C≤5` margin is `sigma=1`, `κ<1`, matching errata E-C14-1/E-C14-2).
- **Scope.** `import Init` only; no Mathlib, no real analysis, no measures, no exponentials, no Wilson action, no representation-theory quotient theorem. B4 characters are computed from literal signed permutation matrices (kernel reduction via `decide`, not `native_decide`).
- **Constants.** B4 order `384=24·16`; `dim V6big=20+6·60+400=780`; order-zero multiplicities `(d0,d4,d5,d6big)=(0,0,53,0)` with sums `(0,0,20352,0)`; `Hom(S1,1)=3` (sum `1152`); ambient `Hom(S1,V6big)=1373` (sum `527232`); six nonzero trace classes cancel pairwise: `(1,-65520),(12,-384),(16,-384),(12,384),(16,384),(1,65520)` with sum `0`; `sigma(7,d,0,0)` for `d=0,4,5,6,7,8` equals `7,3,2,1,0,0`; prefix worst margins `7,3,2,1,0,0,0`; passing prefixes `{0,4,5}⊂{0,4,5,6}⊂{0,4,5,6,7}⊂{0,4,5,6,7,8}`; `C_6(F_0)=6`; counterexample ratios `(w/p,w²/p)=(k,1)`; count bound `24·2^4=384·1^4` at `n=1`.
- **Files.** `CLAIM.md`; `Core.lean` (self-contained Lean 4.37.0-rc2, `import Init`); `AxiomAudit.lean`; `compile_lean.sh`; `lean_compile.log`; `compile_lean.log`; `axiom_audit.log` (42 declarations); `checks.py`; `checks.log`; `REPORT.md`.
- **One-line public summary.** A self-contained Lean 4 kernel-checked rational/finite core certifies the exact B4 signed-permutation multiplicities (including ambient `1373` and `Hom(S1,1)=3`), the exact channel-margin threshold and unique minimal `{0,4,5}` subtraction, the finite weighted floor criterion with `m=k²` separator, and the plaquette-counting inequality, with only standard axioms and all actual 4D SU(2) Wilson inputs left open.
- **Opening exploited -> result -> ledger item moved.** Prior Campaign C14 dossier/ledger errata E-C14-1/E-C14-2 and the seed B4 trace-class table + weighted-norm/OPE Theorems 1-4 + prior Chief exact checks -> new self-contained Lean 4 kernel-checked certificate and axiom audit: formalizes B4 character arithmetic, channel-margin/subtraction core, floor criterion/counterexample and plaquette count; repairs the ambient-to-actual scope boundary and records C6 lower-bound assembly -> ledger moves: **C14-L2** finite formal core (order-zero `0/53`, ambient first-order `1373`, `Hom(S1,1)=3`) newly kernel-checked and fidelity-locked; **C14-L3** algebra/kinematic core (`sigma`, threshold, fixed-`m=5` `κ<1`, minimal `{0,4,5}`) newly kernel-checked; **C14-L5/L7** finite floor criterion and `m=k²` separator core kernel-checked; **C14-L1/L6** counting bound kernel-checked. All actual-Wilson items remain `OPEN`.

---

## 1. Results and theorem map

All theorem names below are in namespace `YM.WeightedOPECore` in `Core.lean` and are axiom-audited in `AxiomAudit.lean` / `axiom_audit.log`.

### 1.1 B4 signed-permutation character core (`C14-L2`)

Construction: `allLists4` enumerates all `4^4=256` length-4 lists over `{0,1,2,3}`; `isPerm4` filters the 24 distinct permutations (certified `perms4_count : perms4.length=24`, `perms4_nodup : perms4.Nodup`); `allSigns` enumerates the 16 sign vectors (`allSigns_count : allSigns.length=16`, `allSigns_nodup : allSigns.Nodup`); `signedPerms` is the `24×16` product, certified `B4_card : signedPerms.length=384`. For a signed permutation, `tracePow p s k` computes `tr(g^k)` for `k=1..6` by exact monomial-matrix iteration; characters are evaluated by the exact polynomial formulas for `R4`, `Λ²R4`, `Λ³R4`, `V4=Sym²(Λ²R4)`, `DF=R4⊗Λ²−Λ³`, `V5=Λ²⊗DF`, `Λ³(Λ²)`, `J4amb=Sym²R4⊗Λ²`, and `V6big=Λ³(Λ²) ⊕ [Λ²⊗J4amb] ⊕ [DF⊗DF]`. `homCount f = (Σ_{g∈B4} f(g))/384` uses exact integer division; all sums are certified divisible by 384 (`B4_dims` gives dimensions `4,6,4,21,20,120,780,84,336`).

Kernel-checked theorems (`by decide` on exact integer lists; no `native_decide`):

| Theorem | Statement | Value |
|---|---|---|
| `B4_d0_zero` | `Hom_{B4}(R4⊗V4, 1)` | `0` |
| `B4_d4_zero` | `Hom_{B4}(R4⊗V4, V4)` | `0` |
| `B4_d5_53` | `Hom_{B4}(R4⊗V4, V5)` | `53` (sum `20352`) |
| `B4_d6big_zero` | `Hom_{B4}(R4⊗V4, V6big)` (ambient) | `0` |
| `B4_S1_trivial` | `Hom_{B4}(S1, 1)`, `S1=R4⊗R4⊗V4` | `3` (sum `1152`) |
| `B4_S1_V6big` | `Hom_{B4}(S1, V6big)` (ambient) | `1373` (sum `527232`) |

Statement-fidelity: `V6big` is the 780-dimensional ambient representation that surjects onto the actual weight-6 dictionary `V_6`; `B4_d6big_zero` proves vanishing only on this ambient. It does **not** imply `Hom(R4⊗V4,V_6)=0` or actual multiplicity `1373`. `B4_S1_V6big=1373` is retained strictly as the ambient first-order multiplicity (erratum E-C14-1). The actual-`V_6` nonvanishing lower bound `≥3` uses `B4_S1_trivial=3` plus the explicit invariant `C_6` (verified independently in `checks.py`: `C_6(F_0)=6` and invariant under all 384 B4 elements); the linear-algebra composition `Hom(S1,1)→Hom(S1,V6)` is audited in the report, not formalized in Lean. By contrast, every theorem in the table above is directly kernel-checked.

### 1.2 Channel margin, threshold, and minimal subtraction (`C14-L3`)

- `sigmaWorst_lt_two_iff`: for all rational `w,m,κ,θ`, `sigmaWorst w m κ θ < 2 ↔ 5 < w+θ ∧ 4+κ < m+θ`.
- `sigmaWorst_fixed_m5_eq`: `sigmaWorst 7 5 κ 0 = max 0 (1+κ)`.
- `sigmaWorst_fixed_m5_iff`: `sigmaWorst 7 5 κ 0 < 2 ↔ κ < 1`.
- `sigma_w7_d0/d4/d5/d6/d7/d8`: `sigma(7,d,0,0)=7,3,2,1,0,0`.
- `worstSigmaPrefix_nil/0/04/045/0456/04567/045678`: values `7,3,2,1,0,0,0` for the seven prefixes of `{0,4,5,6,7,8}`.
- `passing_prefixes_iff`: for every prefix `p`, `p ∈ passingPrefixes ↔ worstSigmaPrefix p < 2`; `passing_prefixes_count : passingPrefixes.length=4`; `passing_prefixes_contain_045` checks every passing prefix contains `0,4,5`; `prefix_045_member`; `minimal_subtraction_045` bundles `{0,4,5}` membership and containment in every passing prefix, proving unique inclusion-minimality among downward-closed prefixes.
- `geom_sum_mul`: `(r-1)·geomSum r N = r^N - 1`; `geom_sum_closed`: for `r≠1`, `geomSum r N = (r^N-1)/(r-1)`. This is the exact rational geometric-sum core behind the channel sums (applied to `r=L^p`), not the analytic OPE estimate itself.

Statement-fidelity: this is exact algebra/kinematics for the channel exponent, not an actual-Wilson subtraction theorem. In particular the fixed `d_C≤5` result is `sigma=1, κ<1`, never `sigma=0, κ<2`; leaving `d_C=5` unremoved keeps `sigma≥2`.

### 1.3 Finite-atom weighted floor criterion and `m=k²` separator (`C14-L5/L7`)

- `weighted_floor_criterion`: for rationals `b,p,C`, `(∃w, b≤w ∧ w≤C·p) ↔ b≤C·p`.
- `weighted_floor_criterion_family`: for any type `ι` and functions `b,p:ι→Rat`, `(∃w:ι→Rat, (∀i,b i≤w i) ∧ (∀i,w i≤C p i)) ↔ ∀i, b i≤C p i`. This is the exact atom-wise floor criterion underlying the `L¹→L^∞` weighted conditional-expectation theorem: a floor is attainable at constant `C` iff it is pointwise dominated by `C·p`.
- `counterexample_wpdRatio`: for `k>0`, `wpdRatio (1/k²) (1/k) = k` where `wpdRatio p w = w/p`.
- `counterexample_l2SqRatio`: for `k>0`, `l2SqRatio (1/k²) (1/k) = 1` where `l2SqRatio p w = w²/p` (the square of the sharp `L¹→L²` norm `w/√p` on equal atoms).
- `counterexample_positive_mass`: `1/k²>0` for `k>0`.
This certifies the finite-algebra content of the `m=k²` family: equal atom masses `p=1/k²`, weights `w=1/k`, squared `L¹→L²` norm constant `1` while the pointwise WPD ratio `w/p=k` diverges. It is not a measure-theoretic statement about general probability spaces.

### 1.4 Finite-volume plaquette counting (`C14-L1/L6`)

`block_plaquette_count`: for every `n≥1`, `24(n+1)^4 ≤ 384 n^4`. This is the elementary counting inequality `N_P(B) ≤ 24(n'+1)^4 ≤ 384 n'^4` entering the finite-volume Wilson bare-link density bound `ρ_B ≥ exp(-768βn'^4)`. Lean does not formalize the exponential/Wilson-action analytic step; only the exact natural-number counting inequality is kernel-checked.

---

## 2. Statement-fidelity audit (what is and is not formalized)

| Headline | Source statement | Lean formalization | Fidelity verdict |
|---|---|---|---|
| Order-zero B4 selection | `Hom_{B4}(R4⊗V4,V_d)`: `d=0,4,6 -> 0`, `d=5 -> 53` | `B4_d0_zero`, `B4_d4_zero`, `B4_d6big_zero` (ambient `V6big`), `B4_d5_53` | Exact finite character computation; `d=6` strictly ambient. Actual `V_6` vanishing is NOT claimed by Lean (indeed actual `V_6` has first-order channels). |
| First-order B4 ambient | Ambient multiplicity `1373`; actual `V_6` first-order dim `≥3` via `C_6` | `B4_S1_V6big` (`1373`), `B4_S1_trivial` (`3`); `C_6` checked in `checks.py` | Ambient `1373` exact; actual `≥3` lower bound is Lean arithmetic plus external invariant check and prose linear algebra, not a Lean theorem about `V_6`. |
| Channel margin | `sigma(w,d;κ,θ)` and `sigma_worst<2 ↔ w+θ>5 ∧ m+θ>4+κ`; fixed `κ<1` | `sigmaWorst_lt_two_iff`, `sigmaWorst_fixed_m5_eq/iff`, `sigma_w7_d*` | Exact rational algebra; analytic OPE remainder and actual Wilson subtraction remain OPEN. |
| Minimal subtraction | Unique inclusion-minimal downward-closed passing set `{0,4,5}` | `passing_prefixes_iff`, `passing_prefixes_count`, `passing_prefixes_contain_045`, `minimal_subtraction_045` | Exact finite enumeration over the seven prefixes; Smith low-grade dimension inputs quoted, not reproved in Lean. |
| Weighted floor / `m=k²` | finite-atom floor criterion; counterexample to finite-`q` norms implying pointwise floor | `weighted_floor_criterion_family`, `counterexample_wpdRatio`, `counterexample_l2SqRatio` | Exact finite rational algebra; full conditional-expectation norm formula and measure theory are in seed reports, not formalized here. |
| Plaquette counting | `N_P(B)≤24(n'+1)^4≤384n'^4` | `block_plaquette_count` | Exact natural-number inequality only; exponential density bound/Wilson measure not formalized. |

**Explicitly NOT formalized in Lean:** actual B4 quotient representation `V_6`; actual coincident subtraction operators; conditional expectations/measures/integrals; real logarithms/exponentials; Wilson action measure; thermodynamic/continuum limits; Ward/F3; Wightman reconstruction; mass gap. No slot claims a 4D SU(2) Wilson theorem.

---

## 3. Axiom, sorry, and reproducibility audit

- **Compile:** `compile_lean.sh` runs Lean `4.37.0-rc2` (commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`) on `Core.lean` (`import Init` only); exit `0`, `lean_compile.log` empty of errors/warnings; compile time about `1m40s`-`2m` on this machine (kernel reduction of the 384-element character sums; `maxRecDepth 200000` local option). Deterministic, no external dependencies.
- **Axioms:** `AxiomAudit.lean` prints `#print axioms` for all 42 declarations into `axiom_audit.log`. Every declaration either `does not depend on any axioms` or depends only on a subset of `{propext, Classical.choice, Quot.sound}`: exactly standard Lean axioms; no `sorryAx`, no `Lean.ofReduceBool`, no `Lean.trustCompiler`, no custom axiom. Source contains no `sorry`, `admit`, `native_decide`, custom `axiom`, `unsafe`, or `partial` (checked by `checks.py`).
- **Independent Python checks:** `python3 checks.py > checks.log` recomputes from scratch (pure stdlib, no imports from seed scripts) all B4 characters/multiplicities, the six-class cancellation, `C_6` invariance over all 384 B4 elements, channel threshold grid, prefix enumeration, geometric sums, `m=k²` ratios, counting bound, and audits the Lean source/axiom log. Result: `TOTAL PASS=131 FAIL=0` (exact count in `checks.log`).
- **Reproduce:** in this directory run `sh compile_lean.sh` then `python3 checks.py`; logs: `lean_compile.log`, `compile_lean.log`, `axiom_audit.log`, `checks.log`. `Core.olean` SHA-256 `e83463782a5f5edd1f86391b224e8f36bb420687c63a28ab338a6dcbb937b084` (in `compile_lean.log`); `Core.lean` (324 lines) SHA-256 `86d932e7ee761be42e364e8247433b2abca067c1647ac7c835f3cea27214f6ca`.

---

## 4. Ledger impact and remaining OPEN items

- **C14-L2:** finite B4 core newly kernel-checked: order-zero `(0,0,53,0)` with `d=6` strictly on ambient `V6big`, ambient first-order `1373`, `Hom(S1,1)=3`; actual-`V_6` `≥3` repair assembly audited (C6 invariant). Formal status: `PROVED` finite; actual Wilson OPE subtraction `OPEN`; exact actual-`V_6` multiplicity beyond `≥3` `OPEN`.
- **C14-L3:** `sigma` threshold equivalence, fixed-`m=5` `κ<1`, minimal `{0,4,5}` and geometric-sum core newly kernel-checked (`PROVED` algebra/kinematic); actual Wilson channel/subtraction `OPEN`.
- **C14-L5/L7:** finite atom-wise floor criterion and `m=k²` separator ratios kernel-checked (`PROVED` finite/abstract); actual Wilson weighted floor `OPEN`.
- **C14-L1/L6:** plaquette-counting inequality kernel-checked (`PROVED` finite counting); finite-volume exponential density bound and true Wilson RG floor `OPEN`.
- **Errata fidelity:** E-C14-1 (ambient `1373` ≠ actual multiplicity) and E-C14-2 (no full-source `sigma=0,κ<2`) respected throughout; no overclaim.

**Final status.** Actual 4D SU(2) Wilson `(I1)`, weighted density floor, actual `V_6` quotient multiplicity, exact coincident `d_C≤5` subtraction, `(I2)`, `E`, Ward/F3, scalar/frame Wightman reconstruction, and mass gap remain `OPEN`. This lane contributes a kernel-checked finite/rational formalization and axiom/fidelity audit only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
