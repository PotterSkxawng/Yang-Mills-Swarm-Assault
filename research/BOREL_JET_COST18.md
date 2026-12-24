# earlier report - Exact \(t=2\) Borel singular jet of the cost-18 coarse activity through order \(u^{24}\log u\)

**Role:** earlier report (Exploitation Reserve: C09 exact series / Borel). **Workdir:** `the working archive report/`. **Labels (once):** `PROVED` = exact rational algebra/computer-assisted certified series; `COUNTEREXAMPLE`/`ERRATUM` where stated; `OPEN` = unresolved all-order/actual-Wilson targets. No actual 4D SU(2) Wilson existence, mass-gap, legal-torus Borel, or H2 theorem is claimed.

---

## 0. Verdict at a glance

1. **`PROVED` (exact algebra, new) - full \(t=2\) log-singular jet of the cost-\(\le18\) graph polynomial through \(u^{24}\log u\).** For the corrected one-step \(b=2\) coarse activity through total activity cost 18,
   \[
   \Phi_{18}=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}+240112R^{16}+657296R^{18}
   +1440R^4Q^6+384R^{13}R_{3/2},
   \]
   with \(R=I_2/I_1,\ Q=I_3/I_1,\ R_{3/2}=I_4/I_1\) as functions of \(z=1/\beta\), the Borel transform has the exact local form
   \[
   \mathcal B\Phi_{18}(t)=\sum_{r\ge0}\frac{c_r}{\pi}\,u^r\log u+\text{(analytic in }u),\qquad u=1-\frac t2,
   \]
   and all 25 exact rational coefficients \(c_0,\ldots,c_{24}\) are nonzero. This extends earlier report (cost\(\le16\), \(r\le16\)) and earlier report (cost\(\le18\), only \(r=0,1\)). The first two agree with the inherited values:
   \[
   c_0=-32\,035\,216,\qquad c_1=-1\,531\,579\,704 .
   \]
2. **`PROVED` - sign law and no worldsheet cancellation through \(u^{24}\log u\).** For \(\Phi_{18}\), \(c_r<0\) for \(0\le r\le14\), \(c_{15}=+22122609334630129296911/22571126882304000>0\), and \(c_r\) alternates in sign with \(\operatorname{sgn}(c_r)=(-1)^{r+1}\) for \(15\le r\le24\). For \(\Phi_{16}\) the same first sign change at \(r=15\) and the same alternating pattern hold through \(r=24\). Hence there is **no cancellation of the \(t=2\) branch through order \(u^{24}\log u\)** at either cost 16 or cost 18; the area-18 term shifts every coefficient at \(r\le18\) but changes no sign. Every finite spin monomial still has nearest Borel singularity exactly \(t=2<c_*=3\pi^2/11\).
3. **`PROVED` - exact composition jets through \(r=24\).** Using the same exact recursion, the three H2-type descendants of \(G=\Phi_{18}\) have all 25 log coefficients nonzero through \(r=24\):
   \(\log(1+G)\): \(c_0=-32035216/923339,\ c_1=1170433177464/7821604669\);
   \(G/(1+G)\): \(c_0=-32035216/852554908921,\ c_1=15314878027512/7221992633469791\);
   \(2G/(1+G)^2\): \(c_0=59158600471584/787197197048207219,\ c_1=-28281530488798294896/6668347456195363352149\).
   These reproduce all earlier report composition values exactly; no erratum was found in the inherited cost-18 leading/two-term constants. Full rational values are in `logs/composition_jet18.log`.
4. **Scope / `OPEN`.** All statements are exact finite-support formal-series/Borel algebra. Full all-area/all-spin cancellation at \(t=2\), physical legal-torus \(2\in V_{\rm crit}(L)\), nonlinear H2 convolution at 2, and actual 4D SU(2) Wilson `(H2)`/mass gap remain `OPEN`; full \(\beta^{20}\) and area-20 amplitude positivity remain `OPEN`.

---

## 1. Exact recursion and proof chain

Let \(S_\nu(z)\sim\sum b_k^{(\nu)}z^k\), \(b_k^{(\nu)}=(\nu+\tfrac12)_k(\tfrac12-\nu)_k/(k!\,2^k)\), so that
\[
\mathcal B S_\nu(t)={}_2F_1(\nu+\tfrac12,\tfrac12-\nu;1;t/2)
=\sum_{r\ge0}\frac{(-1)^{\nu+1}(\nu+\tfrac12)_r(\tfrac12-\nu)_r}{(r!)^2}\,u^r\log u+\text{analytic},
\]
with \(u=1-t/2\). Writing \(c_r(f)=\pi[u^r\log u]\mathcal B f\) and \(f_m=[z^m]f\), the endpoint-expansion product/ratio recursions are exact:
\[
c_r(fg)=\sum_{n=0}^{r}\frac{(-2)^{r-n}n!}{r!}\bigl(c_n(f)g_{r-n}+c_n(g)f_{r-n}\bigr),
\]
\[
c_r(f/g)=c_r(f)-c_r(g)-\sum_{n=0}^{r-1}\frac{(-2)^{r-n}n!}{r!}\bigl(c_n(f/g)g_{r-n}+c_n(g)(f/g)_{r-n}\bigr).
\]
Every operation is over exact `Fraction`; `R=S_2/S_1`, `Q=S_3/S_1`, `R_{3/2}=S_4/S_1`, and
\[
S_1^{-1}\ \text{and all powers are obtained by the above recursions, giving }\Phi_{18}
\]
with no numerical approximation. At \(t=2\) no \(\log^2\) or higher log powers occur for finite products/ratios: two \(t=2\) singular factors convolve only to the next singularity \(t=4\).

