# report - Certified principal-box spectral-limit certificates: Laplace atom dichotomy, all-L block-spin scope, and exact 2D threshold separation

**Slot:** report (Campaign C03, Computation/Certification E2) · **Date:** 2026-12-23
**Sources read:** `research/CTL_LIMIT.md`, `research/CTL_RG.md`, `research/PRINCIPAL_BOX_ATTACK.md`, `research/PRINCIPAL_COUNTEREXAMPLES.md`, `the working archive`, report/376 synthesis. Prior results quoted are report, report, report, report.
**Labels:** `PROVED` (model-class/analytic or finite algebra/interval-certified), `COUNTEREXAMPLE` (boundary witness in the stated abstract class), `NUMERICAL` (float table), `OPEN` (actual 4D Wilson targets). **None of the results below is an actual 4D SU(2) Wilson principal-limit theorem or counterexample.**

---

## 1. Theorem 1 - Laplace atom dichotomy and uniform exponential tightness (`PROVED`, model-class)

Let \(\mu_N=\sum_{j\ge1}\delta_{E_{N,j}}\) be point spectra on \([0,\infty)\) (unit atoms, possibly infinite multiplicity), with \(L_N(t):=\int e^{-tE}\,d\mu_N(E)<\infty\) for all \(t>0\). Suppose
\[
L_N(t)\longrightarrow L(t)<\infty\qquad\text{for every }t>0. \tag{1.1}
\]

**(a) Uniform exponential tightness (UET) of tilted measures.** For \(0<t_1<t_0\) and \(R>0\),
\[
\sup_N\int_{\{E>R\}}e^{-t_0E}\,d\mu_N(E)
\le e^{-(t_0-t_1)R}\sup_N L_N(t_1)\xrightarrow[R\to\infty]{}0. \tag{1.2}
\]
Thus the exponentially tilted measures \(e^{-t_0E}\mu_N\) are uniformly tight; moreover for \(0\le a<b<\infty\),
\[
\#\{j:E_{N,j}\in[a,b]\}\le e^{t_0 b}L_N(t_0)\le C_{a,b}<\infty \tag{1.3}
\]
for all \(N\) large (uniformly bounded local atom count). Consequently any subsequential Laplace limit is represented by a Radon measure \(\nu\) with \(L(t)=\int e^{-tE}\,d\nu(E)\) for all \(t>0\).

**(b) Atom alternative.** Under (1.1):
1. \(L\equiv 0\) is possible (total escape/vacuum-only limit; \(E_{N,1}\to\infty\)).
2. If \(L\not\equiv0\), then \(L(t)=\sum_{r\ge1} m_r e^{-tE_r}\) with \(E_r>0\), \(E_r\uparrow\infty\), and finite integer multiplicities \(m_r\in\mathbb N\). In particular **no non-atomic positive limit measure can arise from unit atoms**; the limit support is discrete in every bounded interval.
3. The limit can have finitely many atoms: if \(L(t)=\sum_{r=1}^k m_r e^{-tE_r}\) with \(k<\infty\), then all remaining spectral weight escapes in Laplace sense (for every \(\varepsilon>0\), \(\sum_{E_{N,j}>\varepsilon}e^{-t\varepsilon E_{N,j}}\to\) the limit; any infinite-rank transfer family whose fixed levels have finite limits must instead have infinitely many atoms).
*Proof.* (1.2) is Markov on \(E>R\) with \(e^{-t_0E}\le e^{-(t_0-t_1)R}e^{-t_1E}\). (1.3) follows since every atom in \([a,b]\) contributes at least \(e^{-t_0b}\). For (b), choose a subsequence for which the finite measures \(e^{-t_0E}\mu_N\) converge weakly by (1.2); consistency in \(t\) (finite-dimensional distributions) and uniqueness of Laplace transforms on \((0,\infty)\) give one \(\nu\). By (1.3), \(\nu([a,b])\le e^{t_0b}L(t_0)<\infty\), and any interval \([a,b]\) carries at most finitely many unit-limit atoms because \(\nu([a,b])\) is bounded by a constant times its number of atoms; a continuous part is impossible since each atom has mass \(\ge1\) and local mass is bounded. Multiplicity is integer by counting coalescing unit atoms. \(\square\)

**Relation to C03.** UET of exponentially tilted spectra is *not* an extra hypothesis once Laplace convergence holds at all \(t>0\): it follows from convergence at two times. It does **not** imply tightness of unweighted counting measure (see witness report below), nor does it imply (P) no-escape of ordered levels.

