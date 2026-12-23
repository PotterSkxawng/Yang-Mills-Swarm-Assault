# report (Campaign C12, B2): Sharp mixed/vanishing-margin SDPI closures, summability thresholds, and consumer-ready Cor. 102 chain

**Slot:** report (Bridge/Consumer 2) · **Campaign:** C12 (SDPI Gram, cross-leakage, optimized margins, Cor. 102) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `ERRATUM`, `QUOTE`, `OPEN`. Abstract Hilbert-block and scalar-extremizer statements are **not** actual 4D SU(2) Wilson estimates; actual Wilson inputs `(M1)-(M4)`/`(H1)`/Def.44 remain `OPEN`.

---

## 0. Verdict at a glance

1. **Sharp mixed-margin closure (`PROVED`).** Let \(u>0\), \(m>0\), \(c\ge 0\). At one dyadic step coarse side \(n=n_{j-1}\) assume
   \[
   \alpha\le u-m-\frac c n,\qquad \beta_0\le 1+\frac{K_0}{n},\qquad \kappa\le \frac{K_1}{n},\qquad n>K_1 .
   \]
   Then \(S(n',n;u,C_B)\) holds with
   \[
   \boxed{\ C_B^{\rm mix}(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{uK_1}{(mn+c)(1-K_1/n)}\Bigr)\ }
   \tag{0.1}
   \]
   and every factor is attained with equality by an explicit scalar \(2\times2\) block with \(\alpha=u-m-c/n\), \(\beta_0=1+K_0/n\), \(\kappa=K_1/n\). At \(c=0\) this is exactly report's \(C_B^*=(1+K_0/n)(1+\frac{u}{m}\frac{K_1}{n-K_1})\); (0.1) sharpens/extends it to all \(c\ge0\) and proves it is the exact universal Gram frontier under the three hypotheses. (`PROVED`; proof §2.1; scalar and arbitrary rational \(4\times4\) certificates `checks.py §A4,A7`.)

2. **Sharp vanishing-margin closure, arbitrary decay exponent (`PROVED`, new).** Assume
   \[
   \alpha\le u-\frac{c}{n},\qquad c>0,\quad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le \frac{K_1}{n^p},\quad p>1,\quad n^p>K_1 .
   \]
   Then \(S(n',n;u,C_B)\) holds with
   \[
   \boxed{\ C_B^{\rm van}(n;p)=\Bigl(1+\frac{K_0}{n}\Bigr)
   \Bigl(1+\frac{uK_1}{c\,n^{p-1}(1-K_1/n^p)}\Bigr)\ }
   \tag{0.2}
   \]
   with equality attained by scalar blocks \(\alpha=u-c/n,\ \beta_0=1+K_0/n,\ \kappa=K_1/n^p\). For \(p=2\):
   \[
   C_B^{\rm van}(n;2)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{uK_1}{c(n-K_1/n)}\Bigr),
   \qquad
   n(C_B^{\rm van}(n;2)-1)=K_0+\frac{uK_1}{c}+\frac{uK_1(K_1+K_0 n)}{c(n^2-K_1)}.
   \tag{0.3}
   \]
   This removes the factor \(4\) in `SDPI_GRAM_CLOSE` Prop. 4 (`K>K0+4K1/c`) and gives the exact first-order coefficient \(K_\infty=K_0+uK_1/c\). At \(u=1\) it is the sharp `C_A^0=1` no-margin closure; exact extremizer block \((A,C,D,B_c)=(1,1,3,2)\), \(n=2,c=1,K_0=2,K_1=4/3,u=1\) gives \(\alpha=1/2,\kappa=1/3,\beta_0=2,C_B^{**}=4\) with Gram determinant zero (`checks.py §A2`).

3. **Exact summability thresholds (`PROVED`) and sharp divergent towers (`COUNTEREXAMPLE`, abstract scalar-block model).** For nonnegative scalar block towers attaining the Gram frontier:
   - Along dyadic \(n_j=2^j n_0\): **mixed/fixed margin** \(m>0\): with \(\beta_0\le1+K_0/n^{p_0}\) and \(\kappa\le K_1/n^{q}\) (\(p_0,q>0\)), \(\prod_j C_{B,j}<\infty\); at \(p_0=0\) or \(q=0\) the product diverges. **Vanishing margin** \(m=0,c>0\): \(\prod_j C_{B,j}<\infty \iff p>1\); at \(p=1\) it diverges (explicit rational blocks have \(C_{B,j}\to2\), so \(\Gamma_k\gtrsim 2^k\)), and \(n_j(C_{B,j}-1)\) stays bounded iff \(p\ge2\). For \(1<p<2\) the product is bounded but no bounded-\(K\) form \(C_B\le1+K/n\) exists.
   - Along polynomial \(n_j=n_0(j+1)^q\): mixed/fixed margin requires \(p_0q>1\) and \(q_\kappa q>1\); vanishing margin requires \((p-1)q>1\) (bounded-\(K\): \(p\ge2\)).
   Exact rational block sequences confirm the \(p=1\) divergence and \(p=2\) convergence (`checks.py §B3`).

4. **Sharper finite-\(n\) rigorous product bounds (`PROVED`).** Let \(n_j=2^j n_0\), \(r=u/m\). For fixed/mixed margin \(c=0\), \(p_0=q=1\):
   \[
   \log\Gamma_k\le \frac{2K_0}{n_0}+\sum_{\ell\ge0}\frac{rK_1^{\ell+1}}{n_0^{\ell+1}(1-2^{-(\ell+1)})}
   \le \frac{2(K_0+rK_1)}{n_0}+\frac{4rK_1^2}{3n_0(n_0-K_1)}
   \tag{0.4}
   \]
   for all \(n_0>K_1\). This extends report eq. (4.6) (valid there for \(n_0\ge2K_1\) with \(8rK_1^2/(3n_0^2)\)) to all \(n_0>K_1\), coincides with it at \(K_1=n_0/2\), and is strictly sharper for \(K_1<n_0/2\) (e.g. \(K_1=1/2,n_0=2,r=2\): \(11/9=1.2222\) vs old \(4/3=1.3333\)). For vanishing margin \(p=2\):
   \[
   \log\Gamma_k\le \frac{2(K_0+uK_1/c)}{n_0}+\frac{8uK_1^2}{7c\,n_0(n_0^2-K_1)}\qquad(n_0^2>K_1).
   \tag{0.5}
   \]
   Example \(n_0=2,c=u=K_1=1,K_0=0\): (0.5) gives \(\log\Gamma\le25/21=1.190476\), so \(\varpi\ge\frac12e^{-25/21}=0.152038\ldots\) (leading; exact product at 60 levels has \(\log\Gamma_{60}=0.989509\), \(\Gamma\approx2.69\)).

5. **Gram criterion is not the exact Schur frontier for non-scalar blocks (`PROVED`/`COUNTEREXAMPLE` to sharpness as an exact criterion).** With \(Q=T^{-1/2}T_AT^{-1/2}\), \(\alpha=\|Q\|\), \(u>\alpha\), the exact Schur constant is
   \[
   C_B^{\rm Schur}(u)=\|T_B^{1/2}T^{-1/2}(I-Q/u)^{-1}T^{-1/2}T_B^{1/2}\|
   \le \beta+\frac{\delta^2}{u-\alpha},
   \tag{0.6}
   \]
   with equality iff the part of \(Q\) seen by \(T_B^{1/2}\) is supported on the spectral subspaces \(\{0,\alpha\}\); otherwise strict. Explicit rational \(3\times3\) block \(T=\begin{pmatrix}1&1/2&1/2\\1/2&1&0\\1/2&0&4\end{pmatrix}\), \(B_c=1,u=2\): \(\beta=16/11\), \(\delta^2=68/121\), \(\alpha\in[1.371160150,1.371160269]\), \(C_B^{\rm Schur}=7/3=2.333333\ldots\), while Gram gives \(>2.348228\), certified gap \(>0.014895\) (`checks.py §A6`). The universal closure constant \(C_B^{\rm mix}\) remains sharp because scalar blocks saturate it; the Gram *sufficiency* loses only in specific non-scalar blocks.

6. **Inherited erratum/audit (`ERRATUM`).** report §3 says \(n_0^*=2K_0+4K_1/(1-a)\) "lies at or below" \(n_0^{\rm bd}=4K_1(1+a)/(1-a)^2\); this is false whenever \(a=0,K_0>0\) (e.g. \(K_0=K_1=1,a=0\): \(n_0^*=6>4=n_0^{\rm bd}\)); the correct condition is \(2K_0\le 8aK_1/(1-a)^2\), so \(K_0=0\) is the only universal equality case (independently flagged by report X2; confirmed here). report's `/4` threshold \(K_1^*=n_0(1-a)^2/[4(1+a)]\) and boundary \(K_\infty=K_0+2K_1/(1-a)\) are confirmed exact (`checks.py §B1`, earlier `SDPI_GRAM_CLOSE` `/16` and old \(K_0+10K_1\) errata remain corrected). report Lemma 2's /(1-\kappa) loss is superseded by report \(\delta^2\le\alpha\beta\kappa\).

---

## 1. Exact block setup and quoted sharp lemma

Let \(T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\succ0\) on \(H_c\oplus H_v\), \(S=A-CD^{-1}C^*\succ0\), \(T_A=P_v\), \(T_B=\operatorname{diag}(B_c,0)\), \(B_c\ge0\). Define
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta=\|T^{-1/2}T_BT^{-1/2}\|=\lambda_{\max}(B_c,S),
\quad
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,
\]
\[
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,\qquad
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2=\lambda_{\max}\!\bigl(B_c^{1/2}S^{-1}CD^{-2}C^*S^{-1}B_c^{1/2}\bigr).
\]
**Quoted sharp block lemma (`QUOTE` report §1, independently verified):** \(\beta=\beta_0/(1-\kappa)\) and \(\delta^2\le\alpha\beta\kappa\) for arbitrary Hilbert blocks, with equality for all scalar \(2\times2\) blocks. **Gram criterion (`QUOTE` report Lemma B / report):** \(S(n',n;C_A,C_B)\) follows if \(C_A>\alpha\), \(C_B>\beta\), and \(\delta^2\le(C_A-\alpha)(C_B-\beta)\). Equivalently the Loewner inequality \(T-T_B/C_B-T_A/C_A\succeq0\).

---

## 2. Sharp closure theorems (`PROVED`)

### 2.1 Mixed fixed margin: proof of (0.1)

Put \(m_j:=u-\alpha\ge m+c/n=(mn+c)/n>0\), \(r_j:=u/m_j\le un/(mn+c)\), and \(n>K_1\). By the quoted lemma,
\[
\beta+\frac{\delta^2}{u-\alpha}
\le \beta\Bigl(1+\frac{\alpha\kappa}{u-\alpha}\Bigr)
\le \frac{\beta_0}{1-\kappa}\bigl(1+(r_j-1)\kappa\bigr)
=\beta_0\Bigl(1+\frac{r_j\kappa}{1-\kappa}\Bigr).
\]
Using \(\beta_0\le1+K_0/n\), \(r_j\le un/(mn+c)\), \(\kappa\le K_1/n\), and \(1-\kappa\ge1-K_1/n\) (so \((1-\kappa)^{-1}\le(1-K_1/n)^{-1}\)),
\[
\beta+\frac{\delta^2}{u-\alpha}
\le\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{un}{mn+c}\cdot\frac{K_1/n}{1-K_1/n}\Bigr)
=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{uK_1}{(mn+c)(1-K_1/n)}\Bigr).
\]
Choose \(C_B\) equal to this RHS; then \(C_B\ge\beta+\delta^2/(u-\alpha)\), so Gram holds. ∎

**Sharpness.** For any admissible rationals \(u>m+c/n>0\), \(n>K_1\), set \(\alpha=u-m-c/n\), \(\kappa=K_1/n\), \(\beta_0=1+K_0/n\), and take the scalar block \(A=1\), \(D=1/[\alpha(1-\kappa)]\), \(C^2=\kappa D\), \(B_c=\beta_0\). Then \(m_j=u-\alpha=(mn+c)/n\), \(\beta_0=\beta(1-\kappa)\), \(\delta^2=\alpha\beta\kappa\), and every inequality above is an equality; \(C_B^{\rm mix}(n)\) is the exact Schur/Gram threshold. (All quantities are rational functions of \(C^2\); when \(C\) is irrational the block is realized in \(H_v=\mathbb R\).)

### 2.2 Vanishing margin: proof of (0.2)-(0.3)

Now \(m=0,c>0\): \(\alpha\le u-c/n\), so \(m_j=u-\alpha\ge c/n\), \(r_j=u/m_j\le un/c\). With \(\kappa\le K_1/n^p\), \(p>1\), \(n^p>K_1\),
\[
\beta+\frac{\delta^2}{u-\alpha}
\le\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{(un/c)(K_1/n^p)}{1-K_1/n^p}\Bigr)
=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{uK_1}{c\,n^{p-1}(1-K_1/n^p)}\Bigr).
\]
This is (0.2); at \(p=2\) multiply out to obtain (0.3). ∎ Sharpness uses the same scalar construction with \(\alpha=u-c/n\), \(\kappa=K_1/n^p\); hence (0.2) is the exact universal Gram frontier under its hypotheses.

