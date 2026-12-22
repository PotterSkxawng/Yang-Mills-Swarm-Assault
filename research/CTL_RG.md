# CTL_RG - Exact block-spin transfer equivariance for `(CTL)_s`, RG-limit reformulation, reflection positivity, and escape counterexamples

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved items **OPEN**.

---

## 0. Verdict at a glance

1. **Exact block-spin transfer/spectral equivariance (`PROVED`).** For any positive gauge-invariant action \(A\) on a 4D periodic lattice torus (with trace-class transfer operators, e.g. any continuous positive action such as Wilson) and any odd block factor \(L\ge 3\) (straight-path isotropic block map \(Q_b\), exact pushforward \(A'=\mathcal B_L A\)), the nonzero spectra of the fine transfer operator power and the coarse transfer operator coincide:
   \[
   \operatorname{spec}_{\neq0}\!\bigl(T_A(S_f)^L\bigr)=\operatorname{spec}_{\neq0}\!\bigl(T_{\mathcal B_L A}(S_f/L)\bigr),
   \qquad r_i^{\rm coarse}=(r_i^{\rm fine})^L .
   \]
   Consequently the renormalized physical Hamiltonian \(H_{N,s}=-N\log R_{N,s}\) and **every** centre-sector excited trace are exactly invariant:
   \[
   E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A),\qquad
   L_{e,N/L}^{(s)}(t;\mathcal B_L A)=L_{e,N}^{(s)}(t;A)\quad(\forall t>0),
   \]
   and likewise \(X, \psi\), gap and twist data. (Theorem 1.1, Corollary 1.2.)

2. **Exact RG-limit reduction of `(CTL)_s` (`PROVED`).** Along the cofinal block-compatible sequence \(N_K=L^K N_0\) with fixed \(N_0\) and odd \(L\), let \(A_K^{(N_0)}:=\mathcal B_L^K A_W(\beta_{N_K})\) be the exact coarse action at fixed lattice spacing \(1/N_0\). Then
   \[
   (CTL)_s\ \Longleftrightarrow\ \forall e\in\mathbb Z_2^3,\ \forall t>0:\quad
   L_{e,N_0}^{(s)}\!\bigl(t;A_K^{(N_0)}\bigr)\ \text{converges finitely as }K\to\infty. \tag{0.1}
   \]
   The right side `(RG-LIM)_s` is a statement about a **fixed-lattice-spacing, fixed-physical-torus** family of positive reflection-positive transfer operators whose action varies with \(K\). It replaces the fine-cutoff spectral problem by convergence of the exact coarse RG trajectory; it is weaker than terminal landing `(TL)` of `RG_CROSSOVER_ATTACK` because no strong-coupling class/radius is required.

3. **Reflection positivity is preserved but gives no limit/compactness (`PROVED` + `COUNTEREXAMPLE`).** For a reflection-equivariant block map and aligned reflection plane, the exact pushforward of a reflection-positive measure is reflection positive; all \(A_K^{(N_0)}\) are RP positive-transfer theories. However, RP imposes no compactness on the coarse action/spectrum: fixed-\(\beta\) Wilson at strong coupling stiffens to a rank-one/delta limit, and explicit RP families below have arbitrary escaping or oscillating spectra. A separate uniform action-compactness input `(UB)_s`/`(ALIM)_s` is necessary for compactness; under it a subsequential (and, with uniqueness, full) continuum Hamiltonian exists (`PROVED-CONDITIONAL`, §2.3).

4. **Escape/failure counterexamples (`COUNTEREXAMPLE`/`PROVED`/`PROVED-CONDITIONAL`).**
   - **RP + exact block-spin, abstract:** strictly positive symmetric kernels with coarse spectrum \(\{1\}\cup\{e^{-(\log K+j-1)}\}\) and exact fine roots \(S_K=R_K^{1/N_K}\), \(S_K^{N_K}=R_K\), have \(L_{e,K}(t)=K^{-t}/(1-e^{-t})\to0\) at every \(t>0\) while every ordered level escapes; a variant with one \(O(1)\) oscillating level has no trace limit. Hence RP + exact block-spin (even with `(CTL)_s` holding) does not yield a non-vacuous continuum Hamiltonian, and does not force `(CTL)_s` without a coarse-limit condition. (§3.1.)
   - **Exact 2D `Z_2` Wilson gauge (`PROVED`):** fixed \(\beta>0\) gives \(X_N(s)=\log(1+(\tanh\beta)^{2N^2s^2})\to0\), \(E_1=2N^2s|\log\tanh\beta|\to\infty\): a genuine Wilson gauge escape with exact isotropic block identity \(\tanh\beta'=(\tanh\beta)^{L^2}\) and positive RP transfer. Principal-like tuning \(\tanh\beta_N=e^{-\sigma_N/N^2}\) gives \(L_N(t)=e^{-2t\sigma_Ns}\); if \(\sigma_N\) has no limit, `(CTL)_s` fails. (§3.2.)
   - **Actual 4D SU(2) Wilson at fixed strong coupling (`PROVED-CONDITIONAL` on KP/FVC; exact at \(\beta=0\)):** for fixed \(0\le\beta_W<\beta_c=0.00183686636\ldots\), the quoted FVC strong-coupling bounds give a uniform lattice all-sector gap \(\gamma(\beta)>0\), hence \(E_j^{(N,s)}\ge N\gamma(\beta)\to\infty\) for every fixed level as \(N\to\infty\) (fixed \(\beta\), **not** principal tuning), and the linked-cluster trace bound gives \(L_{e,N}^{(s)}(t)\to0\) for every \(e,t>0\). At \(\beta=0\) the Wilson transfer operator is rank one and the statement is exact. Thus actual 4D SU(2) Wilson transfer operators themselves realize total escape/trivial continuum Hamiltonian when \(\beta\) is held fixed; this is **not** the principal-tuned sequence. (§3.3.)

5. **Status of actual principal-tuned Wilson.** The exact block-spin identity shows that proving `(CTL)_s` along \(\beta_N(h)\) is exactly proving convergence of the exact coarse RG trajectory \(A_K^{(N_0)}\) (or at least of its normalized transfer spectral traces). No such convergence or divergence is proved here; reflection positivity plus exact block-spin alone cannot prove it (counterexamples §3). Actual 4D SU(2) `(CTL)_s`, `(P)`, `(B_tun)` remain **OPEN**; no actual-SU(2) principal-tuning counterexample and no a breakthrough are claimed.

---

## 1. Exact block-spin transfer/spectral identity

### 1.1 Setup

Fix \(s>0\), lattice spacing \(a_N=1/N\), principal spatial torus \((2s)^3\) (lattice side \(2Ns\)), and time extent \(t>0\) (lattice time \(Nt\), taken integer for torus identities). Let \(A\) be any gauge-invariant positive action on the fine periodic 4D torus (in particular the Wilson action \(A_{W,\beta_N}\)). Let \(T_A(S_f)\) be its transfer operator on gauge-invariant spatial wavefunctions on a spatial torus of \(S_f\) lattice sites per direction, with normalized eigenvalues \(1=r_0\ge r_1\ge\cdots\). For the Wilson action \(A=A_{W,\beta_N}\) and \(S_f=2Ns\), let \(R_{N,s}=T_{A_W}(2Ns)/\|T_{A_W}(2Ns)\|\) and \(H_{N,s}=-N\log R_{N,s}\) as in `CONTINUUM_HAM` (1.1).

Let \(L\ge 3\) be odd. Define the straight-path isotropic block map \(Q_b\) from fine links on the torus of side \(L\) times a coarse torus to coarse links,
\[
V_{y,\mu}:=\prod_{j=0}^{L-1} U_{L y+j e_\mu,\mu}\qquad(\mu=0,1,2,3),
\tag{1.1}
\]
with conditional Haar probability \(d\nu_V\) on the fibre \(Q_b^{-1}(V)\) (existence elementary since every fine link belongs to exactly one coarse link constraint), and the exact coarse action (`QUOTE` `RG_CROSSOVER_ATTACK` (1.4))
\[
e^{-(\mathcal B_L A)(V)}:=\int_{Q_b^{-1}(V)}e^{-A(U)}\,d\nu_V(U).
\tag{1.2}
\]
For the torus partition functions, Lemma 1.1 of `RG_CROSSOVER_ATTACK` (`PROVED`) gives
\[
Z_{\Lambda_{L m}}(A)=Z_{\Lambda_m}(\mathcal B_L A).
\tag{1.3}
\]

### 1.2 Theorem 1.1 (exact transfer/spectral equivariance; `PROVED`)

Let \(S=S_f/L\in\mathbb N\) and \(M\ge1\). Then:

1. **Power-trace identity.**
   \[
   \operatorname{Tr}\!\bigl(T_A(LS)^L\bigr)^M=\operatorname{Tr} T_{\mathcal B_L A}(S)^M\qquad(\forall M\ge1).
   \tag{1.4}
   \]
2. **Nonzero-spectrum identity.** For every \(i\ge0\),
   \[
   \lambda_i\bigl(T_A(LS)^L\bigr)=\lambda_i\bigl(T_{\mathcal B_L A}(S)\bigr),
   \qquad
   \lambda_i(\mathcal B_L A,S)=\lambda_i(A,LS)^L,
   \tag{1.5}
   \]
   counting multiplicity, and normalized eigenvalues obey \(r_i(\mathcal B_L A,S)=r_i(A,LS)^L\).
3. **Physical renormalized spectrum and sector traces.** For cutoff \(N\) and \(N'=N/L\) with the same physical \(s\),
   \[
   E_{e,j}^{(N',s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A),\qquad
   L_{e,N'}^{(s)}(t;\mathcal B_L A)=L_{e,N}^{(s)}(t;A)\quad(\forall t>0).
   \tag{1.6}
   \]
   In addition \(X\), \(\psi\), all transfer gaps and twisted traces are exactly equal (whenever the torus sizes are multiples of \(L\)).

**Proof.** Apply (1.3) to the tori \((LS)^3\times (LM)\) and \(S^3\times M\):
\[
Z_{(LS)^3\times(LM)}(A)=Z_{S^3\times M}(\mathcal B_L A)\qquad(\forall M\ge1).
\]
With periodic time, \(Z_{S^3\times M}(A)=\operatorname{Tr}T_A(S)^M\) (transfer-matrix trace; positivity and trace class follow from the Wilson/positive action). Hence \(\operatorname{Tr}(T_A(LS)^L)^M=\operatorname{Tr}T_{\mathcal B_L A}(S)^M\) for all \(M\ge1\). For positive trace-class operators the power traces for all \(M\) determine the multiset of nonzero eigenvalues via the Fredholm determinant \(\det(I-zT)=\exp(-\sum_{M\ge1}\operatorname{Tr}(T^M)z^M/M)\); therefore the nonzero eigenvalues, with multiplicities, agree. This proves (1.4)-(1.5). Since the top eigenvalue is in the neutral sector and \(r_i=\lambda_i/\lambda_1\), \(r_i(\mathcal B_L A,S)=r_i(A,LS)^L\). For an odd block factor, the straight-path map preserves the \(\mathbb Z_2^3\) centre grading: pulling a coarse centre twist around a spatial cycle back to the fine lattice multiplies the holonomy by \(L\), which is the identity on \(\mathbb Z_2\) for \(L\) odd (the same conclusion holds for the abelianized \(\mathbb Z_2\) magnetic flux across each 2-cycle, additive over subdivision). Thus the spectral identity holds sector by sector. Finally, with physical energy defined by \(E=-N\log r\) on the \(N\)-lattice,
\[
E^{\rm coarse}_{e,j}=-N'\log r^{\rm coarse}_{e,j}=-\frac{N}{L}\log\!\bigl(r^{\rm fine}_{e,j}\bigr)^L=-N\log r^{\rm fine}_{e,j}=E^{\rm fine}_{e,j},
\]
and summing \(e^{-tE}\) gives (1.6); \(X=\log(1+\sum_e L_e(s))\) and gap/twist identities follow. \(\square\)

**Remark 1.1 (all-\(M\) power traces vs single-box \(X\)).** The spectral identity (1.5) uses all time extents \(M\), not just one. For a single box \(X_{(2T)^3}(T)\) the weaker but exact identity \(X_{LS}(LT;A)=X_S(T;\mathcal B_L A)\) of `RG_CROSSOVER_ATTACK` Lemma 1.2 already holds. Also, if \(L\) is even, the total trace identity (1.4)-(1.5) still holds; only the sector label matching in (1.6) requires the odd-\(L\) convention.

### 1.3 Corollary 1.2 (RG-limit reformulation of `(CTL)_s`; `PROVED`)

Fix an odd \(L\ge3\), an integer \(N_0\ge1\), and consider the principal sequence \(N_K=L^K N_0\) (choose \(s,t\) compatible with the fixed coarse torus, e.g. \(2sN_0\in\mathbb N\) and \(tN_0\in\mathbb N\); floors at general \(s,t\) are controlled by Lemma 2.3 of `CONTINUUM_HAM` once convergence holds). Define the exact coarse actions on the fixed coarse lattice of spacing \(1/N_0\):
\[
A_K^{(N_0)}:=\mathcal B_L^K A_{W,\beta_{N_K}}\qquad(K\ge1).
\tag{1.7}
\]
Let \(L_{e,N_0}^{(s)}(t;A_K^{(N_0)})\) denote the excited centre-\(e\) trace of the renormalized transfer operator of the coarse action at lattice spacing \(1/N_0\) (equivalently, the limit of normalized \(t\)-step twisted traces of \(T_{A_K^{(N_0)}}\)). Then:
\[
\boxed{\ (CTL)_s\ \text{along }\{N_K\}\quad\Longleftrightarrow\quad
\forall e\in\mathbb Z_2^3,\ \forall t>0:\
L_{e,N_0}^{(s)}\!\bigl(t;A_K^{(N_0)}\bigr)\ \text{converges in }[0,\infty)\ } \tag{1.8}
\]
and the same equivalence holds for the single-time trace \(X\) and for the one-box threshold \(X_{\rm cont}(s)\le c=1/8192\). Moreover, if \(A_K^{(N_0)}\) is replaced by a reference family differing by boundary/finite-size effects vanishing as \(K\to\infty\), the corresponding trace functionals converge to the same limits. (The equivalence is exact on each cofinal block-compatible sequence \(\{L^K N_0\}\); applying it to every such cofinal sequence, or using floor-adjusted coarse boxes whose \(O(1/N)\) shifts are absorbed by continuity in \(s,t\) once the limit exists, gives the full-sequence statement.)

**Proof.** Apply (1.6) \(K\) times:
\[
L_{e,N_K}^{(s)}\!\bigl(t;A_{W,\beta_{N_K}}\bigr)
=L_{e,N_0}^{(s)}\!\bigl(t;\mathcal B_L^K A_{W,\beta_{N_K}}\bigr)
=L_{e,N_0}^{(s)}\!\bigl(t;A_K^{(N_0)}\bigr).
\]
The left side is the definition of `(CTL)_s` along \(N_K\); the right side is the stated coarse trace convergence. The \(X\) statement follows by \(X=\log(1+\sum_e L_e(s))\), and the threshold by `CONTINUUM_HAM` Proposition 4.1 / Theorem 4.2. \(\square\)

**Consequence 1.3 (where the difficulty now sits).** In (1.8) the spatial lattice side \(2sN_0\) and the lattice spacing \(1/N_0\) are fixed; only the exact coarse action \(A_K^{(N_0)}\) (a finite-range gauge-invariant positive function on the coarse lattice) changes with \(K\). Thus `(CTL)_s` is exactly a statement about convergence of the exact RG trajectory at a **fixed physical box and fixed coarse lattice spacing**. It is still open for principal-tuned 4D SU(2) Wilson because neither convergence of \(A_K^{(N_0)}\) nor convergence of its transfer spectral traces is known. In particular, `(TL)` (terminal landing of `RG_CROSSOVER_ATTACK`, requiring \(A_K\) in a controlled strong-coupling polymer class) is a **strictly stronger sufficient** condition; `(RG-LIM)` only asks for convergence of the normalized coarse spectral data, not a strong-coupling radius.

---

## 2. Reflection positivity and what additional input is needed

### 2.1 RP is preserved by exact blocking (`PROVED`)

Let \(\theta\) be time reflection about a plane aligned with coarse block boundaries, and let \(Q_b\) be the straight-path block map (1.1). With the standard reflection action on links (spatial links reflected, time links conjugated), \(Q_b\circ\theta=\theta\circ Q_b\): a coarse link on the reflected side is the product of the reflected fine links. For a gauge-invariant coarse observable \(F\) supported in the nonnegative coarse-time half, \(F\circ Q_b\) is a fine gauge-invariant observable supported in the nonnegative fine-time half. Since \(\mathcal B_L A\) is the exact pushforward of the measure \(e^{-A}dU\),
\[
\langle F\,\theta F\rangle_{\mathcal B_L A}
=\langle (F\circ Q_b)\,\theta(F\circ Q_b)\rangle_A\ \ge0
\tag{2.1}
\]
by reflection positivity of the fine measure. Thus every \(A_K^{(N_0)}\) is reflection positive; its transfer operator is positive self-adjoint and (whenever the density is continuous/positive) admits the standard OS spectral reconstruction. For Wilson fine actions at finite \(N\), the RP/positivity improving properties are those quoted in `OS_TRANSFER_GAP`/`RP_OS_GAP`.

### 2.2 RP does not provide a limit or uniform spectral bounds (`COUNTEREXAMPLE`; see §3)

Even with exact block-spin equivariance, RP leaves the coarse action/transfer spectrum without any uniform bound:

- Fixed-\(\beta\) Wilson in 2D `Z_2` (exact, §3.2): coarse \(\tanh\beta_K=(\tanh\beta)^{N_K^2}\to0\); the coarse action stiffens without bound while every finite-\(N\) theory is RP Wilson. The fine spectra escape and all traces converge to \(0\).
- Reflection-positive finite matrices with prescribed eigenvalue bases (and after rank-one smoothing, positivity improving; §3.1) can have arbitrary escaping towers or oscillating \(O(1)\) levels, while all exact block-spin root relations hold.
- The standard massless Maxwell / free-gluon and PSTS counterexamples (`QUOTE` `B_ALONG_TUNING` §5.1-5.2, `NOGO_THEOREM`) already show that RP plus locality/gauge invariance does not imply `(B°)/(B_tun)`; here we sharpen the point at the level of `(CTL)_s`: RP + exact block-spin does not imply either trace convergence or non-escape.

### 2.3 Sufficient compactness/action-limit criterion (`PROVED-CONDITIONAL`)

The preceding negative statements leave a clean positive sufficient condition. Say `(ALIM)_s` holds for the exact coarse actions \(\{A_K^{(N_0)}\}\) if their local gauge-invariant action densities converge uniformly on the fixed coarse torus (together with uniform analytic/Lipschitz bounds and a uniform Schatten-\(p\) bound on the coarse transfer operators) to a reflection-positive finite-range action \(A_\infty\). Then:

> **Proposition 2.1 (action limit ⇒ `(CTL)_s`; `PROVED-CONDITIONAL` on the uniform analytic/Schatten bounds in `(ALIM)_s`).**
> Under `(ALIM)_s`, for every \(e\in\mathbb Z_2^3\) and \(t>0\),
> \[
> L_{e,N_0}^{(s)}\!\bigl(t;A_K^{(N_0)}\bigr)\longrightarrow L_{e,\infty}^{(s)}(t)
> :=\operatorname{Tr}_{e,\rm exc} e^{-tH_\infty},\qquad
> H_\infty:=-\log\!\Bigl(T_{A_\infty}/\lambda_1(A_\infty)\Bigr),
> \tag{2.2}
> \]
> where \(T_{A_\infty}\) is the transfer operator of \(A_\infty\) on the fixed coarse spatial torus. Hence `(CTL)_s` holds and the limiting continuum Hamiltonian is the transfer Hamiltonian of the fixed-lattice-spacing reflection-positive theory \(A_\infty\). If \(T_{A_\infty}\) is injective on each centre sector (in particular for a nondegenerate positive Wilson-type kernel), every sector has infinitely many atoms and `(P)`/no-escape holds.

*Proof sketch (`PROOF SKETCH WITH GAPS` only for trace-norm/all-\(t\) details).* Uniform convergence of local action densities on every finite torus gives dominated convergence of every finite-time twisted partition function \(Z_{e,K}(M)=\operatorname{Tr}_{e}T_{A_K}^M\) for each fixed integer \(M\ge1\). Under the uniform analytic/Schatten bounds, the transfer kernels converge in trace norm (the temporal-link kernel is locally bounded and the spatial action converges uniformly), hence the normalized positive trace-class operators \(R_K=T_{A_K}/\lambda_1(A_K)\) converge in trace norm to \(R_\infty\). Eigenvalue continuity gives \(\lambda_j(R_K)\to\lambda_j(R_\infty)\), and the uniform Schatten-\(p\) bound (for some \(p<t\)) permits passing \(\sum_j r_{K,j}^t\to\sum_j r_{\infty,j}^t\) for every \(t>0\); the sector projections are finite combinations of centre twists and converge likewise. If \(R_\infty\) is injective, its spectrum is infinite and no atom escapes. \(\square\)

**Compactness corollary (`PROVED-CONDITIONAL` on `(UB)_s`).** If the family of coarse local densities is contained in a compact set of continuous (or \(C^1\)) gauge-invariant densities on the fixed coarse unit cell, then Arzelà-Ascoli gives a subsequence \(K_\ell\) and limit density \(A_\infty\) with `(ALIM)_s` along the subsequence. Hence every principal sequence satisfying `(UB)_s` has a subsequence along which `(CTL)_s` holds and a continuum Hamiltonian \(H_\infty^{(s)}\) is reconstructed by `CONTINUUM_HAM` Theorem 2.1/2.2. Full convergence (uniqueness of the limiting coarse action/spectrum) is an additional input; `(UB)_s` is not known for actual principal-tuned Wilson, though it is a clean concrete target strictly weaker than a terminal strong-coupling landing assertion.

**Remark 2.2 (failure of `(UB)` in fixed-\(\beta\) escape).** In the exact 2D `Z_2` fixed-\(\beta\) example (§3.2, §6 of checks), \(\log\tanh\beta_K=N_K^2\log\tanh\beta\to-\infty\), so the coarse local action is not equicontinuous/bounded: `(UB)_s` fails exactly when the fixed-\(\beta\) spectra escape. This illustrates why RP alone cannot supply compactness and why an input like `(UB)_s` or `(RG-LIM)` is genuinely needed.

---

## 3. Escape and failure counterexamples

### 3.1 Abstract reflection-positive + exact block-spin escape/failure family (`COUNTEREXAMPLE`; finite-matrix check)

Let \(R_K\) be the positive trace-class operator on a separable basis \(\{|0\rangle,|1\rangle,\ldots\}\) with normalized eigenvalues
\[
\operatorname{spec}(R_K)=\{1\}\cup\{e^{-E_{K,j}}\}_{j\ge1},\qquad E_{K,j}:=\log K+(j-1)\quad(K\ge2).
\tag{3.1}
\]
It is normalized, trace class (\(\sum_{j\ge1}e^{-E_{K,j}}=K^{-1}(1-e^{-1})^{-1}<\infty\)), has simple top eigenvalue \(1\), zero excitation at the top, and (after the standard rank-one smoothing \(R_K^\varepsilon=(1-\varepsilon)R_K+\varepsilon|\Omega\rangle\langle\Omega|\), \(\Omega>0\), and/or finite truncation as in `CONTINUUM_HAM` §3) strictly positive entries, hence positivity improving. Set \(N_K=L^K\) and define the fine normalized transfer operator at cutoff \(N_K\) by the positive spectral root
\[
S_K:=R_K^{1/N_K},\qquad S_K^{N_K}=R_K
\tag{3.2}
\]
(this is the exact temporal block-spin relation; on a finite matrix, \(S_K\) is a symmetric strictly positive kernel for each \(K\), verified in `checks.log` §3 for \(K=8,16,64,256\) and \(N=4\)). Then at every \(t>0\)
\[
L_{e,N_K}^{(s)}(t)=\sum_{j\ge1}\bigl(e^{-E_{K,j}}\bigr)^{t}
=\frac{K^{-t}}{1-e^{-t}}\xrightarrow[K\to\infty]{}0,
\tag{3.3}
\]
and \(X_{N_K}(s)=\log(1+K^{-s}/(1-e^{-s}))\to0\le c\). Thus `(CTL)_s` holds with the zero limit, all energies \(E_{K,j}\to+\infty\) for every fixed \(j\) (total escape), and the limiting Hamiltonian is vacuum-only; `(P)` fails. This is the exact block-spin lift of `CONTINUUM_HAM` §3.1 and a counterexample in the reflection-positive block-spin transfer class (not actual 4D SU(2) Wilson).

**Failure of `(CTL)_s` itself.** Replace the first excited weight in (3.1) by \(E_{K,1}=1\) for even \(K\) and \(E_{K,1}=2\) for odd \(K\), leaving the escaping tower for \(j\ge2\). Then for every \(t>0\)
\[
L_{e,N_K}^{(s)}(t)\longrightarrow
\begin{cases}e^{-t},&K\ \text{even},\\ e^{-2t},&K\ \text{odd},\end{cases}
\tag{3.4}
\]
so the limit does not exist (`checks.log` §3: at \(t=1\), \(0.367879\) vs \(0.135335\)). Every finite-\(K\) operator is reflection positive (after smoothing, positivity improving) and satisfies the exact root relation (3.2); hence RP + exact block-spin does not even force `(CTL)_s`. The nonconvergence is caused by an \(O(1)\) oscillating coarse-level spectral datum, exactly what the RG-limit condition `(RG-LIM)_s` excludes.

### 3.2 Exact 2D `Z_2` Wilson gauge (`PROVED`; checks §4)

On a spatial cycle of \(n\) links, the 2D `Z_2` gauge transfer matrix has two eigenvalues with ratio \(r=(\tanh\beta)^n\), so (`QUOTE` `PRINCIPAL_BOX_ATTACK` §4.1)
\[
X_n(T)=\log\!\bigl(1+(\tanh\beta)^{nT}\bigr),\qquad
r^T=(\tanh\beta)^{nT}.
\tag{3.5}
\]
The normalized \(2\times2\) transfer kernel is strictly positive (entries \((1\pm r)/2\)), hence RP/positivity improving. Under an isotropic block factor \(L\) (space and time),
\[
n_f=L n_c,\quad T_f=L T_c,\quad
\tanh\beta_c=(\tanh\beta_f)^{L^2},
\tag{3.6}
\]
giving the exact identity \(X_{L n_c}(L T_c;\beta_f)=X_{n_c}(T_c;\beta_c)\) and exact block-spin spectral scaling (`checks.log` §4 verifies to \(10^{-13}\)).

- **Fixed bare coupling (Wilson escape, `PROVED`).** Take the principal 2D box \(n=2Ns\), \(T=Ns\) with fixed \(\beta>0\). Then
  \[
  X_N(s)=\log\!\Bigl(1+(\tanh\beta)^{2N^2s^2}\Bigr)\to0,\qquad
  E_1^{(N,s)}=-N\log r=2N^2s\,|\log\tanh\beta|\to\infty.
  \tag{3.7}
  \]
  For every \(t>0\), \(L_{e,N}^{(s)}(t)=e^{-tE_1}\to0\) (with \(e=1\) the nonzero-flux sector); `checks.log` §4 gives values at \(\beta=0.3,0.5,1.0\) for \(N=4,8,16,32\). This is an actual local gauge-invariant Wilson action with exact block-spin, RP and full escape; it is **not** principal-tuned (the tuned family requires \(\tanh\beta_N=e^{-\sigma/N^2}\)).
- **Principal-like tuning and failure (`PROVED`).** Set \(\tanh\beta_N=e^{-\sigma_N/N^2}\). Then exactly
  \[
  E_1^{(N,s)}=2\sigma_N s,\qquad L_{e,N}^{(s)}(t)=e^{-2t\sigma_N s},\qquad
  X_N(s)=\log\!\bigl(1+e^{-2\sigma_N s^2}\bigr).
  \tag{3.8}
  \]
  If \(\sigma_N\to\sigma\in(0,\infty)\), `(CTL)_s` holds for this model with finite nonzero limit; if \(\sigma_N\in\{1,2\}\) alternates, then \(L_{e,N}^{(s)}(t)\) alternates between \(e^{-2ts}\) and \(e^{-4ts}\) and `(CTL)_s` fails (`checks.log` §4: at \(s=1,t=0.5\), \(0.367879\) vs \(0.135335\)). The corresponding bare coupling satisfies \(\beta_N=\log N+\frac12\log(2/\sigma_N)\), so \(\beta_N-\log N\) oscillates between \(0\) and \(\frac12\log2\): the failure is nonconvergence of the \(O(1)\) coarse parameter, i.e. failure of `(RG-LIM)_s`, not a failure of exact RG/RP at fixed coarse parameter.
- **Stiffening (`PROVED`, checks §6).** At fixed \(\beta\), the coarse coupling after \(N^2\) isotropic blocking obeys \(\log\tanh\beta_{\rm coarse}=N^2\log\tanh\beta\to-\infty\) (table at \(\beta=0.3,0.5,0.8\), \(N=2,4,8,16\)); the coarse action leaves every compact set, matching Remark 2.2.

### 3.3 Actual 4D SU(2) Wilson at fixed strong coupling (`PROVED-CONDITIONAL` on quoted FVC strong-coupling bounds; exact at \(\beta=0\))

Fix \(0\le\beta_W<\beta_c\), where (`QUOTE` `FVC_STRONG_COUPLING` (1.1), from the Kotecký-Preiss plaquette polymer expansion)
\[
s_*=\frac{-21/20+\sqrt{(21/20)^2+4(21/20)}}2=0.626357893966945\ldots,\qquad
\beta_c=\frac{1}{40e}\frac{s_*}{s_*+21/20}e^{-s_*}=0.0018368663616505\ldots .
\tag{3.9}
\]
For every \(0\le\beta_W<\beta_c\) choose \(0<t<\log(\beta_c/\beta_W)\), \(s=s_*\), \(S=2Ns\) (spatial torus side in lattice units for the principal physical box with spacing \(1/N\)), and \(m=\lfloor N t_{\rm phys}\rfloor\) for a fixed physical time \(t_{\rm phys}>0\). The quoted linked-cluster/FVC bounds give, on every torus of spatial side \(S\) (`QUOTE` `FVC_STRONG_COUPLING` (1.2), (1.7)):
\[
\gamma_i(S)\ge\frac1S\log\frac{1}{\varphi^{-1}(\delta_i)}>0,\qquad
\vartheta_L(m)\le\exp\!\Bigl(12\,V\,m\,\frac{s_*}{21}e^{-t m}\Bigr)-1,
\tag{3.10}
\]
with \(V=S^3=(2Ns)^3\), \(\delta_i=224S^4(s_*/21)e^{-tS}/w_i\), \(\varphi(m)=2\log(1+m)-\log(1+m^2)\). Since \(\varphi^{-1}(\delta_i)\sim\delta_i/2\), the lattice gap \(\gamma_i(S)\to t>0\) uniformly in \(S\) (`checks.log` §5: at \(\beta_W=0.001, t=0.304031\), \(\gamma_{\min}=0.108,0.275,0.288\) for \(S=100,1000,2000\), while \(N\gamma_{\min}\) grows \(5.4\to138\to288\)). Hence for every fixed ordered level
\[
E_j^{(N,s)}=-N\log r_j^{(N,s)}\ge N\gamma_{\min}(2Ns)\ \sim\ N\,\cdot\,(t/2)\ \longrightarrow\ +\infty
\qquad(N\to\infty,\ \beta_W\text{ fixed}),
\tag{3.11}
\]
so **every fixed level escapes** and the no-escape property `(P)` fails completely for actual 4D SU(2) Wilson transfer operators at fixed strong bare coupling. Moreover, setting \(m=\lfloor N t_{\rm phys}\rfloor\) in the second bound of (3.10) gives, for every fixed \(t_{\rm phys}>0\),
\[
L_{e,N}^{(s)}(t_{\rm phys})\le\vartheta_L(m)
\le\exp\!\Bigl(C\,N^4 e^{-c\,N t_{\rm phys}}\Bigr)-1\ \longrightarrow\ 0,
\tag{3.12}
\]
with \(C,c>0\) independent of \(N\) (\(c>0\) from the KP parameter \(t>0\)). Thus at fixed strong coupling, **`(CTL)_s` holds with trivial zero limit** for every \(s>0\) and every sector: actual 4D SU(2) Wilson transfer operators realize total escape with all-\(t\) trace convergence. At \(\beta_W=0\), \(c_n(0)=0\) for all \(n\ge1\), so the Wilson transfer operator is exactly rank one and (3.12) is exact (`checks.log` §5: \(c_1/c_0\sim\beta/4\), \(c_2/c_0\sim\beta^2/24\)). Labels: the uniform gap/KP trace estimate are `PROVED-CONDITIONAL` on the quoted Kotecký-Preiss/cluster bounds in `FVC_STRONG_COUPLING`; the algebra (3.11)-(3.12) is `PROVED`; \(\beta=0\) is `PROVED` exactly.

**Important scope.** This fixed-\(\beta\) escape is **not** along the principal asymptotic-freedom tuning \(\beta_N\approx\frac{1}{c_1}\log N\) (it corresponds to \(\beta_{\rm eff}\to-\infty\) and physical correlation length \(\xi_{\rm phys}=\xi_{\rm lat}/N\to0\)). It does not contradict, and is not a counterexample to, convergence along the tuned sequence. It proves that reflection positivity + Wilson action + exact block-spin equivariance alone permit total escape when the coarse RG trajectory is not controlled, and that `(CTL)_s` alone cannot distinguish a nontrivial continuum Hamiltonian from a vacuum-only limit.

### 3.4 What is *not* constructed

No counterexample to principal-tuned 4D SU(2) `(CTL)_s` is constructed; doing so would amount to proving nonconvergence/triviality of the actual continuum limit along the tuned sequence, which is a major dynamical statement not accessible from positivity/RG bookkeeping. In particular, Corollary 1.2 shows that such a counterexample would have to exhibit nonconvergence (or escape) in the fixed-lattice-spacing exact coarse actions \(A_K^{(N_0)}\), while all finite-\(N\) objects are positive RP Wilson theories. The tuned coarse actions are expected (standard asymptotic-freedom picture, not proved) to converge to a nonperturbative crossover action at \(\beta_{\rm eff}(s)=O(1)\); this remains `OPEN`.

---

## 4. What a proof of `(CTL)_s` for principal-tuned Wilson now requires

The exact identities reduce `(CTL)_s` to a precise fixed-coarse-lattice convergence statement; no weaker positivity-only statement can suffice.

> **(RG-LIM)_s (exact equivalent target; `PROVED` equivalence).** Along \(N_K=L^K N_0\), for every \(e\in\mathbb Z_2^3\) and \(t>0\), the excited traces \(L_{e,N_0}^{(s)}(t;A_K^{(N_0)})\) of the exact coarse actions (1.7) converge to a finite limit. Equivalently, the normalized transfer operators \(R_K\) of \(A_K^{(N_0)}\) have convergent spectral traces in every centre sector.

Sufficient concrete analytic inputs:
- **`(ALIM)_s` / `(UB)_s`** (Proposition 2.1): uniform compactness/convergence of the exact coarse local actions and their transfer kernels on the fixed torus; then `(CTL)_s` holds (along subsequences under `(UB)_s`, fully under action convergence/uniqueness), and `CONTINUUM_HAM` Theorem 2.1/2.2 constructs \(H^{(s)}\); injectivity of the limiting transfer operator gives no-escape `(P)`.
- **For `(B_tun)` only:** one needs only the single-time case \(t=s\) at one \(s>0\) with \(\lim_K X_{\rm coarse}(s)<c\) (equivalently \(\lim_K\theta_{\rm coarse}(s)<\delta\)), by `CONTINUUM_HAM` Theorem 4.2; this avoids all-\(t\) UV tail control but not the coarse-limit convergence at that time.
- **Relation to `(TL)`:** `RG_CROSSOVER_ATTACK`'s terminal landing `(TL)` (or `(CB0)`), which asks the exact coarse action to lie in a strong-coupling controlled class, implies `(ALIM)_s`/`(RG-LIM)_s` and hence `(CTL)_s`, but is strictly stronger: `(RG-LIM)` does not require any strong-coupling radius or polymer class, only convergence of the normalized coarse spectral traces.

**Bottom line.** Exact block-spin transfer equivariance is a clean, unconditional identity that transports the whole principal-box renormalized Hamiltonian and every centre-sector trace to fixed coarse lattice spacing; reflection positivity survives the pushforward but neither supplies compactness nor forbids escape. Explicit reflection-positive/exact-block-spin families and actual Wilson transfer operators at fixed strong coupling realize escape and failure of `(CTL)_s` when the coarse trajectory is uncontrolled, while actual principal-tuned 4D SU(2) `(CTL)_s` remains **OPEN**. No a breakthrough is claimed.

---

## 5. Ledger

| Item | Status | Location |
|---|---|---|
| Exact coarse action pushforward `Z_{Λ_{Lm}}(A)=Z_{Λ_m}(B_L A)` | `QUOTE`/`PROVED` | `RG_CROSSOVER_ATTACK` Lemma 1.1; (1.2)-(1.3) |
| Power-trace/nonzero-spectrum identity `T_A(LS)^L ~ T_{B_L A}(S)` | `PROVED` | Theorem 1.1 (1.4)-(1.5) |
| Physical renormalized spectrum and sector trace invariance under exact blocking (odd L) | `PROVED` | Theorem 1.1 (1.6) |
| `(CTL)_s` ⇔ convergence of fixed-coarse-spacing spectral traces `(RG-LIM)_s` | `PROVED` | Corollary 1.2 (1.8) |
| Reflection positivity preserved by exact block pushforward | `PROVED` | §2.1 (2.1) |
| Compact action limit `(ALIM)_s` ⇒ `(CTL)_s` and limiting `H_∞`; `(UB)_s` ⇒ subsequential version | `PROVED-CONDITIONAL` on uniform analytic/Schatten bounds; `PROOF SKETCH WITH GAPS` for trace-norm details | Proposition 2.1, Remark 2.2 |
| RP + exact block-spin abstract escape family `E_{K,j}=log K+j-1`, positive roots `S_K^N=R_K` | `COUNTEREXAMPLE` (not actual 4D SU(2)) | §3.1; checks §3 |
| RP + exact block-spin family failing `(CTL)_s` (alternating `O(1)` level) | `COUNTEREXAMPLE` (not actual 4D SU(2)) | §3.1; checks §3 |
| Exact 2D `Z_2` Wilson isotropic block identity, fixed-β escape, oscillating-tuning failure, coarse stiffening | `PROVED`; `QUOTE` exact 2D formula | §3.2; checks §4, §6 |
| 4D SU(2) Wilson fixed-`β<β_c` uniform lattice gap and all-level/all-`t` trace escape; `β=0` rank-one | `PROVED-CONDITIONAL` on KP/FVC bounds; `β=0` `PROVED` | §3.3; checks §5 |
| Actual principal-tuned 4D SU(2) `(CTL)_s`, `(P)`, `(B_tun)` | **OPEN** | §3.4, §4 |
| No actual-SU(2) principal-tuning counterexample; no breakthrough claim is made | stated | §0, §3.4 |

---

## 6. Checks (`checks.py` → `checks.log`; pure Python 3 stdlib, deterministic, no file reads)

`checks.log` records:
1. Constants \(c=1/8192\), \(\delta=e^c-1=1.220777633838\times10^{-4}\), \(\log(1/\delta)=9.010852311502\).
2. Exact block-spin identities on strictly positive \(5\times5\) positive matrices for \(L=2,3,5\): eigenvalue power identity, normalized trace invariance, gap equality; 8-sector \(\mathbb Z_2^3\) twisted/sector trace identity for \(M=1,2,3,5\).
3. Positive \(4\times4\) kernels with spectrum \(\{1,e^{-(\log K+j-1)}\}\) and strictly positive fine roots \(S=R^{1/N}\), \(S^N=R\) for \(K=8,16,64,256\); escape traces \(L_K(t)=K^{-t}/(1-e^{-t})\) for \(t=0.5,1,2\) and \(K\) up to \(10^{12}\) (crossing \(\delta\)); alternating-level nonconvergence (`0.367879` vs `0.135335` at \(t=1\)).
4. 2D `Z_2` Wilson gauge: isotropic block identity to \(10^{-13}\); positive RP \(2\times2\) kernels; fixed-\(\beta\) escape tables (\(X_N\to0\), \(E_1\to\infty\)); principal tuning \(\tanh\beta_N=e^{-\sigma/N^2}\) exact limits \(X=\log(1+e^{-2\sigma s^2})\), \(E_1=2\sigma s\); oscillating \(\sigma_N\in\{1,2\}\) no-limit table.
5. Strong-coupling 4D SU(2): \(s_*=0.626357893967\), \(\beta_c=0.00183686636165\); at \(\beta_W=0.001\), \(t=0.304031\), \(S=100,1000,2000\): \(\gamma_{\min}=0.1078,0.2752,0.2882\), \(N\gamma_{\min}=5.39,137.6,288.2\), \(\varphi^{-1}(\delta_i)\to0\); \(\beta\to0\) Bessel ratios \(c_1/c_0\approx\beta/4\), \(c_2/c_0\approx\beta^2/24\).
6. Coarse stiffening at fixed \(\beta\) in 2D `Z_2`: \(\log\tanh\beta_{\rm coarse}=N^2\log\tanh\beta=-4.93,-19.73,-78.93,-315.74\) for \(N=2,4,8,16\) at \(\beta=0.3\) (similar at \(0.5,0.8\)).
7. Threshold algebra: \(X\le c\iff\theta\le\delta\); gap threshold \(E\ge\log(1/\delta)/s\); 8-sector escape thresholds \(N_{\rm req}=65532\) at \(s=1\), \(256\) at \(s=2\).

All asserts pass (`ALL CHECKS PASSED`). All finite-matrix/toy entries are explicitly labelled `NUMERICAL`/`COUNTEREXAMPLE` in the reflection-positive transfer class, not 4D SU(2) Wilson data; the 2D `Z_2` formulas are exact; the 4D strong-coupling estimates are `QUOTE`/`PROVED-CONDITIONAL` on the documented FVC/KP bounds.

**Final one-line status.** Exact block-spin transfer operators give an unconditional spectral/RG-limit reformulation of `(CTL)_s` at fixed coarse lattice spacing and preserve reflection positivity, but RP + exact block-spin alone does not imply trace convergence or non-escape; abstract RP/block-spin families, exact 2D `Z_2` Wilson, and fixed-strong-coupling 4D SU(2) Wilson realize escape, while actual principal-tuned 4D SU(2) `(CTL)_s` remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
