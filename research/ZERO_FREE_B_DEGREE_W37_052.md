# Zero-free to B-degree criterion: analytic PF classification and exact thresholds

**Slot:** report (E1 Exploit-Recent) · **Date:** 2026-12-23
**Work dir / all writes:** `[redacted]/yang-mills/[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope.** All positive theorems below are finite-dimensional analytic Perron-Frobenius (PF) / holomorphic transfer-matrix algebra, exact finite identities, or explicit reduced-model (free-tower) computations. Counterexamples are in abstract PF/toy classes and refute implications, not actual 4D SU(2) Wilson. No actual-Wilson `(B°)`, `E`, mass gap, or breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Exact constants and provenance (`PROVED`/`NUMERICAL`).** With \(c=1/8192\), \(\delta=e^c-1=1.2207776338377108\ldots\times10^{-4}\), and
   \[
   a_*:=\log(1/\delta)=9.0108523115021573060907973896759\ldots,
   \]
   the pinned-box condition `B°` at time \(N\), \(X_N=\log(\operatorname{Tr}(T/\lambda_0)^N)\le c\), is for a two-state family \(Z_N=\lambda_0^N(1+\rho^N)\) exactly \(\rho^N\le\delta\), i.e. \(-N\log|\rho|\ge a_*\) when \(\rho>0\). This agrees with report/077 (`checks.py` §0-1).
2. **Two-state classification (`PROVED`).** For every real primitive nonnegative \(2\times2\) family the eigenvalues are real, \(\lambda_0>|\lambda_1|\).
   - If \(\lambda_1>0\) (in particular the reflection-positive/PSD subclass), `B°` \(\Longleftrightarrow\) \(-N\log(\lambda_1/\lambda_0)\ge a_*\) **exactly** for every \(N\ge1\).
   - If \(\lambda_1<0\) and \(N\) is even, the same equivalence holds; if \(N\) is odd, \(1+\rho^N=1-|\rho|^N\in(0,1)\) so \(X_N<0<c\) and `B°` holds **automatically**, even when \(-N\log|\rho|<a_*\). The proposed inequality is then sufficient but **not necessary** (`COUNTEREXAMPLE`: \(T=\bigl[\begin{smallmatrix}1&2\\2&1\end{smallmatrix}\bigr]\), \(N=1\): \(X=\log(2/3)<0\), \(N\log3=1.099<a_*\)). The threshold \(a_*\) itself is sharp: at \(\rho^N=\delta\), \(X_N=c\) exactly.
3. **Multi-state exact sharp criterion (`PROVED`) and refutation of a \(d\)-independent margin (`COUNTEREXAMPLE`).** For a \(d\)-state real PF family with nonnegative eigenvalues \(\lambda_0>\lambda_1\ge\cdots\ge\lambda_{d-1}\ge0\) (PSD/reflection-positive), put \(g_1=-\log(\lambda_1/\lambda_0)\) and
   \[
   M_N:=\sum_{j=1}^{d-1}\Bigl(\frac{\lambda_j}{\lambda_1}\Bigr)^N\in[1,d-1]\qquad(\lambda_1>0).
   \]
   Then, **exactly**,
   \[
   \boxed{\ \text{B° at time }N\quad\Longleftrightarrow\quad N g_1\ \ge\ a_*+\log M_N.\ }
   \]
   Hence \(Ng_1\ge a_*\) is necessary, \(Ng_1\ge a_*+\log(d-1)\) is sufficient, and the threshold is \(a_*+\log(d-1)\) when all excited states are degenerate. Consequently `−N log(λ1/λ0) ≥ a_*+ε` with a **fixed** \(\varepsilon>0\) independent of \(d\) is **false as a sufficient condition** for \(d>1+e^\varepsilon\): at \(d=3,\varepsilon=1/2\), \(Ng_1=a_*+0.5\) gives \(X_N=\log(1+2\delta e^{-0.5})=1.48077\times10^{-4}>c=1.22070\times10^{-4}\); at \(d=3,a=9.5\), \(Ng_1=9.5>a_*\) yet \(X=1.49692\times10^{-4}>c\) (`checks.py` §2).
4. **Higher-rank β-dependent exact toy (`PROVED`, extends report).** \(T_{d,a}(\beta)=r(\beta)I+\frac{1-r(\beta)}{d}\mathbf 1\mathbf 1^T\), \(r(\beta)=e^{-ae^{-\beta}}\), is symmetric positive (reflection-positive), primitive and row-stochastic for all real \(\beta\), with eigenvalues \(1,r(\beta),\ldots,r(\beta)\) (\(d-1\) copies). Thus
   \[
   Z_N(\beta)=1+(d-1)e^{-aNe^{-\beta}}.
   \]
   For every \(N\) its zeros are exactly
   \[
   \beta_{m}=\log\frac{aN}{\sqrt{\log^2(d-1)+\pi^2(2m+1)^2}}+i\arctan\frac{\pi(2m+1)}{\log(d-1)}-2\pi i\,\ell,
   \]
   so the maximal uniform zero-free strip has half-width \(W_d=\arctan\!\bigl(\pi/\log(d-1)\bigr)\) for \(d\ge3\) (and \(W_2=\pi/2\), recovering report). Along the log tuning \(\beta_T=\log T\), \(r(\log T)^T=e^{-a}\), \(-T\log(\lambda_1/\lambda_0)=a\), and
   \[
   \text{B°}\iff a\ge a_*+\log(d-1).
   \]
   The strip still exceeds the conformal transport threshold \(\delta^*=11/(6\pi)=0.583568\) iff \(d\le117\) (`W_117=0.583992>δ*`, `W_118=0.583162<δ*`), yet `B°` fails on the whole band \(a_*\le a<a_*+\log(d-1)\). This is an exact rank-\(d\) version of the report/076 obstruction (`checks.py` §2).
5. **Two-state zero-free strip classification and a new Herglotz budget (`PROVED`, building on report Theorem C).** For a holomorphic 2×2 PF-anchored family on a strip \(S_\eta=\{\beta:\operatorname{Re}\beta\in I,\ |\operatorname{Im}\beta|<\eta\}\) with \(\det T\ne0\), `Z_N` zero-free for **all large \(N\)** implies (report Cor. C1) \(|ρ(\beta)|<1\) on \(S_\eta\), hence \(h=-\log\rho\) (on the positive real branch) is holomorphic with \(\operatorname{Re}h>0\). Conversely every holomorphic \(h:S_\eta\to\{w:\operatorname{Re}w>0\}\) real on \(\mathbb R\) yields a symmetric PF family \(\rho=e^{-h}\), \(T=\frac12\bigl[\begin{smallmatrix}1+\rho&1-\rho\\1-\rho&1+\rho\end{smallmatrix}\bigr]\), zero-free in \(\eta\) for all \(N\ge1\). Applying Carathéodory to the disk \(D(x,\eta)\subset S_\eta\) gives the new strip bound
   \[
   |h'(x)|\le\frac{2\,\operatorname{Re}h(x)}{\eta}=\frac{2g(x)}{\eta},\qquad
   |\log g(x)-\log g(y)|\le\frac{2|x-y|}{\eta}\quad(x,y\in I),
   \]
   where \(g(x)=-\log|\rho(x)|\). This constrains the oscillation of the gap exponent but gives **no lower bound** on it. In particular no purely zero-free hypothesis (even entire zero-free plus a strict real PF gap) can imply \(-N\log(\lambda_1/\lambda_0)\ge a_*\): the constant family \(\rho=0.99\) is entire zero-free with \(N g=0.121<a_*\) at \(N=12\), and report's \(T_c\) has zero-free strip \(\pi/4>\delta^*\) and real gap \(\log2\) yet \(N g=12\log2=8.318<a_*\), \(X=2.4411\times10^{-4}>c\). The single-time zero-free condition is weaker still: for fixed \(N\), zero-free \(\Longleftrightarrow\rho\) avoids the \(N\)-th roots of \(-1\); e.g. \(\rho(\beta)=0.5e^\beta\) has \(Z_2\) zero-free on \(|\operatorname{Im}\beta|<\pi/2\) for all \(\operatorname{Re}\beta\) while \(|\rho|>1\) at real \(\beta>\log2\), whereas \(Z_3\) has zeros at \(\operatorname{Im}\beta=\pi/3<\pi/2\) (`checks.py` §3-4).
6. **Complex-eigenvalue 3-state cyclic toy (`PROVED`/`COUNTEREXAMPLE`).** For \(\theta=\pi/2\) and \(0<r<1/\sqrt3\), the real circulant matrix with entries \((\frac13,\frac{1+\sqrt3 r}{3},\frac{1-\sqrt3 r}{3})\) in its first row is strictly positive primitive with eigenvalues \(1,ir,-ir\) and
   \[
   Z_N=1+2r^N\cos(N\pi/2).
   \]
   Hence the criterion \(Ng\ge a_*\) is **neither necessary nor sufficient** even in a genuine 3×3 nonnegative primitive real family: at \(N=1\) (any admissible \(r\), e.g. \(r=1/2\)) \(X_N=0<c\) with \(Ng=\log2<a_*\); at \(N=2\), \(r=e^{-1}\) gives \(X_2=\log(1-2e^{-2})=-0.3156<c\) with \(Ng=2<a_*\); at \(N=4\), \(r=e^{-9.3/4}\) gives \(Ng=9.3>a_*\) but \(X_4=\log(1+2e^{-9.3})=1.8283\times10^{-4}>c\) (exact threshold \(a_*+\log2\) at \(N\equiv0\bmod4\)). Exact zeros lie at \(\operatorname{Im}\beta=\arctan(\pi/\log2)=1.353640\) for \(N\equiv0\bmod4\) and \(\operatorname{Im}\beta=\arctan(2\pi/\log2)=1.460923\) for \(N\equiv2\bmod4\), none for odd \(N\) (`checks.py` §5).
7. **Evaluation along actual Wilson tuning (`PROVED-CONDITIONAL`/`QUOTE`/`OPEN`).** In the reduced weak-coupling free-tower models the single-ratio criterion is already insufficient: for a massless 3D spatial torus tower \(X(\tau)=\log\sum_{n\in\mathbb Z^3}e^{-\tau|n|}\) (first shell degeneracy \(6\)), the exact threshold is \(\tau_*=10.8254336892>a_*=9.0108523\) (excess \(1.81458>\log6=1.79176\), rigorous tail \(<7\times10^{-278}\) at \(s\le3675\)); for a massive scalar \(m=1\) with momenta \(2\pi n\), \(\tau_*=N(E_1-E_0)=10.8136979695\) (excess \(1.80285\)). In both, \(\tau=a_*\) satisfies the single-ratio bound but gives \(X>c\) because of excited-shell degeneracy/higher states. Along the actual Smith tuning \(\beta_N\approx h+c_G N\log L\), the AF_UNIFORM theorem (report) proves uniform one-loop running bounds together with positive reflection-positive block-spin completions having the same scalar running data and arbitrary thermal/gap datum; therefore the candidate quantity \(Tg(\beta_N)\) cannot be evaluated from AF/running or single-link Bessel scaling alone. Its actual-Wilson value along tuning is `OPEN`; proving a uniform lower bound \(Tg\ge a_*+\log M_T\) with controlled effective multiplicity would imply `B°` and hence Smith `E` via `B_ALONG_TUNING`, so it is equivalent to the hard nonperturbative crossover/mass-gap input (not a shortcut).
8. **report external survey integration.** The verified report survey contains no external 4D zero-free→`B°` or mass-gap input: every external 4D item is a conditional reduction (`Smith`, One Cube, v4, da Silva, arhancanli, rStation, etc.) or lower-dimensional/strong-coupling result (Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Piazza-Shen 2D LSI, Nissim large-N, Misumi R²×T²), and all actual 4D targets remain `OPEN`. Classic Osterwalder-Seiler/Balaban background is context only; no external shortcut to Opening 6 exists. Credit lines in §10.

---

## 1. Setting, definitions and provenance

Let \(\Omega\subset\mathbb C\) be connected open containing a real interval \(I\). A **holomorphic transfer-matrix family** is a holomorphic map \(T:\Omega\to M_d(\mathbb C)\). We say it is **real Perron-Frobenius (PF) on \(I\)** if \(T(x)\) is entrywise nonnegative and primitive for \(x\in I\); then the spectral radius \(\lambda_0(x)>0\) is simple and \(|\lambda_j(x)|<\lambda_0(x)\) for \(j\ge1\) (Perron-Frobenius). We write \(\rho_j(\beta)=\lambda_j(\beta)/\lambda_0(\beta)\) where branches/eigenvalues are clear, \(g_1(x)=-\log\max_{j\ge1}|\rho_j(x)|\), and
\[
Z_N(\beta)=\operatorname{Tr}T(\beta)^N,\qquad
X_N(\beta)=\log\frac{Z_N(\beta)}{\lambda_0(\beta)^N}
=\log\Bigl(1+\sum_{j\ge1}\rho_j(\beta)^N\Bigr).
\]
`(B°)` at time \(N\) is \(X_N\le c=1/8192\). Set
\[
\delta:=e^c-1,\qquad a_*:=\log(1/\delta).
\]
For \(d=2\), \(\rho=\lambda_1/\lambda_0\); `(B°)` is \(1+\rho^N\le e^c=1+\delta\), i.e. \(\rho^N\le\delta\) when \(\rho>0\).

Provenance: the criterion \( -N\log(\lambda_1/\lambda_0)\ge a_*+\varepsilon\) and the β-dependent toy \(T(\beta)\) are from report/077 and the R5 card of report; the canonical 2×2 zero-free⇔complex-spectral-separation theorem is report Theorem C/Cor. C1. report confirms no external theorem supplies a shortcut; external 4D mass-gap claims are conditional/unrefereed and lower-dimensional results do not transfer (see §8-§10).

---

## 2. Two-state exact classification (`PROVED`)

**Theorem 1.** Let \(T(x)=\bigl(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\bigr)\) be real entrywise positive (or primitive nonnegative) on \(I\), with eigenvalues \(\lambda_0(x)>|\lambda_1(x)|\). Then \(\lambda_0,\lambda_1\) are real (discriminant \((a-d)^2+4bc\ge0\)), \(\rho=\lambda_1/\lambda_0\in(-1,1)\), and \(Z_N/\lambda_0^N=1+\rho^N\).

1. If \(\rho\ge0\) (in particular if \(T\) is symmetric PSD / reflection-positive), then for every \(N\ge1\)
   \[
   \text{B°}\iff \rho^N\le\delta\iff -N\log(\lambda_1/\lambda_0)\ge a_*.
   \]
   The boundary \(\rho=\delta^{1/N}\) gives \(X_N=c\) exactly, so \(a_*\) is sharp.
2. If \(\rho<0\): for even \(N\) the same equivalence holds; for odd \(N\), \(1+\rho^N=1-|\rho|^N\in(0,1)\), hence \(X_N<0<c\) and `B°` holds for every \(\rho\in(-1,0)\), even with \(-N\log|\rho|<a_*\).
3. Adding a margin, \(X_N\le c-\varepsilon'\iff \rho^N\le e^{c-\varepsilon'}-1\); in particular \(-N\log|\rho|\ge a_*+\varepsilon\) is sufficient with explicit output margin \(X_N\le\log(1+\delta e^{-\varepsilon})<c\).

**Proof.** Part (1): \(1+\rho^N\le1+\delta\iff\rho^N\le\delta\iff N(-\log\rho)\ge\log(1/\delta)=a_*\). Part (2): \(\rho=-s\), \(s\in(0,1)\); for even \(N\), \(\rho^N=s^N\); for odd \(N\), \(1-s^N\in(0,1)\). Part (3): monotonicity of \(\log\). ∎

**Checks (`checks.py` §1):** exact boundary values \(r_{12}=\delta^{1/12}=0.4719395567\ldots\); report \(T_c\) at \(N=12\): \(X=2.4411083\times10^{-4}>c\), \(12\log2=8.317766<a_*\); at \(N=13\), \(X=1.220629\times10^{-4}<c\); \(T=\bigl[\begin{smallmatrix}1&2\\2&1\end{smallmatrix}\bigr]\): \(N=1\), \(X=\log(2/3)=-0.4055<c\) with \(N\log3=1.0986<a_*\), while \(N=2\), \(X=\log(10/9)=0.1054>c\); constant diag\((1,0.99)\) has \(N g=0.1206<a_*\) at \(N=12\).

**Consequence (`COUNTEREXAMPLE` to zero-free-only criterion).** Constant diagonal families are entire zero-free with arbitrarily small positive gap; report's \(T_c(\beta)=\bigl[\begin{smallmatrix}1&e^{2\beta}/3\\e^{2\beta}/3&1\end{smallmatrix}\bigr]\) has real PF gap \(\ge\log2\) and zero-free strip half-width \(\pi/4=0.7854>\delta^*=0.5836\) but fails `B°` at \(N=12\). No zero-free strip width, nor real PF gap, gives the quantitative \(Ng\ge a_*\).

---

## 3. Multi-state classification and sharp effective-multiplicity criterion (`PROVED`/`COUNTEREXAMPLE`)

**Theorem 2 (PSD/reflection-positive multi-state).** Let \(T\) be a real PF family on \(I\) whose eigenvalues satisfy \(\lambda_0>\lambda_1\ge\cdots\ge\lambda_{d-1}\ge0\) (e.g. \(T(x)\) symmetric positive semidefinite, as for reflection-positive transfer matrices). If \(\lambda_1(x)=0\) then \(X_N=0\le c\). If \(\lambda_1>0\), define
\[
g_1:=-\log\frac{\lambda_1}{\lambda_0}>0,\qquad
M_N:=\sum_{j=1}^{d-1}\Bigl(\frac{\lambda_j}{\lambda_1}\Bigr)^N,\qquad 1\le M_N\le d-1.
\]
Then for every \(N\ge1\),
\[
\text{B°}\iff 1+e^{-Ng_1}M_N\le e^c\iff N g_1\ge a_*+\log M_N.
\]
In particular:
- \(Ng_1\ge a_*\) is **necessary**;
- \(Ng_1\ge a_*+\log(d-1)\) is **sufficient**;
- if \(\lambda_1=\cdots=\lambda_{d-1}\) then \(M_N=d-1\) and the threshold \(a_*+\log(d-1)\) is **exact**.

**Proof.** \(e^{-Ng_1}M_N=\sum_{j\ge1}(\lambda_j/\lambda_0)^N\), so \(X_N=\log(1+e^{-Ng_1}M_N)\); use \(e^c=1+\delta\) and \(a_*=\log(1/\delta)\). ∎

**Refutation of a dimension-independent margin (`COUNTEREXAMPLE`).** For any \(\varepsilon>0\) with \(d>1+e^\varepsilon\), set all \(d-1\) excited ratios equal to \(\rho_1\) with \(Ng_1=a_*+\varepsilon\), i.e. \(\rho_1^N=\delta e^{-\varepsilon}\). Then \(X_N=\log(1+(d-1)\delta e^{-\varepsilon})>\log(1+\delta)=c\). Minimal \(d=3\): any \(0<\varepsilon<\log2=0.6931\) fails. Concrete: \(d=3,\varepsilon=0.5\) gives \(X_N=1.480768\times10^{-4}>c\); the d-state toy with \(a=9.5\) (below \(a_*+\log2=9.703999\)) gives \(X=1.496925\times10^{-4}=1.2263c\).

**Time-dependent effective multiplicity.** For nondegenerate excited states \(1>\rho_2/\rho_1,\ldots\), \(M_N\downarrow1\) and the required threshold approaches \(a_*\); for fixed \(N\) the correction \(\log M_N\) interpolates between \(0\) and \(\log(d-1)\). Table (`checks.py` §2, \(d=3\) with \(\rho_2/\rho_1=q\)):
\(q=1\): \(M_N=2\), threshold \(a_*+\log2=9.703999\) for all \(N\);
\(q=1/2\): threshold \(9.4163\) (\(N=1\)), \(9.0715\) (\(N=4\)), \(9.0111\) (\(N=12\));
\(q=1/4\): \(9.2340\) (\(N=1\)), \(9.0148\) (\(N=4\)), \(9.0108524\) (\(N=12\)). `PROVED` from Theorem 2; `NUMERICAL` table.

**Non-PSD signed/complex eigenvalues.** If some eigenvalues are negative or complex, \(X_N=\log(1+\sum_j(\lambda_j/\lambda_0)^N)\) has signed/oscillating terms; Theorem 2's sandwich can fail in both directions (see §5 cyclic toy and Theorem 1 parity case).

---

## 4. Zero-free classification vs quantitative gap, and Herglotz strip budget (`PROVED`; building on report)

**Zero-free ⇔ complex spectral separation (2×2).** Quote report Theorem C / Corollary C1: for \(\Omega\) connected, \(T:\Omega\to M_2(\mathbb C)\) holomorphic with \(\det T\not\equiv0\) and a strict-gap/PF anchor at one point, \(Z_N(\beta)=\operatorname{Tr}T(\beta)^N\ne0\) on \(\Omega\) for all sufficiently large \(N\) is equivalent to \(q(\Omega)\cap[-2,2]=\varnothing\), and then \(q(\beta)=(\operatorname{tr}T)^2/\det T-2\notin[-2,2]\), the eigenvalues have global holomorphic branches with \(|\rho(\beta)|<1\) on \(\Omega\) (**complex-β spectral separation**), and \(Z_N\) is zero-free for **all** \(N\ge1\). Conversely, if a holomorphic PF family on a strip \(S_\eta=\{\operatorname{Re}\beta\in I,\ |\operatorname{Im}\beta|<\eta\}\) has complex-β separation, then every compact substrip has uniform exponent \(-\log\max|\rho|>0\). This is the precise sense in which "zero-free on a strip for all large \(N\)" already encapsulates a complex-β gap; it does **not** quantify its size at real points.

**New strip Herglotz inequality (`PROVED`).** Assume in addition \(\lambda_1(x)>0\) on \(I\) and \(\det T(\beta)\ne0\) on \(S_\eta\). Then \(\rho:S_\eta\to\mathbb D\) is holomorphic, positive real on \(I\), and \(h(\beta):=-\log\rho(\beta)\) (global branch on the simply connected strip, real on \(I\)) satisfies \(\operatorname{Re}h(\beta)=-\log|\rho(\beta)|>0\). For each \(x\in I\), the disk \(D(x,\eta)\) lies in \(S_\eta\); applying Carathéodory's derivative bound for maps \(D\to\{w:\operatorname{Re}w>0\}\) to \(z\mapsto h(x+\eta z)\) gives
\[
\eta\,|h'(x)|\le2\operatorname{Re}h(x)=2g(x),
\quad\text{so}\quad |h'(x)|\le\frac{2g(x)}{\eta},\quad
|\log g(x)-\log g(y)|\le\frac{2|x-y|}{\eta}.
\]
The constant \(2/\eta\) is not claimed optimal for real-on-real strip functions: \(h(\beta)=g_0\cosh(\pi\beta/(2\eta))\) satisfies the hypotheses and \(|h'(x)|/(2g(x)/\eta)=\frac{\pi}{4}|\tanh(\pi x/(2\eta))|\to\pi/4\); whether \(\pi/4\) is optimal in the real-on-real class is `OPEN`.

**Bijection at the spectral-ratio level (`PROVED`).** Conversely, given any holomorphic \(h:S_\eta\to\{\operatorname{Re}w>0\}\) with \(h(x)\in\mathbb R_{>0}\) on \(I\), set \(\rho=e^{-h}\) and
\[
T_h(\beta)=\frac12\begin{pmatrix}1+\rho(\beta)&1-\rho(\beta)\\1-\rho(\beta)&1+\rho(\beta)\end{pmatrix}.
\]
For real \(x\in I\), \(0<\rho(x)<1\) and \(T_h(x)\) is symmetric with positive entries, eigenvalues \(1,\rho(x)\), hence real PF/PSD. For \(\beta\in S_\eta\), \(|\rho(\beta)|<1\) so \(Z_N=1+\rho^N\ne0\) for every \(N\ge1\). Thus 2×2 symmetric PF families on \(S_\eta\) with zero-free \(Z_N\) for all \(N\) (and \(\det T\ne0\)) correspond exactly to such positive-real \(h\) at the level of eigenvalues. Constant \(h\equiv g_0\) gives entire zero-free \(diag\)-equivalent families with arbitrary small gap, proving no lower bound on \(g\) from zero-freeness.

**Single \(N\) vs all \(N\) (`COUNTEREXAMPLE`).** For fixed \(N\) with \(\det T\ne0\) on \(\Omega\) and \(Z_N=\lambda_0^N(1+\rho^N)\), \(Z_N\) is zero-free on \(\Omega\) iff \(\rho(\Omega)\) omits the \(N\) points \(\{e^{i(2k+1)\pi/N}:k=0,\ldots,N-1\}\), which does not force \(|\rho|<1\). Explicit: \(\rho(\beta)=0.5e^\beta\), \(T_h\) as above; on real \([0,0.4]\), \(\rho\in[0.5,0.746)\) so \(T_h\) is real PF; \(Z_2=1+0.25e^{2\beta}=0\iff\beta=\log2+i\pi/2+i\pi k\), so \(Z_2\) is zero-free on \(|\operatorname{Im}\beta|<\pi/2\) for all \(\operatorname{Re}\beta\), yet at real \(\beta=1\) one has \(\rho=0.5e=1.359>1\) and \(Z_2(1)=2.847\ne0\). For \(N=3\), \(Z_3=0\) at \(\beta=\log2+i\pi/3\), inside \(|\operatorname{Im}\beta|<\pi/2\). Thus only the all-large-\(N\) condition (report) forces \(|\rho|<1\).

**Checks (`checks.py` §3-4):** sampled \(\operatorname{Re}h>0\), \(|h'|/(2g/\eta)\le1\) with limit \(\pi/4\); \(|ρ|<1\) on sampled strip; \(|Z_N|>0.88\) for \(N\le29\); single-\(N\) zero residuals \(\sim10^{-16}\); \(N=3\) zero at \(\operatorname{Im}=\pi/3\).

---

## 5. Higher-rank β-dependent toy and complex-zero configurations (`PROVED`/`COUNTEREXAMPLE`)

### 5.1 Rank-\(d\) symmetric PF toy

For \(d\ge2\), \(a>0\), set \(r(\beta)=e^{-ae^{-\beta}}\) and \(T_{d,a}(\beta)=r(\beta)I_d+\frac{1-r(\beta)}{d}\mathbf 1\mathbf 1^{T}\). For all real \(\beta\): \(r\in(0,1)\), entries are \(r+(1-r)/d>0\) on the diagonal and \((1-r)/d>0\) off-diagonal, row sums are \(1\), symmetric PSD, primitive, hence reflection-positive PF. Eigenvalues are \(1\) with eigenvector \(\mathbf 1\) and \(r\) with multiplicity \(d-1\) on \(\mathbf 1^\perp\). Therefore
\[
Z_N=1+(d-1)r(\beta)^N=1+(d-1)e^{-aNe^{-\beta}}.
\]
Zeros solve \((d-1)e^{-aNe^{-\beta}}=-1\). Writing \(w_m=\log(d-1)-i\pi(2m+1)\) gives
\[
aN e^{-\beta}=w_m,\qquad
\beta=\log\frac{aN}{|w_m|}+i\arg w_m-2\pi i\ell
=\log\frac{aN}{\sqrt{\log^2(d-1)+\pi^2(2m+1)^2}}+i\arctan\frac{\pi(2m+1)}{\log(d-1)}-2\pi i\ell
\]
for \(d\ge3\); for \(d=2\), \(\log(d-1)=0\) and \(\arg w_m=\pm\pi/2\). Nearest zeros to the real axis have \(|\operatorname{Im}\beta|=W_d:=\arctan(\pi/\log(d-1))\) (limit \(\pi/2\) at \(d=2\)), at every \(N\) and \(m=0,-1\); hence \(Z_N\) is entire and zero-free exactly on the maximal strip \(|\operatorname{Im}\beta|<W_d\) (for all \(N\)). Table (`checks.py` §2; \(\delta^*=11/(6\pi)=0.583568124670\)):

| \(d\) | \(W_d=\arctan(\pi/\log(d-1))\) | \(W_d>\delta^*\)? | \(a_d=a_*+\log(d-1)\) |
|---:|---:|:---:|---:|
| 2 | 1.570796327 | yes | 9.010852312 |
| 3 | 1.353639845 | yes | 9.703999492 |
| 4 | 1.234389548 | yes | 10.109464600 |
| 5 | 1.155224938 | yes | 10.397146673 |
| 8 | 1.016232355 | yes | 10.956762461 |
| 16 | 0.859377253 | yes | 11.718902513 |
| 32 | 0.740960704 | yes | 12.444839516 |
| 64 | 0.648769544 | yes | 13.153987038 |
| 100 | 0.599688931 | yes | 13.605972162 |
| 116 | 0.584830455 | yes | 13.755784440 |
| 117 | 0.583991595 | yes | 13.764442503 |
| 118 | 0.583162032 | no | 13.773026246 |

The crossover \(d_{\max}=117\) follows from \(W_d>\delta^*\iff d<e^{\pi/\tan\delta^*}+1=117.509\ldots\). Along tuning \(\beta_T=\log T\): \(r(\log T)=e^{-a/T}\), \(r^T=e^{-a}\), \(Tg=T(-\log r)=a\), and
\[
X_T=\log\bigl(1+(d-1)e^{-a}\bigr)\le c\iff a\ge a_d=a_*+\log(d-1).
\]
Thus for every \(d\le117\), the toy has a uniform zero-free strip wider than the transport threshold \(\delta^*\) yet fails `B°` for \(a_*\le a<a_d\). At \(a=a_d\) equality \(X_T=c\) holds exactly. Check: \(d=3,a=1,N=5\) predicted zeros at \(\beta=0.440942\pm1.353639845i\) (residual \(2.5\times10^{-16}\)), and \(k=1\) at \(-0.636601+1.497383298i\) (residual \(5.8\times10^{-16}\)).

### 5.2 Complex-eigenvalue 3×3 cyclic PF toy

For \(0<r<1/\sqrt3\), let \(T_{\circlearrowleft}(r)\) be the real circulant matrix with first row
\[
\Bigl(\frac13,\ \frac{1+\sqrt3\,r}{3},\ \frac{1-\sqrt3\,r}{3}\Bigr).
\]
All entries are strictly positive, row sums are \(1\), and the eigenvalues are \(1\), \(i r\), \(-i r\) (with \(\theta=\pi/2\)); hence
\[
Z_N=\operatorname{Tr}T_{\circlearrowleft}^N=1+r^N(i^N+(-i)^N)=1+2r^N\cos(N\pi/2).
\]
Consequences (`PROVED`; checked §5 of `checks.py`):
- \(N\) odd: \(Z_N=1\), \(X_N=0<c\), for every admissible \(r\).
- \(N\equiv2\pmod4\): \(Z_N=1-2r^N>1/3>0\) (since \(r^N\le r^2<1/3\)); \(X_N=\log(1-2r^N)<0<c\), so `B°` holds automatically.
- \(N\equiv0\pmod4\): \(Z_N=1+2r^N\); `B°` \(\iff 2r^N\le\delta\iff N(-\log r)\ge a_*+\log2\).
- \(N=1,2\) can have \(Ng<a_*\) while `B°` holds (e.g. \(N=1,r=1/2\): \(Ng=\log2\); \(N=2,r=e^{-1}\): \(Ng=2< a_*\) and \(X_2=\log(1-2e^{-2})=-0.3156\)).
- \(N=4,r=e^{-9.3/4}\approx0.097783<1/\sqrt3\): \(Ng=9.3>a_*\) yet \(X_4=\log(1+2e^{-9.3})=1.8283\times10^{-4}>c\); so the criterion is not sufficient. Exact boundary at \(N\equiv0\bmod4\): \(Ng=a_*+\log2=9.703999\).
- Zeros in \(\beta\) under \(r(\beta)=e^{-ae^{-\beta}}\): for \(N\equiv0\bmod4\), \(2r^N=-1\Rightarrow w=aNe^{-\beta}=\log2-i\pi(2m+1)\), nearest zeros at \(|\operatorname{Im}\beta|=\arctan(\pi/\log2)=1.353639845\); for \(N\equiv2\bmod4\), \(2r^N=+1\Rightarrow w=\log2+2\pi i k\), nearest at \(\arctan(2\pi/\log2)=1.460922810\); no zeros for odd \(N\). Hence the uniform zero-free strip is \(|\operatorname{Im}\beta|<\arctan(\pi/\log2)=W_3\).
- On real \(\beta\), the matrix is strictly positive primitive exactly when \(r(\beta)<1/\sqrt3\), i.e. \(\beta<\log(a/\log\sqrt3)\).

This explicit complex-eigenvalue PF family shows both necessity and sufficiency of \(-N\log(\lambda_1/\lambda_0)\ge a_*\) fail outside the PSD class, even with an exact, maximally wide zero-free strip.

---

## 6. Exact thresholds and counterexample ledger

| Item | Result | Label | Evidence |
|---|---|---|---|
| Constants | \(c=1/8192\), \(\delta=e^c-1=1.2207776338377108e-4\), \(a_*=9.0108523115021573\) | `PROVED`/`NUMERICAL` | §0-1, rational Taylor interval width \(<10^{-150}\), `checks.py` §0 |
| 2-state PSD/PF \(\rho>0\) | B° \(\iff -N\log(\lambda_1/\lambda_0)\ge a_*\), sharp at \(\rho=\delta^{1/N}\) | `PROVED` | Theorem 1, §2 |
| 2-state negative \(\lambda_1\), odd \(N\) | B° automatic, \(X_N<0<c\) despite \(Ng<a_*\) | `COUNTEREXAMPLE` | \(T=[1,2;2,1]\), \(N=1,3\); Theorem 1(2) |
| \(T_c\) report | strip \(\pi/4>\delta^*\), real gap \(\log2\), yet \(N=12\): \(Ng=8.3178<a_*\), \(X=2.4411e-4>c\) | `COUNTEREXAMPLE`/`PROVED` | §2, §7; zeros recovered including \(x=0.01975905\) |
| Multi-state PSD iff | B° \(\iff Ng_1\ge a_*+\log M_N\), \(M_N=\sum_{j\ge1}(\lambda_j/\lambda_1)^N\in[1,d-1]\) | `PROVED` | Theorem 2 |
| d-independent margin | \(Ng_1\ge a_*+\varepsilon\) fails for \(d>1+e^\varepsilon\); \(d=3,\varepsilon=0.5\) gives \(X=1.48077e-4>c\) | `COUNTEREXAMPLE` | §3 |
| Rank-\(d\) toy | \(Z_N=1+(d-1)e^{-aNe^{-\beta}}\); zero-free strip \(W_d=\arctan(\pi/\log(d-1))\); B° along \(\beta_T=\log T\) iff \(a\ge a_*+\log(d-1)\) | `PROVED` | §5.1; zeros residual \(\le6e-16\) |
| Strip vs transport | \(W_d>\delta^*=11/(6\pi)\) for \(d\le117\), \(W_{118}<\delta^*\) | `PROVED`/`NUMERICAL` | §5.1 |
| 2×2 zero-free strip | all-large-\(N\) zero-free \(\iff |\rho|<1\) on strip (report); \(h=-\log\rho\), \(\operatorname{Re}h>0\); \(|h'(x)|\le2g(x)/\eta\) | `PROVED` (quote + new corollary) | §4 |
| No purely zero-free lower bound | Entire zero-free constant family with arbitrary small \(g\); single-\(N\) zero-free \(\rho=0.5e^\beta\) has \(|\rho|>1\) | `COUNTEREXAMPLE` | §4 |
| Cyclic 3×3 toy | \(Z_N=1+2r^N\cos(N\pi/2)\); B° fails at \(N=4,r=e^{-9.3/4}\) with \(Ng=9.3>a_*\); passes at \(N=2,r=e^{-1}\) with \(Ng=2<a_*\) | `PROVED`/`COUNTEREXAMPLE` | §5.2; exact zeros verified |
| Free towers | massless 3-torus \(\tau_*=10.8254336892>a_*=9.0108523\); massive \(m=1\) \(\tau_*=10.8136979695\); single-ratio at \(a_*\) insufficient | `PROVED` exact sums/`NUMERICAL` root | §6; tail bound \(6.6e-278\) |
| Actual Wilson tuning | no evaluation from AF/running; equivalent to open nonperturbative crossover/mass-gap input | `PROVED-CONDITIONAL`/`QUOTE`/`OPEN` | §6; report, `B_ALONG_TUNING` |

---

## 7. Evaluation along actual 4D SU(2) Wilson tuning

The criterion of Opening 6 is \(-T\log(\lambda_1(\beta)/\lambda_0(\beta))\ge a_*+\varepsilon\) at coupling \(\beta\) and time extent \(T\). In the along-tuning `(B°)` convention (`B_ALONG_TUNING` §0.1), at Wilson coupling \(\beta_N\) along the tuning there must exist \(3\le T_0\le Nt_0\) with \(X_{(2T_0)^3}(T_0;\beta_N)\le1/8192\).

1. **Conditional logical chain (`PROVED-CONDITIONAL`).** For any reflection-positive (PSD) finite-volume transfer spectrum on the box, Theorem 2 gives
   \[
   \text{B° at }(T_0,\beta_N)\iff T_0 g_1(\beta_N)\ge a_*+\log M_{T_0}(\beta_N),
   \qquad M_{T_0}=\sum_{j\ge1}\Bigl(\frac{\lambda_j}{\lambda_1}\Bigr)^{T_0}\in[1,\dim\mathcal H-1].
   \]
   Hence `B°` implies the single-ratio inequality \(T_0g_1\ge a_*\) (necessary), while a uniform bound \(T_0g_1\ge a_*+\log M_{T_0}\) with controlled \(M_{T_0}\) would imply `B°` and Smith `E` via `B_ALONG_TUNING` §2.4 (`MAC(2)` chain). Without a uniform bound on \(M_{T_0}\) (which grows with spatial volume/the number of thermally active states), the fixed-\(\varepsilon\) criterion is not sufficient; §3 and §6 give exact counterexamples.
2. **Weak-coupling free towers (`PROVED` exact series + rigorous tail / `NUMERICAL` roots).** For a massless 3D spatial torus tower with momenta \(2\pi n\), \(E_n=2\pi|n|E_1\) normalization, define \(\tau:=T E_1\). Then
   \[
   X(\tau)=\log\Bigl(1+\sum_{n\in\mathbb Z^3\setminus\{0\}}e^{-\tau|n|}\Bigr)
   =\log\Bigl(1+\sum_{s\ge1}r_3(s)e^{-\tau\sqrt s}\Bigr),
   \]
   \(r_3(1)=6,r_3(2)=12,r_3(3)=8\). The exact threshold is \(\tau_*=10.825433689207\) with \(X(\tau_*)=c\) (`checks.py` §6), exceeding \(a_*\) by \(1.814581\) (larger than \(\log6=1.791759\) from the first shell alone, with the next shells adding \(+0.02282\)). At \(\tau=a_*\), \(X>c\); the single-ratio bound is satisfied but `B°` fails. For a massive scalar \(m=1\) on the unit 3-torus with momenta \(2\pi n\), \(E_n=\sqrt{1+4\pi^2|n|^2}\), \(E_0=1\), the threshold \(\tau_*=T(E_1-E_0)=10.813697969524\) (excess \(1.802846\)). The same logic applies to six transverse gluon modes in weak coupling (report's free-gluon pressure \(X_{\rm free}=2.9541078\gg c\), rotor obstruction and free massive thresholds \(ms\ge12.237/14.200\)); those are reduced models, not actual Wilson.
3. **What AF_UNIFORM/single-link Bessel scaling can and cannot supply (`QUOTE`/`PROVED` from report).** Smith Theorem 4.8 gives along the tuning \(\beta_N(h)\ge\frac12(h+A_LN)\) with \(h\ge e^{20}\), \(A_L=c_G\log L\), \(c_G=11/(3\pi^2)\); equivalently bare \(g_{\rm bare}^2=\Theta(1/N)\) with \(u_k=1/g_k^2\in[h+\frac12A_L(N-k)-2E,\,h+\frac32A_L(N-k)+2E]\). These are scalar running bounds only. report constructs explicit positive reflection-positive block-spin completions with the **same** \(u_0,\dots,u_N\) satisfying every one-loop band and AF bound, whose normalized thermal traces differ: one has \(X\le1/8192\), another \(X\ge\log2>c\) at every admissible box (spectator/marginal PSTS and free-Gaussian-block tensor constructions). Therefore no numerical value or lower bound for \(-T_0\log(\lambda_1(\beta_N)/\lambda_0(\beta_N))\) follows from AF running or single-link Bessel bounds alone.
4. **Actual Wilson status (`OPEN`).** The rigorous nonperturbative transfer gap \(\lambda_1/\lambda_0\) at the weak-coupling tuned boxes is exactly the open spectral/crossover input; both `B°` along the tuning and the finite-\(T_0\) quantity \(T_0g_1(\beta_N)\) remain `OPEN` for actual 4D SU(2) Wilson. No counterexample to actual Wilson is constructed here; all counterexamples are abstract holomorphic PF/toy families or reduced free models.

---

## 8. Relation to other earlier working reports work and external survey

- **report `ZERO_FREE_GAP_LEMMA`:** supplies Theorem A (forward zero-free threshold \(N>\log(d-1)/\gamma\)), Theorem C and Cor. C1 (2×2 PF-anchored zero-free⇔complex separation), and C8/C11/C12 sharpness. We reuse these for the zero-free classification and add the strip Herglotz inequality and the exact quantitative thresholds \(a_*+\log M_N\), plus higher-rank exact toys.
- **report / report / report / report:** β-dependent toy \(T(\beta)\) with exact zeros, \(a_*\) threshold; report \(T_c\) real-PF-gap+wide-strip failure and Carathéodory extremals; report exact zero-free transfer thresholds \(r_N,N_B(r)\) and source covariance; report transport threshold \(\delta^*=11/(6\pi)=0.583568\) and strip \(\pi/(192n^4)\). Our rank-\(d\) toy generalizes report and its zero-free strip \(W_d\); our Herglotz strip bound extends report/077's Carathéodory/transport line to real-axis gap variation; \(d_{\max}=117\) compares \(W_d\) with report's \(\delta^*\).
- **report R5:** posed precisely P1 (classify two-/multi-state analytic PF families, iff condition on \(N\log(\lambda_0/\lambda_1)\)), P2 (evaluate along Wilson tuning from AF_UNIFORM/single-link Bessel), O (higher-rank/complex-zero toys). Theorems 1-2 answer P1 in the PSD and real-PF classes (exact iff with \(M_N\)), §5 answers O with exact higher-rank and complex-zero constructions, and §7 answers P2 as far as the available rigorous inputs allow (`OPEN` at actual coupling).
- **report AF_UNIFORM:** uniform running bounds and positive block-spin counterexamples; used in §7 to prove non-evaluability from AF alone.
- **report:** free-gluon/rotor and momentum-tower thresholds (reproduced independently here for our own clean free-tower convention; labels remain reduced-model/`NUMERICAL`).
- **report external survey (verified):** no external 4D construction/gap proof, no 4D zero-free→`B°` theorem. Relevant external facts integrated: OpenAI October package is existence-only (no uniqueness/gap); Shoal issues #8 (V-2) and #11 (V-5) confirm statement/consumer limits; Alpöge-Sussman is SU(2), subsequential, one observable, no gap (cite only, no licence, not copied); KITP statements 3/4 validate formal statement fidelity only; Goldstein-Guevara 3D abelian Higgs and Francescato 3D SU(2) are lower-dimensional; rStation, arhancanli, Hexagon/One Cube, v4, Smith, da Silva, Maloney, George, yi Yu are conditional/unrefereed/strong-coupling or fixed-spacing comparators; none closes `B°`/`E`/mass gap. External adaptation for Opening 6 therefore remains classic Osterwalder-Seiler/Balaban background/context only; no external shortcut is claimed.

**Open problems / blockers.**
- Actual 4D SU(2) Wilson \(T_0g_1(\beta_N)\) and `B°` along tuning: `OPEN` (nonperturbative weak-coupling transfer gap/crossover; equivalent to the wall).
- Optimal constant in the real-on-real strip Herglotz inequality \(|h'|\le C g/\eta\) (our bound \(C=2\), cosh example \(\pi/4\)): `OPEN`.
- Multi-state zero-free converse for \(d\ge3\) under only a real PF anchor (report left `OPEN`; Proposition E requires pairwise distinct normalized moduli); our PSD toy examples do not resolve it. `OPEN`.
- Actual infinite-dimensional/volume-uniform version of Theorem 2: \(M_N\) grows with volume; controlling it uniformly is the hard statistical-mechanics input. `OPEN`.

---

## 9. Files and reproducibility

All files under `[redacted]/yang-mills/[internal archive]`; pure Python 3 stdlib, no third-party packages, deterministic. Run:
```
python3 [internal archive]    # writes checks.log; exits 0 iff all assertions pass
```
- `checks.py` - sections 0-7: constants/rational Taylor interval; two-state boundaries and parity counterexample; multi-state exact Fraction eigenvector checks, rank-\(d\) zero residuals, \(W_d\)/\(d_{\max}\) table, \(d=3\) margin refutations, \(M_N\) table; Herglotz strip sampling and derivative ratio; single-\(N\) zero-free examples; cyclic 3×3 PF counterexamples and exact zeros; free-tower lattice sums \(r_3(s)\) (s≤3675), bisection thresholds with tail bound; report \(T_c\) zeros.
- `checks.log` - captured output; **all checks PASS**.
- `cleanup_tmp.py` - tiny cleanup helper left in slot (removes a stray temp log if present; no mathematical content).
- `REPORT.md` - this report.

---

## 10. Credits (external and internal)

- **report** external survey (`[internal archive]`, snapshot 2026-12-23 04:20Z): verified global survey; no 4D gap proof. Raw evidence under `[internal archive]`; `external_research/HANDOFF.md`.
- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); statements/existence verification only, no gap.
- **OpenAI October package**, 2026 Yang-Mills Lean construction, archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (`submissions/openai-20261028/submission`), Apache-2.0; existence only, no uniqueness/gap.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; no files copied): SU(2), subsequential, one observable, no mass gap.
- **KITP Yang-Mills Working Group** statements 3 (2026-11-09) and 4 (2026-11-25): statement-fidelity validation only.
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); 3D only, not 4D.
- **rStation** AI preprints (<https://rstation.ai/problems/yang_mills/papers>; cite only, no explicit licence; unrefereed); **arhancanli/yang-mills-mass-gap** (no licence; cite only); **One Cube / Hexagon** `2610.00341v7` (CC-BY-4.0); **v4 six-author** Preprints `10.20944/preprints202611.1282.v4`; **Smith** Zenodo 24094979 (CC-BY-4.0); **da Silva Jr** Zenodo 25508176 (MIT); **J. G. George** Zenodo 23227070 (CC-BY-4.0); **Maloney** Zenodo 24628312 (CC-BY-4.0); **Rémondière** Zenodo 24287758 (CC-BY-4.0); **H. Shen** arXiv:2611.39042; **Piazza-Shen** arXiv:2610.35286; **Nissim** arXiv:2510.22788; **Misumi** arXiv:2612.00849; **Yi Yu** Zenodo 25530047 (no licence; cite only); **bharathsrivats/fisher-lorentz-formalization**, **ColinBundschu/mass-gap**, **scottnarmstrong/yang-mills-informalization**, **hairer/humanise-yang-mills**, **AIdevsmartdata/yang-mills-lean-statement** (all Apache-2.0 or CC-BY-4.0 as listed by report). None used as a 4D mass-gap premise.
- **Internal:** report `ZERO_FREE_GAP_LEMMA`; report, report, report, report; report; report; report `AF_UNIFORM`; `B_ALONG_TUNING`; `NEXTGEN_SWARM_W37.md`; `research/HOW_THEY_SOLVED_IT.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
