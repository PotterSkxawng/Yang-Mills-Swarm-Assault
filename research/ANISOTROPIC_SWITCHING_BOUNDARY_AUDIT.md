# Boundary-case and counterexample audit of anisotropic flux-vacuum switching: exact limits, erratum, and symmetry-protected versus thermal separation

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (finite-\(N\) Wilson algebra, every anisotropic rectangular box; conditional only on strict twist positivity \(r_k>0\), Smith Lemma 4.39): the zero-flux sector strictly dominates every individual nonzero sector, \(p_0-p_e=\frac14\sum_{k:k\cdot e=1}r_k>0\) for all \(e\ne0\), all shapes/aspects/\(\beta\), and under \(X\le c\) the shape-independent margin is \(p_0-p_e\ge r_{\min}=(1-\delta)/(1+\delta)=0.9997558742755549\ldots\). Hence **no flux-vacuum switching of sector weights exists in actual finite-\(N\) Wilson on any anisotropic box**.
  2. `COUNTEREXAMPLE` (positive-block/PSD class only, not entrywise-positive transfer): switching \(p_e>p_0\) forces some twist \(r_k<0\); the earlier seed example \(p_0=3/10,\ p_{100}=p_{010}=7/20\) has \(r_3=r_5=-2/5\). Entrywise-positive/reflection-positive data cannot switch.
  3. `PROVED` (reduced anisotropic free-rotor model, conditional on the seed's certified monotonicity of \(R(\kappa)\) for picking \(j_*\)): **complete boundary phase diagram** of \(F(x,r)=\theta_3(4x/r)^2\theta_3(4xr)(R(\kappa_{j_*})-1)\gtrless1\) on \(L=(1,1,r), T=1/2\), \(\kappa=(x/r,x/r,xr)\):
     - \(x\to0\) (\(\beta_{\rm eff}\to\infty\)): \(r_-(x)\sim (4/\pi)x^{1/3}\to0\), \(r_+(x)\sim c_+/x\to\infty\) with \(c_+=0.4982703142376498\ldots\) the unique solution of \((\pi/4)\theta_3(4c_+)=1\);
     - \(x\to\infty\) (\(\beta_{\rm eff}\to0\)): \(r_-(x)=1-\frac{\ln2}{8x}+O(x^{-2})\), \(r_+(x)=\sqrt2+\frac{e^{-2\sqrt2 x}}{4x}(1+o(1))\); \(F(\sqrt2)-1\sim4e^{-6\sqrt2 x}>0\), \(F(1)-1\sim2e^{-4x}>0\); the safe zero-flux island shrinks to \([1,\sqrt2]\);
     - fixed \(r\): \(0<r<1\) and \(r>\sqrt2\) each have one genuine thermal crossing (safe small \(x\) to switched large \(x\)); \(r=1\) and \(1<r\le\sqrt2\) are safe for all \(x>0\).
  4. `ERRATUM/ADJUDICATED` (asymptotic direction only): the reduced free-rotor switching seed states "as \(x\to0^+\) the prolate right boundary tends to \(\sqrt2\)". The direction is wrong: as \(x\to0\) the boundary diverges as \(c_+/x\); the \(\sqrt2\) limit is \(x\to\infty\) (\(\beta_{\rm eff}\to0\)), and the asymptotic \(F=1-2e^{-8\kappa}+2e^{-4\kappa r^2}+\cdots\) also belongs to large \(x\) (\(\kappa=x/r\) large). Finite-\(x\) roots, table, and counterexample are unaffected. Convention audit: with \(\lambda=L/T\), the anisotropic holonomy scaling, free-rotor calculus, and switching report formulas and code agree; no factor-2 error.
  5. `PROVED` (finite exact 2+1D Z2 transfer, toy testbed, 10 rectangular shapes): \(\operatorname{Tr}T_h=S_2(\beta_s)A_h(t)\) with \(A_h(t)=\sum_{m\in h}t^{|m|}\), \(t=\tanh\beta_t\). Exact rational Bernstein certificates prove \(A_{10}>A_{01}>A_{11}\) on all \(t\in(0,1)\) for \(L_x<L_y\) (transposed for \(L_y<L_x\); \(A_{10}=A_{01}>A_{11}\) on \(L_x=L_y\)) for \(1\times2,1\times3,1\times4,1\times5,2\times3,2\times4,3\times3,2\times5,2\times6,3\times4\). Hence single-time strict sector ordering and \(r_{11}<r_{10}<r_{01}\) (non-square) hold exactly for all couplings.
  6. `PROVED` exact limits (2+1D Z2): \(\beta_s\to0\) reduces all-\(n\) weights to \(A_h(t^n)\) (strict shortest-cycle dominance by claim 5); \(\beta_s\to\infty\) makes \(A\to2J\) rank-one and all-\(n\) weights proportional to \(A_h(t)^n\) (same dominance); \(\beta_t\to0\) kills nonzero blocks; \(\beta_t\to\infty\) makes all four blocks degenerate only in the unattained \(t=1\) limit.
  7. `NUMERICAL` enlarged red-team scan (2D Z2): independent implementation reproduces the seed rows; dense 2x3 full-spectrum checks at extreme \(\beta_s,\beta_t\) and scans over \(1\times L\), \(2\times5,2\times6,3\times4\), 2x2 extreme grid show **no counterexample** to the seed's shortest-cycle dominance/no genuine thermal-\(n\) switching; only square-torus \(L_x=L_y\) ties are symmetry-protected. Small-\(m\) Lanczos truncation was found to create spurious finite-\(n\) "switches"; dense full spectra refute them (boundary-case warning).
  8. `OPEN`: actual 4D SU(2) Wilson dynamics, actual \(z_N,r_{k,N},E_{e,0}\), continuum switching/budgets, and an all-\(n\) interior proof for the 2D Z2 model outside the exact \(n=1\)/limit theorems.
- **Scope:** exact finite-\(N\) Wilson algebra; reduced anisotropic free-rotor threshold model (not actual Wilson); exact finite 2+1D Z2 transfer matrices (toy/adjacent-dimension; not 4D SU(2)); no actual-Wilson counterexample or Clay claim.
- **Constants:** \(c=1/8192\), \(\delta=e^c-1=1.2207776338377108\times10^{-4}\), \(r_{\min}=0.9997558742755549\), \(r_{1c}=0.9999186247585183\), \(r_{\rm all}=0.9998604995860314\); free-rotor roots at \(\beta_{\rm eff}=4,2,1,\frac12,\frac14\): \((0.500035,8.044763)\), \((0.620266,4.130644)\), \((0.751479896920,2.28032845918)\), \((0.855918802748,1.57122273896)\), \((0.918506499635,1.42959957217)\) verified; \(c_+=0.4982703142376498\ldots\); \(x_c(r=2)=0.3012530401926599\ldots\); small-\(x\) coefficient \(4/\pi=1.273239544735\ldots\).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (42 PASS / 0 FAIL), `scratch2d.py`, `free_theta.py`, `scan_trace1.py`, supporting logs `asym3.log`, `verify_flags.log`, `boundary_shapes.log`, `free_prec.log`, `scan_trace1.log`.
- **One-line public summary:** Boundary-case audit of anisotropic flux-vacuum switching: actual finite Wilson boxes admit no sector-weight switching and have a shape-independent margin; the reduced free-rotor switch has a sharp phase diagram with limiting island [1,sqrt2] (correcting an asymptotic direction typo), while 2+1D Z2 dominance has exact Bernstein certificates and only symmetry-protected square-torus ties.
- **Opening exploited -> result -> ledger status change:** the seed shape-resolved 2+1D Z2 no-switching report and shape-orbit LP, the anisotropic free-rotor sector calculus and switching criterion, the actual-Wilson anisotropic no-switching theorem, and the tetragonal orbit dictionary -> exact finite-\(N\) uniform no-switching margin, complete free-rotor boundary phase diagram with erratum, exact Bernstein/limit theorems for 2+1D Z2 and refutation of Lanczos-induced apparent switches -> ledger item C04-L5 (anisotropic boxes and flux-vacuum switching) moves from seeded numerical/model impressions to a sharp boundary-classified verdict: actual-Wilson switching `PROVED` absent (conditional on \(r_k>0\)); reduced/free-rotor switching is genuine thermal-threshold but lives only in the scalar threshold \(\theta_e^{\rm exc}\), with exact phase boundary; 2+1D Z2 switching is only symmetry-protected/degenerate-limit; actual 4D SU(2) Wilson data remain `OPEN`.

---

## 1. Actual finite-\(N\) Wilson anisotropic boxes (`PROVED-CONDITIONAL` on \(r_k>0\))

Let \(p_e\ge0\), \(\sum_e p_e=1\), \(r_k=\sum_e\chi_e(k)p_e\). Walsh inversion gives, for \(e\ne0\),
\[
p_0-p_e=\frac14\sum_{k:k\cdot e=1}r_k.
\tag{1.1}
\]
For any finite-\(N\) Wilson box (any rectangular spatial torus, any aspect/anisotropy, any \(\beta\)), entrywise positivity of the transfer kernel and permutation \(C_k\) give \(r_k>0\) (Smith Lemma 4.39 lineage). Hence \(p_0>p_e\) for every \(e\ne0\): **no flux-vacuum sector-probability switch can occur at finite \(N\) on any anisotropic box**. Changing shape or coupling can only move which *nonzero* sector is second; it cannot make a nonzero sector beat zero flux.

Under \(X=\log Z\le c=1/8192\), \(p_{\rm flux}\le\delta/(1+\delta)\), \(p_0\ge1/(1+\delta)\), and for every \(k\ne0\)
\[
r_k=1-2\sum_{e:k\cdot e=1}p_e\ge1-2p_{\rm flux}\ge\frac{1-\delta}{1+\delta}=r_{\min}=0.9997558742755549\ldots
\]
independent of shape, aspect ratio, anisotropy and \(\beta\). Four terms in (1.1) give
\[
p_0-p_e\ge r_{\min}=0.9997558742755549\ldots\qquad(e\ne0).
\tag{1.2}
\]
This is a shape-independent margin; exact rational lower bounds are verified in `checks.py` section S1.

**Positive-class separation (`COUNTEREXAMPLE` only in signed/PSD block class).** The seed switching example \(p_0=3/10,\ p_{100}=p_{010}=7/20\) indeed has \(p_e>p_0\), but its twists include \(r_{110}=r_{111}=-2/5<0\). Conversely, if all \(r_k>0\), (1.1) forbids switching; whenever some \(p_e>p_0\), (1.1) forces \(\sum_{k:k\cdot e=1}r_k<0\), hence at least one negative twist. Any entrywise-positive transfer matrix (actual Wilson; free rotor; 2+1D Z2 transfer) has \(r_k>0\) and cannot switch. Thus "positive-block switching" is not realizable in the entrywise-positive class.

---

## 2. Reduced free-rotor switching: boundary phase diagram and erratum

For \(L=(1,1,r)\), \(T=1/2\), \(\beta_{\rm eff}\), \(x=1/(4\beta_{\rm eff})\), \(\lambda=L/T=(2,2,2r)\), the anisotropic holonomy scaling gives
\[
\kappa_1=\kappa_2=\frac{x}{r},\qquad \kappa_3=xr,\qquad
\theta_0^{\rm exc}=\frac{P-1}{2},\quad
\theta_e^{\rm exc}=\frac P2\prod_{j:e_j=1}R(\kappa_j)-1,
\]
so with \(R(\kappa)=e^\kappa\theta_2(4\kappa)/\theta_3(4\kappa)\in(1,2)\) strictly increasing (seed-certified),
\[
F(x,r):=\theta_3\!\left(\frac{4x}{r}\right)^2\theta_3(4xr)\Bigl(R(\kappa_{\min})-1\Bigr),
\qquad
\theta_e^{\rm exc}<\theta_0^{\rm exc}\iff P\Bigl(\prod_{j\in e}R(\kappa_j)-1\Bigr)<1,
\tag{2.1}
\]
where \(\kappa_{\min}=x/r\) for \(r>1\) (doublet \(\{100,010\}\)), \(\kappa_{\min}=xr\) for \(r<1\) (singleton \(\{001\}\)), and all three equal for \(r=1\). Zero flux is the cheapest scalar vacuum threshold iff \(F>1\). The exact phase boundary \(F=1\) is a smooth curve \(r_\pm(x)\); `checks.py` section S3 and `asym3.log` verify the following boundary structure.

**Theorem 2.1 (`PROVED` asymptotic expansions; boundary brackets `NUMERICAL`/certified).**
1. **Small \(x\to0\) (beta_eff to infinity, island expands to all fixed shapes).**
   \[
   r_-(x)=\frac{4}{\pi}x^{1/3}\bigl(1+o(1)\bigr)\to0,\qquad
   r_+(x)=\frac{c_+}{x}\bigl(1+o(1)\bigr)\to\infty,
   \]
   where \(c_+=0.498270314237649830\ldots\) is the unique positive solution of \((\pi/4)\theta_3(4c_+)=1\). Numerically at \(x=10^{-3}\): \(xr_+=0.498271474\), \(r_-/x^{1/3}=1.27318551\) versus \(4/\pi=1.27323954\); at \(x=10^{-4}\): \(xr_+=0.498270326\), \(r_-/x^{1/3}=1.27323704\).
2. **Large \(x\to\infty\) (beta_eff to zero, island shrinks to \([1,\sqrt2]\)).**
   \[
   1-r_-(x)=\frac{\ln2}{8x}+O(x^{-2}),\qquad
   r_+(x)=\sqrt2+\frac{e^{-2\sqrt2 x}}{4x}\bigl(1+o(1)\bigr),
   \]
   with \(F(\sqrt2)-1=4e^{-6\sqrt2 x}(1+o(1))>0\) and \(F(1)-1=2e^{-4x}(1+o(1))>0\). Both \(r=1\) and \(r=\sqrt2\) are safe at every finite \(x>0\); the limiting safe interval is \([1,\sqrt2]\). Table: \(x=5\): \(r_-=0.9828214508\), \(r_+=1.4142135984\), ratios to the asymptotic forms \(0.99134\) and \(1.00000037\); \(x=10\): \(r_-=0.9913731949\), \(r_+=1.4142135624\).
3. **Fixed-\(r\) phase classification.** For \(0<r<1\): \(F>1\) for \(x<x_-(r)\) and \(F<1\) for \(x>x_-(r)\) (one genuine thermal crossing). For \(r=1\) and for \(1<r\le\sqrt2\): \(F>1\) for all \(x>0\) (no crossing). For \(r>\sqrt2\): \(F>1\) for \(x<x_+(r)\), \(F<1\) for \(x>x_+(r)\) (one genuine thermal crossing). In particular \(r=2\) has the single crossing \(x_c(2)=0.3012530401926599\ldots\) (the \(T_1\) root), while \(r\in(1,\sqrt2]\) never switches; e.g. \(r=1.2\) stays safe for \(x=0.1,1,10\), \(r=1.42\) crosses between \(x=1\) and \(2\), and \(r=0.5\) crosses between \(x=0.05\) and \(0.1\).

**Symmetry-protected versus genuine thermal ties.** At \(F=1\), zero flux and the weight-one sector \(\{j_*\}\) have equal \(\theta^{\rm exc}\) (verified to \(<10^{-12}\) at the computed root in `checks.py`). This is a codimension-one **genuine thermal threshold crossing**, not related by any residual symmetry: zero flux and nonzero flux carry different centre charge. By contrast, ties among nonzero weight-one sectors occur exactly when two/three minimal \(\kappa_j\) coincide (two equal shortest sides for \(r>1\), or the cube \(r=1\)); those are residual \(S_2/S_3\) permutation symmetry (symmetry-protected), not thermal transitions. Multi-flux sectors are never the cheapest nonzero sector since \(R_e=\prod_j R(\kappa_j)>R(\kappa_j)\).

**ERRATUM to the free-rotor switching seed, section 0 item 3 (direction of limit).** The seed writes: "as \(x\to0^+\) the prolate right boundary tends to \(\sqrt2\) (asymptotically \(F=1-2e^{-8\kappa}+2e^{-4\kappa r^2}+\cdots\) at the boundary \(r=\sqrt2\) is \(1+4q^3+\cdots>1\))". The direction is wrong: as \(x\to0\) one has \(r_+(x)\sim c_+/x\to\infty\), not \(\sqrt2\); the \(\sqrt2\) limit and the quoted asymptotics occur as \(x\to\infty\) (\(\beta_{\rm eff}\to0\)), equivalently \(\kappa_{\min}=x/r\to\infty\). The finite-\(x\) root table, the counterexample at \(r=1/2\), the theorem (0.1), and the proof are unaffected. We also checked the convention chain across the anisotropic holonomy scaling, free-rotor calculus, and switching reports and code: if \(\lambda=L/T\), then \(\kappa_j=x\,2\lambda_j^2/(\lambda_1\lambda_2\lambda_3)=(x/r,x/r,xr)\) for \(T=1/2,\ L=(1,1,r)\); the printed formula (0.2) and code agree (no factor-2 erratum; setting \(\lambda=L\) at \(T\ne1\) would be a misreading).

---

## 3. Exact 2+1D Z2 anisotropic transfer red-team (toy; not 4D SU(2))

**Independent model and trace identities.** On a rectangular \(L_x\times L_y\) spatial torus with temporal coupling \(\beta_t\), spatial coupling \(\beta_s\), cycle space \(B\oplus H\) (\(|B|=2^{V-1}\), \(H=\mathbb Z_2^2\)), the transfer matrix is block-diagonal: \(T_h=A D_h A\) with \(A\) XOR-convolution by \(d_A[b]=\sum_{\partial S=b}\mathrm{th}^{|S|}\), \(\mathrm{th}=\tanh(\beta_s/2)\), and \(D_h=\mathrm{diag}(\mathrm{th}_t^{|m|})\), \(\mathrm{th}_t=\tanh\beta_t\) (common \(\cosh\) factors cancel in sector fractions). Then exactly
\[
\operatorname{Tr}T_h=S_2(\beta_s)\sum_{m\in h}t^{|m|}=:S_2 A_h(t),
\qquad S_2=\sum_b d_A[b]^2>0,
\tag{3.1}
\]
and \(\operatorname{Tr}T_h^2\) is computed by FWT convolution (`scratch2d.py`; verified against dense matrix traces in `checks.py` section S2). Therefore at \(n=1\) the sector-weight ordering depends only on \(\beta_t\), not on \(\beta_s\).

**Theorem 3.1 (`PROVED` finite exact).** For each shape \((L_x,L_y)\in\{(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(3,3),(2,5),(2,6),(3,4)\}\) and all \(t\in(0,1)\), exact rational Bernstein-basis certificates show the homology trace differences are nonnegative on \([0,1]\) and not identically zero: \(A_{10}>A_{01}>A_{11}\) for \(L_x<L_y\), transposed for \(L_y<L_x\), and \(A_{10}=A_{01}>A_{11}\) for \(L_x=L_y\). (29 shape/pair certificates; exact integer histograms, `checks.py` section S2.) Consequently at \(n=1\):
- \(p_{10}>p_{01}>p_{11}\) for \(L_x<L_y\), hence \(r_{11}<r_{10}<r_{01}\) exactly for all \(\beta_s,\beta_t>0\);
- on square tori \(p_{10}=p_{01}>p_{11}\), hence \(r_{10}=r_{01}>r_{11}\);
- the zero-flux block always dominates strictly at finite coupling.

**Theorem 3.2 (`PROVED` exact limit regimes, all \(n\)).**
1. \(\beta_s\to0\): \(A\to I\), \(T_h\to D_h\), \(T_h\) diagonal with entries \(t^{|m|}\), so \(Z_h(n)=\sum_{m\in h}t^{n|m|}=A_h(t^n)\). By Theorem 3.1 the shortest-cycle sector strictly dominates for every \(n\ge1\) and every \(t\in(0,1)\).
2. \(\beta_s\to\infty\): \(d_A[b]\to2\), \(A\to2J\) rank-one, \(T_h\to4\,J D_h J=4(\sum_{m\in h}t^{|m|})J\), so only the top eigenvalue survives in each block and \(Z_h(n)\propto A_h(t)^n\); again shortest-cycle sector dominates for every \(n\).
3. \(\beta_t\to0\): \(t^{|m|}\to0\) for every non-contractible cycle \(m\), so \(T_h\to0\) for \(h\ne0\); trivial sector dominates.
4. \(\beta_t\to\infty\): \(t^{|m|}\to1\) and all four blocks approach the same \(A^2\); this is an unattained degenerate \(t=1\) limit, not a finite-coupling switch. At every finite \(t<1\), Theorem 3.1 remains strict.

**Numerical enlarged red-team scan (`NUMERICAL`).** `scan_trace1.py` (exact n=1 histograms) and `boundary_shapes.log` scan \(1\times2\) through \(1\times6\), transposes \(3\times1,3\times2\), and \(2\times5,2\times6,3\times4\) across \(\beta_t\in[0.05,6]\); `scratch_moments.py` checks exact factorial-moment expansions at \(t=1\); `checks.py` runs an extreme 2x2 dense full-spectrum grid. Dense full-spectrum 2x3 checks at extreme couplings (`verify_flags.log`: \((\beta_s,\beta_t)=(0.01,2.5),(0.05,1.8),(0.05,4),(0.01,1.8),(0.02,2.5)\), \(n=1\ldots10^6\)) show the shortest-cycle sector \((1,0)\) dominates at every \(n\), with \(p_{01}>p_{11}\) throughout. The only dominance ties are square-torus \(L_x=L_y\) symmetry ties \((1,0)\leftrightarrow(0,1)\); coupling anisotropy never changed the dominant sector in any tested point.

**Boundary-case method warning.** On near-degenerate small-\(\beta_s\) points, a small-\(m\) Lanczos truncation (\(m=18\) of \(B=32\)) produced spurious apparent finite-\(n\) "switches" and apparent \(p_{11}>p_{01}\) at \(n=3,4\) (because \(n=3,4\) weights all 32 eigenvalues). Dense full-spectrum Jacobi verification refuted every such flag: all were truncation artifacts, not genuine thermal switching (`verify_flags.log`). Reproducible 2D Z2 red-teaming therefore needs exact traces at \(n=1,2\) plus dense/full spectral data or rigorous Ritz-error bounds before declaring a finite-\(n\) switch.

---

## 4. Verdict summary and remaining `OPEN` items

| Question | Verdict | Label |
|---|---|---|
| Actual finite-\(N\) Wilson anisotropic-box sector-weight switching | Impossible; \(p_0-p_e>0\), and \(\ge r_{\min}\) under \(X\le c\), shape-independent | `PROVED-CONDITIONAL` on \(r_k>0\) |
| Positive-block switching realizability | Requires a negative twist; not entrywise-positive realizable | `COUNTEREXAMPLE`/`PROVED` algebra |
| Free-rotor scalar-threshold switching \(F=1\) | Genuine thermal codim-1; exact phase boundaries \(r_\pm(x)\), limiting island \([1,\sqrt2]\) at \(x\to\infty\), island expands to all fixed shapes at \(x\to0\) | `PROVED` asymptotic + `NUMERICAL` certified |
| Prolate right boundary as \(x\to0^+\) | Direction erratum: \(\sqrt2\) is the \(x\to\infty\) limit; as \(x\to0\), \(r_+\sim c_+/x\to\infty\) | `ERRATUM/ADJUDICATED` |
| 2D Z2 shortest-cycle dominance at \(n=1\) | Exact all-coupling for 10 finite shapes via Bernstein certificates | `PROVED` finite exact |
| 2D Z2 all-\(n\) dominance in \(\beta_s\to0,\infty\) limits | Exact; reduces to Theorems 3.1/3.2 | `PROVED` limit theorems |
| 2D Z2 interior finite-\(n\) swapping | No counterexample in enlarged scans; only square-torus symmetry ties; small-m Lanczos flags are artifacts | `NUMERICAL` (no counterexample) |
| Actual 4D SU(2) Wilson dynamics, \(z_N,r_{k,N},E_{e,0}\), continuum switching | Untouched | `OPEN` |

**No counterexample was found** to (i) the seed shortest-cycle dominance/no-genuine-switching claim in the enlarged 2D Z2 domain, (ii) the earlier actual-Wilson no-switching theorem, or (iii) the finite-\(x\) free-rotor roots/counterexample. The delivered red-team changes are: the exact free-rotor boundary phase diagram plus the limit-direction erratum; exact Bernstein/limit theorems for 2D Z2 (strengthening numerical claims to exact finite statements in the tested shapes and limits); the uniform actual-Wilson anisotropic no-switching margin; the negative-twist necessity for positive-block switching; and the Lanczos truncation artifact warning.

---

## 5. Reproducibility

Run from the slot directory:
```
python3 checks.py > checks.log    # pure stdlib, deterministic; SUMMARY PASS / FAIL
```
`checks.py` uses `scratch2d.py` (independent FWT cycle-space construction, exact trace/trace-square formulas, dense Jacobi/Lanczos) and `free_theta.py` (robust modular-transform Decimal theta functions). Supporting logs: `asym3.log` (boundary asymptotics/phase signs), `verify_flags.log` (dense 2x3 full-spectrum refutation of Lanczos flags), `boundary_shapes.log` (1xL and larger-shape scans), `scan_trace1.log` (n=1 trace histograms), `free_prec.log` (high-precision roots at small/large x). `checks.py` covers constants, actual-Wilson/positive-class separation, 2D Z2 identities/Bernstein certificates/limit checks/reproduction, and free-rotor criterion/roots/ties/boundary asymptotics/erratum.

**Labels (final):** `PROVED`: finite-\(N\) actual-Wilson alphabet identities/margins; reduced-model boundary asymptotics; finite exact 2D Z2 Bernstein/limit theorems. `PROVED-CONDITIONAL`: actual-Wilson strict twist positivity \(r_k>0\) and free-rotor \(R\)-monotonicity. `NUMERICAL`: boundary root brackets and enlarged 2D Z2 scans. `COUNTEREXAMPLE`: positive-block switching requiring negative twists (not entrywise-positive). `ERRATUM/ADJUDICATED`: free-rotor switching limit-direction sentence. `OPEN`: actual 4D SU(2) Wilson dynamics and all continuum/principal-box data.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
