# report - E3 Exploit-Computation: R3 all-N closure impossibility and block-factor trade-off

**Slot:** report (Opening 9, E3 Exploit-Computation) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
No actual 4D SU(2) Wilson mass-gap or coarse-action membership claim is made. All finite-series kills below are exact formal germs at \(t=0\) (or formal power series in \(t\)), not nonperturbative actual-SU(2) counterexamples.

---

## 0. Verdict at a glance

1. **All-\(N\) exponential-closure impossibility (`PROVED`, analytic theorem).** For every finite \(N\ge1\), the exact one-step blocked single-plaquette marginal is **not** an \(N\)-coupling character exponential family \(q_\lambda\propto\exp(\sum_{k=1}^N\lambda_k\chi_k)\), even as an analytic germ at \(t=0\) / formal series matching all moments. The leading planar moment sequence is \(c_n=[t^{4n}]m_n(t)=(n+1)/((n+1)!)^4\); matching any \(N\)-coupling family forces \(c_n=[s^n]\exp(\sum_{k\le N}a_k s^k)\) for all \(n\), hence \(G(s):=\sum_{n\ge0}c_n s^n={}_0F_3(;2,2,2;s)=\exp(\sum_{k\le N}a_k s^k)\). Impossible: \(G\) is entire of order \(1/4\), while an exponential of a nonconstant polynomial has integer order \(\ge1\). The leading coefficients \(a_k=[s^k]\log G(s)\) are the exact leading couplings, and \(a_k\neq0\) (with alternating sign \((-1)^{k+1}\)) is verified exactly for \(k\le12\).
2. **Moment/Hankel rank obstruction (`PROVED` for finite-rank/finite-degree closures; precise caveat for exponential families).** A positive density of character degree \(\le N\) has \(E[\chi_m]=0\) for all \(m>N\), contradicting the exact nonzero leading moments \(m_n(t)=c_n t^{4n}+\cdots\) for every \(n\ge1\). A finitely supported/rank-\(r\) moment closure (Hankel rank \(\le r\)) cannot match the full exact character-moment sequence either: its Chebyshev-moment generating function is rational (constant-coefficient recurrence), while the exact leading moments \(c_n t^{4n}\) decay super-exponentially in \(n\). **Caveat:** an \(N\)-coupling exponential density is strictly positive on \([-1,1]\), so it too has infinite Hankel rank; a naive Hankel-rank argument alone does **not** kill \(q_\lambda\). The all-\(N\) kill is supplied by the leading moment-map/order theorem in item 1.
3. **Exact \(m_4/t^{16}\) (`PROVED`).** Every boundary-adjacent fine plaquette must carry the boundary spin \(n/2\) (link integration orthogonality); at total cost \(4n\) only the flat \(2\times2\) block with all four faces spin \(n/2\) contributes. Therefore
   \[
   m_n(t)=\frac{n+1}{((n+1)!)^4}\,t^{4n}+O(t^{4n+2}),\qquad
   m_4(t)=\frac{t^{16}}{41472000}+O(t^{18}),\quad \frac{1}{41472000}=\frac{5}{(5!)^4}.
   \]
   Exact checks: \(c_1=1/8,c_2=1/432,c_3=1/82944,c_4=1/41472000\).
