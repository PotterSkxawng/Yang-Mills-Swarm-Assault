# Anisotropic twist-subset budgets and independent replication of flux/twist sector theorems

**Wave report, Campaign C04 (flux/twist sector thermodynamics and twisted-ratio constraints), adversarial replication/referee thread X2.**

---

## 0. Verdict at a glance

1. **Independent replication: 55/55 checks pass.** Starting from scratch, `replicate.py` reproduces the exact $Z_2^3$ Walsh dictionary, the cubic orbit dictionary/facet, the general-$M$ all-twist formula and sharp kernels, the cubic orbit-resolved LP table and dual certificates, all extremal cubic kernels including the bad endpoint $K_7(w_{\rm bad})$, zero-flux sector dominance, the exact 2D $Z_2$ $2\times2$ brute-force partition function, the 2D $Z_q$ thresholds $q=2,\dots,6$, and the 2D $SU(2)$ heat-kernel threshold.
2. **New theorem (`PROVED`, finite-\(N\); `PROVED-CONDITIONAL` under sector convergence).** Complete anisotropic twist-subset LP classification on an arbitrary rectangular spatial 3-torus (no cubic symmetry). Every nonempty subset $S\subseteq K\setminus\{0\}$, $K=\mathbb Z_2^3$, receives an exact rational constant $K_S$ (finite iff $\operatorname{rank}_{\mathbb F_2}S=3$). All 127 subsets fall into 9 $GL(3,2)$ orbits: spanning triples give $K_S=3/2$; spanning 4-sets give $5/4$ if they contain a Fano line and $1$ if they are caps; 5-sets and 6-sets give $1$; the full 7-set gives $7/8$. If $z_N\le A$ and $1-r_k\le \varepsilon_S(A):=(\delta-A)/[K_S(1+\delta)]$ for all $k\in S$, then $X_N\le c$. The thresholds are sharp in the positive centre-graded convolution-kernel class. Explicit primal vertices and exact dual multipliers are given below and certified for all 127 subsets.
3. **Referee verdict on inherited core results: no substantive mathematical errata found.** All tested statements of report, report, report and report are confirmed, including the cubic LP table, the general-$M$ formula, the exact bad endpoint, and the 2D $SU(2)$ normalization resolution (report formula refuted). One exact refinement is supplied: the pure-$A$ cubic kernel $K(\delta/3,0,0)$ has a strictly positive $T$-th root in its 8-dimensional convolution family **iff $T\le 9$**; it fails at $T=10$ (certified by $\delta\in(3^{-9},3^{-8})$). One statement-fidelity warning: cubic LP subsets label twist *classes* (e.g. cubic $\{1\}$ constrains all three weight-1 twists), whereas the anisotropic subsets here are individual twists; the coincident numbers $K=3/2,5/4,1,7/8$ must not be conflated.
4. Actual 4D $SU(2)$ Wilson sector data at one principal box, $(P_{\rm sec})$, $(B^\circ)/(B_{\rm tun})$, Smith $E$/FVC and the Clay mass gap remain untouched; exact labels are collected once in §6.

---

## 1. Exact finite-$N$ dictionary (replicated)

Let $K=\mathbb Z_2^3$ with characters $\chi_e(k)=(-1)^{e\cdot k}$. For finite-$N$ $SU(2)$ Wilson on any rectangular spatial 3-torus, any Euclidean time, any $\beta>0$, let $Z_e=\operatorname{Tr}(\Pi_e R^T)\ge0$, $Z=\sum_e Z_e$, $p_e=Z_e/Z$, $z=Z_0-1$, $p_{\rm flux}=1-p_0$, $q=p_{\rm flux}/p_0$, and $r_k=\sum_e\chi_e(k)p_e$. Reflection positivity gives $r_k>0$ for $k\ne0$. Then exactly
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\qquad
p_{\rm flux}=\frac18\sum_{k\ne0}(1-r_k)=\frac{q}{1+q},\qquad
X=\log(1+z)+\log(1+q)=\log(1+z)+\log\frac{1}{1-p_{\rm flux}},
\tag{1.1}
\]
and therefore $X\le c\iff z+\varphi\le\delta\iff p_{\rm flux}\le(\delta-z)/(1+\delta)$, where $\varphi=Z_{\rm flux}$, $c=1/8192$, $\delta=e^c-1=1.220777633837710\ldots\times10^{-4}$, $P=\delta/(1+\delta)=1.2206286222\ldots\times10^{-4}$. Also, for $e\ne0$,
\[
p_0-p_e=\frac14\sum_{k:\,k\cdot e=1}r_k>0,
\tag{1.2}
\]
so the zero-flux sector is strictly the most probable individual sector on every finite Wilson box. Under $X\le c$, $p_0-p_e\ge r_{\min}:=(1-\delta)/(1+\delta)=0.999755874275555\ldots$.

