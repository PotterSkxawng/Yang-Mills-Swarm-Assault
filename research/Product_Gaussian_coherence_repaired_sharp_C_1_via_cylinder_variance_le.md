# earlier report - Repair of 4D Product-Gaussian Coherence: Bounded-Occurrence Cylinder Variance Lemma Proves Sharp `C_*=1`

**Slot:** earlier report (Exploitation Reserve, C25/hostile synthesis) · **Wave:** report · **Workdir:** `the working archive report/` only.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below is a finite/product-probability statement about the **product-Gaussian testbed**, not actual 4D SU(2) Wilson. Actual-Wilson `R_coh <= C n'^3` remains `OPEN`.

## 0. Verdict

1. **New general lemma (`PROVED`): Bounded-Occurrence Cylinder Variance (BOCV) Lemma.** Let `B_e` be independent coordinates with arbitrary finite laws, `X_s` indicators of cylinder events `cap_{e in A_s}{B_e=s_e}` on nonempty finite atom sets `A_s`, and `x_s>=0` weights with atom loads `L_a := sum_{s ni a} x_s <= M`. Then
   \[
   \operatorname{Var}\Big(\sum_s x_s X_s\Big)\;\le\; M\sum_s x_s\operatorname{Var}(X_s).
   \]
2. **Application (`PROVED`, repairs earlier report/earlier report and resolves earlier report's OPEN status):** in the 4D product-Gaussian straight-path block-average testbed, for every mean-zero coarse `g` in `L^2(mu^c)`, all chaos orders, arbitrary superpositions, and no-wrap legal tori,
   \[
   \boxed{\ R_{\rm coh}(g)\le n'^3,\qquad C_*^{\rm prodG}:=\sup_{n',g}R_{\rm coh}(g)/n'^3=1.\ }
   \]
   The proof does **not** use the false `A`-seam orthogonality `<W_{A,sigma},W_{A',sigma'}>=0` (`A!=A'`) exposed by earlier report; it replaces that step by the ANOVA proof of the BOCV lemma. Sharpness `C_*>=1` was already known (`g=c_e c_f` on a collinear adjacent pair gives `R_coh=n'^3` exactly; single-path `He_m(c_e)` gives `(2^m-2)/(2^m-1) n'^3 -> n'^3`).
3. **Checks (`PROVED` finite arithmetic):** `proof_checks.py` -> `proof_checks.log`, **127 PASS / 0 FAIL**, pure stdlib exact `Fraction`. Includes 59 random weighted cylinder families for the lemma, exact equivalence of Gram and cylinder variance ratios, single-path m=2,3 (`2/3,6/7 n'^3`), aligned pair (`R=2n'^2(n'-2)^2/(3n'+10)`), collinear pair `R=n'^3`, bent pair, 3-star, and tightness of the lemma.
4. **Scope.** Non-Wilson product-Gaussian testbed theorem only. Actual 4D SU(2) Wilson all-`g`/all-order `R_coh<=Cn'^3`, common-mode/seam hypotheses, `alpha_D`, M2/SDPI, mass gap, and Clay remain `OPEN`.

## 1. Exact Gram-to-variance dictionary

Fix a coarse Hermite multi-index `alpha=(m_e)_{e in S}`, support `S`, `alpha! = prod_e m_e!`, `mu_e=2^{-m_e} in (0,1/2]`, `mu_A=prod_{e in A}mu_e`. For a cube anchor `x`, let `A_x = C(x) cap S` be the paths cut by `V'_x`, `sigma_x in {+,-}^{A_x}` the cut signs, and let `N(A,sigma)=#{x: (A_x,sigma_x)=(A,sigma)}` (anchors where some `e in S` is fully inside `V'_x`, or `A_x=empty`, give `w_x=0` and are omitted). The exact cross-`A` Gram from earlier report is
\[
\langle W_{A,\sigma},W_{A',\sigma'}\rangle
=\alpha!\,\mu_A\mu_{A'}\Big(\mathbf 1_{\sigma=\sigma'\text{ on }A\cap A'}/\mu_{A\cap A'}-1\Big)
=\alpha!\big(\mu_{A\cup A'}\mathbf 1_{\rm agree}-\mu_A\mu_{A'}\big).
\tag{1}
\]
Introduce independent coordinates `B_e in {+,-,0}` for `e in S` with `P(B_e=+)=P(B_e=-)=mu_e`, `P(B_e=0)=1-2mu_e>=0`. For each nonempty partially signed state `s=(A,sigma)` let `X_s=prod_{e in A}1_{B_e=sigma_e}`. Then
\[
E X_s=\mu_A,\qquad \operatorname{Cov}(X_s,X_t)=\mu_{A\cup B}\mathbf 1_{\rm agree}-\mu_A\mu_B,\qquad
\operatorname{Var}(X_s)=\mu_A(1-\mu_A),
\tag{2}
\]
so (1) gives `N` and `D` of `R_coh(He_alpha)=||sum_x W_x||^2 / sum_x ||W_x||^2` as exact variance/diagonal sums:
\[
\alpha!\,R_{\rm coh}(He_\alpha)
=\frac{\operatorname{Var}\big(\sum_s N(A,\sigma)X_{A,\sigma}\big)}
       {\sum_s N(A,\sigma)\operatorname{Var}(X_{A,\sigma})}.
\tag{3}
\]
For every fixed `(e,tau)` (`e in S`, `tau in {+,-}`), each path `e` has exactly `n'^3` cube anchors cutting it with prescribed sign `tau` on a no-wrap legal 4D torus (`n'` cube side); hence
\[
L_{(e,\tau)}:=\sum_{s:\,e\in A_s,\ s_e=\tau} N(A_s,\sigma_s)\le M:=n'^3.
\tag{4}
\]

