# earlier report - Tuned-box multiplicity theorem, sector-resolved certificate, truncation contract, and Wall-I consumer constants

**Slot:** earlier report (Campaign C05, Bridge/Consumer 1) · **Workdir:** `the working archive/earlier report/`

**Labels:** `PROVED` (finite-dimensional/spectral algebra or exact arithmetic), `PROVED-CONDITIONAL` (named hypothesis), `NUMERICAL` (floating-point tables; the rotor brackets are exact-`Fraction` certified), `COUNTEREXAMPLE` (abstract positive-transfer/finite-rank classes only), `OPEN` (actual 4D SU(2) Wilson). No actual-Wilson `(B°)`/`(B_tun)`/`E`/mass-gap claim is made; no breakthrough claim.

---

## 0. Verdict at a glance

1. **Tuned-box multiplicity theorem (`PROVED`).** At a pinned box (physical time \(s\), lattice time \(T_N=\lfloor Ns\rfloor\), normalized positive self-adjoint transfer eigenvalues \(1=r_0\ge r_1\ge\cdots\ge0\), \(E_j^{(N,s)}=-N\log r_j\), \(s_N=T_N/N\)), put
   \[
   g_N:=s_NE_1^{(N,s)}=-T_N\log r_1,\qquad
   M_{{\rm eff},N}(s):=\sum_{j\ge1}e^{-s_N(E_j^{(N,s)}-E_1^{(N,s)})}=\sum_{j\ge1}\Bigl(\frac{r_j}{r_1}\Bigr)^{T_N}.
   \]
   Then \(X_N(s)\le c:=1/8192\) **iff**
   \[
   \boxed{\ g_N\ \ge\ a_*+\log M_{{\rm eff},N}(s)\ },\qquad a_*:=\log\frac1\delta=9.010852311502157\ldots,\quad \delta:=e^{c}-1.
   \]
   Equivalently, for a relative safety margin \(\rho\in[0,1)\),
   \[
   \theta_N(s)=\sum_{j\ge1}r_j^{T_N}\le(1-\rho)\delta
   \iff g_N\ge a_*^{(\rho)}+\log M_{{\rm eff},N}(s),\qquad
   a_*^{(\rho)}:=a_*-\log(1-\rho).
   \]
   The continuum form under `(P)_s` is \(sE_1(s)\ge a_*+\log M_{\rm eff}(s)\), with \(M_{\rm eff}(s)=\sum_{j\ge1}e^{-s(E_j(s)-E_1(s))}\) (`PROVED-CONDITIONAL` on `(P)_s`). This is the exact "\(\tau m_{\rm phys}\) plus multiplicity gap" statement; it identifies the tuned-box effective multiplicity as the only possible correction to the edge criterion.

2. **Sharp finite-data law and unavoidable multiplicity shift (`PROVED`/`COUNTEREXAMPLE`).** For a rank-\(d\) positive transfer spectrum, the exact worst-case bound at fixed edge exponent \(g_N\) is \(X\le\log(1+(d-1)e^{-g_N})\), attained by \(M_d(r)=rI+(1-r)J_d/d\); hence the optimal uniform criterion at rank \(d\) is \(g_N\ge a_*+\log(d-1)\), and no fixed \(\varepsilon>0\) suffices uniformly in \(d\) (earlier report/051, re-proved here in §2.2). The effective-multiplicity form above is exact for every infinite-dimensional trace-class operator.

3. **New sector-resolved convex certificate (`PROVED`, sharp).** Decomposing the transfer operator into the eight centre sectors \(e\in\mathbb Z_2^3\), with sector edge eigenvectors \(u_e\) (max modulus ratio \(\rho_e\) in sector \(e\)), reference time fraction \(\alpha_e=1/k_e\in(0,1]\) and sector trace \(\Phi_e=\sum_{j\in e}r_{e,j}^{T_N/k_e}\), the exact worst-case full-time excited trace is
   \[
   \theta_N(s)\ \le\ \sum_{e\in\mathbb Z_2^3}A^*\bigl(\Phi_e,\rho_e^{T_N/k_e},k_e\bigr),
   \qquad
   A^*(\Theta,u,k):=M u^k+r^k,\quad M=\lfloor\Theta/u\rfloor,\ r=\Theta-Mu\in[0,u).
   \]
   This strictly sharpens the uniform min-gap/total-trace split certificate of `BTUN_SUFFICIENT` Theorem 2.2 when flux sectors have unequal gaps/traces. On the illustrative data in `checks.log` §3, the uniform bound is \(9.4595\times10^{-4}>\delta\) (fails) while the sector-resolved convex bound is \(4.8317\times10^{-5}<\delta\) (passes), a \(19.58\times\) gain; the gap is real and certified (`NUMERICAL` demo; inequality `PROVED`).

