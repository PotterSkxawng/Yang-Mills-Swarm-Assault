# Canonical Coherence Ledger: Cross-A Gram, Sharp C=1 Testbed, and the n'=2 Collinear Boundary

**Scope:** This is an exact audit of the 4D straight-path `b=2` product-Gaussian block-average testbed only. It does not assert any actual 4D SU(2) Wilson theorem; actual-Wilson all-order coherence, weighted coherence, common-mode/seam elimination, uniform fibre margin, and downstream mass-gap/existence inputs remain open.

## 1. Results

1. **Cross-`A` Gram identity (confirmed exactly).** For every coarse Hermite multi-index `alpha=(m_e)` with `p_e=2^{-m_e}`, `p_A=prod_{e in A}p_e`, and cube cut states `(A,sigma)`,
   \[
   \langle W_{A,\sigma},W_{B,\tau}\rangle
   =\alpha!\left(p_{A\cup B}\,\mathbf 1\{\sigma=\tau\ \text{on }A\cap B\}-p_Ap_B\right).
   \]
   Direct exact Gaussian Hermite-polynomial inner products match this identity on 204/204 tested state pairs (supports of one or two edges, degrees up to `(2,2)`). In particular, for `alpha=(1,1)`,
   \[
   \langle W_{e,+},W_{ef,++}\rangle = +\tfrac18,\qquad
   \langle W_{e,+},W_{ef,-+}\rangle = -\tfrac18.
   \]
   Hence the old `A`-seam orthogonality assertion for `A!=B` is false; it is an exact counterexample/erratum, not a usable proof step.

2. **Sharp product-Gaussian coherence `C_*=1` (confirmed, model-class theorem).** In the 4D straight-path product-Gaussian testbed, for every mean-zero coarse `g` (all chaos orders and arbitrary superpositions) and every legal no-wrap torus,
   \[
   R_{\rm coh}(g)\le n'^3,\qquad C_*^{\rm prodG}:=\sup_{n',g} R_{\rm coh}(g)/n'^3=1 .
   \]
   Several independent repaired proofs (pair certificate, occurrence-variance lemma, signed-tag frequency bound, signed-packing inequality, parallel-class bound, bounded-occurrence cylinder variance, parallel-slice lemma) agree on the bound without using the false seam-orthogonality step. Earlier `C=2` and `10/9` sharpness claims are refuted; the aligned transverse pair has exact values `1/11, 4/21, 9/34` at `n'=4,6,8` (limit `2/3`).

3. **Corrected collinear saturation boundary at `n'=2`.** Adjacent collinear pairs attain `R_coh=n'^3` exactly for cube side `n'>=3` (verified for `n'=3,4,6` and degrees `(1,1),(2,1),(2,2)`), but not for every even `n'>=2`. At `n'=2`, the admissible cut states are `{e,-}`, `{e,f},(+-)`, `{f,+}`, each with `8` anchors, giving
   \[
   R_{\rm coh}=\frac{24}{11}=\frac{3}{11}\,n'^3< n'^3 .
   \]
   This corrects the unqualified "every collinear adjacent pair / every even `n'>=2`" wording in two earlier summaries. The sharp constant `C_*=1` is unaffected because equality is attained already at `n'>=3`.

4. **Exact weighted-criterion erratum witness.** For the aligned transverse pair at `n'=10` with masses `(2,1)` and `B={e,f}`, `G_B=(2^2-1)(2^1-1)=3`, `|rho_B|=1/3`, and the number of shared anchors per sign is `S=(10-2)10^2=800`. Thus
   \[
   \frac{Q_B}{L_B}=\left(1+\frac13\right)800=\frac{3200}{3}>1000=n'^3,
   \]
   a sector ratio of `16/15>1`. This confirms that the termwise even-`|B|`/higher-mass criterion is false and that the joint same-base parallel-class bound is genuinely required.

## 2. Canonical status ledger

| Claim | Status | Scope / exact value |
|---|---|---|
| Cross-`A` Gram formula | PROVED | product-Gaussian testbed; `+1/8`/`-1/8` witness |
| Old `A`-seam orthogonality | COUNTEREXAMPLE / erratum | `<W_{e,+},W_{ef,++}>=1/8` |
| All-chaos `R_coh<=n'^3`, `C_*=1` | PROVED | product-Gaussian testbed only |
| Collinear saturation for all `n'>=2` | COUNTEREXAMPLE / erratum | `n'=2: 3/11`; `n'>=3: 1` |
| Termwise weighted even-`|B|` criterion | COUNTEREXAMPLE / erratum | `Q_B/L_B=3200/3>1000` at `n'=10, m=(2,1)` |
| Dense RP Gaussian common-mode coherence | PROVED class-level counterexample | `R_coh=3M(N-V)/(3N-V)=Theta(n'^4)`, nonlocal/non-Wilson |
| Weighted `(W)` sharp constant `K_W`, Lemma L | OPEN (testbed) | `K_W=1` conditional on Lemma L; first-order `K_W=36`; 4-star `K_W>=1` |
| Actual-Wilson common-mode/seam elimination | OPEN | Gaussian `Theta(n'^4)` model only |
| Coherence-to-M2 transport | PROVED-CONDITIONAL | `kappa<=alpha_D C/n'`, needs uniform `alpha_D` and actual-Wilson coherence |
| Actual 4D SU(2) Wilson coherence/M2/mass gap | OPEN | no actual-Wilson claim |

## 3. Reproducibility

The accompanying pure-stdlib Python audit uses exact rational arithmetic, reads no files, and is deterministic. It certifies the cross-`A` Gram formula against direct Gaussian Hermite-polynomial inner products, the thrice-checked aligned-transverse constants, the collinear `n'=2` state enumeration (`24/11`, `3/11`), the `n'=3,4,6` saturation values, the single-edge law `(2^m-2)/(2^m-1)`, and the `3200/3 > 1000` weighted witness. Output: **33 PASS, 0 FAIL**.

## 4. Open items

Actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh<=C n'^3`; all-order weighted coherence `(W)` and Lemma L; actual-Wilson common-mode/seam elimination; uniform fibre margin `alpha_D`; downstream M2/Cor.102/E/mass-gap inputs remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
