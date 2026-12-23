# report - R11 Bessel recurrence and intermediate-law invariants (B2 breach-independent)

**Slot:** report · **Opening 37** · **Role:** B2 Breach-Independent (independent second method)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; external statements are `CLAIMED`/`QUOTE` from report unless marked otherwise.

---

## 0. Verdict at a glance

1. **Naive Wilson-curve rigidity is FALSE (`COUNTEREXAMPLE`, exact).** The positive central probability measures
   \[
   \mu_\rho:=\frac{1+\rho}{2}\,\delta_I+\frac{1-\rho}{2}\,\delta_{-I},\qquad |\rho|\le 1,
   \]
   have normalized character ratios \(r_{2k}=1\), \(r_{2k+1}=\rho\) (\(r_0=1\)), satisfy \(W_n(r)=0\) for **every** \(n\ge1\) identically, obey the positive-definite bound \(|r_n|\le1\), yet are non-Wilson for every \(|\rho|<1\). The endpoints \(\rho=1\) and \(\rho=-1\) are the moment limits \(\beta\to+\infty\) and \(\beta\to-\infty\) of the Wilson curve. Thus \(W_n=0\) for all \(n\), even together with measure positivity, does **not** force a Wilson law; a decay/Rajchman condition (equivalently exclusion of the \(\delta_I,\delta_{-I}\) centre mixtures) is necessary.

2. **Sharp rigidity with decay (`PROVED` for sequences with \(r_n\ne0\ \forall n\ge1\)).** Let \(r_n=\int \psi_n\,d\mu\) be the normalized character ratios of a central probability measure \(\mu\) on SU(2). If \(r_n\to0\) (in particular if \(\mu\ll\) Haar; open to singular Rajchman measures too), then
   \[
   W_n(r)=0\ \ \forall n\ge1 \quad\Longleftrightarrow\quad r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)}\ \forall n\ge0\ \text{for some }\beta\in\mathbb R,
   \]
   with \(\beta=0\) interpreted as Haar \(r_n=\delta_{n0}\). Physical single-plaquette Wilson is \(\beta>0\) (and \(r_1>0\)); \(\beta<0\) is the positive density \(e^{\beta\cos\phi}\) (negative coupling), not a separate exotic solution. The only other bounded sequences of the recurrence are the \(\lambda=0\) two-point centre mixtures above (they do not decay: \(r_{2k}=1\)).

3. **Finite-truncation non-Wilson solutions exist at every order (`PROVED`, explicit).** For every \(N\ge1\) and every base \(\beta_0\), perturbing the normalized Wilson density by \(\varepsilon\chi_{N+3}\) with \(|\varepsilon|\) small enough for positivity preserves \(r_1,\dots,r_{N+2}\) and therefore satisfies \(W_1=\cdots=W_N=0\) **exactly**, while being absolutely continuous, non-Wilson, and having
   \[
   W_{N+1}=-(N+2)\,r_{N+1}\,\frac{\varepsilon}{N+4}\ne0.
   \]
   Hence no finite truncation \(W_1=\cdots=W_N=0\) rigidifies positive laws, even inside the absolutely continuous class; the infinite-order condition is essential (its content is precisely the decay/minimal-solution selection).

4. **Blocking action on \(W_n\) (`PROVED` exact leading asymptotics + invariant branch; `NUMERICAL` global positivity).** The exact 2D \(b=2\) single-plaquette character RG is the convolution power map \(r_n\mapsto r_n^{[p]}\) with \(p=4\) (general \(b^2\)-fold central convolution \(p=b^2\)). For Wilson input:
   - \(W_n(r_W)=0\), but for every \(p\ge2\)
     \[
     W_n(r_W^{[p]})=\frac{(n+1)\,\bigl(1-((n+1)/(n+2))^{p-1}\bigr)}{2^{2np}\,((n+1)!)^{2p}}\ \beta^{2np}+O(\beta^{2np+2})>0.
     \]
     In particular \(W_1(r_W^{[4]})=\frac{19}{884736}\beta^8-\frac{7}{884736}\beta^{10}+\frac{373}{212336640}\beta^{12}-\cdots>0\) (our \(W_n\) convention is twice the simplified \(W_1\) of report; the simplified germ reproduces report exactly: \(19/1769472\,\beta^8-7/1769472\,\beta^{10}+\dots\)).
   - Numerically \(W_n(r_W^{[p]})>0\) on the grid \(p=2,\dots,6\), \(\beta\in[0.01,40]\), \(n=1,\dots,7\) (zero failures; minimum at the smallest \(\beta\)). Thus power blocking sends the Wilson curve strictly into the \(W_n>0\) side of the defect; blocking is **not** a symmetry of the Wilson zero locus.
   - By contrast the \(\lambda=0\) centre-mixture branch is preserved by power blocking: \(r_{2k}=1\mapsto1\), \(r_{2k+1}=\rho\mapsto\rho^{p}\), giving \(\mu_{\rho^p}\). So the \(W_n=0\) locus is not preserved on the Wilson branch but contains an exactly invariant singular branch. **Conjecture (`NUMERICAL`/`PROOF SKETCH WITH GAPS`):** \(W_n(r_W^{[p]})>0\) for all \(p\ge2\), \(n\ge1\), \(\beta>0\). The exact small-\(\beta\) coefficient is `PROVED`.

