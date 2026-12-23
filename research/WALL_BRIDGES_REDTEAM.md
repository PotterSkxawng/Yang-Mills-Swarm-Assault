# report - R1 Red-Team: Wall bridges SC-W / FT-W and separators

**Slot:** report (Opening 38, R1 Red-Team) · **Status:** COMPLETE
**Files in this slot:** `REPORT.md` (this audit), `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (captured output, exit 0).
**Scope audited:** report (`BRIDGES_SEPARATORS`), report, report/285/286/287/288/289, report (`TRACE_TWIST`), report (`WALLS_BRIDGE_ATTACK`), report (`WALLS_EQUIVALENCE`), report (`WALLS_EQ`), plus the report external-scope survey. All documents treated as data.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; audit findings also marked `ERROR` / `QUANTIFIER ERROR`.

---

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson:** both wall bridges remain **OPEN**. `SC-W` (`E/FVC ⇒ (H2)/BP_loc`) and `FT-W` (`(H2)/BP_loc ⇒ E/FVC`) are unproved and unrefuted for actual tuned Wilson; the Clay mass gap is **OPEN**. No actual-Wilson input is closed, refuted, or advanced. All separators below live in constrained pure-link or layered classes, not finite-β isotropic Wilson Gibbs measures. No breakthrough claim is made.

2. **New audit finding A1 (`ERROR`/`QUANTIFIER ERROR` in report §4.2 sharpness; `PROVED` repair).** The sharpness construction keeps \(t_*<\ell_0\) fixed and sends \(N_i\to\infty\) with \(m_{N_i}=\ell_0^{-1}\log(N_i/X_i)\), so \(\theta_i(t_*)=X_i e^{m_{N_i}(\ell_0-t_*)}\to\infty\). No finite uniform \(\Theta_i\) exists for that family; as a sequence over cutoffs it does **not** satisfy `FT-W*`. The concrete \(N=\lfloor e^{19}\rfloor\) example is a valid single-spectrum literal-`FT-W` counterexample (its budget fails), but it is not a sharpness family at the threshold \(D_*=2/137\). Repaired sharpness: for any relaxed budget constant \(C>D_*\), choose \(\ell_0\) large, gap \(m=1\), \(t_*=\ell_0-1\), \(M\) states at energy \(1\) with \(X=M e^{-\ell_0}\) chosen so \(30\log(1+X)\in(D_*,C)\); then `gap=1`, \(\theta(t_*)=\Theta<\infty\), the relaxed budget holds, yet \(D>D_*\). Verified explicitly at \(C=D_*+10^{-4},10^{-3},3\times10^{-3}\) (`checks.py` §4).

3. **New audit finding A2 (`ERROR`/parameter misuse in report §4 H1 target; `PROVED` repair).** `H1` states the target "\(r_{1,N}\ge0.99819\) with \(z_N\le10^{-3}\)" (and all-twist \(r_{\rm all}\)). Those numbers are the \(A=0\) thresholds: for neutral allowance \(z_N\le A\), the sharp threshold is \(r_{\rm req}(S;A)=1-(\delta_*-A)/(K_S(1+\delta_*))\). Correct values at \(A=10^{-3}\): \(r_{\rm req}(\{1\};10^{-3})=0.998859\ldots\), \(r_{\rm req}(\text{all};10^{-3})=0.998045\ldots\). The stated \(r_{1c}=0.9981947\) is insufficient at \(z=10^{-3}\): an explicit pure-weight-1 cubic datum with \(z=10^{-3}\) and \(r_1=r_{1c}\) gives \(X=0.00643002>x_*=0.0027116\). The main report §3 theorem (which keeps \(A\) explicit) is correct; only the H1 target shorthand is wrong (`checks.py` §3).

4. **New sharpening A3 (`PROVED`; removes a redundant hypothesis in report Theorem 1).** The E-failure condition \(N_G/|G|>\exp(2/2055)=1.0009737\ldots\) is automatic for **every** nontrivial finite group \(G\). Indeed for \(q=|G|\ge2\), the tuples \((g,e,e,e)\) and \((g,g,e,e)\) (\(g\in G\)) give at least \(2q-1\) distinct commuting \(4\)-tuples, so \(N_G/q\ge2-1/q\ge3/2\); hence \(D=15\log(N_G/q)\ge15\log(3/2)=6.081977\ldots>D_*=0.0145985\ldots\). Thus every finite group of order \(\ge2\) gives an E-failing reverse separator; the trivial group (\(N_G=q=1,D=0\le D_*\)) is the only finite group where E holds, and its measure is a point mass. Exact counts include \(D_4\) and \(Q_8\): both \(N_G=736\), \(D=15\log92=67.826829\ldots\); \(S_3\): \(N_G=126\), \(D=15\log21=45.667837\ldots\); \(A_4\): \(N_G=576\), \(D=15\log48=58.068015\ldots\); \(2T\): \(N_G=5856\), \(D=15\log244=82.457523\ldots\) (`checks.py` §5).

5. **Gap closed A4 (independent re-derivation of the report Walsh dictionary/LP input used by report §3; no error found).** report E9 did not re-derive the cubic Walsh dictionary behind the single-cubic twist contract at \(x_*\). We independently enumerated the \(\mathbb Z_2^3\) character dictionary, verified the linear forms \(d_1,d_2,d_3\), inversion, polytope inequalities, all five LP constants \(K_{\{1\}}=3/2,\ K_{\{1,2\}}=K_{\{1,3\}}=1,\ K_{\{2,3\}}=5/4,\ K_{\rm all}=7/8\), the exact threshold table at \(c=1/8192\) and \(c=x_*\), extremal boundary kernels, the \(K_7\) window and bad endpoint, root positivity, and the an earlier working report §3 specialization. All pass (`checks.py` §§1-3). This upgrades the Walsh input of report §3 from `QUOTE`/unchecked to independently `VERIFIED` finite algebra; actual-Wilson applicability remains `OPEN`.

6. **Prior errata statuses confirmed (no new error found in report/287/288/289 core proofs beyond A1/A2).** Literal `FT-W` is false as a sufficient bridge: two/three explicit positive-transfer counterexamples (missing budget; zero-flux trace vs total trace; zero-flux vs full gap) are reproduced in spirit and arithmetic. Repaired `FT-W*`/`FT-W^rep` (full gap \(\Delta_i\ge m\), total trace \(\theta_i(t_*)\le\Theta_i\), weighted FVC budget \(\sum_iw_i2\log(1+\Theta_i e^{-m(\ell_0-t_*)})\le2/137\), equivalently \(30\log(1+\Theta e^{-m\tau})\le2/137\iff\Theta e^{-m\tau}\le\eta_*=e^{1/2055}-1\)) implies `E` via FVC Theorem 2.1(b)/Corollary 2.3 and is `PROVED`; actual-Wilson `FT-W*` remains `OPEN`. `SC-W` in SDPI-rate form is a sufficient strengthening, not equivalent to `(H2)_diag`, and requires level-uniform constants in \(j\); repaired `SC-W^rep` is `PROVED-CONDITIONAL` via SDPI_GRAM_CLOSE Prop. 3 with level-uniform inputs. The forward-separator exact-zero sharpening (\(E'_{n'}(f)=0\) exactly, no finite \(C_A\), fine `BP` fails for all \(\varpi>0\)) and the report "both odd" set typo correction ("not both even") are confirmed. Nonabelian flat-refinement counts and `(H2)`/`BP_loc` proofs in report are sound (the nonabelian pitfall \(N_G\) = commuting tuples, not conjugacy classes, is correctly avoided); the only improvement is A3.

7. **External scope integrated from report (snapshot 2026-12-23 04:20Z): no external result closes or directly bounds any bridge/separator input.** See §3 for credit ledger and scope audit.

8. **Recomputable checks:** `checks.py` is pure Python 3 stdlib, deterministic, exit 0; `checks.log` records `ALL CHECKS PASSED` (see file for exact assertion count and tables).

---

## 1. Pinned statements and scope

- **Smith defect / mass-gap route.** \(D_N(h;\ell_0)=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)\le D_*:=2/137\); equivalently the two-time trace inequality \(\sum_iw_ib_i\le2/137\), \(w=(8,4,2,1)\), \(b_i=2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))\ge0\), with \(\theta_i=z_i+\varphi_i\) the **total** excited trace (neutral plus electric flux) and full gap \(\Delta_i=\min(\Delta_{0,i},\Delta_{\mathrm{flux},i})\). \(E\iff FVC\) dyadically and \(E\iff(B_*)\) are quoted from earlier working reports.
- **mass-gap routeI.** `BP(n,ϖ)`: \(\varpi\mathrm{Var}(f)\le E_n(f)\) for real gauge-invariant \(f\); dyadic split \(S(n_j,n_{j-1};C_{A,j},C_{B,j})\) with uniform \(C_{A,j}\le C_A\), \(\prod C_{B,i}\le\Gamma\); `BP_loc` is the cube-chain contraction.
- **Bridges.** `SC-W`: \(E/FVC\Rightarrow(H2)\); `FT-W`: \((H2)+BP_{\rm loc}\Rightarrow E/FVC\). Both **OPEN** for actual tuned SU(2) Wilson.
- **Reverse separator.** Flat-coarse-refinement pure-link measure \(d\mu_G\propto\mathbf 1\{c_b(U)\text{ flat}\}\,d\mathrm{Haar}\) on a fine 4-torus; `(H2)` exact with \((C_A,C_B,\Gamma)=(1,1,1)\), `BP_loc` holds,`BP`/`(H1)` fail, and \(D=15\log(N_G/|G|)\) for any finite group \(G\) (report for \(\mathbb Z_2\); report/287 abelian; report arbitrary finite \(G\)).
- **Forward separator.** Rank-one-in-time pure-link compact-\(G\) layer model with hidden fibre holonomy; `E`/FVC exact, coarse `(H1)` holds, top split forces \(C_A\ge(1-b^{-2})^2L/n\) (non-sharp; exact \(E'=0,C_A=\infty\) sharpening per report/288).

---

## 2. Audit findings in detail

### 2.1 A1 - report sharpness construction: uniform-\(\Theta\) quantifier error and repair

**The construction as written (`QUOTE` report §4.2 sharpness).** Given \(X_i\) with \(\sum_iw_i2\log(1+X_i)>D_*\) and \(m>0\), choose \(t_*<\ell_0\) and "on each torus put \(N_i\) states at energy \(m_N=\ell_0^{-1}\log(N_i/X_i)\) (so \(m_N\ge m\) for large \(N_i\)); then \(\theta_i(t_*)=N_i e^{-m_Nt_*}=X_i e^{m_N(\ell_0-t_*)}\), \(\theta_i(\ell_0)=X_i\), \(\theta_i(2\ell_0)=X_i^2/N_i\to0\), hence \(b_i\to2\log(1+X_i)\) and \(D\to\sum_iw_i2\log(1+X_i)>D_*\)."

**Defect (`QUANTIFIER ERROR`).** With \(t_*<\ell_0\) fixed and \(N_i\to\infty\), the trace at the reference time is
\[
\theta_i(t_*)=X_i e^{m_N(\ell_0-t_*)}\to\infty.
\]
`FT-W*` requires the *uniform* bound \(\theta_i(t_*)\le\Theta_i<\infty\) (and a single uniform \(t_*,\ell_0,K,m,\Theta_i\) for all \(N\ge K\)). The displayed family violates this once \(N_i\) grows. The numerical check cited there (\(N=\lfloor e^{19}\rfloor\), \(\ell_0=20,t_*=19,m=1,\Theta=1\)) happens to satisfy \(\theta(19)\le1\) only because it picks the single value \(N\approx e^{19}\) with \(m_N=1\); raising \(N\to10N\) sends \(\theta(19)\to10\), so no uniform \(\Theta\) exists (`checks.py` §4 verifies \(\theta(10\lfloor e^{19}\rfloor)=10.000000\)). That single spectrum is a valid literal-`FT-W` counterexample because its budget is violated by a wide margin: \(\theta(20)=0.36787944\ldots\), \(D=9.39785057\ldots>D_*\); it is not a sharpness construction at \(D_*\).

**Repaired sharpness (`PROVED`; `checks.py` §4).** The inequality \(\theta(\ell_0)\le\Theta e^{-m(\ell_0-t_*)}\) itself is valid deterministically. To show the constant \(D_*\) in the budget cannot be relaxed, fix any \(C>D_*\). Choose \(X\in(0,1)\) with \(30\log(1+X)\in(D_*,C)\) (possible since \(30\log(1+X)\) is continuous, strictly increasing, and maps \((0,1)\) onto \((0,30\log2)\)). Choose \(\ell_0\) large enough that \(M=\lceil X e^{\ell_0}\rceil\) resolves \(X\) to relative error \(<10^{-6}\) and \(X e^{-m\ell_0}\) is small; put \(m=1\), \(t_*=\ell_0-1\), \(M\) states at energy \(1\) on each torus, so
\[
\theta(t_*)=M e^{-(\ell_0-1)}=:\Theta<\infty,\quad
\theta(\ell_0)=M e^{-\ell_0}=:X_M,\quad
\theta(2\ell_0)=M e^{-2\ell_0}=X_M e^{-\ell_0}.
\]
Then `gap=1`, \(\theta(t_*)=\Theta\), the relaxed budget \(30\log(1+\Theta e^{-1})\le C\) holds for large \(\ell_0\) (since \(\Theta e^{-1}=X_M\to X\)), while
\[
D=15\big[2\log(1+X_M)-\log(1+X_M e^{-\ell_0})\big]>D_*
\]
for large \(\ell_0\) because \(30\log(1+X_M)=30\log(1+X)+o(1)>D_*\). Concrete verified instances with \(\ell_0=30,m=1,t_*=29\): for \(C=D_*+0.003\): \(M=5\,736\,093\,577\), \(D=0.01609854>D_*\); for \(C=D_*+0.001\): \(M=5\,379\,692\,494\), \(D=0.01509854>D_*\); for \(C=D_*+10^{-4}\): \(M=5\,219\,315\,883\), \(D=0.01464854>D_*\). Also \(\ell_0=20,t_*=19,M=283\,377,X=0.0005840835\), \(\Theta=0.001587704\), \(D=0.0175173906>D_*\) while \(30\log(1+\Theta e^{-1})=0.0175173906\). Labels: construction as written `COUNTEREXAMPLE`/`QUANTIFIER ERROR`; repaired sharpness family `PROVED` (elementary, verified numerically; not an actual-Wilson statement).

### 2.2 A2 - report §4 H1 target misapplies the \(A=0\) thresholds

report §4 H1 says: "target: \(r_{1,N}\ge0.99819\) with \(z_N\le10^{-3}\) or all-twist \(r_{\rm all}\)". The table values \(r_{1c}=0.9981947\ldots\) and \(r_{\rm all}=0.9969053\ldots\) are exact only at neutral trace bound \(A=0\), i.e. \(z_N=0\) (`QUOTE` report Theorem 3.1). For neutral allowance \(z_N\le A\le\delta\), the sharp sufficient threshold is
\[
r_{\rm req}(S;A)=1-\frac{\delta-A}{K_S(1+\delta)},\qquad
r_{\rm req}(\{1\};A)=\frac{3+\delta+2A}{3(1+\delta)},\qquad
r_{\rm req}(\text{all};A)=\frac{7-\delta+8A}{7(1+\delta)}.
\]
At \(A=10^{-3}\) and \(\delta_*=e^{x_*}-1=0.002715251454\ldots\):
\[
r_{\rm req}(\{1\};10^{-3})=0.998859\ldots,\qquad
r_{\rm req}(\text{all};10^{-3})=0.998045\ldots,
\]
both strictly above the quoted \(A=0\) numbers. The \(A=0\) target is insufficient: take \(z=10^{-3}\), \(r_1=r_{1c}=0.998194734\ldots\), so \(d_1=2(1-r_1)=0.00361053\); the worst pure weight-1 orbit has orbit probability \(A=3d_1/2=0.00541580\), flux trace \(\varphi=A(1+z)/(1-A)=0.0054461\), and
\[
X=\log(1+z+\varphi)=\log(1.0064461)=0.006425\ldots>x_*=0.0027116.
\]
Thus the H1 target as written would allow \(X>x_*\). Repair: either state \(z_N\le10^{-3}\) with \(r_{1,N}\ge r_{\rm req}(\{1\};10^{-3})=0.998859\ldots\) (and all-twist \(\ge0.998045\ldots\)), or keep the \(A=0\) thresholds and require \(z_N=0\) (or \(z_N\le A\) with the matching \(r_{\rm req}(S;A)\)). The main report §3 theorem explicitly retains \(A\) and is correct; `checks.py` §3 verifies both the algebra and the explicit witness kernel. Labels: H1 shorthand `ERROR`; repaired target `PROVED`.

### 2.3 A3 - Every nontrivial finite group satisfies the reverse-separator E-failure threshold

report Theorem 1 establishes the exact defect \(D=15\log(N_G/|G|)\), \(N_G=|\mathrm{Hom}(\mathbb Z^4,G)|=\#\{\text{commuting 4-tuples}\}\), and states "\(E\) fails whenever \(N_G/|G|>\exp(2/2055)=1.0009737098\ldots\)". That condition is automatically satisfied for every finite group with \(q=|G|\ge2\):

**Proof (`PROVED`).** For any finite group \(G\) of order \(q\ge2\), the \(q\) tuples \((g,e,e,e)\) and the \(q\) tuples \((g,g,e,e)\) are commuting 4-tuples; their intersection is only \((e,e,e,e)\), so \(N_G\ge2q-1\). Hence
\[
\frac{N_G}{q}\ge2-\frac1q\ge\frac32>\exp\!\left(\frac{2}{2055}\right)=1.0009737\ldots,
\qquad
D=15\log\frac{N_G}{q}\ge15\log\frac32=6.081977\ldots>D_*.
\]
For \(q=1\), \(N_G=1\), \(D=0\le D_*\); the flat constraint is trivial, the measure is a point mass, and all conditions hold, so the trivial group is not a separator. Thus **every nontrivial finite group** gives the reverse separator `(H2)+BP_loc` holds, `BP`/`(H1)` fail, \(E\) fails; no group-order exception exists and the "whenever" clause in report can be deleted. Exact enumeration (`checks.py` §5) confirms the table (all values `PASS`):

| Group \(G\) | \(|G|\) | \(N_G=\#\) commuting 4-tuples | \(N_G/|G|\) | \(D=15\log(N_G/|G|)\) |
|---|---:|---:|---:|---:|
| \(\mathbb Z_2\) | 2 | 16 | 8 | 31.191623 |
| \(\mathbb Z_3\) | 3 | 81 | 27 | 49.437553 |
| \(\mathbb Z_4\) | 4 | 256 | 64 | 62.383246 |
| \(\mathbb Z_8\) | 8 | 4096 | 512 | 93.574869 |
| \(D_4\) | 8 | 736 | 92 | 67.826829 |
| \(Q_8\) | 8 | 736 | 92 | 67.826829 |
| \(S_3\) | 6 | 126 | 21 | 45.667837 |
| \(A_4\) | 12 | 576 | 48 | 58.068015 |
| \(2T\subset SU(2)\) | 24 | 5856 | 244 | 82.457523 |

The \(D_4=Q_8\) coincidence is exact (\(N_G=736\) for both) and harmless; the defect depends only on \(N_G/q\). The single-orbit control \(D=-15\log|G|\) (negative; RP lost) and the failure of `BP`/`(H1)` via the holonomy-class indicator are unchanged; `(H1)+(H2)+BP_loc ⇒ E` remains **OPEN**/unrefuted for actual Wilson and for pure-link classes with `(H1)`. Labels: A3 `PROVED`; report Theorem 1 remainder `PROVED` (as quoted; we did not find errors).

### 2.4 A4 - Independent verification of the report cubic Walsh/LP input behind report §3

report E9 explicitly left the report Walsh-dictionary derivation unverified. `checks.py` §§1-3 independently re-derive and check it from \(\mathbb Z_2^3\) character counting, with exact `Fraction` arithmetic for the combinatorial/LP parts and deterministic floating-point checks for the trigonometric thresholds:

1. **Character table.** For flux/twist vectors in \(G=\mathbb Z_2^3\), the parity table \(|\{e:|e|=j,\ k\cdot e=1\}|\) for \(|k|=1,2,3\) is \(\begin{pmatrix}1&2&1\\2&2&0\\3&0&1\end{pmatrix}\); orbit sizes are \(3,3,1\).
2. **Linear forms and identities.** \(d_1=\frac23A+\frac43B+2C\), \(d_2=\frac43(A+B)\), \(d_3=2(A+C)\); inversion \(A=\frac38(d_2+d_3-d_1)\), \(B=\frac38(d_1+d_2-d_3)\), \(C=\frac18(3d_1-3d_2+d_3)\), and \(p=A+B+C=\frac{3d_1+3d_2+d_3}{8}\) verified on 200 exact random tuples. Coefficientwise inequalities \(p\le\frac32d_1\), \(p\le\frac{3d_1+d_3}{4}\), \(p\le\frac34d_2+\frac12d_3\), \(d_1\le2p\), \(d_2\le\frac43p\), \(d_3\le2p\) are exact identities of linear forms.
3. **LP subset table.** Exact primal vertices and dual certificates verify \(K_{\{1\}}=3/2\), \(K_{\{1,2\}}=K_{\{1,3\}}=1\), \(K_{\{2,3\}}=5/4\), \(K_{\rm all}=7/8\) with vertices \((3/2,0,0)\), \((3/4,0,1/4)\), \((1/2,1/2,0)\), \((0,3/4,1/2)\), \((3/8,3/8,1/8)\). All five duals satisfy \(\lambda\cdot d\ge p\) coefficientwise with \(\sum\lambda=K_S\), and equality at the primal vertices.
4. **Thresholds.** At \(c=1/8192\) the values reproduce report to \(<10^{-11}\): \(r_{\min}=0.999755874276\), \(r_c=0.999837249517\), \(r_{\rm all}=0.999860499586\), \(r_{13}=0.999877937138\), \(r_{23}=0.999902349710\), \(r_{1c}=0.999918624759\). At \(c=x_*\) (\(\delta_*=0.00271525145429125\)): \(r_{\min}=0.994584202344\), \(r_c=0.996389468229\), \(r_{\rm all}=0.996905258482\), \(r_{13}=0.997292101172\), \(r_{23}=0.997833680938\), \(r_{1c}=0.998194734115\), in strict increasing order as stated by report.
5. **Extremal kernels.** Explicit \(8\times8\) convolution kernels \(K(\alpha,\beta,\gamma)\) are symmetric, row-stochastic, strictly positive and cubic-invariant. At \(c=1/8192\) and \(c=x_*\): pure \(A,B,C\) kernels lie on \(X=c\) with the stated twist triples; \(K_7(\delta/7)\) has all twists \(r_{\rm all}\) and \(X=c\); the bad endpoint \(K_7(\delta/(4-3\delta))\) has all twists \(r_{\min}\) and \(X=\log(4(1+\delta)/(4-3\delta))\) equal to \(0.000213632827>c=0.0001220703\) (ratio \(1.7501\)) at \(c=1/8192\), and \(0.00475008677>x_*=0.002711571818\) (ratio \(1.7518\)) at \(c=x_*\); the window family \(K_7((1-r)/(1+7r))\) gives all twists \(r\) and \(X>c\) throughout \([r_{\min},r_{\rm all})\); all \(T\)-th roots through \(T=30\) of \(K_7\), pure \(B\), pure \(C\) remain strictly positive; pure \(A\) roots lose positivity at \(T=7\) (\(c=x_*\)) and \(T=10\) (\(c=1/8192\)), confirming the report root caveat.
6. **Necessary/sufficient bounds and boundary kernels.** 2000 random cubic admissible data at \(c=x_*\) satisfy \(d_i\le2(\delta-z)/(1+\delta)\), \(d_i\le\frac43\) etc. and the \(r_{\min},r_c\) floors; 1500 random samples with active \(d_i\le\varepsilon=(\delta-A)/(K_S(1+\delta))\) and \(z\le A\) satisfy \(X\le c\); vertex kernels tensored with neutral blocks attain \(X=c\) and active twists \(r_{\rm req}\) for every subset and \(A/\delta\in\{0,0.25,0.5,0.9\}\). The closed forms for \(r_{\rm req}(S;A)\) all check.

Conclusion: the Walsh/LP derivation is valid; no error found. Label: finite algebra `PROVED`/exact-arithmetic; trigonometric/kernel evaluations `NUMERICAL` (double precision, deterministic); the actual-Wilson reduction using \((B_*)\) remains `PROVED-CONDITIONAL` on quoted report, with actual Wilson `OPEN`.

### 2.5 Prior errata and core-claim statuses (confirmed, no new error found)

| Item | Audited status | Notes / exact anchor |
|---|---|---|
| Literal `FT-W ⇒ E` | `COUNTEREXAMPLE`, `ERROR` | Missing FVC budget; zero-flux trace \(z_i\) vs total \(\theta_i\); zero-flux gap vs full gap. Explicit finite positive spectra; report/285/287 + report E1. Confirmed. |
| Repaired `FT-W* ⇒ E` | `PROVED` (abstract/FVC); actual Wilson `OPEN` | Full gap \(\Delta_i\ge m\), total trace \(\theta_i(t_*)\le\Theta_i\), weighted budget \(\sum_iw_i2\log(1+\Theta_i e^{-m(\ell_0-t_*)})\le2/137\); uniform form \(30\log(1+\Theta e^{-m\tau})\le2/137\iff\Theta e^{-m\tau}\le\eta_*=e^{1/2055}-1\). Sharpness repaired in A1. |
| `SC-W` as written | `ERROR`/`QUANTIFIER ERROR`; repaired `PROVED-CONDITIONAL`; Wilson `OPEN` | SDPI-rate form sufficient, not equivalent to `(H2)`; \(O(1/n_j)\) constants must be uniform in level \(j\), torus, cutoff. Fact-level counterexample \(\beta_j-1=1=O(1/n_j)\) with \(K_j=n_j\) gives product \(2^k\). report F2 / report E2 confirmed. |
| Forward separator compact \(G\) | `PROVED` class theorem; `COUNTEREXAMPLE` in constrained pure-link class; actual Wilson `OPEN` | \(E'+FVC+(H1)+\)rank-one/RP does not imply `(H2)_diag`; sharpened \(E'=0\), \(C_A=\infty\) at top step; full fine `BP` fails. No finite-\(C_A\) bound needed. |
| Reverse separator finite \(G\) | `PROVED` class theorem; `COUNTEREXAMPLE` in flat-refinement class; actual Wilson `OPEN` | \(D=15\log(N_G/|G|)\); `(H2)` \((1,1,1)\); `BP_loc(n_k,1)`; `BP`/`(H1)` fail. A3 removes redundant threshold clause. |
| `(H1)+(H2)+BP_loc ⇒ E` | `OPEN` (for actual Wilson and pure-link gauge) | Single-orbit control \(D=-15\log|G|\) (RP lost), trivial group \(D=0\); no counterexample with `(H1)` and `(H2)+BP_loc` failing E. |
| Trace/multiplicity budget | `PROVED` abstract | Gap \(m\) + excited multiplicity \(M\) at box \(S\) gives \(D\le30\log(1+M e^{-mS})\le D_*\) when \(S\ge m^{-1}\log(M/\eta_*)\); \(E\Rightarrow\theta_i(S)\le f^{-1}(2/137)=0.007353207\ldots\). Actual Wilson uniform \(M\) not known. |
| Cubic Walsh / `TRACE_TWIST` input | `VERIFIED` finite algebra | Re-derived in A4; report E9 gap closed. |

---

## 3. External scope integration (verified report survey; credit ledger)

Snapshot used: report report, 2026-12-23 04:20Z; raw evidence and 97-check log in `the working archive`. All external claims below are `FACT`/`QUOTE`/`ASSESSMENT` as labelled by report, not independently re-proved here; no external item closes or directly bounds `E`, `(H1)`, `(H2)`, `P`, `SC-W`, or `FT-W*` for actual 4D Wilson.

- **Clay status:** official problem page still "Unsolved"; no proof known (`FACT`).
- **KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25):** third validates the Lean formalization "according to the problem statements which are standard"; fourth says the formal theorem was initially "a bit too weak" and that the group used stronger tests; release "not an endorsement". No mass gap (`QUOTE`).
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; `submissions/openai-20261028/submission`): Wightman QFT from 4D Wilson lattice for every simple compact \(G\); explicitly **no unique infinite-volume limit and no mass gap** (`FACT` tree/counts; `QUOTE` limits). Related `an external public claim-YM-20261028` at `3456e5e`, `an external public claim-YM-20261104`, QCD and chiral packages are related existence work, not the Millennium problem.
- **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification/reading project, not a proof; issue #8 isolated Linux replay/mode separation; issue #11 Alpöge-Sussman full build ~9h54m, standard axioms, SU(2), one observable, subsequential, no mass gap; frozen statement satisfied by a free field. Used only for statement-fidelity/verification-protocol context; no gap input (`FACT`/`QUOTE`).
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (commit `3932084a`, 2026-11-21; **license None**): SU(2), subsequential, one observable, OS axioms; authors say not satisfactorily vetted; no gap. **Cite only; do not copy files** (`FACT`; claims `CLAIMED`).
- **Cohen, "One phase or many?" (2026-11-27):** in an external public claim's public hierarchy Lean proves equivalences one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; does not settle uniqueness; no mass gap. Relevant only as statement-fidelity vocabulary for uniqueness/holonomy degeneracy; does not supply `SC-W`/`FT-W*` (`CLAIMED`, not replayed).
- **Adjacent lower-dimensional/strong-coupling results (not 4D input):** Goldstein-Guevara scalar QED3/3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; full Lean, no hypotheses, Hardy gap and non-free 4-point; not pure 4D YM); Francescato 3D SU(2) Wilson at all couplings (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0; arithmetic/implementation certificate hypotheses; 3D); Piazza-Shen 2D SU(N) LSI all couplings (arXiv:2610.35286); Shen anisotropic semi-strong couplings (arXiv:2611.39042); rStation strong-coupling/LSI/purity papers #2/#4/#10/#11/#19/#20 (AI-generated, unrefereed, no explicit licence; cite only; fixed spacing); arhancanli/yang-mills-mass-gap (conditional reduction, threshold 0.058, "mass gap NOT proved", no licence; cite only); Smith, One Cube, v4 six-author, da Silva, SYLforge, Rémondière, Maloney, George, Agience/Sessford: conditional reductions with open input; none supplies actual-Wilson `E`/`(H2)`/`FT-W*` (`CLAIMED`/`UNREFEREED`).
- **Conclusion (`ASSESSMENT`):** No external theorem or verified Lean result changes any status in this report: `SC-W` and `FT-W*` remain `OPEN` for actual Wilson; our red-team findings concern internal algebra/quantifier hygiene and the finite-group/constrained separators only. External sources are credited with URL/commit/licence above; unlicensed repositories are cite-only and no files were copied.

---

## 4. Reproducibility and checks

- Run: `python3 checks.py > checks.log` in this slot directory (Python 3.9 stdlib only: `math`, `fractions`, `itertools`, `random` with seed 343; deterministic).
- `checks.log` ends with `ALL CHECKS PASSED`; 65 `PASS` / 0 `FAIL`, exit 0.
- Coverage: §0 FVC/(B_*) constants; §1 Walsh dictionary, LP constants, thresholds; §2 \(8\times8\) extremal kernels, \(K_7\) window/bad endpoint, root positivity; §3 single-cubic necessary/sufficient samples, boundary tensor kernels, H1 target witness; §4 report example and quantifier failure, repaired near-threshold sharpness families; §5 finite-group commuting-tuple counts (\(D_4,Q_8,S_3,A_4,2T\) and cyclic), universal threshold, 2D flat-count brute checks.

## 5. OPEN / blockers / non-claims

1. **Actual 4D SU(2) Wilson:** `E`, FVC, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W`, `FT-W*`, `(B_*)`, mass gap and Clay problem all `OPEN`. No actual-Wilson counterexample or proof is supplied; separators are constrained flat/layered pure-link measures, not finite-β isotropic Wilson Gibbs measures.
2. **A1/A2 repairs** are corrections to the sharpness/H1 wording in the internal records; they do not validate any actual-Wilson hypothesis. A3/A4 are finite algebra/constrained-class results.
3. **External survey** is a bounded snapshot (`FACT`/`CLAIMED` as reported); external AI-generated or unrefereed claims are not endorsed; no Lean replay or peer review was performed here.
4. **Blockers:** none for this audit. Ready for the permanent integrator; public submission uses `the release process/submit_public.py --wave report --slot report` only (never the public repository edits).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
