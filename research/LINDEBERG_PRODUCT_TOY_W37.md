# Exact product-block Lindeberg toy: 1D/4D extremal supports, phase diagram, and correction of the $(1+\tau)/2$ ratio

**Slot:** report (Opening 24, S Scout) · **Date:** 2026-12-23
**Scope:** finite product-measure exact results and audit of earlier working reports/report; **no actual 4D SU(2) Wilson claim**. Labels: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Summary

1. **`PROVED` - general product-block diagonalisation.** report's exact 1D 2-state diagonalisation extends to $d$ dimensions with block size $B=2^d$, coarse variable $c_y=\prod_{i\in \mathrm{block}\,y}X_i$, product Bernoulli law ($t=2p-1$, $q=t^2$), and weights $w_k=q^{B-k}(1-q)^k/(1-q^B)$. All three split forms are diagonal in the product basis $\psi_S=\prod_{i\in S}(X_i-t)/\sqrt{1-t^2}$:
   $$a_S=1-\prod_b w_{k_b},\qquad b_S=\rho_{T(S)}\prod_b w_{k_b},\qquad c_S=\gamma_S .$$
   Verified by exact `Fraction` brute force on 186 1D subset triples and 255 new 2D ($B=4$, $4\times2$ torus) subset triples (all pass).
2. **`PROVED` - correction of report (0.2).** The formula $C_A^{\min}(\mu_t)/C_A^{\min}(\mu_0)=(1+\tau)/2$ is correct for all nine tested rows ($n=2$, $N=8,12,16$, $\tau=4/5,3/5,15/17$) because the single site is extremal there, but it is **not universal**. Exact counterexamples (1D rings, anchor-average convention):
   - $n=2,\tau=1/5,N=12$: $C_A^{\min}=252/125$, ratio $84/125=0.672$ vs $(1+\tau)/2=3/5$;
   - $n=3,\tau=3/5,N=12$: $C_A^{\min}=288/175$, ratio $144/175\approx0.82286$ vs $4/5$;
   - $n=4,\tau=3/5,N=12$: $C_A^{\min}=32/25$, ratio $64/75\approx0.85333$ vs $4/5$.
   The extremal support changes single site $\to$ straddling pair $\{1,2\}\to$ full block as $\tau$ decreases. Exact thresholds: single $\leftrightarrow$ straddling pair at $\tau=1-1/n$ (common ratio $(2n-1)/(2n)$); straddling pair $\leftrightarrow$ full block at $\tau=3-2\sqrt2\approx0.171573$. For $n=4,\tau=9/50$ the 3-site interval $\{1,2,3\}$ strictly beats both ($4631/6250>2773/3750>164/225$). Exhaustive $N=12$ checks (all $2^{12}-1$ subsets) on the tested grid find only contiguous-interval extremals.
3. **`PROVED` - 4D single-site global optimality for $n=2,4$.** For $B=16$, $w_1=q^{15}(1-q)/(1-q^{16})\le1/16$ (since $1-16q^{15}+15q^{16}\ge0$ on $[0,1]$), so $1-w_1\ge15/16$. Any subset with $|S|\ge2$ has cube-hit fraction at least the adjacent-pair value $(2n+1)(2n)^3/L^4$, hence its ratio is at most $C_0\cdot 2n/(2n+1)$. Since $4/5<15/16$ ($n=2$) and $8/9<15/16$ ($n=4$), the single site is the exact global maximiser for every $q\in[0,1)$:
   $$\frac{C_A^{\min}(\mu_t)}{C_A^{\min}(\mu_0)}=\frac{1-q^{15}}{1-q^{16}}\in[15/16,1).$$
   For comparison, the 1D $n=2$ toy at $q=81/100$ gives $648/905\approx0.7160$ (and at $q=2/3$, $84/125=0.672$): a sharp 1D/4D contrast in boundary localisation. For 4D $n=8$, a within-block pair overtakes the single site for $q>q_c\approx0.9929124$ (`NUMERICAL` bisection; at $q\to1$, $16/17>15/16$).
