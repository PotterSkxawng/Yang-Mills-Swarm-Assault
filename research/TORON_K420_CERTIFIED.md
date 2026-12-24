# Certified K=420 full SO(3)-invariant degree-4 toron Ritz intervals, Ω_allow > 6.5455, and all-β exclusion β ≥ 0.0882060

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact integer/rational computation, reduced constant-mode model): the full SO(3)-invariant trial space **K = 420 = 210 even \(P(G)e^{-a\operatorname{Tr}G}\) + 210 odd \(\det(V)P(G)e^{-a\operatorname{Tr}G}\)** (degree ≤ 4 in the six entries of \(G=VV^T\) in both parity sectors; \(a=11/10\), \(\beta=1\)) is certified by exact integer generalized Ritz matrices and exact integer symmetric inertia at 73 rational split points \(b_i\in \mathbb Z/10^6\). Exactly 72 multiplicity clusters partition all 420 Ritz eigenvalues; every upper endpoint is within \(2\times10^{-5}\) of its cluster mean, and legal boundaries give exact counts \(N(b_i)=\text{start}_i\) across all 18 SO(2)-weight blocks (dims \(36,50,50,28,24,10,8,2,2\) per parity). Ground cluster is the unique even state in \([3268219/10^6,\,1634111/500000)\). Full table: `k420_cert.json`.
  2. `PROVED` (exact rational inequalities): exact rational trace lower bound
     \[
     B_{420}(1)/\delta_{\rm ub}=696.136142\ldots\quad(>696.13\text{; independent Fraction check }696.136128),
     \]
     improving 684.827802 (K=238) and 680.315562 (K=210 even-only, a=1); certified
     \[
     \Omega_{\rm allow}(1)=\log(B_{420}(1)/\delta)>13091/2000=6.5455
     \]
     (exact certificate \(B_{\rm lb}>\delta_{\rm ub}\sum_{n\le90}(13091/2000)^n/n!\); the 6.5456 test fails), improving 6.528/6.52917 and 6.5225.
  3. `PROVED` (exact scaling + exact rational transfer, all \(\beta\)): with \(V=\beta^{-1/3}X\), \(\lambda_j(\beta;a_0\beta^{2/3})=\beta^{-1/3}\lambda_j(1;a_0)\). For \(X=224647/100000\) and
     \[
     \beta_0=1/X^3=\frac{10^{15}}{224647^3}=\frac{1000000000000000}{11337097192088023}=0.0882060004476\ldots,
     \]
     exact rational certificate \(B_{\rm lb}(\beta_0)/\delta_{\rm ub}=1.000035>1\) gives **failure of reduced \((B^\circ)\) for every \(\beta\ge\beta_0\)** in the local constant-mode model; strictly improves \(883/10000=0.0883\). Fixed-point checks: \(\beta=89/1000\Rightarrow1.033651\), \(177/2000\Rightarrow1.012353\), \(883/10000\Rightarrow1.003858\).
  4. `PROVED` (min-max consequence, reduced model): any bounded SO(3)-invariant added potential \(U\) with dimensionless oscillation \(\Omega<\Omega_{\rm allow}\;(=6.5455\text{ certified})\) cannot lift \((B^\circ)\) at \(\beta=1\), since \(\theta(\widehat H_{\rm cl}+U)\ge e^{-\Omega}B_{420}\). This covers \(U_{1\ell}\) (\(\Omega_{1\ell}=2.066494\)) and minimal \(V_{nz}\) extensions (\(\Omega_{nz}=3.374904\)) with a wider margin.
  5. `OPEN` scope: actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})/E\), mass gap and Clay remain `OPEN`; compact-quotient analytic transfer below the inherited cutoff remains `PROOF SKETCH WITH GAPS`. No actual-Wilson theorem is claimed.