Setting $d_k:=1-r_k=2\sum_{e:k\cdot e=1}p_e$, a bound $d_k\le\varepsilon$ on a subset $S$ of twists controls $p_{\rm flux}$ through the exact linear program
\[
K_S:=\max\Bigl\{\sum_{e\ne0}x_e:\ x_e\ge0,\quad 2\sum_{e:\,k\cdot e=1}x_e\le1\quad\forall k\in S\Bigr\},
\tag{1.3}
\]
with dual
\[
K_S=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\quad 2\sum_{k\in S:\,k\cdot e=1}y_k\ge1\quad\forall e\ne0\Bigr\}.
\tag{1.4}
\]
This $K_S$ is the sharp optimal constant for arbitrary (anisotropic) tori; no cubic isospectrality is assumed.

---

## 2. Theorem (anisotropic twist-subset budgets; `PROVED` finite-\(N\))

**Theorem.** Fix $0\le A\le\delta$. Let $S\subseteq K\setminus\{0\}$ be nonempty. If $\operatorname{rank}_{\mathbb F_2}S\le2$, no finite twist bound on $S$ controls flux: for every $\varepsilon$ there are positive centre-graded data with $d_k\le\varepsilon$ for all $k\in S$ and arbitrarily large $X$. If $\operatorname{rank}_{\mathbb F_2}S=3$, then for every finite-$N$ $SU(2)$ Wilson box (any rectangular aspect, any $\beta>0$), under $X\le c$ the hypotheses
\[
z\le A,\qquad d_k\le\varepsilon_S(A):=\frac{\delta-A}{K_S(1+\delta)}\quad(k\in S)
\tag{2.1}
\]
imply $X\le c$, with exact rational constants (bits $1=001$, $2=010$, $4=100$, $3=1+2$, $5=1+4$, $6=2+4$, $7=1+2+4$) in Table 1. Equivalently $r_k\ge r_{\rm req}(S;A):=1-(\delta-A)/[K_S(1+\delta)]$ for $k\in S$. The thresholds are sharp in the class of strictly positive symmetric row-stochastic convolution kernels on $K$ with simple Perron eigenvalue $1$, tensored with a neutral block of excited trace $A$; at $z=0$ the numbers are $r_{\rm req}(S;0)$ in Table 1.

**Table 1.** Exact classification of all 127 nonempty subsets into 9 $GL(3,2)$ orbits. `orbit` is the orbit size; the primal vertex lists $x_e$ for $e=1,\dots,7$ (zeros omitted); the dual vector gives $y_k$ on the representative $S$.

| rep. $S$ | $|S|$ | orbit | rank | line? | $K_S$ | primal vertex $x$ | dual certificate $y$ | $r_{\rm req}(S;0)$ |
|---|---:|---:|---:|:---:|---:|---|---|---:|
| $\{1\}$ | 1 | 7 | 1 | - | $+\infty$ | - | - | none |
| $\{1,2\}$ | 2 | 21 | 2 | - | $+\infty$ | - | - | none |
| $\{1,2,3\}$ | 3 | 7 | 2 | yes | $+\infty$ | - | - | none |
| $\{1,2,4\}$ | 3 | 28 | 3 | no | $3/2$ | $x_1=x_2=x_4=\frac12$ | $y_k=\frac12$ | $r_{1c}=0.999918624759$ |
| $\{1,2,3,4\}$ | 4 | 28 | 3 | yes | $5/4$ | $x_{1,2,3}=\frac14,x_4=\frac12$ | $y_{1,2,3}=\frac14,y_4=\frac12$ | $r_{23}=0.999902349710$ |
| $\{1,2,4,7\}$ | 4 | 7 | 3 | no | $1$ | $x_3=x_4=\frac12$ | $y_k=\frac14$ | $r_{13}=0.999877937138$ |
| $\{1,2,3,4,5\}$ | 5 | 21 | 3 | yes | $1$ | $x_{2,3,4,5}=\frac14$ | $y_1=0$, $y_{2,3,4,5}=\frac14$ | $r_{13}$ |
| $\{1,2,3,4,5,6\}$ | 6 | 7 | 3 | yes | $1$ | $x_{1,2,4,7}=\frac14$ | $y_k=\frac16$ | $r_{13}$ |
| $\{1,\dots,7\}$ | 7 | 1 | 3 | yes | $7/8$ | $x_e=\frac18$ | $y_k=\frac18$ | $r_{\rm all}=0.999860499586$ |

