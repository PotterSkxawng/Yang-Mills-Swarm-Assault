# report - S Scout, Opening 37: R11 Bessel recurrence and intermediate-law invariants

**Slot:** report (S Scout, Opening 37) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib); `checks.log` (**64 PASS / 0 FAIL**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **R11 rigidity is REFUTED for general positive central probability measures (`COUNTEREXAMPLE`), and PROVED for absolutely continuous / decaying-coefficient laws (`PROVED`).** The family
   \[
   \mu_p:=p\,\delta_{I}+(1-p)\,\delta_{-I},\qquad 0\le p\le1,
   \]
   has normalized character ratios \(r_{2m}=1\), \(r_{2m+1}=2p-1\) for all \(m\), satisfies **\(W_n(r)=0\) for every \(n\ge1\)**, is a positive central probability measure, and is **not** a finite-\(\beta\) Wilson law. Conversely, any positive central probability measure with \(W_n=0\) for all \(n\ge1\) is exactly one of:
   - a Wilson law \(r_n=I_{n+1}(\beta)/I_1(\beta)\) for some real \(\beta\ne0\) (plus Haar \(r_n=0\ (n\ge1)\), the \(\beta=0\) limit); or
   - one of the exceptional measures \(\mu_p\) above.
   In particular, **on smooth positive densities (or merely on laws with \((n+1)r_n\to0\)) the zero locus of all \(W_n\) is exactly the Wilson curve**; the exceptional \(\mu_p\) are singular (atoms at \(\pm I\)) and violate \((n+1)r_n\to0\).
2. **Finite truncations never suffice (`PROVED` + `NUMERICAL`).** For every finite \(K\), the system \(W_1=\cdots=W_K=0\) admits smooth strictly positive non-Wilson single-plaquette densities (built explicitly near any Wilson point by a two-parameter recurrence perturbation; checks for \(K=1,2,3\) in §4). Hence infinite order is genuinely needed.
3. **Blocking action on \(W_n\) (`PROVED` formal germ + exact series).** For the \(B\)-fold central convolution \(r_n\mapsto r_n^B\) (the exact 2D \(b\times b\) block has \(B=b^2\)), every \(n\ge1\) has
   \[
   W_n(r^B)=\Big(\tfrac{1}{2^n(n+1)!}\Big)^{2B}\Big[1-\big(\tfrac{n+1}{n+2}\big)^{B-1}\Big]\beta^{2nB}+O(\beta^{2nB+2}),
   \]
   strictly positive for \(B\ge2\). For \(n=1,B=4\) this gives the report rung-1 series leading term \(19\beta^8/1769472\); the exact series through \(\beta^{14}\) is independently reproduced in `checks.log`. Thus \(W_n\) is not preserved by nontrivial blocking; it is a complete density-class Wilson separator that every rung-1 blocked law violates at leading order.
4. **No actual 4D SU(2) Wilson proof is claimed.** These are finite/algebraic facts about single-plaquette central laws; actual 4D intermediate-law all-\(f\) `(H2)` and the Clay problem stay **`OPEN`**. One convention erratum in report is flagged (§5).

---

## 1. Internal state map (proved / claimed / open before this slot)

- **Source of R11:** report `REPORT.md` §3 R11 card (from report, 150, 154; Opening 17 slots 146/147/149/150/151/154; cross-links Opening 12 slots 102/108/109). Priority P1; proposed exploit: moment-problem rigidity proof or construct non-Wilson positive solution of \(W_n=0\) all \(n\); test \(W_n\) on 2D/3D RG flows; show finite truncations admit non-Wilson solutions.
- **report (`the working archive`)** established:
  - Wilson Bessel recurrence \(r_{n-1}-r_{n+1}=(2(n+1)/\beta)r_n\), eliminating \(\beta\) gives \(W_1(r)=r_1(r_1-r_3)-\frac32 r_2(1-r_2)=0\) and higher \(W_n\) (`PROVED` identity).
  - 2D character-RG rung-1 law \(r^{(1)}_n=r_n^4\): \(W_1(r^{(1)})=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{373}{424673280}\beta^{12}-\cdots\ne0\) (`PROVED` formal germ; `NUMERICAL` \(>0\) for \(0.05\le\beta\le20\)); mismatch ratios \(\chi_2: 8/27\), \(\chi_3: 1/27\) at matched \(r_1\), shared by exact 4D one-step blocked law (`QUOTE` report).
  - U(1) Wilson obeys its own recurrence; U(1) Villain and cyclic \(Z_q\) heat kernels violate it; U(1) Villain diagonal tower fails `(H2)` (`QUOTE` report Thm 3).
  - 2D character-RG \(r_n\mapsto r_n^4\) is positivity-preserving at every rung; fixed-\(N\) character truncation fails positivity at finite \(\beta\) at every \(N\), UV rung first; trial-sector H2 constants pass all 75 rows (`NUMERICAL`, all-\(f\) `OPEN`).
- **Referee status:** report triage rates report `VERIFIED / NOT-TIER2`; report had minor stale \(\beta^{10}\)/pair coefficients; report/151 quote tolerance-level \(N=32\) thresholds; report confirms pair activity zero through \(\beta^{12}\). No report previously resolved the rigidity question or classified all positive solutions.
- **Still `OPEN` after this slot:** actual 4D SU(2) intermediate-law all-\(f\) `(H2)`; actual 4D blocked-law all-order \(W_n\) evaluation at finite \(\beta\); any connection from \(W_n\) to pinning/hidden-holonomy estimates; SU(3)/general-\(G\) analogue (no scalar Bessel recurrence; cf. report all-\(G\) reports).

---

## 2. External state (verified report findings; no duplication)

From `the working archive`, `external_research/HANDOFF.md` (2026-12-23 04:20Z), and `NEXTGEN_SWARM_W37.md`:
- **Adjacent lower-dimensional laws, not 4D:**
  - **Francescato, 3D SU(2) Wilson all couplings**, Hexagon `2612.00919v3` (2026-12-09, CC-BY-4.0) + `2612.03348v2` (2026-12-17): transfer-matrix gap, unique periodic limit in dyadic windows, area law for \(0<\beta\le1.80\) via computer-certified seeds + purity bootstrap; AI-generated, unrefereed, explicit arithmetic/implementation hypotheses. No \(W_n\)-type single-plaquette moment classification; does not provide 4D weak-coupling input.
  - **Misumi arXiv:2612.00849** (2026-12-01): SU(2) Wilson on \(R^2\times T^2\) with 't Hooft flux at fixed compact \(N\), weak coupling \(g_0\to0\); vacuum, clustering, area-law upper bound, gap \(\to\omega_0\), glueball bound state. Different geometry/flux; no blocked-plaquette Wilson curve invariants.
  - **Shen arXiv:2611.39042** (2026-11-28): anisotropic lattice YM semi-strong couplings (3D+; small \(\beta_{13},\beta_{23}\)); uniqueness, not crossover. **Piazza-Shen arXiv:2610.35286**: 2D SU(N) volume-uniform LSI all couplings. **Nissim arXiv:2510.22788**: U(N) 't Hooft regime, large-N, unique infinite-volume limit.
  - **Goldstein-Guevara scalar QED3 / 3D abelian Higgs** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`): 3D gauge-Higgs gap with full Lean, not pure 4D YM; methods/Lean only.
- **Other external context:** an external public claim October package `yang-mills-group/YM@319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves Wightman QFT from Wilson lattice, **no unique infinite-volume limit, no mass gap**; Alpöge-Sussman repo (no licence; cite only) SU(2), subsequential, one observable, no gap; Shoal issues #8/#11 closed without gap; Cohen "One phase or many?" Lean equivalences inside an external public claim hierarchy; rStation #2/#4/#10/#11/#20 and arhancanli/yang-mills-mass-gap are unrefereed `CLAIMED` conditional/strong-coupling only. report explicitly finds **no new external estimate closing \(E,(H1),(H2),P\)**, and no external Yang-Mills theorem involving a \(W_n\)-like Bessel-recurrence rigidity invariant. Credit lines in report §7 apply to any public text quoting these.
- **Assessment:** our rigidity/classification is an internal finite-algebra result independent of, and not superseded by, any external item in the report snapshot. External adjacent laws are useful only as calibration/method comparisons.

---

## 3. R11 theorem: classification of \(W_n=0\) (`PROVED` + `COUNTEREXAMPLE`)

### 3.1 Definitions and normalization

Let \(\mu\) be a central probability measure on \(SU(2)\), \(r_n:=\frac{1}{n+1}\int_{SU(2)}\chi_n(U)\,d\mu(U)\) for \(n\ge1\), \(r_0:=1\), where \(\chi_n\) is the normalized character of spin \(n/2\) (\(\chi_n(e)=n+1\), orthonormal in \(L^2(SU(2))\)). Any positive measure obeys
\[
|r_n|\le1 \qquad(n\ge0).
\]
For Wilson \(w_\beta\propto e^{\beta\cos\theta}\) one has \(r_n=I_{n+1}(\beta)/I_1(\beta)\) (with \(r_n\to0\) for \(n\ge1\) as \(\beta\to0\)); the probability density is
\[
w_\beta(\theta)=\frac{e^{\beta\cos\theta}}{2I_1(\beta)/\beta}=\sum_{n\ge0}(n+1)r_n\,\chi_n(\theta),
\]
so \(E_\mu[\chi_n]=(n+1)r_n\). Define the **normalized** invariants
\[
W_n(r):=r_n(r_n-r_{n+2})-\frac{n+2}{n+1}\,r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1.
\]
For \(n=1\) this is exactly the report displayed \(W_1=r_1(r_1-r_3)-\frac32r_2(1-r_2)\). (report eq. (2.2) without the \(1/(n+1)\) normalization equals \((n+1)W_n\); at \(n=1\) it is \(2W_1\), a harmless factor-2 convention inconsistency, zero set unchanged - flagged §5.)

### 3.2 Bessel recurrence and general solutions

Wilson satisfies \(r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n\), hence \(W_n=0\) for all \(n\ge1\) (`PROVED`, exact algebra). Conversely assume \(r_n\ne0\) for all \(n\ge1\) and \(W_n=0\) for all \(n\). Put \(s_n:=(r_{n-1}-r_{n+1})/r_n\). Then \(W_n=0\) is
\[
(n+1)\,s_{n+1}=(n+2)\,s_n,
\]
so \(s_n=c(n+1)\) for one constant \(c=s_1/2\), i.e.
\[
r_{n+1}=r_{n-1}-c(n+1)r_n \qquad(n\ge1). \tag{3.1}
\]
For \(c\ne0\), with \(\beta:=2/c\) and \(B:=|\beta|\), the general real solution of (3.1) is
\[
r_n=A\,I_{n+1}(\beta)+B'\,(-1)^n K_{n+1}(B)\quad(\beta>0);
\]
for \(\beta<0\), \(I_{n+1}(\beta)=(-1)^{n+1}I_{n+1}(B)\) and the second solution is \((-1)^{n+1}K_{n+1}(B)\). As \(n\to\infty\) for fixed \(\beta\ne0\), \(I_{n+1}(\beta)\) decays super-exponentially while \(K_{n+1}(B)\sim\frac12\Gamma(n+1)(B/2)^{-(n+1)}\) grows factorially. Since every probability measure has \(|r_n|\le1\), any nonzero coefficient of the \(K\)-solution is impossible. Hence \(r_n=A I_{n+1}(\beta)\); \(r_0=1\) fixes \(A=1/I_1(\beta)\) and
\[
r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)} \qquad\text{(Wilson with real }\beta\ne0\text{)}. \tag{3.2}
\]
Zeros of \(r_n\): if \(r_1=0\) then \(W_1=0\) gives \(r_2\in\{0,1\}\); \(r_2=0\) forces \(r_n=0\) for all \(n\ge1\) by \(W_2,W_3,\dots\) (Haar, \(\beta=0\) limit); \(r_2=1\) gives the \(c=0\) branch below unless \(r_3\ne0\), which forces a nonzero \(K\)-coefficient and factorial growth, impossible. At any later isolated zero \(r_k=0\), \(W_{k-1}=W_k=0\) force \(r_{k-1}=r_{k+1}\ne0\) (consecutive zeros propagate to all-zero or contradict \(r_0=1\)); (3.1) continues across the zero with the same \(c\), and again only \(c=0\) or the nonexistent \(K\)-free zero can survive. Thus no positive measure with \(c\ne0\) has zeros.

