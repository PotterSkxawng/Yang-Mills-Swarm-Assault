# Solvable-Toy Kill of the Dirichlet-to-Neumann / Schur-Complement RG Strategy and a Fixed-Coupling Multiplicity No-Go

## Scope and verdict card

| Claim | Label | Exact scope / constants |
|---|---|---|
| Fixed-coupling multiplicity no-go for Schur-complement gap persistence | `PROVED` | Finite-dimensional real symmetric PSD block matrices. For any fixed `c>0`, scalar `S=[1]`, `D=d I_n` (`n>=2`), `B=sqrt(cd) e_1`, `A=1+c`: `C=B^T D^{-1}B=cS`, top eigenvalue `lambda_+ in (d,d+1+c)`, second eigenvalue `d`, so `Delta(T)=1-d/lambda_+ < (1+c)/d -> 0`. Rational witness `c=1/2`, `d=800`, `n=2`, `T=[[3/2,20,0],[20,800,0],[0,0,800]]` gives `Delta(T)<1/801=0.001248...` despite `C=(1-epsilon)S`, `epsilon=1/2`, `delta_S=1`. |
| Solvable-toy kill of the DtN/Schur RG fixed-point program | `PROVED` (theorems for toy/model class) | 1D Ising transfer matrix, lattice Gaussian free scalar (massive/massless), 2D SU(2) Yang-Mills torus, and the SU(2) one-link quantum mechanics with magnetic term. In every case the DtN/Schur operator is an explicit spectral function of the exact transfer operator; its rescaled fixed-point gap equals the exact known gap (zero in the massless limit); the flow is equivalent to direct diagonalization and supplies no independent nonabelian contraction mechanism. |
| Certified low spectrum of the SU(2) one-link rotor `H_lambda=C_2(j)-lambda chi_{1/2}` on class functions | `PROVED` / certified rational brackets (toy) | Tridiagonal Jacobi matrix on `j=0,1/2,1,...`; at spin cutoff `M=140` with Schur/Gershgorin tail bound `eps=0.000397, 0.001588, 0.006356` for `lambda=1,2,4`: gaps in `[1.633752,1.635346]`, `[2.475559,2.481919]`, `[3.650835,3.676265]`. |
| Exact lattice Gaussian DtN symbol | `PROVED` | `D_ell(k)=1-sinh(ell theta_k)/sinh((ell+1)theta_k)`, `cosh theta_k=1+(m^2+hat k^2)/2`, strictly decreasing in `ell` to `D_*(k)=1-e^{-theta_k}`; fixed-point gap at `k=0`: `0` (`m^2=0`), `1/2` (`m^2=1/2`), `(sqrt5-1)/2` (`m^2=1`), `sqrt3-1` (`m^2=2`); massless finite-slab gap `1/(ell+1)>0` tends to `0`. |
| Exact 1D Ising DtN identity | `PROVED` | `T=[[2,1/2],[1/2,2]]`, eigenvalues `5/2,3/2`, gap `log(5/3)`; `r_ell=b_ell/a_ell` satisfies `(1+r_ell)/(1-r_ell)=(5/3)^ell`; scalar Schur `S_ell=(15/4)^ell/a_ell` increasing in `ell`. |
| Actual 4D SU(2) Wilson existence, mass gap and Clay problem | `OPEN` | No actual 4D SU(2) Wilson theorem is claimed. The 4D gauge-theory DtN cone/transfer lemmas remain unproved in general; they have no solvable nonabelian toy support and fail at the finite-dimensional gap-persistence step without new spectral hypotheses. |

**One-line summary:** The Dirichlet-to-Neumann / Schur-complement RG route to a Yang-Mills mass gap fails in every exactly solvable toy where it can be tested - its DtN operator is already a spectral function of the exact transfer operator - and its gap-persistence lemma admits no repair using only coupling and Schur-gap bounds once an eliminated mode has multiplicity two.

---

## 1. The two-horn obstruction

The Dirichlet-to-Neumann (DtN) / Schur-complement RG strategy writes a transfer operator in a block decomposition along a boundary, forms the Schur complement `S = T_AA - T_AB T_BB^{-1} T_BA` (DtN operator), and proposes:
1. a finite-dimensional gap-persistence lemma deducing a gap of `T` from a relative gap of `S` and a coupling bound `0 <= C := T_AB T_BB^{-1} T_BA <= (1-epsilon)S`;
2. a positivity cone and block-rescaled DtN flow `R_L` with an attracting fixed point `S_*` whose gap is proved without knowing the answer;
3. transfer of the fixed-point gap to a physical 4D gauge-theory transfer gap.

The original finite-dimensional gap-persistence lemma is false as stated (arbitrarily small relative gap for every `epsilon in (0,1)` and `delta_S in (0,1]`; sharp scalar 2x2 bound `rho_min(c)=2 sqrt(c(1+c))-2c`). This note proves the remaining two horns.

### Horn 1: Theorem 1 (fixed-coupling multiplicity no-go; `PROVED`)