5. **Adjacent-law comparison.** External all-coupling/large-\(N\) results (Francescato 3D SU(2), Misumi \(\mathbb R^2\times T^2\), Shen anisotropic, Nissim U(N)) are `CLAIMED` and concern full lattice/transfer measures, not the single-plaquette \(W_n\) defect. The unblocked single-plaquette Wilson marginal has \(W_n=0\) in every dimension and orientation (same local density); blocked/intermediate laws are non-Wilson already at rung 1 (earlier working reports; confirmed by our 2D exact map). No external theorem supplies or refutes rigidity, and no 4D mass-gap claim is made.

---

## 1. Definitions and exact recurrence

For a central probability measure \(\mu\) on SU(2), let \(\chi_n\) be the spin-\(n/2\) character, \(d_n=n+1\), \(\psi_n:=\chi_n/d_n\) the normalized character (so \(|\psi_n|\le1\), \(\psi_0=1\)), and
\[
r_n:=\int_{\mathrm{SU}(2)}\psi_n\,d\mu,\qquad r_0=1.
\]
This is the convention of report: for the single-plaquette Wilson density \(e^{\beta\cos\phi}\) relative to Haar (conjugacy angle \(\phi\in[0,\pi]\)), \(r_n=c_n/c_0=I_{n+1}(\beta)/I_1(\beta)\). The Bessel recurrence \(I_n-I_{n+2}=\frac{2(n+1)}{\beta}I_{n+1}\) gives, for every \(n\ge1\),
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}\,r_n. \tag{1.1}
\]
Put \(q_n(r):=(r_{n-1}-r_{n+1})/r_n\) when \(r_n\ne0\), and define
\[
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}). \tag{1.2}
\]
(Note \(W_1^{\text{report simplified}}=W_1/2\).) Direct algebra gives the useful defect identity
\[
W_n(r)=r_n r_{n+1}\bigl[(n+1)q_{n+1}-(n+2)q_n\bigr]. \tag{1.3}
\]

## 2. Algebraic solution of \(W_n=0\) for all \(n\)

**Proposition 2.1 (`PROVED`).** Assume \(r_n\ne0\) for all \(n\ge1\). Then \(W_n(r)=0\ \forall n\ge1\) iff there is \(\lambda\in\mathbb R\) such that
\[
q_n=(n+1)\lambda\quad\forall n\ge1,\qquad\Longleftrightarrow\qquad r_{n-1}-r_{n+1}=(n+1)\lambda r_n\quad\forall n\ge1. \tag{2.1}
\]
*Proof.* By (1.3), \(W_n=0\iff(n+1)q_{n+1}=(n+2)q_n\), whose general solution is \(q_n=(n+1)q_1/2\); set \(\lambda=q_1/2\). ∎

The recurrence (2.1) has a two-parameter solution space for fixed \(\lambda\), with \(r_0=1\) and \(r_1=\rho\) arbitrary; the parameters are \((\lambda,\rho)\). However, positivity gives the bound \(|r_n|\le1\) (since \(r_n=\int\psi_n\,d\mu\), \(|\psi_n|\le1\)). This selects at most a one-parameter subset:

