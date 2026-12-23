# report (X3 red-team): anisotropic partial-twist budgets, twisted-ratio blindness, and the (P) vs (P_sec) gap

**Slot:** report, Campaign C04 (flux/twist sector thermodynamics and twisted-ratio constraints), Adversarial/Red-Team 3 (X3).

**Labels (strict):** `PROVED` = complete finite-lattice/finite-dimensional algebra or exact theorem proved here in its displayed class; `NUMERICAL` = deterministic floating evaluation; `COUNTEREXAMPLE` = explicit witness in the displayed model class only; `OPEN` = unresolved for actual 4D SU(2) Wilson. No statement below is an actual 4D SU(2) Wilson theorem or counterexample.

---

## 0. Verdict at a glance

1. **Cubic one-axial-twist control is shape-exact, not shape-robust (`PROVED` finite centre-graded algebra; sharp).** On a cubic box the $S_3$ symmetry collapses the eight flux sectors to three Hamming-weight orbits and a single axial twist constraint $d_{100}\le d$ gives the sharp flux budget $p_{\rm flux}\le \frac32 d$ ($K_{\{1\}}=\frac32$). On any non-cubic rectangle with only $S_2$ symmetry (two equal sides), **no single twist orbit controls all flux**: every $K_j$ alone is unbounded, with an explicit invisible flux orbit. The inclusion-minimal bounded twist-orbit sets are exactly five pairs with exact constants $\frac32,\frac32,1,\frac32,\frac32$; the optimal pair $\{K_2,K_3\}$ gives $K=1$ (threshold $r_{\rm req}=1/(1+\delta)=0.999877937138$), while four other pairs only reproduce the cubic $K=\frac32$ threshold $0.999918624759$. All five twist orbits give $K=\frac78$ as in the cubic case. Certified rational primal/dual LP table in §1, `checks.py` §1.

2. **The anisotropy failure is realized at the actual four Smith/FVC torus shapes (`COUNTEREXAMPLE` in the tractable anisotropic free-rotor model).** At the FVC shape $(2,1,1)$, time $T=\frac12$, $\beta_{\rm eff}=0.048$ ($x=(125/12,125/48,125/48)$), the exact free-rotor data give $\log Z=0.147539639\gg c=1/8192$, $p_{\rm flux}=0.137120$, while the long-axis twist ratio $r_{100}=0.999931934159$ exceeds both the cubic one-axial sufficient threshold $r_3(0)=0.999918624759$ and $r_{\rm all}=0.999860499586$. The long-axis twist is blind to the dominant short-axis flux ($r_{010}=0.853464$, $r_{111}=0.744656$). A common-$\beta$ table across the four FVC tori shows the cubic torus passing ($X=1.118\times10^{-5}$ at $\beta=0.020$) while all three anisotropic tori fail ($X=3.86\times10^{-3},4.30\times10^{-2},5.80\times10^{-3}$); these are reduced-model facts, not actual Wilson inputs.

3. **Exact anisotropic free-rotor twisted-ratio closed forms and ordering (`PROVED` in the free Weyl-even rotor).** With $x_j=T L_j^2/(2\beta V)$, $A_j=\theta_3(4x_j)$, $B_j=\theta_2(4x_j)$:
   $Z_e=\frac12\bigl(\prod_j S_{e_j}(x_j)+\mathbf 1_{e=0}\bigr)$ ($S_0=A_j,S_1=B_j$) and
   $$r_k=\frac{\prod_j\bigl(A_j+(-1)^{k_j}B_j\bigr)+1}{\prod_j(A_j+B_j)+1}.$$
   Hence $r_k>0$ and $p_0>p_e$ for every finite shape, and $r_{(111)}$ is the unique minimum twist ratio whenever the $x_j$ are not all modular-degenerate. This separates statistical flux-vacuum dominance $p_0>p_e$ (true at every finite anisotropic shape) from the scalar thermal-threshold ordering $\tau_0<\tau_1<\cdots$ (which fails anisotropically, as audited in report).

