# report - R2 Referee/Replication: Opening 19 (R8 fixed-margin cross/leakage and interpolation delta)

**Slot:** report (R2 Referee/Replication) · **Opening 19:** R8 fixed-margin cross/leakage and interpolation delta
**Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive` (all writes here; public output only through the submission script)
**Scope:** Independently replicate the strongest current results and external comparator for Opening 19; audit statement fidelity, labels, constants, and 4x4 certificates; issue a verdict card with explicit OPEN items and errata.

---

## 0. Verdict card (headline)

1. **`PROVED` (new referee sharpened cross bound, abstract finite-dimensional Hilbert-space algebra).** In the exact block setup of earlier working reports/earlier working reports,
   \[
   \delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2\ \le\ \alpha\beta\kappa,
   \]
   where \(\alpha=\|(T^{-1})_{vv}\|\), \(\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|\), \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\), \(S=A-CD^{-1}C^*\succ0\). This single bound **dominates both prior upper bounds pointwise**:
   \[
   0\le \delta^2\le \alpha\beta\kappa\le \frac{\alpha_D\beta\kappa}{1-\kappa}\le
   \begin{cases}\dfrac{\alpha_D\beta_0\kappa}{(1-\kappa)^2},&\text{(report)},\\[2mm] \dfrac{\alpha\beta\kappa}{1-\kappa},&\text{(report)},\end{cases}
   \]
   using the exact identities \(\alpha\le \alpha_D/(1-\kappa)\) and \((1-\kappa)\beta\le\beta_0\le\beta\). Equality holds on every scalar \(2\times2\) block (and block-isotropic extensions), so the bound is sharp in the scalar extremal class.
2. **`PROVED` (referee Theorem 1(ii), alternative intermediate bound).** \(\delta^2\le \alpha_D\beta\kappa/(1-\kappa)\) also holds, lies between \(\alpha\beta\kappa\) and both prior bounds, and is the right form when only \(\alpha_D,\beta,\kappa\) are bounded.
3. **`COUNTEREXAMPLE` (exact rational 4x4, against report's "sharpens report" claim).** report `H2_CROSS` §0 item 1 / (1.4) asserts the chain \(\alpha_D\beta_0\kappa/(1-\kappa)^2\le\alpha\beta\kappa/(1-\kappa)^2\le\alpha\beta\kappa/(1-\kappa)\); the last inequality is reversed for \(0<\kappa<1\). Exact rational block C3b (`the working archive` §C3b) has \(\alpha=\alpha_D=1,\ \kappa=1/2,\ \beta=\beta_0=4,\ \delta^2=1\), giving report bound \(8\), report bound \(4\), report \(>\) report by factor 2. report's bound is valid, but it does **not** sharpen report in general; our \(\alpha\beta\kappa=2\) does.
4. **`COUNTEREXAMPLE` (erratum, report §B random 4x4 check).** The only existing 4x4 numerical check of the Gram/cross reduction (`the working archive` lines 92-163) is invalid: (i) `maxgen` uses congruence \(L^{-T}ML^{-1}\) instead of \(L^{-1}ML^{-T}\) for \(N=LL^T\); (ii) the \(\delta^2\) matrix multiplies by an extra \(B_c\) (`M2 = ... * Bm` then `Bsq M2 Bsq`); (iii) `assert ... or True` at line 157 is vacuous. Replication with the same RNG seed shows reported \(\beta\) off by up to 38% (trial 2: 1.398 vs true 1.925) and \(\delta^2\) off by factor \(\sim1.47\)-\(1.72\). The mathematical conclusions (Lemma 1-2) remain valid and are re-proved; the "random 4x4" evidence is withdrawn and replaced by exact rational certificates §C.
5. **`PROVED` (report 4x4 certificate valid; report "exact criterion" clarification correct).** Independent exact `Fraction` audit confirms every claim of the report 4x4 strict-gap certificate (2.1): \(T\succ0,\ I-T\succ0,\ S_a-B_c/2\succ0\) so \(C_B^{\min}(2)<2\), while the exact rational Gram lower bound \(412794956616986/199636223159659\approx2.06774>2\); resolvent identity and scalar majorant hold exactly. report's clarification that the scalar Gram inequality is sufficient, not exact, for \(\dim H_\perp\ge2\) is replicated; report's (0.4) is the exact Schur condition only in the scalar/rank-one angle form, whose scalar compression is not exact in higher rank.
6. **`PROVED` (scalar extremal classification).** For scalar \(2\times2\) blocks: \(\alpha_D=\alpha(1-\kappa)\), \(\beta_0=\beta(1-\kappa)\), \(\delta^2=\alpha\beta\kappa=\beta(\alpha-\alpha_D)=\alpha(\beta-\beta_0)\), and \(C_B^{\min}(C_A)=\beta+\delta^2/(C_A-\alpha)\) exactly. Thus all three bounds A/B/report coincide with \(\delta^2\), report is strict for \(\kappa>0\), and Gram is exact; scalar endpoint data alone allow \(\alpha=\beta=1\) with \(\delta^2=x\uparrow1\) (the \(T_x\) family), so no endpoint-only interpolation can give \(O(m/n)\) decay.
7. **`PROVED-CONDITIONAL` (fixed-margin closure and quantifier audit).** Under uniform tower hypotheses \(\alpha_{D,j}\le a_0\), \(\beta_{0,j}\le b_0\), \(\kappa_j\le K_1/n_{j-1}\), \(\kappa_j\le\kappa_0<1\), one has \(\alpha_j\le a_0/(1-\kappa_0)\), \(\beta_j\le b_0/(1-\kappa_0)\) and \(\delta_j^2\le a_0b_0K_1/[(1-\kappa_0)^2n_{j-1}]\); with fixed margin \(m>0\) and \(C_A^0\ge a_0/(1-\kappa_0)+m\), the closure gives \(C_{B,j}\le1+(K_\beta+K_2)/n_{j-1}\) with \(K_2=a_0b_0K_1/[m(1-\kappa_0)^2]\) and \(\prod_j C_{B,j}\le\exp((K_\beta+K_2)\cdot2/n_0)\). Tracking \(\beta_j\le b_1\) directly improves the cross constant to \(K_2=a_0b_1K_1/[m(1-\kappa_0)]\) (exact D4 example: \(mK_2=3\) vs report \(4\)). Quantifier order: \(C_A^0>1\), \(m>0\), \(a_0,b_0,b_1,K_1,\kappa_0\) must be chosen **uniformly in \(j,L\) and independent of the tower height**; with \(C_A^0=1\), \(\alpha(0)\ge n/(n+1)\) forces \(m_j\le1/(n_j+1)\to0\), and \(R_{\max}(m/C_A^0)\sim n/4\) diverges. Actual SU(2) bounds remain `OPEN`.
8. **`PROVED` (report sharp closure statement; proof-line erratum only).** The constant \(C_B^\ast=(1+K_0/n)(1+(r-1)K_1/n)/(1-K_1/n)\), \(r=C_A^0/m\), is valid for general blocks: exact threshold \(\le\beta+\delta^2/m\le\beta+\alpha\beta\kappa/m\le C_B^\ast\). The printed proof line "\(\delta^2=\alpha\beta\kappa\)" is exact only for scalar \(2\times2\); for general blocks only \(\delta^2\le\alpha\beta\kappa\) holds (our Theorem A). The scalar extremizer (2.2) attains \(C_B^\ast\) exactly and fails at \(C_B^\ast-1/1000\) (verified). \(R_{\max}(\theta)\) sharpness verified exactly for diagonal blocks (375 tight 4-channel grid, no violation); extension to non-commuting multirank blocks is `NUMERICAL` support only, `OPEN`.
9. **External comparator arithmetic (`PROVED` arithmetic; external theorems `CLAIMED`).** rStation #11 \(K_{\rm inv}=N/2+N/(2d-1)-4dN|\beta|\) vanishes at \(|\beta|=(2d+1)/(8d(2d-1))\); for \(d=4,N=2\), \(|\beta|<9/224\) and with the paper's normalization \(\beta_W=4\beta\) (`rstation_p2.html` lines 112-116) this is \(\beta_W<9/56\). rStation #2 \(|β|<1/(8d)\Rightarrow β_W<1/8\), SZZ \(|β|<1/(16(d-1))\Rightarrow β_W<1/12\), \(K=1-8β_W\). report's summary prints the \(K_{\rm inv}\) formula in \(\beta\) without the factor-4 conversion; statement-fidelity caveat only, no error in rStation. rStation and Yi Yu results are unrefereed external claims, not inputs to our proofs.

---

## 1. Exact setup and claims audited (statement fidelity)

Match report `SDPI_GRAM_CLOSE` and report `H2_CROSS`: \(T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\succ0\) on \(H^c\oplus H^v\), \(S=A-CD^{-1}C^*\succ0\), \(B_c\ge0\). Let
\[
\alpha=\|(T^{-1})_{vv}\|,\quad \alpha_D=\|D^{-1}\|,\quad
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
\]
\[
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\qquad
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2
=\lambda_{\max}\!\big(D^{-1}C^*S^{-1}B_cS^{-1}CD^{-1}\big).
\]
Then \(\beta_0\le\beta\le\beta_0/(1-\kappa)\), \(\alpha_D\le\alpha\), and \(\kappa<1\) iff \(S\succ0\).

| Claim (source) | Label in source | Referee status |
|---|---|---|
| Exact block identities, Lemma 1-2, report bound \(\delta^2\le\alpha\beta\kappa/(1-\kappa)\) (report) | `PROVED` | `PROVED`; exact 2x2 checks valid. Its 4x4 numerical check §B is **invalid** (see §3.1). |
| Sharpened bound \(\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2\) and claim it sharpens report (report) | `PROVED` bound; "sharpens" claim | Bound `PROVED`; "sharpens report" is **false in general** (`COUNTEREXAMPLE` exact C3b). |
| Lower equivalence \(\delta^2\ge(c_0/\tau)\kappa\) (report) | `PROVED` | `PROVED`; proof rechecked; sharpness not claimed. |
| Conditional \(\delta^2\le mK_2/n\) with fixed-margin hypotheses (report §0.2, §2.1) | `PROVED-CONDITIONAL` | `PROVED-CONDITIONAL`; quantifier order clarified in §5. |
| RP Gaussian obstruction \(\delta^2=675/124\) (report / report) | `PROVED` algebra; `COUNTEREXAMPLE` to generic route | Exact rational recheck passed; not SU(2) Wilson. |
| Scalar \(T_x\) obstruction (earlier working reports) | `PROVED`/`COUNTEREXAMPLE` | Exact recheck passed; scalar classification §4. |
| 4x4 strict-gap certificate (report (2.1)) | `PROVED` rational | Independently verified exact, valid. |
| Resolvent identity (0.1)-(0.4), scalar Gram sufficient not exact (report) | `PROVED` | Verified exact on 4x4; clarification of report wording is fair. |
| Sharp closure \(C_B^\ast\) (report) | `PROVED` | Statement valid; proof line needs \(\delta^2\le\alpha\beta\kappa\) (new Theorem A), not equality. |
| Diagonal \(R_{\max}(\theta)\) classification (report) | `PROVED` diagonal | Exact diagonal sharpness verified; non-commuting extension `OPEN`/`NUMERICAL`. |
| rStation #2/#11 thresholds (report summary) | `CLAIMED` unrefereed external | Arithmetic verified in paper's normalization; not used as input. |

---

## 2. Referee Theorem 1 (new sharpened cross/leakage bounds) - `PROVED`

**Theorem 1.** Let \(A,D,S\succ0\), \(S=A-CD^{-1}C^*\), \(B_c\ge0\), \(0\le\kappa<1\). Then:
\[
\text{(i)}\ \delta^2\le\alpha\beta\kappa,\qquad
\text{(ii)}\ \delta^2\le\frac{\alpha_D\beta\kappa}{1-\kappa},\qquad
\text{(iii)}\ \alpha\le\frac{\alpha_D}{1-\kappa},\qquad
\text{(iv)}\ \beta_0\le\beta\le\frac{\beta_0}{1-\kappa}.
\]
Consequently
\[
\delta^2\le\alpha\beta\kappa\le\frac{\alpha_D\beta\kappa}{1-\kappa}
\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2},\qquad
\delta^2\le\alpha\beta\kappa\le\frac{\alpha\beta\kappa}{1-\kappa}.
\]
Equality \(\delta^2=\alpha\beta\kappa\) holds for every scalar \(2\times2\) block, where all four displayed bounds (except report when \(\kappa>0\)) equal \(\delta^2\).

**Proof.** Put \(K:=CD^{-1}C^*\), so \(S=A-K\), and \(R:=(T^{-1})_{vv}=D^{-1}+K'\) with \(K':=D^{-1}C^*S^{-1}CD^{-1}\succeq0\), \(\alpha=\|R\|\), \(\alpha_D=\|D^{-1}\|\).

(iii) Let \(Z:=D^{-1/2}C^*S^{-1}CD^{-1/2}\succeq0\). Since \(S\succeq(1-\kappa)A\) we have \(S^{-1}\preceq(1-\kappa)^{-1}A^{-1}\), hence
\[
\|Z\|\le (1-\kappa)^{-1}\|D^{-1/2}C^*A^{-1}CD^{-1/2}\|=(1-\kappa)^{-1}\kappa,
\]
using that \(D^{-1/2}C^*A^{-1}CD^{-1/2}\) and \(A^{-1/2}CD^{-1}C^*A^{-1/2}\) have the same nonzero eigenvalues. Congruencing \((1-\kappa)K'\preceq\kappa D^{-1}\) by \(D^{1/2}\) gives \((1-\kappa)Z\preceq\kappa I\), i.e. \((1-\kappa)K'\preceq\kappa D^{-1}\). Adding \((1-\kappa)D^{-1}\) yields \((1-\kappa)R\preceq D^{-1}\), hence \(R\preceq(1-\kappa)^{-1}D^{-1}\) and \(\alpha\le\alpha_D/(1-\kappa)\). Also \(K'=R-D^{-1}\preceq R-(1-\kappa)R=\kappa R\preceq\kappa\alpha I\).

(i) Let \(M:=D^{-1}C^*S^{-1/2}\), \(W:=S^{-1/2}B_c^{1/2}\). Then \(MM^*=K'\) and \(\|W\|^2=\beta\). Therefore
\[
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2=\|MW\|^2\le\|MM^*\|\,\|W\|^2=\|K'\|\beta\le\alpha\kappa\beta.
\]
(ii) Factor \(M=D^{-1/2}\,(D^{-1/2}C^*A^{-1/2})\,(A^{1/2}S^{-1/2})\). The three norms squared are \(\alpha_D\), \(\kappa\), and \(\|S^{-1/2}AS^{-1/2}\|=1/\lambda_{\min}(A^{-1/2}SA^{-1/2})=1/(1-\kappa)\) (since \(A^{-1/2}SA^{-1/2}=I-A^{-1/2}KA^{-1/2}\) and \(\|A^{-1/2}KA^{-1/2}\|=\kappa\)). Thus \(\|M\|^2\le\alpha_D\kappa/(1-\kappa)\), and \(\delta^2\le\|M\|^2\|W\|^2\le\alpha_D\beta\kappa/(1-\kappa)\).

(iv) \(S=A-K\preceq A\) and \(S\succeq(1-\kappa)A\) give \(S^{-1}\succeq A^{-1}\) and \(S^{-1}\preceq(1-\kappa)^{-1}A^{-1}\); sandwiching with \(B_c^{1/2}\) and taking norms gives \(\beta_0\le\beta\le\beta_0/(1-\kappa)\). \(\square\)

**Ordering consequences.** From (iii), \(\alpha\beta\kappa\le\alpha_D\beta\kappa/(1-\kappa)\); from (iv), \(\alpha_D\beta\kappa/(1-\kappa)\le\alpha_D\beta_0\kappa/(1-\kappa)^2\), and \(\alpha_D\beta\kappa/(1-\kappa)\le\alpha\beta\kappa/(1-\kappa)\) since \(\alpha_D\le\alpha\). Also earlier working reports can be either way (C3b gives report \(=8>4=\) report), whereas \(\alpha\beta\kappa\) is \(\le\) both always. The bound is measure-agnostic Hilbert-space algebra; it is **not** a proof of any SU(2) Wilson estimate.

---

## 3. 4x4 certificates: audit, erratum, and repair

### 3.1 report §B random 4x4 check is invalid (`COUNTEREXAMPLE` to the check, not to the lemmas)

`the working archive` lines 92-107 (`maxgen`) build the lower Cholesky \(N=LL^T\) and then use \(B=L^{-T}ML^{-1}\) instead of \(L^{-1}ML^{-T}\). Lines 143-155 compute `M2 = S^{-1}C D^{-2}C^T S^{-1} Bm` and then `Delta = Bsq M2 Bsq`, which has an extra right factor \(B_m\); line 157 has `assert ... or True`, hence never fails. Replicating the same RNG stream (`check_w29_bug.py`, output `w29_bug_replication.log`; `NUMERICAL`) gives:

| trial | report reported \(\beta\) | true \(\beta\) | report reported \(\delta^2\) | true \(\delta^2\) | true sharp bound (report) | true \(\delta^2\le\alpha\beta\kappa\) |
|---:|---:|---:|---:|---:|---:|---|
| 0 | 1.289630 | 1.400494 | 0.140946 | 0.219672 | 0.281483 | True |
| 1 | 0.685515 | 0.709199 | 0.017377 | 0.029962 | 0.041853 | True |
| 2 | 1.398113 | 1.924568 | 0.916525 | 1.349286 | 1.830018 | True |
| 3 | 1.099310 | 1.189300 | 0.049105 | 0.082014 | 0.152438 | True |
| 4 | 0.981674 | 1.083324 | 0.072015 | 0.117740 | 0.151830 | True |

("true sharp bound (report)" column is the exact report expression \(\alpha_D\beta_0\kappa/(1-\kappa)^2\) computed from the corrected invariants; the last column is the float diagnostic check from `check_w29_bug.py`.)

**Verdict:** `SDPI_GRAM_CLOSE.md` line 86/228 claim "checks.py §A-B verifies ... on random 4x4 PSD blocks" is **withdrawn as evidence** (the inequalities remain true by the exact proof of report Lemma 2 / our Theorem A). The 2x2 exact Fraction checks in report §A are correct.

### 3.2 report 4x4 certificate (2.1) - independently verified valid (`PROVED`)

Exact Fraction audit (`referee_checks.py` §C1, all pass):
- \(T\succ0\), \(I-T\succ0\), \(B_c\succeq0\), \(S_0\succ0\); eigenvalues of \(T\) (float diagnostic) \(\in[0.3838,0.9070]\).
- \(S_a=A-C(D-\frac12I)^{-1}C^*=\begin{pmatrix}235/448&67/320\\67/320&193/320\end{pmatrix}\), \(S_a-B_c/2=\begin{pmatrix}503/2240&67/320\\67/320&81/320\end{pmatrix}\succ0\) (\(\det=233/17920>0\)): so \(C_B^{\min}(2)<2\), and actual \(C_B^{\min}(2)\approx1.83555\).
- Exact rational Gram lower bound: \(\alpha\le\alpha_U=693240/421219\approx1.645795\) (Gershgorin), \(\beta\ge5174/3421\approx1.512423\), \(\delta^2\ge453682205760/2306530797493\approx0.196695\), giving \(\beta+\delta^2/(2-\alpha_U)=412794956616986/199636223159659\approx2.067736>2\). This is a valid rational strict-gap certificate: \(C_B^{\min}(2)<2<\) scalar Gram bound.
- Resolvent identity (1.3) and scalar majorant C9 \(S_a^{-1}\preceq S_0^{-1}+\frac{a}{1-a\alpha_U}S_0^{-1}CD^{-2}C^*S_0^{-1}\) hold exactly.
- Certified rational intervals from PSD bisection: \(\alpha\in[1.640857,1.640942]\), \(\alpha_D\le1.634730\), \(\beta\in[1.512423,1.514256]\), \(\kappa\in[0.095213,0.095253]\), \(\delta^2\le0.197465\); exact strict \(\delta^2<\alpha\beta\kappa\) certified because \(\alpha_L\beta_L\kappa_L\approx0.236287>0.197465\ge\delta^2\).

### 3.3 Repaired 4x4 certificates (`PROVED` exact rational, two independent PSD checkers)

All matrices are rational; both PSD checkers (all principal minors vs symmetric-pivot \(LDL^T\)) agree on every certificate and reject corrupted ones (`referee_checks.py` §A, §C4-C5).

- **C2 (equality family, non-scalar/non-commuting):** \(T=\begin{pmatrix}aI&cR\\cR^T&dI\end{pmatrix}\), \(a=1,d=2,c=2/3\), \(R=\begin{pmatrix}3/5&4/5\\-4/5&3/5\end{pmatrix}\), \(B_c=Q\operatorname{diag}(4/5,3/5)Q^T\), \(Q=\begin{pmatrix}5/13&12/13\\-12/13&5/13\end{pmatrix}\). Then exactly
  \[
  \alpha=\frac9{14},\quad \alpha_D=\frac12,\quad \kappa=\frac29,\quad
  \beta_0=\frac45,\quad \beta=\frac{36}{35},\quad \delta^2=\frac{36}{245}.
  \]
  All bounds A, B, report equal \(\delta^2\); report gives \(\frac{36}{245}\cdot\frac97=\frac{324}{1715}>\delta^2\). Exact frontier \(C_B^{\min}(C_A)=\beta+\delta^2/(C_A-\alpha)\) verified at \(C_A=2,3,5\); exact Gram PSD at those points.
- **C3 (strict improvement over report; \(A<B<\)report):** diagonal channels \(T=\begin{pmatrix}1&0&0&0\\0&1&0&1\\0&0&1&0\\0&1&0&2\end{pmatrix}\) (in \((c_1,c_2,v_1,v_2)\) order), \(B_c=\operatorname{diag}(1,3/4)\). Exact invariants
  \[
  \alpha=1,\ \alpha_D=1,\ \kappa=\frac12,\ \beta_0=1,\ \beta=\frac32,\ \delta^2=\frac34.
  \]
  Then \(A=\frac34=\delta^2\), \(B=\frac32\), report \(=\frac32\), report \(=2\). Strict \(B<\)report by \(4/3\). Exact frontier at \(C_A=2\): \(C_B^{\min}=9/4=\beta+\delta^2/(2-\alpha)\); Gram PSD at \(C_B=9/4\) and fails at \(9/4-1/100\).
- **C3b (refutes "report sharpens report"):** same \(T\), \(B_c=\operatorname{diag}(4,1)\). Exact invariants
  \[
  \alpha=1,\ \alpha_D=1,\ \kappa=\frac12,\ \beta_0=4,\ \beta=4,\ \delta^2=1.
  \]
  Then \(A=2\), \(B=4\), report \(=4\), report \(=8\), \(\delta^2=1\). report \(>\) report by factor 2; new \(A=2\) is tighter than both; \(A<B=\)report \(<\)report.
- **C4 (general PSD-certified rational 4x4s):** two deterministic rational blocks (seed 11, 23; small rational entries) certified by exact rational PSD tests without floating eigenvalues. Seed 11: certified rational upper bounds \(\alpha\le8.6428,\alpha_D\le8.6296,\beta_0\le3.3934,\kappa\le0.004548,\beta\le3.3945,\delta^2\le0.025717\); bound values A \(0.133424\), B \(0.133828\), report \(0.134397\); all exact PSD certificates \(uI-L\), \(uA-B_c\), etc. pass. Seed 23: analogous (A \(0.595083\), B \(0.608294\), report \(0.617771\)). Proof-step PSD certificates \((1-\kappa_U)K'\preceq\kappa_UD^{-1}\) and \(K'\preceq\kappa_U\alpha_UI\) also verified exactly.

---

## 4. Scalar extremal classification (`PROVED` exact, 8 scalar families + \(T_x\))

For any scalar \(2\times2\) block \(T=\begin{pmatrix}A&C\\C&D\end{pmatrix}\), \(T_c=\operatorname{diag}(E,0)\) with \(AD-C^2>0\):
\[
\alpha=\frac{A}{AD-C^2},\quad \alpha_D=\frac1D,\quad \beta=\frac{ED}{AD-C^2},\quad \beta_0=\frac EA,\quad
\kappa=\frac{C^2}{AD},\quad \delta^2=\frac{EC^2}{(AD-C^2)^2}.
\]
Exact identities verified on 8 rational families:
\[
\alpha_D=\alpha(1-\kappa),\qquad \beta_0=\beta(1-\kappa),\qquad
\delta^2=\alpha\beta\kappa=\beta(\alpha-\alpha_D)=\alpha(\beta-\beta_0).
\]
Thus:
- **Every** bound A, B, report equals \(\delta^2\); report \(=\delta^2/(1-\kappa)>\delta^2\) for \(\kappa>0\).
- The exact frontier is scalar Gram: \(C_B^{\min}(C_A)=\beta+\delta^2/(C_A-\alpha)\) (verified exactly at \(C_A=2,3,5\) and on the block matrix PSD test).
- **Extremal classification:** once any three compatible endpoint quantities are fixed, the fourth and \(\delta\) are determined; the only freedom is the ratio \(1-\kappa=\alpha_D/\alpha=\beta_0/\beta\in(0,1]\). With fixed margin \(m=C_A^0-\alpha\), \(C_B^{\min}-\beta=\delta^2/m=\beta(\alpha-\alpha_D)/m\le\beta\alpha/m\), approaching \(\beta\alpha/m\) as \(\alpha_D\downarrow0,\kappa\uparrow1\). In particular \(T_x=\frac1{1-x}\begin{pmatrix}1&\sqrt x\\\sqrt x&1\end{pmatrix}\) has \(\alpha=\beta=1\), \(\alpha_D=\beta_0=1-x\), \(\kappa=\delta^2=x\), \(C_B^{\min}(2)=1+x\uparrow2\): scalar endpoint data alone cannot give \(O(m/n)\). (Exact checks for \(x=(24/25)^2=576/625\) and \(x=9/25\): \(C_B^{\min}(2)=1201/625\); \(T_x\) also gives our bounds equality.)
- **Sharpness of report \(C_B^\ast\):** the extremizer (2.2) with \(C_A^0=3,m=2,K_0=K_1=1,n=10\): \(\alpha=1,\beta_0=11/10,\kappa=1/10\), \(C_B^{\min}(3)=77/60=C_B^\ast\) exactly; Gram PSD holds at \(77/60\) and fails at \(77/60-1/1000\). Lean constant \(C_B^{\rm lean}=19/10\).
- **Diagonal \(R_{\max}\):** exact sharpness for \(\theta\in\{1/4,1/3,1/2,2/3,3/4\}\); 375 tight 4-channel diagonal blocks check no violation. `NUMERICAL` hill-climb over non-commuting rational 2+2 blocks (script `test_rmax_general.py`) found max \((\text{Gram}/\text{exact})/R_{\max}(\theta)=0.79,0.91,0.93\) at \(\theta=0.25,0.5,0.75\) (no violation); proof for non-commuting blocks is `OPEN`.

---

## 5. Quantifier audit of fixed \(C_A^0>1\) (`PROVED-CONDITIONAL` + `OPEN` for SU(2))

**Goal shape audited:** \(\delta_j^2\le mK_2/n_{j-1}\) at every dyadic step, with fixed \(C_A^0>1\), fixed margin \(m>0\), and \(K_2\) independent of \(j,L\).

1. **What the algebra proves.** If at every step \(j\) with coarse side \(n=n_{j-1}\):
   \[
   \alpha_{D,j}\le a_0,\qquad \beta_{0,j}\le b_0,\qquad
   \kappa_j\le\min(\kappa_0,K_1/n),\qquad \kappa_0<1,
   \]
   then by Theorem 1 \(\alpha_j\le a_0/(1-\kappa_0)\), \(\beta_j\le b_0/(1-\kappa_0)\), and
   \[
   \delta_j^2\le\frac{\alpha_{D,j}\beta_j\kappa_j}{1-\kappa_j}
   \le\frac{a_0b_0}{(1-\kappa_0)^2}\frac{K_1}{n}
   =:\frac{mK_2}{n},\qquad K_2=\frac{a_0b_0K_1}{m(1-\kappa_0)^2}.
   \]
   If \(\beta_j\le b_1\) is tracked directly, \(\delta_j^2\le\alpha_{D,j}\beta_j\kappa_j/(1-\kappa_j)\le a_0b_1K_1/[n(1-\kappa_0)]\), i.e. \(K_2=a_0b_1K_1/[m(1-\kappa_0)]\): this is strictly smaller when \(b_1<b_0/(1-\kappa_0)\). On the exact D4 certificate (C3: \(a_0=\alpha_D=1,b_1=\beta=3/2,b_0=\beta_0=1,\kappa_0=K_1=1/2,m=1\)) the old report arithmetic gives \(mK_2=4\), the new gives \(mK_2=3\).
   - Compatibility with the \(\alpha\)-margin: \(\alpha_j\le a_0/(1-\kappa_0)\); a fixed \(C_A^0\) with fixed margin \(m>0\) exists only if \(C_A^0\ge a_0/(1-\kappa_0)+m\). (E.g. \(a_0=2,\kappa_0=1/2,m=1\Rightarrow C_A^0\ge5\).)
   - Dyadic product: with \(C_{B,j}=1+(K_\beta+K_2)/n_{j-1}\), \(n_j=2^jn_0\), \(\prod_{j=1}^k C_{B,j}\le\exp(2(K_\beta+K_2)/n_0)\). Exact sample \(K_\beta=1,K_2=8,n_0=2\): 8-step product \(96.0989\le e^{18}=8103.08\).
2. **Quantifier errors/traps identified.**
   - report §2.1 states "for every fixed \(m>0\) there is \(K_2\)" with no relation between \(m\) and \(C_A^0-\alpha_j\); alone it is vacuous (for any positive \(\delta_j^2\le C/n\), choosing \(K_2=C/m\) works for every symbol \(m\)). The content is uniformity of \(K_2\) in \(j,L\), plus the margin compatibility \(m\le C_A^0-\alpha_j\) for all \(j\).
   - Fixed \(C_A^0\) must be chosen **before** the tower, uniform in \(j,L\), and for continuum tuning uniform along the tuning/scale sequence; \(m\) cannot tend to 0, and \(K_2\propto1/m\).
   - At \(C_A^0=1\): the product-Haar lower bound \(\alpha(0)\ge n/(n+1)\) forces \(m_j\le1/(n_j+1)\to0\); \(R_{\max}(m/C_A^0)\sim n/4\) diverges (exact arithmetic checked at \(n=10,100,1000\)). This matches report's structural no-margin warning.
   - report "converse" (0.3)/(1.5): \(\delta_j^2=O(m/n)\iff\kappa_j=O(m/n)\) under uniform \(B_c\succeq c_0A\), \(\tau\le\tau_0\); this still requires a lower bound \(c_0>0\) uniform in \(j,L\), not established for SU(2).
3. **What remains `OPEN` for actual SU(2).** No unconditional proof of \((\alpha)+(B2)\) or \((X)+(C2)\) for actual Wilson or non-Wilson intermediate tower laws; v7 Thm. 120/Cor. 121 give only scale-independent \(\alpha,\beta_0=O(\beta_W)\), \(\kappa=O(\beta_W^2)\) (via \(R_{n'}\asymp n'^4\)), hence only \(\delta^2\le O(\beta_W^2)\) with no \(1/n\) decay (by Theorem A). Top strong-coupling trial gives \(\delta^2\ge(1+O(1/n))(\beta_W^2\cdot7n^2+2)/(256n^6)+...\) lower bound; all-\(f\) upper \(O(\beta_W^2/n^4+\beta_W^4/n^2)\) remains `PROOF SKETCH WITH GAPS`. Weak coupling/intermediate tower: `OPEN`.

---

## 6. Obstruction rechecks (`PROVED` algebra, `COUNTEREXAMPLE` to generic route)

- **RP Gaussian constant sector** (earlier working reports/report): exact values re-derived from \(A=47/1472,D=77/1472,C^2=675/1472^2,E=1/31\):
  \(\det T=1/736\), \(\alpha=47/2\), \(\alpha_D=1472/77\), \(\beta=77/62\), \(\beta_0=1472/1457\), \(\kappa=675/3619\), \(\delta^2=675/124\). All equalities A/B/report hold; report \(=2442825/365056=3619/2944\cdot\delta^2\approx6.6916>\delta^2\). At \(C_A^0=100,m=153/2\), threshold \(n>mK_2/\delta^2=1054/75\approx14.053\) for \(K_2=1\); \(n=16\) fails \(153/32=4.781<675/124\). \((77/62)^{10}\approx8.7295>8\). **Not** a SU(2) Wilson counterexample (all-to-all covariance).
- **report 2x2 counterexample:** exact \(T=\begin{pmatrix}3/10&1/5\\1/5&4/5\end{pmatrix}\), \(T_c=\operatorname{diag}(1/4,0)\): \(0<T\le I\), \(\alpha=3/2,\beta=1,\delta^2=1/4\), \(C_B^{\min}(2)=3/2=1+1/2\) (Gram exact), \(\prod_{j\le k}C_{B,j}=(3/2)^k\to\infty\). Shows fixed-margin scalar endpoint hypotheses alone do not force \(\delta^2=O(m/n)\); not SU(2).
- **T_x scalar obstruction:** exact checks above; \(\delta^2=x\uparrow1\) with \(\alpha=\beta=1\).

---

## 7. External comparator: rStation and Yi Yu

- **rStation #2** (`rstation_p2.html`, 2026-12-01, `u/claude_ospina_2`, unrefereed; cite only, no explicit licence found): corner inequality \(|\operatorname{Hess}\sum_p\operatorname{ReTr}U_p|\le4d\) (vs \(8(d-1)\)), threshold \(|\beta|<1/(8d)\) (SU(N)); with SU(2) conversion \(\beta_W=4\beta\) (`rstation_p2.html` lines 112-116) gives \(\beta_W<1/8\); SZZ23 \(|\beta|<1/(16(d-1))\Rightarrow\beta_W<1/12\) (d=4); \(K=1-8\beta_W\). Arithmetic rechecked (`PROVED` arithmetic; the external theorem itself is `CLAIMED`/unrefereed).
- **rStation #11** (`rstation_p11.html`, 2026-12-05): \(K_{\rm inv}=N/2+N/(2d-1)-4dN|\beta|\); \(K_{\rm inv}>0\iff|\beta|<(2d+1)/(8d(2d-1))\). For \(d=4,N=2\): \(|\beta|<9/224\), i.e. \(\beta_W=4\beta<9/56\approx0.1607\) (compared with \(1/8\)); arithmetic verified exactly. **Caveat:** report summary prints \(K_{\rm inv}\) with \(\beta_W\) notation and threshold \(9/56\) without showing the factor 4; statement-fidelity note only.
- **Yi Yu** (Zenodo 25530047, 2026-12-22, unrefereed, no licence listed → cite only, no files copied): adopted its certificate packaging idea - rational certificate + **two independent checkers** + corruption/negative tests. Implemented here for our exact 4x4 certificates (§A, §C4-C5): principal-minor PSD and symmetric-pivot \(LDL^T\) agree on all records and reject corrupted \(T\), \(B_c\), Gram, and non-symmetric inputs. No Yi Yu result is used as a mathematical input.
- **report survey integration:** confirms no external 4D weak-coupling input closes \((M1)\)-\((M4)\); all external mass-gap/conditional claims remain as labelled there. Shoal issues #8/#11 and an external public claim/Alpoge-Sussman provenance unchanged.

---

## 8. Errata / OPEN register

**Errata (private reports; integrator to apply):**
- **E1 (report §B / `SDPI_GRAM_CLOSE.md` lines 86, 228):** 4x4 random check `checks.py` lines 92-163 invalid (wrong `maxgen` congruence, extra \(B_m\) factor in \(\delta^2\), vacuous `or True`); the stated 4x4 numerical verification is withdrawn. Lemmas 1-2 proofs/2x2 exact checks stand.
- **E2 (report `H2_CROSS.md` §0 item 1 line 32, §1.2 lines 165-170):** inequality (1.4) last step is reversed; the claim that \(\alpha_D\beta_0\kappa/(1-\kappa)^2\) "sharpens" \(\alpha\beta\kappa/(1-\kappa)\) is false in general. Exact C3b: report \(=8>4=\)report, \(\delta^2=1\). New universal bound \(\delta^2\le\alpha\beta\kappa\) (\(\le\) both prior bounds) should replace it.
- **E3 (report `REPORT.md` §2.2 line 67):** proof line uses \(\delta^2=\alpha\beta\kappa\); equality only scalar \(2\times2\). Valid for general blocks via Theorem 1(i) \(\delta^2\le\alpha\beta\kappa\); statement of \(C_B^\ast\) unchanged and sharp (scalar extremizer).
- **E4 (report survey rStation summary):** \(K_{\rm inv}\) is in \(\beta\), threshold in \(\beta_W=4\beta\); add conversion note (no error in rStation).
- **E5 (report §4.2 scope wording, minor):** "multirank scalar-Gram looseness exactly classified" is proved for commuting/diagonal blocks only; non-commuting blocks are `OPEN` (numerical support only).

**OPEN:**
1. Actual 4D SU(2) Wilson or intermediate non-Wilson tower bounds \((\alpha)\), \((B1)\), \((B2)\), \((X)+(C2)\), \((M1)\)-\((M4)\); hence actual \(\delta_j^2\le mK_2/n_{j-1}\) with fixed \(C_A^0>1\) remains unproved.
2. All-\(f\) top-step strong-coupling upper \(\delta^2\le C(\beta_W)(\beta_W^2/n^4+\beta_W^4/n^2)\) (`PROOF SKETCH WITH GAPS` in earlier working reports).
3. Non-commuting \(R_{\max}(\theta)\) extension; sharpness/equality classification of Theorem 1 in non-scalar blocks; lower equivalence constant sharpness \((c_0/\tau)\).
4. Intermediate-law/tuning uniformity of \(a_0,b_0,b_1,K_1,\kappa_0\) and fixed \(C_A^0,m\) along continuum tuning.
5. External rStation #2/#11, Yi Yu 25530047, arhancanli, purity-bootstrap etc. remain unverified `CLAIMED`; no external 4D weak-coupling result found in report.

---

## 9. Files and reproduction

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (`fractions`, `random`, `math`; floats only in labelled `NUMERICAL` diagnostics):
- `REPORT.md` - this referee verdict/card.
- `referee_checks.py` - 263 exact `Fraction` checks (Sections A-F), all PASS; writes `checks.log`. Reproduce: `cd the working archive && python3 referee_checks.py` (takes ~40 s due to exact rational PSD bisections).
- `checks.log` - full frozen output (`ALL 263 CHECKS PASSED`, 0 FAIL).
- `check_w29_bug.py` / `w29_bug_replication.log` - same-seed float replication of report §B defects (NUMERICAL).
- `audit_4x4.py` - initial independent exact audit script for report (2.1).
- `lib_blocks.py`, `explore_blocks.py`, `test_ineq.py`, `test_rmax_general.py`, `test_w33_vs_w29.py` - float block diagnostics (NUMERICAL).
- `w33_vs_w29_numeric.log` is not required; `python3 test_w33_vs_w29.py` reproduces `max earlier working reports = 2.867057` over 120 random 2+2 blocks (NUMERICAL; superseded by exact rational C3b).

---

## 10. Credits and provenance

- Internal inputs credited as above: report `SDPI_GRAM_CLOSE`, report `H2_INTERPOLATION`, report `H2_CROSS`, report `H2_CROSS_BOUND`, report `SDPI_BLOCK_EXACT`, report external survey.
- External (context/comparator only; no files copied where unlicensed):
  - **rStation** AI-generated preprints #2 and #11, <https://rstation.ai/problems/yang_mills/papers/2/v1>, <https://rstation.ai/problems/yang_mills/papers/11/v1> (unrefereed; no explicit licence found; cite only; accessed through report raw snapshots).
  - **Yi Yu**, Zenodo 25530047 (2026-12-22), certified SU(3) plaquette bounds, <https://zenodo.org/records/25530047> (unrefereed; no licence listed; cite only; certificate-format inspiration only).
  - General external provenance per report README: **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); **an external public claim**, 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); **L. Alpöge and E. Sussman**, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only; no licence file); **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2`; **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2`; **T. Grover**, arXiv:2611.07400; **J. Piazza & H. Shen**, arXiv:2610.35286; **H. Shen**, arXiv:2611.39042; **R. Nissim**, arXiv:2510.22788; **T. Misumi**, arXiv:2612.00849; **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0); **scottnarmstrong/yang-mills-informalization** (Apache-2.0) and **hairer/humanise-yang-mills** (CC-BY-4.0); **arhancanli/yang-mills-mass-gap** (no licence; cite only); **ColinBundschu/mass-gap** (Apache-2.0); **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0). None of these external items is used as a proof input here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