**Theorem 1.** Fix any integer `n >= 2` and any fixed coupling `c > 0`. Let `S=[1]` (a 1x1 block with relative gap `delta_S=1`), `D=d I_n` with `d>0`, `B=sqrt(cd) e_1` (an `n x 1` column with only the first entry nonzero), and `A=1+c`. Then:
1. `C := B^T D^{-1} B = c = c S`; for any `epsilon in (0,1)` with `c <= 1-epsilon`, `0 <= C <= (1-epsilon)S` (with equality when `c=1-epsilon`).
2. `T=[[A,B^T],[B,D]]` is symmetric positive definite.
3. The coupled 2x2 block has characteristic polynomial `p(x)=x^2-(d+1+c)x+d`; `p(d)=-cd<0` and `p(d+1+c)=d>0`, so its top eigenvalue satisfies `lambda_+ in (d,d+1+c)`.
4. The `n-1 >= 1` directions of `D` orthogonal to `B` give eigenvalue exactly `d`; the other root is `lambda_-=d/lambda_+<1<d`. Hence the top two eigenvalues of `T` are `lambda_+` and `d`, and
   `Delta(T) = 1 - d/lambda_+ < 1 - d/(d+1+c) = (1+c)/(d+1+c) < (1+c)/d -> 0` as `d -> infinity`,
   at fixed `c>0`, fixed `delta_S=1`, fixed `epsilon`, and already fixed dimension `n=2`.

**Proof.** `C=(sqrt(cd))^2/d=c`; positivity follows from positive leading minors `1+c>0`, `(1+c)d-cd=d>0`, and positive `D` on the orthogonal complement. The 2x2 block plus `d I_{n-1}` diagonalizes `T`; signs of `p(d)<0<p(d+1+c)` locate the roots as claimed. QED.

**Exact rational witness.** `c=1/2`, `epsilon=1/2`, `d=800`, `n=2`, `B=(20,0)`: `T=[[3/2,20,0],[20,800,0],[0,0,800]]`, leading principal minors `3/2`, `800`, `1200`; `p(x)=x^2-(1603/2)x+800`, `p(800)=-400<0`, `p(801)=799/2>0`; top eigenvalue in `(800,801)`, second eigenvalue `800`, so `Delta(T)<1/801=0.001248... < 10^-3`.

**Meaning.** The scalar 2x2 positive bound `rho_min(c)>0` is obtained only when the eliminated block has dimension one. One extra eliminated mode (`D=d I_2`) destroys the bound even with fixed positive `c`, saturating `C=cS`, and scalar `S`. Any gap-persistence repair must control the spectral scale/separation and multiplicity of `D`, not only positivity and coupling.

### Horn 2: Solvable-toy kill of the DtN fixed-point program (`PROVED` toy theorems)

The prescribed feasibility test was: if for a solvable nonabelian toy the DtN flow is already gapless or equivalent to direct diagonalization, the strategy has no mechanism beyond restating the gap. We prove equivalence to direct diagonalization in every solvable model proposed for calibration.

#### 1D Ising

`T=[[2,1/2],[1/2,2]]` has eigenvalues `5/2,3/2` and exact gap `gamma=log(5/3)`. With `T^ell=[[a_ell,b_ell],[b_ell,a_ell]]`, `r_ell=b_ell/a_ell=tanh(ell gamma/2)` and `(1+r_ell)/(1-r_ell)=(5/3)^ell`. The scalar Schur complement is `S_ell=a_ell-b_ell^2/a_ell=(15/4)^ell/a_ell`, strictly increasing in `ell` and a function of `T^ell` only. Direct diagonalization is identical to the DtN computation.

#### Lattice Gaussian free scalar

For action `(1/2) sum_x [m^2 phi_x^2 + sum_mu (phi_{x+e_mu}-phi_x)^2]`, spatial eigenvalue `hat k^2>=0`, `cosh theta_k=1+(m^2+hat k^2)/2`, `r_k=e^{-theta_k} in (0,1]`:
`D_ell(k)=1-rho_ell(k)`, `rho_ell(k)=sinh(ell theta_k)/sinh((ell+1)theta_k)=r_k(1-r_k^{2 ell})/(1-r_k^{2 ell+2})`.
Exact difference:
`rho_{ell+1}(r)-rho_ell(r) = r^{2 ell+1}(1-r^2)^2 / ((1-r^{2 ell+4})(1-r^{2 ell+2})) > 0` for `0<r<1`.
Thus `rho_ell` is strictly increasing and `D_ell` strictly decreasing in `ell`, with limit `D_*(k)=1-e^{-theta_k}`. Since `D_ell(k)=f_ell(T(k))` with `T(k)=e^{-theta_k}` and `f_ell(r)=1-r(1-r^{2 ell})/(1-r^{2 ell+2})`, the DtN operator is a spectral function of the Gaussian transfer operator.

