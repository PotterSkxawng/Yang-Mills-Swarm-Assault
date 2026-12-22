# TWIST_FVC_BRIDGE - Exact twist-RG budget for the FVC/twist-moment criterion, sharp thresholds, and RG-estimate obstruction

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`. “PROVED” means a complete finite-dimensional/finite-lattice statement under the displayed hypotheses; it is not a proof of 4D Yang-Mills or Smith E.

---

## 0. Verdict at a glance

1. **Exact moment propagation (`PROVED`).** On each transverse torus \(i\), if a twist-RG step (or composite of steps) has the `TWIST_RG` normalized budget
   \[
   \eta_i:=\frac{\lambda_i(n)+n E_{1,i}}{Z_i^f(bn)}
   \]
   and `C-RG` holds, then the sector weights \(\pi_{i,\chi}\) and twist moments
   \[
   R_{1,i}:=\frac18\sum_k r_i(k)=\pi_{i,0},\qquad R_{2,i}:=\frac18\sum_k r_i(k)^2=\sum_\chi\pi_{i,\chi}^2
   \]
   obey
   \[
   |\pi^f_{i,\chi}-\pi^c_{i,\chi}|\le2\eta_i,\qquad
   |R^f_{1,i}-R^c_{1,i}|\le2\eta_i,\qquad |R^f_{2,i}-R^c_{2,i}|\le4\eta_i .
   \tag{0.1}
   \]
   These are sharp to first order; the exact joint feasible set is kept in Theorem 3.1 below.

2. **Sharp twist-RG / FVC-moment theorem (`PROVED-CONDITIONAL` on `C-RG`, `D-RG` and fine effective-multiplicity bounds).** With the exact `E_WILSON_LOOPS_ROUND2` criterion \(e^{-b_i^f}=R_{1,i}^{f\,2}/m_{i,0}^f+(R_{2,i}^f-R_{1,i}^{f\,2})/m_{i,f}^f\), let \(m_{i,0}^f\le M_{i,0}\), \(m_{i,f}^f\le M_{i,f}\) be the FVC output and define
   \[
   \Phi_i(\eta_i;M):=\min_{\pi\in\mathcal F_i(\eta_i)}
   \left\{\frac{\pi_0^2}{M_{i,0}}+\frac{1}{M_{i,f}}\sum_{\chi\ne0}\pi_\chi^2\right\},
   \tag{0.2}
   \]
   where \(\mathcal F_i(\eta_i)\) is any proved feasible set of fine sector probabilities (explicit versions in §2-3). Then \(b_i^f\le-\log\Phi_i\), and **Smith E is certified if**
   \[
   \sum_{i=0}^3 w_i\,[-\log\Phi_i(\eta_i;M)]\le\frac{2}{137},\qquad (w_0,w_1,w_2,w_3)=(8,4,2,1),\ \textstyle\sum_iw_i=15.
   \tag{0.3}
   \]
   The theorem is sharp as a finite-matrix statement in the rank-one zero-flux benchmark below, which is attained by an explicit equivariant compression with \(E_1=0\).

3. **Exact budget in the ideal coarse-zero-flux / rank-one FVC case (`PROVED` equation; roots `NUMERICAL`).** If coarse twists are trivial (\(r_i^c(k)=1\) for all \(k,i\)) and fine effective multiplicities are \(m_{i,0}^f=m_{i,f}^f=1\) (rank-one FVC), then the charge-sector leakage argument of Lemma 2.2 gives fine flux weight \(\sum_{\chi\ne0}\pi_{i,\chi}\le\eta_i\), and
   \[
   \Phi_i(\eta)=\min_{0\le t\le\eta}\{(1-t)^2+t^2/7\}=(1-\eta)^2+\frac{\eta^2}{7}.
   \tag{0.4}
   \]
   The **uniform four-torus Smith-E budget** is the root of
   \[
   15\left[-\log\!\left((1-\eta)^2+\frac{\eta^2}{7}\right)\right]=\frac{2}{137}:
   \qquad
   \boxed{\ \eta_*=0.00048651654078147958\ldots\ }
   \tag{0.5}
   \]
   For comparison: torus \(0\) alone (weight \(8\), necessary-level margin \(1/548\)) has root \(\eta_{*,0}=0.00091205211213305309\ldots\); using only the printed normalized bound \(|\pi_f-\pi_{c}|_\infty\le2\eta\) (without the sharper charge-sector leakage bound) gives the conservative uniform root \(0.00024325827039073979\ldots\); the rank-free FVC trace route (§3.4) gives \(\eta_{\rm FVC}=1-e^{-1/2055}=0.00048649962552746792\ldots\), only \(1.7\times10^{-8}\) below (0.5). All four numbers are roots of proved monotone equations computed by bisection in `checks.out` §3.

4. **Multiplicity is an essential part of the budget - twist information alone never certifies E (`COUNTEREXAMPLE`).** Even with exact twist ratios \(r^c=r^f=1\) and an exact compression \(E_1=\lambda=0\) (\(\eta=0\)), a neutral sector with vacuum \(1\) plus \(M=10\) equal eigenvalues \(\rho=e^{-7}\) has
   \[
   b_0=2\log(1+10\rho)-\log(1+10\rho^2)=0.0181466733\ldots>\frac1{548},\qquad
   D\ge8b_0=0.145173386\ldots>\frac{2}{137}.
   \tag{0.6}
   \]
   No \(\eta>0\) (or \(\eta=0\)) budget based on coarse twist ratios alone can certify E; a neutral trace/second-time or effective-multiplicity input is indispensable. Concretely, with uniform fine effective-multiplicity bound \(M_{i,0}=M_{i,f}=M\), the uniform budget \(0.4865165\times10^{-3}\) falls to \(0.2366565\times10^{-3}\) at \(M=1.0005\), \(0.0368198\times10^{-3}\) at \(M=1.0009\), and to zero at \(M_{\max}=e^{2/2055}=1.0009737098\ldots\). Thus FVC must bound effective multiplicities to \(\sim10^{-4}\)-\(10^{-3}\) (or bound the total trace and second trace directly).

5. **No existing RG estimate supplies this budget.** The required normalized trace-norm intertwining/leakage budget is
   \[
   \boxed{\ \eta\ \lesssim\ 2.4\times10^{-4}\ \text{(robust p-bound)}\quad\text{to}\quad 4.87\times10^{-4}\ \text{(ideal rank-one/coarse-trivial FVC)}\ }
   \tag{0.7}
   \]
   (and smaller once the coarse model has nonzero defect or \(M>1\); zero once coarse twist moments sit at their E-necessary boundary). Summary of the named estimates:
   - **Strong coupling:** supplies a fixed-\(\beta\) landing zone (\(\beta<\beta_c=0.001836866\ldots\) in `EF_ENDPOINT_RG`; windows up to \(\beta\lesssim0.348\) elsewhere) and at \(\beta=0\) the exact rank-one endpoint \(\eta=0\); no estimate of \(E_1\) or \(\lambda\) and no continuation to Smith's \(\beta_N(h)\ge e^{20}/2=2.4258\times10^8\) (ratio \(1.32\times10^{11}\) to \(\beta_c\), \(6.97\times10^8\) to \(0.348\)). `QUOTE`/`PROVED` obstruction.
   - **EF / EF_ENDPOINT_RG (Rounds 1-2):** supplies the strong-coupling EF floor \(\kappa=t_*(\beta)=\log(\beta_c/\beta)\); for the actual straight-path block map the RG-3 one-step transfer is certified only at \(\beta=0\), with no positive \(\beta>\beta_c\) and no volume-uniform \(E_T\) estimate (`EF_ENDPOINT_RG_ROUND2` §0.4). It does not bound \(\eta\). `PROOF SKETCH WITH GAPS`/`OPEN`.
   - **Referee / \(\Omega\):** `REFEREE_NEW_RESULTS` re-verifies the twist/FVC constants and records the universal MAC bound, but contains no block-map intertwining or leakage estimate. The density-ratio constant \(\Omega=\log(\max\rho/\min\rho)\) in v7 Prop. 115 gives one-torus split constants of order \(e^{2\Omega},(L/n)^4\), is not volume-uniform and is not a transfer trace-norm bound (`H1_PROBE` §Prop. 115, `BALABAN_BRIDGE` §3.3). Neither supplies \(\eta\).
   - **Balaban (L9/L10):** L9/LF2 Theorem 1 is a finite-torus action-cost/localisation UV estimate conditional on \(g_k\le\gamma\); it stops \(O(5\times10^8\)-\(1.2\times10^9)\) blockings short of the physical box, gives no transfer trace/Perron/twist intertwining, and L10 remains `OPEN` (`BALABAN_BRIDGE`, `E_RG_ROUND2`, `SMITH_RG_CLOSURE_ROUND2`). It cannot supply \(\eta\).

   **Verdict:** the twist-RG/FVC bridge is a sharp conditional theorem; no existing RG estimate discharges its budget. The remaining input is the weak-coupling crossover/IR estimate of \(\lambda+nE_1\) (and of the FVC multiplicity/trace data), **OPEN**.

---

## 1. Frozen notation and quoted inputs

### 1.1 Twist-RG controls (`QUOTE` `TWIST_RG` §1, §4, §6)

Work on one transverse spatial torus \(T_i\) (the index \(i\) is suppressed where no confusion arises); \(K=Z(G)^3\), \(|K|=8\) for SU(2), characters \(\chi\in\widehat K\), trivial character \(0\). Let \(J:\mathcal H_c\to\mathcal H_f\) be the isometric pullback, \(P=JJ^*\), \(T_f,T_c\) positive contractions commuting with the centre twists, \(E_1:=\|T_f^bJ-JT_c\|_1\), \(E_\infty:=\|T_f^bJ-JT_c\|_\infty\), and
\[
\lambda_\chi(n):=\operatorname{Tr}\!\bigl(\Pi_\chi^fT_f^{bn}(I-P)\bigr)\ge0,\quad
\lambda(n):=\sum_\chi\lambda_\chi(n),\quad
\lambda(n)+nE_1=\eta_iZ_f^f(bn).
\tag{1.1}
\]
Here \(b\) is the block factor; spatially-only blocking at fixed time spacing is the case \(b=1\). The quoted exact theorem (`TWIST_RG` Theorem 4.1, (4.2)-(4.5)) gives, for every \(\chi\) and twist \(k\),
\[
|a_\chi^f(bn)-a_\chi^c(n)|\le\lambda_\chi(n)+nE_1,\qquad
|Z_f(bn)-Z_c(n)|\le\lambda(n)+nE_1,
\tag{1.2}
\]
\[
|r_{bn}^f(k)-r_n^c(k)|\le\frac{2\lambda(n)+(|K|+1)nE_1}{Z_f(bn)}\le9\eta_i\quad(\mathrm{SU}(2)),
\tag{1.3}
\]
\[
|a_\chi^f/Z_f-a_\chi^c/Z_c|\le2\eta_i,\qquad
|p_\chi^f-p_\chi^c|\le2\eta_i\quad(p_\chi:=a_\chi/Z).
\tag{1.4}
\]
For \(n\) coarse steps and \(b\) fine steps per coarse step, `TWIST_RG` (6.3) defines the composite normalized budget \(\eta_N=(\lambda_N+n\sum_rE_{1,r})/Z_f(bn)\); the same inequalities hold with this \(\eta_N\). In the application to actual Wilson transfer matrices, \(T_f,T_c\) are positive, trace class for relevant times, with simple top eigenvalue \(1\) in the trivial sector; hence
\[
a_0^f=Z_fp_0^f\ge1,\qquad a_0^c=Z_cp_0^c\ge1.
\tag{1.5}
\]
Equation (1.5) and the charge-sector decomposition of the leakage are what sharpen the budget in §2-3; they are consequences of positivity and `C-RG`, not additional assumptions.

### 1.2 Exact twist-moment / multiplicity criterion (`QUOTE` `E_WILSON_LOOPS_ROUND2` §1)

For one torus at a matched time (fine transfer \(T_f^{bn}\) on the fine torus, coarse transfer \(T_c^n\) on the coarse torus; the superscript on \(T\) is suppressed), write \(A=T^nP_0\) - i.e. \(A=T_f^{bn}P_0\) on the fine side in Theorem 3.1 - and define
\[
z_\chi:=\operatorname{Tr}(\Pi_\chi A)=\sum_j\lambda_{\chi,j}^n,\qquad
z_\chi^{(2)}:=\operatorname{Tr}(\Pi_\chi A^2)=\sum_j\lambda_{\chi,j}^{2n},
\]
\[
Z:=\sum_\chi z_\chi,\quad Z^{(2)}:=\sum_\chi z_\chi^{(2)},\quad
\pi_\chi:=\frac{z_\chi}{Z},\quad
m_\chi:=\frac{z_\chi^2}{z_\chi^{(2)}}\ \ (\ge1\text{ by Cauchy--Schwarz}),
\]
\[
R_1:=\frac18\sum_k r(k)=\pi_0,\qquad
R_2:=\frac18\sum_k r(k)^2=\sum_\chi\pi_\chi^2,\qquad
s_f:=R_2-R_1^2=\sum_{\chi\ne0}\pi_\chi^2,
\]
\[
m_0:=m_{\chi=0}=\frac{(1+\theta_0(n))^2}{1+\theta_0(2n)},\qquad
m_f:=\frac{s_f}{\sum_{\chi\ne0}\pi_\chi^2/m_\chi}.
\]
Then **exactly** (`QUOTE` (1.5))
\[
\boxed{\ e^{-b}=\frac{Z^{(2)}}{Z^2}=\frac{R_1^2}{m_0}+\frac{R_2-R_1^2}{m_f}\ }
\tag{1.6}
\]
and Smith E is equivalent to \(\sum_iw_ib_i\le2/137\) (`QUOTE` (1.6)). Two consequences used below:
\[
m_{i,0}\le M_{i,0},\ m_{i,f}\le M_{i,f}
\quad\Longrightarrow\quad
b_i\le-\log\!\left(\frac{R_{1,i}^2}{M_{i,0}}+\frac{R_{2,i}-R_{1,i}^2}{M_{i,f}}\right)
\tag{1.7}
\]
(`QUOTE` (1.12)); and the rank-free FVC trace bound
\[
b_i\le2\log Z_i=2\log(1+\theta_i(n)),\qquad
\sum_iw_i\log(1+\theta_i(n))\le\frac1{137}\ \Longrightarrow\ E
\tag{1.8}
\]
(`QUOTE` (2.4) and `FVC_THEOREM` Theorem 2.1). Also \(r(k)\in(0,1]\) for actual Wilson transfer matrices (`QUOTE` `TWIST_RG` Lemma 4.39), so \(\pi_\chi\ge0\) and \(\sum_\chi\pi_\chi=1\).

### 1.3 What FVC supplies to (1.7)

`QUOTE`/`PROVED` (`E_WILSON_LOOPS_ROUND2` §1.1, §2.2; `ZERO_FLUX_TRACE` Theorem 2.3; `FVC_THEOREM` §1-2):
- A neutral thermal/gap bound \(\theta_{0,i}(n)\le\Theta_{0,i}\) gives \(M_{i,0}=(1+\Theta_{0,i})^2\) because \(m_{i,0}=(1+\theta_0(n))^2/(1+\theta_0(2n))\le(1+\theta_0(n))^2\).
- A bound \(N_{f,i}\) on the total number of nonzero-flux states at time \(n\) (the multiplicity input in `ZERO_FLUX_TRACE` (F-bound)) gives \(m_{i,f}\le N_{f,i}\) by Cauchy-Schwarz on the flux block; if no rank bound is available set \(M_{i,f}=\infty\), drop the flux term, and (1.7) reduces to (1.8).
- A twist-ratio lower bound can also be used as a flux-suppression  (`FVC_THEOREM` §2 twist version); it provides no neutral-multiplicity control and therefore cannot replace \(M_{i,0}\) in (1.7).

For SU(2), \(w=(8,4,2,1)\), \(D_*:=2/137=0.0145985401459854\ldots\), \(D_*/15=2/2055=0.0009732360\ldots\), and the sharp E-necessary constants are \(q_*=0.000913242517134\ldots\), \(r_{\min}=(1-q_*)/(1+q_*)=0.9981751814676\ldots\) (`QUOTE` `E_WILSON_LOOPS_ROUND2` Appendix A; rechecked in `checks.out` §0).

---

## 2. Exact propagation lemmas

### 2.1 Lemma 2.1 (moment bounds) - `PROVED`

Under (1.3)-(1.4), with \(\Delta R_a:=R_a^f(bn)-R_a^c(n)\),
\[
|\Delta R_1|\le2\eta,\qquad |\Delta R_2|\le4\eta .
\tag{2.1}
\]
*Proof.* \(R_1=\pi_0\), so \(|\Delta R_1|=|\pi_0^f-\pi_0^c|\le2\eta\) by (1.4). For \(R_2=\sum_\chi\pi_\chi^2\),
\[
R_2^f-R_2^c=\sum_\chi(\pi_\chi^f-\pi_\chi^c)(\pi_\chi^f+\pi_\chi^c),
\]
so with \(\delta_\chi:=\pi_\chi^f-\pi_\chi^c\),
\[
|\Delta R_2|\le\sum_\chi|\delta_\chi|(\pi_\chi^f+\pi_\chi^c)
\le(2\eta)\sum_\chi(\pi_\chi^f+\pi_\chi^c)
=(2\eta)\cdot2=4\eta.\ \square
\]
The constant \(4\) is first-order sharp: for \(\pi^c=\delta_0\), \(\pi^f=(\pi^f_0,\tau/7,\ldots,\tau/7)\) with \(\tau=2\eta\), \(|\Delta R_2|=4\eta-\frac{32}{7}\eta^2\). The exact joint constraints are retained in Theorem 3.1.

### 2.2 Lemma 2.2 (charged-leakage bound for coarse zero flux) - `PROVED`

Assume the coarse twist ratios are trivial on torus \(i\): \(r_i^c(k)=1\) for all \(k\) (equivalently \(a_\chi^c=0\) for \(\chi\ne0\)). Then the fine nonzero-flux trace satisfies
\[
A_{\rm flux}^f:=\operatorname{Tr}\!\bigl((1-\Pi_0^f)T_f^{bn}\bigr)\le\lambda(n)+nE_1=\eta_iZ_f^f(bn),
\qquad\text{i.e.}\qquad
\pi_{\rm flux}^f:=\sum_{\chi\ne0}\pi_\chi^f\le\eta_i.
\tag{2.2}
\]
*Proof.* Let \(\Pi_{\rm flux}^f=1-\Pi_0^f\). Since \(J\Pi_0^c=\Pi_0^fJ\), \(JT_c^nJ^*\) has zero flux trace (coarse zero flux and \(T_c\) positive commuting with twists: \(\operatorname{Tr}(\Pi_\chi^cT_c^n)=0\) for \(\chi\ne0\)). Using the algebraic identity \(T_f^{bn}-JT_c^nJ^*=T_f^{bn}(I-P)+(T_f^{bn}J-JT_c^n)J^*\),
\[
A_{\rm flux}^f
=\underbrace{\operatorname{Tr}\!\bigl(\Pi_{\rm flux}^fT_f^{bn}(I-P)\bigr)}_{\ge0,\ \le\lambda(n)}
+\underbrace{\operatorname{Tr}\!\bigl(\Pi_{\rm flux}^f(T_f^{bn}J-JT_c^n)J^*\bigr)}_{\le\|(T_f^{bn}J-JT_c^n)J^*\|_1\le nE_1}.
\]
The first term is nonnegative because it is the trace of the product of positive operators \(\Pi_{\rm flux}^fT_f^{bn}(I-P)\ge0\) (equivalently \(T_f^{bn/2}\Pi_{\rm flux}^f(I-P)T_f^{bn/2}\ge0\)), and is at most \(\operatorname{Tr}(T_f^{bn}(I-P))=\lambda(n)\). The second has modulus at most \(nE_1\). Divide by \(Z_f\). \(\square\)

In particular, when \(nE_1=0\) and \(\lambda/Z_f=\eta\), the flux weight is at most \(\eta\), not \(2\eta\); this is the sharpening over (1.4) exploited below. (For a general coarse nonzero flux, (1.4) remains the safe bound; the general theorem keeps the full feasible set.)

### 2.3 The certified defect bound - `PROVED`

Let \(\mathcal F_i(\eta_i)\subset\{\pi\in[0,1]^8:\sum_\chi\pi_\chi=1\}\) be any set containing all fine sector-probability vectors compatible with the quoted `TWIST_RG` identities and positivity at budget \(\eta_i\). Examples:
\[
\mathcal F_i^{\rm norm}(\eta_i):=
\bigl\{\pi:\ |\pi_\chi-\pi^c_\chi|\le2\eta_i\ \forall\chi,\
|\textstyle\sum_\chi\chi(k)\pi_\chi-r_i^c(k)|\le9\eta_i\ \forall k\ne0\bigr\},
\tag{2.3}
\]
optionally intersected with \(\pi_0\ge(1-\eta_i)/Z_{i,\max}\) if a coarse total-trace bound \(Z_i^c\le Z_{i,\max}\) is available (from (1.2),(1.5)); and, when \(r_i^c\equiv1\),
\[
\mathcal F_i^{0}(\eta_i):=\{\pi\in\Delta_7:\ \sum_{\chi\ne0}\pi_\chi\le\eta_i\}
\tag{2.4}
\]
is a valid feasible set by Lemma 2.2 (it may be enlarged to include the distribution constraints; (2.4) already gives the exact lower bound needed).

With \(M_{i,0},M_{i,f}\ge1\), define
\[
P_M(\pi):=\frac{\pi_0^2}{M_{i,0}}+\frac{1}{M_{i,f}}\sum_{\chi\ne0}\pi_\chi^2,\qquad
\Phi_i:=\min_{\pi\in\mathcal F_i(\eta_i)}P_M(\pi).
\tag{2.5}
\]
Then every compatible fine transfer operator with \(m_{i,0}^f\le M_{i,0},m_{i,f}^f\le M_{i,f}\) satisfies
\[
e^{-b_i^f}=\frac{\pi_0^2}{m_{i,0}^f}+\frac{\sum_{\chi\ne0}\pi_\chi^2}{m_{i,f}^f}
\ge P_M(\pi^f)\ge\Phi_i,
\quad\text{so}\quad
b_i^f\le-\log\Phi_i.
\tag{2.6}
\]
Consequently (0.3) is a sufficient condition for Smith E; it is an exact equivalent when \(M\) bounds are attained and \(\Phi_i\) is attained on \(\mathcal F_i\). This is pure finite-dimensional algebra from (1.6)-(1.7).

---

## 3. Main theorem and explicit error budgets

### 3.1 Theorem 3.1 (sharp twist-RG × FVC/moment certificate) - `PROVED-CONDITIONAL`

Fix an admissible box (four transverse tori \(T_i\), weights \(w_i=2^{3-i}\)), a block factor \(b\), integer \(n\), and coarse/fine transfer data. Assume:
1. **`C-RG`** (centre-1-form equivariance): (0.1) of `TWIST_RG`, PROVED for straight-path and monotone/polar block maps, an extra hypothesis for Balaban's block average.
2. **`D-RG`:** the quoted `TWIST_RG` inequalities (1.2)-(1.4) hold on each torus with explicit budgets \(\eta_i=(\lambda_i(n)+nE_{1,i})/Z_i^f(bn)\) (or composite \(\eta_N\) for several steps).
3. **FVC/multiplicity:** on each torus, the fine effective multiplicities computed from \(A_i^f=T_f^{bn}P_{0,i}\) and its square satisfy \(m_{i,0}^f\le M_{i,0}\) and \(m_{i,f}^f\le M_{i,f}\), obtained from FVC as in §1.3 (equivalently from the fine trace and second trace at times \(S=bn\) and \(2S\)).

Then with \(\Phi_i\) from (2.5),
\[
\sum_{i=0}^3w_i\,[-\log\Phi_i]\le\frac{2}{137}\quad\Longrightarrow\quad D_N(h;\ell_0)\le\frac{2}{137}\quad\Longrightarrow\quad \text{Smith E (with the other box/quantifier inputs of E)}.
\tag{3.1}
\]
The implication is finite-matrix exact; the only non-algebraic inputs are `C-RG`, `D-RG` and the multiplicity bounds.

*Proof.* Combine (1.6), (1.7), (2.5)-(2.6) and the telescoping identity \(D_N=\sum_iw_ib_i\) (`QUOTE` `ZERO_FLUX_TRACE` Prop. 1.2 / `E_WILSON_LOOPS_ROUND2` §1.1). \(\square\)

### 3.2 Corollary 3.2 (coarse zero flux: closed-form sharp budget) - `PROVED`

Suppose in addition \(r_i^c(k)=1\) for all \(k\) on every torus, so \(\mathcal F_i^0\) of (2.4) applies. With \(t:=\pi_{\rm flux}\), \(\sum_{\chi\ne0}\pi_\chi^2\ge t^2/7\) (equality when the flux mass is spread equally over the seven nonzero sectors), and \(0\le t\le\eta_i\):
\[
\Phi_i^0(\eta_i;M)=\min_{0\le t\le\eta_i}\left\{\frac{(1-t)^2}{M_{i,0}}+\frac{t^2}{7M_{i,f}}\right\}.
\tag{3.2}
\]
For \(M_{i,0},M_{i,f}\ge1\) and \(0\le\eta_i<7/8\), the minimizing \(t\) is \(\min(\eta_i,\,7M_{i,f}/(M_{i,0}+7M_{i,f}))\). In the E-relevant regime \(M_{i,0}\le e^{2/2055}=1.000974\ldots\), the second expression exceeds \(7/9\), so \(t=\eta_i\) and
\[
\Phi_i^0(\eta_i;M)=\frac{(1-\eta_i)^2}{M_{i,0}}+\frac{\eta_i^2}{7M_{i,f}}.
\tag{3.3}
\]
Hence E is certified if
\[
\sum_iw_i\left[-\log\!\left(\frac{(1-\eta_i)^2}{M_{i,0}}+\frac{\eta_i^2}{7M_{i,f}}\right)\right]\le\frac{2}{137}.
\tag{3.4}
\]
If coarse zero flux is not known, use Theorem 3.1 with \(\mathcal F_i^{\rm norm}\), which is weaker because it allows up to \(2\eta_i\) flux weight.

*Proof.* (3.2) follows from Lemma 2.2 and convexity of \(\pi\mapsto\sum_{\chi\ne0}\pi_\chi^2\) at fixed sum \(t\); the minimizer is the equal-spread vector. The boundary/interior comparison is elementary. \(\square\)

### 3.3 Exact numerical budgets (`NUMERICAL` roots of the proved monotone equations)

All values are from `checks.out` §3 (70-digit Decimal bisection; residuals \(<10^{-60}\)).

**(a) Rank-one FVC, coarse zero flux, uniform \(\eta_i=\eta\).** Equation (3.4) with \(M_{i,0}=M_{i,f}=1\) and all four tori:
\[
15\left[-\log\left((1-\eta)^2+\frac{\eta^2}{7}\right)\right]=\frac{2}{137}
\quad\Longrightarrow\quad
\eta_*=0.00048651654078147958\ldots .
\tag{3.5}
\]
Torus \(0\) alone (\(w_0=8\), threshold \(1/548\)): \(\eta_{*,0}=0.00091205211213305309\ldots\). If only the normalized p-bound (1.4) is used, replacing \(t\le\eta\) by \(t\le2\eta\) gives the conservative uniform root \(0.00024325827039073979\ldots\) and torus-0 root \(0.00045602605606652654\ldots\). (The exact optimum of the normalized-p-only relaxation is \((1-2\eta)^2+4\eta^2/7\); it is not sharp for actual positive transfer matrices because Lemma 2.2 is stronger.)

**(b) Effect of effective-multiplicity bounds \(M_{i,0}=M_{i,f}=M\) (coarse zero flux, uniform).** Solving \(15[\log M-\log((1-\eta)^2+\eta^2/7)]=2/137\):

| \(M\) | 1 | 1.0001 | 1.0003 | 1.0005 | 1.0007 | 1.0009 | 1.00097 |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(\eta_*\) | \(4.8651654\times10^{-4}\) | \(4.3653882\times10^{-4}\) | \(3.3659194\times10^{-4}\) | \(2.3665648\times10^{-4}\) | \(1.3673243\times10^{-4}\) | \(3.6819802\times10^{-5}\) | \(1.8530764\times10^{-6}\) |

At \(\eta=0\), E requires \(15\log M\le2/137\), i.e. \(M\le e^{2/2055}=1.0009737097575747\ldots\); for \(M\) above this, no positive budget exists even with exact coarse twists. Mixed examples: \(M_0=1,M_f=10\) gives \(\eta_*=0.0004865013\ldots\) (neutral rank controls); \(M_0=1.0005,M_f=10\) gives \(0.0002366529\ldots\). All entries in `checks.out` §3.

**(c) FVC trace route (rank-free).** If coarse FVC supplies \(\theta_i^c\le\Theta_i\), i.e. \(Z_i^c\le1+\Theta_i\), then (1.2) gives \(Z_i^f\le Z_i^c/(1-\eta_i)\le(1+\Theta_i)/(1-\eta_i)\), hence \(\theta_i^f\le(\Theta_i+\eta_i)/(1-\eta_i)\). By (1.8),
\[
\sum_iw_i\log\frac{1+\Theta_i}{1-\eta_i}\le\frac1{137}\quad\Longrightarrow\quad E.
\tag{3.6}
\]
For \(\Theta_i=0\) and uniform \(\eta\): \(15[-\log(1-\eta)]\le1/137\), i.e. \(\eta\le1-e^{-1/2055}=0.00048649962552746792\ldots\). This is virtually identical to (3.5) (difference \(1.6915\times10^{-8}\)), reflecting that both worst cases tax the four-torus budget by \(30\eta=2/137\) to leading order: (3.5) uses the exact second trace and equal flux spread; (3.6) uses worst-case multiplicity \(M=\infty\) but pays only the total-trace shift.

**(d) Relation to `TWIST_RG` necessary-budget numbers.** `TWIST_RG` §6.2 quotes \(\eta\le2.0276\times10^{-4}\) to transport the necessary \(r_{\min}\) bound on torus \(0\), and \(\eta\le4.5620\times10^{-4}\) to transport the necessary \(p_0\) bound. Those are budgets for *necessary individual twist/zero-flux consequences*, not for the exact E criterion. For coarse zero flux and rank-one fine data, our exact sufficient E budget is \(2.40\times\) larger on all four tori (\(\eta_*=4.8652\times10^{-4}\)) and \(4.50\times\) larger on torus 0 (\(\eta_{*,0}=9.1205\times10^{-4}\)): the worst E configuration spreads flux over all seven sectors (minimizing \(R_2\)), whereas the sharp individual \(r_{\min}\) bound is attained by concentrating flux in one sector (giving a much smaller \(r(k)\)). Conversely, our p-bound-only conservative budget \(2.4326\times10^{-4}\) is comparable to the \(r_{\min}\) budget. The exact criterion therefore genuinely relaxes the necessary-twist budget in the ideal case, while remaining sensitive to any coarse defect margin and to multiplicity.

### 3.4 Multistep and per-step reading - `PROVED-CONDITIONAL`

For a composite of several RG steps with total budget \(\eta_N=(\lambda_N+n\sum_rE_{1,r})/Z_f(bn)\), Theorem 3.1 applies directly with \(\eta_i=\eta_{N,i}\). If there are \(m\) steps with per-step budgets \(\eta^{(r)}\), telescoping (`TWIST_RG` §4.1) replaces \(nE_1\) by the sum; hence a sufficient per-step condition is \(\sum_r\eta^{(r)}\le\eta_*\) (roughly). Along a crossover requiring \(O(10^8\)-\(10^9)\) steps, even a per-step budget \(10^{-6}\) would fail the \(4.9\times10^{-4}\) total unless most steps are controlled far more tightly or errors telescope/cancel (no such cancellation is known). The budget is on the **total** composite normalized trace-norm/leakage error, not merely on exact `C-RG` symmetry.

---

## 4. Sharpness and explicit obstructions

### 4.1 Sharpness of the rank-one zero-flux benchmark - `PROVED` finite-matrix / `COUNTEREXAMPLE` above threshold

Take \(b=1\) (spatially-only blocking; `TWIST_RG` §1.2 allows this comparison), \(\eta\in(0,1)\), \(\rho:=\eta/[7(1-\eta)]\).
- Coarse: \(\mathcal H_c=\mathbb C\), \(T_c=1\), \(C_k^c=1\).
- Fine: \(\mathcal H_f=\mathbb C\oplus\mathbb C^7\) with basis \(e_0,e_1,\ldots,e_7\) (vacuum plus seven nonzero flux sectors),
  \[
  T_f=\operatorname{diag}(1,\rho,\ldots,\rho),\qquad
  C_k^f e_\chi=\chi(k)e_\chi,\qquad
  J e_0^{\rm coarse}=e_0.
  \]
Then \(J\) is an isometry, \(JC_k^c=C_k^fJ\) (`C-RG`), \(T_fJ=JT_c\) so \(E_1=0\), \(P=JJ^*=|e_0\rangle\langle e_0|\), \(\lambda=7\rho\), \(Z_f=1+7\rho\), and
\[
\eta=\frac{\lambda}{Z_f}=\frac{7\rho}{1+7\rho}
\]
exactly. Fine sector weights are \(\pi_0=1-\eta\), \(\pi_\chi=\eta/7\) for \(\chi\ne0\); both transfer operators have rank-one sectors (\(m_0=m_f=1\)), so the exact criterion gives
\[
e^{-b_i^f}=R_2=(1-\eta)^2+\frac{\eta^2}{7},\qquad
b_i^f=-\log\!\left((1-\eta)^2+\frac{\eta^2}{7}\right)=\Phi_i^0(\eta).
\tag{4.1}
\]
All `TWIST_RG` bounds hold: \(|r_f(k)-1|=8\eta/7\le9\eta\), \(|\pi_0-1|=\eta\le2\eta\), flux weight \(\eta\le\eta\) (Lemma 2.2 saturated), \(|a_{\chi}^f-0|=\rho=\lambda_\chi\), and \(|Z_f-Z_c|=7\rho=\eta Z_f=\lambda\). At \(\eta=\eta_*\), \(D=15b_i^f=2/137\); for every \(\eta\in(\eta_*,1)\), \(D>2/137\) while all hypotheses of Corollary 3.2 hold (in particular in a right-neighborhood of \(\eta_*\)). Therefore no uniform budget larger than \(\eta_*\) certifies Smith E from coarse zero-flux twists plus rank-one FVC, and (3.5) is exact in the abstract positive equivariant-compression class. (This is a finite-matrix sharpness example, not a claim about the 4D Wilson transfer matrix.)

### 4.2 Twist-only obstruction - `COUNTEREXAMPLE`

Take \(\mathcal H_c=\mathcal H_f=\mathbb C\oplus\mathbb C^{M_{\rm neut}}\) with **no** flux sectors, \(J=\mathrm{id}\), \(T_c=T_f=\operatorname{diag}(1,\rho,\ldots,\rho)\) (the eigenvalue \(\rho\) repeated \(M_{\rm neut}\) times), and let all \(C_k\) act as the identity (all states in the trivial charge sector). Then every twist ratio is \(r_i^c(k)=r_i^f(k)=1\), `C-RG` is exact, \(E_1=0\), \(P=I\), \(\lambda=0\), \(\eta=0\). Yet for \(n=1\), \(\rho=e^{-7}\), \(M_{\rm neut}=10\),
\[
b_0=2\log(1+10\rho)-\log(1+10\rho^2)=0.0181466733\ldots
>\frac1{548},
\]
and \(D\ge8b_0=0.14517\ldots>2/137\) (exact criterion check: \(m_0=(1+10\rho)^2/(1+10\rho^2)=1.0183123\ldots\), \(e^{-b_0}=1/m_0\)). This is the neutral-multiplicity counterexample C2 of `E_WILSON_LOOPS_ROUND2`, recast as an exact RG pair. It proves that twist ratios alone determine only \(\pi_\chi\), not \(R_2\) or \(b_i\); any budget claim from “coarse twist information” without a neutral trace/second-time or multiplicity bound (or fine FVC trace bound) is false for every \(\eta\ge0\). Adding a rank/effective-multiplicity bound \(M_{i,0},M_{i,f}\) restores Theorem 3.1, with the sharp cost shown in §3.3(b).

### 4.3 What is genuinely needed

The minimal extra data are exactly the two ingredients of (1.6)-(1.7): (i) fine twist ratios/moments (transported from coarse with budget \(\eta_i\) and `C-RG`), and (ii) fine neutral/flux effective-multiplicity bounds (or fine total/second traces) from FVC. Without (ii), E is undecidable from twists; without (i), coarse twist data give no quantitative fine bound unless fine traces are controlled directly. No symmetry or positivity-only argument supplies (ii); this matches `E_WILSON_LOOPS_ROUND2` C2/C3 and `ZERO_FLUX_TRACE` Counterexamples B/C.

---

## 5. Do existing RG estimates supply \(\eta\)?

The required budget (0.7) is a normalized **trace-norm intertwining plus complement-leakage** bound: \(\lambda_i(n)+nE_{1,i}\le\eta_* Z_i^f(bn)\) with \(\eta_*\lesssim4.9\times10^{-4}\) (ideally; \(\lesssim2.4\times10^{-4}\) without the charge-leakage sharpening; smaller with any nonzero coarse defect or \(M>1\)). We checked the named estimate families.

| Source | What it supplies (`QUOTE`/status) | Why it does not supply \(\eta\) |
|---|---|---|
| **Strong coupling** (`ZERO_FLUX_TRACE` §4.2; `E_CLUSTERS`; `EF_ENDPOINT_RG` §0-1) | Fixed-\(\beta\) windows (\(0<\beta<\beta_c=0.0018368663616505\ldots\) with \(\kappa=t_*(\beta)=\log(\beta_c/\beta)\) in `EF_ENDPOINT_RG`; \(\beta_W\le0.348\) One-Cube plaquette blocks, \(<1/12\) SZZ; defect bound \(D_n(\beta)\le224n^4(s/21)e^{-tn}\)); at \(\beta=0\) exact rank-one transfer, \(E_1=\lambda=0\), \(\eta=0\). | Smith trajectory has \(\beta_N(h)\ge e^{20}/2=2.425826\times10^8\): ratio \(1.32\times10^{11}\) to \(\beta_c=0.0018369\), \(6.97\times10^8\) to \(0.348\). Strong-coupling expansions have finite radius/no crossover; the quoted estimates do not bound \(E_1\) or \(\lambda\) even inside the window (except the exact \(\beta=0\) endpoint), and a spacing-uniform lattice gap would force a trivial continuum (`ZERO_FLUX_TRACE` §4.2). Cannot supply a positive weak-coupling \(\eta\). `PROVED` obstruction + `PROOF SKETCH WITH GAPS` for any quantitative strong-coupling \(\eta\). |
| **EF / EF_ENDPOINT_RG Rounds 1-2** (`EF_ENDPOINT_RG` Thm 1-2, RG-1-5; `EF_ENDPOINT_RG_ROUND2` §0) | Strong-coupling endpoint of window EF with rate \(\kappa=t_*(\beta)\) and \(\varepsilon=0\) infinite-volume; abstract RG preservation lemmas RG-1-RG-4 with explicit \(C\)-closeness from \(E_T\); minimal crossover lemma. | These are **correlation-floor** estimates, not transfer trace-norm/twist estimates. For the actual straight-path SU(2) block map, Round 2 certifies the RG-3 one-step transfer only at \(\beta=0\) (where \(E_T=\eta_v=0\)); the naive operator bound is volume-extensive (\(\|M_f-1\|_\infty\le3\beta M^3\)) and gives no \(M\)-uniform positive \(\beta>\beta_c\); Round 2 explicitly states “No positive coupling \(\beta>\beta_c\) is certified by RG transfer.” No estimate of \(E_1\) or \(\lambda\), hence no \(\eta\). `PROOF SKETCH WITH GAPS`/`OPEN`. |
| **Referee / \(\Omega\)** (`REFEREE_NEW_RESULTS`; v7 Prop. 115 as recorded in `H1_PROBE` and `BALABAN_BRIDGE` §3.3) | Hostile referee verifies the twist/FVC constants (`q_*`, \(r_{\min}\), FVC thresholds) and report's universal MAC(2) bound; records no RG error estimate. The density-ratio \(\Omega:=\log(\max\rho/\min\rho)\) (and \(\Omega_f\) in weights) enters the one-torus split bound of v7 Prop. 115: \(C_A=2M/m,\ C_B=(1+2qBv)/(mq)\) with \(v=(M-1)(1-m)\), constants of order \(e^{2\Omega},(L/n)^4\). | The referee file contains only algebraic/constant audits; no \(E_1,\lambda\). The \(\Omega\)-split constants grow with volume/aspect, \(\Omega\) is not bounded uniformly at weak coupling (v7 Remark 123 explicitly leaves intermediate laws/Wilson outside strong coupling open; `BALABAN_BRIDGE` §3.3), and the split inequality is a Dirichlet-form statement, not a twist-sector or transfer trace-norm inequality. Cannot supply \(\eta\). `OPEN`. |
| **Balaban L9/L10 and Smith §4** (`BALABAN_BRIDGE` §0-4; `E_RG_ROUND2` §1-2; `SMITH_RG_CLOSURE_ROUND2` §0-2) | L9/LF2 Thm 1: finite-torus two-sided complete-density/UV-stability bounds conditional on couplings \(g_k\in(0,\gamma]\) (action-cost/localisation weighted); Smith's one-loop/exact-shooting chain gives containment with remainder and reduction of L10 to named readings; L10 literal remains OPEN. | Balaban's induction ends \(O(5.09\times10^8\)-\(1.19\times10^9)\) blockings (for \(h=e^{20}\), \(L=13\) or \(3\)) before the physical scale; bounds are finite-torus, action-cost/localisation, not trace-norm or \(L^\infty\); no transfer trace, Perron projection, neutral/twist sector decomposition, or mixing. Even granting Smith's full (B4) reading and complete-density bound (4.5), the derived defect bound is \(\gtrsim10^{11}c_A\) at \(S\ge2,h\ge e^{20}\), far from \(2/137\) (`BALABAN_BRIDGE` §1.2; `E_RG_ROUND2` §1.3, O4). L9 is phase-blind (compatible with massless 4D compact U(1)); L10 two-loop remainder is unpublished/OPEN. No \(E_1\) or \(\lambda\); cannot supply \(\eta\). `PROVED` obstruction + `OPEN`. |

**Conclusion.** None of the named RG estimates supplies the required normalized budget \(\eta\lesssim4.9\times10^{-4}\) along Smith's weak-coupling trajectory (nor even a positive uniform \(\eta\) for the actual 4D Wilson transfer operators at arbitrary weak coupling). The only exact positive-coupling relation known is the \(\beta=0\) rank-one endpoint. The bridge of Theorem 3.1 is therefore `PROVED-CONDITIONAL`; its hypotheses `C-RG`+`D-RG` (with the explicit \(\eta\) bound) and the FVC multiplicity/trace inputs remain `OPEN` for 4D SU(2) (and for SU(3), where \(|K|=27\) replaces \(7\) by \(26\) in (3.2)-(3.5)). This is a quantitative sharpening of the `TWIST_RG` §6.2-6.3 obstruction, not a proof of E.

---

## 6. Status ledger

| Statement | Status | Witness / reference |
|---|---|---|
| Moment propagation \(\lvert\Delta R_1\rvert\le2\eta,\lvert\Delta R_2\rvert\le4\eta\) | `PROVED` | Lemma 2.1; `checks.out` §1 (2000 random trials) |
| Coarse zero flux \(\Rightarrow\) fine flux weight \(\le\eta\) | `PROVED` | Lemma 2.2 (charge-sector leakage decomposition) |
| Exact twist-RG × FVC/multiplicity certificate | `PROVED-CONDITIONAL` | Theorem 3.1, eq. (3.1) |
| Coarse zero flux exact profile \(\Phi_0\) and thresholds | `PROVED`/`NUMERICAL` | Cor. 3.2; (3.5), §3.3 table; `checks.out` §3 |
| \(\eta_*=4.8651654\times10^{-4}\) all four tori; \(9.1205211\times10^{-4}\) torus 0; \(2.4325827\times10^{-4}\) p-bound; \(4.8649963\times10^{-4}\) FVC trace | `NUMERICAL` roots of `PROVED` monotone equations | `checks.out` §3 |
| Rank-one zero-flux threshold sharp; explicit equivariant compression attaining it | `PROVED` finite-matrix / `COUNTEREXAMPLE` for \(\eta>\eta_*\) | §4.1; `checks.out` §4 |
| Twist-only information never certifies E (even \(\eta=0\), all twists 1) | `COUNTEREXAMPLE` | §4.2; C2 `E_WILSON_LOOPS_ROUND2`; `checks.out` §4 |
| Existing strong-coupling/EF/Referee-\(\Omega\)/Balaban estimates supply \(\eta\) | **No** (`PROVED` obstructions / `OPEN` weak-coupling) | §5 table; scale numbers `checks.out` §5 |
| Unconditional Smith E for actual 4D SU(2) Wilson | **OPEN** | needs weak-coupling `C-RG`+`D-RG`/FVC inputs |

---

## 7. Reproducibility (`checks.py` → `checks.out`)

Run in this directory:
```
python3 checks.py > checks.out
```
Pure Python stdlib (`math`, `random`, `decimal`, `fractions`), ~2 s. Sections:
0. exact Fraction constants, `q_*`, `r_min`, \(D_*=2/137\);
1. 2000 random tests of Lemma 2.1 bounds and the simple Lipschitz corollary;
2. 1000 random positive spectra verifying the exact criterion (1.6), \(b\le2\log Z\), \(m_0\le(1+\theta_0)^2\), \(m_f\le\text{flux rank}\) (errors \(\le10^{-16}\));
3. 70-digit Decimal bisection for every threshold in §3.3 (residuals \(<10^{-60}\)), multiplicity/mixed tables;
4. explicit sharpness construction (sector matrix, \(E_1=0\), \(\lambda/Z_f=\eta\), \(D=2/137\) at \(\eta_*\), \(D>2/137\) above) and neutral-multiplicity obstruction C2;
5. comparison with `TWIST_RG` necessary budgets and scale obstructions (\(\beta_N/\beta_c=1.32\times10^{11}\), \(\beta_N/0.348=6.97\times10^8\), Balaban blockings \(\sim5.09\times10^8\)/\(1.19\times10^9\)).

*No 4D Yang-Mills theorem, Smith E, or existence of the required RG budget for the actual Wilson measure is claimed.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