### 2.3 Claims compared (`PROVED`)

- report Prop. 4 used \(\delta^2\le\alpha\beta\kappa/(1-\kappa)\) and crude product comparison, giving \(C_B=1+K/n\) for \(K>K_0+4K_1/c\). (0.3) replaces this by the exact \(C_B\) with first-order \(K_0+K_1/c\): factor-4 improvement in the leakage cost, and no condition \(K>K_0+4K_1/c\).
- report (fixed margin \(c=0\)) is the \(c=0\) slice. The \(u=1\) no-margin slice is the sharp \(C_A^0=1\) branch previously isolated as requiring \(\alpha\le1-c/n\) in `SDPI_GRAM_CLOSE` §2.2/§4(M3).
- A literal \(C_A^0=1\) with only \(\alpha\le1\) (no \(c/n\) decay) admits no finite \(C_B\) once \(\alpha=1\): scalar blocks with \(\alpha=1,\kappa=\kappa_0>0\) give \(C_B=1+r\kappa/(1-\kappa)\to\infty\) as margin \(\to0\).

---

## 3. Tower summability, exact thresholds, and certified products (`PROVED`)

Let \(n_j=2^j n_0\), \(\Gamma_k=\prod_{j=0}^{k-1}C_{B,j}\). Use \(\log(1+x)\le x\) and the exact scalar frontier to get both upper bounds and divergent lower-bound towers.