4. **`PROVED` - exact $C_B^{\min}$ table reproduction and stabilisation.** All nine report $C_B^{\min}$ rows reproduce exactly (e.g. $\tau=4/5,N=12$: $11/10,144/193,144/205$); $N=12$ and $N=16$ agree identically at fixed $C_A/C_A^{\min}$, including new-regime rows ($n=2,\tau=1/5$: $308/145,7/5,112/155$; $n=3,\tau=3/5$: $198/115,9/10,432/665$).
5. **`PROVED` arithmetic / exact `COUNTEREXAMPLE` to global density-ratio sharpness.** For $\mu_p=\nu_p^{\otimes N}$ vs uniform, $\kappa=(p/(1-p))^N$ and $\kappa^3$ is exponential in volume, while the true optimal ratio is $O(1)$: e.g. 1D $N=12,p=2/3,n=2,\tau=1/5$ has $\kappa^3=68{,}719{,}476{,}736$ vs true $84/125=0.672$; 4D $p=0.95,N=4$ (256 sites) has $\kappa=19^{256}$ (328 digits, $\log_{10}\kappa^3=982.1$) vs true $0.991659$.
6. **`PROVED` arithmetic - boundary budget and external comparison.** $b_4(n)=4/n+1/n^3$ exactly; along $n_j=2^{j+1},\beta_j=c_{\mathrm{tune}}j$, $g_j^2=4/\beta_j$, $\sum_{j=1}^{60}g_j^2b_4(n_{j-1})=45.141543615$ (matches report's $45.141544$), and $\sum_j g_j^2/n_{j-1}=12\pi^2/11=10.7668411648$. (report's quoted $5.3834206=6\pi^2/11$ is a factor-2 convention difference.) The first tuned rung $\beta_1=c_{\mathrm{tune}}=0.257512$ exceeds SZZ $1/12$, rStation #10 $1/9$, #2 $1/8$, #11 $9/56$ by factors $3.090,2.318,2.060,1.602$; published strong-coupling/Dobrushin windows cover no tuned rung.

## 1. Normalisation and exact table (1D $n=2$)

Anchor-average convention (report): $C=\frac1N\sum_x$, $B=\frac1m\sum_y$ ($m=N/2$). v7 convention multiplies $B,C$ by $f=N/(2n)$; hence $C_A^{\min,v7}=C_A^{\min,avg}/f$, while relative ratios and $C_B^{\min}$ are invariant.

| $\tau$ | $N$ | $C_A^{\min,avg}$ | ratio $C_A^{\min}/C_A^{\min}(\mu_0)$ | report formula $(1+\tau)/2$ |
|---:|---:|---:|---:|---:|
| $4/5$ | 8/12/16 | $9/5,\ 27/10,\ 18/5$ | $9/10$ | $9/10$ |
| $3/5$ | 8/12/16 | $8/5,\ 12/5,\ 16/5$ | $4/5$ | $4/5$ |
| $15/17$ | 8/12/16 | $32/17,\ 48/17,\ 64/17$ | $16/17$ | $16/17$ |
| $1/5$ | 12 | $252/125$ | $84/125=0.672$ | $3/5=0.6$ |
| $3/5$ ($n=3$) | 12 | $288/175$ | $144/175\approx0.82286$ | $4/5=0.8$ |
| $3/5$ ($n=4$) | 12 | $32/25$ | $64/75\approx0.85333$ | $4/5=0.8$ |

## 2. What remains open for actual 4D SU(2) Wilson

No actual-Wilson theorem is proved here. Actual $(H2)$ and all hypotheses $(G0),(P),(XS),(BC)$ of the conditional boundary-source theorem (report Theorem 4.1) remain `OPEN`. Bulk cancellation is exact only at fixed-local/product level; global density-ratio and KL budgets are non-summable along the tuned tower even after boundary counting; the surviving normalised source bound $|R_{1,1}^0(f_0)|\le K_R\delta_{n_{j-1}}B_0(f_0)$ is `OPEN` for Wilson and intermediate non-Wilson laws. Coherent patch modes ($R_{\mathrm{patch}}-1\ge0.03056$), sparse-bundle boundary modes (L-uniform $(BC_K)$ false for Wilson $0\le\beta_W\le1/300$), $(G0)$ all-chaos Gaussian baseline and bounded-aspect-ratio strong-coupling constants are explicit blockers.

## 3. Credits and reproducibility

- Internal inputs (read-only): report Opening-20 reports, report/294/320, report `H2_LINDEBERG`, report `BULK_CANCELLATION`, report `H2_NONGAUSSIAN_RG`, earlier working reports `BL_BCK`.
- External context verified by report: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); rStation AI-generated preprints #2/#10/#11 (unrefereed, cite only, no explicit licence; <https://rstation.ai/problems/yang_mills/papers/10/v1>); Shen-Zhu-Zhu (CMP 2023); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (3D abelian Higgs, not 4D pure YM; Apache-2.0/CC-BY-4.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Yi Yu Zenodo 25530047 (cite only); arhancanli/yang-mills-mass-gap (no licence, cite only).
- Code (pure Python 3 stdlib) and full logs: `the working archive`, `checks_core.py`, `checks.log`, `checks_core.log`; `python3 checks.py` gives **62 PASS / 0 FAIL**. Full scout report: `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