For \(c=0\), (3.1) reads \(r_{n+1}=r_{n-1}\), so \(r_{2m}=1\) and \(r_{2m+1}=a\) for \(a:=r_1\); the Haar branch is \(a=0\) with \(r_2=0\), separate from \(r_{2m}=1\). The measures \(\mu_p=p\delta_I+(1-p)\delta_{-I}\) have \(\int\chi_n\,d\mu_p=p(n+1)+(1-p)(-1)^n(n+1)\), hence \(r_{2m}=1\), \(r_{2m+1}=2p-1\), i.e. every \(a\in[-1,1]\). Conversely positivity forces \(|a|\le1\): the \(2\times2\) moment matrix of \((\chi_n,\chi_{n+1})\) has entries \(M_{nn}=n+1,\ M_{n,n+1}=(n+1)a,\ M_{n+1,n+1}=n+2\), so PSD gives \(a^2\le(n+2)/(n+1)\) for all \(n\), hence \(|a|\le1\).

### 3.3 Classification theorem

**Theorem (`PROVED`).** A central probability measure \(\mu\) on \(SU(2)\) with \(W_n(r(\mu))=0\) for all \(n\ge1\) is exactly one of:
1. **Haar** (\(r_n=0\) for \(n\ge1\), the \(\beta=0\) Wilson limit);
2. **Wilson** \(r_n=I_{n+1}(\beta)/I_1(\beta)\) for a real \(\beta\ne0\) (smooth strictly positive density \(w_\beta(\theta)\propto e^{\beta\cos\theta}\), \(\beta<0\) included; reflection-positive/ferromagnetic \(\beta>0\) corresponds to \(r_1>0\));
3. **exceptional singular segment** \(\mu_p=p\delta_I+(1-p)\delta_{-I}\), \(0\le p\le1\), \(r_{2m}=1,\ r_{2m+1}=2p-1\).

