# NOGO_THEOREM - Three rigorous no-go / separation theorems for the Yang-Mills campaign

**Companion files:** `nogo_checks.py` (pure Python stdlib), `nogo_output.txt` (reproducible output).

**Status labels (used strictly).**
- `QUOTE` - verbatim or explicitly marked paraphrase from a named shared source; locator given.
- `PROVED` - complete mathematical argument in this file.
- `PROVED-CONDITIONAL` - proved here from explicitly named hypotheses/constants.
- `COUNTEREXAMPLE` - explicit family/model satisfying the stated hypotheses and violating the proposed conclusion.
- `CONJECTURE` - explicitly flagged guess.
- `OPEN` - unproved in 4D SU(2) Yang-Mills.
- `NUMERICAL (TOY)` - finite numerical check of an explicit formula/family; never an estimate for 4D SU(2) Yang-Mills.

**Scope statement.** Nothing below is a new theorem about 4D SU(2) Yang-Mills. Theorems A, B, C are theorems about (A) the composition of the two named specifications R1-L1 and R4, (B) the logical strength of single-torus/single-link bounds relative to the estimate E, and (C) the logical strength of reflection positivity/Gaussian domination relative to E. All 4D gauge content remains `OPEN`.

---

## 0. Executive summary

We prove three separation/no-go theorems, each of which closes or narrows a named route in the campaign.

1. **Theorem A - R1-L1 → R4 non-composability with explicit constants (`PROVED-CONDITIONAL`).**
   Under the R1-L1 hypotheses `(H1)-(H3)` and `(C1)-(C3)` and an explicit norm-embedding hypothesis `(N1)-(N2)` into the R4 landing norm, we prove the necessary inequality
   \[
   \bigl(4(X_*-\tfrac32 A)-\beta_{\rm sc}\bigr)_+\,s_W
   \;\le\;
   \eta_*+C_{\rm emb}\,r_0
   \Bigl(\frac{X_*}{X_*-\tfrac32 A}\Bigr)^{q}
   \qquad (\text{Theorem A1}),
   \]
   where \(A=\frac{11\log L}{12\pi^2}\), \(B=\frac{17\log L}{48\pi^4}\), \(s_W=\|S_W\|_{\mathcal L}>0\), \(C_{\rm emb}\) is the \(\mathcal E\to\mathcal L\) embedding constant, \(r_0\) is the R1 small-remainder radius, and \(\eta_*\) is the R4 landing radius. If it fails, **no exit state of R1-L1 can lie in the R4 landing class** (Corollary A2 gives a clean form when \(X_*\ge 3A\)). Corollary A3 squeezes \(X_*\) into an explicit window, gives an explicit upper bound on \(C_x\), and shows that direct landing requires absurdly tiny constants: e.g. at \(X_*=1\), \(L=2\), \(\beta_{\rm sc}=0.348\), \(s_W=C_{\rm emb}=1\), no exit lands whenever \(\eta_*+4r_0<3.2657\); even optimally \(C_x\le 6.22\times10^{-4}\) (\(L=2\)) and the no-undershoot bound is \(C_x\le 2.44\times10^{-5}\). If \(Q>0\), requiring the whole R1 tube at the landing scale to lie in R4 gives \(Q\le (1-\rho)\eta_*(\beta_{\rm sc}/4)^q/(3C_{\rm emb})\) (Corollary A4). This formalises mismatches M1-M3 of `LANDING_SPEC` and kills the direct-composition architecture without an intermediate crossover/norm-bridge theorem.

2. **Theorem B - E does not follow from any single-torus or single-link bound (`PROVED` / `COUNTEREXAMPLE`).**
   (B1) Using Smith's exact telescoping identity \(D_N=\sum_{i=0}^3 2^{3-i}b_i(n)\) we give an explicit family of four positive trace-class transfer operators with \(b_j(n)=0\) on any chosen single torus \(j\) while \(D_N\ge 6.86\gg 2/137\) (indeed diverging with the family parameter). Hence no purely spectral/single-torus bound can imply E without a new inter-torus comparison.
   (B2) We give an explicit Curie-Weiss Gibbs family on \(N\) spins: every single-site conditional density lies in \([1-\tanh\beta,1+\tanh\beta]\) uniformly in \(N\) and configuration (with \(\beta=0.04\), \(\tanh\beta<0.04\)), yet the heat-bath spectral gap is \(\le 6/(5N)\to0\) and the 16-fold volume-doubling defect converges to \(15c(\beta)=0.15152>2/137\) (Theorem B2). A gauge-invariant version of the same separation for `BP` is quoted from One Cube Prop. 133(ii) as recorded in `H1_PROBE` (`QUOTE`). Thus single-link local conditional bounds cannot substitute for a collective decay/summability input.

3. **Theorem C - Reflection positivity/Gaussian domination alone cannot give E (`PROVED`).**
   For the reflection-positive Gaussian free scalar field of mass \(m>0\) on the \(L^4\) lattice torus, we prove the exact factorization and zero-mode asymptotic
   \[
   D_{L,m}=16\log Z_{L,m}-\log Z_{2L,m}
   =15\log\frac1m+D_0^{\mathrm{excl}}(L)+o(1)\qquad(m\downarrow0),
   \]
   so \(\lim_{m\downarrow0}D_{L,m}=+\infty\) for every fixed box \(L\ge2\) (Theorem C1); the excited trace at fixed time \(n\) diverges as \(1/(nm)\) (Corollary C2); and the massless limit has zero gap (Corollary C3). Every model in the family is reflection-positive and Gaussian (so all Gaussian/chessboard domination inequalities hold). Therefore no argument whose hypotheses are only reflection positivity, Gaussian domination/chessboard and free Gaussian structure can prove E or even a uniform mass gap/thermal trace; any proof must use genuinely non-Gaussian/nonabelian input. This gives full details behind `E_ROUTES` barrier B5.

**What is NOT claimed.** Theorems A-C do not prove any statement about the actual 4D SU(2) RG map. In particular, Theorem A is conditional on the norm embedding `(N1)-(N2)` and on the constants \(r_0,\eta_*,C_{\rm emb},s_W\); if those constants were astronomically small, direct landing would not be logically excluded, only squeezed to the explicit inequalities stated. The 4D gauge-theoretic hypotheses `(H1)-(H5)`, the crossover, and E remain `OPEN`.

---

## 1. Setting and quoted inputs

### 1.1 R1-L1 exit law (`QUOTE` from `RG_LEMMA_SPEC`)

With \(G=SU(2)\), \(A(U)=4xS_W(U)+R(U)\), \(x=1/g^2\), \(S_W=\sum_p(1-\frac12\operatorname{Re}\operatorname{Tr}U_p)\), the constants of the two-loop flow are
\[
A:=2\beta_0\log L=\frac{11\log L}{12\pi^2},\qquad
B:=2\beta_1\log L=\frac{17\log L}{48\pi^4},\qquad
\beta_0=\frac{11}{24\pi^2},\quad \beta_1=\frac{17}{96\pi^4},
\tag{1.1}
\]
(`RG_LEMMA_SPEC` (1.3),(1.5)). Hence \(B/A=17/(44\pi^2)=0.03914682095\ldots\).

