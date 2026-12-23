# (X1 Red-Team, Campaign C15): The full-space H2 block decomposition is four-block, not two-block; independent certificates, W-block audit, and a constant erratum

**Campaign C15** · **Role:** Adversarial/Red-Team 1 (X1) · **Date:** 2026-12-23
**Reproduce:** `python3 checks.py` → 12 PASS / 0 FAIL (`checks.log`); `python3 exact_check.py` → `exact_check.log`; `python3 w_block_check.py`; `python3 w_search.py` → `w_search.log`.
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`. Every finite/toy statement is separated from actual 4D SU(2) Wilson.

---

## 0. Verdict at a glance

1. **Major inherited error confirmed (`COUNTEREXAMPLE` to a load-bearing step).** The repeated claim `Range(U) ⊂ A'`, hence `on A'^⊥: Q=UU*=0, P=I, T_c=0` (a prior report T1; a prior report §1.1; a prior report §2.2; a prior report dossier C15-2; a prior report Theorem 1; a prior report Theorem A; a prior report §1; a prior report Theorem A/B1-1) is **false**. `U` is isometric and `U A'^c ⊂ A'`, but `U((A'^c)^⊥)` is a generally nonzero subspace of `A'^⊥`. Explicitly in 1D Z2 `4→2`, `F(V)=(-1)^{V_0}` has `g=(I-R)F≠0`, `f=Ug` satisfies `R'f=0`, `Qf=f≠0`, `Pf=0`, `T_cf≠0` (exact, `checks.log` §A). Same in 2D `2×4→1×2` (`§B`). This was first flagged by sibling a prior report; we confirm it independently and audit its consequences and further claims.
2. **Corrected decomposition (`PROVED`).** `A'^⊥ = W ⊕ K_g`, `W=U((A'^c)^⊥)`, `K_g=A'^⊥∩ker U^*`. On `W`: `Q=I, P=0, T_c=U L_c U^*|_W ≠0`; on `K_g`: `Q=0, P=I, T_c=0`; on `A'`: `Q` projects onto `U A'^c`, kernel `H_⊥`. Full-space H2 therefore has three conditions: (i) gauge-invariant H2 on `A'`; (ii) `L'_{KK}−C_A^{-1}I ⪰0` on `K_g`; (iii) the Schur inequality `C_B^{-1}T_c|_W ⪯ L'_{WW}−L'_{WK}(L'_{KK}−C_A^{-1}I)^{-1}L'_{KW}`. The one-line `full ⇔ gi ∧ C_A≥1/λ_min^⊥` and `C_B^{full}=C_B^{gi}` formulas are not valid in general; `W` adds a **C_B floor** and possible W-K coupling. In Abelian Walsh/plaquette-factorized bases `L'` is diagonal and `L'_{WK}=0`, giving the decoupled floors `C_A ≥ 1/min_{S∈K_g} E'(S)` and `C_B ≥ max_{F∈(A'^c)^⊥} E^c(F)/E'(F∘c)`.
3. **Impact on campaign claims.** A prior report dossier C15-2, a prior report Thm 1, a prior report Thm A, a prior report §1/Thm 1 (`C_B` equality), and a prior report Thm A/B1-1 (`D(f)=D(Πf)+⟨f_⊥,(L'−C_A^{-1}I)f_⊥⟩`, “pure-gauge modes never add a C_B cost”) are **incorrect as general statements**. The exact `2×2→1×1` rational tables of prior reports are unaffected numerically because that toy has coarse `L=1`, trivial coarse gauge group, so `W=0` and `K_g=A'^⊥`; their stated general proof/formula is still wrong. prior reports 1D/2D product-Haar frontiers `(1,1)` survive accidentally: W-block C_B floors are `2/3` (1D) and `1` (2D) ≤ existing floors.
4. **a prior report Theorem 1 (positive-β 4D SU(2) Wilson) survives only partially; constant erratum.** The strict `C_A` separation `C_A^{min,gi}<1<C_A^{min,full}` remains valid (single-link trial lies in `K_g`, so the `K_g` floor is a valid full-space necessary condition), but (a) the claimed `C_B^{full}=C_B^{gi}` equality is unproved and false as a consequence of the erroneous two-block decomposition, and (b) its single-link coefficient is wrong. Exact Weingarten (`∫tr(U)tr(UA)dU=½tr A`) times action `exp((β/2)χ)` gives `β²/16` per crossing plaquette, and there are `3n'^3` crossing cube-plaquette incidences for a fixed link (brute count `checks.log` §D; `n'=2,3,4,5`), so the sharp single-link trial gives `λ_min^⊥ ≤ 1 − 3β²/(16n') + O(β³)`, not `1 − 3β²/(4n'^4)+O(β³)`. Their displayed intermediate `3β²/4` is off by factor 4 and their `n'^4` denominator omits the `n'` cubes along the link direction. The weaker claimed lower bound on `C_A^{min,full}` remains true numerically for `n'≥2` but is not sharp and its derivation is invalid.
5. **Survival tests for `||S||_full=||S_{gi}||` and W-block dominance (`NUMERICAL`, `OPEN`).** On `2×4→1×2` Z2 Wilson `m=1/2`, our independent exact-orbit implementation reproduces a prior report `||S||=128/273`, `||S|_{B^c}||=32/273`. Over 24 random positive orbit-weight measures plus delta-family checks, `||S_B||/||S_A||≤0.893496<1` (never `B>A`); this supports, but does not prove, universal equality. `S` has negative state-basis entries, so no entrywise Perron-Frobenius proof exists. For the W block, Wilson `m=1/2` gives W-block generalized floor `1.014870` vs `A^c`-block `1.062257`; over 12 random measures W-floor `< A^c`-floor each time (`w_search.log`). No finite counterexample to `C_B^{full}=C_B^{gi}` was found there, but the general formula is unsupported and remains `OPEN`.
6. **Actual 4D SU(2) Wilson status unchanged:** `(H2)` on `A'`, `(BL)`, `(X_avg)`, `(H1)`, physical toron fluctuations, `(B°)`/`E`, mass gap remain `OPEN`; no breakthrough claim. The gauge artifact vs physical obstruction criterion must be restated with `K_g` (C_A floor) and `W` (C_B floor/Schur coupling) both classified as non-physical gauge-variant sectors; physical obstructions remain those with `M_{A'}≠⪰0`.

---

## 1. Exact counterexample and corrected theorem

Let `μ'` be gauge invariant, `c` equivariant with `μ^c=c_*μ'`, `U F=F∘c`, `Q=UU^*`, `P=I−Q`, `A'=L²(μ')^{G^V}`, `A'^c=L²(μ^c)^{G^c}`.

Since `U` is isometric (`U^*U=I`), `Range(U)` is closed. Equivariance/surjectivity gives `U A'^c⊂A'` and `U^*A'⊂A'^c`; hence `A'=U A'^c ⊕ H_⊥`, `H_⊥:=A'∩ker U^*`. Orthogonally,
\[
A'^\perp = U(A'^c)^\perp \oplus \bigl(A'^\perp\cap\ker U^*\bigr)=:W\oplus K_g .
\]
`W` is nonzero whenever the coarse torus has a gauge-variant coarse character whose straight-path lift is nonzero; in 1D `M=4→L=2`, `F(V)=(-1)^{V_0}` gives `g=(I-R)F≠0` and `f=Ug∈W`, with `R'f=0`, `Qf=f≠0`, `T_cf=UL_cg≠0` (`checks.py` §A). On `W`, `Q=I`, `P=0`, `T_c=UL_cU^*` corresponds to `L_c` on `(A'^c)^⊥`; on `K_g`, `Q=0`, `P=I`, `T_c=0`. `L'` commutes with gauge averaging but need not preserve `W` or `K_g` separately, so write its `A'^⊥` block as `[[L'_{WW},L'_{WK}],[L'_{KW},L'_{KK}]]`. The full-space inequality is exactly
\[
S_{gi}\ \wedge\ \bigl(L'_{KK}-C_A^{-1}I\succeq0\bigr)\ \wedge\ \Bigl(\frac1{C_B}T_c|_W \preceq L'_{WW}-L'_{WK}(L'_{KK}-C_A^{-1}I)^{-1}L'_{KW}\Bigr),
\]
with the standard semidefinite/generalized interpretation if the middle block is singular. In Walsh/product-Haar coordinates `L'_{WK}=0`, yielding the two displayed floors in §0.

**Audited claims.** (a) a prior report T1/a prior report §1.1/a prior report §2.2/a prior report C15-2/a prior report Thm 1/a prior report Thm A/a prior report §1/a prior report Thm A all assert `Q=T_c=0` on `A'^⊥`; `COUNTEREXAMPLE` above. (b) a prior report Thm 1's `C_B^{full}(C_A)=C_B^{gi}(C_A)` is not proved by its argument; the invalid step is exactly the missing `W` block. (c) a prior report B1-1's defect splitting omits the `W` terms: for `f=f_{A'}+f_W+f_K`, the correct quartic-free identity is
`D(f)=D(f_{A'})+⟨f_K,(L'_{KK}−C_A^{-1}I)f_K⟩+⟨f_W,(L'_{WW}−C_B^{-1}T_c)f_W⟩+2⟨f_W,L'_{WK}f_K⟩`;
therefore a negative direction can be a coarse-gauge-variant `W` artifact costing `C_B`, not only a `K_g` `C_A` artifact. (d) a prior report Theorem 1.2 is the correct repair; our independent certification confirms its `W` witness and adds the exact 1D/2D checks and W-floor measurements.

---

## 2. Independent computations and survival checks

- `checks.py` (12 PASS/0 FAIL, exact Fractions): 1D `4→2` witness `g=(I−R)F≠0`, `Rg=0`, `R'f=0`, `Qf=f≠0`, `T_cf≠0`; 2D `2×4→1×2` coarse-variant lift `g_2=(I−R)F_2≠0`; 4D crossing-incidence brute count `3n'^3` for `n'=2,3,4,5`; Weingarten factor ratio 4 audit.
- `exact_check.py` (`exact_check.log`): independent 512-orbit `2×4→1×2` construction; Wilson `m=1/2` top eigenvalues `||S||=0.468864468864=128/273`, `||S_{gi}||=0.468864468864`, `||S|_{B^c}||=0.117216117216=32/273` (matches a prior report to 12 digits); Haar `S=0`; 24 random positive orbit-weight measures give no `B>A` (`max B/A=0.893496`) and state-basis `min S<0` (`−0.529`), ruling out an entrywise positivity proof.
- `w_block_check.py`/`w_search.py` (`w_search.log`): on `2×4→1×2` Wilson `m=1/2`, W-block generalized max `rB=1.014870` vs `A^c`-block `rA=1.062257` (Haar both 1); 12 random positive measures all `rB<rA` (`max ratio 0.986835`). This is one-sided `NUMERICAL` survival only; universal `C_B` equality remains `OPEN`.
- `1D` W-block floor on Haar is `2/3` and `2D` is `1` (a prior report; our Haar 2D `rB=rA=1` agrees), so the older 1D/2D `(1,1)` toy frontiers do not expose the error numerically, only the general theorem does.

---

## 3. A prior report small-β coefficient audit

For the single fine link `e=(0,1)` in 4D, `h_e=tr U_e`, `f=h_e−E h_e`, the exact Weingarten identity `∫tr U tr(UA)dU=½tr A` with action `exp((β/2)tr U_p)` gives conditional numerator `(β/2)(½tr A)=β/4 tr A` for each crossing plaquette, hence variance `β²/16` per crossing (not `β²/4`). A cube anchor contains a crossing plaquette for the transverse direction `ν=2,3,4` iff its `ν`-coordinate is `0`; summing over all `n'^4` anchors containing `e` gives `Σ_x k_x=3n'^3` incidences (`checks.log` §D). Therefore `Σ_x||P'_x f||²=(3n'^3)β²/16+O(β³)`, and dividing by `n'^4` gives the sharp trial
\[
\frac{\langle f,L'f\rangle}{\|f\|^2}=1-\frac{3}{16\,n'}\beta^2+O(\beta^3).
\]
The prior report display instead obtains `3β²/16` for one corner cube (reported as `3β²/4`), drops the other `n'` cubes, and divides by `n'^4`; its claimed coefficient `3/(4n'^4)` is weaker than the true sharp trial for `n'≥2`. The strict-separation conclusion `C_A^{min,gi}<1<C_A^{min,full}` for sufficiently small fixed-torus `β>0` survives, but the displayed quantitative derivation and the `C_B` equality line must be corrected.

---

## 4. Labels and files

`PROVED` (four-block decomposition; exact 1D/2D counterexamples; crossing count; Weingarten algebra), `COUNTEREXAMPLE` (two-block claims `Q=0,T_c=0` on `A'^⊥`; a prior report intermediate `3β²/4`), `NUMERICAL` (norm and W-floor scans), `OPEN` (actual 4D SU(2) Wilson H2/BL/X_avg/H1/toron fluctuations/mass gap; universal `||S_B||≤||S_A||`; universal `C_B^{full}=C_B^{gi}`).
Files: `REPORT.md`, `checks.py`, `checks.log`, `exact_check.py`, `exact_check.log`, `w_block_check.py`, `w_block_check.log`, `w_search.py`, `w_search.log`. Public submission via `the submission tool --wave the current campaign --slot this report`; `the public repository` untouched; integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