**Corollary (`PROVED`).** If \(\mu\) has a density in \(L^1\) (in particular a positive density), then \((n+1)r_n=\int\chi_n w\) tends to \(0\) (Riemann-Lebesgue); case 3 violates this since \((2m+1)r_{2m}=2m+1\to\infty\). Hence **within absolutely continuous central laws (or any class with \((n+1)r_n\to0\)) the Wilson curve is rigidly characterized by \(W_n=0\ \forall n\)**, and \(W_n=0\) is a complete sequence of polynomial invariants for the Wilson single-plaquette curve.

**Counterexample status (`COUNTEREXAMPLE`).** Without absolute continuity, case 3 refutes unrestricted rigidity for every \(p\in(0,1)\); endpoints \(p=1,0\) are the singular \(\beta\to\pm\infty\) limits of the Wilson family and already violate finite-density membership. The zero locus is the Wilson curve plus the straight chord joining its two endpoints \(\delta_I,\delta_{-I}\) in moment space. `checks.py` §B verifies the parity identities and the two-point moments.

---

## 4. Finite truncation non-Wilson solutions (`PROVED` construction + `NUMERICAL` checks)

**Claim.** For every finite \(K\ge1\) there exists a smooth strictly positive central probability density \(w\) on \(SU(2)\) whose ratios \(r_1,\dots,r_{K+2}\) satisfy \(W_1=\cdots=W_K=0\) but which is not Wilson (and \(W_{K+1}\ne0\) generically).