4. **Certified truncation/error contract for C06 (`PROVED`).** Let \(R\) be the normalized positive self-adjoint transfer operator on a spatial torus and \(R_S\) a positive finite-rank normalized approximation with \(\|R_S-R\|_1\le\varepsilon\). Then for every integer \(T\ge1\),
   \[
   \bigl|\theta(R;T)-\theta(R_S;T)\bigr|\le T\,\varepsilon,
   \qquad \theta(R;T):=\sum_{j\ge1}r_j^T.
   \]
   Consequently \(B^\circ\) at that box is certified whenever \(\theta(R_S;T)+T\varepsilon\le\delta\), and is refuted whenever \(\theta(R_S;T)-T\varepsilon>\delta\). If the tail beyond rank \(K\) has trace bound \(\sum_{j>K}r_j\le R_{\rm tail}\), then \(\sum_{j>K}r_j^T\le r_K^{T-1}R_{\rm tail}\) exactly. Conversely, without a tail/multiplicity bound no finite list of transfer eigenvalues can decide \(B^\circ\): appending \(N\) eigenvalues equal to \(r_K>0\) preserves the first \(K\) ratios and the edge, and drives the excited trace above \(\delta\) for large \(N\) (`PROVED` obstruction). Exact tolerance thresholds for a prescribed margin \(\rho\) are \(g_N\ge a_*^{(\rho)}+\log M_{\rm eff}\).

5. **Certified rotor evaluation on the aspect-\(2:2:2:1\) principal box (`PROVED` reduced formula, `NUMERICAL`-certified brackets).** For the constant-mode holonomy rotor \(Z_{\rm tor}(x)=(\theta_3(x)^3+1)/2\), \(x=1/(4\beta_{\rm eff})\), with energies \(sE=x|m|^2\) on \(\mathbb Z^3/\{\pm1\}\), exact-`Fraction` interval arithmetic in `checks.py` certifies:
   \[
   x_*\in[10.109545976,\,10.109545979],\quad
   M_{\rm eff}(x_*)\in[3.0002441374,\,3.0002441464],
   \]
   \[
   \ln M_{\rm eff}(x_*)\in[1.0986936644,\,1.0986936675],\quad
   x_*-x_{\rm single}\in[8.13758\times10^{-5},8.13788\times10^{-5}],
   \]
   where \(x_{\rm single}=a_*+\log3=10.10946460017\ldots\). The leading shell \(|m|^2=1\) has degeneracy \(g_1=3\), weight fraction \(0.99992\), and the second shell \(|m|^2=2\) (\(g_2=6\)) contributes \(9.9337\times10^{-9}\), i.e. \(8.137\times10^{-5}\) relative to \(\delta\); truncating at \(|m|^2\le1\) therefore costs exactly the single-to-full gap shift \(8.14\times10^{-5}\). The rotor threshold sits at \(\beta_{\rm eff}\in[0.02472910262,0.02472910263]\), \(g^2=4/\beta_{\rm eff}\in[161.75273562,161.75273566]\) (matches `BTUN_SUFFICIENT` §3.7). This is a reduced-model benchmark, not 4D Wilson.

6. **Explicit Wall-I consumer chain (`PROVED` from universal `MAC(2)` and quoted v4 Theorem 13(a)).** For a tuned-box seed satisfying \(B^\circ\) at \(T_0\le Nt_0\), put \(t_1=20t_0\), \(T_1=\lfloor Nt_1\rfloor\). For all large \(N\) (in fact whenever \(Nt_0\ge1\)),
   \[
   X(T_1)<\frac{(32/63)^{T_1/(2T_0)}}{64}\le\frac{(32/63)^{19/2}}{64},
   \qquad
   D(2T_1)\le512\,X(T_1)<8\Bigl(\frac{32}{63}\Bigr)^{19/2}<\frac{2}{137}.
   \]
   Exact rational-squared checks (`checks.log` §2):
   \[
   64\cdot32^{19}\cdot137^2=47\,585\,068\,231\,367\,275\,273\,383\,244\,923\,404\,288
   <4\cdot63^{19}=61\,592\,868\,562\,942\,839\,161\,331\,379\,008\,262\,908,
   \]
   ratio \(8(32/63)^{19/2}/(2/137)=0.878962\ldots\), so the floor loss still leaves \(12.1\%\) margin; without floors, \(R=20\) gives \(D<8(32/63)^{10}=0.009145012\), ratio \(0.626433<1\), and the exact threshold is \(R_{\min}=2\log548/\log(63/32)=18.6190913\ldots\). Thus the tuned-box certificate (with any fixed positive relative margin \(\rho>0\), however small) implies `(B_tun)`, hence Smith `E` and the mass-gap chain via Smith Lemma 10.75/Prop. 10.76/Thm. 10.18 and universal `MAC(2)`. The consumer chain is discontinuity-robust in \(\rho\): the entire downstream loss is fixed by the universal Constant \(32/63\), not by the size of the margin; only the finite-\(N\) lifting via `(P)_s` demands strict inequality \(\rho>0\).

7. **Boundary-influence/pinning corollary (`PROVED` abstract transfer lemma).** For a positive self-adjoint transfer operator with normalized eigenvalues \(1=r_0\ge r_1\ge\cdots\), \(B^\circ\) at time \(T\) implies \(r_1^T\le\theta\le\delta=e^{-a_*}\), hence \(r_1/r_0\le e^{-a_*/T}\). For any mean-zero boundary observables \(f,g\), \(|\langle f,R^Tg\rangle|\le\|f\|_2\|g\|_2\,r_1^T\le\delta\|f\|_2\|g\|_2\): one slab of the tuned box already gives an explicit \(1.22\times10^{-4}\) boundary-influence ceiling. This is the cleanest consumer-facing transfer to C13 (pinning/influence) and C22 (transfer/pinning wall); it is a conditional finite-volume consequence of \(B^\circ\), not a Wilson theorem.