For an analytic \(\Phi\) at \(g_0=G(0)\), write \(\Phi(G)=\sum_k\phi_k X^k\) with \(X=G-g_0\). Since \(X(0)=0\), \(X^k\) is computed by the same product rule and exact Taylor convolution; the finite sum \(k\le26\) is exact through \(r=24\).

---

## 2. Certified coefficients \(c_r\) for \(\Phi_{18}\)

Exact values of \(c_r\) (the actual Borel coefficient is \(c_r/\pi\)) in \(u^r\log u\):

| \(r\) | \(c_r\) |
|---:|---:|
| 0 | \(-32035216\) |
| 1 | \(-1531579704\) |
| 2 | \(-17612915901\) |
| 3 | \(-172458078429/2\) |
| 4 | \(-14491648125585/64\) |
| 5 | \(-231097105767519/640\) |
| 6 | \(-1932188683434737/5120\) |
| 7 | \(-19480706546324259/71680\) |
| 8 | \(-182882143788298629/1310720\) |
| 9 | \(-575226291991149523/11010048\) |
| 10 | \(-2124662052512526439/146800640\) |
| 11 | \(-48198290538696696617/16148070400\) |
| 12 | \(-711295180758712502839/1550214758400\) |
| 13 | \(-136475015859862305687/2687038914560\) |
| 14 | \(-158366361376370069667/30094835843072\) |
| 15 | \(+22122609334630129296911/22571126882304000\) |
| 16 | \(-5235016818254846764670339/3852138987913216000\) |
| 17 | \(+38911047955684025360293031/26194545117809868800\) |
| 18 | \(-3044480224336829572879013339/1886007248482310553600\) |
| 19 | \(+282181093498379091521263431/162513096241106124800\) |
| 20 | \(-11794323547563667190749581267709/6370513372651360092160000\) |
| 21 | \(+14976319656957064934246938812623/7644616047181632110592000\) |
| 22 | \(-3232454423163327394636609810235953/1569694495021295126708224000\) |
| 23 | \(+155394902960656645801015079983825437/72205946770979575828578304000\) |
| 24 | \(-8092735936240439456366658489556430597/3616576116529063971935748096000\) |

Check: \(c_0(\Phi_{18})-c_0(\Phi_{16})=-23\,662\,656\) and \(c_1(\Phi_{18})-c_1(\Phi_{16})=-1\,171\,301\,472\), exactly the area-18 all-half additions; \(G(0)=923338\), \([z]G=-24063276\). The earlier report cost-16 values \(c_0,\ldots,c_{16}\) are reproduced exactly.

The leading lateral jump across the positive ray is correspondingly
\[
\Delta\Phi_{18}^{\rm lat}(\beta)
=2i\,e^{-2\beta}\sum_{r\ge0}\frac{(-1)^r r!\,c_r}{(2\beta)^r}+\cdots,
\]
with leading ambiguity \(2|c_0|e^{-2\beta}=64\,070\,432\,e^{-2\beta}\), doubling the cost-16 rate consistent with earlier report.

---

## 3. Composition descendants and audit

For \(G=\Phi_{18}\) we computed the exact singularity coefficients through \(r=24\):

| descendant | \(c_0\) | \(c_1\) | zeros \(r\le24\) |
|---|---:|---:|---:|
| \(\log(1+G)\) | \(-32035216/923339\) | \(1170433177464/7821604669\) | none |
| \(G/(1+G)\) | \(-32035216/852554908921\) | \(15314878027512/7221992633469791\) | none |
| \(2G/(1+G)^2\) | \(59158600471584/787197197048207219\) | \(-28281530488798294896/6668347456195363352149\) | none |

The sign flip of the variance model \(2G/(1+G)^2\) (positive leading \(c_0\)) persists at cost 18. Further exact terms: \(c_2(\log(1+G))=-1641073862395233129/7221992633469791\), \(c_2(G/(1+G))=-205882562772308161737/6668347456195363352149\), \(c_2(2G/(1+G)^2)=380195797312312588681249314/6157145271855970602209905511\).

**Audit result.** Independent exact rational implementation reproduces the displayed earlier report cost-16 leading and subleading coefficients and earlier report cost-18 two-term and composition constants with 0 discrepancies. No erratum to those inherited constants was found. The previously opened extension (only two \(t=2\) singular terms at cost 18) is closed here through order 24; the exact table also supplies higher Stokes/asymptotic coefficients for the cost-18 graph polynomial.

---

## 4. Reproducibility and credits

Files under `the working archive report/`: `REPORT.md`; `src/borel_jet18.py` → `logs/borel_jet18.log`; `src/composition_jet18.py` → `logs/composition_jet18.log`; `src/checks.py` → `logs/checks.log` (**36 PASS / 0 FAIL**, exact `Fraction` arithmetic, pure Python 3 stdlib). The checks verify base ratio jets, all inherited earlier report/earlier report constants, the area-18 increments, zero-freeness and sign/alternation laws through \(r=24\), and all composition constants. Internal credits: earlier report/141/142/144/145/147/149/153 (cost-16/18 series, Borel, area-18 census and composition values); no external source was used or copied. **Final labels:** exact \(t=2\) jet of \(\Phi_{18}\) and \(\Phi_{16}\) through \(r=24\), sign/no-cancellation theorem, and composition jets: `PROVED` exact finite algebra; full \(\beta^{20}\), area-20 aggregate sign, all-order \(t=2\) cancellation, legal-torus \(2\in V_{\rm crit}\), and actual 4D SU(2) Wilson H2/mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
