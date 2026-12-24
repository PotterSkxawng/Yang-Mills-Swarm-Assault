# Certified rational-interval replication engine and adversarial audit of report constants

**Theme:** principal (certified computation / replication audit). **Scope:** independent pure-stdlib exact and interval verification of key earlier working reports constants, series, operator certificates and counterexamples. No external unlicensed material was used. **Labels:** `PROVED` (exact finite arithmetic or certified rational-interval enclosure), `NUMERICAL` (double precision with explicit tail bound), `COUNTEREXAMPLE` (explicit finite witness), `OPEN` (actual 4D SU(2) Wilson targets).

## 0. Result

A reusable pure Python 3 stdlib computation engine was built and run as an independent replication suite: **222 PASS / 0 FAIL**, deterministic, reads no files, runtime about 3.6 seconds.

- **Engine (`engine.py`):**
  - exact rational interval arithmetic `RIV` with outward-rounded `Fraction` endpoints;
  - rigorous `sqrt` (integer square root scaling), `exp` (halving to \(|y|\le 1/2\), Taylor series with explicit remainder bound, outward-rounded repeated squaring), `log` (binary reduction, `atanh` positive series with geometric tail), and `pi` (Machin alternating series with remainder bounds);
  - exact rational linear algebra: determinant, RREF/rank, Faddeev-LeVerrier characteristic polynomial, exact Sylvester inertia (including 2×2 hyperbolic pivots), polynomial arithmetic and Sturm real-root counts;
  - exact truncated power series over `Fraction`, including Bessel series \(I_m\), ratio series \(\rho_j=(2j+1)I_{2j+1}/I_1\), products, powers and inversion.
- **Independent verification suite (`checks.py` → `checks.log`):** 222 `PASS`, 0 `FAIL`. It does not copy or import prior check suites.
- **Read-only wave snapshot (`audit_scan.py` → `audit_table.md`, `audit_table.csv`):** 500 report reports present at scan time; 323 declare PASS/FAIL counts; 273 ship `checks.py`; 83 have submission logs. Checked fresh-window claims (earlier report, 025, 044, 046, 070, 133, 140/141/146/147, 149, 183) all survive exact replication; no mathematical error was found in the checked claims.

## 1. Verified constants and certified enclosures (`PROVED`)

With \(c=1/8192\), \(\delta=e^c-1\), \(a_*=\log(1/\delta)\):

| Quantity | Certified interval / identity | Result |
|---|---|---|
| \(\delta\) | \([0.000122077763383771076503519670,\ 0.000122077763383771076503519671]\) | contains `1.220777633837710765e-4`; \(\delta>c\), \(\delta-c>c^2/2\) |
| \(a_*\) | \([9.0108523115021573060907973,\ 9.0108523115021573060907974]\) | contains `9.010852311502157306` |
| \(G(1/450)=2\log(15+4\sqrt{14})\) | \([6.80016882822667900140,\ 6.80016882822667900141]\) | \(<a_*\) |
| \(M_\infty=1-e^{-2c}\) | \([0.00024411082510278348,\ 0.00024411082510278349]\) | \(<1/4096\) |
| \(\log(7/\delta)\), \(\log(3/\delta)\) | \(10.956762460557470611\ldots\), \(10.109464600170266\ldots\) | exact ordering |

**2D SU(2) Wilson theta tower** (rigorous geometric tail bound):
\(L(x)=\sum_{m\ge1}e^{-x m(m+2)/3}\) satisfies \(L(0.48656950)>1>L(0.48656951)\) (zero-free boundary \(x_0\)), and \(L(9.010852611921)>\delta>L(9.010852611922)\) (tuned threshold \(x_B\)). Certified \(M_{\rm eff}(x_B)\in[1.0000003004189952707629756,1.0000003004189952712636741]\); \(x_B-a_*\) and \(\log M_{\rm eff}(x_B)\) agree to the reported digits (both contain \(3.0041895\ldots\times10^{-7}\)), with \(M_{\rm eff}-1=3.0041899527\ldots\times10^{-7}\) (the difference is \(\tfrac12(\log M_{\rm eff})^2=4.51\times10^{-14}\)). The bare-edge excess is strictly positive:
\(X(a_*)-c\in[3.66700207887675347\times10^{-11},3.66700207887675348\times10^{-11}]\), matching \(e^{-8a_*/3}(1+o(1))\). Also \((M_{\rm eff}-1)e^{5x_B/3}\in[1.0000000007376293,1.0000000007409626]\).

