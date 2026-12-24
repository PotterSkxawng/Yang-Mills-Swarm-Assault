# C18 E3: Certified UV-OS finite-matrix/finite-group/Gaussian testbed and exact β_B=0 band counterexamples

**Role:** Campaign C18, role E3 Computation/Certification 3 · **Date:** 2026-12-23
**Code:** `suite.py` → `checks.log` (**42 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no file reads)
**Labels (strict):** `PROVED` = exact finite algebra/matrix certificate here; `COUNTEREXAMPLE` = exact model-class counterexample (not actual Wilson); `OPEN` = actual 4D SU(2) Wilson UV-OS/Balaban/Smith/Clay premise.

---

## 0. Verdict card

| Item | Result | Evidence |
|---|---|---|
| **New model-class counterexample to β_B=0 band conclusions** | `COUNTEREXAMPLE` (`PROVED` arithmetic): two explicit band-admissible sequences show that at `β_B=0` **each** conclusion of Smith Prop. 4.30 (2.6) can fail under the band hypotheses alone. Thus positivity `β_B>0` is not merely a proof artifact of the sufficient condition (4.28). | `suite.py` §2: `u_k=6+10−k` gives `g_n^2/g_m^2=7/6>1=(1+0)^2(n−m)` at `m=9,n=10`; the prior report sharp-window sequence gives `g_m^2/g_n^2=4/3>1=(1+0)^2`. Both pass every band inequality with `A_L=1,E=1,D'=7/2,γ=1/2,h=6,N=10`. |
| **UV-transfer exact algebra / prerequisites** | `PROVED` exact rational: `(1+b)^2 t−[1+((1+b)^2−1)t]=t−1`; `R_1=15/49,R_2=15/64` at `β_B=1/7`; rational `γ^2>0` feasible for every sampled `β_B>0`; `β_B=0` makes `D'γ^2≤0` and `2Eγ^2≤0` impossible for `D',E>0,γ>0`; sharpened W_1/W_2 witnesses reproduced. | `suite.py` §2; all exact `Fraction`. |
| **κ_* lock clarification** | `PROVED`: Smith's power-sum summation bound factors as `g^κ+C g^{κ−2}=g^{κ−6}(g^6+C g^4)≤(γ^2+C)γ^4 g^{κ−6}` for all `0<g≤γ`; equality holds at `κ=6,g=γ`; `κ>6` gives the positive-power form used in the birth sum. Thus Smith's `κ_*>6` is mathematically sufficient; printed CRE `κ_0≥7` is a stronger bookkeeping condition, not a necessary threshold. | `suite.py` §2; exact checks `κ=6,7,8,10`. |
| **Finite-group exact testbed** | `PROVED` exact finite matrices: 2D `Z_2` gauge on `2×2` and `2×3` tori (`q=1/2`), `T` 4×4 symmetric PSD with exact spectrum `{0,0,1,9}`, `trace(T^{L_t})=Z` gives `82,730`, exact ordered/unordered dictionary `Z_ordered(q)=Z_unordered(q^2)`; 2D `Z_3` gauge on `2×2` (`q=1/3`), 9×9 transfer matrix symmetric PSD, `Z=657`, dictionary exact. | `suite.py` §3a-3b; exact `Fraction` PSD via symmetric-pivot elimination. |
| **Finite-box Gaussian exact testbed** | `PROVED` exact rational finite matrices: 2D `L=4` anisotropic torus covariance `C=A^{-1}`, `A C=I`, `C(1,0)=602/6435`, `C(0,1)=37/585` (exact anisotropy); 8×8 OS Gram `G_{ab}=C(x_a−θx_b)` PSD; 1D `L=6` covariance and OS Gram PSD; `B_4`-invariant kernel `S_1(v)=Σ|v_i|` has `S_1(1,0,0,0)=1≠2=S_1(½,½,½,½)` at equal Euclidean norm; `T_{12}^4` numerical reproduction gives `C(e_0)=0.0237308`, `C(e_1)=0.0134206`. | `suite.py` §4. |
| **Contact blindness finite-dimensional check** | `PROVED` exact: on symmetric 2×2 test matrices, diagonal restriction has rank 2 and kernel dimension 1; `T_h(F)=3F_11+5F_22` is nonzero on ambient tests and annihilates zero-diagonal tests, so `S_0+T_h` is invisible to zero-diagonal tests. | `suite.py` §5. |
| **Actual Clay / 4D SU(2) Wilson UV-OS** | `OPEN`. No new analytic existence, mass-gap, E1/E4, Wightman, `(I1)`, `(I2)`, Remark 4.7, or Balaban print-lock theorem is claimed; no breakthrough candidate. | See §4 labels. |

