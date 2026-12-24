# Testbed reproduction suite, product-Gaussian coherence C=1 repair, and discrepancy audit

**Role:** computation/certification testbed for the moonshot campaign.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing below is an actual 4D SU(2) Wilson theorem; Clay remains `OPEN`.

## 0. Verdict

1. A pure-stdlib deterministic testbed suite (`testbed.py` -> `checks.log`) passes **77 checks / 0 failures**, covering constants and exact series, low-dimensional finite-torus Ising BL operators, 2D SU(2)/Z2 thresholds, finite-group Z_q principal boxes, exact 4D Z2 finite-box transfer, product-Gaussian coherence, and exact rational characteristic polynomials of finite matrices.
2. **Product-Gaussian coherence: `PROVED` C*=1** (testbed theorem). An independent slack/pair-certificate proof gives `R_coh(g) <= n'^3` for every mean-zero coarse Gaussian function `g` (all chaos, all orders, sharp constant 1). It repairs the invalid A-seam-orthogonality step of an earlier sign-Gram argument and matches the parallel C14 repair theorem; the C10 status claiming C*=1 is still open is superseded. Actual 4D Wilson coherence stays `OPEN`.
3. Four discrepancy items are exposed below: the C10/C14 status conflict and invalid sign-Gram citation; a misquoted 1D Ising L=4 epsilon value in an earlier theorem note; a 2D Z2 versus 2D SU(2) threshold label conflation; and exact confirmation of seam-matrix eigenvalue and row-sum errata.

## 1. Product-Gaussian coherence theorem and independent proof (`PROVED`)

In the 4D product-Gaussian straight-path testbed, for a Hermite multi-index `alpha` with support `S`, degrees `m_e >= 1`, set `p_e = 2^{-m_e}`, `q_A = prod_{e in A} p_e <= 2^{-|A|}\). For cut states `i=(A,sigma)`, let `u_{A,sigma}=N(A,sigma)/n'^3` be normalized cube-anchor counts. For each edge `e` and sign `s`, at most all `n'^3` anchors cutting that path with that sign contribute, so
`sum_{(A,sigma): e in A, sigma_e=s} u_{A,sigma} <= 1` (capacity).

With normalized Gram
`K_{ij}=q_{A_i union A_j} 1[sigma_i=sigma_j on A_i cap A_j] - q_{A_i} q_{A_j}`,
diagonal `d_i=K_{ii}=q_A(1-q_A)`, and `R_coh(He_alpha)=n'^3 (u^T K u)/(sum_i u_i d_i)`. Cross-support entries are nonzero: `K_{(e,+),(ef,++)}=1/8` for `m=(1,1)`, refuting the old A-seam orthogonality claim.

**Pair certificate (independent derivation; same as the C14 repair).** For distinct compatible states `i=(A,sigma)`, `j=(B,tau)` with `C=A cap B` nonempty, put `a=|A|`, `b=|B|`, `c=|C|`, `x=a-c`, `y=b-c`, `P=q_C`, `Q_A=q_{A\\C} <= 2^{-x}`, `Q_B <= 2^{-y}`. Then `K_{ij}=P Q_A Q_B(1-P)` and `d_i >= P Q_A(1-P)`, `d_j >= P Q_B(1-P)`, so
`C_{ij}:=c(d_i/a+d_j/b) >= 2 K_{ij}`
follows from `c(2^y/(c+x)+2^x/(c+y)) >= 2`. Using `2^t >= 1+t` for integer `t>=0`,
`c((1+y)/(c+x)+(1+x)/(c+y)) - 2 = [(x-y)^2 + (c-1)(c(x+y)+x^2+y^2)]/[(c+x)(c+y)] >= 0`.
Allocating weight `1/|A_i|` per edge and using capacity gives `sum_i d_i u_i(1-u_i) >= sum_{i<j} C_{ij} u_i u_j`; incompatible pairs have `K_{ij}<0`, compatible pairs obey `C_{ij}>=2K_{ij}`, hence `u^T K u <= sum_i u_i d_i` and `R_coh <= n'^3`. Sector orthogonality extends this to every mean-zero coarse `g`. Sharpness: single-edge `He_m` gives `R_coh/n'^3=(2^m-2)/(2^m-1) -> 1` (2/3 at m=2, 6/7 at m=3), and a collinear adjacent pair attains `=n'^3` exactly.

**Independent exact checks in the suite:** direct exact rational Wick-polynomial Gram computation for support sizes `k<=2` and degrees up to 2 reproduces every entry (including `+1/8` and `-1/8`); aligned pair ratios `1/11, 4/21, 9/34`; collinear equality; star ratio; capacity; exact grid checks of the pair identity; and 900 exact Fraction feasible samples at `k=3`.