## 2. Bounded-Occurrence Cylinder Variance Lemma (`PROVED`)

**Lemma.** Let `(B_e)` be independent finite-state coordinates with laws `p_{e,b}=P(B_e=b)`. For nonempty finite atom sets `A_s` and assignments `s_e` with `p_{e,s_e}>0`, set `X_s=prod_{e in A_s}1_{B_e=s_e}`. Let `x_s>=0` satisfy `sum_{s: (e,b) in s} x_s <= M` for every atom `(e,b)`. Then
\[
\operatorname{Var}(S)\le M\sum_s x_s\operatorname{Var}(X_s),\qquad S:=\sum_s x_s X_s.
\tag{5}
\]

**Proof.** Write `Z_{e,b}=1_{B_e=b}-p_{e,b}` and `Z_{T,\tau}=prod_{e in T}Z_{e,\tau_e}`. The functions `Z_{T,\tau}` for `T subseteq [k]`, `tau in values^T` form an orthogonal ANOVA basis (product coordinates), with `Z_{empty}=1`. Expand
\[
X_s=\prod_{e\in A_s}(p_{e,s_e}+Z_{e,s_e}),\qquad
S=\sum_{\emptyset\ne T}\sum_{\tau} c_{T,\tau}Z_{T,\tau}+\text{const},
\]
where, since `x_s>=0,p>=0`,
\[
c_{T,\tau}=\sum_{\substack{s:\,T\subseteq A_s\\ s|_T=\tau}} x_s\prod_{e\in A_s\setminus T}p_{e,s_e}\ge0.
\tag{6}
\]
ANOVA orthogonality gives `Var(S)=sum_{T!=empty} ||f_T||^2` with `f_T=sum_tau c_{T,tau}Z_{T,tau}`, so `Var_T(S):=||f_T||^2` is the variance contribution of `T`. For one coordinate,
\[
\langle Z_{e,b},Z_{e,b}\rangle=p_{e,b}(1-p_{e,b})>0,\qquad
\langle Z_{e,b},Z_{e,b'}\rangle=-p_{e,b}p_{e,b'}<0\quad(b\ne b').
\tag{7}
\]
Hence for `tau!=tau'`, the product `prod_{e in T}<Z_{e,tau_e},Z_{e,tau'_e}>` is a product of nonnegative factors and at least one strictly negative factor, so it is `<=0`. Because all `c_{T,tau}>=0`,
\[
\operatorname{Var}_T(S)\le\Big(\prod_{e\in T}p_{e,\tau_e}(1-p_{e,\tau_e})\Big)\sum_\tau c_{T,\tau}^2.
\tag{8}
\]
Fix `(T,tau)` and let `C_{T,tau}={s: T subseteq A_s, s|_T=tau}`. Every `s in C_{T,tau}` contains the atom `(e_0,tau_{e_0})` for any chosen `e_0 in T` (as `T` nonempty), so `sum_{s in C} x_s <= M`. Put `a_s:=prod_{e in A_s\T}p_{e,s_e} in [0,1]`. Cauchy-Schwarz/Jensen gives
\[
c_{T,\tau}^2=\Big(\sum_{s\in C}x_s a_s\Big)^2
\le\Big(\sum_{s\in C}x_s\Big)\Big(\sum_{s\in C}x_s a_s^2\Big)
\le M\sum_{s\in C}x_s a_s^2.
\tag{9}
\]
On the other hand, for a single cylinder event the diagonal ANOVA decomposition is exact:
\[
\operatorname{Var}(X_s)=p_{A_s}(1-p_{A_s})
=\sum_{\emptyset\ne T\subseteq A_s}\Big(\prod_{e\in A_s\setminus T}p_{e,s_e}^2\Big)\Big(\prod_{e\in T}p_{e,s_e}(1-p_{e,s_e})\Big).
\tag{10}
\]
Combining (8)-(10) and summing over nonempty `T` yields (5). ∎

**Remarks.** (i) The lemma is tight: two identical copies of a single event (`x_1=x_2=1`, `M=2`) give `Var(2X)=4Var(X)=M*2Var(X)`. (ii) No lower bound on `p` or restriction `p<=1/2` is used; the one-point-per-coordinate cylinder structure and bounded atom occurrence are sufficient. (iii) The earlier report/earlier report occurrence-lemma experiments are consistent with this proof.

## 3. Repair of the product-Gaussian coherence theorem (`PROVED`)

Apply the Lemma with `x_s=N(A_s,sigma_s)` and `M=n'^3` via (4). Equation (3) gives `R_coh(He_alpha)<=n'^3` for every `alpha`. Distinct `alpha` are orthogonal in fine `L^2` (each `W_x(He_alpha)` has homogeneous per-edge Hermite degree `alpha_e`), so both numerator and denominator split as nonnegative sums over `alpha`; hence for every finite superposition and, by continuity of the two quadratic forms, every mean-zero `g in L^2(mu^c)`,
\[
R_{\rm coh}(g)\le n'^3.
\tag{11}
\]
Sharpness: the collinear adjacent two-path first-chaos `g=c_e c_f` gives exact `R_coh=n'^3` (`proof_checks.log`); single-path `He_m(c_e)` gives `2n'^3(2^{m-1}-1)/(2^m-1) -> n'^3`. Therefore `C_*^{prodG}=1` exactly. This replaces the invalid `A`-orthogonality argument (earlier report eq. (1.2) cross-`A` step; earlier report §2.4) and closes earlier report's `OPEN` bracket `1<=C_*<=2`. The exact cross-`A` formula and finite checks of earlier report remain valid.

## 4. Files, reproducibility, status ledger

- `the working archive report/REPORT.md` - this report.
- `the working archive report/proof_checks.py` -> `proof_checks.log` - **127 PASS / 0 FAIL** (exact `Fraction`, pure stdlib; deterministic). Run `python3 proof_checks.py`.
- Supporting exploratory scripts in `the working archive report/`: `abstract_search.py`, `vertex_search.py`, `sym_search.py`, `occur_search.py`, `hill_occur.py`, `k2_brute.py`, `hill_occur` logs; none is needed for the proof.

| Claim | Label |
|---|---|
| Bounded-Occurrence Cylinder Variance Lemma (5) | `PROVED` |
| 4D product-Gaussian testbed all-`g`/all-chaos `R_coh<=n'^3`; sharp `C_*^{prodG}=1` | `PROVED` (non-Wilson testbed theorem) |
| earlier report/earlier report `A`-seam orthogonality false; proof gap repaired by BOCV | `COUNTEREXAMPLE` audit + `PROVED` repair |
| earlier report `C_* in [1,2]` OPEN status | superseded/resolved: `C_*=1` |
| Actual 4D SU(2) Wilson `R_coh<=Cn'^3`, `(W)`, `(SO)/(CM)`, `alpha_D`, M2/SDPI, mass gap, Clay | `OPEN` |

**Credits.** Internal only: earlier report/earlier report (setup, sharp examples, original gap), earlier report (cross-`A` Gram formula and proof-gap audit), earlier report/earlier report (occurrence/variance explorations), earlier report/earlier report synthesis. No external files copied; no new external input used; all code written here is pure Python stdlib.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