**Proof.** Fix \(\beta_0\ne0\), \(c=2/\beta_0\), and let \(r_n^0\) be the Wilson ratios. For small \(\delta\ne0\), set
\[
r_1=r_1^0+\delta,\qquad r_{n+1}=r_{n-1}-c(n+1)r_n\quad(1\le n\le K+1).
\]
By construction (3.1) holds for \(n=1,\dots,K\), hence \(W_1=\cdots=W_K=0\) exactly; \(\delta\ne0\) makes the recurrence equal a nonzero \(K\)-coefficient solution, not Wilson. This infinite sequence is unbounded (factorial), so it is not by itself a measure; truncate at \(K+2\) and realize the moments by a density. Let \(w_0(\theta)=e^{\beta_0\cos\theta}/Z\) be the Wilson density (strictly positive on \([0,\pi]\)) and define
\[
w(\theta)=w_0(\theta)+\sum_{n=1}^{K+2}\delta m_n\,\chi_n(\theta),\qquad \delta m_n:=(n+1)(r_n-r_n^0).
\]
Because \(\{\chi_n\}\) is orthonormal in \(L^2(SU(2))\), \(\int w=1\) and \(\int w\chi_n=(n+1)r_n^0+\delta m_n=(n+1)r_n\) for \(1\le n\le K+2\), while moments with \(n>K+2\) stay Wilson's. For \(|\delta|\) small, \(w\ge \min w_0-\sup|\sum\delta m_n\chi_n|>0\) because all \(\chi_n\) are bounded and \(\delta m_n=O(\delta)\) for fixed \(n\); hence \(w\) is a strictly positive smooth density. Its ratios satisfy \(W_1=\cdots=W_K=0\) via the recurrence, and the first \(K+1\) equation uses \(r_{K+3}\) still equal to Wilson's, so \(W_{K+1}=O(\delta)\ne0\). ∎

