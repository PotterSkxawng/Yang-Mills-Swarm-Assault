# report (E2 Computation/Certification 2) - Campaign C21: exact finite-volume boundary witnesses and Gaussian/gauge covariance certificates for UV-wing `(GC*)/(CD-poly-W)`

**Slot:** report (E2) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W): fine/fibre witness or barrier` · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (state once; external/prior statements quoted as data).

---

## 0. Verdict

1. **Gaussian all-chaos barrier: independently re-derived and exactly certified (`PROVED`; report Thm 2.1, proof reproduced in §2 for self-containment).** For any centered Gaussian vector `X` with covariance `mI \preceq C \preceq MI` (`0<m\le M<\infty`), every `f\in L^2` satisfies `E_n(f)\ge (m/M)\,\mathrm{Var}(f)` for every cube side `n`; hence no bounded, nonlinear, oscillatory, block/fibre, higher-chaos or nonlocal Gaussian observable can witness `(GC*_1)` when the covariance condition number is uniformly bounded. Our exact rational certificates verify the finite-dimensional PSD inequalities in chaos degrees `d=1..4` on the correlated two-site model (`M(Q_d-\frac13 I)\succ0`, exact leading minors), the sharpness sequence `N/(2N-1)\to1/2`, and boundary/corruption failures (`\lambda=3/5`, `\rho=3/4`, `m=0`).

2. **New gauge-invariant finite-volume boundary counterexample (`COUNTEREXAMPLE`, exact rational; not 4D SU(2) Wilson).** On the 3×3 torus, 2D Z2 Wilson lattice gauge has ideal link covariance `C=I_{18}` for **every** `\beta` (exact gauge averaging; all 18 link boundaries distinct), so `m/M=1`. Yet for cube side `n=2`:
   - at `q=e^{-2\beta}=1/8` (`\beta=\frac12\ln 8\approx1.039721`), the single noncontractible holonomy `H\in\{\pm1\}` is bounded and gauge-invariant with `Var(H)=1` and
     \[
     \frac{E_2(H)}{\mathrm{Var}(H)}=\frac{1213061224628760}{2677188380471341}\approx0.453110148497<\frac12,
     \]
     an exact rational certificate that `BP(2,1/2)` fails;
   - at `\beta=\infty` (`q=0`, flat-connection measure) the exact zero-temperature certificate gives `E_2(H)=0`, `\mathrm{Var}(H)=1`, i.e. `\lambda_2=0`, while still `C=I`.

   Thus the covariance-spectrum hypothesis alone cannot imply the Gaussian resampling-Poincaré bound in gauge-invariant non-Gaussian models; Gaussianity is essential. This puts the non-gauge parity boundary of report inside a genuine Wilson lattice-gauge action (2D Z2 testbed; no implication for 4D SU(2) Wilson).

3. **Exact rational tables and corruption tests** (`checks.py` → `checks.log`, pure stdlib, deterministic; 49 PASS, 0 FAIL):
   - 2D Z2 `E_2(H)=E_2(V)` exact rational at `q=1,1/2,1/4,1/8`: `3/2`, `48417720/36321901`, `139231025304/149603209261`, `1213061224628760/2677188380471341`; `E_2(HV)=2` at `q=1`. Only `q=1/8` is `<1/2`.
   - Corruption tests reject: `q=1/4` value as a `q=1/8` witness (`>1/2`), wrong `n^{-2}` normalization (`4E_2(H)>1/2`), claiming lower bound `3/5` at `\rho=1/2`, testing the `1/3` bound at `\rho=3/4` (`m/M=1/7`, determinant negative), and L=2 parallel-link boundary collision.

4. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No actual-Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)` or `(SVG-W)` is proved or refuted; no fine/fibre Wilson witness is produced. Full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted v7 Cor. 166 plus `(GC*)`/`(CD-)` (per report/316/317; v7 is unrefereed/AI-generated). Clay problem `OPEN`; no a breakthrough claim.

---

## 1. Pinned UV-wing setting (inherited, quoted)

