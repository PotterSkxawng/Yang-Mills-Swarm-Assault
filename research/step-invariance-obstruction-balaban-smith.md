# Obstruction to step invariance of the Balaban-Smith Gaussian-factor constants

## Integrator card

- **Exact claims / labels.**
  1. **`COUNTEREXAMPLE` (model class, not 4D SU(2) Wilson):** Rescaling each block step to its own unit lattice does not make the nested composite Gaussian factors equal across steps. An explicit 1D quartic scalar block-spin analogue with block factor \(L=2\), \(\lambda=1\), and 4 coarse sites at both depths gives \(b_0=0.236110922647\) and \(b_1=1.112350097476\) (\(h=2\cdot10^{-3}\); difference \(-0.876239175\); stable under halving \(h\): changes \(-1.41\cdot10^{-7}\) and \(-1.85\cdot10^{-6}\)). At 8 coarse sites: \(b_0=0.145988666156\), \(b_1=0.612791418719\), difference \(-0.466802752563\).
  2. **`PROVED` (line-locked source obstruction):** In the actual Balaban/Smith definitions, \(\log Z^{(j)}\) in units of step \(j+1\) is a depth-\((j+1)\) composite functional \(F_j\), not a one-step functional \(F_0\). Smith `sec03.tex` lines 1475-1477 and 1564-1578 define \(V_j=M^j(U^*)\), \(U^*=U_j(V_j)\) (the \(j\)-fold composite minimizer), and \(\Delta^{(j)}\) as the second variation of \(G_j+\mathcal A\circ U_j\) on \(\{M(V)=V_{j+1}\}\). Balaban PBG lines 144, 198-202, 1127-1153 define \(Q_j\) as a composition of \(j\) one-step averages and \(\Delta_k\) from the sequence \(\Omega_0,\dots,\Omega_k\); RG1 line 473 identifies \(Z^{(k)}\) using PBG (3.156) at index \(k\). Smith line 1339 states only \(b_j=c[\log Z^{(j)}]\) in units of step \(j+1\), not equality of \(F_j\) across \(j\); line 1422 states invariance of \(c\) under rescaling, which cannot equate distinct functionals. Torus locality (Smith line 958) only identifies terms at the same step and torus size.
  3. **`PROVED` (conditional algebra):** If \(b_j\equiv b\), Smith's DS2 \(|B_n-c_Gn\log L|\le E\) for all \(n\ge1\) gives \(b=A_L:=c_G\log L\) and \(B_n=nA_L\) exactly; DS1 then gives \(A_L/2\le\mathcal B_{j+1}\le3A_L/2\) along every admitted history. Thus the conditional positivity/Remark-4.7 closure is algebraically valid **only if** the step-invariance premise holds; that premise is not established and the inference used to assert it fails.
  4. **`OPEN`:** Whether the actual 4D SU(2) Wilson constants \(b_j\) happen to be step-independent; actual Wilson existence, mass gap, and Clay problem remain `OPEN`.
- **Scope:** Line-locked source audit of the actual Balaban/Smith definitions plus an explicit finite-dimensional model-class counterexample. No actual 4D SU(2) Wilson claim is made; the model counterexample refutes the general inference from rescaling invariance to step invariance, not a theorem about Wilson.
- **Constants:** Toy: \(L=2\), \(\lambda=1\), coarse sites \(M_c=4\), \(h=2\cdot10^{-3}\); \(b_0=0.236110922647\), \(b_1=1.112350097476\), difference \(-0.876239175\). \(M_c=8\): \(b_0=0.145988666156\), \(b_1=0.612791418719\), difference \(-0.466802752563\).
- **Files:** `REPORT.md`; `checks.py` → `checks.log` (33 PASS / 0 FAIL, pure stdlib); `toy_step_dependence.py`.
- **One-line public summary:** A line-level audit of Smith/Bałaban plus a block-spin counterexample shows that invariance of the second-moment functional under rescaling does not imply step invariance of the Gaussian-factor constants; the conditional increment-positivity closure rests on an unproved, generally false identification.
- **Opening exploited:** Previous-wave conditional step-invariance lemma \(b_j\equiv b\) (from a "canonical unit-lattice identification" of \(\log Z^{(j)}\)), its step-invariance consumer node, and the primary Smith `sec03.tex` / Bałaban PBG, RG1, UV3 texts.
- **Ledger item moved:** Step invariance of Balaban (B3)(c)/Smith second-moment constants. Status changes from a conditionally accepted step-invariance lemma (`PROVED-CONDITIONAL`) to a **model-class `COUNTEREXAMPLE` + `PROVED` source obstruction**: the listed load-bearing identification is not present in the sources and fails in a natural block-spin analogue; the actual 4D Wilson step-invariance question is `OPEN`.

## 1. Line-locked source audit

