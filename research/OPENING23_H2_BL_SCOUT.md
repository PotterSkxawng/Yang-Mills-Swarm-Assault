# Opening 23 scout report: H2 without uniform BL, exact 1D Ising / 2D Z2 separators, and rational certificates

**Wave report · slot report (S Scout) · snapshot 2026-12-23**
**Scope:** consolidate the exact operator framework, 1D Ising all-\(L\) BL divergence, 2D \(\mathbb Z_2\) tube tests, boundary-rank counterexamples, and normalized \((X_{\rm avg})\) testbeds; separate BL from H2 precisely; record new exact rational checks.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Finite toys/sub-legal tori are never promoted to 4D Wilson theorems.

---

## 0. Verdict

1. **Actual 4D SU(2) Wilson `(H2)`, uniform `(BL)`, and \(p=1\) `(X_avg)` at any \(\beta_W>0\) remain `OPEN`.** No 4D Wilson proof or counterexample is claimed here; no breakthrough result is claimed.
2. **Exact algebra is settled (`PROVED`).** With \(D_x=(I-P_T)M_x(I-P_T)\), \(S=\sum_xD_x\), \(A=\sum_x(I-P_T)\):
   \[
   0\preceq D_x\preceq I-P_T,\qquad S\preceq A\preceq |X'|I,\qquad
   (X_{\rm avg})(\varepsilon)\iff S\preceq\varepsilon A,\qquad \varepsilon_X\le1\ \text{universally}.
   \]
   `(BL)(C_∂)+(BP_f)(ϖ)` implies `(X_avg)` with \(\varepsilon_X\le C_∂/(\varpi n')\). Conversely, if `(X_avg)` holds with \(\varepsilon_X\le B/n'\), then
   \[
   \|S\|\le \frac{B}{n'}|X'|=B\Big(\frac{2L}{n'}\Big)^4n'^3=16\lambda^4 B\,n'^3,\qquad \lambda=L/n'\ge1+4/n'.
   \]
   On the minimal torus \(L=n'+4\): \(C_∂\le B(2+8/n')^4\le256B\) (`256` at \(n'=4\), strictly decreasing to the unattained limit `16`). On fixed \(n'\), \(L\to\infty\), the bound grows like \(L^4\); hence on bounded-aspect tori \(p=1\) `(X_avg)` cannot bypass `(BL)`, while on unbounded aspect `(BL)` is strictly stronger.
3. **1D Ising product-block (`PROVED` asymptotic; independent exact rational checks below).** For \(t=\tanh\beta\in(0,1)\), \(F=\prod_yc_y\),
   \[
   \mu^c(c)\propto\prod_y(1+tc_y)\,(1+t^LF(c)),\qquad
   q_n(t)=\lim_{L\to\infty}\frac{\langle F,S_LF\rangle}{L}
   =\frac{t^{2n}[(t-t^{2n+1})^2+(1-t^{2n+2})^2]}{1-t^{4n+2}}>0.
   \]
   With \(a_n(t)=2-t^{2n}(1+t^2)\), \(\|S_L\|\ge\langle F,S_LF\rangle\to\infty\) linearly, so **uniform-in-\(L\) `(BL)` fails for every \(\beta>0,n\ge1\)**. On the same mode \(\langle F,S_LF\rangle/\langle F,A_LF\rangle\to r_n(t)=q_n(t)/a_n(t)\in(0,1)\), independent of \(L\), while universal \(S\preceq A\) gives \(\varepsilon_X(L)\le1\). All-\(L\) uniform full \(\varepsilon_X\) / H2 constants remain `OPEN` (finite-\(L\) numerics support them).
4. **Boundary-rank `q²=4` claim is false (`COUNTEREXAMPLE`, exact rational certificate).** At \(L=4,n=1,t=1/10\), exact \(\mathbb Q\)-rank \(D_x\) is `8` (aligned) and `4` (staggered), matching \(2^{L-|T|}\), not `≤4`; `g_x=(I-P_T)F` for \(F=c_0c_1\), \(T=\{0\}\) explicitly depends on \(c_1\notin T\). Only the full-exterior frame is valid.
5. **Normalized `(X_avg)` tests.** Product-Gaussian single-block value
   \[
   \rho_d(n')=1-\Big(\frac{n'}{n'+1}\Big)^d=\frac{s_d(n')}{(n'+1)^d}=\frac{d}{n'}+O(n'^{-2}),\qquad s_d(n')=(n'+1)^d-n'^d,
   \]
   is exact. Exhaustive enumeration here gives \(\max_O S(O)/A(O)=\rho_d(n')\) exactly for \((d,L,n')=(2,2,2)\), \((2,2,3)\), \((2,3,2)\) (511 subsets), \((3,2,2)\) (255 subsets), and separated \(2\times2\) blocks saturate \(\rho_2(2)=5/9\). General-\(d\) all-\(L\) inequality \(S(O)\le\rho_d(n')A(O)\) remains `OPEN`.
6. **2D \(\mathbb Z_2\) tube - exact rational finite certificates (new).** At \(m=\tanh\beta=1/2\), base-link cube \(n'=2\), sub-legal tube \(L_x\times2\) (`TOY`), exact `Fraction` bilinear matrices and exact rational PSD/generalized-eigen certificates give
   \[
   L_x=4:\ \|S\|=\frac{128}{273},\ \varepsilon_X=\frac{16}{273};\qquad
   L_x=6:\ \|S\|=\frac{64}{91}=\frac{192}{273},\ \varepsilon_X=\frac{16}{273}.
   \]
   These upgrade the previously floating rows (\(\|S\|=32L_x/273\), \(\varepsilon_X=16/273\)) to exact finite rational identities for \(L_x=4,6\); all-\(L_x\) proof remains `OPEN`.

---

## 1. Rigorous separation status: BL versus H2 / `(X_avg)`

- **Proved implications:** `(BL)+(BP_f) ⇒ (X_avg)` with \(\varepsilon_X\le C_∂/(\varpi n')\); `(X_avg)(B/n') ⇒ (BL)` with \(C_∂\le16\lambda^4B\). On constant-aspect tori these are equivalent up to explicit constants; on growing aspect the direction `(X_avg)⇒(BL)` degrades as \(L^4\).
- **H2:** exact Schur/compressed inequality \(C_A^{-1}\Pi_V+C_B^{-1}T_c\preceq L'\); no implication `(H2)⇒(BL)` or `(H2)⇒p=1 (X_avg)` is proved. The full-space equivalence to compressed gauge-invariant H2 requires the extra pure-sector floor \(C_A\ge1/\lambda_{\min}^\perp\); the physical H2 statement lives on the gauge-invariant subspace.
- **Rigorous local scalar separator (`PROVED`, quoted):** 1D product-block Gaussian has all-\(L\) \((X_{\rm avg})\) with sharp \(p=1\) constant \(\varepsilon_X=1/(n'+1)\), while isolated blocks give \(\|S\|\ge\lfloor L/(n+1)\rfloor\to\infty\). This is local, finite-range, reflection-positive, but scalar (not group/Haar Wilson).
- **1D Ising:** BL divergence is proved; `ε_X≤1` and the \(L\)-independent mode ratio \(r_n(t)\) are proved; full all-\(L\) uniform `ε_X` and H2 constants are `OPEN`/numerical. Thus the all-\(L\) interacting-Ising H2 separator is not yet a theorem; do not overstate it.
- **2D Z2 tube:** finite exact rational certificates at \(L_x=4,6\) confirm the floating pattern where `ε_X` stays constant while \(\|S\|\) grows; all-\(L_x\) analytic proof is `OPEN`; geometry is sub-legal `TOY`, not Wilson.

---

## 2. Checks performed in this slot

Pure Python 3 stdlib; exact `Fraction` arithmetic except where labelled float. All under `the working archive`; `checks.py` → `checks.log` gives **49 PASS / 0 FAIL**.

- **1D Ising exact checks:** exact brute-force fine enumeration \(M=8\) matches the coarse law at \(t=1/10,1/3,1/2\); exact bilinear \(S,A,D_x\) satisfy PSD \(S,A,A-S\), \(\operatorname{rank}A=15\), \(A\mathbf1=0\), exact \(\mathbb Q\)-ranks \(D_x=[8,4,\ldots]\), and exact \(\langle F,SF\rangle,\langle F,AF\rangle\) matching the closed finite-\(L\) formulas for \(n=1,2\). Exact finite-\(L\) lower bound holds; exact rational ratios include \(r_1(1/10)=10301/2030301\approx0.0050736319\), \(r_1(1/3)=109/1729\approx0.0630422209\), \(r_2(1/3)=9181/1335961\approx0.0068722066\), \(r_1(1/2)=29/189\approx0.1534391534\). Exact \(q_n(t)\) identity and SOS positivity hold for 36 rational \((t,n)\). Exact rational values confirm \(g_x\) non-measurability.
- **No-bypass arithmetic:** exact \((2+8/n')^4\) table for even \(n'=4..128\), max `256`, limit `16`; exact \(16\lambda^4\) scaling; conditional H2 chain exact algebra (with threshold correction \(N_0=(E+\sqrt{E^2+2B})^2\) for tiny \(B<1\); physical \(B\ge1\) unaffected).
- **Gaussian exhaustive checks:** described in §0 item 5.
- **2D Z2 exact certificates:** exact enumeration over fine gauge orbits (\(2^{2L_x+1}\)); at \(L_x=4\) (`nc=8`) exact kernel vector \([225,225,-289,-289,-289,-289,225,225]\) for \(\lambda=128/273\) and \([1,1,0,0,0,0,0,0]\) for \(\varepsilon=16/273\); at \(L_x=6\) (`nc=16`) exact kernel vector \([-225,-225,289,289,289,289,-289,-289,289,289,-289,-289,-289,-289,225,225]\) for \(\lambda=64/91\) and \([1,1,0,\ldots,0]\) for \(\varepsilon=16/273\). Exact rational PSD certificates \(\lambda D-S\succeq0\), \(\varepsilon A-S\succeq0\) and \(A\succeq0\) (ranks \(15,7\) respectively at \(L_x=6\)) verify both values; reproducible via `src/z2_exact.py` and `src/cert_z2.py` (logs `logs/cert_z2_L4.log`, `L6.log`).

---

## 3. External calibration and credits

- **Yi Yu, Zenodo 25530047** (2026-12-22; **no licence listed → cite only, do not copy**; AI agents; fixed spacing \(\beta=6\)): certified SU(3) plaquette bounds \(0.262983\le P\le0.721948\) all translation-invariant Gibbs states, narrower \(0.428520\le P\le0.638572\) under RP/loop equations & uniqueness, via exact rational certificates/two checkers. **No continuum/gap and no input to 4D H2/BL**; useful only as a certificate-packaging model. Not downloaded or replayed here.
- **rStation** (<https://rstation.ai/problems/yang_mills/papers>, 20 AI-generated preprints, no explicit licence, unrefereed): strong-coupling LSI/uniqueness/purity claims (#2/#4/#10/#11/#19/#20), fixed spacing, not 4D weak-coupling H2/BL inputs; `CLAIMED`.
- **Other sources (cite-only/context):** an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/gap); Alpöge-Sussman `Yang--Mills-LLM-experiment` (no licence; cite only; existence only); Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11; Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; not 4D); Piazza-Shen arXiv:2610.35286 (2D LSI); Grover arXiv:2611.07400; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Francescato Hexagon 2612.00919v3/2612.03348v2 (3D); arhancanli/yang-mills-mass-gap (no licence, conditional WIP). None supplies a usable 4D weak-coupling H2/BL estimate.

---

## 4. Top three concrete attacks

1. **Prove all-\(L\) uniform `ε_X` / H2 constants for 1D Ising.** Target `ε_X(L)≤ρ<1` uniformly in \(L\) (or `C_A^{min},C_B^{sep}` \(L\)-uniform) at fixed \(\beta,n=1\). Use the exact coarse-law fact that the interior law given exterior depends on the exterior only through the parity product \(C_{\rm out}=\prod_{j\notin T}c_j\); reduce \(D_x\le\rho^2(I-P_T)\) to a small boundary-state/transfer-matrix contraction (numerical limits \(\rho^2_{\rm even}\to2/9,\rho^2_{\rm odd}\to5/9\) as \(\beta\to\infty\)). Would make the interacting 1D separator fully rigorous.
2. **Prove or refute the general-\(d\) product-Gaussian inequality** \(S(O)\le\rho_d(n')A(O)\) for all \(O\subseteq\mathbb Z_L^d\), with \(\rho_d=1-(n'/(n'+1))^d\). Known exhaustive checks only small \(d,L\); try induction/charging/incremental \(\Delta S/\Delta A\le\rho_d\), or exact search at \(d=2,L=4\) / \(d=4,L=2\) for a counterexample. Would give sharp \(L\)-uniform \(p=1\) `(X_avg)` constant \(d+O(1/n')\) in a local RP scalar model in 4D geometry.
3. **Prove all-\(L_x\) exact formula for the 2D \(\mathbb Z_2\) tube** at \(m=1/2\), \(\|S\|=32L_x/273\), \(\varepsilon_X=16/273\) (general \(m\) if possible). Exact \(L_x=4,6\) certificates exist; compute exact/rational \(L_x=8\), inspect parity-weight structure of coarse weights and observed block-tridiagonal/Fourier structure, and prove PSD of \(\varepsilon A-S\) for all even \(L_x\). Would give an analytic gauge-model separator; still sub-legal `TOY`, not 4D Wilson.

**Do not relaunch:** unweighted `(Loc)/(BC_K)/(WLE)` boundary routes and finite boundary-rank (`q²=4`) shortcuts; these are refuted/dead as stated. Direct 4D targets remain `(LD)+(SC)` at strong coupling or the exact Schur/fibre bound.

---

## 5. Files

`the working archive` (full report with status table and source map), `checks.py` → `checks.log` (49 PASS/0 FAIL), `src/z2_exact.py`, `src/cert_z2.py`, `logs/cert_z2_L4.log`, `logs/cert_z2_L6.log`. All code pure Python 3 stdlib, deterministic; no shared files or `the public repository` edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