8. **Wall-II status: no implication (`PROVED` separation, quoting `BTUN_CUBE`).** The tuned-box trace/spectrum and the cube-resampling/Dirichlet form `BP_loc`/`(H2)` are different operators on different geometries; `BTUN_CUBE` proves explicit separations (pure-link flat-refinement model with \(X=3\log2\) but `(H2)` holding; i.i.d. time-slice massless scalar with \(X=0\) but `BP_loc` failing). Our tuned-box data cannot bound Wall-II's split constants; only a Wilson-specific finite-box density/bridging theorem `(Q_gap)+(Q_dens)` (or intermediate-tower `(H2)_diag`) would connect them. Both actual-Wilson walls remain `OPEN`.

---

## 1. Setup and exact constants

At a pinned aspect-\(2:2:2:1\) box, fix \(s>0\), \(T_N=\lfloor Ns\rfloor\), \(s_N=T_N/N\), \(a_N=1/N\), spatial lattice side \(2T_N\) (physical \(2s\)), time \(T_N\) (physical \(s\)), and \(\beta_N\) along the asymptotic-freedom tuning \(\ell(\beta_N)=\log N+C(h)+o(1)\). Let \(R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T\|\) be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant wavefunctions, eigenvalues \(1=r_0\ge r_1\ge\cdots\ge0\), \(E_j^{(N,s)}:=-N\log r_j\). Then (`PROVED`; `PRINCIPAL_BOX_ATTACK` (1.6), `BTUN_SUFFICIENT` (1.1)-(1.3))
\[
X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}
=\log\Bigl(1+\sum_{j\ge1}e^{-s_NE_j^{(N,s)}}\Bigr)
=\log(1+\theta_N(s)),
\quad
B^\circ_N(s)\iff \theta_N(s)\le\delta:=e^{1/8192}-1.
\]
Here \(B^\circ_N(s)\) means \(X_N(s)\le c:=1/8192\), and `(B_tun)` is the existential moving-box statement equivalent to a pinned sequence (up to fixed rescaling \(t_1=15t_0\) and floors; `QUOTE` v4 Thm. 13(a)). Under the continuum fixed-box spectral convergence hypothesis `(P)_s` (`OPEN` for actual SU(2)), \(E_j^{(N,s)}\to E_j(s)\) and \(X_N(s)\to X_{\rm cont}(s)=\log(1+\sum_{j\ge1}e^{-sE_j(s)})\), and strict inequality at the limit lifts to \(B^\circ_N(s)\) for all large \(N\).

Exact constant intervals certified in `checks.py` with exact `Fraction` Taylor/atanh bounds (`checks.log` §0):
\[
c=\frac1{8192},\qquad
\delta\in[0.000122077763383771076503,\ 0.000122077763383771076503],
\]
\[
a_*=\log(1/\delta)\in[9.010852311502157306090797,\ 9.010852311502157306090835].
\]
Multiplicity thresholds \(a_*+\log M\) are listed in `checks.log` §0; e.g. \(M=3\): \(10.109464600170\ldots\), \(M=7\): \(10.956762460557\ldots\), \(M=64\): \(13.169735394861\ldots\).

---

## 2. Theorems and proofs

### 2.1 Tuned-box multiplicity-gap theorem (`PROVED`)

**Theorem 1.** Let \(T=T_N\ge1\) and \(1=r_0\ge r_1\ge r_2\ge\cdots\ge0\) with \(\theta:=\sum_{j\ge1}r_j^T\in(0,\infty)\) and \(r_1>0\). Put \(g:=-T\log r_1\) and \(M_{\rm eff}:=\sum_{j\ge1}(r_j/r_1)^T\in[1,\infty)\), and for \(\rho\in[0,1)\) put \(a_*^{(\rho)}:=a_*-\log(1-\rho)\). Then
\[
\log(1+\theta)\le c \iff g\ge a_*+\log M_{\rm eff},
\qquad
\theta\le(1-\rho)\delta\iff g\ge a_*^{(\rho)}+\log M_{\rm eff}.
\]
**Proof.** \(\theta=r_1^T M_{\rm eff}=e^{-g}M_{\rm eff}\). Hence \(-\log\theta=g-\log M_{\rm eff}\). Since \(\log(1+\theta)\le c\iff\theta\le e^c-1=\delta\iff-\log\theta\ge\log(1/\delta)=a_*\), the first equivalence follows. The margin form replaces \(\delta\) by \((1-\rho)\delta\). \(\square\)

Since \(M_{\rm eff}(s)\) is exactly the excited-trace multiplicity relative to the edge state, \(g=s_NE_1\) is the dimensionless physical gap \(\tau m_{\rm phys}\) at box time \(\tau=s\). In particular \(B^\circ\Rightarrow g\ge a_*\) always, and \(g\ge a_*+\varepsilon\) is sufficient when \(M_{\rm eff}\le e^\varepsilon\), sharp in the two-state case \(M_{\rm eff}=1\).