4. **(P) does not imply sector-resolved (P_sec) (`COUNTEREXAMPLE` in the cubic-symmetric positive transfer class).** Two cubic-symmetric positive spectra with the same total trace $Z=2$, same $z=0$, same spectrum $\{1,(1/5)^3,(1/10)^4\}$ and same gap have twist-orbit ratios $\bigl(\frac12,\frac25,\frac3{10}\bigr)$ and $\bigl(\frac25,\frac25,\frac35\bigr)$; alternating them along $N$ makes $(P)$ hold identically while sector weights and all twisted ratios oscillate. A strictly positive $2\times2$ Perron-block realization exists. Conversely, Fourier inversion gives $(P_{\rm sec})\iff$ total trace $+$ all twisted ratios converge; under cubic symmetry two twist orbit ratios plus $p_0$ suffice. Strict positivity of twists can degenerate in the limit ($p_0=\frac18+\varepsilon$, $p_{e\ne0}=\frac18-\frac{\varepsilon}{7}$ gives $r_k=\frac{8\varepsilon}{7}\downarrow0$ with $p_0>p_e$ at every finite step); under $X\le c$ the uniform margin $r_{\min}$ prevents this loss.

5. **FVC twist-budget allocation audit (`PROVED` algebra).** In the sufficient twist alternative of the four-torus FVC theorem (FVC Thm. 2.2), the per-torus twist slack $\delta_i$ must satisfy the weighted sum $\sum_i w_i2\log(1+q_i^*)\le 2/137$, $q_i^*=7\delta_i/(8-7\delta_i)$. Setting $\delta_i=D_*/w_i$ (the necessary per-torus slack) is **not** a valid sufficient choice: the weighted sum is $0.102498=7.021\,D_*\gg D_*=2/137$. The correct uniform twist slack is $\eta_*=e^{D_*/30}-1=4.867364\times10^{-4}$, $q^*=\eta_*$, $\delta_{\rm tw}=8q^*/(7(1+q^*))=5.559996\times10^{-4}$, smaller than $D_*/w_0=1.824818\times10^{-3}$ by a factor $3.2820$.

---

## 1. Anisotropic partial-twist orbit LP theorem (`PROVED`)

**Setting.** Let $p_e\ge0$ ($e\in\mathbb F_2^3$) be centre-flux sector probabilities of a positive centre-graded transfer datum, $p_0$ the zero-flux weight, $d_k:=1-r_k=2\sum_{e:k\cdot e=1}p_e$. Let $H\subseteq S_3$ be the residual permutation symmetry of a rectangular spatial torus: $H=S_3$ for the cube ($L_1=L_2=L_3$), $H=S_2$ for a rectangle with exactly two equal sides, $H=\{1\}$ generic. Assume $p_e$ is $H$-invariant. For a union $S$ of twist orbits let
$$K_S^H:=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0,\ H\text{-invariant},\ d_k\le1\ \forall k\in S\Bigr\}$$
(the homogeneous LP ratio). If $z=Z_0-1\le A\le\delta$ and $d_k\le d$ for all $k\in S$, then $(B^\circ)$ holds at that box whenever
$$d\le\frac{\delta-A}{(1+\delta)\,K_S^H},\qquad\text{i.e.}\qquad r_k\ge1-\frac{\delta-A}{(1+\delta)K_S^H}\quad(k\in S).$$
This is the exact shape-refined form of the covering-number theorem (report) and cubic orbit calculus (report/TRACE_TWIST).

**Proof.** Multiplying $d_k=2\sum_{e:k\cdot e=1}p_e$ by nonnegative dual orbit weights $y_k$ with $\sum_{k\in S:k\cdot e=1}y_k\ge1$ for every $e\ne0$ gives $2p_{\rm flux}\le\sum_{k\in S}y_kd_k\le d\sum y_k$, and LP duality makes the minimum equal $K_S^H$. Then $p_{\rm flux}=1-p_0\le K_S^Hd\le(\delta-A)/(1+\delta)$; since $Z=Z_0/(1-p_{\rm flux})$, $z\le A$ gives $\log Z\le\log\bigl((1+\delta)(1+A)/(1+A)\bigr)=\log(1+\delta)=c$. $\square$

**Cubic $S_3$ (3 flux orbits by Hamming weight, 3 twist orbits).** $K_{\{1\}}=\frac32$, $K_{\{1,2\}}=1$, $K_{\{1,3\}}=1$, $K_{\{2,3\}}=\frac54$, $K_{\{1,2,3\}}=\frac78$; single twist weight-2 or weight-3 is unbounded (weight-3 flux is blind to even twists, weight-2 flux is blind to $k=111$). This reproduces the report/TRACE_TWIST constants $K_S=\tau_S/2$.