**(a) Mixed/fixed margin \(m>0\).** With (0.1) for standard exponents \(p_0=q=1\):
\[
\log\Gamma_k\le\sum_{j\ge0}\Bigl[\frac{K_0}{n_j}+\frac{uK_1}{(mn_j+c)(1-K_1/n_j)}\Bigr]
\le\sum_{j\ge0}\Bigl[\frac{K_0}{n_j}+\frac{uK_1}{m(1-K_1/n_0)n_j}\Bigr]
=\frac{2}{n_0}\Bigl(K_0+\frac{rK_1}{1-K_1/n_0}\Bigr),\quad r=u/m.
\tag{3.1}
\]
For \(c=0\), the sharper series expansion \(1/(n-K_1)=\sum_{\ell\ge0}K_1^\ell/n^{\ell+1}\) gives (0.4), valid if \(n_0>K_1\). More generally \(\beta_0\le1+K_0/n^{p_0}\), \(\kappa\le K_1/n^{q}\) (\(p_0,q>0\)) yield
\[
\log\Gamma\le \frac{K_0 n_0^{-p_0}}{1-2^{-p_0}}+\frac{rK_1 n_0^{-q}}{(1-2^{-q})(1-K_1/n_0^q)}<\infty.
\tag{3.2}
\]
If \(p_0=0\) or \(q=0\) and the scalar blocks attain the bounds with positive \(K_0\) or \(K_1\), then \(C_{B,j}-1\) is bounded below by a positive constant, so \(\Gamma_k\) diverges exponentially; thus exponents \(p_0,q>0\) are sharp for dyadic towers. On a polynomial tower \(n_j=n_0(j+1)^q\), (3.2) becomes \(\sum j^{-p_0q}\) and \(\sum j^{-qq}\), finite iff \(p_0q>1\) and \(qq>1\).