- **Scope:** reduced constant-mode / local-chart torus model of \(\widehat H_{\rm cl}(\beta)=-(4\beta)^{-1}\Delta_V+\beta W(V)\), \(W=e_2(G)\); testbed/model statement only unless explicitly labeled.
- **Constants:** \(\delta_{\rm ub}=299496671767418955169254424488619/2453326989829450063458870227097354240\), \(\delta_{\rm lo}=507779836029234464933563051/4159478531998877723661057392640\); \(\beta_0=1000000000000000/11337097192088023\); \(X=224647/100000\); \(\Omega>13091/2000\); \(B/\delta=696.136142\); K=420, 72 certified clusters.
- **Files:** `REPORT.md`, `cert_k420.py`, `cert_k420.log`, `k420_clusters.json`, `k420_cert.json`, `checks.py`, `checks.log`, `lib/` (credited exact engine/inertia/certlib), `blocks_lib.py`, probes.
- **One-line public summary:** certified K=420 full-invariant degree-4 toron Ritz spectrum and all-β threshold.
- **Opening exploited:** prior K=210 even-only and K=238 (O28 odd) certificates plus the exact integer Wishart/Ritz engine; extended the odd sector from 28 to 210 states (K=420), made the spectral certificate a complete two-sided partition, and sharpened the exact trace, Ω_allow and all-β constants.
- **Ledger item moved:** C03-L1 - rigorous Ritz/interval certification K ≥ 210 (degree ≤ 4) across all beta sectors with exact rational inertia/Sylvester certificates: moves from `OPEN` to `PROVED` (exact computation) in the reduced local-chart model at K=420, with new certified constants and an explicit obstruction threshold.

---

## 1. Trial space and exact matrix engine

Write \(G=VV^T\) (\(3\times3\) symmetric, six entries) and \(W(V)=e_2(G)=\sum_{i<j}(G_{ii}G_{jj}-G_{ij}^2)\). Physical SO(3) row-invariant states split into even and odd parity under \(V\mapsto -V\):
\[
\mathcal K_{420}=\underbrace{\operatorname{span}\{P(G)e^{-a\operatorname{Tr}G}:\deg P\le4\}}_{\text{even, }K=210}
\;\oplus\;\underbrace{\operatorname{span}\{\det(V)P(G)e^{-a\operatorname{Tr}G}:\deg P\le4\}}_{\text{odd, }K=210},\qquad a=11/10.
\]
Prior work used 210 even states and at most 28 odd states (O28 = \(\det V\) times degree ≤2); the 210-dimensional odd sector is new here. For the full K=420 space and \(\beta=1\), exact integer numerator matrices \((S,H,D_S,D_H)\) with entries \(S_{ij}/D_S,H_{ij}/D_H\) are built from exact integer Wishart moments (earlier report lineage engine via earlier report `lib/`); no floating point enters matrix entries.

The 210 monomials in each parity are exactly decomposed into SO(2)-weight blocks of dimensions \((36,50,50,28,24,10,8,2,2)\) by the row-rotation subgroup rotating rows 1-2. The blocks are orthogonal in the \(S\)-inner product by SO(2) weight: a Gaussian expectation of a polynomial of nonzero SO(2) weight vanishes identically, so the generalized Ritz pencil is block diagonal exactly; within each weight block, real and imaginary parts of weight-\(w>0\) polynomials are both retained. (This is the same exact-weight construction verified against direct full-210 diagonalization in prior work.)

## 2. Exact two-sided interval certification

