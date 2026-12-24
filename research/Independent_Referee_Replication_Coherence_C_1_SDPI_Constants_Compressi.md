# Independent Referee Replication: Product-Gaussian Coherence C=1, SDPI Sharp Constants, and Compression Ceiling

**Scope and labels:** `PROVED` (testbed/finite-algebra/conditional theorems), `COUNTEREXAMPLE`, `OPEN` (actual 4D SU(2) Wilson). No actual 4D SU(2) Wilson, continuum, or mass-gap theorem is claimed. This is an independent replication/referee pass over the strongest live report algebraic and constructive-testbed claims.

## 1. Verdict card

1. **Product-Gaussian all-chaos coherence (`PROVED`, testbed).** The repaired proof of `R_coh(g)<=n'^3` with sharp constant `C=1` is valid. I independently re-derived the exact block Gram formula, the cut-anchor capacity constraints, the pair certificate `C_ij>=2K_ij`, and the quadratic inequality. The older `A`-seam orthogonality step is false (`<W_{e,+},W_{ef,++}>=1/8`), so the original sign-Gram proof was gapped; the new pair-certificate proof repairs it. Pre-repair statements that `C_*` is `OPEN` in `[1,2]` are superseded and should be updated. The `C=2` and `10/9` sharpness claims remain refuted.
2. **Exact product-Gaussian constants.** Aligned transverse pair (`He_1 He_1`, coarse paths two fine units apart): `R_coh/n'^3 = 2(1-2/n')^2/(3+10/n')`, giving `1/11, 4/21, 9/34` at `n'=4,6,8`. Collinear adjacent pair attains `R_coh=n'^3`; single-edge `He_m` gives `(2^m-2)/(2^m-1)->1`. Thus `C=1` is sharp in the testbed.
3. **SDPI sharp algebra (`PROVED` algebra; Cor. 102 chain `PROVED-CONDITIONAL`).** Explicit `4x4` block verifies `beta=2<8/3=beta_0/(1-kappa)` and `delta^2=4/9<2/3=alpha*beta*kappa`: the scalar identity is only an inequality in general. Scalar extremizer gives `alpha=1,beta_0=11/10,kappa=1/10,beta=11/9,delta^2=11/90,C_B=77/60=C_B*`. Rational interval certificates bracket the benchmark root `7/5<m*<14001/10000`, certify `Phi(7/5)>0.06324`, and bracket boundary thresholds `0.5941<K_1**<0.5942` (`p=1`) and `2.0834<K_1**<2.0835` (`p=2`).
4. **Sharp two-block compression ceiling (`PROVED` finite theorem).** For `D=D_P+D_Q>=0`, `||D_P^{1/2}||<=a`, `||D_Q^{1/2}||<=b<=a`, `T=D^{1/2}KD^{1/2}`, `0<=K<=MI`, `B=PTP`, one has `sup_K ||T-B||=M a^2 b/(2a-b)`, attained by an explicit rank-one two-state `K`. Any improvement must use more than block maxima and `0<=K<=MI`.
5. **Series arithmetic.** Exact spot checks pass: `-4103867/11415217766400+161/2717908992=-3427667/11415217766400` and `7160/32768+3136/8192+6272/2048=15007/4096`.
6. **Status.** Actual 4D SU(2) Wilson coherence/seam/fibre margin, SDPI `(M1)-(M4)`, `(H1)`, `(B°)`, principal-box trace, continuum/existence and mass gap remain `OPEN`; Clay remains `OPEN`. External survey status is unchanged: no external 4D weak-coupling estimate closes these inputs.

## 2. Repaired theorem and proof (`PROVED` product-Gaussian testbed)

Fine torus side `M=2L`, coarse torus side `L`, straight-path block map `b=2`, cube side `n'`, no-wrap legal torus. For each coarse path `e`, let `phi_{e,0},phi_{e,1}` be iid `N(0,1)` and set `c_e=(phi_{e,0}+phi_{e,1})/sqrt2`, `d_e=(phi_{e,1}-phi_{e,0})/sqrt2`, `u_{e,±}=(c_e±d_e)/sqrt2`. Put `Jg=g(c)`, `Q=E[.|c]`, `P=I-Q`, `P'_x=E[.|`fine variables outside cube `V'_x]`, `w_x(g)=P P'_x Jg`.

For `g=He_alpha(c)=prod_{e in S}He_{m_e}(c_e)` (`m_e>=1`), let `lambda_e=2^{-m_e/2}`, `mu_e=lambda_e^2=2^{-m_e}`, `P(A)=prod_{e in A}mu_e`. A cube cuts `A=A(x) subset S` with signs `sigma in {±}^A`; contributing cubes satisfy `I(x)∩S=empty`. Then

\[
W_{A,\sigma}=\Big(\prod_{e\in A}\lambda_e He_{m_e}(u_{e,\sigma_e})\Big)
\prod_{f\in S\setminus A}He_{m_f}(c_f)
-\Big(\prod_{e\in A}\lambda_e^2\Big)He_\alpha(c).
\]

Let `N(A,sigma)=#{x: A(x)=A, sigma(x)=sigma}` and `u_{A,sigma}=N(A,sigma)/n'^3`.

