# Dressed weighted two-channel Schur and capacity criterion

**Slot:** report (Opening 10 / O9, B1 Breach-Direct) · **Date:** 2026-12-22
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `QUOTE`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact dressed weighted two-channel criterion (`PROVED`, Theorem 1).** Replace raw diagonal coherence `R_coh≤C n'^2` by the weighted scalar constant
   \[
   C_{\rm wc}:=\sup_{g\in H_c\setminus\{0\}}
   \frac{\|\sum_x w_x(g)\|^2}{n'^{2d-2}\,A(g)}
   =n'^2\,\|Z A^{-1/2}\|^2,
   \]
   where `A(g)=E'_{n'}(g∘c)`, `Z=P T U`, `w_x(g)=P P'_x U g`, `Zg=-n'^{-d}\sum_xw_x(g)`. Equivalently `Q T^2 Q-A^2=Z^*Z` (`PROVED`). It suffices for the target `κ≤K_1/n'^2` with an explicit fibre spectral factor:
   \[
   \kappa=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|,\qquad
   \frac{C_{\rm wc}}{n'^2\|D\|}\ \le\ \kappa\ \le\
   \frac{\alpha_* C_{\rm wc}}{n'^2},\qquad \alpha_*:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)} .
   \]
   Thus `C_wc≤K` plus a uniform fibre gap `α_*≤α_0` gives `κ≤α_0 K/n'^2` (M2). The **dressed** non-scalar version `n'^2\|D^{-1/2}ZA^{-1/2}\|^2=n'^2κ≤K` is exactly M2; the scalar `C_wc` bound is equivalent to M2 up to the vertical spectral factors `(1/||D||, α_*)` (`PROVED`). The weighted bound is **strictly weaker than raw `R_coh≤C n'^2`** and survives the known `R_coh~n'^3` obstructions.