- **\(\lambda=0\).** (2.1) gives \(r_{n+1}=r_{n-1}\), hence \(r_{2k}=1\), \(r_{2k+1}=\rho\) for all \(k\ge0\). These are exactly the moments of the two-point centre mixture \(\mu_\rho=\frac{1+\rho}{2}\delta_I+\frac{1-\rho}{2}\delta_{-I}\) for \(|\rho|\le1\): at \(I\), \(\psi_n(I)=1\); at \(-I\), \(\psi_n(-I)=(-1)^n\); so the mixture gives \(1\) on even \(n\) and \(\rho\) on odd \(n\). (Proof: characters \(\chi_n(I)=n+1\), \(\chi_n(-I)=(-1)^n(n+1)\).) All these measures are singular w.r.t. Haar and have \(r_{2k}=1\not\to0\).
- **\(\lambda>0\).** Put \(\beta=2/\lambda>0\). The two linearly independent solutions of (2.1) are \(I_{n+1}(\beta)\) and \((-1)^n K_{n+1}(\beta)\) (Bessel recurrences \(I_n-I_{n+2}=(2(n+1)/\beta)I_{n+1}\) and \((-1)^{n-1}K_n-(-1)^{n+1}K_{n+2}=(2(n+1)/\beta)(-1)^nK_{n+1}\)). As \(n\to\infty\),
  \[
  |(-1)^n K_{n+1}(\beta)|\sim \tfrac12\Gamma(n+1)\bigl(\tfrac{2}{\beta}\bigr)^{n+1},
  \]
  which grows factorially and violates \(|r_n|\le1\) unless its coefficient vanishes. Then \(r_n=A I_{n+1}(\beta)\); \(r_0=1\) gives \(A=1/I_1(\beta)\) and \(r_n=I_{n+1}(\beta)/I_1(\beta)\).
- **\(\lambda<0\).** Put \(\beta=2/\lambda=-x<0\), \(x>0\). One solution is \(I_{n+1}(-x)=(-1)^{n+1}I_{n+1}(x)\) (the negative-coupling Wilson sequence \(I_{n+1}(\beta)/I_1(\beta)\), which is positive-definite with density \(e^{-x\cos\phi}\)); the independent real solution \(K_{n+1}(x)\) grows factorially and is excluded by \(|r_n|\le1\).
- **Boundary \(\beta=0\).** The limit \(r_n=0\) for \(n\ge1\) (Haar) satisfies \(W_n=0\) for all \(n\) and is the \(\beta\to0\) endpoint of the Wilson curve; it is not in the \(\lambda=0\) branch (\(r_2=1\) there).
- **Endpoints \(\rho=\pm1\).** \(r_n(\beta)\to1\) for every fixed \(n\) as \(\beta\to+\infty\), and \(r_n(\beta)=(-1)^n r_n(|\beta|)\to(-1)^n\) as \(\beta\to-\infty\); these are precisely \(\mu_{\rho=1}=\delta_I\) and \(\mu_{\rho=-1}=\delta_{-I}\). For finite \(\beta\), the Wilson law is not a centre mixture.

**Zero entries (`PROOF SKETCH WITH GAPS` for arbitrary zero patterns).** If \(r_k=0\) for some \(k\): consecutive zeros force all subsequent and preceding \(r_n=0\) (\(W_{n}\) reduces to \((n+2)r_{n+1}^2=0\)), giving Haar. A single zero with nonzero neighbours \(r_{k-1}=r_{k+1}=a\) requires \(r_{k-1}=r_{k+1}\) by \(W_k=0\); the bounded branches compatible with the checked orders are the \(\lambda=0\) centre mixtures (odd zeros for \(\rho=0\)) and Haar. A complete symbolic case split over all zero patterns was not finished; the main theorem and counterexample above cover the nonzero case and the explicit mixture/Haar cases.

**Corollary 2.2 (rigidity with decay).** If \(\mu\) is a central probability measure with \(r_n\to0\) (for instance \(\mu\ll\) Haar, by dominated convergence since \(|\psi_n|\le1\) and \(\psi_n\to0\) a.e.), then \(W_n=0\ \forall n\ge1\) forces \(\mu\) to be a Wilson law with \(\beta\in\mathbb R\) (Haar at \(\beta=0\)). In particular, no non-Wilson absolutely continuous law satisfies \(W_n=0\) at all orders.

## 3. The non-Wilson positive solution of \(W_n=0\) all \(n\) (`COUNTEREXAMPLE`)