---

## 2. Theorem 2 - All-\(L\) block-spin scope (`PROVED`; exact oversight correction)

Let \(A\) be a gauge-invariant positive action on a periodic 4D torus with trace-class transfer operators, \(L\ge2\) integer, \(S\ge1\), \(M\ge1\). Straight-path blocking \(V_{y,\mu}=\prod_{j=0}^{L-1}U_{Ly+je_\mu,\mu}\) gives the exact pushforward \(e^{-(\mathcal B_LA)(V)}=\int_{Q_b^{-1}(V)}e^{-A(U)}d\nu_V(U)\).

**(a) Total spectrum for every \(L\ge2\) (`PROVED`).** Partition-function equality \(Z_{S^3\times M}(\mathcal B_LA)=Z_{(LS)^3\times LM}(A)\) gives
\[
\operatorname{Tr}\bigl(T_A(LS)^L\bigr)^M=\operatorname{Tr}T_{\mathcal B_LA}(S)^M\quad(\forall M\ge1), \tag{2.1}
\]
hence, via the Fredholm determinant, the nonzero spectra with multiplicity agree:
\[
\operatorname{spec}_{\neq0}\bigl(T_A(LS)^L\bigr)=\operatorname{spec}_{\neq0}\bigl(T_{\mathcal B_LA}(S)\bigr),
\qquad r_i^{\rm coarse}=(r_i^{\rm fine})^L, \tag{2.2}
\]
and the total excited trace satisfies \(L_{{\rm tot},N'}^{(s)}(t;\mathcal B_LA)=L_{{\rm tot},N}^{(s)}(t;A)\) for \(N=L N'\) and all \(t>0\).

**(b) Sectorwise centre grading: odd \(L\) (`PROVED`, report) and even-\(L\) obstruction (`PROVED` caveat).** For \(Z_2^3\) center grading, a uniform fine centre shift \(z\in Z_2^3\) multiplies each coarse block product by \(z^L\). For **odd** \(L\), \(z^L=z\), so the fine centre action descends to the coarse centre action and (2.2) holds sector by sector. For **even** \(L\), \(z^L=1\): the uniform fine centre transformation acts trivially on every coarse link, so the odd-\(L\) lifting proof gives no sector identification. Hence sectorwise equivariance is established only for odd \(L\); using it for even \(L\) is unjustified (treat even-\(L\) sector matching as `OPEN`). Total trace surgery (2.1)-(2.2) is unaffected.

---

## 3. Certified computation (`checks.log`; outward-rounded Decimal intervals + exact rationals)

`certify.py` implements outward-rounded Decimal intervals (70-digit context, 85-digit working precision) and exact `Fraction` arithmetic; every check is re-run in `checks.log`.

### 3.1 Certificate C1 - exact 2D threshold separation (`PROVED` interval)
Constants certified:
- \(c=1/8192=1.220703125\times10^{-4}\);
- \(\delta=e^c-1=1.2207776338377107650\ldots\times10^{-4}\);
- \(a_*=\log(1/\delta)=9.0108523115021573060\ldots\).

Thresholds for the \(Z_2\) exact law \(X(s)=\log(1+e^{-2s^2})\) and the exact 2D SU(2) Wilson tower \(X_{\rm SU(2)}(s)=\log\sum_{m\ge0}e^{-(2/3)s^2m(m+2)}\):
\[
s_{Z_2}=\sqrt{a_*/2}=2.1225989154221008\ldots,\qquad
s_{\rm SU(2)}=2.1225989508054869\ldots, \tag{3.1}
\]
with closed interval certificates \((2.122598915,2.122598916)\) and \((2.122598950,2.122598951)\). Thus
\[
\boxed{s_{\rm SU(2)}-s_{Z_2}=3.5383\ldots\times10^{-8}>0} \tag{3.2}
\]
is **strictly certified**. Prior notes that quoted equality of the two thresholds at displayed precision (`2.122598951`/`2.122599`) are refined: they differ in the 8th decimal place; the SU(2) threshold is strictly larger.

The SU(2) certificate sums \(m=0,\ldots,35\) with rigorous monotone tail bound \( \le e^{-As_0^2(M+1)(M+3)}/(1-e^{-As_0^2(2M+5)})\); bisection certifies \(S(s_{\rm lo}^2)>e^c>S(s_{\rm hi}^2)\).

### 3.2 Certificate C2 - 2D SU(2) tuning table (`NUMERICAL`)
Solving \(N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=1\): \(\beta_N\approx6.466620756,24.494209803,96.498663436,384.499672351\) for \(N=2,4,8,16\); the tuning gives \(E_{1/2}=2s\) exactly for every \(N\) by construction (earlier working reports formula). This is a float table only (not interval-certified for \(\beta_N\)).

### 3.3 Certificate C3 - exact rational 2D \(Z_2\) all-\(L\) block identity
For \(t_f=\tanh\beta_f=1/2\), \(t_c=t_f^{L^2}\), \(r_f=(t_f)^{L\cdot L}=t_f^{L^2}=t_c^{1}=r_c\) exactly in `Fraction` arithmetic for \(L=2,3,4,5\). This verifies (2.1)-(2.2) exactly on the non-vacuous 2D Wilson gauge family, including even \(L\).

---

## 4. Boundary witnesses and corruption tests (`checks.log`)

All witnesses are exact rational/interval spectral data of abstract positive transfer operators with unit atoms; they are **not** 4D SU(2) Wilson data.
- **report (vacuum-only limit can cross \(1/8192\)).** \(E_{K,j}=\log K+j-1\): at \(K=65536\), \(t=1\), \(L_K(1)=K^{-1}/(1-e^{-1})=2.413904887\ldots\times10^{-5}<\delta\), so \((B^\circ)\) can be satisfied by a vacuum-only limit with every ordered level escaping. (Crossing threshold \(K\ge65531.7\) at \(s=1\).)
- **report (all-\(t\) trace convergence without no-escape/UET of counting measure).** \(\mu_N=\delta_1+\sum_{j=2}^{N}\delta_{N^2}\): for every fixed \(t>0\), \(L_N(t)\to e^{-t}\) (one-atom limit) while \(E_{N,2}=N^2\to\infty\), so ordered-level no-escape (P) fails; the unweighted state count \(N-1\to\infty\) escapes at high energy though tilted measures are tight by (1.2). Certified at \(t=1\): values \(L_N(1)=e^{-1}+(N-1)e^{-N^2}\) for \(N=4,8,16,32,64\) enclose \(e^{-1}=0.36787944117\ldots\).
- **report (exponent drift: fixed integer moments do not give physical-time traces).** On the normalized 2D block, spectra \(\{1,e^{-1/N}\}\) give total fixed-\(M\) trace \(1+e^{-M/N}\to1\) for every fixed integer \(M\), while the principal physical-time excited trace at \(t=1\) is \(e^{-tN\cdot1/N}=e^{-1}\). Thus fixed-\(M\) power-trace convergence alone does not imply `(CTL)_s`; the \(N\)-dependent exponent \(tN\) must be controlled (this is why the coarse-box equivalence (RG-LIM) fixes \(N_0\)).
- **Corruption tests.** Perturbing the certified SU(2) bracket by \(+10^{-6}\) is rejected; asserting a false upper bound \(\delta>1.2\times10^{-4}\) is rejected; uncorrupted bracket passes. `checks.log` ends `ALL CERTIFICATES PASSED`.

---

## 5. Ledger / exact status

| Item | Label | Where |
|---|---|---|
| UET from all-\(t\) Laplace convergence; atom dichotomy (no continuous part; zero/finite/infinite atom alternatives) | `PROVED` (abstract positive transfer model class) | §1 |
| Total nonzero-spectrum block-spin equivariance all \(L\ge2\); odd-\(L\) sectorwise; even-\(L\) uniform-centre lift obstruction | `PROVED`; even-\(L\) sectorwise left `OPEN` | §2 |
| Certified thresholds \(s_{Z_2}<s_{\rm SU(2)}\), gap \(3.538\times10^{-8}\); constants \(\delta,a_*\) | `PROVED` interval computation | §3.1, C1 |
| 2D SU(2) tuning table N=2..16 | `NUMERICAL` | §3.2, C2 |
| Exact rational 2D \(Z_2\) block identity \(L=2,3,4,5\) | `PROVED` exact | §3.3, C3 |
| earlier working reports/report boundary witnesses (vacuum crossing; convergence without no-escape; fixed-moment exponent drift) | `COUNTEREXAMPLE` in stated abstract class | §4 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` | **`OPEN`** | unchanged |

**Reproduction:** `cd the working archive && python3 certify.py` (pure stdlib; runs in <1 min; writes stdout = `checks.log` content).
**Public submission:** via `the release process/submit_public.py --wave report --slot report --theme principal ...` (see `submission.log`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
