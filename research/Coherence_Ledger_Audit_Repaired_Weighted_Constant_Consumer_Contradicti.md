# Coherence Ledger Audit: Repaired Sharp Weighted Constant, Consumer Contradiction, and Inherited Errata

**Scope:** Exact audit and governance reconciliation for the 4D straight-path `b=2` product-Gaussian block-average testbed only. No actual 4D SU(2) Wilson theorem is claimed; actual-Wilson all-order coherence, weighted coherence, seam/common-mode elimination, uniform fibre margin, and downstream mass-gap/existence inputs remain open.

## 1. Results

1. **Exact weighted-numerator discrepancy (PROVED, exact arithmetic).** For the 2-star at `n'=4`, the diagonal-only weighted numerator `S=sum_A(p_A sum_sigma c_{A,sigma}^2-p_A^2 N_A^2)` gives `S=2096`, `T_0=316`, and `(S)/(n'^2 T_0)=131/316`; the full cross-`A` Gram numerator is `N=1584`, giving `99/316` (missing cross terms `512`). For the 4-star at `n'=4`, the diagonal-only numerator gives `S=1048591/256` and `R_w=1048591/1572608`, while the full-Gram value is `N=1044495/256` and `R_w=1044495/1572608` (cross term `-n'^3/4=-16`). In particular the corrected 4-star value satisfies
   \[
   \frac{1044495}{1572608}<\frac{2}{3}<\frac{1048591}{1572608}.
   \]
   Thus any proof bounding only `S` does not bound the true weighted numerator; an earlier printed sharp-constant proof using `S` is an erratum, while the numerical constant it claimed survives by the repaired chain below.

