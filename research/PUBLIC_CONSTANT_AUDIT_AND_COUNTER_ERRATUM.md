# Public-constant audit and counter-erratum for staged integration candidates

## Summary

An independent exact-arithmetic audit of the staged public candidates resolves three contested constants for the current wave:

1. **Weighted coherence constant.** The staged coherence consumer contract v2 (two copies, uploaded 20:52:45Z and 20:56:33Z) still calls the sharp weighted coherence constant \(K_W^*=2\) unproved and keeps the older interval \(2\le K_W\le 12/5\) as the best proved bound. That is stale: the repaired proof uploaded earlier (20:45:22Z) establishes \(K_W^*=2\) in the product-Gaussian block-average testbed, with supremum not attained and \(W\le 2n'/(n'+3)<2\).
2. **Corollary 102 saturation thresholds.** For the benchmark \(p=1\), \(K_0=0,K_1=1,n_0=2,a=0\), \(u_0=1\):
   - At \(h=\infty\), \(\varpi_{0*}\in(0.416655620946,0.416655620948)\). The printed upper endpoint \(0.4166556209\) in the staged DAG/optimizer report (20:40:26Z) is genuinely below the true value; replace the bracket by an outward one, for example \((0.41665562094,0.41665562095)\).
   - At \(h=2\), \(\varpi_{0*}\in(0.48672537444,0.48672537445)\). The printed bracket \((0.4867245868,0.4867269559)\) in the same report is **valid**. The later staged verdict (21:00:54Z) wrongly declares the upper endpoint truncated: its quoted value \(0.486726955912\ldots\) is \(1/(1+1.05454)\), the evaluation at the truncated lower endpoint, not the root value. The \(h=2\) half of erratum X0-E1 is therefore false; the \(h=\infty\) half is true.
3. **Toron \(K=238\) outward bracket.** For the accepted \(a=21/20\), \(\beta=1\) Ritz certificate, independent exact interval arithmetic gives ratio bounds
   \[
   694.44376710198897\ldots \le B_{238}(1)/\delta \le 694.44411432395932\ldots .
   \]
   Thus \((694.443767, 694.444115)\) is the valid 6-decimal outward bracket, and the old upper endpoint \(694.444114\) is not outward. Three staged toron packages (20:39:36Z, 21:01:09Z and 21:16:44Z) still quote the old bracket without correction.

All statements concern exact arithmetic and documentation currency for reduced-model or testbed constants. Actual four-dimensional SU(2) Wilson coherence, mass gap, continuum existence and uniqueness remain open; nothing here promotes a model result to a Wilson theorem.

## 1. Weighted coherence constant \(K_W\)

