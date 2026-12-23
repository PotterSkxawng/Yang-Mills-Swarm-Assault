# report - C04 F2: Independent Reproducibility Certificate for the Flux/Twist Core, Kernel Extremals, 2D Torus Formula, and Strong-Coupling Twisted Series

**Slot:** report - Campaign C04 Formalization/Reproducibility 2 (F2)
**Files (all in `the working archive`):** `REPORT.md`; `cert_part1.py`, `cert_part2.py`, `cert_part3.py`, `cert_part4_group.py`, `cert_part5_series.py`; `spin_eval.py`; `regen_clusters.sh`; `run_all.sh`; `make_manifest.py`; `manifest.json`; logs/JSON in `out/`.
**Labels:** `PROVED` (finite/exact algebra and certified arithmetic), `NUMERICAL` (decimal/root evaluations), `COUNTEREXAMPLE` (positive-sector/cubic spectral class only), `ERRATUM`, `OPEN` (actual 4D SU(2) Wilson). `QUOTE` is used for inherited definitions. No statement here is an actual-Wilson or continuum theorem.

---

## 0. Verdict at a glance

1. **Clean independent rerun passes 115/115 checks (`0 FAIL`) in ~30 s**, using **pure Python 3.9 stdlib** for all mathematical checks (`collections, csv, decimal, fractions, hashlib, itertools, json, math, os, random, struct, sys`). The **only non-stdlib dependency** is `clang`, used solely by `regen_clusters.sh` to rebuild missing cluster-enumeration artifacts from the read-only deposited C sources. No numpy/scipy/mpmath is required.
2. **Certified finite/exact core.** We independently re-derived and checked: the constants/threshold table (`r_min, r_c, r_all, r_13, r_23, r_1c`); the Walsh/$\mathbb Z_2^3$ dictionary and cubic Hamming-weight dictionary with inversion and polytope; the exact LP table $K_S=(\frac32,1,1,\frac54,\frac78)$ with per-orbit envelopes and rational dual certificates; the $8\times8$ strictly positive cubic kernels, boundary/bad extremals, all-twist window, and root-positivity caveat; finite spectral counterexamples; 2D $\mathbb Z_2$/SU(2) continuum thresholds; the exact 2D SU(2) lattice-torus Bessel formula and $D_n=2/137$ roots; and the corrected SU(2) strong-coupling twisted series through $\beta^8$ from regenerated clusters.
3. **Genuine inherited erratum found and corrected (`ERRATUM`, `PROVED` exact series / normalization).** In `research/TWIST_SERIES.md` §2 the printed weight-1 flux probability is
   \[
   p_1^{\rm printed}=(1+r_1-r_3+r_7)/8 \quad\text{with series } \tfrac14-\tfrac1{128}\beta^4+\tfrac1{768}\beta^6-\tfrac{19}{24576}\beta^8,
   \]
   corresponding to the **wrong sign** $+r_7$ (should be $-r_7$). The printed row has nonzero constant $1/4$ and violates normalization: $p_0+3p_1^{\rm printed}+3p_2+p_3=1+\tfrac34+O(\beta^4)\ne1$. The exact per-sector weight-1 probability is
   \[
   p_1=\frac{1+r_1-r_3-r_7}{8}
   =\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{19\beta^8}{12288}+O(\beta^{10}),
   \]
   with zero constant and $p_0+3p_1+3p_2+p_3=1$ exactly through $\beta^8$ (`PROVED` exact rational series). The other rows ($p_0,p_2,p_3,Q,8\log Q$) are correct. report §2 correctly noted that `TWIST_SERIES` $p_1$ is a per-sector probability, but repeated the formula as agreeing with the Fourier inversion and did not catch the $+r_7$ sign/series error.
4. **Missing inherited artifacts found and repaired (`ERRATUM`/reproducibility).** `the working archive` §5 claims cluster files `data/clusters_L2_S12_full.bin`, `data/clusters_L4_S12_fixed.bin`, `data/clusters_L2_S12_fixed.bin` are present ("already built in `src/`"). None exists anywhere in that deposit (`find … -name '*.bin'` is empty), and the documented reproduction command `python3 src/build_series_corrected_o8.py` fails with `FileNotFoundError: …/clusters_L2_S12_full.bin`. We recompiled `clusters.c`/`expand_orbits.c` from that deposit with `clang`, generated minimal `SMAX=8` cluster files (`L2 full: 952 = 24+64+864`; `L4 rooted: 4`, all weight 6), and independently recomputed every spin-network integral and aggregate $K$; all match the report logs and the exact $\beta^8$ series. `regen_clusters.sh` restores the missing inputs; the deposited `S12` files are unnecessary for order $\beta^8$.
5. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** The rerun certifies finite algebra, positive-sector kernels, 2D/benchmark formulas, and strong-coupling series on small tori; it does not supply the principal-box dynamical input $z_N(s),r_{k,N}(s)$ or $(B^\circ)$. No actual-Wilson counterexample or a breakthrough claim is made.