**(b) Vanishing margin \(m=0,c>0\).** With (0.2) for \(p>1\):
\[
\log\Gamma_k\le \frac{2K_0}{n_0}+\frac{uK_1}{c(1-K_1/n_0^p)(1-2^{1-p})}\,n_0^{1-p}<\infty,
\tag{3.3}
\]
which diverges as \(p\downarrow1\). At \(p=1\), exact rational scalar blocks with \(\alpha_j=u-c/n_j\), \(n_j=4^j\), \(c=u=1\) and \(C_j=2^{-j}\) give \(n_j\kappa_j\to1\), \(C_{B,j}\to2\), so \(\Gamma_k\gtrsim2^k\) (`checks.py §B3`, rows \(j=1..8\)). At \(p=2\), (0.5) provides an explicit rigorous constant; convergence is iff \(p>1\), while the bounded-\(K\) representation \(C_B\le1+K/n\) requires \(p\ge2\). Polynomial tower: sum \(n^{1-p}\sim (j+1)^{-(p-1)q}\), finite iff \(p>1+1/q\).

**(c) Exact rational sequences (`checks.py §B3`).** Rational scalar blocks with rational \(C,D\) (so no irrational entries) realize:
- \(p=1\)-like vanishing-margin family: \(n_j=4^j\), \(\alpha_j=1-1/n_j\), \(C_j=2^{-j}\), \(D_j=1/\alpha_j+C_j^2\), \(B_c=1\). Exact \(C_B^{\rm exact}\to2\), partial products diverge (\(1.75,3.39,6.73,\ldots\)).
- \(p=2\) family: same with \(C_j=4^{-j}\), exact \(n_j^2\kappa_j\to1\), \(C_B^{\rm exact}-1\sim3/(4? n_j^2)\); product converges (prefix \(\log\Gamma_{60}=0.989509<25/21=1.190476\), certified \(\varpi\ge0.152038\)).

