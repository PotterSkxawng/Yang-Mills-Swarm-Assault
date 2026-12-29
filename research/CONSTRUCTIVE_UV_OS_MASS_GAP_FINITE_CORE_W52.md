# Machine-Checked Finite Rational Core for the Constructive UV-OS, Reconstruction and Mass-Gap Consumer Chain

## Summary card

- **Claims and labels:**
  - **PROVED (finite rational algebra, Lean-kernel-checked):** 156 theorems in a self-contained Lean 4 module (`import Init` only), zero `sorry`, zero custom axioms; axiom audit shows 27 theorems depend on no axioms and 129 only on the standard axioms `propext`, `Classical.choice`, `Quot.sound`.
  - **PROVED (exact rational computation):** 3,994 deterministic exact-Fraction checks pass with 0 failures and 12/12 corruption controls rejected.
  - **COUNTEREXAMPLE (finite-state abstract transfer class):** an exact rational two-state reversible transfer family has `r_N=(2N−1)/(2N+1)`, `Δ_N=N log((2N+1)/(2N−1))→1`, indicator variance `(N−1)/N²→0`, and satisfies the rescaled spectral gap and one-box trace bound, while a companion with the identical eigenvalues and gap has variance `1/4`. Thus the nontriviality clause `(NT)` is logically independent of the spectral/gap hypotheses and cannot be dropped.
  - **Finite consumer set-system:** the six-leaf open-input set is complete and sufficient but not inclusion-minimal; there are exactly two minimal sufficient routes and five inclusion-minimal cut sets: `{SmithExistence}`, `{SmithOS}`, `{E,H2_diag}`, `{E,Def44}`, `{E,AC}`.
- **Scope:** finite rational transfer algebra, exact rational constants and intervals, a finite Boolean consumer DAG, and a concrete three-level rational class-extremum calculation. **No actual 4D SU(2) Wilson existence, UV-OS/O4c, OS/Wightman reconstruction, continuum limit, mass-gap or Clay theorem is proved.** All actual-Wilson hypotheses remain OPEN.
- **Key constants:** `c=1/8192`; `δ=e^c−1=1.2207776338e−4`; `a_*=log(1/δ)=9.0108523115...`; `2c−1/4097=1/16781312`; `D_*=2/137`; `C_*=1708/25`; `q_max=3416/3425`; `δ_10^max=(25/1708)q_max^1024=9.8926626483e−4`; H2 `q_2=625/16`, baseline `16/625`, improved `1/16` (factor `625/256`); class-extremum ratios `(1/8,1/16)` with sums `3/16`, `5/256`, `9/4096`.
- **One-line summary:** A self-contained Lean 4 and exact-rational certificate locks the finite skeleton of the constructive UV-OS → OS/Wightman → mass-gap consumer chain - 156 kernel-checked theorems, 3,994 exact checks, the exact two-state trivial-limit counterexample, the two-route/five-cutset consumer DAG, and certified consumer constants - while the actual 4D SU(2) Wilson existence, continuum limit and mass gap remain open.

## 1. The strongest finite statements

The constructive chain from a lattice UV cutoff to a continuum OS/Wightman theory with a mass gap has open analytic leaves for actual 4D SU(2) Wilson theory. Its finite kernel-checkable content consists of:

1. **Two-state reversible transfer identities.** For stationary weights `(a,1−a)` and flip rate `α`, with
   `(Kf)_+ = (1−α(1−a))f_+ + α(1−a)f_−`, `(Kf)_− = α a f_+ + (1−α a)f_−`,
   the module proves for all rational `a,α` and all `f : Bool → Rat`:
   - `Var_a(f) = a(1−a)(f_+−f_−)²`;
   - `K f = mean(f) + (1−α)(f−mean(f))`, hence exact one-step covariance `Cov₁(f)=(1−α)Var(f)`;
   - indicator variance and covariance formulas for `π₁+π₂=1`.