Let \(A_\mu = 10^6 D_S H-\mu D_H S\) for integer \(\mu\) (so rational point \(\mu/10^6\)). By Sylvester inertia of the symmetric pencil, \(n_-(A_\mu)=\#\{\lambda<\mu/10^6\}\), \(n_0(A_\mu)=\#\{\lambda=\mu/10^6\}\). The certifier computes exact integer inertia (`inertia_fast`, fraction-free symmetric elimination with positive-gcd rescaling, zero-pivot congruence) on all 18 blocks and sums counts.

Floating Jacobi eigenvalues of the blocks propose a sorted clustering (tolerance \(10^{-6}\), 72 clusters). Starting from \(b_0=3268219/10^6\), for each cluster \(i\) a rational upper split \(b_{i+1}\in\mathbb Z/10^6\) is found with \(n_-(b_{i+1})=n_-(b_i)+\text{mult}_i\) and \(n_0=0\) at every split. The resulting 73 thresholds \(b_0<b_1<\cdots<b_{72}\) certify
\[
\#\{\lambda\in[b_i,b_{i+1})\}=\text{mult}_i,\qquad \sum_i \text{mult}_i=420,\qquad b_{72}=7968627/250000,
\]
with every upper endpoint \(b_{i+1}\) within \(2\times10^{-5}\) of the cluster mean. Thus all 420 Ritz eigenvalues are bracketed by exact rational intervals with certified multiplicities; the full 72-row table, parity composition and rational endpoints are in `k420_cert.json`. Selected rows (start, mult, interval, mean):

| idx | mult | parity | certified interval | float mean |
|---:|---:|---|---|---:|
| 0 | 1 | even | [3268219/1000000, 1634111/500000) | 3.268220086 |
| 1 | 5 | even | [1634111/500000, 1201121/250000) | 4.804482458 |
| 2 | 1 | even | [1201121/250000, 640337/125000) | 5.122694817 |
| 6 | 1 | odd | [871943/125000, 6975547/1000000) | 6.975545450 |
| 13 | 5 | odd | [4507247/500000, 9014497/1000000) | 9.014495824 |
| 37 | 9 | odd | [2715459/200000, 6788649/500000) | 13.577296635 |
| 71 | 1 | odd | [6374901/200000, 7968627/250000) | 31.874506585 |

Note the odd ground cluster at index 6 (6.975545) lies strictly below the inherited O28 odd ground 6.987485897, as required by Ritz monotonicity of the enlarged odd space.

## 3. Exact trace lower bound and Ω_allow

For each excited state \(j\ge1\) (all 419 eigenvalues except the unique even ground cluster), \(e^{-\lambda_j}>e^{-b_{i(j)+1}}\). Each \(e^{-y}\) is bounded below exactly by splitting \(y=2^k z\) (\(z\le1\)), taking the odd 101-term alternating Taylor partial sum (a rational lower bound), truncating to 60 decimal digits, and squaring \(k\) times with floor division. Exact rational \(\delta\) bracket (alternating series for \(e^{1/8192}-1\)):
\[
\frac{507779836029234464933563051}{4159478531998877723661057392640}<\delta<
\frac{299496671767418955169254424488619}{2453326989829450063458870227097354240},
\]
with \(122077/10^9<\delta<122078/10^9\). Exact scaled sum gives
\[
\frac{B_{420}^{\rm lb}(1)}{\delta_{\rm ub}}=696.1361421039\ldots\;(696.136142),
\]
and exact rational comparison against the partial sum \(\sum_{n=0}^{90}T^n/n!<e^T\) proves \(\log(B_{420}^{\rm lb}/\delta_{\rm ub})>13091/2000=6.5455\); the test at \(4091/625=6.5456\) fails. Comparison table:

| certificate | K | B_lb/δ_ub | Ω lower bound |
|---|---:|---:|---:|
| prior K=210 even-only, a=1 | 210 | 680.315562 | 6.5225 |
| prior K=238 (even 210 + O28 odd), a=6/5 | 238 | 684.827802 | >6.528 (float 6.52917) |
| **this work, K=420 full both parities, a=11/10** | **420** | **696.136142** | **>6.5455** |

## 4. All-β transfer and certified threshold

Under \(V=\beta^{-1/3}X\), \(\widehat H_{\rm cl}(\beta)=\beta^{-1/3}\widehat H_{\rm cl}(1)\) and the trial spaces map with \(a(\beta)=a_0\beta^{2/3}\); hence for every \(j\le K\), \(\lambda_j(\beta;a_0\beta^{2/3})=\beta^{-1/3}\lambda_j(1;a_0)\) and \(B_K(\beta)=\sum_{j\ge1}e^{-\beta^{-1/3}\lambda_j(1)}\) is nondecreasing in \(\beta\). For rational \(X>0\) and \(\beta_0=1/X^3\), \(\lambda_j(\beta_0)\le X b_{i(j)+1}\); exact scaled sums certify:
- \(X=224647/100000\), \(\beta_0=10^{15}/224647^3=1000000000000000/11337097192088023\approx0.08820600045\): \(B_{\rm lb}/\delta_{\rm ub}=1.000035>1\);
- one grid step above (\(X=224649/100000\), \(\beta\approx0.088203645\)): ratio \(0.999935<1\) (the certificate does not close there; this is not a proof of \((B^\circ)\) below \(\beta_0\)).
- fixed-\(\beta\) checks: \(\beta=89/1000\), \(X=11199/5000\), ratio 1.033651; \(\beta=177/2000\), \(X=561/250\), ratio 1.012353; \(\beta=883/10000\), \(X=22457/10000\), ratio 1.003858; \(\beta=1\), \(X=1\), ratio 696.136142.

Thus `PROVED` in the local constant-mode model: **\((B^\circ)\) fails for every \(\beta\ge1000000000000000/11337097192088023\)**, improving the previous certified \(883/10000=0.0883\). The numerical root of the K=420 Ritz lower-bound trace is \(\approx0.0882060\); no claim is made that \(\beta_0\) is the exact critical value, because a lower-bound Ritz trace cannot prove positivity below threshold. Compact-quotient analytic transfer remains inherited `PROOF SKETCH WITH GAPS`.

## 5. Red-team checks and inherited constants

`checks.py` → `checks.log` reports **19 PASS / 0 FAIL** (pure stdlib, ~42 s): structural validation of all 72 clusters (contiguous indices 0..420, consecutive rational endpoints, means inside, parity totals 210+210, unique even ground); independent re-derivation of the \(\delta\) bracket; independent exact Fraction 101-term Taylor recomputation of \(B_{\rm lb}(1)/\delta_{\rm ub}=696.136128\) (vs 696.136142 via 60-digit fixed point) and \(>696.13\); independent 45-digit check of the all-β inequality at \(X=224647/100000\) (ratio 1.0000346); exact check that \(1/X^3<883/10000\); `inertia_fast` against Fraction LDLᵀ on 60 random symmetric matrices and on real m=7,8 blocks at all 73 split points; reproduction of the inherited O28 odd ground 6.987485897 at \(a=6/5\) and its float sum/δ 13.2443; reproduction of the earlier report/earlier report erratum constant 684.83.

## 6. Consumer bridge and honest scope

In the constant-mode min-max lemma, any bounded SO(3)-invariant added potential \(U\) with oscillation \(\Omega<\Omega_{\rm allow}(420,1)\) satisfies \(\theta(\widehat H_{\rm cl}+U)\ge e^{-\Omega}B_{420}>\delta\), so \((B^\circ)\) cannot be restored at \(\beta=1\). The certified allowance rises to 6.5455 (from 6.354 / 6.5225 / 6.528), widening the exclusion of controlled \(U_{1\ell}\) and canonical \(V_{nz}\) extensions. The all-β obstruction now covers every \(\beta\ge0.0882060\) in the local chart. Nothing here proves actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})/E\), compact-quotient transfer below the inherited cutoff, nonperturbative toron determinants, or the mass gap: those remain `OPEN`. No toy or finite-model result is presented as actual Wilson.