Take \(\rho=0\): \(\mu_0=\tfrac12(\delta_I+\delta_{-I})\). Then \(r_n=1\) for even \(n\), \(0\) for odd \(n\). Directly:
- for even \(n\), \(r_n=r_{n+2}=1\) and \(r_{n-1}=r_{n+1}=\rho\), so both terms of \(W_n\) vanish;
- for odd \(n\), \(r_n=r_{n+2}=\rho\) and \(r_{n-1}=r_{n+1}=1\), so both terms vanish.
The same exact check holds for every \(|\rho|\le1\); `checks.py` §3 verifies \(W_n=0\) for \(n=1,\dots,49\) for \(\rho\in\{-1,-\frac12,0,\frac12,1,\frac23\}\). All these \(\mu_\rho\) are probability measures (\(|r_n|\le1\) automatic), so the failure is not a positivity technicality: it is the absence of decay. \(\mu_\rho\) is singular with respect to Haar (atomic), and \(r_{2k}=1\not\to0\).

## 4. Finite-truncation non-Wilson absolutely continuous solutions (`PROVED`)

Let \(\beta_0\in\mathbb R\), \(w_{\beta_0}(\phi):=e^{\beta_0\cos\phi}/a_0\) be the normalized Wilson density with respect to Haar, \(a_0=\int e^{\beta_0\cos\phi}d\mu_{\mathrm{Haar}}=2I_1(\beta_0)/\beta_0\) (for \(\beta_0>0\)), and \(\chi_m(\phi)=\sin((m+1)\phi)/\sin\phi\). For \(N\ge1\) set \(m=N+3\). Since \(\{\chi_j\}_{j\ge0}\) are orthonormal in \(L^2(\mathrm{SU}(2),\mathrm{Haar})\), the density
\[
w_\varepsilon(\phi)=w_{\beta_0}(\phi)+\varepsilon\,\chi_m(\phi)
\]
has integral \(1\), is strictly positive for
\[
|\varepsilon|<\frac{\min_\phi w_{\beta_0}(\phi)}{\max_\phi|\chi_m|}\quad\text{(it suffices }|\varepsilon|<\frac{e^{-|\beta_0|}}{a_0(m+1)}\text{ for }\beta_0>0\text{),}
\]
and its moments satisfy \(r_j(w_\varepsilon)=r_j(w_{\beta_0})\) for **all** \(j\ne m\), while \(r_m(w_\varepsilon)=r_m(w_{\beta_0})+\varepsilon/(m+1)\). Since \(W_n\) involves only \(r_{n-1},r_n,r_{n+1},r_{n+2}\), for \(n\le N\) only moments \(r_0,\dots,r_{N+2}\) appear, all unchanged; hence
\[
W_1(w_\varepsilon)=\cdots=W_N(w_\varepsilon)=0
\]
exactly. But \(W_{N+1}\) depends linearly on \(r_{N+3}=r_m\), giving
\[
W_{N+1}(w_\varepsilon)-W_{N+1}(w_{\beta_0})=-(N+2)r_{N+1}\frac{\varepsilon}{m+1}=-(N+2)r_{N+1}\frac{\varepsilon}{N+4}\ne0.
\]
The perturbed law is absolutely continuous and positive but non-Wilson: it matches the Wilson law at \(r_1,r_2\) (which determine \(\beta_0\) on \(\beta>0\) by strict monotonicity of \(I_2/I_1\)) and differs at \(r_m\). `checks.py` §5 verifies positivity on a 2001-point grid and the exact defect formula for \(N=1,2,4,8,12\) (\(\beta_0=3\); all PASS).

## 5. Blocking action on \(W_n\)

**5.1 Exact convolution power map (`PROVED`).** In the 2D single-plaquette SU(2) character RG, blocking \(b=2\) replaces the four fine plaquette holonomies by their product, so the coarse character ratios are \(r_n\mapsto r_n^{[4]}\) (report §3.1; exact Fourier convolution). More generally a \(p\)-fold central convolution multiplies the normalized character Fourier coefficient \(r_n\) by itself: \(r_n\mapsto r_n^{[p]}\) (\(p=b^2\) for \(b\times b\)).