## 2. Testbed suite (`77 PASS / 0 FAIL`)

- **Constants/series:** `c=1/8192`, `delta=e^c-1`, `a_*=9.010852311502157`; `M_inf=1-e^{-2c}`; `G(1/450)=6.8001688`; beta^16 split `-4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`; area-16 amplitude `15007/4096`; channel exponent `max(7-w,7-d+kappa)=7-min(w,d-kappa)` over 605 cases; finite-group defect `15log(3/2)>2/137`; `R_w=4n'^3-18n'^2+28n'-15`; `W_actual` table `47,1535,7439,20831`; 4D counting counterexample `1296/625>2`; single-edge sharpness m=1..14; Wilson V2 `<n'^3`; dense reflection-positive Gaussian `R_coh=720/47`.
- **Low-dimensional:** 1D Ising product-block BL exact finite tori: M=8 beta=0.1 `||S||=0.0401153, eps=0.0050474`; M=8 beta=0.3 `0.3599565, 0.0473874`; M=12 beta=0.1 `0.0601731, 0.0050474`; M=12 beta=0.3 `0.5404686, 0.0474332`; exact D_x identity error `<=1.6e-15`. 2D SU(2): `s_*=2.122598950805`, `x_B=9.010852611921`, `X_inf=0.131211355967372`, `C_X=0.004360188982`. 2D Z2: `s_*=2.122598915422`.
- **Finite-group:** 2D Z_q principal boxes q=2..8 reproduce max errors `4.97e-9, 1.83e-4, 9.93e-9, 2.20e-4, 1.83e-4, 2.32e-4, 2.44e-4`.
- **Finite-box / exact matrices:** 4D Z2 1^3 transfer `X(1,1)=1.216395`, first T with `X<=1/8192` is 15. The 16x16 seam-overlap matrix `N_h=(65,84,99,108,108)` has row sum 1535, trace 1040, and exact rational characteristic polynomial `(x-1535)(x+91)^4(x+25)^6(x-5)^4(x+1)`. Two-block compression theorem sharp norm equality `M a^2 b/(2a-b)` passes on exact extremizer and 80 random rational blocks.

## 3. Discrepancies exposed

1. **C10 vs C14 status conflict.** The C10 dossier/report says product-Gaussian `C_*=1` is still `OPEN` with `1<=C_*<=2` after detecting the false A-seam orthogonality; the C14 dossier/report proves `C=1` by the pair certificate. Independent exact verification confirms the C14 proof; C10's OPEN status and the older sign-Gram proof citation are superseded. (Conclusion C=1 is `PROVED`; old proof step `COUNTEREXAMPLE`.)
2. **1D Ising eps_X misquote.** An earlier theorem note's selected-output sentence gives beta=0.3 `eps_X=0.0474332` "(L=4,6)". Exact rerun and that note's own logged enumeration give L=4 `0.0473873674453`, L=6 `0.0474332362382`: the quoted value is L=6, not L=4. `||S||` values match.
3. **2D threshold conflation.** A synthesis key-constant row lists `x_B=9.010852611921`, `x_D=5.611389482288`, `s_B=2.122598915422` together. `2.122598915422=sqrt(log(1/delta)/2)` is the **2D Z2** threshold; the **2D SU(2)** threshold is `2.122598950805=sqrt(x_B/2)`. Keep the two models separate.
4. **Seam-matrix errata confirmed exactly.** True eigenvalues of the 16x16 seam-overlap matrix are `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)`; the earlier listed `(1535,-364,-150,20,-1)` are `C(4,r)` times them. Row sum is 1535, confirming the corrected `W_actual=64n'^3-216n'^2+248n'-97` and rejecting the 2145 value `96n'^3-...`.

## 4. Labels

**PROVED:** product-Gaussian all-chaos coherence `R_coh<=n'^3` with sharp `C=1`; exact arithmetic/series identities; exact 16x16 charpoly; exact Wick/Gram checks; exact finite-state BL algebra. **COUNTEREXAMPLE/ERRATUM:** A-seam orthogonality (`1/8` cross-support); seam eigenvalue listing; seam row sum; 1D Ising L=4 epsilon quote; Z2-vs-SU(2) threshold label mix. **NUMERICAL:** finite-torus BL values, 2D constants, Z_q table. **OPEN:** actual 4D SU(2) Wilson all-`g` coherence, uniform fibre margin, H2/M2/SDPI, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