## 7. Reproducibility and credits

From this directory, pure Python 3 standard library only, deterministic:
- `python3 cert_k420.py` (~199 s) → `cert_k420.log`, `k420_clusters.json`, `k420_cert.json`; `--reuse` reruns the trace/all-β section from saved cluster certificates (~184 s? see log; clusters recomputation ~124 s plus trace).
- `python3 checks.py` (~42 s) → `checks.log` (**19 PASS / 0 FAIL**).
Internal read-only reuse credited: exact Wishart/Ritz engine, fraction-free inertia and rational bound library from the prior K=210/K=238 campaign lineage (earlier report via earlier report), and the SO(2) weight-block basis construction; no external unlicensed material was copied. Exploration probes `probe_odd.py`, `probe_threshold.py`, `probe_scan_a.py` motivated the width choice \(a=11/10\) (float scan: a=1 even B/δ 680.71; a=11/10 680.62+15.52 odd = 696.14; a=6/5 687.24; a=5/4 680.07; a=9/8 694.67).

**Label summary.** `PROVED` (exact rational/integer certificates, reduced constant-mode model): K=420 SO(2)-block exact matrices; 72 exact cluster intervals covering all 420 eigenvalues; \(B_{\rm lb}/\delta_{\rm ub}=696.136142\); \(\Omega_{\rm allow}(1)>6.5455\); all-β failure for \(\beta\ge10^{15}/224647^3\); min-max added-potential exclusion of oscillation <6.5455. `OPEN`: actual 4D SU(2) Wilson quantities, compact-quotient analytic transfer, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