At `k=0`, `r_0` solves `r+1/r=2+m^2`:
- `m^2=0`: `r_0=1`, `D_*(0)=0` (gapless); for finite `ell`, `rho_ell(0)=ell/(ell+1)`, `D_ell(0)=1/(ell+1)>0`, not uniformly bounded below (`->0`).
- `m^2=1/2`: `r_0=1/2`, `D_*(0)=1/2`.
- `m^2=1`: `r_0=(3-sqrt5)/2`, `D_*(0)=(sqrt5-1)/2` (positive root of `D^2+D-1=0`).
- `m^2=2`: `r_0=2-sqrt3`, `D_*(0)=sqrt3-1` (positive root of `D^2+2D-2=0`).

The fixed-point gap is exactly the input mass through `1-e^{-theta_0}`; the DtN flow creates nothing and is gapless exactly at `m=0`.

#### 2D SU(2) Yang-Mills on a torus

The gauge-invariant slice Hilbert space is spanned by characters `chi_j`, `j in (1/2)Z_{>=0}`, with energies `C_2(j)=j(j+1)`. The transfer operator `T(t)=diag(e^{-t C_2(j)})` is diagonal; the torus partition function is `Z(t)=sum_j e^{-t C_2(j)}`; the exact gap is `C_2(1/2)-C_2(0)=3/4` in units of `t`. Every block-compatible DtN/Schur operator is an explicit spectral function; direct diagonalization is exact and no nontrivial spatial DtN flow exists.

#### SU(2) one-link quantum mechanics with magnetic term

The one-link rotor on class functions has orthonormal basis `|j>=chi_j`, `j in (1/2)Z_{>=0}`, and Hamiltonian `H_lambda=C_2(j)-lambda * chi_{1/2}` (multiplication). Since `chi_{1/2} chi_j = chi_{j-1/2}+chi_{j+1/2}` with `chi_{-1/2}=0`, `H_lambda` is the Jacobi matrix on `j=0,1/2,1,3/2,...`:
`(H_lambda)_{j,j}=C_2(j)`, `(H_lambda)_{j,j+1/2}=-lambda`.
Changing `lambda -> -lambda` is unitarily equivalent via the alternating-sign diagonal matrix (`D H_{-lambda} D=H_lambda`).

Exact rational Sturm brackets with spin cutoff `j_max=70` (`M=140`) and Schur/Gershgorin tail bound give certified intervals:
- `lambda=1`: `E_0 in [-0.833780,-0.832983]`, `E_1 in [0.800769,0.801566]`, gap `in [1.633752,1.635346]` (`eps=0.000397`);
- `lambda=2`: `E_0 in [-2.211911,-2.208732]`, `E_1 in [0.266828,0.270007]`, gap `in [2.475559,2.481919]` (`eps=0.001588`);
- `lambda=4`: `E_0 in [-5.336873,-5.324158]`, `E_1 in [-1.673323,-1.660608]`, gap `in [3.650835,3.676265]` (`eps=0.006356`).

The transfer operator `T_tau=exp(-tau H_lambda)` is a function of `H_lambda`; in 0+1D there is no spatial boundary or tensor factorization, and in the one-link spatial circle the slice algebra is already the class-function algebra. Every Schur/DtN operator is a matrix function of the same `H_lambda`/`T_tau`, and the toy is exactly diagonalized by this Jacobi matrix. No nonabelian contraction mechanism appears beyond direct diagonalization.

---

## 2. What is killed and what remains open

**Killed route.** The DtN/Schur RG strategy as a black-box route is killed on two independent horns: (i) its finite-dimensional gap-persistence step fails at fixed positive coupling as soon as the eliminated block has multiplicity two; (ii) in every solvable nonabelian toy where its fixed-point program can be tested, the DtN operator is already a spectral function of the exact transfer operator, so the fixed-point gap is the exact known gap (or zero in the massless limit) and direct diagonalization is equivalent.

**Not claimed.** This does not prove every conceivable operator-renormalization or DtN scheme impossible in actual 4D SU(2) Wilson theory. The actual 4D gauge-theory positive cone, nonlocal boundary operator, and exact-shooting transfer remain `OPEN` in general. No claim is made against non-DtN or gauge-fixed/quotient methods. Actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain `OPEN`.

---

## 3. Reproducibility

Companion public check script: `research/dtn_schur_rg_toy_checks.py` (pure Python 3 standard library, deterministic, reads no files, exact `fractions.Fraction` arithmetic). Run `python3 dtn_schur_rg_toy_checks.py`; expected final line: `SUMMARY PASS=692 FAIL=0`. It verifies:
- SU(2) fusion dimensions and `C_2(j)=j(j+1)` values;
- 1D Ising exact powers, determinant, spectral forms, gap ratios, Schur closed form, monotonicity;
- Gaussian DtN monotonicity and positive difference identity, fixed-point algebraic checks, massless `1/(ell+1)` non-uniformity;
- 2D SU(2) YM exact gap `3/4`;
- one-link rotor certified brackets and `lambda -> -lambda` symmetry;
- exact rational multiplicity witness and general family signs;
- spectral-function consistency checks for all toys.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