**5.2 Wilson input (`PROVED` leading germ).** Let \(r_n=r_n^W(\beta)\). Using \(r_n\sim(\beta/2)^n/(n+1)!\) as \(\beta\to0\) (from \(I_{n+1}\sim(\beta/2)^{n+1}/(n+1)!\)), for \(s_n=r_n^p\) the lowest-degree term of \(W_n(s)\) is degree \(2np\):
\[
(n+1)s_n^2-(n+2)s_{n+1}s_{n-1}
=(\beta/2)^{2np}\frac{n+1}{((n+1)!)^{2p}}\Bigl[1-\Bigl(\frac{n+1}{n+2}\Bigr)^{p-1}\Bigr].
\]
Therefore, for \(p\ge2\),
\[
W_n(r_W^{[p]})=\frac{(n+1)\,2^{-2np}}{((n+1)!)^{2p}}\Bigl[1-\Bigl(\frac{n+1}{n+2}\Bigr)^{p-1}\Bigr]\beta^{2np}+O(\beta^{2np+2})>0. \tag{5.1}
\]
At \(p=1\) the bracket vanishes identically (Wilson). Exact `Fraction` series `checks.py` §1-2 verify (5.1) for \(n=1,2,3\), \(p=2,3,4,5\) through \(\beta^{24}\), and the simplified \(W_1\) germ of \(r_W^{[4]}\):
\[
W_1(r_W^{[4]})/2=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{373}{424673280}\beta^{12}-\frac{155}{1019215872}\beta^{14}+\cdots,
\]
matching report exactly (agreement with the prior Bessel-series calculation). In our \(W_n\) convention the leading term is \(19/884736\,\beta^8\).

**5.3 Numerical sign table (`NUMERICAL`).** With our \(W_1\) convention, evaluating Wilson \(r_n(\beta)\) and \(s_n=r_n^4\):

| \(\beta\) | 0.5 | 1 | 2 | 5 | 10 | 20 |
|---|---:|---:|---:|---:|---:|---:|
| \(W_1(r_W^{[4]})\) | \(7.657\times10^{-8}\) | \(1.506\times10^{-5}\) | \(1.517\times10^{-3}\) | \(4.807\times10^{-2}\) | \(6.184\times10^{-2}\) | \(2.437\times10^{-2}\) |
| \(W_2(r_W^{[4]})\) | \(2.11\times10^{-16}\) | \(9.49\times10^{-12}\) | \(1.62\times10^{-7}\) | \(1.09\times10^{-3}\) | \(1.50\times10^{-2}\) | \(2.02\times10^{-2}\) |

At \(\beta=10\): \(W_3=1.289\times10^{-3}\), \(W_4=4.49\times10^{-5}\), \(W_5=6.93\times10^{-7}\), decaying in \(n\). Across \(\beta\in[0.01,0.02,0.05,0.1,0.2,0.5,1,2,5,10,20,40]\), \(p=2,\dots,6\), \(n=1,\dots,7\): zero negative values; minimum \(W\) is \(1.25\times10^{-83}\) at \(p=2\) and smallest \(\beta\) (positive). Thus the blocked Wilson law lies on the \(W_n>0\) side on all tested points. `PROOF SKETCH WITH GAPS`/`OPEN`: all-\(\beta\), all-\(n\), all-\(p\ge2\) positivity.

**5.4 Invariant singular branch (`PROVED`).** Under \(r\mapsto r^{[p]}\), the two-point mixture \(\mu_\rho\) maps to \(\mu_{\rho^p}\): even moments stay \(1\), odd moments \(\rho\mapsto\rho^p\), which remains in \(|\rho'|\le1\). Hence \(W_n=0\) all \(n\) is preserved on the \(\lambda=0\) branch for every \(p\), while the Wilson branch leaves it for every \(p\ge2\) (leading term (5.1)). Classification of power-blocking action on the bounded \(W_n=0\) locus:
- Wilson \(\beta\in\mathbb R\) → leaves zero locus into \(W_n>0\) (leading `PROVED`; global `NUMERICAL`/conjecture);
- centre mixtures \(\mu_\rho\) → map to centre mixtures \(\mu_{\rho^p}\) (stays zero locus);
- Haar (\(\beta=0\)) → fixed Haar (stays zero locus).
The exact 4D blocked law is non-Wilson already in \(\chi_2/\chi_3\) at \(\beta^8/\beta^{12}\) with mismatch ratios \(8/27,1/27\) (report, quoted report/150); our \(p\)-power result is exact only for the 2D character-RG tower, while 4D blocking is not a pure power map and remains outside this exact calculation (`OPEN` for a 4D analogue of (5.1)).

## 6. Adjacent 3D / large-\(N\) / anisotropic laws (external, `CLAIMED`)

From the verified report survey (2026-12-23) and foreign sources; no external result is re-proved here and none is a 4D pure Wilson mass-gap input:

| Source (credit) | Setting / claimed result | Relation to \(W_n\) / status |
|---|---|---|
| A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed) | 3D SU(2) Wilson: transfer-matrix gap, unique periodic limit in dyadic windows, area law for \(0<\beta\le1.80\), computer-certificate-assisted | 3D, not 4D; unblocked single-plaquette marginal is the same SU(2) Wilson density so \(W_n=0\) locally, but the paper gives no blocked-law \(W_n\) or rigidity statement; `CLAIMED`, no transfer |
| T. Misumi, arXiv:2612.00849 | SU(2) on \(\mathbb R^2\times T^2\) with unit 't Hooft flux, fixed compact \(N\), weak coupling \(g_0\to0\): vacuum, clustering, area-law upper bound, gap \(\to\omega_0\), glueball | Not \(\mathbb R^4\); twisted flux sector; local fine Wilson marginal again \(W_n=0\); no \(W_n\) input; `CLAIMED` |
| H. Shen, arXiv:2611.39042 | Anisotropic lattice YM, semi-strong couplings, 3D+ arbitrary \(\beta_{12}\) and small \(\beta_{13},\beta_{23}\), uniqueness | Not 4D weak crossover; orientation-dependent single-plaquette Wilson marginals (each \(W_n=0\)); no intermediate-law invariant; `CLAIMED` |
| R. Nissim, arXiv:2510.22788 | U(N) lattice YM in 't Hooft regime: mass gap, unique infinite-volume limit, large-\(N\) via U(1)×SU(N) | Different gauge group/character normalization; our SU(2) \(W_n\) does not directly apply; `CLAIMED` |
| report (internal prior) / report survey | Wilson Bessel recurrence, exact \(W_1(r^4)\) germ, U(1) Villain/cyclic separation, 4D coarse mismatch \(8/27,1/27\) | Agrees with §2 (Wilson identities), §5 (germ up to factor-2 convention); this report adds the counterexample, decay-rigidity theorem, finite-truncation construction, general \(p\)-power formula |