### 2.2 Sharp fixed-rank law and multiplicity obstruction (`PROVED`/`COUNTEREXAMPLE`)

For rank \(d\) (normalized eigenvalues \(1=\lambda_0\ge\lambda_1\ge\cdots\ge\lambda_{d-1}\ge0\), \(M_{\rm eff}\le d-1\)), the bound \(X_N\le\log(1+(d-1)e^{-g_N})\) is attained by \(T_d(r)=rI+(1-r)J_d/d\) (\(r=e^{-g_N/T}\), eigenvalues \(1,r,\ldots,r\)), so
\[
\bigl(\forall T_d:\ g_N\ge E\Rightarrow B^\circ\bigr)\iff E\ge a_*+\log(d-1).
\]
For every \(\varepsilon>0\), \(d=\lfloor e^\varepsilon\rfloor+2\) and \(r^T=e^{-(a_*+\varepsilon)}\) give \(g_N=a_*+\varepsilon\) yet \(X_N=\log(1+(d-1)\delta e^{-\varepsilon})>c\); hence no fixed \(\varepsilon\) works uniformly in \(d\). This re-proves and packages earlier report/051 at the tuned-box level; it is a finite-dimensional/abstract spectral statement, not a Wilson construction.

### 2.3 Sector-resolved convex certificate (`PROVED`, sharp)

Recall the convex-extremal lemma (`BTUN_SUFFICIENT` Lemma 2.1): for \(0\le z_j\le u\) with \(\sum_jz_j\le\Theta\) and integer \(k\ge1\),
\[
\sum_j z_j^k\le A^*(\Theta,u,k):=M u^k+r^k,\qquad M=\lfloor\Theta/u\rfloor,\quad r=\Theta-Mu\in[0,u).
\]
Equality is attained by \(M\) entries equal to \(u\) and one entry \(r\).

**Theorem 2 (sector-resolved certificate).** Let \(T_N=Ns\), choose integers \(k_e\ge1\) with \(T_e:=T_N/k_e\in\mathbb Z\) for each \(e\in\mathbb Z_2^3\) (or real \(t_e\in(0,s]\) under `(P)`), and split the normalized spectrum into centre sectors \(e\): \(e=0\) with vacuum removed (excited eigenvalues \(r_{0,j}\), \(j\ge1\)), and \(e\ne0\) with all eigenvalues \(r_{e,j}\). Put
\[
\rho_e:=\max_{j\in e}r_{e,j}\quad(\text{with }\rho_0=r_{0,1}),\qquad
\Phi_e:=\sum_{j\in e}r_{e,j}^{T_N/k_e},\qquad u_e:=\rho_e^{T_N/k_e}.
\]
Then
\[
\theta_N(s)=\sum_{e}\sum_{j\in e}r_{e,j}^{T_N}
\le \sum_{e\in\mathbb Z_2^3} A^*\bigl(\Phi_e,u_e,k_e\bigr).
\tag{2.1}
\]
Consequently, if the right side is \(\le\delta\), then \(B^\circ_N(s)\) holds. The bound is exact for the given sector data: any sequence of numbers in \([0,u_e]\) with sum \(\Phi_e\) is realizable by sector eigenvalues \(\le\rho_e\), and each sector's extremal is attained.
**Proof.** In sector \(e\), set \(z_{e,j}:=r_{e,j}^{T_N/k_e}\). Then \(0\le z_{e,j}\le u_e\) and \(\sum_jz_{e,j}=\Phi_e\). Since \(k_e=T_N/(T_N/k_e)\in\mathbb N\), \(r_{e,j}^{T_N}=z_{e,j}^{k_e}\). Apply the convex-extremal lemma sectorwise and sum over the eight sectors. For \(k_e=1\), \(A^*=\Phi_e\) trivially. Sharpness follows from the equality clause of the lemma. \(\square\)

**Corollary 2.1 (uniform split certificate is the special case).** Taking one common \(k\), common \(u=e^{-d_{\min}/k}\) and total \(\Phi=\sum_e\Phi_e\) yields \(\sum_eA^*(\Phi_e,u,k)\le A^*(\Phi,u,k)\le\Phi e^{-(1-1/k)d_{\min}}\), recovering the split certificate and its linearized form. Taking separate \((u_e,\Phi_e)\) and the per-sector convex extrema is strictly stronger in general; the `checks.log` §3 example shows a failure/pass reversal (\(9.46\times10^{-4}\) vs \(4.83\times10^{-5}\)) on identical data. For actual SU(2), the seven flux sectors form three symmetry classes under cubic rotations: three \(|e|=1\), three \(|e|=2\), one \(|e|=3\); the certificate reduces to four sector data \((m_e,\Phi_e)\) plus the neutral sector, directly consuming C04 flux-sector output.

### 2.4 Certified truncation/error contract (`PROVED`)