4. **Explicit \(N=1,2,3\) first-unforced-moment kills (exact Fractions, `PROVED` formal series).** With \(\lambda_k=a_k t^{4k}+\cdots\):
   - \(N=1\): predicts \(m_2[t^8]=a_1^2/2=1/128\); exact \(1/432\); exact/pred \(=8/27\); mismatch \((1/432-1/128)=-19/3456=a_2\).
   - \(N=2\): predicts \(m_3[t^{12}]=a_1^3/6+a_1a_2=-5/13824\); exact \(1/82944\); ratio \(=-30\); mismatch \(=31/82944=a_3\).
   - \(N=3\): predicts
     \[
     m_4[t^{16}]=\frac{a_1^4}{24}+\frac{a_1^2a_2}{2}+a_1a_3+\frac{a_2^2}{2}
     =\frac{347}{11943936}=\frac{43375}{1492992000},
     \]
     versus exact \(1/41472000\); exact/pred \(=36/43375\); pred/exact \(=43375/36\approx1204.861\); mismatch exact−pred \(=-43339/1492992000=a_4\). (At total \(t\)-order \(16\), fusion forces \(\sum k_i\ge4\) while valuations force \(\sum k_i\le4\), so only leading \(\lambda\)'s enter.)
5. **\(\beta^{10}\) two-plaquette coefficient and report flag reconciliation (`PROVED` series; bent topology `QUOTE` exact enumeration report).** For the bent orthogonal adjacent coarse pair (coarse planes \((0,1)\) and \((0,2)\), sharing a coarse link), the connected holonomy correlation is
   \[
   E[\chi_{1/2}(W_{\partial P_1+\partial P_2})]-\tfrac12 a_1^2
   =6r_1^{10}+O(\beta^{12})=\frac{3}{524288}\beta^{10}+O(\beta^{12}),
   \]
   because \(r_1=I_2/I_1=\beta/4-\beta^3/96+\cdots\) (not \(\beta/2\)). The report §4 "factor 1024 flag" is a **mis-flag**: it confused \(r_1\sim\beta/4\) with \(t=2r_1\sim\beta/2\); \(6(\beta/2)^{10}=3\beta^{10}/512\) is the wrong normalization. For genuine \(\chi_1\chi_1\) adjacent/diagonal pair covariance, there is no \(t^{10}\) term at all, and exact enumeration through \(t^{12}\) gives zero covariance (joint amplitudes \(\{8:1/64,12:1/32\}\) equal the product \(m_1(t)^2\)); first possible connected pair term is cost \(\ge14\) (`OPEN`).
6. **All-\(b\) block-factor trade-off (`PROVED` formal germs; \(b=2\) optimal).** Planar \(b\times b\) leading marginals are \(m_n(\beta;b)=(n+1)r_n(\beta)^{b^2}+O(\beta^{\text{higher}})\). Matching \(a_1\) to one Wilson coupling gives
   \[
   \frac{a_2^{\rm exact}}{a_2^{\rm Wilson}}=\Bigl(\frac23\Bigr)^{b^2-1}\bigl(1+O(\beta^2)\bigr),\qquad
   a_2^{\rm Wilson}-a_2^{\rm exact}=2^{1-4b^2}\Bigl(1-\Bigl(\frac23\Bigr)^{b^2-1}\Bigr)\beta^{2b^2}+\cdots,
   \]
   strictly decreasing in \(b\): \(8/27,256/6561,(2/3)^{15},\dots\). At fixed total coarse factor \(S=b^K\), the final mismatched exponent \(S^2-1\) is factorization-independent, while every intermediate rung exponent \(b^{2j}-1\) is minimized by taking \(b=2\); the bump/leading ratio \(4b^2r_1(2.2)^4\) is \(0.7447\,(b=2)\) and already \(>1\) for \(b\ge3\) (\(1.6756,2.9788,4.6544,\dots\)). Thus no \(b\ge3\) helps: step-count saving is offset by exponentially worse non-Wilson mismatch, worse surface ordering, and (in the exact 2D benchmark) larger required fine coupling \(\sim b^2\). \(b=2\) is optimal among single-Wilson closures; none of these formal kills proves actual coarse-action membership for any \(b\) (`OPEN`).
7. **Series reconciliation (report vs earlier working reports), `PROVED` exact Fraction checks.**
   - Authoritative all-half amplitude sums \(A_4,A_8,A_{10},A_{12},A_{14},A_{16}=\frac18,\frac18,\frac{21}{32},\frac{77}{512},\frac{89}{64},\frac{15007}{4096}\) (supports \(1,16,96,308,3424,16568\)).
   - Corrected \(m_1(t)=\frac18t^4+\frac18t^8+\frac{21}{32}t^{10}+\frac{77}{512}t^{12}+\frac{89}{64}t^{14}+\frac{1216855}{331776}t^{16}+O(t^{18})\), where \(t^{16}\) includes report mixed-spin cost-16 terms \((10/81)t_{1/2}^4t_1^6+(3/256)t_{1/2}^{13}t_{3/2}\); all-half only has \(15007/4096\).
   - Corrected \(\beta\)-series:
     \[
     m_1(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
     +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
     +\frac{1515833\beta^{14}}{11890851840}+O(\beta^{16}).
     \]
   - **report vs report \(\beta^{16}\) reconciliation:** all-half \(\beta^{16}=-4103867/11415217766400\) (report); adding the report corrected mixed-spin terms \(10/81,3/256\) gives report's total \(-3427667/11415217766400\). The two statements are consistent; the report **total** includes mixed terms while report is all-half only. Using stale report mixed amplitudes \(612010/531441,263/2304\) gives the opposite-sign nonzero term \(+10072709/17832200896512\) and total \(+5126635471/24965081255116800\). Label: all-half \(\beta^{16}\) `PROVED`; total \(\beta^{16}\) `PROVED-CONDITIONAL` on the exact report mixed-spin amplitudes (report reports exact-agreement plus independent MC confirmation; report did not re-evaluate them by Gram).
   - **Refuted stale values:** earlier working reports `area12 235/1536`, `area14 1651/1152`, `area16 137023/36864`, wrong mixed amplitudes (52 mismatching orbits); earlier working reports first-closure area-10 count `36` (missing 60 cube-attached supports), `t^{10}=3/16`, `β^{10}=11/4423680`, `β^{12}=-3277/849346560`; report §4 `r_1\sim\beta/2` flag.

---

## 1. Conventions and proof components

Let \(\chi_n(U)=\operatorname{tr}_{n/2}(U)=U_n(\cos\theta)\), \(n\ge0\), be the SU(2) characters orthonormal under Haar: \(\int\chi_m\chi_n=\delta_{mn}\). Product rule \(\chi_a\chi_b=\sum_{c=|a-b|,\ |a-b|+2,\dots}^{a+b}\chi_c\) (parity \(c\equiv a+b\pmod2\)). Single-plaquette Wilson weight normalized: \(w_\beta(U)=\sum_{n\ge0}(n+1)r_n(\beta)\chi_n(U)\), \(r_n=I_{n+1}(\beta)/I_1(\beta)\), \(r_n(\beta)\sim(\beta/2)^n/(n+1)!\). Set \(t=2r_1(β)=2I_2/I_1\simβ/2\), so \(r_n\sim t^n/(n+1)!\). Also \(t_j=(2j+1)I_{2j+1}/I_1\): \(t_{1/2}=t\), \(t_1=3r_2\sim t^2/2\), \(t_{3/2}=4r_3\sim t^3/6\). Define \(m_n(t)=E_{A'_\beta}[\chi_n(W_P)]\).

**Lemma 1 (boundary-spin selection, `PROVED`).** In any connected fine support filling the \(2\times2\) coarse boundary, every fine face touching the boundary carries representation \(n\) when the boundary operator is \(\chi_n(W_P)\), and connectedness propagates the same label through the support. Every support has at least the four flat faces (area 4); any non-flat support has an extra face of label \(\ge1\) or larger area. Hence the lowest \(t\)-order contribution to \(m_n\) is the flat \(2\times2\) block with all four faces label \(n\), giving
\[
m_n(t)=\frac{n+1}{((n+1)!)^4}t^{4n}+O(t^{4n+2}).
\]
The planar \(2\times2\) network evaluation is \(1/(n+1)^3\) (i.e. face weights \((n+1)r_n\) product times \((n+1)^{-3}=(n+1)r_n^4\)); this reproduces exact \(n=1,2,3\) series in report/024/025. For general block factor \(b\), the planar network evaluation is \((n+1)^{1-b^2}\), giving \(m_n(\beta;b)\sim(n+1)r_n(\beta)^{b^2}\) (`PROVED` for \(n=1\), all \(b\), planar integral \(2^{1-b^2}\), report; for \(n=2\) leading term report §1.2).

**Lemma 2 (leading exponential-family moment map, `PROVED` formal).** Let \(q_\lambda\propto\exp(\sum_{k=1}^N\lambda_k\chi_k)\) match \(m_1,\dots,m_N\) as formal series in \(t\). By triangularity (linear term \(\int\chi_k^2=1\)), \(\lambda_k=a_k t^{4k}+\cdots\), \(k\le N\). For \(n\le N\), any product of \(\chi_{k_i}\) with \(\sum k_i< n\) has zero integral against \(\chi_n\) (highest-weight fusion), and every product with \(\sum k_i=n\) has \(\int\chi_n\prod\chi_{k_i}=1\) (unique top representation). Formation of \(m_n\) at order \(t^{4n}\) is unaffected by the normalization \(Z=1+O(t^8)=1+O(s^2)\) because the unnormalized numerator starts at order \(t^{4n}\). Hence with \(s=t^4\),
\[
c_n=[s^n]\exp\Bigl(\sum_{k=1}^N a_k s^k\Bigr)\quad(1\le n\le N),\qquad
c_{N+1}^{\rm pred}=[s^{N+1}]\exp\Bigl(\sum_{k=1}^N a_k s^k\Bigr).
\]
Equivalently \(a_1,\dots\) are recursively determined by \(1+\sum c_ns^n=\exp(\sum a_ks^k)\), i.e. \(a_k=[s^k]\log G(s)\), \(G(s)=\sum_{n\ge0}c_ns^n={}_0F_3(;2,2,2;s)\).

**Theorem 1 (all-\(N\) exponential closure impossibility, `PROVED`).** No finite \(N\)-coupling exponential family matches the exact blocked marginal as a formal series/analytic germ at \(t=0\). (This does not rule out matching only finitely many moments \(m_1,\dots,m_N\) at a fixed coupling, which is generically solvable by the implicit function theorem; it rules out any fixed-\(N\) exponential representative of the full marginal.) *Proof.* Suppose it did. Then the leading coefficients satisfy \(c_n=[s^n]\exp(P_N(s))\) for all \(n\ge1\), where \(P_N(s)=\sum_{k\le N}a_ks^k\) has degree \(\le N\). Thus the entire functions \(G(s)={}_0F_3(;2,2,2;s)\) and \(\exp(P_N(s))\) agree on a neighborhood of \(0\), hence globally. But \(c_n=1/((n+1)^3(n!)^4)\) gives \(G\) order \(1/4\) (standard coefficient growth formula \(\rho=(\limsup n\log n/\log(1/|c_n|))^{-1}=1/4\)), whereas a nonconstant \(\exp(P_N)\) has integer order \(\deg P_N\in\{1,\dots,N\}\), and a constant cannot equal nonconstant \(G\). Contradiction. ∎

**Theorem 2 (moment/Hankel rank obstruction, `PROVED` for finite-rank/degree closures; caveat `PROVED`).**
- (a) If a positive single-plaquette density is a character polynomial of degree \(\le N\), then \(E[\chi_m]=0\) for all \(m>N\); exact \(m_{N+1}(t)=c_{N+1}t^{4N+4}+\cdots\neq0\). Kills every finite density-degree truncation for all \(N\), independently of the exponential class.
- (b) If a positive measure on \([-1,1]\) has finite support of \(r\) points, its Chebyshev-moment generating function \(\sum m_nz^n\) is rational with denominator \(\prod_{j=1}^r(1-2x_jz+z^2)\) (constant-coefficient recurrence of order \(2r\)). The exact moments \(m_n(t)\) have leading coefficients \(c_nt^{4n}\) decaying super-exponentially in \(n\) for every fixed small \(t>0\); a nonzero constant-coefficient recurrence sequence cannot decay super-exponentially and stay nonzero infinitely often. Hence the exact marginal cannot be represented by any finite-rank/atomic moment closure (`OPEN` only if one adds an explicit tail/multiplicity ansatz not restricted by this argument).
- (c) **Caveat:** \(q_\lambda(x)>0\) on \([-1,1]\) for every finite \(\lambda\), so its Hankel matrix has infinite rank; finite Hankel rank does **not** by itself obstruct exponential families. Theorem 1 supplies the actual all-\(N\) obstruction.
- (d) Exact coefficients (`PROVED` Fractions, `logs/checks.log` §B): \(a_1=1/8,\ a_2=-19/3456,\ a_3=31/82944,\ a_4=-43339/1492992000,\ a_5=215857/89579520000,\ a_6=-1106586611/5309413982208000,\dots,a_{12}=-122070749685706368664588291/936739036005486026042948714496000000000\). Signs are \((-1)^{n+1}\) for \(n=1..12\); exact \(a_n\neq0\) for \(n\le12\) gives first-unforced mismatch at \(m_{N+1}\) for every \(N\le11\). General all-\(N\) first-moment nonvanishing \(a_{N+1}\neq0\) remains `OPEN` (conjecture: all coefficients of \(\log{}_0F_3(;2,2,2;s)\) alternate in sign; numerical signs verified through \(n=30\)).

**Explicit leading-order table (exact Fractions from `src/checks.py`):**

| \(N\) | predicted \(m_{N+1}\) leading coeff | exact \(c_{N+1}\) | ratio exact/pred | exact−pred |
|---:|---:|---:|---:|---:|
| 1 | \(m_2: 1/128\) | \(1/432\) | \(8/27\) | \(-19/3456=a_2\) |
| 2 | \(m_3: -5/13824\) | \(1/82944\) | \(-1/30\) (\(=-30\) pred/exact) | \(31/82944=a_3\) |
| 3 | \(m_4: 347/11943936\) | \(1/41472000\) | \(36/43375\) | \(-43339/1492992000=a_4\) |
| 4 | \(m_5: -43171/17915904000\) | \(1/44789760000\) | \(-2/215855\) | \(a_5=215857/89579520000\) |
| 5 | \(m_6: 16131001/77396705280000\) | \(1/92177326080000\) | \(288/5532933343\) | \(a_6\) |
| 6 | \(m_7: -1969006987/106188279644160000\) | \(1/330363536670720000\) | \(-9/55132195636\) | \(a_7\) |
| 7 | \(m_8: 9012944214073/5351889294065664000000\) | \(1/1926680145863639040000\) | \(25/81116497926657\) | \(a_8\) |

(The \(N=4,\dots,7\) rows are exact checks of the same formula; report's "cheap next check" \(m_4\) is settled by \(N=3\).)

---

## 2. Bent two-plaquette \(\beta^{10}\) coefficient and pair covariance

**Bent orthogonal adjacent coarse pair (`PROVED-CONDITIONAL` on report exact area \(\le10\) enumeration counts; series arithmetic `PROVED` here).** Boundary is a 12-fine-link cycle; exactly one area-8 surface \(I=1/128\) and three area-10 surfaces \(I=1/512\) (none with link degree \(>2\)). Using face weight \(2r_1\):
\[
E_{\rm fine}[\chi_{1/2}(W_{\partial P_1+\partial P_2})]
=\frac{(2r_1)^8}{128}+3\frac{(2r_1)^{10}}{512}+O(r_1^{12})=2r_1^8+6r_1^{10}+O(\beta^{12}).
\]
With \(r_1=\beta/4-\beta^3/96+\beta^5/1536-\cdots\), \(2r_1^8=\beta^8/32768-\beta^{10}/98304+\cdots\), \(6r_1^{10}=3\beta^{10}/524288+\cdots\), so total \(=\beta^8/32768-7\beta^{10}/1572864+\cdots\). A single-plaquette action predicts \(\frac12a_1^2=2r_1^8+O(r_1^{12})\) with \(\beta^{10}\) coefficient \(-1/98304=-16/1572864\). Difference \(=9/1572864=3/524288=5.7220458984375\times10^{-6}>0\). At \(\beta=2.2\), \(3\beta^{10}/524288\approx1.27\times10^{-3}\).

**report §4 flag adjudication (`COUNTEREXAMPLE` to the flag, not SU(2)).** report's printed \(6r_1^{10}=3\beta^{10}/524288\) is correct because \(r_1=I_2/I_1=\beta/4+O(\beta^3)\). The flag's naive \(6(\beta/2)^{10}=3\beta^{10}/512\) differs by \(1024\). The qualitative kill is unaffected either way, but public citations must use \(3/524288\).

**Genuine \(\chi_1\chi_1\) adjacent/diagonal pair covariance (`QUOTE` report exact enumeration; series check `PROVED` here).** Joint support amplitudes through \(t^{12}\): area 8: \(1\times1/64=1/64\); area 12: \(32\times1/1024=1/32\); no area-10 supports. Product \(m_1(t)^2=(t^4/8+t^8/8+21t^{10}/32+77t^{12}/512+\cdots)^2=t^8/64+0\cdot t^{10}+t^{12}/32+\cdots\). Hence covariance \(=0\) at \(t^8,t^{10},t^{12}\) (and there is no \(t^{10}\) term at all); the first connected pair covariance is at cost \(\ge14\) (`OPEN`). Thus the only nonzero \(\beta^{10}\) two-plaquette coefficient is the bent-loop connected correlation \(3/524288\), not a \(\chi_1\chi_1\) covariance.

---

## 3. All-\(b\) block-factor trade-off

For block factor \(b\ge2\) (straight-path isotropic \(b\times b\) block):
- Planar leading: \(a_1(\beta;b)=2r_1(\beta)^{b^2}+8b^2r_1(\beta)^{b^2+4}+O(r_1^{b^2+8})\) (`PROVED` formal; planarity \(I_{\rm planar}=2^{1-b^2}\), one-bump integral \(I_{\rm bump}=2^{-(b^2+3)}\); exact checks report for \(b\le4\); bump count \(4b^2\)).
- \(a_2(\beta;b)=3r_2(\beta)^{b^2}+O(\beta^{2b^2+2})\) (`PROVED` leading planar spin-1 term, report §1.2).
- Matching \(a_1=2r_1(\beta_{\rm eff})\) gives \(\beta_{\rm eff}=4^{1-b^2}\beta^{b^2}+\cdots\), \(a_2^{\rm Wilson}=\beta_{\rm eff}^2/8+\cdots=2^{1-4b^2}\beta^{2b^2}+\cdots\), and exactly
\[
\frac{a_2^{\rm exact}}{a_2^{\rm Wilson}}=\frac{3\cdot24^{-b^2}}{2^{1-4b^2}}=\Bigl(\frac23\Bigr)^{b^2-1}.
\]
- Table (`PROVED` exact; bump ratio `NUMERICAL` Decimal-80 at \(\beta=2.2\) with \(r_1=0.46447902527\ldots\)):

| \(b\) | \(M=b^2\) | exact/Wilson ratio | mismatch factor \(1-\)ratio | bump/leading \(4b^2r_1^4\) at \(\beta=2.2\) |
|---:|---:|---:|---:|---:|
| 2 | 4 | \(8/27=0.296296\) | 0.703704 | 0.744705 |
| 3 | 9 | \(256/6561=0.0390184\) | 0.960982 | 1.675587 |
| 4 | 16 | \((2/3)^{15}=0.00228366\) | 0.997716 | 2.978821 |
| 5 | 25 | \((2/3)^{24}=5.94\times10^{-5}\) | \(\approx0.99994\) | 4.654408 |
| 6 | 36 | \((2/3)^{35}\approx6.07\times10^{-7}\) | \(\approx1\) | 6.702347 |
| 7 | 49 | \((2/3)^{48}\approx1.4\times10^{-9}\) | \(\approx1\) | 9.122639 |
| 8 | 64 | \((2/3)^{63}\approx2.6\times10^{-11}\) | \(\approx1\) | 11.915284 |

- **Step-count vs defect ("settle all-\(b\)"):** At fixed total coarse factor \(S=b^K\), the exact \(b\)-block tower gives \(r_n^{(K)}=r_n(\beta)^{S^2}\), so terminal mismatch exponent \(S^2-1\) is factorization-independent (exact 2D/planar tower); e.g. \(S=64\): \(b=2,K=6\) exponents \(3,15,63,255,1023,4095\); \(b=4,K=3\): \(15,255,4095\); \(b=8,K=2\): \(63,4095\); \(b=64,K=1\): \(4095\). Larger \(b\) saves steps (\(K=\log_b S\) falls) but makes the first and every earlier intermediate rung's non-Wilson mismatch exponent strictly larger (minimum at \(b=2\)); final exponent is unchanged. In addition the single-step mismatch factor \((2/3)^{b^2-1}\) worsens monotonically in \(b\), the bump/leading ratio grows with \(b^2\) and exceeds 1 for \(b\ge3\) at crossover, and in the exact 2D landing benchmark the required fine coupling grows \(\sim b^2\) (\(8.30\to125.69\) for \(b=2\to8\) at target 2.2). **Verdict:** no \(b\ge3\) helps any single-Wilson or fixed-cutoff class; \(b=2\) is the optimal integer block factor for this route. None of this proves actual \(A_p^{(N)}\) membership for any \(b\) (`OPEN`).

---

## 4. Reconciliation ledger (report vs earlier working reports)

| item | stale value | authoritative value | source/check |
|---|---|---|---|
| area-10 supports | 36 (earlier working reports first closure) | 96 | report/026/045; `checks.py` A |
| area-12 amplitude sum | 235/1536 (report buggy `5/6144×8`) | 77/512 (`1/2048×308`) | report/339; exact check |
| area-14 amplitude sum | 1651/1152 | 89/64 | report/339; exact |
| area-16 amplitude sum | 137023/36864 | 15007/4096 (`7160/32768+3136/8192+6272/2048`) | report/339; exact |
| \(t^{10}\) coeff \(m_1\) | 3/16 (report) | 21/32 | report; exact |
| \(t^{16}\) coeff \(m_1\) | - | all-half 15007/4096; + mixed \(161/41472\) = 1216855/331776 | exact |
| \(\beta^{10}\) coeff | 11/4423680 (report) | 509/1105920 | exact |
| \(\beta^{12}\) coeff | \(-3277/849346560\) / \(-164737/849346560\) | \(-165277/849346560\) | exact |
| \(\beta^{14}\) coeff | 1542923/11890851840 | 1515833/11890851840 | exact |
| \(\beta^{16}\) all-half | (BL 137023-derived) | \(-4103867/11415217766400\) | report; exact |
| \(\beta^{16}\) + report mixed | \(+5126635471/24965081255116800\) (old mixed) | \(-3427667/11415217766400\) (corrected mixed) | report total; exact |
| report §4 flag | \(r_1\sim\beta/2\) (wrong) | \(r_1\sim\beta/4\); \(3/524288\) correct | `checks.py` C |

Mixed-spin cost-16 amplitudes: earlier working reports values \((10/81)\) for `(area10, 4×1/2+6×1)` and \((3/256)\) for `(area14, 13×1/2+3/2)` (`PROVED` by report exact + 20M-sample MC); report values `612010/531441`, `263/2304` are wrong (excluded at 55.9σ / 16-20σ). Full \(\beta^{16}\) not re-Gram-evaluated in report, so total \(\beta^{16}\) `PROVED-CONDITIONAL` on those mixed amplitudes; all-half \(\beta^{16}\) `PROVED` exact.

---

## 5. Reproducibility and files

All in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, deterministic, no network/shared writes:
- `REPORT.md` - this report.
- `src/checks.py` → `logs/checks.log` (**ALL CHECKS PASSED**; exit 0): exact Fraction series helpers, authoritative \(m_1(t)\)/\(m_1(\beta)\) through \(\beta^{16}\), stale-coefficient assertions, \(c_n,a_n\) through \(n=12\), prediction ratios, bent \(\beta^{10}\), pair covariance check, all-\(b\) table/bump ratios.
- `src/logcoeff.py` - standalone exact \(a_n=[s^n]\log G(s)\) output.
- `src/roots_test.py`, `src/debug_mixed.py` - scratch diagnostics (not part of assertion suite).

Reproduce:
```
cd [redacted]/yang-mills/the working archive
python3 src/checks.py > logs/checks.log
```

## 6. Status ledger and credits

| Claim | Label | Where |
|---|---|---|
| Leading boundary-spin selection; \(m_n(t)=c_nt^{4n}+O(t^{4n+2})\), \(c_n=(n+1)/((n+1)!)^4\) | `PROVED` (n=1..3 checked against published exact series; n=4 exact formula) | §1 Lemma 1 |
| Leading exponential moment map \(c_n=[s^n]\exp(\sum a_ks^k)\), \(G={}_0F_3(;2,2,2)\) | `PROVED` formal | §1 Lemma 2 |
| All-\(N\) no finite exponential closure matches all moments | `PROVED` | §1 Theorem 1 |
| Explicit \(N=1,2,3\) kills; \(m_4/t^{16}=1/41472000\) | `PROVED` exact Fractions | §0(4), §1, `checks.log` B |
| Finite-degree/density and finite-Hankel-rank moment closures obstructed | `PROVED`; caveat exp family infinite rank | §1 Theorem 2 |
| First-unforced mismatch \(a_{N+1}\neq0\) for all \(N\) | `PROVED` \(N\le11\); `OPEN` general (signs to n=30 numerical) | §0, §1 |
| Bent two-plaquette \(3\beta^{10}/524288\); flag says correct normalization | `PROVED` series + `QUOTE` exact enumeration report | §2 |
| Genuine \(\chi_1\chi_1\) pair covariance zero through \(t^{12}\); cost \(\ge14\) OPEN | `QUOTE`/series check `PROVED`; cost14 `OPEN` | §2 |
| All-\(b\) ratio \((2/3)^{b^2-1}\), \(b=2\) optimal, no \(b\ge3\) helps | `PROVED` formal germs; bump ratio `NUMERICAL`; 4D membership `OPEN` | §3 |
| Series reconciliation and stale-value errata | `PROVED` exact checks; mixed-amplitude conditional as noted | §4 |
| Actual 4D SU(2) coarse-action membership, terminal landing, mass gap | **`OPEN`** | no actual-Wilson claim |

**Credits.** Internal prior results used/audited: report (bent pair exact enumeration, \(\beta^{10}\) claim), report/022/023/024/026/028 (positivity/closure mass, support enumeration, series corrections), report (general-\(b\) planar/bump coefficients, tower benchmark), report (pair covariance enumeration), report (Gram audit, \(E_{c1}\) series, mixed-spin MC), report (R3 card/flag), report (Gram audit, corrected BL trials, errata), report (`4D_SERIES_HIGHER`), report (stale `BL_SERIES`), report (stale `LANDING_RG`), report external survey (no external math input changed these exact formal results; external status unchanged, Clay still open). No external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