Here a line is a Fano triple $k_1+k_2+k_3=0$ (three dependent nonzero vectors); $r_{1c}=(3+\delta)/[3(1+\delta)]$, $r_{23}=(5+\delta)/[5(1+\delta)]$, $r_{13}=1/(1+\delta)$, $r_{\rm all}=(7-\delta)/[7(1+\delta)]$.

**Proof.**
*1. Identities and rank obstruction.* Equations (1.1)-(1.2) are orthogonality of characters on $K$. If $S$ is contained in a proper subspace, pick $e\in S^\perp\setminus\{0\}$; then $k\cdot e=0$ for all $k\in S$, so putting mass $p_e>0$ leaves $d_k=0$ for $k\in S$ while $p_{\rm flux}$ and $X$ grow without bound (rank of $S$ is at most 2 iff $S^\perp\ne\{0\}$). Minimal sufficient subsets therefore have rank 3, hence size at least 3.

*2. Upper bound (dual).* If $y\ge0$ satisfies $2\sum_{k\in S:k\cdot e=1}y_k\ge1$ for all $e\ne0$, then for any $x\ge0$ with $d_k(x):=2\sum_{e:k\cdot e=1}x_e\le1$,
\[
\sum_{e\ne0}x_e\le\sum_{e\ne0}x_e\Bigl(2\sum_{k\in S:k\cdot e=1}y_k\Bigr)=\sum_{k\in S}y_k\,d_k(x)\le\sum_{k\in S}y_k.
\]
Table 1 lists explicit $y$ with sum $K_S$; one checks the inequality on all $e\ne0$ (for a basis triple, $2\sum y_k=1$ or $2$ times number of nonzero bits $\ge1$; for line-containing 4-sets, cap 4-sets, 5-, 6- and 7-sets, direct parity count gives $\ge1$). By $GL(3,2)$ covariance (with $e\mapsto M^{-T}e$), all 127 subsets inherit the bound.

*3. Lower bound (primal).* The listed $x$ satisfy $x\ge0$, $d_k(x)\le1$ for $k\in S$, and $\sum_{e\ne0}x_e=K_S$; the program's exact vertex enumeration (`replicate.py` section T) certifies each primal and dual pair and transports both certificates to all 127 subsets. Thus $K_S$ is exact.

*4. Sufficiency.* Suppose $d_k\le\varepsilon$ for $k\in S$ and $z\le A$. Scale $x:=p/\varepsilon$ (if $\varepsilon>0$); then $d_k(x)\le1$ on $S$, so $p_{\rm flux}\le K_S\varepsilon\le(\delta-A)/(1+\delta)$. Using $X\le c\iff z+\varphi\le\delta$ and $p_{\rm flux}=\varphi/(1+z+\varphi)$,
\[
\varphi\le\frac{\delta-A}{1+\delta}(1+z+\varphi)
\iff (1+A)\varphi\le(\delta-A)(1+z)
\implies z+\varphi\le z+\frac{\delta-A}{1+A}(1+z)\le\delta,
\]
the last inequality equivalent to $z\le A$. Hence $X\le c$.