**Theorem 3 (trace-norm error propagation).** Let \(R\) be a positive self-adjoint trace-class operator with spectrum \(\{r_j\}_{j\ge0}\subset[0,1]\) and \(r_0=1\). Let \(R_S\) be a positive self-adjoint finite-rank operator with \(r_{S,0}=1\) and \(\|R_S-R\|_1\le\varepsilon\). Then for every integer \(T\ge1\)
\[
\Bigl|\sum_{j\ge1}r_j^T-\sum_{j\ge1}r_{S,j}^T\Bigr|\le T\,\varepsilon.
\tag{2.2}
\]
**Proof.** By the trace-class Hoffman-Wielandt/Weyl inequality for self-adjoint trace-class operators, \(\sum_{j\ge0}|r_j-r_{S,j}|\le\|R_S-R\|_1\le\varepsilon\). On \([0,1]\), \(x\mapsto x^T\) has derivative \(Tx^{T-1}\le T\), so \(|r_j^T-r_{S,j}^T|\le T|r_j-r_{S,j}|\). Summing and using \(r_0^T=r_{S,0}^T=1\) proves (2.2). \(\square\)

**Corollary 3.1 (C06 contract).** If a certified truncation produces \(R_S\) and \(\varepsilon\) with \(\sum_{j\ge1}r_{S,j}^{T_N}+T_N\varepsilon\le\delta\), then \(B^\circ_N(s)\) is proved at that box (with relative margin \(\rho=1-(\theta_S+T_N\varepsilon)/\delta>0\)); if \(\sum_{j\ge1}r_{S,j}^{T_N}-T_N\varepsilon>\delta\), failure is proved. Equivalently, given desired \(\rho>0\), the truncation must satisfy \(\theta_S+T_N\varepsilon\le(1-\rho)\delta\). At the log scale this shifts the required gap by \(-\log(1-\rho)\) through \(a_*^{(\rho)}\). In the pure tail form, if the first \(K\) excited eigenvalues satisfy \(r_1\ge\cdots\ge r_K\) and the remaining trace obeys \(\sum_{j>K}r_j\le R_{\rm tail}\), then for \(T\ge1\)
\[
\sum_{j>K}r_j^T\le r_K^{T-1}R_{\rm tail}.
\tag{2.3}
\]
**Proof.** For \(j>K\), \(r_j\le r_K\Rightarrow r_j^{T-1}\le r_K^{T-1}\); sum. \(\square\)

**Proposition 3.2 (no finite-spectrum certificate without a tail majorant; `COUNTEREXAMPLE` class).** Fix \(K\ge1\), eigenvalues \(1\ge r_1\ge\cdots\ge r_K>0\), and integer \(T\ge1\). For any \(N\ge1\), define a positive self-adjoint transfer operator with excited spectrum \(r_1,\ldots,r_K\) followed by \(N\) copies of \(r_K\). Then the first \(K\) eigenvalues and the edge \(g=-T\log r_1\) are unchanged, while
\[
\theta_N=\sum_{j=1}^K r_j^T+N r_K^T\longrightarrow+\infty\quad(N\to\infty),
\]
so \(B^\circ\) fails for every \(N>\bigl(\delta-\sum_{j\le K}r_j^T\bigr)/r_K^T\). Hence no criterion using only finitely many transfer ratios/edges without a tail trace bound or multiplicity bound can prove \(B^\circ\). (If \(r_K=0\), the tail is already zero.) \(\square\)

### 2.5 Consumer chain to Wall-I (`PROVED` consequences)

Quote the universal `MAC(2)` bound for every PSTS (`MAC_TESTS`: \(D(2T)\le512X(T)\)) and v4 Theorem 13(a) (`QUOTE`, re-audited in `V4_CORE_AUDIT` §2.4): if \(X(T_0)\le1/8192\) then for every integer \(T_1\ge T_0\),
\[
X(T_1)<\frac{u_0^{T_1/(2T_0)}}{64},\qquad u_0:=\frac{32}{63}.
\tag{2.4}
\]
**Theorem 4 (tuned box \(\Rightarrow\) Smith E with exact constants).** Assume `(B_tun)` at parameter \(t_0>0\): for all sufficiently large \(N\) there is \(T_0\le Nt_0\) with \(X(T_0)\le c\). Set \(t_1=20t_0\) and \(T_1=\lfloor Nt_1\rfloor\). For all large \(N\) (in fact whenever \(Nt_0\ge1\)),
\[
\frac{T_1}{2T_0}\ge\frac{20Nt_0-1}{2Nt_0}=10-\frac1{2Nt_0}\ge\frac{19}{2},
\]
hence by (2.4),
\[
X(T_1)<\frac{u_0^{19/2}}{64},\qquad
D(2T_1)\le512X(T_1)<8u_0^{19/2}<\frac{2}{137}.
\]
The last inequality is exact by squaring:
\[
(8u_0^{19/2})^2=\frac{64\cdot32^{19}}{63^{19}}<\frac{4}{137^2}\iff
64\cdot32^{19}\cdot137^2<4\cdot63^{19},
\]
verified as \(4.7585068\times10^{34}<6.1592869\times10^{34}\) (`checks.log` §2). At fixed physical side \(2t_1=40t_0\), the Smith `E` condition \(D(2T_1)\le2/137\) holds for all large \(N\), and Smith Lemma 10.75/Prop. 10.76/Thm. 10.18 yield the uniform gap and clustering consequences (conditional only on the quoted Smith chain, the universal `MAC(2)`, and the tuning/admissibility identifications). Without floors, \(T_1=20T_0\) gives \(D<8u_0^{10}=0.0091450119\), ratio \(0.626433\) to \(2/137\); the exact threshold is \(R_{\min}=2\log548/\log(63/32)=18.6190913\ldots\).
**Proof.** Direct from (2.4), `MAC(2)`, monotonicity of \(u_0^r\) in \(r\), and exact arithmetic. \(\square\)