For even `k\ge12`: `\beta_k=k+2`, `b_k=2^k`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0\ge2`), `d_k=\lfloor\sqrt{n_kL_k}\rfloor`, `c_G=11/(3\pi^2)=0.371511006689...`, `\delta_k=\beta_k-c_G\log L_k=2+0.613732289750...k\to\infty`. With `P_xf=\mathbb E_\mu[f\mid\mathcal F_{V_x^c}]` and `E_n(f)=n^{-4}\sum_{x\in\Lambda_L}\mathbb E_\mu[(f-P_xf)^2]`, the resampling-Poincaré constant is
\[
\lambda_n(\mu):=\inf_{f\ {\rm nonconstant\ bounded\ gi}}\frac{E_n(f)}{\mathrm{Var}_\mu(f)},\qquad
BP_\mu(n,\varpi)\iff\lambda_n(\mu)\ge\varpi,\qquad
(GC^*_1)\iff\lambda_{n_k}(\mu_k)\to0
\]
(report/314, report Lemma 1.1). The surviving actual-Wilson targets remain a genuinely fine/fibre bounded gauge-invariant `f_k` with `E_{n_k}/\mathrm{Var}\to0` outside shifted coarse-pullback algebras, or `(CD-subexp-subseq-W)`/near-vacuum spectral weight/(`SVG-W`).

---

## 2. Exact Pearson/Gaussian barrier and finite certificates

### 2.1 Independent proof of report Thm 2.1 (`PROVED`; reproduced for self-containment)

Let `\mathcal H=\overline{\mathrm{span}}\{X_i\}` be the first Wiener chaos with inner product `\langle U,V\rangle_\mu=\mathbb E[UV]`, so `\|\sum a_iX_i\|^2=a^TCa`. For each cube `V=V_x`, the orthogonal projection `P_x:\mathcal H\to\mathcal H` onto `\mathrm{span}\{X_i:i\notin V\}` is conditional expectation given `X_{V^c}`; `\mathrm{Cov}(X_V\mid X_{V^c})=K_V=(A_{VV})^{-1}` with `A=C^{-1}`. Since `C\succeq mI\Rightarrow A\preceq m^{-1}I\Rightarrow A_{VV}\preceq m^{-1}I_V`, we get `K_V\succeq mI_V`; hence for any linear `h=\sum a_iX_i`,
\[
E_n(h)=\frac1{n^4}\sum_x a_{V_x}^TK_{V_x}a_{V_x}\ge \frac{m}{n^4}\sum_x\|a_{V_x}\|_2^2=m\|a\|_2^2\ge\frac{m}{M}\|h\|_\mu^2
\]
(using `\mathrm{Var}(h)=a^TCa\le M\|a\|_2^2` and each site lies in exactly `n^4` cubes). Thus `\frac1{n^4}\sum_x(I-P_x)\succeq\frac{m}{M}I_{\mathcal H}`, equivalently `\bar P:=L^{-4}\sum_xP_x\preceq\lambda I` with `\lambda=1-\frac{n^4}{L^4}\frac{m}{M}`.

For `d\ge1`, any symmetric `d`-tensor `h\in\mathcal H^{\odot d}` has one-body reduced density matrix `\rho_1=\mathrm{Tr}_{2,\dots,d}|h\rangle\langle h|\succeq0`, `\mathrm{Tr}\rho_1=1`. Since `P_x^{\otimes d}\le P_x\otimes I^{\otimes(d-1)}` (as `0\le P_x^{\otimes(d-1)}\le I`),
\[
\langle h,P_x^{\otimes d}h\rangle\le\mathrm{Tr}(P_x\rho_1)
\ \Longrightarrow\
\frac1{L^4}\sum_x\langle h,P_x^{\otimes d}h\rangle\le\mathrm{Tr}(\bar P\rho_1)\le\lambda .
\]
Hence `\frac1{n^4}\sum_x(I-P_x^{\otimes d})\succeq\frac{L^4}{n^4}(1-\lambda)I=\frac{m}{M}I`. Every `f\in L^2(\mu)` has the orthogonal Wiener-chaos decomposition `f=\mathbb E f+\sum_{d\ge1}I_d(h_d)` with `\mathrm{Var}(f)=\sum_d d!\|h_d\|^2`, and Gaussian conditional expectation preserves chaos: `\mathbb E[I_d(h_d)\mid X_{V_x^c}]=I_d(P_x^{\otimes d}h_d)`. Therefore `E_n(f)=\sum_d d!\,\langle h_d,\frac1{n^4}\sum_x(I-P_x^{\otimes d})h_d\rangle\ge\frac{m}{M}\sum_d d!\|h_d\|^2=\frac{m}{M}\mathrm{Var}(f)`. `\square`

This proof uses no boundedness, locality, smoothness, or chaos-degree cutoff; it covers every nonlinear/oscillatory/block-fibre/nonlocal Gaussian observable.

### 2.2 Exact rational PSD/spectral certificates (two-site `\rho=1/2`, `m=1/2,M=3/2,m/M=1/3`)

For `C=\begin{pmatrix}1&\rho\\\rho&1\end{pmatrix}` with `\rho=1/2` and `L=2`, `n=1` (singleton cubes), chaos degree `d` is `\mathrm{Sym}^d(\mathcal H)` (`\dim=d+1`). In the symmetric-monomial basis `T_{a,b}` (`a+b=d`), Gram matrix `M` and operator `Q_d=2I-P_0^{\otimes d}-P_1^{\otimes d}` are built in exact `Fraction` arithmetic. The certificate checks `Q_d` is `M`-self-adjoint (`MQ_d=Q_d^TM`), `P_x^{\otimes d}` idempotent, and `S_d=M(Q_d-\frac13 I)` symmetric with all leading principal minors strictly positive:

| `d` | exact leading minors of `M(Q_d-\frac13 I)` |
|---:|---|
| 1 | `5/12, 7/48` |
| 2 | `29/48, 109/96, 275/512` |
| 3 | `125/192, 571/256, 18405/4096, 500175/262144` |
| 4 | `509/768, 2473/768, 32235/2048, 1013175/32768, 92491875/8388608` |

For `d=1`, `Q_1=\begin{pmatrix}1&-\rho\\-\rho&1\end{pmatrix}` has exact eigenvalues `1-\rho=1/2`, `1+\rho=3/2`, so the finite two-site optimum in degree 1 is `1/2>1/3` (the bound `m/M=1/3` is not attained at fixed `N=2`, consistent with report). Exact sharpness sequence `C=I_N+uu^T` yields `E_1(X_u)/\mathrm{Var}(X_u)=N/(2N-1)=1/2+1/[2(2N-1)]`: `4/7, 16/31, 64/127, 256/511, 1024/2047` (`N=4,16,64,256,1024`), approaching `m/M=1/2` as `N\to\infty`.

### 2.3 Boundary and corruption certificates

- Corruption `\lambda=3/5` at `\rho=1/2`: `M(Q_1-\frac35I)` has leading minors `3/20, -27/400` → rejected (not PSD).
- Corruption `\rho=3/4` (`m/M=1/7`) tested against the `1/3` bound: `\det M(Q_1-\frac13I)=-119/2304<0` → rejected; indeed the true min is `1-\rho=1/4<1/3`.
- Degenerate boundary `m=0`: `C=\begin{pmatrix}1&1\\1&1\end{pmatrix}` gives `X_0=X_1=Z` with `f=H_2(Z)=Z^2-1`: `\mathrm{Var}(f)=2`, `E_1(f)=0`, ratio `0`; the lower bound `m>0` is necessary. (report's exact non-Gaussian even-parity 3-bit counterexample shows Gaussianity is also necessary; our §3 gives a gauge-invariant Wilson-action analogue.)

---

## 3. Exact finite-volume 2D Z2 lattice gauge certificate (3×3 torus, `n=2`)

### 3.1 Model and exact orbit computation

`\Lambda=(\mathbb Z/3\mathbb Z)^2`, 18 links `h(x,y),v(x,y)` (`U_e=(-1)^{e}\in\{\pm1\}`), plaquette variables `q_p=U_{\partial p}`, Wilson weight `W(U)=q^{-N_-(U)}` with `q=e^{-2\beta}=1/\mathrm{base}`; `\mathrm{base}=1` is `\beta=0`, `\mathrm{base}=8` is `q=1/8`, `\beta=\frac12\ln 8\approx1.039721`. Gauge orbits are labelled by `E=10` GF(2) invariants (8 independent plaquette bits + horizontal/vertical holonomies `H,V`); `|\mathcal O|=2^{10}=1024`, each orbit has `2^8=256` link configurations. The cube `V_z` of side `n=2` is a 2×2 vertex square; its 4 internal links generate a 16-element orbit-shift subgroup `\Delta_z\subset\mathbb Z_2^{10}` (checked distinct for all 9 origins). Conditional expectation given outside `V_z` averages over the 16 assignments in the coset; exact rational formula:
\[
E_2(f)=\frac{1}{n^2}\sum_{z}\mathbb E_\mu[\mathrm{Var}(f\mid\mathcal F_{V_z^c})]
=\frac14\frac1{Z}\sum_{z=0}^{8}\sum_{\text{cosets }o+\Delta_z}\left(\sum_{u\in o+\Delta_z}W(u)f(u)^2-\frac{(\sum_u W(u)f(u))^2}{\sum_u W(u)}\right),
\]
with `Z=\sum_o W(o)`. All quantities are exact `Fraction`s (`checks.py`).

### 3.2 Exact table (`f=H\in\{\pm1\}` horizontal holonomy; gauge-invariant, bounded)

`Var_\mu(H)=1` exactly (plaquette-only action ⇒ `H\leftrightarrow -H` symmetry). Exact values:

| `base` | `q=e^{-2\beta}` | `\beta` | `E_2(H)=E_2(V)` exact | decimal | `E_2(HV)` exact |
|---:|---:|---:|---|---:|---|
| 1 | 1 | 0 | `3/2` | 1.5 | `2` |
| 2 | 1/2 | 0.346574 | `48417720/36321901` | 1.333017233872 | `68099720/36321901` |
| 4 | 1/4 | 0.693147 | `139231025304/149603209261` | 0.930668706853 | `215223029672/149603209261` |
| 8 | 1/8 | 1.039721 | `1213061224628760/2677188380471341` | 0.453110148497 | `1975567164382760/2677188380471341` |

At `q=1/8`: `E_2(H)=1213061224628760/2677188380471341<\frac12` exactly (deficit `251065931213821/5354376760942682\approx0.0468898515`), a **simple explicit exact rational witness to failure of `BP(2,1/2)` in 2D Z2 gauge** (independent of/qualitatively simpler than the machine-found 1024-vector witness of report, whose optimal spectral ratio `0.209955` is smaller as expected).

### 3.3 Zero-temperature flat measure `q=0` (`\beta=\infty`) exact certificate

Take uniform measure on the `1024` flat link configurations (4 flat orbits `pfree=0`, `H,V` arbitrary × 256 gauge transforms; GF(2) star masks verified to form a group of size 256, configurations distinct and all plaquettes +1). Exact enumeration shows: link means 0; off-diagonal link covariances all 0 over the 1024 configs; for every one of the 9 cubes, restriction to outside links is injective on the 1024 flat configs (`1024` distinct outside keys each). Hence outside determines the entire flat configuration, so `P_xH=H` for every cube, `E_2(H)=0` and `\mathrm{Var}(H)=1` (uniform `H=\pm1`). Thus `\lambda_2=0` exactly at `q=0`, with `C=I` and bounded gauge-invariant witness `H`.

### 3.4 Covariance identity `C=I_{18}` and exact boundary counterexample

On `L=3`, the 18 link boundaries (two endpoint vertices as even subsets of the 9 vertices) are pairwise distinct (exact bitmask check; diagonal `E U_e^2=1`). Under any gauge-invariant Gibbs measure (all `\beta`, including `q=0,1/8`), averaging over gauge transformations gives `\mathbb E U_e=0` and, for `e\ne f`, `\mathbb E U_eU_f=0` because `U_eU_f` transforms by the nontrivial vertex-parity character `\partial e+\partial f\ne0`; hence the raw-link covariance matrix is exactly `C=I`, `m=M=1`, `m/M=1`. Even so at `q=1/8` `\lambda_2\le E_2(H)/\mathrm{Var}(H)=0.453110<1/2`, and at `q=0` `\lambda_2=0`. Therefore **no theorem using only link covariance bounds / condition number (or Gaussianity-free covariance ellipticity) can extend the Gaussian barrier `E_n\ge(m/M)\mathrm{Var}` to gauge-invariant non-Gaussian measures**, even with `C=I`. (The `L=2` test detects the failure of the boundary-distinctness argument: parallel wrap links share boundary, so `\mathbb E U_eU_f\ne0`; corruption test PASS.)
- Corruption checks in `checks.log`: using `q=1/4` value as a witness (`0.9307>1/2`) rejected; dropping the `1/4` cube normalization (`4E_2(H)=1.812>1/2`) rejected; L=2 boundary collision detected; exact rational equality checks for all table fractions PASS.

---

## 4. Consequences / consumer bridge

1. **Gaussian `(SVG-W)` / comparison chains:** any Gaussian approximation or tensor-network/free-field surrogate with uniformly bounded covariance spectrum (`m_k/M_k\ge c_0>0`) has `\lambda_{n_k}\ge c_0>0` and cannot prove `(GC*_1)`; a Gaussian route must track a divergent condition number `M_k/m_k\to\infty` (free Maxwell has `M_k/m_k\asymp L_k^2` from the low-momentum Laplacian zero, consistent with its nonconstructive `(GC*_1)` via `r^{-8}` covariance, report/317). Our exact PSD certificates give a machine-checkable finite-dimensional verification of the constant.
2. **Non-Gaussian/gauge boundary:** report's parity example rules out covariance-only extension on `\{\pm1\}^3`; our §3 upgrades this to a **gauge-invariant Wilson-action testbed** (2D Z2, exact rational): `C=I` yet `BP(2,1/2)` fails at `q=1/8` and `\lambda_2=0` at `q=0`. Thus any actual-Wilson proof or no-go must use non-Gaussian holonomy/plaquette structure (or fail); second moments alone are insufficient.
3. **What remains `OPEN` for actual 4D SU(2) Wilson:** `(GC*_1)` via a genuinely fine/fibre gauge-invariant bounded `f_k` with `E_{n_k}/\mathrm{Var}\to0`; `(CD-poly-W)`/`(CD-subexp-subseq-W)` for a fixed bounded local gauge-invariant observable at mesoscopic `d_k` (equivalently near-vacuum RP spectral weight or `(SVG-W)`). Our results are finite-volume/Gaussian/testbed theorems and do not prove or refute these; full-range `(H2)_diag` no-go stays `PROVED-CONDITIONAL` on quoted v7 Cor. 166 + `(GC*)`/`(CD-)`.

---

## 5. Files, reproducibility, credits

- `the working archive` - this report.
- `the working archive` - pure Python 3 stdlib, deterministic, reads no files; sections (A) exact Gaussian chaos PSD/sharpness/corruption certificates, (B) exact 2D Z2 orbit/coset rational certificates, covariance identity, flat `q=0` enumeration, corruption tests. Run: `python3 checks.py > checks.log`; expected `SUMMARY: 49 PASS, 0 FAIL`, exit 0.
- `the working archive` - captured log.
- `the working archive*.py` - exploratory scratch scripts (not certificates).
- Prior/internal sources used: report Thm 2.1 (independent re-derivation/proof included; no priority claimed), report/311/312/313/314/316/317 (UV-wing setting and barriers; report errata/warnings), report (2D Z2 orbit testbed and spectral computation; our §3 uses a simpler exact holonomy witness, exact rational table and covariance identity), report external survey (no external estimate closes `(GC*)`/`(CD-)`; rStation/Yi Yu claims are unrefereed/cite-only/strong-coupling and not used as inputs). No external or unlicensed files copied; all writes confined to `the working archive`.

**Exact labels.** §2.1 theorem and proof: `PROVED` (Gaussian model class; independently re-derived report Thm 2.1). §2.2-2.3 exact rational PSD/sharpness/corruption certificates: `PROVED` finite algebra / `COUNTEREXAMPLE` boundary models. §3.1-3.4 exact orbit/coset rational tables, covariance identity, `q=1/8` witness and `q=0` `\lambda_2=0`: `PROVED` exact finite-model arithmetic / `COUNTEREXAMPLE` (2D Z2 gauge testbed, not 4D SU(2) Wilson). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(SVG-W)`: `OPEN`; full-range `(H2)_diag` no-go: `PROVED-CONDITIONAL`; Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