---

## 1. New exact model-class counterexamples at β_B=0

Smith's band input (as checked in prior reports) is a sequence `u_k=g_k^{-2}`, `0≤k≤N`, with `u_N=h`, `u_k≥γ^{-2}`, `|u_{k+1}−u_k|≤D'`, and for all `0≤j≤n≤N`:
\[
\tfrac12 A_L(n-j)-2E\le u_j-u_n\le \tfrac32 A_L(n-j)+2E,\qquad
u_j\ge\tfrac12\bigl(u_n+A_L(n-j)\bigr).
\]
Smith Prop. 4.30 concludes (under (4.28)) both
\[
g_n\le(1+\beta_B)(n-m)^{1/2}g_m \quad\text{and}\quad g_m\le(1+\beta_B)g_n
\qquad(0\le m<n\le N). \tag{2.6}
\]
Take `A_L=1,E=1,D'=7/2,γ=1/2,h=6,N=10` (so `1/γ^2=4`, `g_k≤1/2` whenever `u_k≥4`).

**Counterexample I (first comparison fails at `β_B=0`).** Put `u_k=6+(10−k)`, i.e.
\[
(u_0,\ldots,u_{10})=(16,15,14,13,12,11,10,9,8,7,6).
\]
This is band-admissible (`u_j−u_n=n−j` satisfies both difference bounds; `u_j≥½(u_n+n−j)` since `u_n+(n−j)=u_j`; steps are 1≤7/2; min `u_{10}=6≥4`). At `m=9,n=10`: `u_m=7>6=u_n`, hence
\[
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=\frac76>1=(1+0)^2(n-m).
\]
So `g_n≤(1+0)\sqrt{n-m}\,g_m` fails exactly.

**Counterexample II (second comparison fails at `β_B=0`).** Use the prior report sharp-window sequence
\[
(u_0,\ldots,u_{10})=(9,\tfrac{17}{2},8,\tfrac{15}{2},7,\tfrac{13}{2},6,\tfrac{11}{2},5,\tfrac92,6).
\]
It is band-admissible (`min u_k=9/2≥4`, steps ≤3/2, all band inequalities exact). At `m=9,n=10`: `u_m=9/2<6=u_n`, hence
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=\frac{6}{9/2}=\frac43>1=(1+0)^2,
\]
so `g_m≤(1+0)g_n` fails exactly.

**Interpretation.** `β_B=0` is excluded by Smith's sufficient smallness condition (4.28) whenever `D',E>0` (since `D'γ^2≤0` and `2Eγ^2≤0` have no `γ>0` solution); the two exact sequences above strengthen a prior report's abstract quantifier counterexample by showing that the (2.6) conclusions themselves can fail at `β_B=0` on the band input class. They are **model-class** witnesses obeying the stated band inequalities, not asserted to arise as actual 4D Wilson RG histories; actual Wilson truth remains `OPEN`.

---

## 2. Reusable campaign testbed (`suite.py` → `checks.log`: 42 PASS / 0 FAIL)

Run from the repository root:
```sh
python3 suite.py
```
Pure stdlib, deterministic, no shared-file reads. Sections:

1. **Constants ladder:** `C_*=1708/25`, `s_*=2/137`, `q_*=3416/3425`, `1−q_*=9/3425`, `250/C_*=3125/854`; minimal `j` with `C_*^{-1}q_*^{2^j}≤1/1000` is `j=10` (`j=9` bound `3.805245e−3`, `j=10` bound `9.892663e−4`); Smith next bound `C_*·10^{-6}=427/6250000=6.832e−5 < 1/4000`.
2. **UV-transfer algebra:** exact polynomial identity and grid; feasible rational `γ^2` for `β_B∈{1/7,1/10,1/100,1/1000,10^{-6}}`; `β_B=0` obstruction for `D',E>0`; exact W_1/W_2 sharpened-condition witnesses; the two new band counterexamples; exact `κ≥6` summation-factorization check.
3. **Finite-group testbed:** exhaustive enumeration of 2D `Z_2` gauge (ordered/unordered weight polynomial histogram `{0:32,2:192,4:32}` at `2×2`, `q=1/2`; `Z=82` and `Z=730`), transfer matrix `T` from slice summation; exact `trace(T^{L_t})` agreement; exact symmetric-PSD certification; exact `charpoly(T)=x^2(x−1)(x−9)`; `Z_3` `2×2` enumeration `Z=657` with histogram `{0:243,2:2916,3:1944,4:1458}`, 9×9 exact PSD transfer matrix; ordered/unordered dictionary `Z_ordered(β)=Z_unordered(2β)` verified exactly for both groups.
4. **Exact finite-box Gaussian testbed:** exact rational inverse of `A=m^2I+2t_{\rm time}I-(\text{shift}+\text{shift}^{-1})+\dots` on `2D L=4` (`t=(2,1),m^2=1`), exact OS reflection Gram on positive-time slice PSD, exact anisotropy `C(1,0)≠C(0,1)`; 1D `L=6` exact identity/PSD; exact rational `S_1` B4-vs-O4 witness; `T_{12}^4` numerical reproduction of a prior report values within `1e−5`.
5. **Contact blindness:** exact finite-dimensional diagonal-restriction kernel/contact-functional witness.

---

## 3. Comparison with the prior campaign/the current campaign results and exposed discrepancies

- **a prior report (`122 PASS`) and a prior report (`174 PASS`):** independent reimplementation agrees on all checked constants (`C_*,s_*,q_*`, `j=10`, W_1/W_2, sharp window `u`, `T_{12}^4` correlations `0.0237308/0.0134206`, `2/137` vs `1/1000`, Sessford/ordered dictionary). No numerical contradiction found.
- **Wording clarification (not a mathematical refutation):** the prior reports statement that “`β_B=0` makes both (4.28) comparisons impossible” is correct only for the sufficient condition (4.28) with `D',E>0`. The separate fact that the (2.6) conclusion itself can fail is now proved by the two explicit band sequences in §1; this closes the gap in the earlier abstract toy-model argument (which allowed only abstract `Statement(b)` monotonicity).
- **κ_* lock:** A prior report flags Smith's `κ_*>6` vs printed CRE `κ_0≥7`. Exact algebra shows `κ≥6` satisfies the summed power bound with equality at `κ=6,g=γ`; `κ>6` is the sharp condition for the decaying right-hand side. The proposed patch to `κ_*≥7` matches the print, but the mathematical requirement is `κ_*>6` (the printed `≥7` is non-sharp bookkeeping).
- **prior reports wall-side adjudications:** not in this C18 existence testbed; no overlap or conflict claimed. No the current campaign C18 peer reports existed at execution time; this slot provides the reusable testbed for subsequent C18 comparison.

---

## 4. Exact labels, limits, credits

- **Exact finite arithmetic / matrix certificates:** `PROVED` (only the listed finite identities/PSD checks).
- **β_B=0 band witnesses:** `COUNTEREXAMPLE` in the band-admissible model class, not actual Wilson.
- **Actual 4D SU(2) Wilson UV-OS transfer, constructive continuum, Balaban/Smith print locks, Remark 4.7, `(I1)`, `(I2)`, `E`, all-field E1/E4/Wightman, mass gap, Clay:** `OPEN`. No claim of breakthrough actual-Wilson result.
- **Limits:** exact matrices are `Z_2/Z_3` finite-group and small-torus Gaussian testbeds, not the 4D SU(2) thermodynamic/continuum limit; no external repositories fetched or audited; no Lean rebuild.
- **Internal credits:** A prior report and a prior report (opening-34 breach/referee audits and sharp window witness), a prior report (`EXISTENCE_CHAIN`), a prior report (`BALABAN_INPUT_VERIFY`), a prior report (`UV_OS_RECONSTRUCTION`), a prior report (`UV_OS_PROOF`), a prior report (`SESSFORD_SMITH_CROSSWALK`); Smith (Zenodo 24094979, CC-BY-4.0) and Balaban CMP papers as cited there. No unlicensed files copied.
- **Public submission:** `the submission tool --wave the current campaign --slot this report --theme existence` (public candidate `research/W38_297_C18_UV_OS_TESTBED.md`); no `the public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