The hypotheses `(H1)-(H3)` and conditions `(C1)-(C3)` of `RG_LEMMA_SPEC` §2-§3 are:
\[
x'=x-A-\frac{B}{x}+e,\qquad
|e|\le C_x\bigl(x^{-p}+x^{-2}\|R\|+x^{-3}\|R\|^2\bigr),\quad p\ge2,
\tag{H2}
\]
\[
R'=\mathcal L_x R+\Phi(x,R),\quad
\|\mathcal L_x\|\le\rho<1,\quad
\|\Phi(x,R)\|\le Qx^{-q}+\kappa x^{-2}\|R\|+C_2x^{-2}\|R\|^2,\quad q\in[0,2],
\tag{H3}
\]
\[
\eta:=\frac{3Q}{1-\rho},\qquad
I_*=\{(x,R):x\ge X_*,\ \|R\|_{\mathcal E}\le\eta x^{-q}\},
\tag{1.2}
\]
with \(X_*\ge X_0\) chosen so that
\[
\text{(C1)}\ \eta X_*^{-q}\le r_0,\qquad
\text{(C2)}\ \frac{B}{X_*}+C_x\bigl(X_*^{-p}+\eta X_*^{-(q+2)}+\eta^2 X_*^{-(2q+3)}\bigr)\le\frac A2,
\tag{1.3}
\]
\[
\text{(C3)}\ \kappa\eta X_*^{-2}+C_2\eta^2 X_*^{-(q+2)}\le 2Q.
\tag{1.4}
\]
(If \(Q=0\), `RG_LEMMA_SPEC` §3 chooses any \(\eta>0\) satisfying the contraction and keeps (C1),(C2); the argument below only uses (C1),(C2).)

`QUOTE` (`RG_LEMMA_SPEC` Lemma 1, Theorem 2): for any orbit starting in \(I_*\) with \(x_0\ge X_*\), with stopping time \(\tau:=\inf\{k\ge0:x_k<X_*\}\), one has
\[
x_\tau<X_*,\qquad x_\tau>X_*-\tfrac32 A,\qquad
\|R_\tau\|_{\mathcal E}\le\eta\,x_\tau^{-q}.
\tag{1.5}
\]
(Indeed every pre-exit step has \(x_{k+1}\in[x_k-\frac32A,x_k-\frac12A]\); the exit step is a boundary-layer step.)

Immediate arithmetic consequence of (C2) (used repeatedly):
\[
X_*\ge \frac{2B}{A}=\frac{17}{44\pi^2}=:X_{\min}=0.0782936419\ldots,
\tag{1.6}
\]
because all \(C_x\)-terms are nonnegative.

### 1.2 R4 landing class (`QUOTE` from `LANDING_SPEC`)

`LANDING_SPEC` §2.0-§2.3 (Criterion C, the pinned R4-L1 criterion) defines, for \(a>0,\theta\in(0,1)\),
\[
\mathcal K_{\rm land}(a,\theta)
=\bigcup_{\beta_*\in[0,\beta_{\rm sc}(a)]}
\Bigl\{A=\beta_*S_W+W:\ W\ \text{gauge-/time-reflection symmetric},\
\|w^W\|_a\le \theta a/2\Bigr\},
\tag{1.7}
\]
where a sufficient condition is the weighted local action norm
\(\|W\|_{a,\infty}:=\sup_x\sum_{X\ni x}\|W_X\|_\infty e^{a|X|}\le\eta_*(a,\theta)\)
(`LANDING_SPEC` (2.4)). For \(SU(2)\), the strong-coupling reference windows quoted in `LANDING_SPEC` §2.3(C1) are: SZZ \(\beta_W<N^2/48=1/12\), One Cube single-link forest gauge \(<1/3\), One Cube plaquette blocks \(\le 0.348\), BP Cor. 74 \(|\beta_W|<2/9\). In particular we take \(\beta_{\rm sc}\le\beta_{\rm sc}^{\max}:=0.348\) below; smaller windows only strengthen the bounds.

We use only the following necessary condition satisfied by \(\mathcal K_{\rm land}\): there is a norm \(\|\cdot\|_{\mathcal L}\) (for Criterion C, \(\|\cdot\|_{a,\infty}\) with threshold \(\eta_*=\eta_*(a,\theta)\)) such that
\[
A\in\mathcal K_{\rm land}\quad\Longrightarrow\quad
\exists\,\beta_*\in[0,\beta_{\rm sc}]\ \text{with}\ \|A-\beta_*S_W\|_{\mathcal L}\le\eta_*.
\tag{1.8}
\]
In addition we assume:

- **(N1) norm embedding.** There is \(C_{\rm emb}<\infty\) such that \(\|R\|_{\mathcal L}\le C_{\rm emb}\|R\|_{\mathcal E}\) for all \(R\) in the R1 tube (on the exit torus; uniformly in torus side if a volume-uniform statement is desired).
- **(N2) Wilson norm.** \(s_W:=\|S_W\|_{\mathcal L}>0\).

Both are explicit substantive assumptions: `LANDING_SPEC` M2 records that no embedding \(\mathcal E\hookrightarrow\|\cdot\|_{a,\infty}\) is currently proved for a Balaban-type \(\mathcal E\); Theorem A shows exactly what such an embedding would have to deliver.

### 1.3 Estimate E and its deterministic consequences (`QUOTE` from `E_ROUTES`)

Smith's defect and estimate E are (`E_ROUTES` §0):
\[
D_N(h;S):=16\log Z_N(S)-\log Z_N(2S),
\tag{1.9}
\]
\[
\exists\,\ell_0\in2M_{\rm B}\mathbb N,\ \exists K\ge1:\quad
D_N(h;\ell_0)\le \frac{2}{137}\quad\forall N\ge K.
\tag{E}
\]
Two deterministic facts from `E_ROUTES` §2.1 (re-checked there, `PROVED`):

- **Telescoping identity.** On the four transverse tori \(T_i=(2S)^i\times S^{3-i}\),
  \[
  D_N(h;S)=\sum_{i=0}^3 2^{3-i}b_i(n),\qquad
  b_i(n):=2\log(1+\vartheta_i(n))-\log(1+\vartheta_i(2n)),
  \tag{1.10}
  \]
  with \(n=S/a_N\) and \(\vartheta_i(n)=\operatorname{Tr}(A_i)-1\ge0\). For positive trace-class \(A_i\) with simple top eigenvalue \(1\), \(0\le\vartheta_i(2n)\le\vartheta_i(n)^2\), hence \(b_i(n)\ge0\).
- **E ⇒ uniform gap + thermal trace.** `E_ROUTES` Prop. 10.76 / Lemma 10.80: E implies a cutoff-uniform gap and thermal trace bound on the four transverse tori (and hence Hypothesis 10.16 via the proved consumer). Also E gives the trace bounds \(\vartheta_i(n)\le \exp(D_N/2^{3-i})-1\), in particular \(\vartheta^{(0)}_N(\ell_0/a_N)\le e^{1/548}-1=0.0018265\ldots\).

Finally `QUOTE` (`E_ROUTES` §3.4(b), barrier B5): “Reflection positivity and chessboard give Cauchy-Schwarz/product inequalities and Gaussian domination; they are compatible with massless free fields (and with abelian Coulomb phases). Any argument using only these positivity properties would also apply to a massless Gaussian model, so it cannot produce a positive spectral gap at weak coupling without an extra nonabelian input.” `CROSSOVER_DOSSIER` records (Guth 1980; Fröhlich-Spencer 1982) that 4D compact U(1) has a massless Coulomb phase at weak coupling. Theorems C below supplies the missing quantitative details for the free-field part.