**4D free massive gluon benchmark (`NUMERICAL`, explicit tail bound):** evaluating \(X_T(M)=6\sum_{n\in\mathbb Z^3\setminus\{0\}}-\log(1-e^{-\sqrt{M^2+\pi^2|n|^2}})\) with \(|n_i|\le18\) and a shell tail bound \(\le1.3\times10^{-21}\) gives \(X_T(14.19973478308937)-1/8192=2.18\times10^{-15}\), monotone bracket at \(M_*\pm10^{-6}\), \(q=\sqrt{M_*^2+\pi^2}=14.543110819600\), \(q-a_*=5.5322585081\), \(M_{\rm eff}=252.714023648\); at \(M=13.9\), \(q-a_*=5.239748>0\) but \(X_T=1.598101\times10^{-4}>c\).

**Toron chart arithmetic:** \(\sqrt3\pi=5.44139809270265355178\ldots\); \(\Omega_{nz}=\sqrt3\pi-\Omega_{1\ell}=3.37490394176065355178\ldots\); clip-chart value \(-1.0211614543623267\ldots\) versus physical \(-3.37490394176\ldots\), mismatch \(2.35374248739832677\ldots\), confirming the printed-chart correction (no Ritz constant changes). Oscillation \(3.37490<\log(574.883061)=6.35416664794<6.354167\) and \(\lambda_1+\Omega_{nz}=8.2086677398<a_*\).

## 2. Adjudicated formulas and counterexamples