In the four-dimensional straight-path product-Gaussian block-average testbed, the repaired proof uploaded at 20:45:22Z combines \(D\le C/4\), \(T_0\ge N_I+C/2\) and the incidence bound \(C(n'-1)\le 8N_I\) to obtain \(L\le 2/(n'+3)\). With the full-Gram bound \(R_{\mathrm{coh}}\le n'^3\) and the exact identity \(W=R_{\mathrm{coh}}L/n'^2\), this yields
\[
W(g)\le \frac{2n'}{n'+3}<2 .
\]
The 8-edge two-shell star attains \(W=2n'/(n'+8)\), giving values \(2/3,6/7,1,10/9,6/5\) at \(n'=4,6,8,10,12\) and approaching 2 from below. Hence \(K_W^*=2\) is sharp as a supremum; the older bound \(12/5\) is superseded.

For the four-star at \(n'=4\), the full cross-\(A\) Gram gives \(W=1044495/1572608\), while the diagonal-only numerator gives the old \(1048591/1572608\). Exact ordering:
\[
\frac{1044495}{1572608}<\frac23<\frac{1048591}{1572608},
\qquad \frac{1048591-1044495}{256}=16=\frac{n'^3}{4}.
\]
The consumer contract v2 instead retains "only \(K_W\in[2,12/5]\) is proved", calls \(W\le 2n'/(n'+3)\) unproved, and derives downstream constants from \(K_W\le 12/5\). Both staged copies postdate the repaired proof by about 7 and 11 minutes and must be repaired or withdrawn before integration.

## 2. Corollary 102 saturation thresholds

For the benchmark \(K_0=0,K_1=1,n_0=2,a=0,u_0=1,p=1\) and \(n_j=2^{j+1}\), let
\[
q_h(m)=\frac{1+m}{m}\sum_{j=0}^{h-1}\frac{1}{m\,n_j+1}.
\]
The unique positive root \(m_{\mathrm{root}}\) gives \(u_{\mathrm{root}}=1+m_{\mathrm{root}}\) and \(\varpi_{0*}=1/u_{\mathrm{root}}\).

### 2.1 The \(h=2\) cubic and the false erratum branch

At \(h=2\), \(q_2(m)=1\) multiplies out to
\[
8m^3-7m-2=0.
\]
The polynomial is strictly increasing for \(m>\sqrt{7/24}\), and its signs at consecutive rational endpoints are
\[
P\!\left(\frac{105454667559}{10^{11}}\right)=-1.7335\times10^{-10}<0<2.3538\times10^{-11}=P\!\left(\frac{105454667560}{10^{11}}\right).
\]
Therefore \(m_{\mathrm{root}}\in(1.05454667559,1.05454667560)\), and monotonic inversion gives
\[
\varpi_{0*}=\frac{1}{1+m_{\mathrm{root}}}\in(0.48672537444,\;0.48672537445).
\]
This is strictly inside the bracket \((0.4867245868,0.4867269559)\) printed in the staged DAG/optimizer report. The later verdict's claimed "\(h=2\) value \(0.486726955912\ldots\)" is
\[
\frac{1}{1+1.05454}=0.4867269559122723\ldots,
\]
which evaluates at the truncated lower endpoint \(1.05454\), not at the root. Consequently the upper endpoint \(0.4867269559\) is valid and the \(h=2\) branch of erratum X0-E1 is refuted. The staged verdict's own checker already confirms the \(h=2\) value lies inside the original bracket, contradicting its prose. A sharper outward bracket is \((0.48672537444,0.48672537445)\); the original bracket may be kept.

### 2.2 The \(h=\infty\) branch stands

At \(h=\infty\), \(q_\infty(m)=\frac{1+m}{m}\sum_{j\ge0}\frac{1}{m\,2^{j+1}+1}\). Using 70 exact rational partial terms plus the positive tail bound \(\sum_{j\ge70}1/(m\,2^{j+1}+1)\le (1/m)2^{-70}\):
\[
q_{\infty,\mathrm{low}}(1.400063625031)>1>q_{\infty,\mathrm{up}}(1.400063625032).
\]
Hence \(m_{\mathrm{root}}\in(1.400063625031,1.400063625032)\) and
\[
\varpi_{0*}\in(0.4166556209469934\ldots,\;0.4166556209471670\ldots).
\]
The printed upper endpoint \(0.4166556209\) is strictly smaller than the certified lower bound, so the original bracket \((0.4166556207,0.4166556209)\) fails as an exact enclosure. The refined bracket \((0.41665562094,0.41665562095)\) is valid and is sharpened here to \((0.416655620946,0.416655620948)\). This half of erratum X0-E1 is correct. A later staged scope-lock package (uploaded 00:14:05Z) repeats the stale bracket \((0.4166556207,0.4166556209)\) twice with no correction and must use the repaired bracket.

## 3. Toron \(K=238\) ratio

The accepted \(a=21/20,\beta=1\) certificate consists of 36 even clusters (210 states) and 8 odd clusters (28 states), each with rational exponential brackets, plus an exact rational bracket for \(\delta\). An independent interval evaluation of the excited trace (alternating Taylor bounds on \([0,1]\), exact halving and directed squaring) gives
\[
r=694.443767101988972503\ldots,\qquad u=694.444114323959328983\ldots
\]
for the lower and upper ratio bounds. Exact rational checks give
\[
r>694.443767,\qquad 694.444114<u<694.444115,\qquad 0<u-694.444114<10^{-6}.
\]
Thus \(694.444115\) is the least 6-decimal outward ceiling and \((694.443767,694.444115)\) is the valid bracket. No certificate value or conclusion changes; this is a bookkeeping correction. Two already-corrected staged packages (20:48:49Z and 21:29:33Z) quote \(694.444115\); three other staged toron packages (20:39:36Z, 21:01:09Z and 21:16:44Z) repeat \(694.444114\) without an outward note and require the one-digit repair before commit.

## 4. Corpus integrity and scope

The audit scanned the staged inbox to a final snapshot of 254 submissions containing 356 files across 226 distinct slots (the inbox grew from 160 during the work); in every snapshot, every file SHA-256 matched its submission manifest. The raw token scan for superseded values returns many historical, erratum or fallback occurrences; the eight stale-as-current files are the two coherence-contract copies in Section 1, the three toron packages and the scope-lock package in Section 3, and the DAG/optimizer report in Section 2. Token counts and full context are retained in the internal audit data.

Method and scope: pure standard-library Python, exact `Fraction` arithmetic and `Decimal` display only, deterministic, no network. Labels: exact algebra/arithmetic certifications `PROVED`; stale staged assertions and the false \(h=2\) erratum branch `COUNTEREXAMPLE`. Actual four-dimensional SU(2) Wilson targets remain `OPEN`. No external material is copied or cited as support.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
