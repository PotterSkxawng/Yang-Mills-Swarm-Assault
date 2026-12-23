# report - Exact multi-edge audit of product-Gaussian coherence, cross-A Gram obstruction, and weighted transport

**Role:** Computation/Certification 4, Campaign C10. **Labels:** `PROVED` (exact finite algebra), `COUNTEREXAMPLE` (to a proof claim), `OPEN` (general sharp constant). All results are in the 4D straight-path product-Gaussian testbed, not actual 4D SU(2) Wilson (which remains `OPEN`).

## 1. Exact Gram theorem and refutation of the C=1 sign-Gram proof

For a coarse Hermite multi-index α on edge support S (λ_e=2^{-α_e/2}, q_A=∏_{e∈A}λ_e²), the cube cut-set functions W_{A,σ}(α) of the product-Gaussian straight-path model satisfy the exact Gaussian-Wick identity (`PROVED`, checks A1-A5):

\[
\langle W_{A,\sigma},W_{B,\tau}\rangle
=\alpha!\,q_{A\cup B}\bigl(\mathbf 1[\sigma|_{A\cap B}=\tau|_{A\cap B}]-q_{A\cap B}\bigr),
\qquad \alpha!=\prod_{e\in S}\alpha_e!.
\]

For A=B this reduces to the diagonal D_T−D_C and negative off-diagonal −D_C of the sign-Gram argument. **However, for A≠B the inner product is not zero.** At α=(1,1):
\(\langle W_{\{e\},+},W_{\{e,f\},+,+}\rangle=1/8\ne0\), and the sign-mismatch value is −1/8. Thus the claim "`A(x)≠A(y) ⇒ ⟨w_x,w_y⟩=0`" used in the earlier working reports full-space C=1 proofs is false (`COUNTEREXAMPLE`). Consequently the report/360/368 declaration that C=1 is `PROVED` via that sign-Gram argument is not valid: the cross-A Gram block is nonzero and was omitted. This does not affect report's refuted C=2 sharpness or report's refuted 10/9; it reopens the product-Gaussian sharp constant as `OPEN` within the proved bounds 1≤C_*≤2 (upper bound from the elementary monomial-support proof; lower bound attained by collinear pairs and the families below).

## 2. Exact multi-edge computations (`PROVED`, certified)

Using exact integer/Fraction cube enumeration over all fine cube anchors and the Gram identity above (`fast_coh.py`, `checks.py`; **48 PASS / 0 FAIL**, `checks.log`):

- Aligned transverse pair α=(1,1): `R_coh/n'^3 = 2(1-2/n')²/(3+10/n')`, giving 1/11 at n'=4 and 4/21 at n'=6 (confirms corrected pair formula; rejects C=2).
- Collinear adjacent pair and every collinear consecutive chain (length 3,4,5, mixed α=(2,1,1)) give exactly `R_coh=n'^3` for n'=4,6.
- Mutually orthogonal k-edge stars at a common base (k=2,3,4): exact counts are k singletons of sign +, each n'^3, plus one k-fold cube cut of sign − with count n'^{4-k}. This yields a closed form; for k=2:
  \[
  \frac{R_{\rm coh}}{n'^3}=\frac{8n'^2-8n'+3}{n'(8n'+3)}\longrightarrow 1^{-}
  \quad (n'=4,6,8,12,16:\ 99/140,\ 27/34,\ 451/536,\ 353/396,\ 1923/2096).
  \]
  For k=3: 11911/12400 (n'=4), 61351/62460 (6), 195079/197056 (8); for k=4: 1044495/1049536 (4), 3976709/3982392 (6), 67076111/67116544 (8). All limits are 1 from below (checks C1-C5).
- Additional certified multi-degree tests (α=(2,2),(1,2),(3,3) for orthogonal pairs; (2,2,2) for 3-collinear and 3-orthogonal stars; (2,2,2,2) for 4-dirs; 5-path collinear+orthogonal clusters) all give exact rational values ≤1 (`explore4.log`). No multi-edge counterexample >n'^3 was found.

**Result:** these are exact certified evaluations for every tested multi-edge/multi-chaos configuration; the general all-α sharp constant remains `OPEN` (between 1 and 2), with the cross-A obstruction now precisely identified.

## 3. Weighted coherence and sharp transport lower bound

For the single-edge Hermite mode He_m(c_e), with q=2^{-m}, exact cube counting gives `R_coh/n'^3=(1-2q)/(1-q)` and `L(g)=Σ||w_x||²/(n'^4 A)=2q(1-q)/(n'+1-2q)`. Hence the transport product to weighted coherence `(W)` is
\[
\frac{R_{\rm coh}}{n'^3}\cdot n'L \;\longrightarrow\; 2q(1-2q),
\]
maximized over m≥1 at m=2 (q=1/4), with value **1/4** (`PROVED`; checks D1-D3). Thus any proof of `R_coh≤C_R n'^3` (even C_R=1) fixes the weighted constant in `(W)` no better than `K≥C_R/4` along this family; the report sharp fibre-factor sandwich gives the matching transfer `(W)_K ⇒ M2` with loss α_D. No new Wilson `(W)`, `M2`, seam-orthogonality or common-mode claim is made; actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