- **Product-Gaussian coherence (`PROVED`/`COUNTEREXAMPLE`):** exact aligned-pair \(R(n')/n'^3=2(1-2/n')^2/(3+10/n')\) gives \(1/11,4/21,9/34\) at \(n'=4,6,8\), limit \(2/3\), and exact identity \(R(n')-2/3=(24-44n')/(3n'^2(3+10/n'))<0\). The claimed \(C=2\) formula \(2(1-2/n')^2/(1+14/n')\) equals \(121/114>1\) at \(n'=24\) and tends to \(2\), refuting it at \(n'^3\); the claimed \(10/9\) exceeds the true pair limit \(14/15>13/37\). Single-edge Hermite law \((2^m-2)/(2^m-1)\) checked at \(m=2,3,4,5,8\).
- **Seam / \(C_{\rm sec}\) / Gram / R9 (`PROVED`):** `W_actual(n')=64n'^3-216n'^2+248n'-97` yields \(47,1535,7439,20831\) at \(n'=2,4,6,8\); `R_w(n')=4n'^3-18n'^2+28n'-15` yields \(1,65,369,1105\); \(C_{\rm sec}\) limits at \(\rho=1/2\) are \(6,10,14,18\). earlier report scalar-block identities \(\alpha_{\rm SDPI}=\alpha_D/(1-\kappa)\), \(\delta^2=\alpha_D\beta_0\kappa/(1-\kappa)^2\), \(C_B^{\min}=C_B^{\rm fib}=\beta_0/(1-r\kappa)\) checked for four rational blocks; two-channel erratum \(T>0\) with \(\kappa=1/4,\beta_0=\beta=1<4/3\) verified. R9 values \(K_1^*=1/2\), \(\varpi_{\max}=e^{-\phi}/\phi^2=0.0757393348\ldots\), \(K_\infty=2K_1\), weighted threshold \(3/2=4(3/8)\), \(E_W=1/16\), \(\varpi_{\rm cert}=0.4697065\ldots\) verified.
- **Exact beta-series and Borel tables (`PROVED` exact `Fraction`):** independently reproduced from Bessel ratio series:
  \[
  E[\chi_{1/2}]=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}+\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
  +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}-\frac{5694677477\beta^{18}}{547930452787200}+\cdots
  \]
  including all-half \(\beta^{16}=-4103867/11415217766400\), \(\beta^{18}=-5675871557/547930452787200\), mixed terms summing to \(161/2717908992\) at \(\beta^{16}\), cost≤16 partial at \(\beta^{18}\) \(=-2733896513/136982613196800\). Borel numerals: area amplitudes \(c_A=(1/8,1/8,21/32,77/512,89/64,15007/4096,41081/16384)\) give \(E_{\lim}/\pi=(16,512,13440,14784,637952,7683584,23662656)\); all-half cumulative cost≤16 \(=8,350,288\), full cumulative cost≤16 \(=8,372,560\) including mixed \(11,520+10,752\); full cost≤18 \(=32,035,216\); \(C_{\log}^{(\le16)}(t=2)=-8,372,560/\pi\). earlier report exact composition rational identities all verified (including \(\pi C_{\log(1+G)}=-8372560/266043\), \(\pi E_{u,\log}=3305810619368/23592959283\), variance model \(\pi C=4454888469920/18830224999581507>0\) and \(\pi E_u=-6839238382096656752/556627727729295874089\)); lateral jump \(16,745,120\); Wall-II constants \(c_*=3\pi^2/11=2.691710291206\ldots\), \(s=0.257511806833\ldots\), \(2^{(1-2/c_*)40}=1242.576935\ldots\), \(8\times=9940.615482\ldots\).
- **Finite-family counterexamples (`COUNTEREXAMPLE`):** moments-equal/differ-at-\(M+1\) pairs for \(M=1,\dots,5\) verified; PTE(4,3) difference \(720/28561\); Newton \(e_4=(480,660)/28561\); earlier report R1 family \(L_N(1/2)>32\) at \(N=10\), limit \(2^{-t}\); floor-compatibility equivalence verified exhaustively on a finite grid plus example \(T_6=4\ne3T_2=3\); earlier report 2(a) limits \(513/1024,257/1024\); 2(b) cloud \(4.6031192110433541268\times10^9>4.6\times10^9\) while \(L_N(1)\le2.6422\times10^{-5}<c\); earlier report \(L=\log(21/19)=0.10008345855698253649\ldots\), rigorous \((21/19)^{10}>e\), chain \(6L/\sqrt7>3/(5\sqrt7)>5/27>1/(2e)\) via \(e>27/10\) and \(81^2>25^2\cdot7\), exact cyclotomic \(h\bar h=7\) in \(\mathbb Z[\zeta_7]\), \(f_\pm\) positivity/normalization/KP norm \(e/20<7/50\).
- **Sharp compression theorem (`PROVED`):** for \(\lambda=Ma^2b/(2a-b)\), the polynomial \(Q(d)=a^2b^2d^2-b^2(\lambda+a^2)d+\lambda^2\) has exact double zero at \(d^*=a/(2a-b)\in[1/2,1]\) for five rational \((a,b)\) samples, with \(Q(1)\ge0\), \(\lambda\ge b^2\); extremal 2×2 determinant zero at \(d^*\). Sharp-tail ratio identity and improvement factor \(4-r\in(3,4)\) verified.
- **Wall-bridge / channel / cube-graph checks (`PROVED`):** \(15\log(3/2)=6.081976621622465729\ldots>2/137\); \(\max(7-w,7-d+\kappa)=7-\min(w,d-\kappa)\) on 504 cases, \(\sigma<2\iff w\ge6,d\ge6\) at \(\kappa=0\), minimal subtraction \(\{0,4,5\}\); cube independence polynomial \(P(1)=532956\), 78 vertices, 1062 edges, Sturm count 8 negative real roots and 0 positive roots.

## 3. Clarifications and audit flags

1. **Borel sign convention:** \(C_{\log}^{(\le16)}(t=2)=-8,372,560/\pi\); the magnitude numerator is \(+8,372,560\). Keep the minus on \(C_{\log}\) and the positive cumulative numerator distinct.
2. **\(M_{\rm eff}-1\) vs \(\log M_{\rm eff}\):** at \(x_B\), \(M_{\rm eff}-1=3.0041899527\ldots\times10^{-7}\) while \(\log M_{\rm eff}=x_B-a_*=3.0041895014\ldots\times10^{-7}\); the difference is \(\tfrac12(\log M_{\rm eff})^2=4.51\times10^{-14}\). Both reported figures are correct.
3. **earlier report:** the proof uses \(e>27/10\) to obtain \(1/(2e)<5/27<3/(5\sqrt7)\); direction confirmed.
4. **earlier report:** the clip-chart extension gives \(-1.021161454\ldots\) vs physical \(-3.3749039418\ldots\), mismatch \(2.353742487\ldots\); only chart text changes, no Ritz number changes.
5. **Wave hygiene:** a read-only scan of 500 report reports found 323 with declared PASS/FAIL counts, 273 with `checks.py`, 83 with submission logs; live-script failures noted by the wave ops scanner are not independently adjudicated here.

## 4. Reproducibility and labels

Pure-stdlib files: `engine.py` (interval/exact algebra/series engine), `checks.py` + `checks.log` (222 PASS / 0 FAIL, deterministic, no file reads, `python3 checks.py`), `audit_scan.py` + `audit_table.md`/`audit_table.csv` (read-only wave snapshot).

**Labels (once):** `PROVED` - exact rational identities and certified rational-interval enclosures above; `COUNTEREXAMPLE` - the verified refutations and finite-family witnesses; `NUMERICAL` - the 4D free-gas benchmark (double precision with explicit tail bound); `OPEN` - actual 4D SU(2) Wilson existence, mass gap, and all actual-Wilson inputs; Clay problem remains open. No actual-Wilson theorem or top-tier/a breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