---

## 4. Exact Schur frontier vs Gram bound (`PROVED`/`COUNTEREXAMPLE`)

Write \(T-A_0/u\) with \(A_0:=T_A=P_v\). For \(u>\alpha\) and \(C_B>0\), Schur complement gives
\[
T-\frac{T_B}{C_B}-\frac{T_A}{u}\succeq0
\iff C_B\ge C_B^{\rm Schur}(u):=\lambda_{\max}\!\bigl(B_c^{1/2}S_u^{-1}B_c^{1/2}\bigr),
\quad S_u:=A-C(D-I/u)^{-1}C^*,
\]
which is (0.6) in factored form. Put \(Q=T^{-1/2}T_AT^{-1/2}\ge0\), \(\|Q\|=\alpha\). Then
\[
T^{-1/2}(T-T_A/u)^{-1}T^{-1/2}=(I-Q/u)^{-1}=I+\sum_{k\ge1}Q^k/u^k,
\]
and \((I-Q/u)^{-1}\preceq I+Q/(u-\alpha)\) (spectral calculus; equality at eigenvalue \(\lambda\in[0,\alpha]\) iff \(\lambda\in\{0,\alpha\}\)). Sandwiching with \(T_B^{1/2}T^{-1/2}\) gives
\[
C_B^{\rm Schur}(u)\le \|T_B^{1/2}T^{-1}T_B^{1/2}\|+\frac1{u-\alpha}\|T_B^{1/2}T^{-1}T_AT^{-1}T_B^{1/2}\|
=\beta+\frac{\delta^2}{u-\alpha}.
\]
Equality in the scalar case because \(H_v=\mathbb R\) makes \(Q\) rank-one with eigenvalue \(\alpha\).

