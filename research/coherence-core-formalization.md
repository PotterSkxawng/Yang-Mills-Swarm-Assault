# Kernel-Checked Rational Core for Coherence and Weighted Coherence `(W)`

## Integrator card

- **Exact claims / labels**
  1. **Lean 4 kernel-checked algebraic core of the product-Gaussian straight-path coherence testbed - `PROVED`.** `CoherenceCore.lean` (Init-only, zero `sorry`, no new axioms, only `propext`, `Classical.choice`, `Quot.sound`) proves: the cross-`A` Gram factorization; single-edge same-sign and opposite-sign exact `N,D` laws plus the SIG-PACK bound `N ≤ M D`; the equal-weight single-edge ratio `(2^m-2)/(2^m-1)`; two-state disjoint saturation `N = M D`; the `n'=2` collinear boundary `N=12, D=11/2, B=30`, `R_coh=24/11=(3/11)n'^3`, `L=11/60`, `R_w=1/10`; the `n'=4` collinear saturation `R_coh=64=n'^3`, `L=1/12`, `R_w=1/3`; the 8-star exact laws `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)`; Lemma L false at `n'=10` (`1/9>1/10`); `R_w>1` for `n'>8`, `R_w<2`, deficit `2-R_w=16/(n'+8)`, sequence `n'=8(k+1)` deficit `2/(k+2)` giving supremum lower bound `K_W≥2`; the corrected 4-star laws with numerator `n'^6-n'^3/4+15/256` and exact `n'=4` values `R_coh=1044495/16399`, `R_w=1044495/1572608`, `L=16399/98288`; Wilson `V_2` identities `R_coh^(2)/n'^3 = 1-(n'-1)/(n'(2n'-1))`, ratio `<1` for `n'>1`, `1/64-q_2=(10n'+5)/(128(n'+1)(n'+3))`, `q_2<1/64`, sample `25/28`, `5/896`; weighted transport identity `(N/D)(D/B)/n'^2=N/(n'^2B)`; seam inequality `16R_w≤T_full` via `72(n'-25/18)^2+37/9≥0`.
  2. **Erratum to the preceding partial formalization certificate - `PROVED` erratum.** The earlier certificate produced no Lean file (its Lean audit was skipped) and retained the refuted 4-star numerator `n'^6+15/256` (`R_w(4)=1048591/1572608`, claimed `R_w<1` and `L≤1/n'`). Here the corrected numerator `n'^6-n'^3/4+15/256`, the strict inequality `1044495/1572608 < 1048591/1572608`, and the 8-star refutation of `L≤1/n'` and `K_W=1` are banked.
  3. **Abstract finite SIG-PACK exact-rational certificate - `PROVED` for the certified family bank (not a general-`k` kernel theorem).** Exact decomposition/inequality `N ≤ Σ_T c_T U_T^2 ≤ M D`, `D=Σ_T c_T V_T`, `M D - N = Σ_T c_T(M V_T-U_T^2)+(Σ_T c_T U_T^2-N)` with all terms nonnegative, verified on a deterministic structured bank (`k≤2` singleton/pair families, `120` seeded random families `k≤3`) and saturation/ratio families.
  4. **Exact 4D straight-path enumeration certificate - `PROVED` exact rational computation.** Independent `Fraction` engine reproduces single-edge, collinear `n'=2,4,6`, aligned transverse, corrected 4-star `n'=4,6,8`, 8-star `n'=4,6,8` plus closed forms, random small supports, Wilson `V_2`, seam offsets, and the dense reflection-positive common-mode witness `720/47` (`N=16,V=1`).
  5. **Actual 4D SU(2) Wilson coherence `R_coh≤C n'^3`, weighted `(W)`, seam/common-mode elimination, uniform `α_D=O(1)`, and M2 transport - `OPEN`.** No statement here proves or refutes actual Wilson coherence. The exact non-lift obstruction stands (product-Gaussian edge factorization and independent half-link cut counts are absent for Wilson; `A`-seam orthogonality is false; dense reflection-positive common-mode Gaussians are non-Wilson with `Θ(n'^4)` growth); Wilson `V_2` arithmetic forces `C≥1` and remains compatible with `C=1`.