**Anisotropic $S_2$ (unique axis 1; equal axes 2,3).** Flux orbits:
$O_1=\{100\}$ (size 1), $O_2=\{010,001\}$ (2), $O_3=\{110,101\}$ (2), $O_4=\{011\}$ (1), $O_5=\{111\}$ (1); twist orbits $K_1,\dots,K_5$ identically. The exact incidence rows are
$$\begin{aligned}
d_{100}&=2(Q_1+Q_3+Q_5),&d_{010}=d_{001}&=Q_2+Q_3+2Q_4+2Q_5,\\
d_{110}=d_{101}&=2Q_1+Q_2+Q_3+2Q_4,&d_{011}&=2(Q_2+Q_3),\\
d_{111}&=2(Q_1+Q_2+Q_5),
\end{aligned}$$
with $Q_i$ the total orbit probability. Exact rational vertex enumeration (`Fraction`, `checks.py`) gives:

| twist-orbit set $S$ | $K_S^{S_2}$ | extremal orbit vector $(Q_1,\dots,Q_5)$ at $d=1$ |
|---|---:|---|
| any single $K_1,\dots,K_5$ | $+\infty$ | invisible flux: $K_1\perp O_2,O_4$; $K_2\perp O_1$; $K_3\perp O_5$; $K_4\perp O_1,O_4,O_5$; $K_5\perp O_3,O_4$ |
| $\{K_1,K_2\}$ | $3/2$ | $(1/2,1,0,0,0)$ |
| $\{K_1,K_3\}$ | $3/2$ | $(0,1,0,0,1/2)$ |
| $\{K_2,K_3\}$ | $1$ | $(0,0,1,0,0)$ |
| $\{K_2,K_5\}$ | $3/2$ | $(1/2,0,1,0,0)$ |
| $\{K_3,K_5\}$ | $3/2$ | $(0,0,1,0,1/2)$ |
| all five | $7/8$ | $(1/8,1/4,1/4,1/8,1/8)$ |

The other pairs $\{1,4\},\{1,5\},\{2,4\},\{3,4\},\{4,5\}$ are unbounded. Every triple or larger set contains one of the five bounded pairs, so the five pairs are exactly the inclusion-minimal bounded sets. Sharpness: scaling an extremal by the threshold $d$ gives a positive-sector spectrum with all unobserved $d_k\le2p_{\rm flux}=O(d)$ and hence all unobserved $r_k>0$; strictly positive perturbations attain equality in the limit. Thus the table is sharp inside the positive-twist class, not merely nonnegative-sector.

**Consequence.** On $(2,1,1)$ (unique long axis) or $(2,2,1)$ (unique short axis), the cubic single-axial theorem is false as a statement about partial-twist data; the shape-adaptive threshold is the S2 table. The best pair $\{K_2,K_3\}$ improves the allowed threshold from $0.999918624759$ (cubic single axial / S2 pairs of $K=3/2$) to $1/(1+\delta)=0.999877937138$.

---

## 2. Anisotropic free-rotor twisted ratios, ordering, and long-axis blindness (`PROVED` identities; `COUNTEREXAMPLE` in the reduced model / `NUMERICAL` tables)

**Exact formulas.** For spatial sides $L_1,L_2,L_3$, Euclidean time $T$, volume $V=L_1L_2L_3$, and rotor couplings $x_j=TL_j^2/(2\beta V)$, the Weyl-even anisotropic free-rotor transfer data decompose by parity $m_j=2n_j+e_j$ and global inversion $m\sim-m$. Since the only inversion fixed point $m=0$ lies in $e=0$,
$$Z_0=\frac{A_1A_2A_3+1}{2},\qquad Z_e=\frac12\prod_{j=1}^3 S_{e_j}(x_j)\quad(e\ne0),$$
$$Z=\frac{\theta_3(x_1)\theta_3(x_2)\theta_3(x_3)+1}{2},\qquad \theta_3(x_j)=A_j+B_j,$$
with $A_j=\theta_3(4x_j)$, $B_j=\theta_2(4x_j)$. The twisted ratios are
$$r_k=\frac{\prod_{j=1}^3\bigl(A_j+(-1)^{k_j}B_j\bigr)+1}{\prod_{j=1}^3(A_j+B_j)+1}.$$
This follows because $\sum_e(-1)^{k\cdot e}\prod_jS_{e_j}(x_j)=\prod_j(A_j+(-1)^{k_j}B_j)$ and the fixed $+1$ in $Z_0$ contributes $+1$ to every twist numerator. At $x_j=x=1/(4\beta_{\rm eff})=\frac14$ this reproduces the report sector table $Z=22.773311987327$, $Z_0=3.285028122798$, sector traces $(3.285028123,2.78445198,2.78445198,2.783875957,\dots)$, and twist ratios $r_1=0.0220566992$, $r_2=0.0219555346$, $r_3=0.0219555241$ to $<10^{-11}$.