For U(1), the analogue recurrence \(R_1=r_0-r_2-(2/\kappa)r_1=0\) holds for U(1) Wilson and fails for Villain and cyclic heat-kernel laws (report; independently rechecked in `checks.py` §6 at \(\kappa=0.5,1,2,5\)). This reinforces that “Bessel-type recurrence zero” is a Wilson-specific algebraic locus but, as §3 shows, not a sufficient characterization absent the decay selection. No comparison to adjacent dimensions supplies a 4D gap or refutes actual 4D SU(2) Wilson; all such statuses remain `OPEN`.

## 7. Files, checks, limits, open items

**Files (all in `the working archive`):**
- `REPORT.md` - this report.
- `checks.py` - pure-stdlib exact `Fraction` power series and floating checks; sections 1-6 as described; **103 PASS / 0 FAIL**.
- `logs/checks.log` - deterministic output.
- `explore.py`, `explore2.py` - exploratory scans retained for reproducibility of the numerical positivity table (not required by `checks.py`).

**Exact scope / non-overclaims:** All statements labelled `PROVED` are finite algebra, exact series identities, explicit measure constructions, or the elementary recurrence/Bessel classification proved in §2; `NUMERICAL` tables are double-precision, not interval-certified; global positivity of \(W_n(r_W^{[p]})\) is conjectural; zero-inclusive classification is a proof sketch; no actual 4D SU(2) Wilson intermediate-law estimate, no `(H2)`/`(BL)` closure, no continuity/mass-gap theorem, and no Clay claim is made. External results are `CLAIMED` and credited to their authors/repos with licences as listed; no unlicensed material is copied.

**Open / next bounded tasks:**
1. Complete the zero-pattern proof for bounded solutions of \(W_n=0\) all \(n\) (expected exactly Wilson \(\beta\in\mathbb R\cup\{0\}\) plus \(\mu_\rho\)).
2. Prove (or refute) the global positivity conjecture \(W_n(r_W^{[p]})>0\) for \(p\ge2,\beta>0,n\ge1\); equivalently prove a Turán/convexity inequality for the defect identity (1.3) under power maps.
3. Compute \(W_1\) for the exact 4D one-step blocked single-plaquette marginal beyond the \(\beta\)-germ and locate its sign relative to the Wilson locus; classify general blocking kernels (not pure powers) on \(W_n\).
4. Connect the \(W_n\) defect to the intermediate-law \(H2\)/pinning estimates of report (no implication is proved here; \(W_n\) is a single-plaquette diagnostic, not a 4D transfer-matrix criterion).

**Public submission:** via `the release process/submit_public.py --wave report --slot report --theme block` only (private inbox); permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/apply/commit/push; `the public repository` is never edited here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