*5. Sharpness.* At $z=0$ take the probability vector $p_e=\varepsilon_S(0)x_e$ ($e\ne0$), $p_0=1-p_{\rm flux}$. Its Fourier coefficients are
\[
r_k=1-2\sum_{e:k\cdot e=1}p_e=1-d_k(p),\qquad d_k(p)\le\varepsilon_S(0)\ \ (k\in S),
\]
with equality on the support of active dual constraints. For $p_{\rm flux}\le P<1.23\times10^{-4}$ all $r_k\ge1-2p_{\rm flux}>0$. Set $\lambda_0=1$, $\lambda_e=p_e/p_0$ $(e\ne0)$ and $\kappa(g)=\frac1{8p_0}\sum_e p_e\chi_e(g)=\frac{r_g}{8p_0}>0$; the convolution kernel $K_{x,y}=\kappa(x+y)$ is symmetric, strictly positive, row-stochastic, has simple Perron eigenvalue $1$, centre traces proportional to $\lambda_e$ and twist ratios $r_k$. Its trace is $Z=1/p_0=1+\delta$, so $X=\log Z=c$. Tensoring with the neutral $2\times2$ block $\frac12\begin{pmatrix}1+A&1-A\\1-A&1+A\end{pmatrix}$ gives $z=A$ and $X=c$. If $\varepsilon>\varepsilon_S(A)$ is used with the same scaled vertex, at least one active $d_k=\varepsilon$ and $\varepsilon_S(A)<\varepsilon$ still satisfies $d_{k'}\le\varepsilon$ for all $k'\in S$, while $p_{\rm flux}=K_S\varepsilon>(\delta-A)/(1+\delta)$ drives $X>c$. These are positive-kernel counterexamples, not actual Wilson transfer matrices. $\square$

**Subset-budget corollary.** For an anisotropic torus, two or fewer twisted ratios never constrain flux; three linearly independent twists are the minimal sufficient budget, giving $K=3/2$ and $r_{1c}$. Adding a fourth twist helps only as a cap (4-set with no Fano line, $K=1$, $r_{13}$); a line-containing 4-set remains at $K=5/4$ ($r_{23}$). Five- and six-sets add nothing beyond a cap 4-set ($K=1$); only all seven reach $K=7/8$ ($r_{\rm all}$). Thus the ordering of useful twist budgets for anisotropic boxes is:
\[
\text{rank}\le2:\ \text{blind}\ <\ \text{line 4-set}\ (r_{23})\ <\ \text{cap 4-set}=5,6\text{-set}\ (r_{13})\ <\ \text{all 7}\ (r_{\rm all}),
\]
with independent triples giving $r_{1c}$ (strictest single-defect bound). This is the anisotropic counterpart of the cubic orbit-class table and feeds sector budgets to C02/C03 without assuming cubic isospectrality.

---

## 3. Independent replication and referee verdict card

All items below are certified by `replicate.py` → `replicate.log` (`55 PASS / 0 FAIL`):

| Audited result | Independent check | Verdict |
|---|---|---|
| Walsh inversion, master identities (1.1)-(1.2), zero-flux splitting | 200 exact rational random trials; cubic exact identity trials; 200 dominance trials | confirmed |
| Cubic dictionary, inverse, twist polytope, linear facet $3r_1+3r_2+r_3=7-8p_{\rm flux}$ | 200 exact rational cubic trials; exhaustive grid $0..6^3$ polytope equivalence | confirmed |
| General-$M$ all-twist formula $r_{\rm all}(M,A)=[(M-1)-\delta+MA]/[(M-1)(1+\delta)]$ | exact formula values $M=2,3,4,5,8,9,16,27,64,125$; positive sharp kernels $M=2,3,4,5,8,9,27$ at $A=0,\delta/2$; $M=8$ recovers $0.99986049958603$ | confirmed |
| Cubic orbit-resolved LP table $K_{S,O}$ | exact `Fraction` vertex enumeration for all 7 class subsets and $O=A,B,C,p$, including unbounded rays | confirmed (matches earlier working reports) |
| Cubic extremal kernels pure $A,B,C$, $K_7(\delta/7)$, bad endpoint $K_7(w_{\rm bad})$ | entries positive; $Z=1+\delta$ at boundary; bad endpoint all seven twists $=r_{\min}=0.999755874275555$ and $X=2.13632826\times10^{-4}>c$ | confirmed |
| Pure-$A$ rooted-8-dim caveat | exact rational series bounds certify $3^{-10}<\delta/3<3^{-9}$; so $\alpha^{1/9}<1/3$ (positive entries) and $\alpha^{1/10}>1/3$ (entry $k_4=(1-3\alpha^{1/10})/8<0$) | sharpened: root positive **iff $T\le9$** |
| Zero-flux dominance threshold | exact identity $p_0-p_e=\frac14\sum_{k\cdot e=1}r_k>0$; under $X\le c$ bound $r_{\min}=0.9997558742755549$ | confirmed |
| 2D $Z_2$ exact transfer formula | direct brute-force sum over $2^8$ link configurations on $2\times2$ torus matches $(4\cosh\beta)^4[1+\tanh^4\beta]$ at $\beta=0.3,0.7,1.2$ to $<10^{-9}$ | confirmed |
| 2D $Z_q$ thresholds at $\beta=1$ | $q=2..6$ roots: $9.01085231,9.70399949,9.70403001,9.70399968,9.70399954$ | confirmed |
| 2D $SU(2)$ heat-kernel threshold | $Z(t)=\sum_{m\ge0}e^{-tm(m+2)/4}$ root $t_*=12.014470149228$ | confirmed |
| report 2D normalization error | missing $d_R^{-n^2}= (m+1)^{-n^2}$; report/064 formula consistent with brute force/derivative $Z'_{2,1}(0)=1/4$ | confirmed refuted (inherited) |
| Statement fidelity warning | cubic class $\{1\}$ constrains all three weight-1 twists (class), not one individual twist; cubic $r_{1c}$ threshold and anisotropic independent-triple $r_{1c}$ are different hypotheses with same rational constant; keep cubic label whenever cubic symmetry is used | clarification, no mathematical change |
| Minor text | report §2.3 proof line has a garbled sentence (“lower-bounded by four terms each ≥ r_min? Actually…”); the algebraic conclusion is correct | editorial only |

**No mathematical erratum** was found in the tested core statements of report, report, report, or report. The only new exact refinement is the pure-$A$ root-positivity threshold $T\le9$.

---

## 4. Consumer bridge (C02/C03 sector budgets)

- **Anisotropic boxes:** any attempt to bound flux from fewer than three independent twist ratios is impossible (rank $\le2$ kernel blindness), as an exact positive-kernel obstruction. If three independent ratios are available with defects $d_k\le\varepsilon$ and $z\le A$, then $X\le c$ whenever $\varepsilon\le\frac23(\delta-A)/(1+\delta)$ (threshold $r_{1c}(A)$). A cap 4-set relaxes this to $\varepsilon\le(\delta-A)/(1+\delta)$ ($r_{13}(A)$); a line-containing 4-set only to $\frac45(\delta-A)/(1+\delta)$ ($r_{23}(A)$); 5- and 6-sets give no improvement; all seven give $\frac87(\delta-A)/(1+\delta)$ ($r_{\rm all}(A)$).
- **Cubic boxes** keep the stronger class-isospectrality results (one axial twist suffices with $r_{1c}(A)$; all-7 $r_{\rm all}(A)$ unchanged), consistent with the anisotropic table.
- **Consumer constants:** $c=1/8192$, $\delta=1.220777633837710\ldots\times10^{-4}$, $P=1.2206286222\ldots\times10^{-4}$, $r_{\min}=0.999755874275555\ldots$, $r_{1c}=0.999918624759$, $r_{23}=0.999902349710$, $r_{13}=0.999877937138$, $r_{\rm all}=0.999860499586$, $r_c=0.999837249517$.

---

## 5. Reproducibility

From the work directory:
```
python3 replicate.py > replicate.log 2> replicate.err
```
`replicate.py` is pure Python 3 stdlib (no file reads, deterministic seed 20261223), uses exact `Fraction` arithmetic for all Walsh/polytope/LP/certificate checks and 70-digit `Decimal` for threshold decimals and kernel evaluations. Output: `55 PASS / 0 FAIL`.

---

## 6. Labels (stated once)

**PROVED:** finite-$N$ exact Walsh/cubic identities and facet; general-$M$ all-twist formula and sharp positive kernels; cubic LP table and dual certificates; anisotropic twist-subset LP Theorem and sharpness in the positive centre-graded convolution-kernel class; pure-$A$ rooted-8-dim positivity iff $T\le9$; zero-flux strict dominance identity; exact 2D $Z_2$/$Z_q$ transfer formula and 2D $SU(2)$ heat-kernel formula.

**PROVED-CONDITIONAL:** continuum versions under sector-resolved convergence $(P_{\rm sec})$, which is open for actual Wilson.

**COUNTEREXAMPLE:** positive-kernel counterexamples showing rank $\le2$ blindness, rank-3 lowered-threshold violation, the all-twist bad endpoint $K_7(w_{\rm bad})$ at $r_{\min}$ with $X>c$, and pure-$A$ $T=10$ root non-positivity; none is an actual 4D $SU(2)$ Wilson counterexample.

**NUMERICAL:** decimal thresholds, kernels, 2D $Z_q$ roots and 2D $SU(2)$ heat-kernel root.

**OPEN:** actual finite-$N$/continuum sector-resolved Wilson data $z_N(s),r_{k,N}(s),Z_{e,N}(s)$ along the principal tuning; $(P)/(P_{\rm sec})$; $(B^\circ)/(B_{\rm tun})$; Smith $E$/FVC; the 4D $SU(2)$ mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