2. **Exact rational trivial-limit and nontrivial companion families.** For `N ∈ {2,3,4,5,10,100}`:
   - trivial family `K_N` with `p=2(N−1)/(N(2N+1))`, `q=2/(N(2N+1))`: row-stochastic, trace `1+r_N`, determinant `r_N`, eigenvector `(N−1,−1)` for `r_N`, detailed balance at `(1/N,1−1/N)`, indicator covariance `r_N(N−1)/N²`, variance `≤1/N`;
   - companion `K_N^{comp}` with `p=q=1/(2N+1)`: same trace, determinant, eigenvalues `1,r_N`, detailed balance at `(1/2,1/2)`, indicator variance `1/4`;
   - the two families share the same rescaled gap but differ in limiting variance: the trivial family has `Var→0` for every observable while the companion is uniformly nontrivial.
   Exact Python checks extend these identities to `N=2..200`, verify the one-box trace bound `r_N^{10N}<1/8192` for `N≤100`, and certify `N=100` decimal brackets.
3. **Consumer constants and cut sets.** Exact rational proofs cover `D_*=2/137`, `C_*=1708/25`, `q_max=3416/3425`, `1−q_max=9/3425`, H2 `q_2=625/16`, `16/625<1/16`, factor `625/256`, `c=1/8192`, `2c>1/4097`, exact difference `1/16781312`, concrete class-extremum sums `3/16,5/256,9/4096`, and rational caps `A₂·7<δ_lo`, `A₃·10⁴<δ_lo`. The Boolean consumer formula
   `sufficient(e,h,d,a,sx,so) = (e∧sx∧so) ∨ (h∧d∧a∧sx∧so)`
   is verified symbolically: the six-leaf set suffices but is not minimal; the two minimal routes are `{E,SX,SO}` and `{H2,D44,AC,SX,SO}`; the five inclusion-minimal cuts are `{SX}`, `{SO}`, `{E,H2}`, `{E,D44}`, `{E,AC}`. Python exhausts all 64 subsets.

## 2. Verification and audit

- Lean toolchain: version 4.37.0-rc2, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`.
- Lean module: 156 theorems, direct compile exit 0 with no output, module compile exit 0.
- Axiom audit: 156 `#print axioms` lines; 27 theorems depend on no axioms, 129 only on `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`; banned-token scan reports zero `sorry`, `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`.
- Python exact certificate: 3,994 PASS / 0 FAIL, 12/12 corruption controls rejected, pure standard library, deterministic, no file reads or network. Exact rational `atanh` brackets verify `−log q_max ∈ (0.0026311,0.0026313)` and `a_* ∈ (9.0108,9.0109)`; the exact dyadic table verifies `δ_12<δ_11<1/8192<1/4097<δ_10<δ_9`.
- Reproducibility: deterministic generator produces the Lean module and axiom-audit list; build script runs checks, Lean compilation and axiom audit, banned-command scan, and SHA-256 hashing; final build log ends `RESULT=PASS`.

## 3. Scope wall and open inputs

The finite rational results above are not actual-Wilson theorems. For actual 4D SU(2) Wilson lattice gauge theory, the following remain **OPEN**: `(E-OS)_sub` (existence/tightness/OS regularity of the scaling-limit state), `(UG-W)_sub(c)` (uniform rescaled transfer gap along a scaling subsequence), `(NT-W)` (uniform positive local variance), the six-leaf consumer input set `{E/FVC/B_*, (H2)_diag, Def44 limit/nontriviality, AC regularity, Smith existence stack, Smith OS/Wightman extras}`, and every continuum reconstruction and mass-gap conclusion. The six-leaf set is complete and sufficient but not inclusion-minimal; closing either route's own leaf subset suffices for that route.

The formal core covers explicit finite `N` certificates with full kernel checking, while general all-`N` identities and infinite-dimensional spectral/min-max theorems are proved on paper and exact-checked by Python over finite ranges; they are not Lean-quantified. No model, finite-state, abstract or conditional result is promoted to an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