**Positivity and twist ordering (`PROVED`).** Since $A_j>B_j>0$, every $r_k>0$, every sector weight is strictly positive, and $p_0>p_e$ for every $e\ne0$ at every finite anisotropic shape. Writing $C=A_1A_2A_3$, $D=\prod_j(1+B_j/A_j)$, $\rho_j=(A_j-B_j)/(A_j+B_j)\in(0,1)$,
$$r_k=\frac{CD\prod_{j\in\operatorname{supp}k}\rho_j+1}{CD+1}.$$
Hence adding coordinates to $k$ strictly decreases the numerator; $r_{(111)}$ is the unique minimizer unless all $\rho_j=1$ to numerical precision. Anisotropy changes twist magnitudes and flux-orbit ordering but not the free-rotor worst twist class. This also shows why "zero-flux vacuum is cheapest" must be read statistically ($p_0>p_e$, true) versus thermally ($\tau_0<\tau_1<\cdots$, false under anisotropy; report).

**Long-axis twist blindness (`PROVED` asymptotically; exact finite counterexample).** As $x_1\to\infty$ with $x_2,x_3$ fixed,
$$r_{100}=\frac{(A_1-B_1)\theta_3(x_2)\theta_3(x_3)+1}{(A_1+B_1)\theta_3(x_2)\theta_3(x_3)+1}\longrightarrow1,\qquad 1-r_{100}\sim\frac{4e^{-x_1}\theta_3(x_2)\theta_3(x_3)}{\theta_3(x_2)\theta_3(x_3)+1},$$
because $A_1-B_1\sim1-2e^{-x_1}$, $A_1+B_1\sim1+2e^{-x_1}$, while the short-axis flux remains $\Theta(1)$ or larger. At the FVC shape $(2,1,1)$, $T=\frac12$, $\beta_{\rm eff}=0.048$, $x=(125/12,125/48,125/48)$:
$$\log Z=0.147539639\gg c,\quad p_{\rm flux}=0.137120,\quad r_{100}=0.999931934159>r_3(0)=0.999918624759>r_{\rm all},$$
while $r_{010}=r_{001}=0.853464$, $r_{111}=0.744656$. Thus the cubic single-axial sufficient bound passes while the box is far above threshold; the shape-refined S2 LP applies instead. At extreme aspect $(10,1,1)$, $T=\frac12$, $\beta=0.25$ ($x=(10,0.1,0.1)$): $\log Z=2.785591$, $p_{\rm flux}=0.726887$, $r_{100}=0.999824018>r_{\min}$ while $r_{111}=0.030846$.

**The four FVC torus shapes (`NUMERICAL`, certified in `checks.log`).** With $T=\frac12$ and shapes $L=(1,1,1),(2,1,1),(2,2,1),(2,2,2)$ (the Smith/FVC family $(2^i\text{ sides},\,1^{3-i})$):

| shape | $\beta_X^*$ ($X=c$) | $\beta_0^*$ ($\log Z_0=c$) | $\beta_{r_{\min}}$ | at $\beta_X^*$: $(r_1,r_2,r_{111})$ |
|---|---:|---:|---:|---|
| $(1,1,1)$ | $0.024729103$ | $0.098916411$ | $0.024729302$ | $(0.999919,0.999837,0.999756)$ |
| $(2,1,1)$ | $0.012881206$ | $0.051524823$ | $0.012881287$ | $(1.000000,0.999878,0.999756)$ |
| $(2,2,1)$ | $0.006936081$ | $0.027744323$ | $0.006936081$ | $(1.000000,1.000000,0.999756)$ |
| $(2,2,2)$ | $0.012364551$ | $0.049458205$ | $0.012364651$ | $(0.999919,0.999837,0.999756)$ |