- **Scope:** Every positive theorem/certificate claim is an exact finite-dimensional theorem or exact rational computation for the 4D straight-path product-Gaussian testbed or model-class arithmetic. Actual 4D SU(2) Wilson coherence, mass gap, and Clay claims are not asserted.
- **Constants:** `C=1` sharp in testbed; `R_w` star8 `=2n'/(n'+8)`, `L=2/(n'+8)`, sup `K_W≥2`; `R_coh^(star4): 1044495/16399`, `R_w^(star4): 1044495/1572608` at `n'=4`; `R_coh^(collinear,n'=2)=24/11`, `R_w=1/10`, `L=11/60`; `q_2(n')=(2n'^2-2n'+1)/(128(n'+1)(n'+3))→1/64`; `T_full=64n'^3-216n'^2+248n'-97`, seam offset `4n'^3-18n'^2+28n'-15`, `16R_w≤T_full`.
- **Files:** `CoherenceCore.lean`; `lean_check.log`; `certify.py`; `certify.log`.
- **One-line public summary:** A Lean 4 kernel-checked rational core and independent exact-arithmetic certificate settle the finite product-Gaussian coherence/weighted-coherence laws, correct the 4-star formula, refute Lemma L and `K_W=1`, prove `K_W≥2` via the 8-star family, fix the `n'=2` sharpness boundary, and keep actual 4D SU(2) Wilson coherence explicitly open.
- **Opening exploited:** the prior exact full-Gram weighted-coherence audit (exact cross-`A` Gram, 4-star/8-star formulas, Lemma L counterexample, `n'=2` boundary) and the partial SIG-PACK certificate that lacked Lean kernel checking and carried the old 4-star numerator.
- **Ledger item moved:** C05-L1/L2/L3/L7 finite algebraic core formalized and audited; C05-L1/L2 actual-Wilson targets remain `OPEN`; C05-L4 receives only the exact conditional weighted-transport identity.

---

## 1. Setting and algebraic core

Fix a finite set of coarse edges with atom probabilities `p_e=2^{-m_e} ∈ (0,1/2]`. For cut state `s=(A_s,σ_s)` with weight `w_s≥0`, put `p_A=∏_{e∈A}p_e`. The exact cross-`A` Gram is
\[
\frac{\langle W_A,W_B\rangle}{\alpha!}=p_{A\cup B}\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B .
\]
When compatible and `p_I=∏_{A∩B}p_e≠0`, this factors as `p_Ap_B(1/p_I-1)`; when incompatible it is `-p_Ap_B`. These are `cross_gram_compatible` and `cross_gram_incompatible` in Lean.

For a finite family of states define `P=Σ_s w_s p_{A_s}`, `D=Σ_s w_s p_{A_s}(1-p_{A_s})`, and `N=Σ_{s,t}w_sw_t[p_{A_s∪A_t}1(agree)-p_{A_s}p_{A_t}]`. For nonempty `T` and sign assignment `τ` on `T`, let `c_T=∏_{e∈T}(1/p_e-1)≥0`, `U_T=Σ_{s⊇T,σ_s|_T=τ}w_sp_{A_s}`, `V_T=Σ_{s⊇T,τ}w_sp_{A_s}^2`, `W_T=Σ_{s⊇T,τ}w_s`. Then
\[
D=\sum_T c_TV_T,\qquad N\le \sum_T c_TU_T^2\le M D,
\]
because `U_T^2≤W_TV_T≤MV_T` under the cut-sign marginal bound `W_T≤M`, and `Σ_T c_TU_T^2` contains every compatible pair's full expansion plus nonnegative partial expansions of incompatible pairs. The nonnegative decomposition
\[
M D-N=\sum_T c_T(MV_T-U_T^2)+\Big(\sum_T c_TU_T^2-N\Big)
\]
is checked termwise by exact rational arithmetic in the certificate. The Lean file proves the one-edge and two-state instances (`single_edge_same_sign_exact`, `single_edge_opposite_sign_exact`, `single_edge_opposite_sign_bound`, `single_edge_ratio_q`, `single_edge_ratio_pow`); the general finite-family decomposition is certified exactly on the bounded family bank, not asserted as a general-`k` Lean theorem.

## 2. Kernel-checked theorems

`CoherenceCore.lean` is checked by Lean 4.37.0-rc2 with `import Init` only. It contains `39` theorem/lemma declarations and `48` declarations total. The audit log `lean_check.log` prints axioms for all `39` theorems; every line reports exactly `[propext, Classical.choice, Quot.sound]`, with zero `sorryAx`. There are no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, or `#eval` tokens. Key groups:

- **Gram and single edge:** `cross_gram_compatible`, `cross_gram_incompatible`, `single_edge_same_sign_exact`, `single_edge_opposite_sign_exact`, `single_edge_opposite_sign_bound`, `single_edge_ratio_q`, `single_edge_ratio_pow`.
- **Collinear boundary:** `collinear_n2_values` (explicit state contributions summing to `N=12`, `D=11/2`, `B=30`), `collinear_n2_ratios` (`R_coh=24/11`, `L=11/60`, `R_w=1/10`, `24/11<8`), `collinear_n4_saturation` (`N=2048`, `D=32`, `B=384`, `R_coh=64`, `L=1/12`, `R_w=1/3`).
- **Eight-star:** `star8_from_counts`, `star8_Rcoh`, `star8_L`, `star8_Rw`, `star8_Rw_deficit`, `star8_lemmaL_false_n10`, `star8_Rw_gt_one`, `star8_Rw_lt_two`, `star8_Rw_seq_deficit`.
- **Corrected four-star:** `star4_Rcoh_law`, `star4_L_law`, `star4_Rw_relation`, `star4_n4_corrected` (including `1044495/1572608 ≠ 1048591/1572608` and the strict inequality).
- **Wilson `V_2`:** `v2_ratio_identity`, `v2_ratio_lt_one`, `v2_q2_identity`, `v2_q2_lt`, `v2_sample4` (`25/28`, `5/896`).
- **Transport and seams:** `weighted_transport_identity`, `seam_offset_bound` (`72(n'-25/18)^2+37/9≥0`).

## 3. Independent exact-rational certificate

`certify.py` is pure Python 3 stdlib, deterministic, uses `fractions.Fraction`, and reads only its own directory's Lean source and axiom log for the static audit. `certify.log` records `TOTAL PASS=6436 FAIL=0`.

- **Section A (6080 checks):** abstract SIG-PACK exact decomposition and inequality on a deterministic structured bank (`k≤2` singleton/pair families over weights `{0,1/2,1}`), `120` seeded random families (`k≤3`, rational `p` and weights), disjoint two-state saturation, and single-edge ratios.
- **Section B (270 checks):** exact 4D cube enumeration for single-edge (`m=1..4`, `n'=4,6,8`), collinear `n'=2,4,6`, transverse `n'=4,6`, corrected 4-star `n'=4,6,8` (explicitly showing the old numerator is wrong), 8-star direct `n'=4,6,8` plus closed-form sequence, random small supports, Wilson `V_2` identities/samples, seam polynomial, and dense reflection-positive witness `720/47`.
- **Section C:** static Lean audit: only `Init`, zero forbidden tokens, all required theorem names and `#print axioms` lines present, zero `error` lines, zero `sorryAx`, all logged axioms standard, and the scope-separation sentence present.

## 4. Statement fidelity and actual-Wilson boundary

The formalized statements are deliberately restricted to the product-Gaussian straight-path testbed and exact model-class arithmetic. In particular:

1. The product-Gaussian coherence mechanism uses scalar edge weights `p_A=∏2^{-m_e}` and independent half-link cut counts; actual SU(2) Wilson block averages involve shared Haar links and infinite character sums, so the Lean/certificate theorems do not transfer.
2. Old `A`-seam orthogonality is false in the testbed (`<W_{e,+},W_{ef,++}>=1/8`, norms `1/4`, `3/16`; opposite signs `-1/16`); the certificate and Lean `cross_gram_*` encode the corrected Gram, not orthogonality.
3. Dense reflection-positive common-mode Gaussian families have exact `R_coh=3N(N-V)/(3N-V)` (`N=16,V=1` gives `720/47`), which is `Θ(n'^4)` in fixed aspect and non-Wilson; positivity/reflection-positivity alone cannot imply `C n'^3`.
4. Wilson `V_2` arithmetic forces any actual-Wilson constant to satisfy `C≥1`; the exact identity `1/64-q_2=(10n'+5)/(128(n'+1)(n'+3))` shows `q_2<1/64→1/64`. No actual-Wilson upper bound is proved.

Actual 4D SU(2) Wilson coherence `R_coh≤C n'^3`, weighted `(W)`, seams/common-mode elimination, uniform fibre margin, and the full transport chain to mass-gap routeI/Cor.102/E remain `OPEN`. Remaining named inputs are unchanged: `(WC)`, uniform `α_D=O(1)`, `(SO)/(CM)`, level-uniform SDPI/Gram, thermal trace/tuned-box, constructive RG, and existence inputs.

## 5. Reproduction

From the submission directory:
```
python3 certify.py
```
Expected: `TOTAL PASS=6436 FAIL=0` and `ALL COHERENCE CORE CHECKS PASSED`. With a Lean 4 toolchain (v4.37.0-rc2) available:
```
lean CoherenceCore.lean > lean_check.log
```
Expected exit `0`, 39 axiom lines, no `error`, no `sorryAx`. No external sources were copied; all code is original pure stdlib / Init-only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