---

## 2. Theorem A - R1-L1 → R4 non-composability

### 2.1 The main separation theorem

> **Theorem A1 (Exit-landing separation criterion).** `PROVED-CONDITIONAL`
> Assume `(H1)-(H3)`, `(C1)-(C3)` with constants \(A,B,p,q,C_x,\rho,Q,\kappa,C_2,r_0,X_*,\eta\) as in §1.1, and let the R4 landing class satisfy (1.8) in a norm \(\mathcal L\) obeying (N1)-(N2). Let \((x_\tau,R_\tau)\) be the exit state (1.5) of any R1-L1 orbit. If \(A_\tau:=4x_\tau S_W+R_\tau\in\mathcal K_{\rm land}\), then necessarily
> \[
> \bigl(4x_\tau-\beta_{\rm sc}\bigr)_+\,s_W
> \;\le\;
> \eta_*+C_{\rm emb}\,\eta\,x_\tau^{-q}.
> \tag{A1}
> \]
> Consequently, if \(X_*>\frac32A\) and
> \[
> \bigl(4(X_*-\tfrac32A)-\beta_{\rm sc}\bigr)_+\,s_W
> \;>\;
> \eta_*+C_{\rm emb}\,r_0
> \Bigl(\frac{X_*}{X_*-\tfrac32A}\Bigr)^{q},
> \tag{A2}
> \]
> then **no exit state of R1-L1 can belong to \(\mathcal K_{\rm land}\)** for any constants compatible with `(C1)-(C3)`.

**Proof.** Suppose \(A_\tau\in\mathcal K_{\rm land}\). By (1.8) there is \(\beta_*\in[0,\beta_{\rm sc}]\) with \(\|A_\tau-\beta_*S_W\|_{\mathcal L}\le\eta_*\). Since \(A_\tau-\beta_*S_W=(4x_\tau-\beta_*)S_W+R_\tau\),
\[
\|(4x_\tau-\beta_*)S_W\|_{\mathcal L}
\le \eta_*+\|R_\tau\|_{\mathcal L}
\le \eta_*+C_{\rm emb}\|R_\tau\|_{\mathcal E}
\le \eta_*+C_{\rm emb}\,\eta\,x_\tau^{-q},
\]
using (N1), (1.5), and `(H3)`/Lemma 1 of R1-L1. The left side equals \(|4x_\tau-\beta_*|\,s_W\) by (N2). Because \(\beta_*\le\beta_{\rm sc}\),
\(|4x_\tau-\beta_*|\ge (4x_\tau-\beta_{\rm sc})_+\), which gives (A1).

Now (1.5) gives \(x_\tau>X_*-\frac32A>0\), so for \(q\ge0\), \(x_\tau^{-q}<(X_*-\frac32A)^{-q}\). By (C1), \(\eta\le r_0 X_*^q\). Hence the right side of (A1) is less than
\[
\eta_*+C_{\rm emb}\,r_0 X_*^q (X_*-\tfrac32A)^{-q}
=\eta_*+C_{\rm emb}\,r_0\Bigl(\frac{X_*}{X_*-\frac32A}\Bigr)^q,
\]
while the left side of (A1) is at least \(\bigl(4(X_*-\frac32A)-\beta_{\rm sc}\bigr)_+s_W\). Thus (A2) contradicts (A1). \(\square\)

*Remark A1a (role of each constant).* If \(s_W\to\infty\) in the chosen normalization, (A2) becomes easier to satisfy (the Wilson line cannot hide inside the landing ball); if \(C_{\rm emb}r_0\) or \(\eta_*\) is huge, (A2) fails and landing is not excluded. Thus Theorem A1 is a quantitative compatibility condition between the **exit coupling** \(4x_\tau\approx4X_*\), the **R1 small-field radius** \(r_0\), the **embedding constant** \(C_{\rm emb}\), and the **R4 landing radius** \(\eta_*\). It does not by itself assert that the actual gauge-theory constants violate (A2); it converts “R1→R4 composes” into an explicit inequality.

### 2.2 Clean corollaries with explicit numbers

> **Corollary A2 (clean criterion when \(X_*\ge 3A\)).** `PROVED-CONDITIONAL`
> In the setting of Theorem A1, assume \(X_*\ge 3A\). Then \((X_*/(X_*-\frac32A))^q\le 2^q\le4\) (since \(q\le2\)), so if
> \[
> 4(X_*-\tfrac32A)-\beta_{\rm sc}
> \;>\;
> \frac{\eta_*+4C_{\rm emb}r_0}{s_W},
> \tag{A3}
> \]
> no exit can land in \(\mathcal K_{\rm land}\).

**Proof.** \(X_*\ge3A\Rightarrow X_*-\frac32A\ge\frac12X_*\Rightarrow X_*/(X_*-\frac32A)\le2\); insert in (A2). \(\square\)

With the largest audited SU(2) strong-coupling window \(\beta_{\rm sc}=0.348\) (and \(s_W=C_{\rm emb}=1\)), (A3) reads
\[
4\Bigl(X_*-\frac32A\Bigr)-0.348> \eta_*+4r_0.
\tag{A4}
\]
**Numerical values** (`NUMERICAL`, exact formulas from `nogo_checks.py`):

| \(L\) | \(A(L)\) | \(\frac32A(L)\) | \(4(X_*-\frac32A)-\beta_{\rm sc}\) at \(X_*=1\) | at \(X_*=2\) |
|---:|---:|---:|---:|---:|
| 2 | 0.0643779517 | 0.0965669276 | 3.265732 | 7.265732 |
| 3 | 0.1020366393 | 0.1530549590 | 3.039780 | 7.039780 |

So for \(L=2,\ X_*=1,\ \beta_{\rm sc}=0.348,\ s_W=C_{\rm emb}=1\), no exit lands whenever \(\eta_*+4r_0<3.2657\) - a very weak requirement on the R4 radius and R1 small-field radius (e.g. \(r_0\le0.5\), \(\eta_*\le0.1\) suffices). For \(X_*=2\) it suffices that \(\eta_*+4r_0<7.266\). For \(\beta_{\rm sc}=1/12\), the same numbers are \(3.5304\) and \(7.5304\).

> **Corollary A3 (window squeeze and explicit \(C_x\) bound).** `PROVED-CONDITIONAL`
> In the setting of Theorem A1, suppose an exit does land and let
> \(R_*:=(\eta_*+4C_{\rm emb}r_0)/s_W\). Then (whether or not \(X_*\ge3A\))
> \[
> X_*\le X_{\max}:=\max\Bigl\{3A,\ \frac{\beta_{\rm sc}}4+\frac32A+\frac{R_*}{4}\Bigr\}.
> \tag{A5}
> \]
> Consequently, with \(X_{\min}=2B/A\), a necessary condition for landing is \(X_{\min}\le X_{\max}\) and
> \[
> C_x\;\le\; X_{\max}^{\,p}\Bigl(\frac A2-\frac{B}{X_{\max}}\Bigr).
> \tag{A6}
> \]
> In particular, if \(Q>0\) and \(\eta=3Q/(1-\rho)\), and if a coupling \(x\le\beta_{\rm sc}/4\) is available (i.e. \(X_*\le\beta_{\rm sc}/4\)), requiring the **whole R1 tube ball at that coupling** to lie in \(\mathcal K_{\rm land}\) forces
> \[
> Q\;\le\;\frac{(1-\rho)\,\eta_*}{3C_{\rm emb}}\Bigl(\frac{\beta_{\rm sc}}4\Bigr)^{q}.
> \tag{A7}
> \]