`checks.log` §D: at \(\beta_0=1\), with \(\delta=10^{-4},10^{-5},10^{-6}\) for \(K=1,2,3\), the explicit densities are positive on a 1001-point grid (minimum \(0.281,0.270,0.246\)), integrate to \(1\), match moments to \(10^{-15}\), satisfy \(W_1,\dots,W_K=0\) to \(<10^{-12}\), and give \(W_{K+1}=-7.92\times10^{-4},\ 1.05\times10^{-4},\ -6.90\times10^{-6}\). This also shows why the infinite family \(\{W_n\}\) is needed, not any finite jet.

---

## 5. Blocking action on \(W_n\) and exact checks

### 5.1 Convolution blocking transformation (`PROVED` formal germ)

In the 2D SU(2) single-plaquette character reduction, a \(b\times b\) block averages \(B=b^2\) independent plaquettes. For central class functions, convolution multiplies ratios: \(r_n\mapsto r_n^B\) (report §3.1). Substituting the Wilson small-\(\beta\) expansion \(r_n(\beta)=\beta^n/(2^n(n+1)!)+O(\beta^{n+2})\) into the normalized \(W_n\):
\[
W_n(r^B)=r_n^{2B}\Big[1-\frac{r_{n+1}^B r_{n-1}^B}{(r_n^B)^2}\cdot\frac{n+2}{n+1}\Big]+\dots
=\Big(\frac{1}{2^n(n+1)!}\Big)^{2B}\Big[1-\Big(\frac{n+1}{n+2}\Big)^{B-1}\Big]\beta^{2nB}+O(\beta^{2nB+2}),
\]
because at leading order \(r_{n+1}r_{n-1}/r_n^2\to (n+1)/(n+2)\). For every \(B\ge2\) and \(n\ge1\) the bracket is strictly positive; \(B=1\) is the identity and cancels identically (Wilson). Thus **no nontrivial convolution blocking preserves the Wilson curve**; it leaves the curve at order \(\beta^{2nB}\) with a definite positive sign. For \(n=1,B=b^2\), the leading coefficient is \(1-(2/3)^{B-1}\), matching report's mismatch factor \((2/3)^{b^2-1}\) and ratio \(8/27\) for 2D/4D at \(B=4\). Exact `Fraction` checks in `checks.log` §A verify the formula for \((n,B)=(1,2),(1,3),(1,4),(2,2),(2,3),(3,2)\), Wilson \(W_1,\dots,W_5=0\) identically through \(\beta^{20}\), and reproduce the rung-1 series
\[
W_1(r^4)=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{373}{424673280}\beta^{12}-\frac{155}{1019215872}\beta^{14}+\cdots
\]
(coefficients match report exactly). `NUMERICAL` checks in report already show \(W_1(r^4)>0\) for \(0.05\le\beta\le20\); `checks.py` §C confirms the recurrence blow-up of non-Wilson initial data (perturbing \(r_1\) by \(10^{-3}\) at \(\beta=1\) already violates \(|r_n|\le1\) at \(n=5\) and reaches \(|r_{35}|\approx2.0\times10^{47}\)) and the Wilson initial datum \(r_1=I_2/I_1\) satisfies \(|r_n|\le1\) and reproduces the Bessel ratios (forward-float recurrence is \(K\)-mode unstable, which itself illustrates the factorial growth).

### 5.2 Exact 4D one-step law (`QUOTE` from report via report; not re-derived here)

The exact 4D one-step blocked single-plaquette law has matched-\(r_1\) mismatch ratios \(\chi_2:8/27\), \(\chi_3:1/27\), identical through leading order to the 2D rung-1 convolution \(B=4\). In terms of \(W_1\), \(r_2/r_1^2\to(8/27)(2/3)=16/81\), so \(W_1\sim r_1^2[1-\frac32\cdot\frac{16}{81}]=\frac{19}{27}r_1^2>0\) (same leading structure). Higher-order 4D blocked \(W_n\) coefficients beyond the germ remain `OPEN` here; the full series is not re-derived in this slot.

### 5.3 Convention erratum in report (non-load-bearing)

report §2.1 displays \(W_1=r_1(r_1-r_3)-\frac32 r_2(1-r_2)=0\) (line 68) but eq. (2.2) writes \(W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})\), whose \(n=1\) value is \(2W_1\). The derivation in line 70 actually yields (2.2) (i.e. \((n+1)W_n\)); the zero locus and all positivity/series conclusions are unchanged. Use the normalized \(W_n\) above or state the factor explicitly in any public reuse.