The cube value $0.024729103$ reproduces the report free-rotor root $0.0247291026$; $(2,2,1)$ reproduces $0.006936081$ (report shape scaling); $(2,2,2)$ is exactly half the cube value by uniform dilation. At common $\beta_{\rm eff}=0.020$ the cube has $X=1.1180\times10^{-5}<c$ while $(2,1,1),(2,2,1),(2,2,2)$ have $X=3.8609\times10^{-3},4.3010\times10^{-2},5.7969\times10^{-3}>c$ (with $r_{111}=0.9923,0.9158,0.9885<r_{\min}$). Therefore a cubic-only check cannot certify the four-torus twist/sector budget; all four shapes must be evaluated with their own anisotropic thresholds.

**FVC twist-budget allocation (`PROVED` algebra).** In FVC Thm. 2.2 (see `research/FVC_THEOREM.md` §2), the twist alternative uses $r_i(k)\ge1-\delta_i$ and $q_i^*=7\delta_i/(8-7\delta_i)$, and requires $\sum_iw_i2\log(1+(1+z_i^*)(1+q_i^*)-1)\le2/137$. With $z_i^*=0$, the naive choice $\delta_i=D_*/w_i$ fails: $\sum_iw_i2\log(1+q_i^*)=0.102497582=7.021084\,D_*$. The correct uniform twist slack solves $2\log(1+q^*)=D_*/15$: $q^*=e^{D_*/30}-1=4.867364226\times10^{-4}$, $\delta_{\rm tw}=8q^*/(7(1+q^*))=5.559995720\times10^{-4}$ (factor $3.2820$ below $D_*/w_0=1.824817518\times10^{-3}$). This is the twist-only analogue of the sharp uniform single-time threshold $\eta_*$.

---

## 3. Sector-resolved convergence: (P) does not imply (P_sec) (`COUNTEREXAMPLE` and `PROVED` criterion)

Let $Z_{e,N}\ge0$ be centre-sector traces, $Z_N=\sum_eZ_{e,N}$, $p_{e,N}=Z_{e,N}/Z_N$, $r_{N,k}=\sum_e\chi_k(e)p_{e,N}$. The Walsh transform is invertible:
$$p_{e,N}=\frac18\sum_k\chi_k(e)r_{N,k},\qquad Z_{e,N}=\frac{Z_N}{8}\sum_k\chi_k(e)r_{N,k}.$$
Hence, if $Z_N\to Z$ and $r_{N,k}\to r_k$ for all $k$, then $Z_{e,N}\to Z_e$ for all eight sectors; conversely sector convergence implies twist convergence. Under cubic symmetry, $r_{N,k}$ is constant on Hamming-weight orbits and $3r_{N,(100)}+3r_{N,(110)}+r_{N,(111)}=8p_{0,N}-1$, so convergence of $Z_N,z_N$ and two twist orbit ratios already determines all sectors in the limit.

**Counterexample to $(P)\Rightarrow(P_{\rm sec})$.** On eight centre sectors with cubic symmetry, let $R_+$ have (total sector trace) spectra: $e=0$: $1$; each weight-1 sector: $1/5$; each weight-2 sector: $1/10$; weight-3: $1/10$. Let $R_-$ swap the weight-1 and weight-2 levels: eigenlevels $1$ at $e=0$, $1/5$ on the three weight-2 sectors, $1/10$ on the three weight-1 sectors and weight-3. Both have the same spectrum $\{1,(1/5)^3,(1/10)^4\}$, same total trace $Z=1+3(1/5)+4(1/10)=2$, same $z=0$, same gap ($-\log(1/5)=\log5$ relative to Perron 1), and same total flux probability $p_{\rm flux}=1/2$. Their twist-orbit ratios are exact:
$$R_+:\ \Bigl(\frac12,\frac25,\frac3{10}\Bigr),\qquad R_-:\ \Bigl(\frac25,\frac25,\frac35\Bigr)$$
(weight-1, weight-2, weight-3 twists). Alternating $R_+,R_-$ along $N$ holds the total trace, spectrum and gap identically fixed while $r_{N,(100)}$ oscillates between $1/2$ and $2/5$ and sector weights exchange between weight-1 and weight-2 orbits. Thus the total-trace/gap limit $(P)$ holds but sector-resolved convergence $(P_{\rm sec})$ fails. The spectra are realized by strictly positive $2\times2$ Perron blocks $\begin{pmatrix}(\lambda+\eta)/2&(\lambda-\eta)/2\\ (\lambda-\eta)/2&(\lambda+\eta)/2\end{pmatrix}$ with target eigenvalue $\lambda\in\{1/5,1/10\}$ and $\eta=1/1000>0$, so positivity does not remove the counterexample. The missing hypothesis in continuum transfers is convergence of twisted ratios (or explicit sector-resolved convergence).