2. **Capacity/Schur corollary and dyadic summability (`PROVED`).** For `0<α<λ_min(D)`, `S_c(α)=A-Z^*(D-αI)^{-1}Z` satisfies
   \[
   S_c(\alpha)\ \succeq\
   \Bigl(1-\frac{\alpha_* C_{\rm wc}}{n'^2(1-\alpha/\lambda_{\min}(D))}\Bigr)A .
   \]
   With a uniform fibre margin `λ_min(D)≥λ_0>0`, a uniform `C_{\rm wc}≤K`, and `β_j≤1+K_1/n_{j-1}`, the dyadic product `∏_j C_{B,j}` converges (`C_B,j≤(1+K_1/n_{j-1})/(1-O(K/n_j'^2))`). No `R_coh` appears.

3. **The `R_coh~n'^3` obstruction is real but does not refute the weighted bound (`PROVED` + exact `NUMERICAL`).**
   - Exact 4D product-Gaussian second-chaos trial `g=c²-1`: raw `R_coh=(2/3)n'^3` (`COUNTEREXAMPLE` to raw `(C2)`, M2_SHELL), but `A(g)=2+1/n'` and
     \[
     C_{\rm wc}(g)=\frac{\|Σ_xw_x\|^2}{n'^6A(g)}
     =\frac{1}{4+2/n'}\ \xrightarrow[n'\to\infty]{}\ \frac14 .
     \]
     So the weighted bound holds with `K=1/4` on the exact channel that kills raw coherence.
   - All degree-`≤2` (first+second chaos) exact diagonalization on 1D product Gaussian tori gives `C_wc^max=1/3, 3/8, 2/5` at `n'=4,6,8` (`=n'/(2(n'+2))` in these rows), bounded by `1/2`.
   - Exact 1D massive Gaussian first-chaos legal tori (`n=2,4,8`, `m²=1,0.25,0.01`) give bounded `C_wc` (`0.006-0.057`) tracking `n'^2κ` (`0.006-0.046`), while raw `R_coh` grows with torus side in the non-gauge scalar model (`QUOTE` M2_COHERENCE).
   - Exact 2D `Z_2` gauge data (`QUOTE` LOWDIM_SCALING): `R_coh=4.000` on the 8×2 tube for `n'=2,4` and both cube conventions (raw target in `d=2` is `n'^0`), consistent with the weighted bound; no weighted violation in the exact 2D gauge spectra.
   - Leading SU(2) Wilson `Q_2` flat-face channel has raw `R_coh^{(2)}~n'^3` (`QUOTE` M2_SHELL), yet its leakage energy is `\|C^*g\|^2=1/(64n'^2)+O(n'^{-3})` with `A(g)≍1`, so its weighted ratio is `(1/64+O(1/n'))/A(g)=O(1)`: the known worst Wilson channel passes the weighted target (single-plaquette trial; all-`g`/all-order remains `OPEN`).

4. **Scalar weighted coherence alone is NOT a universal RP/Gibbs theorem (`PROVED` algebra, `COUNTEREXAMPLE`).** In the positive reflection-positive all-to-all Gaussian block/fibre law of report/M2_LEAKAGE (`ρ→1/16`, `κ→675/3619`), the constant coarse trial gives
   \[
   C_{\rm wc}(e_c)=n'^2\frac{C^2}{A}
   =n'^2\,\frac{\rho(1-r)^2}{6(1+r)},\qquad r=\frac{\rho}{3-2\rho},
   \]
   which grows like `n'^2·0.00975659` (`→\infty`), while `κ→675/3619>0`. Hence `C_wc≤K` also fails for arbitrary positive/RP block laws; Wilson locality/pinning/cancellation is still required. This is not a counterexample to actual SU(2).

5. **Bottom line for actual SU(2) (`OPEN`).** The exact criterion, capacity corollary, equivalence to M2 up to `α_*,||D||`, and all testbed/counterexample checks are proved. The actual-Wilson theorem
   \[
   \sup_{g\ne0}\|\Sigma_xw_x(g)\|^2\le K\,n'^{2d-2}A(g)
   \quad(d=4:\ K n'^6A(g))
   \]
   for all coarse gauge-invariant `g`, all orders in `β_W`, and all intermediate tower laws is **not proved**; it is the weighted form of M2 and needs the same missing Wilson-specific diagonal cancellation/all-order control. No breakthrough claim is made.

---

## 1. Exact setup and two-channel identities

Let `μ'` be a probability measure on the fine torus, `U:L²(μ^c)→L²(μ')` the coarse lift, `Q=UU^*`, `P=I-Q`, and
\[
T=\frac1{n'^d}\sum_x(I-P'_x),\qquad E'_{n'}(f)=\langle f,Tf\rangle_{\mu'} .
\]
On `H_c=ran U` and `H_v=ran P`, write `A=Q T Q`, `D=P T P`, and
\[
Z:=P T U:H_c\to H_v,\qquad Z^*=U^* T P:H_v\to H_c,\qquad
T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix}.
\]
For `g∈H_c` set `w_x(g):=P P'_x U g`. Then (`PROVED`; finite-matrix check `checks.py §A`, error `1.4e-16`)
\[
Zg=P T U g=-\frac1{n'^d}\sum_x w_x(g). \tag{1.1}
\]
Since `T²` has blocks `A²+Z^*Z`, `AZ^*+Z^*D`, `ZA+DZ^*`, `ZZ^*+D²`,
\[
\boxed{\ Z^*Z=Q T^2 Q-A^2,\qquad ZZ^*=P T^2P-D^2\ }\tag{1.2}
\]
(`PROVED`; `checks.py §A`, error `9.2e-16`). Thus the leakage energy is the compression defect of `T²`:
\[
\|Zg\|^2=\langle g,(Q T^2Q-A^2)g\rangle=\frac1{n'^{2d}}\Big\|\sum_xw_x(g)\Big\|^2. \tag{1.3}
\]

Define the two-channel weighted constants
\[
C_{\rm wc}:=\sup_{g\ne0}\frac{\|Zg\|^2}{n'^{-2}\langle g,Ag\rangle}
=\sup_{g\ne0}\frac{\|\Sigma_xw_x(g)\|^2}{n'^{2d-2}\langle g,Ag\rangle}
=n'^2\|ZA^{-1/2}\|^2, \tag{1.4}
\]
\[
C_{\rm dr}:=n'^2\|D^{-1/2}ZA^{-1/2}\|^2=n'^2\kappa,\qquad
\kappa:=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\| . \tag{1.5}
\]
Here `C_dr` is the dressed (non-scalar) two-channel compression; `C_wc` is its scalarized version. Both are defined on the mean-zero coarse space, and `A>0` there in the positive regime.

---

## 2. Theorem 1 - dressed/weighted Schur and capacity criterion

### 2.1 Weighted coherence bounds `κ` (`PROVED`)

Let `α_*:=||D^{-1}||=1/λ_min(D)` and assume `D>0` on `H_v`. Since `D^{-1}⪯α_* I`,
\[
\kappa=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|
\le \alpha_*\|A^{-1/2}Z^*ZA^{-1/2}\|
=\frac{\alpha_*C_{\rm wc}}{n'^2}. \tag{2.1}
\]
Conversely `Z^*Z=Z^*D^{1/2}D^{-1}D^{1/2}Z` gives
\[
\|ZA^{-1/2}\|^2\le\|D\|\,\|D^{-1/2}ZA^{-1/2}\|^2
\implies \kappa\ge\frac{C_{\rm wc}}{n'^2\|D\|}. \tag{2.2}
\]
Hence
\[
\boxed{\ \frac{C_{\rm wc}}{n'^2\|D\|}\ \le\ \kappa\ \le\ \frac{\alpha_*C_{\rm wc}}{n'^2}\ } \tag{2.3}
\]
(`checks.py §A` verifies both bounds on a random finite block model). In particular:
- `C_wc≤K` and `α_*≤α_0` imply `κ≤α_0K/n'^2` (M2).
- `κ≤K/n'^2` implies `C_wc≤K\|D\|`; on fixed aspect-ratio tori `\|D\|≤c_0=(bL/n')^d` is uniform, so on that class **weighted scalar coherence and M2 are equivalent up to the vertical spectral factors `(α_*,||D||)`**.
- `C_dr=n'^2κ≤K` is *identical* to M2; `C_wc` replaces the operator weight `D^{-1}` by its scalar norm `α_*` and is therefore strictly weaker than the exact dressed bound only through the ratio `α_*||D||`.

### 2.2 Capacity-form corollary (`PROVED`)

With `S_c(α)=A-Z^*(D-αI)^{-1}Z` and `0<α<λ_min(D)`, `D-αI⪰(1-α/λ_min(D))D`, so
\[
Z^*(D-αI)^{-1}Z\preceq\frac{Z^*D^{-1}Z}{1-α/λ_{\min}(D)}
\preceq\frac{\alpha_*C_{\rm wc}}{n'^2(1-α/λ_{\min}(D))}A.
\]
Therefore
\[
\boxed{\ S_c(α)\ \succeq\
\Bigl(1-\eta(α)\Bigr)A,\qquad
\eta(α):=\frac{\alpha_*C_{\rm wc}}{n'^2(1-α/\lambda_{\min}(D))}\ } \tag{2.4}
\]
and by the exact capacity identity `Cap_α(UF)=<F,S_c(α)F>` (report Theorem 2.1),
\[
\mathrm{Cap}_α(UF)\ \ge\ \frac{1-\eta(α)}{C_A}\langle F,AF\rangle
\ge\frac{1-\eta(α)}{C_A\beta}\langle F,L_cF\rangle
\quad\text{whenever }L_c\preceq\beta A. \tag{2.5}
\]
Equivalently `S(n',n;C_A,C_B)` holds with `C_A=1/α` and
\[
C_B=\frac{\beta}{1-\eta(α)}
=\frac{\beta}{1-\dfrac{\alpha_*C_{\rm wc}}{n'^2(1-α/\lambda_{\min}(D))}} . \tag{2.6}
\]
This is the dressed Schur/capacity criterion with weighted coherence; it reduces to report Theorem 2.1 when `C_wc` is replaced by `α_*^{-1}` times the scalar `R_coh` bound.

### 2.3 Dyadic summability corollary (`PROVED` algebra, `PROVED-CONDITIONAL` on Wilson inputs)

Let `n_j=2n_{j-1}`, `n'_j=2n_j`, and suppose at every dyadic step:
(a) `λ_min(D_j)≥λ_0>0` so `α_{*,j}≤1/λ_0`;
(b) `C_{wc,j}≤K`;
(c) `β_j≤1+K_1/n_{j-1}`.
Take `C_A^0>1/λ_0` (so `α_j=1/C_A^0<λ_0` and `ρ_j=α_j/λ_min(D_j)≤ρ<1`). Then `η_j≤α_0K/(n_j'^2(1-ρ))`, and
\[
C_{B,j}\le\frac{1+K_1/n_{j-1}}{1-O(K/n_{j-1}^2)}
\le1+\frac{K'}{n_{j-1}},
\qquad
\prod_{j=1}^J C_{B,j}\le\exp\Bigl(\frac{2K'}{n_0}\Bigr)<\infty. \tag{2.7}
\]
Unlike the old raw route, the weighted bound is *already* summable as `1/n'^2` without extra localisation of the coherence exponent.

### 2.4 What is not proved

Theorem 1 is pure Hilbert-space algebra valid for every measure. For actual SU(2) Wilson (and non-Wilson intermediate tower laws), `C_{wc,j}≤K` is the missing estimate: it is equivalent in strength to the target M2 up to `α_*,||D||` and is not supplied by v7 `(F),(X),(D)` (which give raw `R~n'^4` or `R_coh~n'^3`). See §5.

---

## 3. Exact Gaussian / low-dimensional tests

All numerical rows are reproduced by `python3 checks.py` (`checks.log`; pure stdlib; double precision unless Fractions are used).

### 3.1 Product Gaussian second chaos: raw `n'^3` obstruction vs weighted `1/4` (`PROVED` exact Fractions)

In the 4D product-Gaussian block law of M2_SHELL §1, take the single-block trial `g=c²-1` on the coarse edge pair `(φ_0,φ_1)`. The `w_x` are nonzero on exactly `2n'^3` cubes (two normal cuts × `n'^3` tangent shifts), with `||w_±||²=3/8`, `||w_++w_-||²=1/2`. For `A(g)=n'^{-4}\sum_x||(I-P'_x)U g||²`, the cube categories are:
- both fine sites inside cube: `(n'-1)n'^3` cubes, residual norm² `||g||²=2`;
- exactly one fine site inside: `2n'^3` cubes, residual norm² `||g||²-||E[g|\text{other}]||²=2-1/2=3/2`;
- neither inside: residual `0`.
Hence
\[
\sum_x\|(I-P'_x)Ug\|^2=(n'-1)n'^3\cdot2+2n'^3\cdot\frac32=(2n'+1)n'^3,
\quad A(g)=2+\frac1{n'}. \tag{3.1}
\]
Therefore
\[
R_{\rm coh}(g)=\frac{\|Σw\|^2}{Σ\|w\|^2}=\frac{n'^6/2}{3n'^3/4}=\frac23n'^3,
\qquad
C_{\rm wc}(g)=\frac{n'^6/2}{n'^6(2+1/n')}=\frac{1}{4+2/n'}<\frac14. \tag{3.2}
\]
Exact Fractions in `checks.py §B1`: `n'=4,6,8,16,64` give `2/9,3/13,4/17,8/33,32/129` (`→1/4`). Thus the weighted bound survives precisely the channel that refutes raw `(C2)`.

### 3.2 All degree-`≤2` product Gaussian 1D exact diagonalization (`NUMERICAL`, exact rational inner products)

Using the orthonormal Wick basis `{φ_i, (φ_i²-1)/√2, φ_iφ_j}` (dim `1+M+M(M+1)/2`) and coarse degree-`≤2` orthonormal basis (`c_y=(φ_{2y}+φ_{2y+1})/√2`), `P'_x` is diagonal (keep monomials with all indices outside the cube) and `T` is diagonal `T_S=#\{x:V'_x\ni S\}/n'`. Generalized eigenvalues of `Z^*Z` against `A` give (`n=2,3,4`; `n'=4,6,8`; legal tori `L=2n+4`):

| `n` | `n'` | coarse dim | fine dim | `C_wc^max` |
|---:|---:|---:|---:|---:|
| 2 | 4 | 44 | 153 | `1/3 = 0.33333333` |
| 3 | 6 | 65 | 231 | `3/8 = 0.37500000` |
| 4 | 8 | 90 | 325 | `2/5 = 0.40000000` |

Observed `C_wc^max=n'/(2(n'+2))` in these rows (bounded by `1/2`); we label the values `NUMERICAL` (exact inner products, floating eigensolve) and do not claim an all-modulus theorem. First chaos (`linear g`) gives `C_wc=0` exactly, consistent with the `w_++w_-=0` cancellation.

### 3.3 1D massive Gaussian first chaos (`NUMERICAL`, legal tori)

Fine precision `A_f=m²+2-S-S^T`, `M=2L_c`, `L_c=2n+4`, `n'=2n`; exact conditional residual inside each cube is `S_x=(A_{I_x,I_x})^{-1}`, giving `T` in whitened coordinates and dense blocks `A,D,Z`. Exact generalized eigenvalues (`checks.py §C`):

| `m²` | `n` | `n'` | `C_wc` | `n'^2 κ` | `α_*` |
|---:|---:|---:|---:|---:|---:|
| 1.00 | 2 | 4 | 0.051675 | 0.046497 | 0.9402 |
| 1.00 | 4 | 8 | 0.046681 | 0.044243 | 0.9692 |
| 1.00 | 8 | 16 | 0.045663 | 0.044439 | 0.9843 |
| 0.25 | 2 | 4 | 0.052352 | 0.044506 | 0.8820 |
| 0.25 | 4 | 8 | 0.031878 | 0.029384 | 0.9366 |
| 0.25 | 8 | 16 | 0.033223 | 0.031863 | 0.9672 |
| 0.01 | 2 | 4 | 0.057088 | 0.046414 | 0.8416 |
| 0.01 | 4 | 8 | 0.021164 | 0.018892 | 0.9037 |
| 0.01 | 8 | 16 | 0.006364 | 0.006002 | 0.9471 |

`C_wc` is bounded by `<0.06` on this local massive Gaussian first-chaos testbed, tracks `n'^2κ` within the `α_*` factor, and does not grow along the dyadic sequence; by contrast raw `R_coh` grows with torus side in the non-gauge scalar model (`QUOTE` M2_COHERENCE §5.2). The table is consistent with Theorem 1 (`n'^2κ≤α_*C_wc`, e.g. `m²=1,n=2`: `0.0465≤0.9402·0.0517=0.0486`).

### 3.4 Exact 2D `Z_2` gauge spectra (`QUOTE`) and Wilson `V_2` channel (`QUOTE`)

- `LOWDIM_SCALING` (report) exact finite-torus 2D `Z_2` gauge enumeration: on the 8×2 tube (coarse 4×1) `R_coh=4.000` at all tested `β`, both `n'=2,4` and both cube conventions (`n'^{d-2}=n'^0=1` is the raw target in `d=2`); on the 4×4 torus (`n'=2`) `R_coh→2` (site-cube) / `5/3` (base-link) as `m→0`. Since `d=2`, `n'^{2d-2}=n'^2`, and the exact 2D values satisfy `C_wc=R_coh D/(n'^2A)≤4ρ²` under v7 `(X)`; these exact gauge spectra give no weighted-bound violation.
- Wilson `Q_2` single-plaquette flat-face channel (`QUOTE` M2_SHELL): `R_coh^{(2)}=n'^3-\frac12n'^2+O(n')`, but `\|C^*g\|^2=1/(64n'^2)+O(n'^{-3})` and `A(g)≍1`, so the weighted ratio at that channel is `n'^2\|C^*g\|^2/A(g)=(1/64+O(1/n'))/A(g)=O(1)`, compatible with `C_wc≤K` at leading even strong-coupling order.

---

## 4. Counterexample to scalar weighted coherence in the RP Gaussian block law (`PROVED` algebra / `COUNTEREXAMPLE`)

Use the report/M2_LEAKAGE §3 reflection-positive Gaussian block/fibre law with `N` coarse blocks, cube fraction `ρ=V/N`, covariance `I_{2N}+N^{-1}J_{2N}`, coarse/fibre variables `(c,d)`, `r=ρ/(3-2ρ)`. On the constant coarse mode the exact `2×2` blocks are
\[
A=\frac{\rho+\gamma}{2}=\frac{\rho(1+r)}2,\qquad
C^2=\frac{(-\rho+\gamma)^2}{12}=\frac{\rho^2(1-r)^2}{12},\qquad
D=\frac{5\rho+\gamma}{6},
\]
with `γ=rρ`, and `κ=(1-r)^2/((1+r)(5+r))`. The constant coarse trial `g=e_c` has `\|Zg\|^2=C^2` and `A(g)=A`, so
\[
C_{\rm wc}(e_c)=n'^2\frac{C^2}{A}
=n'^2\,\frac{\rho(1-r)^2}{6(1+r)}. \tag{4.1}
\]
For legal `L=2n+4` (`n'=2n`), `ρ=(n/L)^4→1/16`, `r→1/46`, and `C_wc(e_c)∼n'^2·0.009756591` grows quadratically (exact `Fraction` evaluation in `checks.py §D`: at `n=8,16,32` the trial `C_wc` is `1.064, 6.397, 31.819`, while `κ=0.1945,0.1916,0.1894→675/3619=0.186516`). Thus **the scalar weighted bound `C_wc≤K` fails for a positive reflection-positive block law**, just as raw `R_coh≤Cn'^2` does. Since `κ→675/3619>0`, M2 also fails there; this shows any proof of the weighted bound for Wilson must use locality/pinning/gauge-specific cancellation, not positivity/RP or coarse-law structure. It is not a counterexample to actual SU(2) Wilson.

---

## 5. Status for actual SU(2) Wilson and what is missing

1. **What is proved here.** Theorem 1 (2.1)-(2.3), the quadratic compression identities (1.2)-(1.3), the capacity bound (2.4)-(2.6), and the dyadic product estimate (2.7) are `PROVED` Hilbert-space facts for every measure. The product-Gaussian trial `C_wc(g)=1/(4+2/n')→1/4` with raw `R_coh=(2/3)n'^3` is `PROVED` exact. The RP Gaussian growth (4.1) is `PROVED` algebra (with `QUOTE` for the model construction); the 1D/2D Gaussian tables are `NUMERICAL`; the 2D `Z_2` gauge `R_coh=4` and Wilson `Q_2` coherence/energy numbers are `QUOTE`.

2. **Why the weighted bound is the right replacement.** Raw `R_coh≤C n'^2` is false at second chaos (`(2/3)n'^3` product Gaussian) and at leading even SU(2) Wilson order (`n'^3-\frac12n'^2`). The weighted bound keeps the actual denominator `A(g)=E'_{n'}(g∘c)` and is satisfied by both exact obstruction channels (`1/4` and `O(1)` respectively), and by all local Gaussian/2D gauge testbeds checked. It implies M2 with constant `α_0K` once the fibre gap `λ_min(D)≥λ_0>0` is uniform, and it is equivalent to M2 up to `(α_*,||D||)`.

3. **What is still missing for Wilson.** For every top-step and intermediate tower law `μ^{(j)}` and all coarse gauge-invariant `g`:
   - weighted two-channel bound `C_wc,j≤K` (equiv. `||Σ_xw_x(g)||^2≤K n'^6 A_j(g)` in 4D), all `g`, all orders in `β_W`;
   - uniform fibre margin `λ_min(D_j)≥λ_0>0` (so `α_{*,j}≤1/λ_0`), or the relative margin version with `C_A^0>1/λ_0`;
   - coarse defect `L_c≤β_j A_j` with `β_j≤1+K_1/n_{j-1}`.
   The leading single-plaquette `Q_2` channel and local testbeds are compatible, but the all-`g`/all-order/intermediate-law estimates are not proved in the audited corpus (`OPEN`; v7 Remark 123). The RP counterexample (4.1) rules out deriving `C_wc≤K` from positivity/RP alone; the needed input is Wilson-specific locality/pinning/curvature cancellation. No a breakthrough claim.

---

## 6. Files, reproducibility, limitations

- `REPORT.md` - this report.
- `checks.py` - self-contained checks (runs in ~14s; output `checks.log`):
  - **§A** random positive block model on 8 states: verifies `P T U=n'^{-d}\sum P R_x U` (`1.4e-16`), `Q T^2Q-A^2=Z^*Z` (`9.2e-16`), both inequalities (2.3), and capacity residual (2.4).
  - **§B** exact Fraction 4D product-Gaussian trial (`R_coh=(2/3)n'^3`, `C_wc=1/(4+2/n')→1/4`) and all degree-`≤2` 1D product-Gaussian exact diagonalization for `n'=4,6,8` (`C_wc^max=1/3,3/8,2/5`).
  - **§C** 1D massive Gaussian first-chaos legal tori (`m²=1,0.25,0.01`, `n=2,4,8`): `C_wc`, `n'^2κ`, `α_*` table.
  - **§D** RP all-to-all Gaussian block/fibre constant-mode `C_wc(e_c)=n'^2ρ(1-r)^2/(6(1+r))→0.0097566n'^2` and `κ→675/3619`.
- `checks.log` - captured output; all assertions pass (`ALL SECTIONS COMPLETED`).

**Limitations.** (i) Floating-point eigenvectors in §B2/§C are double precision (`NUMERICAL`), not interval-certified; §B1/§D rational algebra is exact. (ii) The product-Gaussian checks are finite-chaos (first/second) except the closed-form single-trial identity (3.1)-(3.2); no all-chaos local Gaussian theorem is claimed. (iii) The RP Gaussian counterexample is a nonlocal block/fibre law, not an SU(2) Wilson measure; SU(2) `C_wc≤K` and intermediate tower laws remain `OPEN`. (iv) 2D `Z_2` gauge and Wilson `Q_2` numbers are `QUOTE` from LOWDIM_SCALING and M2_SHELL, not recomputed here. (v) No proof or disproof of the actual Clay mass gap / Wilson `(H2)` is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