**Remark 4.1 (role of margin \(\rho\)).** If the tuned-box certificate holds only with \(\theta_N(s)\le(1-\rho)\delta\) at one box and the hypotheses of `(P)_s`/finite-\(N\) lifting hold, Theorem 4 is unchanged for every fixed \(\rho>0\); the safety margin does not weaken the downstream constant. What it buys is strict inequality in the continuum limit: by Theorem 1 the certificate is \(g_N\ge a_*^{(\rho)}+\log M_{\rm eff}\) with \(a_*^{(\rho)}>a_*\), so a uniform strict gap/multiplicity inequality at one fixed physical box implies \(B^\circ_N(s)\le(1-\rho)\delta\) for all large \(N\) under `(P)_s`. Thus C06 truncation errors only need to leave \(\rho>0\); their size affects no constant below.

### 2.6 Boundary-influence/pinning corollary (`PROVED` abstract transfer)

If \(X_N(s)\le c\), then \(r_1^{T_N}\le\theta_N\le\delta=e^{-a_*}\). For \(R_{N,s}\) and mean-zero functions \(f,g\) in its Hilbert space,
\[
|\langle f,R_{N,s}^{T_N}g\rangle|\le\|f\|_2\|g\|_2\,r_1^{T_N}\le\delta\|f\|_2\|g\|_2.
\]
Equivalently, the spectral gap per time step is bounded by \(-\log r_1\ge a_*/T_N\approx a_*/s\) on the box, and the influence of one boundary slab of physical thickness \(s\) is at most \(\delta=1.2208\times10^{-4}\) times the observable norms. Through `(P)_s` this gives a finite-volume transfer/pinning constant for C13/C22 conditional on \(B^\circ\); no claim is made that actual Wilson satisfies it.

---

## 3. Certified computations (`checks.log`)

All exact-`Fraction` bracketing uses positive Taylor series with geometric tails and the atanh series for logarithms (`checks.py`); Decimal 60-digit bisection is used only to propose candidate brackets, which are then verified by exact `Fraction` signs at the declared grid points. `checks.py` exits 0; `checks.log` is the complete output.

### 3.1 Exact constants and multiplicity thresholds

`checks.log` §0 certifies \(\delta\) and \(a_*\) brackets and the table \(a_*+\log M\):
\(M=1:9.010852311502\); \(M=2:9.703999492062\); \(M=3:10.109464600170\); \(M=4:10.397146672622\); \(M=7:10.956762460557\); \(M=8:11.090293853181\); \(M=16:11.783441033741\); \(M=64:13.169735394861\).

### 3.2 Rotor tuned-box spectrum on aspect \(2:2:2:1\)