---

## 1. Certified computation and theorem-style statements

### 1.1 Constants and thresholds (`PROVED` formulas; `NUMERICAL` decimals; Part 1, 33 PASS)

With $c=1/8192$, $\delta=e^c-1$, $L=\log(1/\delta)$, 70-digit Decimal arithmetic gives
\[
\delta=1.2207776338377107628\times10^{-4},\quad L=9.0108523115021572636,\quad P=\delta/(1+\delta)=1.2206286222255873\times10^{-4},
\]
and all quoted 12-digit thresholds agree within last-digit truncation:
\[
r_{\min}=0.999755874275555,\quad r_c=0.999837249517037,\quad r_{\rm all}=0.999860499586031,
\]
\[
r_{13}=0.999877937137777,\quad r_{23}=0.999902349710222,\quad r_{1c}=0.999918624758518,
\]
with the strict order $r_{\min}<r_c<r_{\rm all}<r_{13}<r_{23}<r_{1c}<1$. The quoted report digit string `1.220777633837710765e-4` differs from the exact value only at the 19th-20th digit (rounding, not substantive).

### 1.2 Walsh/cubic dictionary and sharp LP table (`PROVED`, exact rational; Part 1)

- Walsh inversion $p_e=\frac18\sum_k\chi_e(k)r_k$ and $q=8/\sum_k r_k-1$: exact zero error on all 255 nonempty Boolean $0/1$ flux vectors, and relative error $<10^{-10}$ on 500 random simplex vectors (float conditioning).
- Cubic dictionary: on all 455 rational orbit triples $(A,B,C)$ on a grid (and exact formula checks)
  \[
  d_1=\tfrac23A+\tfrac43B+2C,\quad d_2=\tfrac43(A+B),\quad d_3=2(A+C),
  \]
  the inverse formulas, polytope $d_1\le d_2+d_3$, $d_3\le d_1+d_2$, $3d_2\le3d_1+d_3$, and $p=A+B+C\le\frac32 d_1$ all hold exactly; pure-$A$ attains equality.
- Exact rational vertex enumeration gives $K_S$ and per-orbit envelopes (sharp, exact):

| $S$ | $K_S$ | $(\max A,\max B,\max C)/\varepsilon$ | dual $\lambda$ |
|---|---:|---|---|
| $\{1\}$ | $3/2$ | $(3/2,3/4,1/2)$ | $\lambda_1=3/2$ |
| $\{1,2\}$ | $1$ | $(3/4,3/4,1/2)$ | $(1/2,1/2,0)$ |
| $\{1,3\}$ | $1$ | $(1/2,3/4,1/2)$ | $(3/4,0,1/4)$ |
| $\{2,3\}$ | $5/4$ | $(1/2,3/4,1/2)$ | $(0,3/4,1/2)$ |
| $\{1,2,3\}$ | $7/8$ | $(1/2,3/4,1/2)$ | $(3/8,3/8,1/8)$ |

The duals satisfy $\lambda\cdot d\ge p$ coefficientwise and $\sum\lambda_i=K_S$, and every listed vertex attains the maximum. The threshold table $r_{\rm req}(S;A)=1-(\delta-A)/(K_S(1+\delta))$ reproduces `r_1c,r_13,r_23,r_all` at $A=0$. On 2,000 random conditional $X\le c$ samples, cubic bounds and sector-trace bounds have maximum violation $0$.

### 1.3 Explicit cubic kernels, extremals, window, root caveat (`PROVED` finite matrices; Part 2, 30 PASS)

