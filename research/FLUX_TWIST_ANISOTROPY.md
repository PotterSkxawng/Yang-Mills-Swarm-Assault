# report - Anisotropic flux/twist sector theory: exact factorization, flux-threshold switching, and sharp partial-twist LP budgets

**Slot:** report (Campaign C04, Proof/Breach 1) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` = exact finite/analytic algebra under displayed hypotheses (reduced model or finite positive-block spectrum, not actual Wilson unless stated); `PROVED-CONDITIONAL` = conditional on named convergence/input; `NUMERICAL` = deterministic high-precision evaluation; `COUNTEREXAMPLE`; `QUOTE`; `OPEN`. Actual 4D SU(2) Wilson statements remain `OPEN` throughout.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status: `OPEN`.** Nothing below proves or refutes `(B°)`, `(B_tun)`, Smith `E`, `(P_sec)`, FVC, a mass gap, or any Clay statement. All new theorems are exact finite-algebra or reduced-anisotropic-rotor results, with certified tables and explicit obstructions to erroneous extrapolations.

2. **Exact anisotropic free-rotor flux-sector factorization (`PROVED`).** For positive aspect variables \(x=(x_1,x_2,x_3)\) (isotropic principal case \(x_j=x=1/(4\beta_{\rm eff})\)), the eight centre-flux sector weights factor exactly as
   \[
   Z_0(x)=\tfrac12\Bigl(\prod_{j=1}^3\theta_3(4x_j)+1\Bigr),\qquad
   Z_e(x)=\tfrac12\prod_{j=1}^3\theta_3(4x_j)^{\,1-e_j}\theta_2(4x_j)^{\,e_j}\quad(e\ne0),
   \]
   with total \(Z_{\rm tot}=\sum_e Z_e=\tfrac12(1+\prod_j\theta_3(x_j))\), flux gaps \(\Delta_e=\sum_{j:e_j=1}x_j\), and excited traces
   \[
   \theta_0^{\rm exc}=\tfrac12(P-1),\qquad
   \theta_e^{\rm exc}=\tfrac12\prod_{j:e_j=1}\bigl[e^{x_j}\theta_2(4x_j)\bigr]\prod_{j:e_j=0}\theta_3(4x_j)-1\quad(e\ne0),
   \]
   \(P=\prod_j\theta_3(4x_j)\). Exact decomposition/twist identities and the full anisotropic shape table (7 shapes) are certified.

3. **Anisotropy switches the cheapest sector oscillation threshold (`PROVED` + `NUMERICAL` certified brackets); zero-flux keeps partition dominance (`PROVED`).** Define \(A(x)=e^x\theta_2(4x)\), \(D(x)=A(x)-\theta_3(4x)\), \(Q_j=\prod_{k\ne j}\theta_3(4x_k)\). Then exactly
   \[
   \boxed{\ \theta_{e_j}^{\rm exc}(x)<\theta_0^{\rm exc}(x)\iff D(x_j)\,Q_j<1\ } \tag{0.1}
   \]
   for the single-direction flux \(e_j\). In the isotropic case \(x_1=x_2=x_3=x\), \(D(x)\theta_3(4x)^2>1\) (re-verified; report Lemma 3.1), so zero flux is the cheapest threshold. **Anisotropy breaks this:** e.g. at the exact rational shape \(x=(2/5,2/5,25/256)\) (volume-normalized aspect \(\approx(2.02,2.02,1)\)), \(\theta_0^{\rm exc}=2.307537120\ldots\) while \(\theta_{(0,0,1)}^{\rm exc}=2.095544685\ldots\), a certified strict margin \(>0.15\). The switching boundary is bracketed along two one-parameter families: needle \(x=(x_0^3/q^2,q,q)\) crosses at \(q_*=0.159984714089418200\ldots\) (aspect \(r_*=1.95340492681115805\ldots\)); slab \(x=(q,q,x_0^3/q^2)\) crosses at \(q_*=0.307761330452593750\ldots\) (aspect \(r_*=1.36587533666050053\ldots\)). By contrast, for every \(x>0\), \(Z_0>Z_e\) for all \(e\ne0\), hence \(p_0>1/8\): the finite-time sector-dominance weight never switches; only the single-sector oscillation threshold \(\tau_e=\log(\theta_e^{\rm exc}/\delta)\) switches.

4. **Sharp partial-twist LP theorem and all \(GL(3,2)\) orbit constants (`PROVED`; `COUNTEREXAMPLE` to cubic-orbit misuse).** The full seven-twist tuple \(r=(r_k)_{k\ne0}\in\mathbb R^7\) is realizable by a positive centre-graded spectrum iff all eight Fourier weights \(p_e=\frac18\sum_{k\in K}\chi_e(k)r_k\ge0\) (the 7-simplex; no further facets). If only a subset \(S\subseteq K\setminus\{0\}\) of twist deficits \(d_k=1-r_k\) is controlled, the sharp bound on total flux \(p_{\rm flux}=1-p_0\) is the exact LP
   \[
   p_{\rm flux}\le B_S(d):=\min\Bigl\{\sum_{k\in S}\lambda_k d_k:\ \lambda_k\ge0,\ 2\sum_{k\in S:\,e\cdot k=1}\lambda_k\ge1\ \ \forall e\ne0\Bigr\}, \tag{0.2}
   \]
   finite iff \(\operatorname{rank}_{\mathbb F_2}S=3\). All nine \(GL(3,2)\) orbits of nonempty twist subsets are classified; the six rank-3 equal-deficit constants \(C_S\) are \(3/2,\,5/4,\,1,\,1,\,1,\,7/8\) (table below), each attained by an explicit primal distribution. For equal \(d\): \(|S|=3\) independent gives \(p_{\rm flux}\le \tfrac32 d\) (hence \(r\ge0.999918624758\ldots\)), 4-twist containing a Fano line gives \(\tfrac54 d\), 4-cap/5/6 twists give \(d\), all 7 give \(\tfrac78 d\) (hence \(r\ge0.999860499586\ldots\)). **Erratum/caveat:** the cubic-orbit inequality \(p_{\rm flux}\le\tfrac32 d_1\) used in earlier working reports is **false without cubic symmetry**: half the mass in \(e=(1,1,0)\) gives \(d_{(1,0,0)}=0\) and \(p_{\rm flux}=1/2\). The correct anisotropic bound from the three axial twists is \(p_{\rm flux}\le (d_{(1,0,0)}+d_{(0,1,0)}+d_{(0,0,1)})/2\), sharp.

5. **Sector budget and flux-vacuum audit (`PROVED`).** Under `(B°)` (\(X=\log Z\le c=1/8192\), \(\delta=e^c-1\), \(a_*=\log(1/\delta)=9.0108523115\ldots\)): if the zero-flux trace is bounded by \(z\le A\) and twist data obey the LP bound \(p_{\rm flux}\le \sum_{k\in S}\lambda_k d_k\), then
   \[
   \sum_{k\in S}\lambda_k d_k\le B_{\max}(A):=1-(1+A)e^{-c}\quad\Longrightarrow\quad (B^\circ). \tag{0.3}
   \]
   At \(A=0\), \(B_{\max}(0)=1-e^{-c}=0.0001220628622225587\ldots\). Every nonzero sector necessarily obeys ground-weight bound \(\Delta_e\ge a_*\) and joint sector budget
   \(\theta\ge\sum_e e^{-\Delta_e}(1+e^{-\Omega_e}\theta_e^{\rm exc})\). In actual reflection-positive Wilson theory the Perron vacuum lies strictly in the zero-flux sector \(e=0\) (`PROVED`, positivity-improving \(T\); no ground-sector switching). In the reduced anisotropic rotor the single-sector vacuum threshold switches as in item 3, but the free-rotor gaps at \(\beta_{\rm eff}=1\) have ground-weight sum \(\sum_{e\ne0}e^{-\Delta_e}\in[3.389,4.628]\gg\delta\) for all seven shapes, so free gaps cannot pass `(B°)` for any oscillation; choosing a switched nonzero sector as vacuum further requires the zero-flux gap \(\Delta_0\ge a_*\), whereas every certified switched direction has free gap \(x_{\rm short}\le1/4<a_*\). Thus anisotropy changes the cheapest scalar-sector threshold (lowering the single-sector oscillation target by \(\log(\theta_0^{\rm exc}/\theta_{\min}^{\rm exc})\), e.g. \(0.0964\) at slab (2,2,1)) but opens no free flux-vacuum loophole at the principal free-rotor point; the cost is transferred to a required nonperturbative zero-sector gap \(\Delta_0\ge a_*\).

6. **Certified reproducibility and corrections.** `checks.py` → `checks.log`: **403 PASS / 0 FAIL**, pure stdlib `Fraction` + 60-digit `Decimal` theta enclosures with geometric tail bounds. It verifies constants, exact factorizations, all shape tables, both switching brackets, Hadamard simplex identities, all 9 \(GL(3,2)\) orbit classifications, dual certificates+primal witnesses for all 6 rank-3 LP constants, random-spectrum inequalities, and free-gap budgets. Inherited constants checked; no new actual-Wilson input.

---

## 1. Setup, scope, and conventions

Let \(K=\mathbb F_2^3\) label the eight centre-flux sectors \(e\in\{0,1\}^3\) of the reduced principal-box free rotor on a rectangular spatial torus, with anisotropic variables \(x=(x_1,x_2,x_3)\in\mathbb R_{>0}^3\). In the isotropic principal box \(x_1=x_2=x_3=x=1/(4\beta_{\rm eff})\) (`QUOTE` earlier working reports). For fixed physical volume/time/coupling of the reduced model, shape variation preserves the product \(x_1x_2x_3\); our certified tables fix \(x_0=1/4\) (\(\beta_{\rm eff}=1\)) so \(x_1x_2x_3=x_0^3=1/64\). The free-rotor anisotropic trace is `QUOTE`/re-verified:
\[
\theta_{\rm free}^{\rm shape}=\tfrac12\Bigl(\prod_{j=1}^3\theta_3(x_j)-1\Bigr),
\qquad
\theta_3(z)=\sum_{n\in\mathbb Z}e^{-z n^2},\quad
\theta_2(z)=\sum_{n\in\mathbb Z}e^{-z(n+1/2)^2},
\]
using \(\theta_3(4x)+\theta_2(4x)=\theta_3(x)\) (integer parity split). Centre twist ratios are \(r_k=\sum_e\chi_e(k)p_e\), \(\chi_e(k)=(-1)^{e\cdot k}\), with \(p_e=Z_e/Z_{\rm tot}\); twist deficits \(d_k:=1-r_k\).

All theta evaluations below are enclosed by `checks.py` in 60-digit `Decimal` intervals: positive series truncated with explicit geometric tails and safety margin \(10^{-45}\); inequalities are accepted only if interval-separated. Exact twists/simplex/LP arithmetic uses `fractions.Fraction`.

---

## 2. Theorem 1 - exact anisotropic flux-sector factorization

**Theorem 1.1 (`PROVED`, reduced anisotropic free rotor).** For every \(x>0\),
\[
\begin{aligned}
Z_0(x)&=\frac12\Bigl(\prod_{j=1}^3\theta_3(4x_j)+1\Bigr),\\
Z_e(x)&=\frac12\prod_{j=1}^3\theta_3(4x_j)^{\,1-e_j}\theta_2(4x_j)^{\,e_j}\qquad(e\in\mathbb F_2^3\setminus\{0\}), \tag{2.1}
\end{aligned}
\]
\[
Z_{\rm tot}(x)=\sum_{e\in K}Z_e(x)=\frac12\Bigl(1+\prod_{j=1}^3\theta_3(x_j)\Bigr). \tag{2.2}
\]
The free sector ground energy relative to \(e=0\) is \(\Delta_e=\sum_{j:e_j=1}x_j\), and the sector excited traces are
\[
\theta_0^{\rm exc}(x)=\frac12(P-1),\qquad
\theta_e^{\rm exc}(x)=\frac12\prod_{j:e_j=1}\bigl[e^{x_j}\theta_2(4x_j)\bigr]\prod_{j:e_j=0}\theta_3(4x_j)-1\quad(e\ne0), \tag{2.3}
\]
with \(P=\prod_j\theta_3(4x_j)\); \(Z_e=e^{-\Delta_e}(1+\theta_e^{\rm exc})\). Twist ratios are \(r_k=1-2\sum_{e:e\cdot k=1}p_e\), and exactly
\[
\sum_{k\ne0}(1-r_k)=8(1-p_0),\qquad 1-p_0=\frac{\sum_{e\ne0}Z_e}{Z_{\rm tot}}. \tag{2.4}
\]

**Proof.** In the free rotor, spatial momenta in direction \(j\) in flux sector \(e_j\) are shifted to \(2n+e_j\) (in the conventions of report), so the trace sum factorizes into \(\theta_3(4x_j)\) for \(e_j=0\) and \(\theta_2(4x_j)\) for \(e_j=1\). The Weyl/\(\pm m\) quotient contributes the factor \(1/2\) for \(e\ne0\) and the \(+\frac12\) vacuum term for \(e=0\); adding all sectors and using \(\theta_3(4x_j)+\theta_2(4x_j)=\theta_3(x_j)\) gives (2.2). Equations (2.3)-(2.4) follow by dividing out the sector ground weight \(e^{-\Delta_e}\) and Fourier inversion on \(K\). The isotropic \(x_1=x_2=x_3=x\) specialization reproduces report's (3.1) exactly. \(\square\)

**Certified isotropic check (`NUMERICAL`).** At \(x=1/4\): \(\theta_0^{\rm exc}=2.285028123\ldots\), \(\theta_1^{\rm exc}=2.57530711\ldots\), \(\theta_2^{\rm exc}=3.58983551\ldots\), \(\theta_3^{\rm exc}=4.89224626\ldots\), \(Z_0=3.285028\ldots\), \(Z_1=2.784452\ldots\), \(Z_2=2.783876\ldots\), \(Z_3=2.783300\ldots\), all matching earlier working reports; total identity verified by interval overlap.

---

## 3. Theorem 2 - anisotropic sector ordering, switching, and partition dominance

### 3.1 Exact single-direction criterion and switching

For \(j\in\{1,2,3\}\) let \(e_j\) be the unit flux in direction \(j\), and set
\[
A(x):=e^x\theta_2(4x),\qquad D(x):=A(x)-\theta_3(4x),\qquad Q_j:=\prod_{k\ne j}\theta_3(4x_k).
\]

**Theorem 2.1 (`PROVED`, exact criterion).** For every \(x>0\),
\[
\boxed{\ \theta_{e_j}^{\rm exc}(x)<\theta_0^{\rm exc}(x)
\iff D(x_j)\,Q_j<1.\ } \tag{3.1}
\]
*Proof.* From (2.3), \(1+\theta_{e_j}^{\rm exc}=\tfrac12 A(x_j)Q_j\) and \(1+\theta_0^{\rm exc}=\tfrac12(\theta_3(4x_j)Q_j+1)\). Subtracting gives
\(\theta_{e_j}^{\rm exc}-\theta_0^{\rm exc}=\tfrac12\{[A(x_j)-\theta_3(4x_j)]Q_j-1\}=\tfrac12(D(x_j)Q_j-1)\). \(\square\)

**Corollary 2.2 (isotropic vs anisotropic).** For \(x_1=x_2=x_3=x\), report Lemma 3.1 gives \(D(x)\theta_3(4x)^2>1\), i.e. \(D(x_j)Q_j>1\), so \(\theta_0^{\rm exc}<\theta_{e_j}^{\rm exc}\) at every isotropic \(x\). At the certified isotropic point \(x=1/4\), \(D(x)Q=1.580557983\ldots>1\). For anisotropic shapes the inequality reverses on open sets: continuity of \(\theta\) and strict certified inequality at an explicit rational triple produce an open switching region. This does **not** contradict report Lemma 3.1, which is an isotropic statement; its literal extension to anisotropic rectangular tori is false (`COUNTEREXAMPLE` given by the certified table below).

### 3.2 Certified anisotropic shape table at \(\beta_{\rm eff}=1\)

All rows have exact rational \(x\) with \(x_1x_2x_3=x_0^3=1/64\); aspect ratios are those of the volume-normalized shape. `argmin` is the sector minimizing \(\theta_e^{\rm exc}\); `SWITCH` means a nonzero-flux sector has smaller excited trace than the zero-flux sector. Values are enclosed by the interval engine (midpoints shown to 9 decimals).

| shape (approx.) | \(x=(x_1,x_2,x_3)\) exact | argmin \(e\) | \(\theta_0^{\rm exc}\) | \(\theta_{\min}^{\rm exc}\) | \(p_0\) | axial \(r_{100},r_{010},r_{001}\) |
|---|---|---:|---:|---:|---:|---|
| iso (1,1,1) | \((1/4,1/4,1/4)\) | 0 | 2.285028123 | 2.285028123 | 0.144249028 | 0.02205670, 0.02205670, 0.02205670 |
| needle r≈2.02 (2,1,1) | \((16/25,5/32,5/32)\) | 2 (and 4) | 2.402031253 | 2.392816387 | 0.149386700 | 0.06335994, 0.02195579, 0.02195579 |
| needle r≈3.95 (4,1,1) | \((25/16,1/10,1/10)\) | 2 (and 4) | 3.442152569 | 3.356752373 | 0.194372851 | 0.42371344, 0.02187823, 0.02187823 |
| slab r≈2.02 (2,2,1) | \((2/5,2/5,25/256)\) | 4 | 2.307537120 | 2.095544685 | 0.145237422 | 0.02605230, 0.02605230, 0.02195552 |
| slab r≈3.95 (4,4,1) | \((5/8,5/8,1/25)\) | 4 | 2.503208593 | 2.125771861 | 0.153829478 | 0.05970079, 0.05970079, 0.02195551 |
| mixed (1/2,1/4,1/8) | \((1/2,1/4,1/8)\) | 4 | 2.324502948 | 2.200581112 | 0.145982408 | 0.03602349, 0.02205670, 0.02195553 |
| mixed (2,4,5/4) | \((1/10,1/2,5/16)\) | 1 | 2.326313953 | 2.123559986 | 0.146061932 | 0.02195552, 0.03602349, 0.02268387 |

At the slab (2,2,1) point the certified switching margin is \(>0.15\); the single-sector threshold drop is \(\log(\theta_0^{\rm exc}/\theta_{\min}^{\rm exc})=0.09635\ldots\). All seven rows satisfy the exact twist-deficit identity (2.4) within interval enclosure.

### 3.3 Certified switching boundaries

Parametrize two one-parameter families with product fixed at \(x_0^3=1/64\):
\[
\text{needle: }x(q)=\bigl(x_0^3/q^2,\,q,\,q\bigr),\qquad
\text{slab: }x(q)=\bigl(q,\,q,\,x_0^3/q^2\bigr).
\]
Bisection with interval sign tests (`checks.py`) certifies strict sign changes of \(\theta_{e_2}^{\rm exc}-\theta_0^{\rm exc}\) (needle) and \(\theta_{e_4}^{\rm exc}-\theta_0^{\rm exc}\) (slab):
\[
\begin{array}{c|c|c}
\text{family} & q_* \text{ bracket (width }<10^{-20}\text{)} & \text{aspect }r_*\approx\\ \hline
\text{needle }(r,1,1) & 0.159984714089418200\ldots & 1.95340492681115805\ldots\\
\text{slab }(r,r,1) & 0.307761330452593750\ldots & 1.36587533666050053\ldots
\end{array}
\]
Aspect formulas: \(r_{\rm needle}=(x_0/q)^{3/2}\), \(r_{\rm slab}=(q/x_0)^{3/2}\). At the certified brackets the theta-function difference changes sign; continuity supplies a root in each bracket. Grid scans indicate a single crossing per family; uniqueness is not needed for the existence theorem.

### 3.4 Zero-flux partition dominance never switches (`PROVED`)

**Theorem 2.3.** For every \(x>0\), \(Z_0(x)>Z_e(x)\) for all \(e\ne0\), and \(p_0(x)>1/8\).

*Proof.* Put \(t_{3,j}=\theta_3(4x_j)\), \(t_{2,j}=\theta_2(4x_j)\), \(P=\prod_j t_{3,j}>1\), \(R_j:=t_{2,j}/t_{3,j}<1\) (standard \(\theta_2(z)<\theta_3(z)\) for \(z>0\)). For \(e\ne0\),
\[
\frac{Z_e}{Z_0}=\frac{P\prod_{j:e_j=1}R_j}{P+1}<\prod_{j:e_j=1}R_j<1.
\]
Also \(Z_{\rm tot}=\tfrac12[1+\prod_j(t_{3,j}+t_{2,j})]<\tfrac12(1+8P)\) since \(t_{2,j}<t_{3,j}\), so
\[
p_0=\frac{P+1}{1+\prod_j(t_{3,j}+t_{2,j})}>\frac{P+1}{1+8P}\ge\frac18
\]
because \(8(P+1)-(1+8P)=7>0\). \(\square\)

Thus anisotropy switches the *oscillation-threshold diagnostic* \(\tau_e=\log(\theta_e^{\rm exc}/\delta)\), not the finite-time partition weight. The latter distinction is load-bearing for any "flux-vacuum switching" claim.

---

## 4. Theorem 3 - sharp twist-polytope and partial-twist LP budgets

### 4.1 Full seven-twist simplex (`PROVED`)

For any positive centre-graded spectrum on \(K=\mathbb F_2^3\), put \(r_k=\sum_e\chi_e(k)p_e\) with \(r_0=1\), \(d_k=1-r_k\). The Hadamard matrix \(H_{k,e}=\chi_e(k)\) satisfies \(H^2=8I\), so
\[
p_e=\frac18\sum_{k\in K}\chi_e(k)r_k=\frac18\Bigl(1+\sum_{k\ne0}\chi_e(k)r_k\Bigr). \tag{4.1}
\]
**Theorem 3.1 (`PROVED`).** A vector \(r\in[-1,1]^7\) is realizable by some probability vector \(p\in\Delta_7\) iff all eight affine inequalities \(1+\sum_{k\ne0}\chi_e(k)r_k\ge0\) hold. The feasible set is the 7-simplex \(\operatorname{conv}\{(\chi_e(k))_{k\ne0}:e\in K\}\), with exactly those eight facets; no additional Bell-type facet exists when all seven twists are known. Every point in the simplex is realized by a rank-one-per-sector positive diagonal spectrum.

### 4.2 Partial-twist LP theorem and all \(GL(3,2)\) orbits

Suppose only \(S\subseteq K\setminus\{0\}\) is controlled, with deficits \(d_k=1-r_k=2\sum_{e:e\cdot k=1}p_e\).

**Theorem 3.2 (`PROVED`, sharp partial-twist bound).** For every nonnegative weight vector \(\lambda\in\mathbb R_{\ge0}^{S}\) satisfying the fractional-cover condition
\[
2\sum_{k\in S:\,e\cdot k=1}\lambda_k\ge1\qquad\forall e\in K\setminus\{0\}, \tag{4.2}
\]
one has
\[
p_{\rm flux}:=\sum_{e\ne0}p_e\le\sum_{k\in S}\lambda_k d_k. \tag{4.3}
\]
The optimal bound \(B_S(d)=\min_\lambda\sum\lambda_k d_k\) is finite iff \(\operatorname{rank}_{\mathbb F_2}S=3\). For equal deficits \(d_k=d\) it equals \(C_S d\), where \(C_S\) is the optimal fractional-cover value; all nine \(GL(3,2)\) orbits of nonempty subsets are:

| orbit rep. mask | \(|S|\) | rank | orbit size | finite? | \(C_S\) | optimal \(\lambda\) (representative) |
|---|---:|---:|---:|---|---:|---|
| `0b1` | 1 | 1 | 7 | no (hidden flux) | - | - |
| `0b11` | 2 | 2 | 21 | no (hidden flux) | - | - |
| `0b111` (Fano line) | 3 | 2 | 7 | no (hidden flux) | - | - |
| `0b1011` (basis) | 3 | 3 | 28 | yes | \(3/2\) | \(1/2,1/2,1/2\) |
| `0b1111` (4-set with line) | 4 | 3 | 28 | yes | \(5/4\) | \(1/4,1/4,1/4,1/2\) |
| `0b11110` (4-cap) | 4 | 3 | 7 | yes | \(1\) | \(1/4,1/4,1/4,1/4\) |
| `0b11111` | 5 | 3 | 21 | yes | \(1\) | \(0,1/4,1/4,1/4,1/4\) |
| `0b111111` | 6 | 3 | 7 | yes | \(1\) | \(1/4,1/4,0,0,1/4,1/4\) |
| `0b1111111` | 7 | 3 | 1 | yes | \(7/8\) | \(1/8,\dots,1/8\) |

*Proof.* Equation (4.3) follows by substituting \(d_k=2\sum_{e:e\cdot k=1}p_e\): the right side equals \(\sum_e p_e\,2\sum_{k:e\cdot k=1}\lambda_k\ge\sum_{e\ne0}p_e\), the \(e=0\) term being zero. If \(\operatorname{rank}S<3\), there is a nonzero \(e_0\perp S\); choosing \(p=\delta_{e_0}\) makes every \(d_k=0\) while \(p_{\rm flux}=1\), so no bound vanishing at \(d=0\) exists (and the cover LP is infeasible). If rank is 3, exact rational simplex over the 7-cover polyhedron yields the table; strong LP duality and the explicit primal witnesses in `checks.log` (equal \(d=1/100\), all six rank-3 orbits) certify sharpness. \(\square\)

**Equal-deficit sufficient thresholds for `(B°)` with \(z=0\) (`PROVED`).** With \(B_{\max}(0)=1-e^{-c}=0.0001220628622225587\ldots\), condition \(C_S d\le B_{\max}(0)\) suffices. Certified values:

| controlled twists \(S\) | \(C_S\) | sharp deficit threshold \(d_{\max}=B_{\max}(0)/C_S\) | sharp twist lower bound \(r_{\min}=1-d_{\max}\) |
|---|---:|---:|---:|
| 3 independent (\(|S|=3\) basis) | \(3/2\) | \(8.137524148\ldots\times10^{-5}\) | \(0.999918624758\ldots\) |
| 4-set containing a line | \(5/4\) | \(9.765028977\ldots\times10^{-5}\) | \(0.999902349710\ldots\) |
| 4-cap / 5 twists / 6 twists | \(1\) | \(1.220628622\ldots\times10^{-4}\) | \(0.999877937138\ldots\) |
| all 7 twists | \(7/8\) | \(1.395004139\ldots\times10^{-4}\) | \(0.999860499586\ldots\) |

The \(|S|=3\) and \(|S|=7\) rows reproduce earlier working reports's exact \(r_3(0)=(3+\delta)/(3(1+\delta))\) and \(r_7(0)=(7-\delta)/(7(1+\delta))\); the intermediate rows are new sharp partial-twist thresholds.

**General zero-trace bound \(z\le A\) (`PROVED`).** Since \(X=\log(1+z)-\log(1-p_{\rm flux})\) and \(z\le A\), the condition
\[
p_{\rm flux}\le B_{\max}(A):=1-(1+A)e^{-c} \tag{4.4}
\]
implies \(Z=(1+z)/(1-p_{\rm flux})\le(1+A)/(1-B_{\max}(A))=e^c\), hence \(X\le c\), i.e. `(B°)`. Combined with (4.3): \(\sum_{k\in S}\lambda_k d_k\le B_{\max}(A)\) is a sufficient `(B°)` criterion using only the partial twist subset, the chosen cover weights, and the zero-flux trace bound. At \(z=A\) and equality in (4.3) it is sharp on explicit positive spectra.

**Counterexample to the cubic-orbit inequality (`COUNTEREXAMPLE`, finite positive-block algebra).** Take \(p_{e=110}=1/2\), \(p_0=1/2\), other \(p_e=0\). Then \(d_{(1,0,0)}=1-r_{(1,0,0)}=0\) because \((110)\cdot(100)=0\), but \(p_{\rm flux}=1/2> \tfrac32 d_{(1,0,0)}=0\). Hence earlier working reports's cubic-orbit bound \(p_{\rm flux}\le\tfrac32 d_1\) is valid only under cubic symmetry (which forces \(d_1=d_2=d_3\)); for anisotropic rectangular tori the correct symmetry-free sharp bound from the three axial twists is
\[
p_{\rm flux}\le\frac{d_{(1,0,0)}+d_{(0,1,0)}+d_{(0,0,1)}}{2}, \tag{4.5}
\]
which is exactly the \(|S|=3\) basis row of Theorem 3.2 and is sharp. Any consumer applying report's \(d_1\le d_2+d_3\) or \(p\le\tfrac32 d_1\) to anisotropic boxes without the orbit-average hypothesis must instead use (4.2)/(4.5).

---

## 5. Sector budgets and flux-vacuum switching audit

### 5.1 Perron vacuum fixed in zero-flux sector for actual reflection-positive Wilson (`PROVED`)

Let \(T\) be the reflection-positive, positivity-improving positive Wilson transfer operator on the finite lattice \(0<\beta_W<\infty\), and let \(C_k\) be the commuting centre-twist unitaries. Its Perron eigenvector \(\psi\) is strictly positive in the configuration basis. Since \(C_k\psi=\pm\psi\), strict positivity forces \(C_k\psi=\psi\) for all \(k\in K\), so \(\psi\in\mathcal H_{e=0}\). By simplicity of the Perron eigenvalue, \(\lambda_{0,0}=1>\lambda_{e,0}\) for every \(e\ne0\). Hence **no anisotropy, shape change, or finite temperature can make a nonzero flux sector the true ground sector of actual Wilson theory**. Finite-\(T\) partition weights can weight excited sectors differently, but the Perron ground-state theorem rules out a ground-sector switch.

### 5.2 Anisotropic sector budget and the switching cost

For a sector-dependent bounded potential with sector oscillations \(\Omega_e\), actual gaps \(\Delta_e=E_{e,0}-E_0\ge0\) relative to the global ground, and the global excited trace \(\theta=\sum_{e\ge1}e^{-(E_e-E_0)}\le\delta\), min-max gives (`QUOTE` earlier working reports, anisotropic restatement `PROVED`)
\[
\theta\ge\sum_{e\in K}e^{-\Delta_e}\bigl(1+e^{-\Omega_e}\theta_e^{\rm exc}(x)\bigr), \tag{5.1}
\]
where \(\theta_e^{\rm exc}\) are the exact anisotropic free traces (2.3). Immediate exact consequences:
\[
e^{-\Delta_e}\le\delta\ \Rightarrow\ \Delta_e\ge a_*=\log(1/\delta)\quad(e\ne0),\qquad
\Delta_e+\Omega_e\ge\log\frac{\theta_e^{\rm exc}(x)}{\delta}\ \text{(individually)}. \tag{5.2}
\]
For the pure principal free rotor at \(\beta_{\rm eff}=1\), \(\Delta_e=x\cdot e\), and
\[
\sum_{e\ne0}e^{-\Delta_e} = \begin{cases}4.628360881\ldots & \text{iso }(1,1,1),\\
4.320361115\ldots & \text{slab }(2,2,1),\\
3.388960718\ldots & \text{needle }(4,1,1),\end{cases}
\]
(all seven shapes are in `checks.log`; range \([3.389,4.628]\)), which is \(\gtrsim 2.7\times10^4\,\delta\gg\delta\). Thus the free-rotor gaps violate the ground-weight budget by four orders of magnitude for every certified anisotropic shape; no choice of oscillation \(\Omega\) (even \(\Omega=\infty\)) can make `(B°)` hold with free gaps.

**Flux-vacuum switching audit.** Suppose one hypothetically promotes a nonzero-flux sector \(e^*\) to the vacuum (as in the abstract scalar-sector-potential model of report) and takes its oscillation threshold \(\tau_{e^*}=\log(\theta_{e^*}^{\rm exc}/\delta)\). In isotropic boxes, zero flux is cheapest; in anisotropic boxes item 3 shows \(\tau_{e_j}<\tau_0\) on explicit open regions, so anisotropy **does** lower the single-sector oscillation threshold (e.g. by \(0.0964\) at slab (2,2,1)). But in that abstract model the zero-flux sector becomes a nonvacuum sector with ground weight \(e^{-\Delta_0}\), and (5.2) requires \(\Delta_0\ge a_*=9.01085\ldots\). Every certified switched direction in the table has free gap \(x_{\rm short}\le1/4<a_*\); therefore the switching cannot be realized using free-rotor energies: it requires a nonperturbative zero-sector gap transfer of at least \(a_*\). Combined with the free-rotor ground-weight sum above, there is **no free flux-vacuum loophole** at the principal point; the anisotropy switching is a diagnostic threshold switch, not a bypass of `(B°)`.

---

## 6. Reproduction and check inventory

Run from `the working archive`:
```sh
python3 checks.py > checks.log
```
Inputs: none (self-contained, pure stdlib). Output: `SUMMARY: PASS=403 FAIL=0`, exit code 0. Sections of `checks.py`:
- §0 constants: \(\delta=e^{1/8192}-1\), \(a_*=\log(1/\delta)\), \(B_{\max}(0)=\delta/(1+\delta)\), exact identities.
- §1 theta interval engine; isotropic report spectrum replication; exact total identity.
- §2 seven-shape anisotropic table: product, positivity, \(Z_0>Z_e\), \(p_0>1/8\), twist-deficit identity, certified switching margins.
- §3 criterion \(D(x)Q_j\) values; certified needle/slab switching brackets (90-step bisection, width \(<10^{-20}\)).
- §4 Hadamard/Fourier simplex identities, all vertices extreme, infeasible facet, cubic-orbit counterexample, random-spectrum axial sharp bound.
- §5 full \(GL(3,2)\) orbit classification (9 orbits, 127 subsets), exact rational simplex for all 6 rank-3 orbits, dual feasibility/coverage certificates, random-spectrum bounds, equality of \(C_S\) with inherited \(r_3/r_7\), explicit primal sharpness witnesses at \(d=1/100\) for all six orbits.
- §6 anisotropic free-gap ground-weight budgets \(S_g> \delta\) for all shapes, switched gap \(<a_*\), summary.

The decimal enclosures are not a proof assistant formalization; they are certified to the displayed precision by explicit positive-series truncation plus geometric tail bounds and a wide safety margin, and all structural theorem steps are exact symbolic algebra.

---

## 7. Labels, red-team audit, and consumer bridge

**Labels.** Theorem 1.1 anisotropic factorization `PROVED` (reduced free rotor; `NUMERICAL` certified tables). Theorem 2.1 `PROVED`; Corollary 2.2 isotropic ordering `QUOTE`+verified and anisotropic switching `PROVED`/`NUMERICAL` certified examples+brackets; Theorem 2.3 `PROVED`. Theorem 3.1/3.2 and all orbit LP constants `PROVED` exact finite positive-block algebra; equal-deficit thresholds `PROVED`+`NUMERICAL`; cubic-orbit violation `COUNTEREXAMPLE`. §5 Perron-zero-sector `PROVED` for actual reflection-positive finite lattice Wilson; sector oscillation inequality `QUOTE`/`PROVED` algebra; reduced model switching/no-loophole `PROVED`/`NUMERICAL`. Actual 4D SU(2) Wilson `(B°)`, `E`, `(P_sec)`, flux gaps, vacuum switching and mass gap: `OPEN`.

**Red-team audit / inherited constants.**
- \(\delta=1.220777633837710765\times10^{-4}\), \(c=1/8192\), \(a_*=9.010852311502157306\ldots\), \(B_{\max}(0)=1.220628622225587\ldots\times10^{-4}\) all verified to \(>20\) digits; earlier working reports \(r_3(0),r_7(0)\) match exactly.
- report Lemma 3.1 (isotropic \(\theta_0<\theta_1<\theta_2<\theta_3\)) is correct only for \(x_1=x_2=x_3\); its naive anisotropic extension is false by the explicit table. This is not an erratum to the printed isotropic lemma but a warning against applying it to anisotropic shapes.
- earlier working reports cubic-orbit inequalities require cubic symmetry/label averaging; the symmetry-free bound is the LP theorem. Anisotropic boxes break cubic orbits among flux sectors \(e\) and twist characters \(k\).
- No counterexample to actual Wilson is claimed; no toy/conditional result is presented as a 4D SU(2) Wilson theorem.

**Consumer bridge (C02/C03, P2-P4, E1/E2).**
1. Use (4.2)-(4.4) as the exact partial-twist sufficient criterion with zero-flux trace \(z\le A\); for anisotropic shapes use the full LP or at least the axial bound (4.5), never \(p\le\tfrac32 d_1\) without orbit averaging.
2. Use the shape table and \(\theta_e^{\rm exc}(x)\) formula for certified anisotropic benchmarks and for checking sector budgets: zero-flux partition dominance \(p_0>1/8\) always; oscillation-threshold switching occurs only in the anisotropic sector and does not change the Perron vacuum.
3. Any claimed flux-vacuum loophole must supply both \(\Delta_e\ge a_*\) ground-weight gaps (for all nonvacuum sectors) and the appropriate sector excitation budget; free-rotor gaps fail by four orders of magnitude.
4. For `(P_sec)`: the finite-\(N\)/continuum dictionary of PRINCIPAL_FLUX/report/041 is unchanged; Theorems 1-3 give exact target identities and sharp sector budgets once sector-resolved traces converge. No new uniform-in-\(N\) Wilson estimate is supplied here.

**Open.** Actual 4D SU(2) Wilson anisotropic flux/twist spectrum, true flux gaps \(\Delta_e\), nonperturbative holonomy potential, sector-resolved convergence `(P_sec)`, and any continuum mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