**Strict twist positivity can degenerate in the limit.** For $p_0=\frac18+\varepsilon$, $p_e=\frac18-\frac{\varepsilon}{7}$ ($e\ne0$), one has $p_0>p_e$ and $r_k=\frac{8\varepsilon}{7}>0$ for every finite $\varepsilon>0$, while as $\varepsilon\downarrow0$, $r_k\to0$ and $p_0-p_e\to0$. Thus finite-$N$ strict flux-vacuum dominance does not imply strict continuum dominance without a uniform margin; under $X\le c$ the uniform margin $r_{\min}=0.999755874276$ does prevent this loss.

---

## 4. Red-team audit of inherited flux/twist claims

- **report covering-number table and general-$M$ thresholds:** independently reproduced by exact orbit LP; cubic $S_3$ $K$ values match $K_S=\tau_S/2\in\{\frac32,1,1,\frac54,\frac78\}$.
- **report/TRACE_TWIST cubic extremals:** reproduced; cubic pure weight-1 kernel attains $r_1=r_3=r_{\min}$, $r_2=r_c=0.999837249517$ with all $r_k>0$; cubic single-axial threshold is exact in the cubic class but is not valid on anisotropic rectangles (Theorem 1 counterexample family).
- **report anisotropic sector erratum:** confirmed conceptually; our §2 separates statistical dominance $p_0>p_e$ (still true for all anisotropic free-rotor shapes) from the scalar thermal-threshold ordering $\tau_0<\tau_1<\cdots$ (anisotropy-dependent and false in general). The four-shape threshold table extends report's shape scaling to the full FVC family.
- **earlier working reports thin-torus constant adjudication:** not re-audited here; no conflict with the present exact free-rotor formulas.
- **Convention caution:** the twist slack $\delta_i$ in FVC Thm. 2.2 is a weighted per-torus parameter, not the necessary single-torus deviation $D_*/w_i$; §2 gives the exact arithmetic showing why the substitution fails.

---

## 5. What is proved in which class; actual Wilson status

- **`PROVED` (finite centre-graded algebra):** anisotropic S2 and cubic S3 partial-twist orbit LP table and sharpness; Fourier convergence criterion $(P_{\rm sec})\iff Z+\{r_k\}$ convergence and cubic two-twist reduction; FVC twist-slack weighted allocation formulas.
- **`PROVED` (free Weyl-even anisotropic rotor):** exact sector traces $Z_e$, twist ratios $r_k$, positivity and $p_0>p_e$; twist ordering $r_{111}$ min; asymptotic long-axis blindness $r_{100}\to1$.
- **`NUMERICAL` (deterministic, certified in `checks.log`):** four-FVC-shape free-rotor threshold table and common-$\beta$ failure table; exact values in §2.
- **`COUNTEREXAMPLE` (model classes only):** cubic single-axial theorem fails on anisotropic S2 boxes (orbit LP); long-axis twist passes cubic threshold while $X\gg c$ at FVC shape $(2,1,1)$ in the free-rotor model; $R_\pm$ alternating sequence refutes $(P)\Rightarrow(P_{\rm sec})$ in the cubic positive-transfer class.
- **`OPEN`:** actual 4D SU(2) Wilson principal-box flux/twist spectra, twisted ratios, sector-resolved convergence $(P_{\rm sec})$, and any actual-Wilson $(B^\circ)$/FVC closure remain unproved. No actual 4D Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