- For exact rational $(\alpha,\beta,\gamma)=(\frac1{100},\frac1{200},\frac1{500})$, $K(\alpha,\beta,\gamma)$ is symmetric, row-stochastic, strictly positive, $S_3$-cubic-invariant, with exact Walsh eigenvalues $(1,\alpha,\beta,\gamma)$ of weights $(0,1,2,3)$; $K^2$ has squared eigenvalues (semigroup).
- Extremal kernels at $X=c$ ($Z=1+\delta$): pure $A\,(\delta/3,0,0)\mapsto(r_{1c},r_c,r_{\min})$; pure $B\,(0,\delta/3,0)\mapsto(r_c,r_c,1)$; pure $C\,(0,0,\delta)\mapsto(r_{\min},1,r_{\min})$; $K_7(\delta/7)\mapsto(r_{\rm all},r_{\rm all},r_{\rm all})$. All are strictly positive with minimum entry $>0.1$.
- Bad endpoint $K_7(w_{\rm bad}= \delta/(4-3\delta))$ has $X=2.1363\times10^{-4}>c$, all twists $r_{\min}$, min entry $0.12499>0.1249$. Mid-window $K_7$ at $r=(r_{\min}+r_{\rm all})/2$ has $X>c$ and twists $=r$.
- **Exact root-positivity threshold for pure $A$:** the $T$-th root kernel with $\alpha=(\delta/3)^{1/T}$ is entrywise positive iff $\alpha^{1/T}<1/3\iff T<\log(3/\delta)/\log3=9.202\ldots$, i.e. **$T=1,\dots,9$ positive, $T\ge10$ non-positive**. $K_7(\delta/7)$, pure $B$, pure $C$ have positive $T$-roots for all tested $T\le14$ (all $T\ge1$ by $\beta,\gamma<1$).
- Finite spectral counterexamples verify $C_0$ (neutral $2\delta$), $C_1$ (three neutral states at gap 10 gives $z=1.362\times10^{-4}>\delta$), $C_2$ (flux in kernel of one twist gives $r_k=1$ while $X>c$), $C_3$ (two twists blind on span). These are positive-sector facts, not actual Wilson.

### 1.4 2D benchmarks and finite-group torus formula (`PROVED` formulas / `NUMERICAL` roots; Parts 3-4, 28 PASS)

- 2D $\mathbb Z_2$ threshold $s=\sqrt{L/2}=2.122598915422$; 2D SU(2) heat-kernel threshold from $\log\sum_{m\ge0}e^{-xm(m+2)}=c$ gives $x=3.0036175\ldots$, $s=2.122598950805$; difference $3.538\times10^{-8}$ matches `PRINCIPAL_FLUX` §6.1.
- Exact 2D SU(2) lattice torus formula $Z_n=e^{-\beta n^2}\sum_{m\ge0}[(2/\beta)I_{m+1}(\beta)]^{n^2}$ gives $D_n=4\log S_n-\log S_{2n}$ roots $D_n=2/137$:
  \[
  \beta_1=0.01458980046,\quad \beta_2=1.02559958535,\quad \beta_3=2.72510559700,\quad \beta_4=4.71693326013,
  \]
  matching report to $<5\times10^{-8}$.
- **Direct nonabelian finite-group brute force** (gauge-fixed $2\times2$ torus, $5$ free links): $S_3$ ($6^5=7,776$ configs at $\beta=0.3,0.7,1.2$) and $D_4$ ($8^5=32,768$ configs at $\beta=0.4,0.8$) match $Z=\sum_R(a_R/d_R)^4$ to $<10^{-12}$ and reproduce the quoted values $1.048414107862,1.315643852216,2.384676443295$ ($S_3$) and $1.083682318271,1.385167290588$ ($D_4$). The wrong formula $\sum_R a_R^4$ differs by $6.6\times10^{-4}$ to $0.68$; $D_4$ center split $Z_{\rm even}=1.083571124577, Z_{\rm odd}=0.000111193694$ at $\beta=0.4$ is exact to $10^{-12}$. This independently confirms the report refutation.

### 1.5 Independent strong-coupling twisted series through $\beta^8$ (`PROVED` exact rational; Part 5, 24 PASS)

From regenerated minimal clusters and our independent exact spin-network contraction (`spin_eval.py`: degree-2 $\frac12\delta$/$\frac12\varepsilon\varepsilon$ tensors; degree-4 SU(2) Weingarten $1/3,-1/6$ tensor; generic Fraction elimination) we reproduce every report aggregate:
\[
K^{(1,1,1,1)}=(\tfrac32,1,1,\tfrac12,1,\tfrac12,\tfrac12,0),\quad K^{(1)^6}=(4,\dots,4),\quad
K^{(1)^8}=(\tfrac{27}8,\tfrac{17}8,\tfrac{17}8,\tfrac98,\tfrac{17}8,\tfrac98,\tfrac98,\tfrac38),
\]
$K^{(2,2,2,2)}=8/27$ (all $k$), and $K_{4^4}^{(1)^6}=64$; hence exact $\beta^8$ series
\[
\log Z^{\rm nb}_{2^4}=\tfrac3{32}\beta^4+\tfrac3{64}\beta^6-\tfrac{23}{55296}\beta^8,\quad
\log Z^{\rm nb}_{4^4}=\beta^6-\tfrac14\beta^8,
\]
\[
D_4(S=2)=\tfrac32\beta^4-\tfrac14\beta^6+\tfrac{841}{3456}\beta^8,\quad
\log r_{1,3,7}=-\tfrac{1,2,3}{32}\beta^4+\tfrac{1,2,1}{192/96/64}\beta^6-\tfrac{17,31,7}{3072/3072/512}\beta^8,
\]
all exact. Order-8 roots: $D_4(S=2)=2/137$ at $\beta_*=0.315276$; $8\log Q=2/137$ at $\beta=0.447263$.