---

## 6. Top three concrete attacks for Opening 37 / follow-on slots

1. **Tighten the rigidity boundary and formalize (high value, exact).** Our theorem leaves a sharp boundary: density / \((n+1)r_n\to0\) forces Wilson; boundedness+positivity alone allows \(\mu_p\). Attack next: (a) prove the remaining zero-case lemma cleanly in a short stand-alone note (or Lean/exact-algebra formalization of the recurrence + K-growth argument); (b) determine whether weaker decay like \(r_n\to0\) alone suffices or whether another exceptional sequence exists (we conjecture \(r_n\to0\) already excludes \(\mu_p\) and K-growth, so only \(r_n\to0\) or \(r_{2m}\not\to1\) is needed-test whether any bounded solution with \(c=0\) other than \(\mu_p\) exists; no); (c) ask whether \((n+1)r_n\to0\) can be replaced by reflection positivity or other physical conditions, and whether negative-\(\beta\) Wilson branches are excluded physically by \(r_1>0\).
2. **All-order blocking and sign of \(W_1\) for finite \(\beta\) (exact/numerical).** Prove (or refute) \(W_1(r^B)>0\) for all \(\beta>0\) and all \(B\ge2\), not just near \(\beta=0\) and finite numerical range. Tools: Bessel-ratio monotonicity/Turán inequalities, large-\(\beta\) expansion \(1-r_n\sim n(n+2)/(2\beta)\), and exact `Fraction` series in \(\beta\) to higher order with interval/positivity bounds. Compute the exact 4D one-step blocked \(W_1,W_2\) series through \(\beta^{16}\) from earlier working reports and compare to 2D \(B=4\); test whether \(W_1\) along successive 4D rungs is monotone and whether its sign can serve as a certified non-Wilsonness diagnostic for intermediate laws.
3. **Invariant applications to intermediate-law `(H2)`/pinning (bridge, OPEN).** The theorem says any intermediate law with density that fails to be Wilson has some \(W_n\ne0\); it does **not** by itself bound \(H2\) constants. Next: evaluate \(W_n\) numerically/exactly on 2D/3D toy coarse laws (2D character-RG tower \(r_n^{4^j}\) at all rungs, U(1) Villain, cyclic-Ising family B) and on actual 4D blocked-law trial distributions; look for a quantitative inequality linking \(\|W\|\) to hidden-holonomy/pinning exponents or to non-Wilson curvature deficiency. Compare with Francescato 3D SU(2) transfer seeds (claimed, 3D) and Nissim U(N) 't Hooft regime (large-N, no scalar Bessel invariant), keeping dimension explicit.

---

## 7. Files, reproducibility, and credits

- **`the working archive`** - this report.
- **`the working archive`** - pure Python 3 stdlib; no external packages, no shared-file edits. Run `python3 checks.py`; saves/overwrites `checks.log`. Runtime ~10 s on an idle host (longer under report load).
- **`the working archive`** - deterministic output, **64 PASS / 0 FAIL**:
  - §A exact `Fraction` series: Wilson \(W_1,\dots,W_5=0\) through \(\beta^{20}\); rung-1 \(W_1(r^4)\) coefficients \(19/1769472,-7/1769472,373/424673280,-155/1019215872\); general leading coefficient formula for \((n,B)\).
  - §B exceptional \(\mu_p\) parity identities \(W_n=0\), moments, non-Wilson comparison with finite-\(β\) Wilson.
  - §C recurrence: Wilson initial datum reproduces Bessel ratios; perturbed initial datum violates \(|r_n|\le1\) and grows factorially; negative-\(\beta\) branch check.
  - §D finite-truncation positive densities for \(K=1,2,3\): positivity, normalization, moments, \(W_1..W_K=0\), \(W_{K+1}\ne0\).
- **Credits:** report (Bessel recurrence, rung-1 series, mismatches), report/151/154 (corrected series/triples), report (R11 card), report (4D blocked mismatch quoted via report), report/`external_research/HANDOFF.md` (external survey, all URLs/commits/licences as in its §7), Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11, an external public claim `yang-mills-group/YM@319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), Misumi `2612.00849`, Shen `2611.39042`, Piazza-Shen `2610.35286`, Nissim `2510.22788`, Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) / Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0). No unlicensed material copied.
- **Public submission:** see final note appended below after running `the release process/submit_public.py --wave report --slot report ...` (inbox only; `the public repository` never edited).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