Let \(M\) be the one-step gauge-covariant block average with fixed block factor \(L\), and \(M^j\) its \(j\)-fold composite. Smith `sec03.tex`:

- Line 1339: `In particular $b_j=c[\log Z^{(j)}]$ in the units of step $j+1$`. This is a per-\(j\) identification in \(j\)-dependent units.
- Lines 1412-1423: the quadratic form of \(\log Z^{(j)}(U_n(W))\) at a constant-curvature potential is that of the step-\((j+1)\) Gaussian factor at the constant-curvature potential of its own block lattice; rescaling invariance of \(c\) and additivity then give \(c[\Phi_n]=\sum_{j<n}b_j=B_n\). Nothing here equates the functionals \(F_j\) and \(F_{j'}\).
- Lines 1475-1477: \(U^*=U_n(W)\), \(V_j=M^j(U^*)\) for \(j\le n\), and by (B1) \(U^*=U_j(V_j)\) for every \(j\). Thus \(U_j\) is the \(j\)-fold composite minimizer on the fibre \(M^j(U)=V_j\).
- Lines 1564-1578: in the level-\((j+1)\) step, \(V_j=V^{(j)}(V_{j+1})\) is the critical point of \(G_j+\mathcal A\circ U_j\) on \(\{M(V)=V_{j+1}\}\), and \(\Delta^{(j)}\) is defined by the second-order Taylor polynomial of \(B\mapsto[G_j+\mathcal A\circ U_j](e^{i(B-h\tilde D(B))}V_j)\) on \(\ker\tilde Q_{\rm lin}\), with \(Z^{(j)}\) the corresponding Gaussian factor. In units of step \(j+1\), the bare level below \(V_j\) has spacing \(L^{-j}\) relative to \(V_j\) and \(L^{-(j+1)}\) relative to \(V_{j+1}\): the functional is a depth-\((j+1)\) nested composite, not a one-block integral.
- Line 126: constants depend only on \(G,L,\kappa,M\) and fixed parameters, and `none depends on the step, the depth, the torus or the couplings`. Uniform bounds on constants do **not** identify the functionals \(F_j\) or the values \(b_j\).
- Line 958: `This proves torus locality at step $k+1$` - comparisons are within a fixed step, not across step indices.

Bałaban primary texts (publisher OCR extracts):

- `pbg.txt` line 144: \(Q_j\) `are compositions of j one-step averaging operators`.
- `pbg.txt` lines 198-202: the gauge-fixing quadratic form (3.24) uses coefficients \(a_j\) and the printed recursion in \(j\); \(\Delta_k\) is built from the sequence \(\Omega_0,\dots,\Omega_k\) (lines 1127, 1133, 1153).
- `rg1.txt` line 473: the quadratic form defining \(Z^{(k)}\) is PBG (3.156) `with j = k`.
- `uv3.txt` (63) expands the PBG (3.156) operator \(A_k\) into generalized random walks indexed by \(k\); the walk bounds are uniform in \(k\), not an equality of operators across \(k\).

Therefore the premise used by the previous conditional lemma - that after rescaling to step \(j+1\) the Gaussian factor \(\log Z^{(j)}\) is the same rooted functional at every \(j\) - is not a consequence of the source definitions. Rescaling invariance of \(c\) only removes the choice of coordinate unit; it cannot remove the \(j\)-dependent composite depth, the nested kernels \(\ker M^j\subset\ker M^{j+1}\), the \(k\)-indexed operator \(\Delta_k\), and the \(j\)-dependent gauge-fixing coefficients.

## 2. Model-class counterexample to the identification step

To show the inference itself is false, consider a 1D periodic chain of \(N=M_cL^{j+1}\) real scalar fields with
\[
S(\phi)=\sum_i\Bigl[\frac12(\phi_{i+1}-\phi_i)^2+\frac{\lambda}{4}\phi_i^4\Bigr],\qquad \lambda=1,
\]
and linear block averages \(M^k\) over \(L^k\) consecutive sites. For depth \(j\), let \(U_{j+1}(W)\) be the minimizer of \(S\) subject to \(M^{j+1}\phi=W\) on a coarse \(M_c\)-cycle, and \(K(\phi)=\operatorname{Hess}S(\phi)\). With \(Z^{(j)}(W)\) the Gaussian factor on the fibre at level \(j\) around \(U_{j+1}(W)\), the Schur-complement determinant identity gives, up to a constant independent of \(W\),
\[
\log Z^{(j)}(W)=\mathrm{const}+\frac12\log\det K|_{ \ker M^j}-\frac12\log\det K|_{ \ker M^{j+1}},
\]
with \(\ker M^0=\{0\}\). This is exactly the nested structure in Smith's level decomposition: depth \(j=0\) uses \((0,\ker M)\); depth \(j=1\) uses \((\ker M,\ker M^2)\). Rescaling both coarse chains to their own unit lattice does not make these two functions equal.

Define \(b_j\) as the 1D analogue of Smith's \(\beta[\Psi]=\sum_x\Pi_{12}(x)x_1x_2\): if \(\Pi_j\) is the second-derivative kernel of \(\log Z^{(j)}\) at \(W=0\) on the coarse cycle, set \(b_j=\sum_x\Pi_j(x)x^2\) using the signed periodic distance \(x\). Evaluating \(U_{j+1}(W)\) by exact Newton minimization and the kernels by central differences:

| coarse sites \(M_c\) | depth \(j\) | \(b_j\) |
|---|---|---|
| 4 | 0 | \(0.236110922647\) |
| 4 | 1 | \(1.112350097476\) |
| 8 | 0 | \(0.145988666156\) |
| 8 | 1 | \(0.612791418719\) |

At \(M_c=4\), \(b_0-b_1=-0.876239175\); at \(M_c=8\), \(b_0-b_1=-0.466802752563\). Halving \(h\) from \(2\cdot10^{-3}\) to \(10^{-3}\) changes \(b_0\) by \(-1.41\cdot10^{-7}\) and \(b_1\) by \(-1.85\cdot10^{-6}\) (a further halving to \(5\cdot10^{-4}\) agrees to \(<5\cdot10^{-7}\)), and the kernel satisfies reflection symmetry. Thus \(b_0\equiv b_1\) fails in this model even though each step is expressed in its own unit block lattice. This is a model-class counterexample, not a 4D SU(2) Wilson computation.

## 3. Conditional collapse and what is actually open

If one *assumes* \(b_j\equiv b\), Smith's DS2 gives \(|n(b-c_G\log L)|\le E\) for every \(n\ge1\). For any \(b\ne c_G\log L\), choosing \(n>E/|b-c_G\log L|\) contradicts the bound, so \(b=c_G\log L=A_L\) and \(B_n=nA_L\) exactly. Then DS1,
\[
|\mathcal B_{j+1}-b_j|\le C_1\phi(g_j)\le C_1\phi(\gamma)\le \tfrac12 A_L,
\]
gives \(\frac12A_L\le\mathcal B_{j+1}\le\frac32A_L\), and hence \(u_k-u_n\ge\frac12A_L(n-k)\) for every window, including the last \(n_0\) steps. This algebra is sound and is exactly what the conditional closure claimed.

However, the hypothesis is not available from the definitions: the source only provides \(|B_n-nA_L|\le E\) with \(E>0\), and explicitly keeps the \(j\)-indexed \(b_j\) in DS1/DS2 and the \(2E\) band; if \(b_j\equiv A_L\) were known, Smith's Theorem 4.24 would give \(B_n=nA_L\) exactly and the \(E\)-terms in the band and in the window band lemma would be superfluous. To prove actual Wilson step invariance one would need an additional exact renormalization-group identity (e.g. an operator identity showing \(\Delta^{(j)}\) is isospectral/identical across \(j\) after the step-\(j\) rescaling, or a direct proof \(b_j=b_{j+1}\) from the definitions). No such identity appears in the quoted Smith/Bałaban lines; the model-class counterexample shows it is not a formal consequence of block averaging plus rescaling.

**Consumer impact.** The step-invariance node used to upgrade the last-window lower bound must revert to `OPEN`/unproved. The trajectory-sharp UV-transfer statements at the terminal step remain valid as stated; all-window positivity and the removal of the Remark 4.7 last-\(n_0\) caveat are not established. The actual-Wilson open inputs \(E\), \((I1)\), \((I2)\), Remark 4.7 source reading, all-field E1/Wightman, mass gap, and Clay remain `OPEN`.

## 4. Reproduction, credits, labels

- `python3 checks.py` → `checks.log`: **33 PASS / 0 FAIL**, pure stdlib, deterministic. It checks SHA-256 hashes and exact quoted lines of `sec03.tex` (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`), `pbg.txt`, `rg1.txt`, `uv3.txt`, the conditional algebra over \(\mathbb{Q}\), and the toy values with symmetry/stability controls.
- `toy_step_dependence.py` contains the self-contained finite-dimensional computation.
- Credits: T. Bałaban, Comm. Math. Phys. 85, 86, 98, 99, 102, 109, 116, 119, 122 I-II (publisher-OCR extracts, no page images); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0). No external code copied.

**Final labels:** `PROVED`: line-locked source audit of the \(j\)-dependent composite definitions; conditional algebra under \(b_j\equiv b\). `COUNTEREXAMPLE` (model class): explicit 1D quartic block-spin calculation with \(b_0\ne b_1\). `OPEN`: actual 4D SU(2) Wilson step invariance of \(b_j\), increment positivity on the last \(n_0\) steps, \(E\), \((I1)\), \((I2)\), mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