**Rational strict witness.** Take \(T=\begin{pmatrix}1&1/2&1/2\\1/2&1&0\\1/2&0&4\end{pmatrix}\), \(B_c=1\), \(u=2\). Exact rational elimination gives \(T\succ0\), \(S= A-c^TD^{-1}c=1-(\frac12,\frac12)\begin{pmatrix}1&0\\0&1/4\end{pmatrix}(\frac12,\frac12)^T=1-\frac{5}{16}=\frac{11}{16}\), \(\beta=16/11\), \(\delta^2=(\frac12,\frac12)D^{-2}(\frac12,\frac12)^T/S^2=68/121\), \(C_B^{\rm Schur}=7/3\), and exact rational brackets for \(\alpha\) give \(\beta+\delta^2/(2-\alpha)>2.3482>7/3\). `checks.py §A6` certifies \(T-T_B/(7/3)-T_A/2\succeq0\) and strict failure below \(7/3\) via exact Sylvester tests. Thus the Gram bound is sufficient but not exact for non-scalar blocks; universal worst-case constants like (0.1)-(0.2) are still sharp because scalar blocks attain them.

---

## 5. Consumer-ready theorem statements, constants, and dependency DAG (B2)

### 5.1 Theorem package for downstream consumers

**Theorem A (SDPI one-step closures, `PROVED` abstract - no Wilson claim).** For any Hilbert blocks as in §1 and any dyadic step \(n'=2n\):
- (A1) If \(\alpha\le u-m-c/n\), \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n\), \(m>0,c\ge0,n>K_1\), then \(S(n',n;u,C_B^{\rm mix}(n))\) holds with \(C_B^{\rm mix}\) from (0.1).
- (A2) If \(\alpha\le u-c/n\), \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n^p\), \(c>0,p>1,n^p>K_1\), then \(S(n',n;u,C_B^{\rm van}(n;p))\) holds with (0.2).
- (A3) Under (A1) with \(p_0=q=1\) along \(n_j=2^j n_0\), \(\prod_{j=0}^{k-1}C_{B,j}\le\exp(\Gamma_{\rm bd})\) with \(\Gamma_{\rm bd}=\frac{2(K_0+rK_1)}{n_0}+\frac{4rK_1^2}{3n_0(n_0-K_1)}\), \(r=u/m\), \(n_0>K_1\) (or (3.1) for \(c>0\)).
- (A4) Under (A2) with \(p=2\), \(\prod_{j=0}^{k-1}C_{B,j}\le\exp(\Gamma_{\rm bd}^{\rm van})\) with \(\Gamma_{\rm bd}^{\rm van}=\frac{2(K_0+uK_1/c)}{n_0}+\frac{8uK_1^2}{7c n_0(n_0^2-K_1)}\), \(n_0^2>K_1\); for general \(p>1\) use (3.3).

**Theorem B (Cor. 102 consumer, `PROVED-CONDITIONAL` on standard One Cube quotes).** Suppose on a tower \(n_j=2^j n_0\), \(\ell=n_0a_0\):
1. (H1) coarse \(BP(n_0,\varpi_0)\) holds on the coarsest block-variable law (for diagonal SU(2) tori, `QUOTE` Cor. 166 gives \(\varpi_0=1/2\) inside its stated strong-coupling window \(k\ge12,\beta_k\le k+2,L_{0,k}\) in range);
2. (H2)\(_j\) for every level \(j=1..k\) the single-step \(S(n_j,n_{j-1};C_{A,j},C_{B,j})\) holds on the intermediate law \(\mu^{(j)}_{k,L}\) with \(C_{A,j}\le C_A\) and \(\prod_{i=j}^kC_{B,i}\le\Gamma\).

Then `QUOTE` v7 Cor. 102 gives \(BP(n_k,\varpi)\) with
\[
\varpi=\frac{\min(\varpi_0,1/C_A)}{\Gamma}.
\tag{5.1}
\]
With the repaired Theorem A′/B2 package (diagonal Def.-44 limit + nontriviality + bounded \(Z\)/AC regularity; separate open inputs), the continuum gap constants are
\[
m_*^{\rm Cor102}=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell},\qquad
\frac{m_*^{\rm imp}}{m_*^{\rm Cor102}}=\frac{625}{256}=2.44140625 .
\tag{5.2}
\]
Instantiation:
- Using (A1)/(A3), set \(C_A=u\) and \(\Gamma=\exp(\Gamma_{\rm bd})\); then \(\varpi\ge\min(1/2,1/u)\exp(-\Gamma_{\rm bd})\).
- Using (A2)/(A4) at \(u=1\), \(C_A=1\) (so \(\min(1/2,1/C_A)=1/2\)): \(\varpi\ge\frac12\exp(-\Gamma_{\rm bd}^{\rm van})\).
- No `actual Wilson` instantiation is proved: hypotheses (H2)\(_j\) on intermediate non-Wilson laws, uniform constants, and all-tori (H1) / Def.44 package are `OPEN`.

### 5.2 Public dependency DAG (consumer mapping; no circularity)

| Edge | Source node | Target node | Status |
|---|---|---|---|
| E1 | Abstract block positivity + report \(\delta^2\le\alpha\beta\kappa\) | Theorems A1-A4 (rational/algebraic core) | `PROVED` (abstract; scalar core formalizable) |
| E2 | (A1)-(A4) + Wilson/intermediate hypotheses \(\alpha_j,\beta_{0,j},\kappa_j\) bounds `(M1)-(M4)` | diagonal `(H2)_diag` with \(C_{A,j}\le u\), \(\Gamma\le e^{\Gamma_{\rm bd}}\) | `PROVED-CONDITIONAL`; `(M1)-(M4)` `OPEN` |
| E3 | `(H2)_diag` + `(H1)` (Cor. 166 diagonal window or GS2-W all-tori) | diagonal \(BP(n_k,\varpi)\), formula (5.1) | `QUOTE` v7 Cor. 102 (`PROVED-CONDITIONAL` here) |
| E4 | diagonal \(BP(n_k,\varpi)\) + Def.-44 diagonal limit + nontriviality + \(Z\)/AC regularity | continuum spectral gap \(m_*\ge m_*^{\rm imp}\) (5.2) | `PROVED-CONDITIONAL` (repaired Thm A′/B2; separate inputs `OPEN`) |
| E5 | mass-gap route existence/UV: Balaban/Smith exact shooting, `(I1),(I2)`, `E`/FVC, \(c_2^\infty=B_L\), L10/`(SI+)`, OPE/Ward/reconstruction | mass-gap conclusion via mass-gap route | **No arrow to/from E1-E4**; mass-gap route independent of mass-gap routeI in current graph; neither consumes SDPI constants |
| E6 | `YM.report.SDPIGram` / `report.SDPIGramUpgrades` (Lean Rat core) | formalized scalar conditional Gram closure | `PROVED` in Lean for old report constants (`K0+2K1+4uK1/m`); statement-fidelity note: sharp (A1)/(A2) are **not yet formalized**; no Wilson fact is an axiom |
| E7 | Toy/model-class blocks (scalar, 3×3/4×4 rational) | abstract operator inequalities and strict-Schur witness | `PROVED`/`COUNTEREXAMPLE` in model class only; **not** actual Wilson estimates |

**No-circularity audit.** (i) E1/E2 use only abstract Hilbert-space positivity and the hypotheses `(M1)-(M4)`; they do not assume `(H2)`, `(H1)`, or mass-gap route statements. (ii) E3 is a one-way consumer of unitary/cube Poincaré estimates; it does not prove or assume its own conclusion. (iii) E4 consumes a **diagonal limit/existence** package that is not produced by Cor. 102; SDPI alone never yields existence/UV/OPE. (iv) Existence/UV/OPE/reconstruction chains (C16-C19) are independent of SDPI constants; no existence theorem is used as an input to A1-A4, and no OPE/Ward input enters Cor. 102. (v) Actual Wilson status remains `OPEN`; all finite-block/scalar calculations are abstract or model-class, never labeled as actual 4D SU(2) Wilson bounds.

**Lean consumer note.** Existing `SDPIGram.conditional_gram_closure` proves the old lossy scalar closure with constants \(C_B^{\rm lean}=1+[K_0+(2+4u/m)K_1]/n\); `SDPIGramUpgrades.gramPSD_iff_gramCB` gives exact scalar threshold \(\beta+\delta^2/(C_A-\alpha)\). For statement fidelity, report formalization should add the rational scalar theorems corresponding to (A1) with \((1+K_0/n)(1+uK_1/((mn+c)(1-K_1/n)))\) and (A2), not replace them by the old constant; all are `Rat` identities/inequalities requiring no extra axioms. We did not edit Lean files here (owned by F1/report).

---

## 6. Checks, files, reproducibility

- `checks.py` - pure Python 3 stdlib, deterministic `Fraction` only; `checks.log` = **1243 PASS / 0 FAIL**:
  - `§A1` scalar identities \(\delta^2=\alpha\beta\kappa\), Gram=Schur frontier, fail below;
  - `§A2` exact no-margin extremizer \(A=1,C=1,D=3,B_c=2\), \(C_B^{**}=4\);
  - `§A3` exact \(p=2\) algebra identity for \(n(C_B^{\rm van}-1)\);
  - `§A4-A5` 120 random rational scalar blocks each for mixed and vanishing closures, exact PSD Gram checks;
  - `§A6` exact rational 3×3 strict Schur-vs-Gram witness, exact Sylvester certificates;
  - `§A7` arbitrary rational 4×4 blocks for mixed and vanishing closures with exact bisection brackets for \(\alpha,\beta_0,\kappa\) and exact PD of \(T-T_B/C_B-T_A/u\);
  - `§B1-B4` exact finite products, rigorous \(\Gamma\) bounds, divergent \(p=1\) rational block tower, convergent \(p=2\) tower, polynomial harmonic/quadratic sums;
  - `§C` Cor.102 constants \(625/256\) and certified rational `exp` bracket for \(\frac12e^{-4/3}\).
- `REPORT.md` - this report (consumer-ready statements and DAG in §5).

Run: `cd the working archive && python3 checks.py`.

---

## 7. Labels and OPEN items

- `PROVED`: mixed closure (0.1), vanishing closure (0.2)-(0.3), sharpness scalar extremizers, summability thresholds and log bounds (0.4)-(0.5), Schur-vs-Gram equality/strictness theorem and rational witness.
- `PROVED-CONDITIONAL`: Theorem B (Cor.102 packaging (5.1)-(5.2) under `QUOTE` One Cube plus `(H1)`,`(H2)_diag`, limit/regularity inputs).
- `COUNTEREXAMPLE`: non-scalar Gram strictness (abstract Hilbert/model class); divergent scalar towers at critical exponents; report `n0*` sentence (`ERRATUM`).
- `QUOTE`: report sharp block lemma and fixed-margin closure; v7 Cor.102/Cor.166/Thm 66 constants; report Gram lemma; report independent erratum confirmation and replication.
- `OPEN`: actual 4D SU(2) Wilson all-\(f\) bounds `(M1)` \(\beta_0\le1+K_0/n\), `(M2)` \(\kappa\le K_1/n\) (or \(\alpha\le1-c/n\) with \(\kappa\le K_1/n^2\)), intermediate-law uniformity `(M4)`, all-tori `(H1)`/GS2-W, Def.-44 diagonal limit/nontriviality and \(Z\)/AC regularity; no a Clay-level result/a candidate result actual-Wilson or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