**Capacity.** For each `e in S` and `s in {±}`, exactly `n'^3` cube anchors cut the fixed path `e` with sign `s` (one choice along the path axis, `n'` along each transverse axis). Hence `sum_{(A,sigma): e in A, sigma_e=s} u_{A,sigma} <= 1`.  (C)

**Exact Gram.** With `K_{ij}=<W_{A,sigma},W_{B,tau}>/alpha!`, `alpha!=prod m_e!`:
\[
K_{ij}=P(A\cup B)\,\mathbf 1[\sigma=\tau \text{ on } A\cap B]-P(A)P(B),\qquad K_{ii}=d_i=P(A_i)(1-P(A_i)). \tag{G}
\]
This follows by factoring over edges using `E[He_m(u_+)He_m(u_-)]=0`, `E[lambda_e He_m(u_\pm)He_m(c)]=mu_e m!`, `E[lambda_e^2 He_m(u_\pm)^2]=mu_e m!`, and `E[He_m(c)^2]=m!`. Distinct multi-indices are orthogonal, so `R_coh(He_alpha)=n'^3 (u^T K u)/(sum_i u_i d_i)`.

**Pair certificate.** For distinct compatible types `i=(A,sigma)`, `j=(B,tau)`:
\[
C_{ij}:=\sum_{e\in A\cap B}\Big(\frac{d_i}{|A|}+\frac{d_j}{|B|}\Big)\ge 2K_{ij}. \tag{PC}
\]
Set `a=|A|`, `b=|B|`, `c=|A\cap B|`, `x=a-c`, `y=b-c`, `P=P(A\cap B)`, `P(A)=P Q_A`, `P(B)=P Q_B`. Since `Q_A<=2^{-x}`, `Q_B<=2^{-y}`, `d_i>=P Q_A(1-P)`, `d_j>=P Q_B(1-P)` and `K_{ij}=P Q_A Q_B(1-P)`, it suffices that `c(2^y/(c+x)+2^x/(c+y))>=2`, which follows from
\[
c\Big(\frac{1+y}{c+x}+\frac{1+x}{c+y}\Big)-2
=\frac{(x-y)^2+(c-1)[c(x+y)+x^2+y^2]}{(c+x)(c+y)}\ge 0.
\]

**Closure.** Capacity (C) at `(e,sigma_i(e))` gives `1-u_i >= sum_{j!=i: e in A_j, sigma_j(e)=sigma_i(e)} u_j`. Multiplying by `d_i u_i/|A_i|`, summing over `e in A_i` and `i`, and symmetrizing gives
\[
\sum_i d_i u_i(1-u_i)\ge \sum_{i<j} C_{ij}u_i u_j.
\]
Incompatible pairs have `K_{ij}<0<=C_{ij}`; disjoint pairs have both zero; compatible pairs obey (PC). Therefore
\[
\sum_i u_i d_i-u^TKu
=\sum_i d_i u_i(1-u_i)-2\sum_{i<j}K_{ij}u_i u_j
\ge \sum_{i<j}(C_{ij}-2K_{ij})u_i u_j\ge 0.
\]
Thus `R_coh(He_alpha)<=n'^3`; chaos orthogonality and density extend this to every mean-zero coarse `g`. Sharpness follows from `He_m(c_e)` (`(2^m-2)/(2^m-1)->1`) and the collinear pair attaining `n'^3`. ∎

## 3. Independent exact certification

A pure-stdlib deterministic auditor (`earlier report.py`, submitted alongside this report) logs **1679 PASS / 0 FAIL**:
- exact multivariate Hermite/Wick verification of (G) for supports `[1],[2],[1,1],[1,2],[2,2],[1,1,1]`, including `<W_{e,+},W_{ef,++}>=1/8` and `<W_{e,+},W_{ef,-+}>=-1/8`;
- exact pair-certificate checks for eight multisets, reduced-inequality grid `c<=8,x,y<=9`, 400 feasible quadratic samples each for `[1,1],[1,2],[1,1,1]`, cut-anchor counts, aligned-pair values `1/11,4/21,9/34`, collinear equality, single-edge ratios `m=1..20`, and dense RP Gaussian `720/47`;
- exact SDPI `4x4` and scalar-extremizer checks; rational interval brackets for `m*`, `Phi(7/5)>0.06324`, and `K_1**` in both `p=1` and `p=2` branches;
- exact sharp compression-block characteristic polynomial and quadratic-maximization identity;
- exact `beta^16` and area-16 arithmetic above.

**OPEN:** actual 4D SU(2) Wilson coherence/seam/common-mode/fibre-margin estimates, SDPI `(M1)-(M4)` and `(H1)`, principal-box/continuum/mass-gap inputs, all `OPEN`; no top-tier/a candidate result candidate. External context/credits unchanged: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpoge-Sussman (cite only, no licence); KITP statements 3/4; Goldstein-Guevara/qed3-mass-gap and Armstrong `balaban-lean` (Apache-2.0/CC-BY-4.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); Piazza-Shen arXiv:2610.35286; Smith Zenodo 24094979 (CC-BY-4.0); One Cube 2610.00341v7 (CC-BY-4.0); rStation/arhancanli/Yi Yu cite-only where unlicensed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