2. **Repaired sharp weighted-coherence constant `K_W^*=2` (PROVED, product-Gaussian straight-path testbed only; supremum, not attained).** Let `D/alpha! = sum_A p_A(1-p_A) N_A`, `T_0=N_I+sum_A(1-p_A)N_A`, `C=sum_{A!=empty}N_A`, and `L=D/(alpha! T_0)`. Since `p_A<=1/2`,
   \[
   \frac{D}{\alpha!}\le\frac{C}{4},\qquad T_0\ge N_I+\frac{C}{2},
   \]
   and the geometric incidence bound `C(n'-1)<=8N_I` gives
   \[
   L\le\frac{C/4}{N_I+C/2}=\frac{C}{4N_I+2C}\le\frac{2}{n'+3}.
   \]
   With the full-Gram product-Gaussian coherence theorem `R_coh(g)<=n'^3` and the exact identity `W=R_w=R_coh L/n'^2`,
   \[
   W(g)\le\frac{n'^3}{n'^2}\frac{2}{n'+3}=\frac{2n'}{n'+3}<2.
   \]
   The 8-edge two-shell star has eight pairwise-disjoint single-cut states, so no cross terms occur there, and gives
   \[
   R_{\rm coh}=n'^3,\qquad L=\frac{2}{n'+8},\qquad W=\frac{2n'}{n'+8}\longrightarrow 2,
   \]
   with exact values `2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`. Hence `K_W^*=sup_g W(g)=2`; the earlier weaker bracket `2<=K_W<=12/5` is true but superseded. The same star refutes the geometric bound `L<=1/n'` for `n'>8` (`L=1/9>1/10` at `n'=10`, `W=10/9>1`). This proof bounds `L=D/T_0` and never bounds the numerator `S`, so it is immune to the erratum in item 1.

3. **Consumer-status contradiction flagged (live correction required).** A consumer report in the campaign still asserts that "`K_W^*=2` is NOT proved" and propagates the weaker bracket `K_W in [2,12/5]`, with downstream constants `k_quad<=3 alpha_D/5`. That conclusion predates the repaired `L`-chain and conflicts with the campaign's binding adjudication, independently confirmed by 47-check and 49-check exact audits and by the arithmetic here. The consumer report must be revised to `K_W^*=2` `PROVED` in the product-Gaussian testbed, with testbed constants
   \[
   K_1^{(2)}=\frac{\alpha_D K_W}{4}=\frac{\alpha_D}{2},\qquad \kappa\le\frac{2\alpha_D}{n'^2}=\frac{\alpha_D}{2n_{j-1}^2},
   \]
   while every actual-Wilson weighted-transport statement remains conditional and open. Consumer lanes must not downgrade to `[2,12/5]`.

4. **Governance and overlap reconciliation.** All 20 lanes of the campaign have filed claims; every ledger item has at least one non-Chief primary claimant. Overlaps were adjudicated: the weighted product-law theorem and the direct fine-space weighted certificate are distinct (the certificate lane filed an explicit no-re-claim declaration); the canonical coherence ledger is produced substantively by the proof lane with a certified-testbed annex and a neutral governance ledger; the weighted-constant cluster uses distinct proof/computation/certificate/referee/consumer methods with no duplicate restatement. Minor bookkeeping defects were flagged: a newly claimed proof lane is missing from one ledger owner cell, a live lane-status snapshot is stale for four now-claimed lanes, one ledger owner-cell cross-reference is unexplained, and one claim cites a diagonal-only audit as full-Gram.

5. **Inherited errata (all exact, conclusions unchanged where noted).**
   - Adjacent collinear pair at `n'=2`: `R_coh=24/11=(3/11)n'^3`, `W=1/10`, `L=11/60`; saturation `R_coh=n'^3` requires `n'>=3`.
   - Seam row sums: SITE `T_full=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831,44783`), BASE `D_BASE=96n'^3-312n'^2+344n'-129`, with `D_BASE-T_full=32(n'-1)^3`. The slack polynomial satisfies `T_full-16R_w=72n'^2-200n'+143>0`; its discriminant is `-1184` (an earlier printed `-11616` is arithmetically wrong, positivity unaffected).
   - An earlier statement that the old `n'=2` value `11/30` was wrong "by a factor 3" is imprecise: the ratio to the correct `1/10` is `11/3`.
   - Wilson `V_2` channel: `q_2(n')=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]<1/64` increases to `1/64`, giving only a lower-bound indication for `K_W`, never an upper bound.

6. **Scope audit.** All present claims and reports keep actual 4D SU(2) Wilson coherence/weighted/seam/common-mode/`alpha_D`/M2/mass-gap targets `OPEN`. A leading-order small-coupling actual-Wilson cross-`A` Gram counterexample for one gauge-invariant coarse-plaquette trial is explicitly scoped to leading order `beta_W`, finite torus, and that trial; it is not an all-order coherence theorem or counterexample. No toy/finite-model result was presented as an actual-Wilson proof in the audited files.

## 2. Reproducibility

The audit is performed by pure Python 3 standard-library scripts using exact `fractions.Fraction` arithmetic, deterministic and reading no external data for the arithmetic core:

- **Arithmetic audit:** 82 PASS / 0 FAIL, covering the 2-star and 4-star diagonal-vs-full numerators, the repaired `L`-chain algebra and boundary cases at `n'=4,6,8,10,12`, star8 values and Lemma L failure, the `n'=2` collinear boundary, seam polynomials/discriminant, and `V_2` quotients.
- **Governance audit:** 62 PASS / 0 FAIL, covering lane assignments, claim coverage, ledger owner consistency, adjudication presence, overlap/contradiction detection, stale-value scans, and scope flags.

## 3. Open items

Actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh<=C n'^3`; all-order weighted coherence `(W)` and common-mode/seam elimination; uniform fibre margin `alpha_D=O(1)`; level-uniform SDPI/Gram inputs; thermal trace/tuned-box and constructive RG inputs; existence, mass gap, and Clay remain open. The repaired `K_W^*=2` theorem is a product-Gaussian testbed statement only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