**Proof.** If \(X_*<3A\), (A5) is trivial. If \(X_*\ge3A\), (A1) and the bound \((X_*/(X_*-\frac32A))^q\le4\) give
\(4(X_*-\frac32A)-\beta_{\rm sc}\le R_*\), hence \(X_*\le \beta_{\rm sc}/4+\frac32A+R_*/4\le X_{\max}\). For (A6), (C2) implies \(C_x X_*^{-p}\le C_x[\cdots]\le A/2-B/X_*\). Since \(X_*\le X_{\max}\) and \(p>0\), \(C_x X_{\max}^{-p}\le C_x X_*^{-p}\le A/2-B/X_*\le A/2-B/X_{\max}\). Multiply by \(X_{\max}^p\). For (A7): for any \(x\le\beta_{\rm sc}/4\), the tube contains \(R\) with \(\|R\|_{\mathcal E}=\eta x^{-q}\); landing requires \(\|R\|_{\mathcal L}\le\eta_*\) (as \(4x\le\beta_{\rm sc}\) and \(R\) can be the whole action perturbation), so \(C_{\rm emb}\eta x^{-q}\le\eta_*\). Since \(x^{-q}\ge(\beta_{\rm sc}/4)^{-q}\), \(C_{\rm emb}\eta(\beta_{\rm sc}/4)^{-q}\le\eta_*\); substitute \(\eta=3Q/(1-\rho)\). \(\square\)

**Numerical consequence of (A6) (optimistic, \(R_*=0\) algebraically means replacing \(X_{\max}\) by \(\max(3A,\beta_{\rm sc}/4+\frac32A)\)):** with \(p=2\), \(\beta_{\rm sc}=0.348\), \(s_W=C_{\rm emb}=1\), the **most favorable** bounds are
\[
\begin{array}{c|cccc}
L & 2 & 3 & 4 & 5\\\hline
X_{\max}^{\rm opt} & 0.1931339 & 0.3061100 & 0.3862677 & 0.4484430\\
C_x^{\rm upper} & 7.139\times10^{-4} & 3.558\times10^{-3} & 7.658\times10^{-3} & 1.241\times10^{-2}
\end{array}
\]
(computed by (A6); include \(R_*>0\) only increases these numbers). If one also forbids exit undershoot below \(X_*\), i.e. requires \(X_*\le\beta_{\rm sc}/4=0.087\), then (A6) reproduces the sharper report table:
\[
C_x\le 2.438\times10^{-5}\ (L=2),\quad
3.864\times10^{-5}\ (L=3),\quad
4.876\times10^{-5}\ (L=4),\quad
5.661\times10^{-5}\ (L=5)
\quad (p=2),
\tag{A8}
\]
and for \(p=3\) multiply by \(0.087\approx 10^{-1}\). See `nogo_output.txt` §1.

*Interpretation.* Direct landing requires either (i) \(X_*\) in the tiny coupling window forced by (A5) with extremely small \(C_x\) (A6), or (ii) \(R_*\) so large that (A3) fails (huge R1 radius or huge R4 radius, neither of which is the claimed weak-coupling/small-perturbation regime). For natural \(X_*\ge1\), \(r_0\lesssim0.5\), \(\eta_*\lesssim0.1\), the separation inequality (A4) holds outright at \(L=2,3\). This is the rigorous content of the META_REVIEW red flag “R1 ↔ R4 architecture does not compose”.