**Corrected sector series (`PROVED`):**
\[
p_0=1-\tfrac3{64}\beta^4+\tfrac1{128}\beta^6-\tfrac{25}{4096}\beta^8,\quad
p_1=\tfrac1{64}\beta^4-\tfrac1{384}\beta^6+\tfrac{19}{12288}\beta^8,
\]
\[
p_2=\tfrac1{2048}\beta^8+O(\beta^{10}),\quad p_3=O(\beta^{10}),\quad Q=1+\tfrac3{64}\beta^4-\tfrac1{128}\beta^6+\tfrac{17}{2048}\beta^8,\quad 8\log Q=\tfrac38\beta^4-\tfrac1{16}\beta^6+\tfrac{59}{1024}\beta^8.
\]

---

## 2. Errata, artifact flags, and dependency ledger

| ID | Type | Location | Finding / correction |
|---|---|---|---|
| E1 | `ERRATUM` (`PROVED`) | `research/TWIST_SERIES.md` §2 (lines 42, 94) | Weight-1 flux probability prints $p_1=(1+r_1-r_3+r_7)/8$ and series $\frac14-\frac1{128}\beta^4+\frac1{768}\beta^6-\frac{19}{24576}\beta^8$. Wrong sign ($+r_7$); correct is $(1+r_1-r_3-r_7)/8=\frac1{64}\beta^4-\frac1{384}\beta^6+\frac{19}{12288}\beta^8$ with zero constant; printed row violates $p_0+3p_1+3p_2+p_3=1$ ($15/8+O(\beta^4)$). report §2 repeats the formula as agreeing. |
| E2 | Missing artifact (`ERRATUM`) | `the working archive` §5; `data/`; `src/build_series_corrected_o8.py` | Named `.bin` cluster files absent; documented reproduction fails `FileNotFoundError`. We restored minimal `SMAX=8` files in `the working archive` via `regen_clusters.sh` (needs `clang`); exact coefficients reproduced. |
| E3 | Dependency note | all report scripts | Python 3.9 stdlib only; `clang` optional for E2 only. No external network, no pip packages, deterministic PRNG seed 38067 where used; Part 5 inputs are the regenerated `.bin` files with SHA-256 in `manifest.json`. |
| E4 | Minor numeric rounding | report `δ=1.220777633837710765e-4` | 70-digit value is `1.2207776338377107628e-4`; agree to 19 digits. No substantive change to any threshold (`r_min` etc. unchanged at quoted precision). |

---

## 3. Consumer bridge and exact labels

- **C04 internal:** E1 must be propagated by the Campaign Chief to any sector-series budget derived from `TWIST_SERIES` $p_1$; use the corrected $p_1$ coefficients above. The LP/per-orbit table (Part 1) and kernel extremals (Part 2) are independently certified for sector-budget decisions and C02/C03 transfer.
- **C02/C03:** the dictionary/LP/root-threshold proofs are finite-$N$ exact; continuum copies remain `PROVED-CONDITIONAL` on sector-resolved `(P_sec)`. The 2D benchmarks delimit which 2D/strong-coupling constants cannot be lifted to 4D principal boxes.
- **Public correction:** do not cite `TWIST_SERIES` printed $p_1$ row or claim `build_series_corrected_o8.py` runs as deposited; cite this rerun / corrected row and note `regen_clusters.sh`.
- **Labels:** `PROVED` - finite/exact identities, LP/duals, kernel matrices/eigenvalues/positivity, exact rational series coefficients and normalization violation; `NUMERICAL` - decimal constants, roots $D_n$, $\beta_*$, 2D thresholds; `COUNTEREXAMPLE` - finite positive-sector spectral witnesses and kernel window in the cubic-symmetric positive class (not actual Wilson); `ERRATUM` - E1/E2; `OPEN` - actual 4D SU(2) Wilson principal-box values, $(B^\circ)/(B_{\rm tun})/E$, continuum mass gap.

**Reproduce:** `cd the working archive && sh regen_clusters.sh && sh run_all.sh` (expected `PASS=115 FAIL=0`; `python3 make_manifest.py` refreshes hashes). Pure-stdlib scripts read only local generated outputs/L2/L4 cluster binaries; `out/part*.json` carry machine-readable tables and `out/all_checks.log` the full PASS log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