For \(Z_{\rm tor}(x)=(\theta_3(x)^3+1)/2\), orbit degeneracies \(g_k=\#\{m\in\mathbb Z^3/\{\pm1\}:|m|^2=k\}\) are \(g_1=3,g_2=6,g_3=4,g_4=3,g_5=12,g_6=12,\ldots\). Certified bracket:
\(x_*\in[10.109545976,10.109545979]\); \(M_{\rm eff}(x_*)\in[3.0002441374225,3.0002441464232]\); \(\ln M_{\rm eff}(x_*)\in[1.0986936645,1.0986936675]\); \(\beta_{\rm eff}=1/(4x_*)\in[0.024729102624,0.024729102632]\); \(g^2=16x_*\in[161.752735616,161.752735664]\). Shell contributions at \(x_*\):
\[
\begin{array}{c|c|c|c}
k & g_k & \theta_k=\sum_{|m|^2=k}e^{-x_*|m|^2} & \theta_k/\delta\\ \hline
1&3&1.220678\times10^{-4}&0.99992\\
2&6&9.933703\times10^{-9}&8.1372\times10^{-5}\\
3&4&2.694635\times10^{-13}&2.2073\times10^{-9}\\
4&3&8.223205\times10^{-18}&6.7360\times10^{-14}
\end{array}
\]
The naive single-shell threshold \(x_{\rm single}=a_*+\log3=10.109464600170\ldots\) differs from \(x_*\) by \(x_*-x_{\rm single}\in[8.13758,8.13788]\times10^{-5}\), exactly the second-shell multiplicity correction measured by Theorem 1. Certified truncation error when keeping only shells \(k\le K\) at \(x_*\): \(K=1\) tail in \([9.9338,9.9341]\times10^{-9}\) (relative \(8.1373\)-\(8.1376\times10^{-5}\)); \(K=2\) upper bound \(4.38\times10^{-13}\) (relative \(\le3.59\times10^{-9}\); the bracket is dominated by the \(3\times10^{-9}\) width of the \(x_*\) grid).

### 3.3 Gap/truncation budget curve (rotor)

Solving \(\theta_{\rm exc}(x)=(1-\rho)\delta\) with certified brackets gives the extra dimensionless gap required for a safety margin \(\rho\):
\[
\begin{array}{c|c|c}
\rho & x\in\text{ certified bracket} & x-x_*\\ \hline
0.01 & [10.1195953,10.1195956] & [0.0100493,0.0100496]\\
0.05 & [10.1608351,10.1608354] & [0.0512891,0.0512894]\\
0.10 & [10.2148982,10.2148985] & [0.1053522,0.1053525]\\
0.25 & [10.3972076,10.3972079] & [0.2876616,0.2876619]\\
0.50 & [10.8026523,10.8026526] & [0.6931063,0.6931066]
\end{array}
\]
To leading order \(\Delta x\approx-\log(1-\rho)=\rho+O(\rho^2)\) (from \(a_*^{(\rho)}\)), matching the table. This is the quantitative contract for C06: a truncation whose error consumes relative fraction \(\rho\) of \(\delta\) must be paired with a rotor/box gap exceeding \(x_*\) by about \(-\log(1-\rho)\), or more generally \(g\ge a_*^{(\rho)}+\log M_{\rm eff}\).

### 3.4 Consumer constants and sector-resolved gain

`checks.log` §2 verifies \(R=20\) and floor-safe \(R=19/2\) exact integer inequalities, \(R_{\min}=18.6190913457\), and lists \(D\) bounds for \(R=6,10,20,24\). Section §3 displays the sector-resolved demo: total \(\Phi=0.019\), \(d_{\min}=6\), uniform bound \(9.45954\times10^{-4}>\delta\), sector linear bound \(5.97763\times10^{-4}\), sector convex bound \(4.83174\times10^{-5}<\delta\) (gain \(19.58\times\) over uniform). Section §4 illustrates Proposition 3.2: \(g=10>a_*\), \(T=8\), first \(K=2\) equal-ratio eigenvalues give partial \(\theta=9.08\times10^{-5}<\delta\), while appending one tail eigenvalue at \(r_1\) raises \(\theta\) to \(1.362\times10^{-4}>\delta\).

---

## 4. Campaign integration map (C01-C25) and missing lemmas

| Campaign | What this report supplies / consumes | Status and exact missing input |
|---|---|---|
| C01 principal-box spectrum | Exact tuned-box identity \(g\ge a_*+\log M_{\rm eff}\) and transfer-ratio conversion; rotor benchmark; boundary-influence bound | Actual Wilson spectrum/density at one box `OPEN` |
| C02 fixed-box spectral trace | Trace-norm error contract (Theorem 3), tail lemma (2.3), margin curve; finite-\(N\) lifting conditioned on `(P)_s` | Need certified truncated spectrum + uniform convergence/error at one physical box |
| C03 `(P)/(CTL)_s/(FV-LIM)` | Strict margin \(\rho>0\) converts fixed-box continuum inequality into \(B^\circ_N(s)\) for all large \(N\); floor-safe anchors | `(P)_s` itself `OPEN` for actual SU(2) |
| C04 flux/twist sectors | Sector-resolved convex certificate Theorem 2; reduction to four cubic sectors; strict gain over uniform min-gap | Need sector gaps/traces \(m_e,\Phi_e\) at one tuned box |
| C05 central | Theorem 1 exact multiplicity gap; Proposition 3.2 obstruction; rotor certified \(M_{\rm eff},\tau m_{\rm phys}\) | Actual Wilson \(g,M_{\rm eff}\) uniformly along tuning `OPEN` |
| C06 adaptive truncation | Theorem 3 and Cor. 3.1 exact interface: deliver \(R_S,\varepsilon\) with \(\theta_S+T_N\varepsilon\le(1-\rho)\delta\); tail trace bound; tolerance curve | Need volume-uniform truncation with certified trace-norm/thermal-trace error for Wilson; C06 engine target |
| C07/C08 polymer/RG | Provides strong-coupling/coarse gap/trace data usable only at finite boxes \(\beta_W\lesssim0.36\); no asymptotic tuning input | RG continuation across crossover to a gapped box `OPEN` |
| C09 series/Borel | No direct input; series only at small \(\beta_W\), cannot reach \(\beta_N\to\infty\) | Not on this chain |
| C10/C11/C12 Wall-II coherence/fibre/SDPI | No implication from tuned-box spectrum; cross-wall separation via `BTUN_CUBE` S1/S2; boundary-influence only conditional | Wilson-specific `(Q_gap)+(Q_dens)` or `(H2)_diag` bridge `OPEN` |
| C13 pinning/chaos | Boundary-influence bound \(\le\delta\) per slab from \(B^\circ\) (abstract transfer lemma); finite-volume not infinite-volume | Actual Wilson pinning `OPEN` |
| C16-C20 existence/OPE/UV | Tuned-box \(B^\circ\to E\to\) mass gap feeds terminal mass-gap consumer; UV/OPE inputs independent; no circularity | Existence chain separate; no help proving `B_tun` |
| C22 wall bridges | Boundary-influence/pinning constant and sector-gap data may feed SC-W/FT-W conditioned on \(B^\circ\); not a Wilson theorem | Wilson level-uniform constants `OPEN` |
| C23 Lean | Rational/exact cores: thresholds, \(R=20\) squared inequality, convex-extremal lemma, trace-norm lemma are formalizable finite algebra | Formalization support only |

**Exact missing lemmas for actual Wilson.**
1. **Tuned-box spectral package (`MISSING-BOX`):** exist \(s>0,\rho>0,N_0,m_0>0,M<\infty\) (or per-sector data) such that for all \(N\ge N_0\), \(sE_1^{(N,s)}\ge a_*^{(\rho)}+\log M\) with \(M_{{\rm eff},N}(s)\le M\), or the sector-resolved finite-\(N\) inequality (2.1) with right side \(\le(1-\rho)\delta\). By Theorems 1-2 and 4 this implies `(B_tun)`, hence \(E\). This is the same crossover/one-box gap+thermal/multiplicity input as Smith `E`/FVC, not a new weaker theorem.
2. **Continuum lifting `(P)_s`:** named `OPEN`; without it, the finite-\(N\) inequality must be proved directly uniformly in \(N\).
3. **C06 truncation contract:** a volume-uniform additive/trace-norm truncation bound with explicit \(\varepsilon\) at the tuned box; Graph c06 must supply this for Wilson character series. Given it, Corollary 3.1 is exact and requires no new constants.
4. **Wall-II bridge:** no implication known; requires a Wilson-specific finite-box density/Dirichlet-form bound (`(Q_gap)+(Q_dens)` or intermediate-tower `(H2)_diag`), independent of Wall-I.

---

## 5. Red-team audit and limitations

- **No actual-Wilson overclaim.** The only Wilson-side inputs are quoted finite-\(N\) transfer identities, positivity/reflection positivity (`QUOTE`), universal `MAC(2)` (`PROVED` elsewhere), and v4 Theorem 13(a) (`QUOTE`, re-audited). Theorem 1-4 do not prove `(B_tun)` or `E`; they give exact conditional reductions, constants, and obstructions.
- **Quantifier checks.** \(t_1=20t_0\), \(T_1=\lfloor Nt_1\rfloor\), \(T_0\le Nt_0\) gives \(T_1/(2T_0)\ge10-1/(2Nt_0)\ge19/2\) for \(Nt_0\ge1\); squared exact check establishes \(8u_0^{19/2}<2/137\). Floors in \(T_N\) change \(s\) by \(O(1/N)\) and are absorbed by strict margin \(\rho>0\) under `(P)_s`. The existential \(t_0\) in `(B_tun)` and pinned equivalence are quoted from v4 Thm. 13(a) up to fixed rescaling.
- **Rotor labels.** The rotor is a reduced \(0+1\)-dimensional constant-mode model, not 4D SU(2) Wilson; its certified numbers test the exact identities and tolerance curve, not Wilson dynamics. The fixed \(x_*\) grid bracket is \(3\times10^{-9}\) wide; all displayed brackets are exact-`Fraction` verified at endpoints. Decimal roots are used only to locate candidate brackets.
- **Sector demo is illustrative numerical data** chosen to show strict inequality gain; the theorem (2.1) is exact for any sector data. Any actual flux-sector use requires C04 spectral data.
- **Abstract counterexamples.** Proposition 3.2 and the fixed-rank constructions are positive self-adjoint finite/trace-class transfer spectra; they refute finite-information criteria, not actual Wilson. No 4D SU(2) counterexample is claimed.
- **Known open wall.** Actual Wilson `(B_tun)`, `(P)_s`, Smith `E`, mass gap, `(H2)_diag`/`BP_loc`, and Wall-II remain `OPEN`; no breakthrough breakthrough is claimed.

---

## 6. Reproducibility and file manifest

- `the working archive/earlier report/checks.py`: pure Python 3 standard library (`fractions`, `decimal`, `math`), deterministic, no file reads, exits 0. Exact `Fraction` Taylor/atanh intervals certify \(\delta,a_*\), rotor \(x_*\), \(M_{\rm eff}\), shell tails, budget curves, and consumer integer inequalities; Decimal bisection locates brackets only.
- `the working archive/earlier report/checks.log`: full captured output (constants, rotor table, budget curve, consumer constants, sector demo, obstruction illustration).
- `the working archive/earlier report/REPORT.md`: this report.

**Final labels (stated once):** Theorems 1-4, convex-extremal sector theorem (2.1), trace-norm error bound (2.2), tail lemma (2.3), and all exact arithmetic checks are `PROVED` (finite-dimensional/spectral algebra or exact computation; consumer chain uses quoted universal `MAC(2)` and v4 Theorem 13(a) and Smith consumer lemmas as `PROVED-CONDITIONAL` on those quoted inputs and on `(B_tun)`/tuning identifications). Continuum lifting and actual-Wilson tuned-box data are `PROVED-CONDITIONAL` on `(P)_s` or `OPEN` as indicated. Rotor numbers and sector demo are `NUMERICAL` (with exact-`Fraction`-certified brackets for rotor thresholds). Fixed-rank/finite-spectrum obstruction and truncation-without-tail family are `COUNTEREXAMPLE` in abstract positive-transfer classes only; no actual-Wilson counterexample. Actual 4D SU(2) Wilson `(B_tun)`, `(P)_s`, `E`, mass gap, Wall-II, and the Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