*Remark A3a (what would overturn Theorem A).* Only a proof that the R1 exit remainder \(R_\tau\) is much smaller than \(\eta x_\tau^{-q}\) (not just bounded by it) or a proof that \(\mathcal E\) embeds with \(C_{\rm emb}r_0\) large enough to violate (A2) could allow direct landing; neither is in the 2026 record (`OPEN`). The one-loop generation calculation (report / report) addresses the size of \(R'\), not this inequality.

---

## 3. Theorem B - E does not follow from single-torus or single-link bounds

### 3.1 Single-transverse-torus insufficiency

Recall the exact telescoping identity (1.10): \(D_N(h;S)=\sum_{i=0}^3 2^{3-i} b_i(n)\), with weights \(w=(8,4,2,1)\), \(n=S/a_N\), \(b_i(n)=2\log(1+\vartheta_i(n))-\log(1+\vartheta_i(2n))\ge0\), where \(A_i\) are positive trace-class transfer operators with simple top eigenvalue \(1\).

> **Theorem B1 (Single-torus separation).** `PROVED` / `COUNTEREXAMPLE`
> Fix any \(j\in\{0,1,2,3\}\), any \(n\ge1\). For \(q_0:=\frac12\) and \(M:=2^n\), let \(A_j:=|\Omega\rangle\langle\Omega|\) (rank one), and for \(i\ne j\) let \(A_i\) be the positive trace-class operator with spectrum \(\{1,\frac12,\ldots,\frac12\}\) (top eigenvalue \(1\) simple and \(M\) copies of \(\frac12\)). Then
> \[
> b_j(n)=0,\qquad
> b_i(n)=2\log 2-\log(1+2^{-n})\ \ge\ b_i(1)=2\log2-\log\frac32=0.980829\ldots
> \]
> for every \(i\ne j\), and therefore
> \[
> D=\sum_{i=0}^3 2^{3-i}b_i(n)\ \ge\ (15-w_j)\,b_i(1)\ \ge\ 7\cdot 0.980829\ldots=6.8658\ldots\ >\ \frac{2}{137}
> \]
> (more precisely \(6.8658\) for \(j=0\) and \(13.7316\) for \(j=3\)). Each \(A_i\) is realized as \(T_i=e^{-H_i}\) with \(H_i\ge0\) self-adjoint diagonal (ground energy \(0\), excited energy \(\log2\)), i.e. a positive reflection-positive finite-dimensional transfer matrix. For fixed \(j=0\), \(D\to 7\cdot 2\log2=9.704\ldots\) as \(n\to\infty\); for \(j=3\), \(D\to14\cdot2\log2=19.408\ldots\).

**Proof.** For \(A_j\) rank one, \(\operatorname{Tr}A_j^n=\operatorname{Tr}A_j^{2n}=1\), so \(b_j=0\). For \(i\ne j\), \(\operatorname{Tr}A_i^n=1+M2^{-n}=2\) and \(\operatorname{Tr}A_i^{2n}=1+M2^{-2n}=1+2^{-n}\), so \(b_i(n)=2\log2-\log(1+2^{-n})\). This increases with \(n\) to \(2\log2\), and at \(n=1\) equals \(2\log2-\log(3/2)=\log(8/3)=0.980829\). The weights sum to \(15\), so with one weight \(w_j\le8\) omitted, the sum is \(\ge(15-w_j)\log(8/3)\ge7\log(8/3)=6.8658\). The realization \(A_i=e^{-H_i}\) is immediate; \(e^{-H_i}\) is positive self-adjoint with Perron eigenvalue \(1\). \(\square\)

*Consequence.* Any proposed theorem of the form “if a bound holds on a single transverse torus \(T_j\), then E holds” is false for purely positivity/spectral reasons for every fixed bound: take \(b_j(n)=0\le C\) on all \(n\) and \(D\ge6.86>2/137\). This is the explicit family behind `E_SPECTRAL` §4.2 (“no purely spectral theorem can reduce E to one of the four tori without an additional comparison between the tori”). The missing input is an inter-torus comparison lemma (monotonicity \(b_i\le b_{i+1}\) or volume-doubling \(b_i\le2^i b_0\)); neither follows from positivity (`OPEN`), and the family here shows no spectral argument at all can supply it without extra gauge-specific structure.

*Remark B1a (not a gauge-model counterexample).* Theorem B1 is a counterexample in the class of positive trace-class transfer operators; it does not assert the existence of a 4D SU(2) Wilson model with these four \(A_i\). It proves that a single-torus implication cannot follow from the abstract telescoping identity + positivity alone. A gauge-specific inter-torus comparison remains a legitimate (unproved) route.

### 3.2 Single-link conditional bounds do not imply uniform gap or E-type defect

Define the **Curie-Weiss family** on \(N\ge2\) spins \(\sigma=(\sigma_1,\ldots,\sigma_N)\in\{\pm1\}^N\), with \(S(\sigma):=\sum_{i=1}^N\sigma_i\) and fixed \(\beta\in(0,\frac12)\):
\[
\mu_{N,\beta}(\sigma)=\frac{1}{Z_{N,\beta}}\exp\!\Bigl(\frac{\beta}{4N}S(\sigma)^2\Bigr),
\qquad
Z_{N,\beta}=\sum_{\sigma\in\{\pm1\}^N}\exp\!\Bigl(\frac{\beta}{4N}S(\sigma)^2\Bigr).
\tag{3.1}
\]
This is a mean-field (all-to-all) Gibbs measure, not a nearest-neighbor 4D gauge model; it is used only to refute implications that assume only a single-link conditional bound. All claims below are `PROVED`.

> **Theorem B2 (Single-link conditional bound separation).** `PROVED` / `COUNTEREXAMPLE`
> Fix \(\beta\in(0,\frac12)\).
> 1. *(Uniform single-site conditional bound.)* For every \(N\ge2\), every \(i\), and every \(\sigma_{-i}\), the conditional density of \(\sigma_i\) with respect to the uniform probability on \(\{\pm1\}\) is
>    \[
>    \frac{d\mu(\sigma_i=\cdot\mid\sigma_{-i})}{d\mathrm{Unif}}=1\pm\tanh\!\Bigl(\frac{\beta S_{-i}}{N}\Bigr),
>    \qquad |\tanh(\beta S_{-i}/N)|\le\tanh\beta.
>    \tag{3.2}
>    \]
>    In particular every single-site conditional is within \(1\pm\tanh\beta\) of uniform, uniformly in \(N\) and in the configuration.
> 2. *(No uniform spectral gap.)* Let \(P_N=\frac1N\sum_{i=1}^N P_i\) be the random-scan single-site heat-bath chain (reversible for \(\mu_{N,\beta}\)). Then
>    \[
>    \operatorname{gap}(P_N)\ \le\ \frac{E(S)}{E(S^2)}\ \le\ \frac{6}{5N}\ \longrightarrow\ 0.
>    \tag{3.3}
>    \]
> 3. *(E-type defect.)* With the 16-fold volume-doubling analog \(D_N:=16\log Z_{N,\beta}-\log Z_{16N,\beta}\),
>    \[
>    \lim_{N\to\infty}D_N=15c(\beta),\qquad c(\beta):=-\frac12\log(1-\beta/2)>0.
>    \tag{3.4}
>    \]
>    For \(\beta=0.04\): the single-site conditional bound is \(\epsilon=\tanh(0.04)<0.04\), \(15c(0.04)=0.151520\ldots>2/137=0.014599\ldots\). More generally \(15c(\beta)>2/137\) for all \(\beta>\beta_c\), where \(\beta_c=2(1-e^{-4/2055})=0.003889\ldots\).
> 4. *(No spatial locality.)* \(\operatorname{Cov}_\mu(\sigma_i,\sigma_j)\) is of order \(\beta/N\) for all \(i\ne j\), independent of \(|i-j|\) (all-to-all coupling).

**Proof.** (1) Given \(\sigma_{-i}\), \(S=S_{-i}+\sigma_i\), so
\[
\frac{\mu(\sigma_i=+1\mid\sigma_{-i})}{\mu(\sigma_i=-1\mid\sigma_{-i})}
=\exp\Bigl[\frac{\beta}{4N}\bigl((S_{-i}+1)^2-(S_{-i}-1)^2\bigr)\Bigr]
=e^{\beta S_{-i}/N}.
\]
Hence \(2\mu(\sigma_i=+1\mid\cdot)=1+\tanh(\beta S_{-i}/N)\), and similarly for \(-1\). Since \(|S_{-i}|\le N\), \(|\tanh(\beta S_{-i}/N)|\le\tanh\beta\).

(2) The Dirichlet form of the heat-bath chain at \(f(\sigma)=S(\sigma)\) is
\[
E(S)=\langle S,(I-P_N)S\rangle
=\frac1N\sum_{i=1}^N \mathbb E_\mu\bigl[\operatorname{Var}_i(S\mid\sigma_{-i})\bigr]
=\frac1N\sum_{i=1}^N \mathbb E_\mu\bigl[1-\tanh^2(\beta S_{-i}/N)\bigr]\ \le 1
\]
(since conditional variance of \(S=S_{-i}+\sigma_i\) is \(1-\tanh^2(\cdot)\le1\)).
For the lower bound on \(\mathbb E[S^2]\) use the Hubbard-Stratonovich representation: with \(a=\beta/(4N)\),
\[
e^{a S^2}=(4\pi a)^{-1/2}\int_{\mathbb R} e^{-t^2/(4a)+tS}\,dt,
\]
so, under \(\mu_{N,\beta}\),
\[
Z_{N,\beta}=(4\pi a)^{-1/2}\int_{\mathbb R} e^{-Nt^2/\beta}(2\cosh t)^N\,dt.
\]
Let \(\nu_N\) be the probability density proportional to \(e^{-Nt^2/\beta}(2\cosh t)^N\). Conditional on \(t\), the spins are i.i.d. with mean \(m(t)=\tanh t\), so by the law of total variance
\[
\mathbb E_\mu[S^2]\ \ge\ N\,\mathbb E_{\nu_N}\bigl[1-\tanh^2 t\bigr].
\]
Using \(\log\cosh t\le t^2/2\), the integrand \(e^{-Nt^2/\beta}(2\cosh t)^N\le 2^N e^{-N(1/\beta-\frac12)t^2}\). On \(|t|\le N^{-1/2}\), \(\log\cosh t=\frac{t^2}{2}+O(t^4)\), so the normalization integral is at least \(c\,2^N N^{-1/2}\) for \(N\ge N_0(\beta)\); hence \(\mathbb E_{\nu_N}[t^2]\le \sigma^2:=\beta/[2N(1-\beta/2)]\). Since \(|\tanh t|\le|t|\) and \(\beta\le\frac12\), \(\sigma^2\le 1/(3N)\), hence
\(\mathbb E_{\nu_N}[1-\tanh^2 t]\ge 1-1/(3N)\ge5/6\) for \(N\ge2\). Thus \(\mathbb E[S^2]\ge \frac56N\). Since \(\mathbb E[S]=0\) by symmetry, \(\operatorname{Var}(S)=\mathbb E[S^2]\), and the spectral gap of \(P_N\) is at most the Rayleigh quotient \(E(S)/\operatorname{Var}(S)\le 6/(5N)\).

(3) By the same Hubbard-Stratonovich formula,
\[
\frac{Z_{N,\beta}}{2^N}
=\frac{(4\pi a)^{-1/2}}{2^N}\int e^{-Nt^2/\beta}(2\cosh t)^Ndt
=(4\pi a)^{-1/2}\int e^{-N(t^2/\beta-\log\cosh t)}dt.
\]
Substituting \(t=u/\sqrt N\) and using \(N\log\cosh(u/\sqrt N)\to u^2/2\) with domination (e.g. \(\log\cosh t\le t^2/2\) gives an integrable Gaussian majorant for \(\beta<2\)), dominated convergence yields
\[
\frac{Z_{N,\beta}}{2^N}\longrightarrow (4\pi a_0)^{-1/2}\int e^{-u^2(1/\beta-1/2)}du
=(1-\beta/2)^{-1/2},
\]
where \(a_0=\beta/4\). Hence \(\log Z_{N,\beta}=N\log2-\frac12\log(1-\beta/2)+o(1)=N\log2+c(\beta)+o(1)\). Therefore
\[
D_N=16\log Z_{N,\beta}-\log Z_{16N,\beta}
=16(N\log2+c+o(1))-(16N\log2+c+o(1))\longrightarrow 15c(\beta).
\]
(4) follows from the same mixture representation: \(\operatorname{Cov}(\sigma_i,\sigma_j)=\operatorname{Var}_{\nu_N}(\tanh t)=O(\beta/N)\) for all \(i\ne j\). \(\square\)

*Interpretation.* Even an **exact, configuration-uniform single-link conditional bound** \(1\pm\epsilon\) with \(\epsilon=0.04\) (and more generally any fixed \(\epsilon>0\) taking \(\beta<\operatorname{arctanh}\epsilon\)) is compatible with: a heat-bath spectral gap tending to zero, no spatial decay of correlations, and an E-type defect \(D>2/137\). Hence no proof of E, of a uniform mass gap, or of BP/BP_loc can rest only on such single-link bounds; a collective/non-local input is indispensable. This is the explicit family behind `LANDING_SPEC` Criterion D's “single-link LSI does not directly give cube-resampling BP_loc” and `META_REVIEW` §2.2's call for SDPI/collective inputs.

> **Theorem B3 (Gauge-invariant single-link separation, `QUOTE` from shared audits).** `QUOTE`
> One Cube Prop. 133(ii) (v7 pp. 72-73; recorded in `H1_PROBE` §1.3 table and §2): “For SU(N), explicit gauge-invariant \(\rho_L\) with each single-link conditional density in \([1-\varepsilon,1+\varepsilon]\) w.r.t. Haar, yet \(BP_{\rho_L}(n,\varpi)\Rightarrow \varpi\le 48(n+1)^4/(\varepsilon^2 s_N^4 L^4)\) (so \(\varpi\to0\) as \(L\to\infty\)).” The quote after its proof reads: “they show that the hypothesis of Theorem 125, a bound on the sums of the single-link coefficients over all links, cannot be replaced by the closeness of each single-link conditional law to the Haar measure, and that \((H1)\) needs a collective bound.”

Thus the single-link separation is not an artifact of the mean-field Curie-Weiss family: in the gauge-invariant class itself, uniform single-link conditional closeness to Haar does not imply a uniform block-resampling constant \(BP\) (and hence does not supply E's `(H1)` input). Together with `LANDING_SPEC` §2.2 (One Cube Thm 2 single-link ceiling \(\beta_W\le1/3\); 2D \(\mathbb Z_2\) toy single-link threshold \(\beta<0.084\) while the model is gapped for every \(\beta>0\)), this kills every single-link-only route to E/uniform gap.

---

## 4. Theorem C - Positivity/Gaussian domination alone cannot give E

### 4.1 The free massive scalar family

On the periodic 4D lattice torus \(\Lambda_L=(\mathbb Z/L\mathbb Z)^4\), \(L\ge2\), with lattice spacing \(1\) (physical box side \(\ell_0=La\); physical mass \(\mu=ma\)), define the real scalar field \(\varphi:\Lambda_L\to\mathbb R\) with action
\[
S_{L,m}(\varphi)=\frac12\sum_{x\in\Lambda_L}\Bigl[\sum_{\mu=1}^4\bigl(\varphi_{x+e_\mu}-\varphi_x\bigr)^2+m^2\varphi_x^2\Bigr],
\qquad 0<m\le1,
\tag{4.1}
\]
and Gaussian measure \(\mu_{L,m}(d\varphi)=Z_{L,m}^{-1}e^{-S_{L,m}(\varphi)}\prod_{x\in\Lambda_L}d\varphi_x\). Its partition function is \(Z_{L,m}=\det(-\Delta_L+m^2)^{-1/2}\); any per-site measure normalization \(c^{L^4}\) cancels in \(16\log Z_{L,m}-\log Z_{2L,m}\) because \((2L)^4=16L^4\).

**Lemma C0 (exact factorization and statistics).** `PROVED`
1. \(Z_{L,m}\) diagonalizes over spatial momenta \(k=(k_1,k_2,k_3)\in[0,L)^3\):
   \[
   Z_{L,m}=\prod_{k\in[0,L)^3}\Bigl[2\sinh\bigl(\tfrac L2\omega_k(m)\bigr)\Bigr]^{-1},
   \qquad
   \omega_k(m):=2\operatorname{arsinh}\Bigl(\sqrt{\frac{m^2}{4}+\sum_{j=1}^3\sin^2\frac{\pi k_j}{L}}\Bigr)>0.
   \tag{4.2}
   \]
2. \(\mu_{L,m}\) is reflection-positive, hypercubic-invariant and Gaussian (hence satisfies Gaussian domination/chessboard inequalities). Its transfer operator on the spatial torus \((\mathbb Z/L\mathbb Z)^3\) is \(T_{L,m}=e^{-H_{L,m}}\) with bosonic modes of frequencies \(\omega_k(m)\ge\omega_0(m)=2\operatorname{arsinh}(m/2)>0\); the normalized (vacuum-shifted) transfer operator is positive self-adjoint with simple Perron eigenvector \(\Omega\) (the Fock vacuum) and spectral gap \(\omega_0(m)\).
3. For \(m=0\), \(\omega_0(0)=0\) and the transfer spectrum has no gap.

**Proof.** (1) Diagonalizing the spatial Laplacian gives 1D periodic Gaussian integrals over the time direction with frequency \(\omega_k\) satisfying \(2\sinh(\omega_k/2)=\sqrt{m^2+4\sum_{j=1}^3\sin^2(\pi k_j/L)}\); the standard 1D determinant \(\det(-\partial_\tau^2+\omega^2)^{-1/2}\) on a circle of length \(L\) equals \([2\sinh(L\omega/2)]^{-1}\) (zeta- or mode-product-regularized). (2) \(H_{L,m}=\sum_k\omega_k(m)(a_k^\dagger a_k+\frac12)\); shifting the vacuum energy gives \(T_{L,m}\) with eigenvalues \(\exp(-\sum_k n_k\omega_k(m))\), positive, self-adjoint, Perron root 1 and gap \(\omega_0(m)\). Reflection positivity is the standard Osterwalder-Seiler construction for a positive transfer matrix (the Euclidean 4D periodic measure is \(Z^{-1}\operatorname{Tr}(T_{L,m}^L\cdot)\)); Gaussian domination follows from the Gaussian structure. (3) setting \(m=0\) makes \(\omega_0=0\), so the spatial zero mode is a free particle and the spectrum accumulates at 0. \(\square\)

### 4.2 Exact zero-mode asymptotics and the no-go statement

> **Theorem C1 (Defect divergence of the free massive scalar).** `PROVED`
> Fix \(L\ge2\). With \(D_{L,m}:=16\log Z_{L,m}-\log Z_{2L,m}\),
> \[
> \log Z_{L,m}=\log\frac1m+\log Z_0^{\mathrm{excl}}(L)+o(1)\qquad(m\downarrow0),
> \tag{4.3}
> \]
> where
> \[
> Z_0^{\mathrm{excl}}(L):=\lim_{m\downarrow0}mZ_{L,m}
> =\frac1L\prod_{k\in[0,L)^3\setminus\{0\}}\Bigl[2\sinh\bigl(\tfrac L2\omega_k(0)\bigr)\Bigr]^{-1}\in(0,\infty).
> \tag{4.4}
> \]
> Hence
> \[
> D_{L,m}=15\log\frac1m+D_0^{\mathrm{excl}}(L)+o(1),\qquad
> D_0^{\mathrm{excl}}(L):=16\log Z_0^{\mathrm{excl}}(L)-\log Z_0^{\mathrm{excl}}(2L),
> \tag{4.5}
> \]
> and in particular
> \[
> \lim_{m\downarrow0}D_{L,m}=+\infty\qquad\text{for every fixed }L\ge2.
> \tag{4.6}
> \]

**Proof.** In (4.2), the \(k=0\) factor is \([2\sinh(\frac L2\omega_0(m))]^{-1}\) with \(\omega_0(m)=m+O(m^3)\), so \(2\sinh(\frac L2\omega_0(m))=Lm(1+O(m^2))\), giving \(\log(\cdot)=-\log(Lm)+O(m^2)\). For \(k\ne0\), \(\omega_k(m)\to\omega_k(0)>0\) as \(m\downarrow0\) (since at least one \(\sin^2(\pi k_j/L)>0\)); the finite product over \(k\ne0\) therefore converges to the corresponding product in (4.4). Thus \(\log Z_{L,m}=-\log L-\log m+R_L+o(1)\) with \(R_L:=-\sum_{k\ne0}\log[2\sinh(\frac L2\omega_k(0))]\), which is (4.3) with \(\log Z_0^{\mathrm{excl}}(L)=R_L-\log L\). Taking \(16\) times the formula at \(L\) minus the formula at \(2L\) gives (4.5) (the \(16\log(1/m)-\log(1/m)=15\log(1/m)\)), and (4.6) is immediate. \(\square\)

> **Corollary C2 (Excited trace divergence at fixed time).** `PROVED`
> For the free massive scalar with spatial torus \(L^3\), let \(\vartheta_{L,m}(n):=\operatorname{Tr}(A_{L,m})-1\) with \(A_{L,m}:=T_{L,m}^nP_0\) (vacuum projection \(P_0\)). Then for every fixed \(n\ge1\),
> \[
> \vartheta_{L,m}(n)\ \ge\ \frac{e^{-n\omega_0(m)}}{1-e^{-n\omega_0(m)}}\ \sim\ \frac{1}{nm}\ \longrightarrow\ +\infty\qquad(m\downarrow0).
> \tag{4.7}
> \]
> Hence no cutoff- or mass-uniform trace bound \(\vartheta(n)\le1/2055\) (the sufficient target U1 of `E_ROUTES` §2.4) can follow from positivity alone, and E's necessary trace consequence \(\vartheta\le e^{D/w}-1\) fails at every fixed \(m\) sufficiently small.

**Proof.** The Fock trace factorizes over modes: \(1+\vartheta_{L,m}(n)=\prod_k(1-e^{-n\omega_k})^{-1}\). Keeping only the \(k=0\) factor gives the inequality; \(\omega_0(m)=2\operatorname{arsinh}(m/2)=m+O(m^3)\). \(\square\)

> **Corollary C3 (Massless free field is gapless).** `PROVED` / `QUOTE`
> At \(m=0\) the free scalar transfer operator has \(\omega_0(0)=0\) and no spectral gap; the 4D compact U(1) weak-coupling Coulomb phase is gauge-invariant, reflection-positive and gapless (`QUOTE` from `CROSSOVER_DOSSIER` / `E_ROUTES` citing Guth 1980, Fröhlich-Spencer 1982).

### 4.3 The logical no-go theorem for positivity-only proofs

> **Theorem C4 (Positivity-only no-go).** `PROVED`
> Let \(\mathcal P\) be the following set of axioms/properties: reflection positivity; existence of a positive self-adjoint transfer matrix with Perron-Frobenius vacuum; Gaussian domination/chessboard estimates; hypercubic symmetry; and (if one allows it) the full free Gaussian structure. Then \(\mathcal P\) does not imply E, nor any of its necessary consequences “uniform transfer gap + uniform thermal trace bound on the four transverse tori” or “\(D_L\le2/137\) for a box \(L\) from axioms alone”, in the following precise sense:
> 1. For every fixed box side \(L\ge2\), the family \(\{\mu_{L,m}\}_{0<m\le1}\) above satisfies \(\mathcal P\) for every \(m\), yet
>    \[
>    \lim_{m\downarrow0}D_{L,m}=+\infty
>    \quad\text{and}\quad
>    \lim_{m\downarrow0}\vartheta_{L,m}(n)=+\infty
>    \quad\text{for every fixed }n\ge1.
>    \]
>    Consequently no inequality of the form \(D\le2/137\) (or \(\vartheta\le1/2055\)) at a fixed box/axis can be derived from \(\mathcal P\) with constants independent of the mass/correlation length; a proof of E must use a quantitative lower bound on the mass gap (equivalently, non-Gaussian/asymptotic-freedom input), not \(\mathcal P\) alone.
> 2. If one insists on a single model satisfying \(\mathcal P\) with no gap, the massless free scalar (\(m=0\)) and the 4D free/compact U(1) Maxwell Coulomb phase satisfy \(\mathcal P\) and have no infinite-volume spectral gap (their gaps on dyadic tori \(2^j\ell_0\) tend to \(0\)). Since E implies a uniform positive gap on all dyadic tori (via `E_ROUTES` Prop. 10.76 / Lemma 10.80), \(\mathcal P\) alone cannot imply E either.

**Proof.** Part 1 is Lemma C0 + Theorem C1 + Corollary C2. Part 2 is Corollary C3 plus the quoted deterministic implication E ⇒ uniform gap + thermal (`E_ROUTES` §2.1, §2.4). Formally, if a proof from \(\mathcal P\) concluded E for a class of models satisfying \(\mathcal P\), it would in particular conclude E for every \(\mu_{L,m}\), contradicting C1/C2; and any proof from \(\mathcal P\) concluding a uniform gap would conclude it for the \(m=0\) free scalar or U(1) Coulomb phase, contradiction. \(\square\)

**Numerical verification (`NUMERICAL (TOY)` of the exact formula).** `nogo_output.txt` §4 (exact factorization checked against the 4D momentum sum to \(2.0\times10^{-12}\)):
- fixed \(L=8\), \(D_{8,m}-15\log(1/m)\) approaches \(D_0^{\mathrm{excl}}(8)=-17.3009731420\):
  \(m=0.1\): \(17.751288-34.538776=-16.78749\);
  \(m=0.01\): \(51.781851-69.077553=-17.29570\);
  \(m=0.001\): \(86.315409-103.616030=-17.30092\).
- fixed \(m=1\), \(D_{L,1}\): \(2.4901\,(L=4)\), \(0.4329\,(6)\), \(0.07784\,(8)\), \(0.014114\,(10)\), \(0.002527\,(12)\), \(7.673\times10^{-5}\,(16)\), showing massive exponential decay at fixed \(m>0\) (as expected; each single model is gapped).
- fixed physical box \(\ell_0=16\), physical mass \(\mu=0.05\), varying cutoff \(a=1,0.5,0.25\) (\(L=16,32,64\), \(m=\mu a\)): \(D_{L,m}=17.421,17.348,17.331\), stable in the cutoff and far above \(2/137\); the residual \(D_{L,m}-15\log(1/(\mu\ell_0))\) approaches a finite cutoff-independent constant \(C_{\rm 4d}\approx13.45\ldots\) (the finite-\(L\) values are \(14.074,14.001,13.984\) for \(L=16,32,64\) and decrease toward \(C_{\rm 4d}\)).

Thus even a **gapped Gaussian** free field fails E's \(2/137\) threshold at fixed box when its correlation length exceeds the box; any positivity-only proof would have to choose the box depending on the mass/correlation length, which is exactly the non-positivity input E needs.

---

## 5. Reproducibility and outputs

- `nogo_checks.py` - pure Python stdlib (no third-party packages). Run `python3 nogo_checks.py`.
- `nogo_output.txt` - exact output. Contains:
  1. SU(2) constants \(A(L),B(L),B/A,2B/A\) for \(L=2,3,4,5,10\); Theorem A tables (Cor A2/A3/A4); no-undershoot \(C_x\) bounds matching report.
  2. Single-torus family \(b_j=0,\ b_{i\ne j}=2\log2-\log(1+2^{-n})\), \(D>\ 6.86\) for all \(n\).
  3. Curie-Weiss: conditional bound \(1\pm\tanh(0.04)\), \(E(S)/\mathrm{Var}(S)\le1/N\), \(D_N\to0.151520=15c(0.04)\), convergence \(D_N-15c\to0\).
  4. Free scalar factorization check, \(D_0^{\mathrm{excl}}(L)\), \(D_{L,m}-15\log(1/m)\to D_0^{\mathrm{excl}}(L)\), large-\(L\) decay at \(m=1\), and cutoff-stability of \(D\) at fixed physical box.

All numbers in the tables are `NUMERICAL (TOY)` checks of explicit formulas; no 4D SU(2) Monte Carlo or truncation is claimed.

---

## 6. Status ledger and relation to the campaign

| Item | Status | Where |
|---|---|---|
| Theorem A1 exit-landing separation inequality (A1)-(A2) | `PROVED-CONDITIONAL` on `(H1)-(H3)`, `(C1)-(C3)`, `(N1)-(N2)` | §2.1 |
| Corollaries A2-A4 (clean criterion, window/C\(_x\) squeeze, radius-\(Q\) bound) | `PROVED-CONDITIONAL` | §2.2; numbers in `nogo_output.txt` §1 |
| Theorem B1 single-transverse-torus separation family | `PROVED` / `COUNTEREXAMPLE` (transfer matrices, not 4D gauge model) | §3.1 |
| Theorem B2 Curie-Weiss single-link conditional separation | `PROVED` / `COUNTEREXAMPLE` | §3.2 |
| Theorem B3 gauge-invariant single-link/BP separation | `QUOTE` (One Cube Prop. 133(ii) via `H1_PROBE`) | §3.2 |
| Theorem C1 free massive scalar defect divergence \(15\log(1/m)+D_0^{\rm excl}(L)\) | `PROVED` | §4.2 |
| Corollary C2 excited trace divergence; Cor C3 massless gap zero / U(1) Coulomb | `PROVED` / `QUOTE` | §4.2-§4.3 |
| Theorem C4 positivity-only no-go | `PROVED` | §4.3 |
| Actual 4D SU(2) constants \(r_0,\eta_*,C_{\rm emb},s_W\); actual R1-L1 `(H1)-(H3)`; crossover; E | `OPEN` | not addressed |

**Named routes killed or narrowed.**

- **Direct R1-L1 → R4 landing without an intermediate crossover/bridge (the “flagship” two-track architecture):** killed in the sense that it must satisfy the explicit compatibility inequality (A2)/(A3), which fails outright for natural \(X_*\ge1\), \(L=2,3\), \(r_0\lesssim0.5\), \(\eta_*\lesssim0.1\); otherwise it forces the tiny window and \(C_x\le O(10^{-4})\)-\(10^{-5}\) of Corollary A3. No theorem in the 2026 record proves the norm embedding `(N1)` or puts the exit in the landing class; `META_REVIEW` §1.2 flagged this contradiction. R1 and R4 require a middle theorem or a matched-norm redesign before further sub-specs.
- **Single-transverse-torus reduction of E and single-link/local-conditionality routes:** killed by Theorems B1-B3; any proof must supply a collective inter-torus comparison and a collective spatial-decay input.
- **Pure reflection-positivity / Gaussian-domination / chessboard route to E or to the mass gap:** killed by Theorem C1-C4; consistent with `E_ROUTES` B5 and `META_REVIEW` §2.2 (“Correctly killed, do not revisit: chessboard/Gaussian domination for gap”).
- **What survives.** A matched-norm middle-flow theorem (a quantitative continuation from \(x=X_*\) to the strong-coupling domain, or a direct strong-coupling landing with an exit remainder small enough to satisfy (A2) for explicit \(r_0,\eta_*,C_{\rm emb}\)), the collective `(H2)` program (One Cube diagonal tori), and R4-L1-sm (non-Wilson KP landing) are not touched by these no-go theorems and remain the live routes identified in `META_REVIEW` §3.

**Bottom line.** The three theorems are elementary but complete. They convert the campaign's qualitative red flags (R1↔R4 mismatch, single-torus/link insufficiency, positivity-only barrier) into explicit inequalities and explicit counterexample families with reproducible constants. They do not solve any 4D Yang-Mills problem; they tell the next prover exactly which bridges (norm embedding + exit-remainder control; inter-torus comparison; collective spatial decay; nonabelian/asymptotic-freedom crossover) cannot be bypassed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
