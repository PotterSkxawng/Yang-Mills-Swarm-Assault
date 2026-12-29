# earlier report - X3 Red-Team on C03-L5: exact local geometry and counterexamples at nonzero-momentum resonances

## Integrator card

- **Ledger item moved:** C03-L5 - *Nonzero modes, principal holonomy reduction, and noncommuting determinant contributions to the principal-box effective action* (adversarial boundary-case/counterexample lane).
- **Opening exploited:** earlier report F1/F2 (nonzero-momentum resonance `alpha=+-k/2` of `L_k(A)`; claim of "conical `|t|` singularity" at each resonance; non-uniform `k=0` slope), earlier report R1/R2 (`k=0` conical obstruction, `E_harm`), earlier report principal-lift/centre-stratum obstruction, earlier report finite-box group-link determinants, earlier report global `V_nz` range, earlier report CLAIM (C03-L3 finite-torus census interface only).
- **Result / ledger status change:** C03-L5 moves from "nonzero-momentum resonances are conical cusps, dense on the flat-chart commuting cone" to a **sharp local normal-form theorem plus exact counterexamples/errata**: the resonance cusp is governed by an explicit nonnegative quadratic form `Q_k(z)` (not an isotropic radial cone); there is a 2D exceptional collinear-transverse cone where the singularity is absent and `F_k` is real-analytic even; purely transverse relative and spectator perturbations can still give cusps; the resonance set is a locally finite family of 2-spheres in the flat finite-momentum chart (not dense) and a finite grid in the compact principal cell; the `k=0` cusp slope has a general tilt-quotient formula `S_perp`. Consequence: the reduced nonzero-mode contribution cannot be a smooth bounded holonomy potential across resonance surfaces; the principal-box/(P_hol) nonzero-mode sheet needs explicit soft-mode subtraction/regulation. Actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and mass gap remain `OPEN`.
- **Labels:** T1/T4/T5 `PROVED` (exact finite-model algebra/spectral perturbation); T2/T3 `PROVED` exact identities + `COUNTEREXAMPLE`/`ERRATUM` to earlier report F1/F2 wording; survival list `PROVED`/scope-checked. No actual-Wilson claim.
- **Key constants / exact certificates:** `Q_k` formula with exact sample values `4, 0, 2, 4, 0, 26, 184/9`; determinant-polynomial coefficients `c2 = 4|k|^4 Q_k` verified exactly for 9 cases (`16, 0, 8, 8, 32, 64, 0, 144256/9, 416`); single-transverse exact charpoly `lambda^3-(5+8t^2)lambda^2+(4+8t^2+16t^4)lambda-16t^4` and `F_k(t)=1/2+sqrt(1+4t^2)`; multi-common-tilt exact charpoly `lambda^3-(10+16t^2)lambda^2+(16+32t^2+64t^4)lambda-128t^4`, `F_k(t)=sqrt(2)(1/2+sqrt(1+4t^2))`; longitudinal exact `F_k(t)=3/2+|t|+t` near `0` (one-sided slopes `0,2`, jump `2=sqrt(Q)`, `Q=4`); `k=0` report example `S_perp=4`, `det` `t^2` coeff `2304`, eigenvalues `4/25,301/25,303/25` at `t=1/10`; non-tilt `alpha=(1,2,0)`: `S_perp=1`, `det` `t^2` coeff `1600`; compact principal cell grid `7^3-1=342` absolute angle triples, `13^3-1=2196` signed `k`-labels (`1098` spheres `k~-k`), `3<pi<7/2`.
- **Files:** `the working archive/earlier report/REPORT.md`, `the working archive/earlier report/checks.py`, `the working archive/earlier report/checks.log` (**60 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no external reads), `the working archive/earlier report/CLAIM.md`.
- **One-line public summary:** Exact normal-form analysis at nonzero-momentum resonances shows the reduced nonzero-mode singularity is an anisotropic quadratic-form cusp, not a radial cone: a collinear-transverse cone is analytic, relative/spectator transverse perturbations can cusp, and the resonance set is locally finite in finite volume.
- **Scope:** reduced flat-chart constant-connection / adjoint one-loop model on the finite periodic torus (`A_j in R^3`, `k in Z^3`, `L_k(A)=sum_j(k_j I-B_j)^2`), its commuting holonomy locus and compact principal-box angle grid. **No actual 4D SU(2) Wilson statement, no `(B°)`/`(B_tun)`/`E`/mass-gap implication; all remain `OPEN`.**

---

## 0. Verdict table

| # | Claim | Label | Exact evidence |
|---|---|---|---|
| T1 | At a nonzero-momentum resonance `A^0_j=(k_j/2)n` (`k!=0`), the lowest eigenvalue of `L_k(A^0+t z)` is `Q_k(z)t^2+O(t^3)`, `Q_k(z)=4 sum_j(z_j.n)^2 + 2(sum_j|z_j^perp|^2 - |sum_j k_j z_j^perp|^2/|k|^2)`, with `Q_k>=0`. If `Q_k>0`, `F_k=1/2 Tr sqrt(L_k)` has cusp `F_k(A^0+t z)=F_k(A^0)+c_1(z)t+1/2 sqrt(Q_k)|t|+O(t^2)` (derivative jump `sqrt(Q_k)`). If `Q_k=0`, then `z_j=k_j v` for one `v perp n`, all `A_j` stay collinear and `F_k=|k|(1/2+sqrt(1+4t^2|v|^2))` is real-analytic even. | `PROVED` | §2; `checks.py` S1-S2 (det `t^2` coefficient `=4|k|^4Q_k`, exact charpolys) |
| T2 | Counterexamples to any isotropic "conical `|t|` at every resonance" reading: (a) pure transverse single-mode `A_1=(1/2)e_3+t e_1`, `k=(1,0,0)` has `Q_k=0` and exact analytic `F_k=1/2+sqrt(1+4t^2)`; (b) multi-mode relative transverse `k=(1,1,0)`, `z_1=e_1,z_2=e_2` has `Q_k=2` and a cusp; (c) spectator `k=(1,0,0)`, `A_2=t e_1` has `Q_k=2`; (d) longitudinal `A_1=(1/2+t)e_3` has exact one-sided slopes `0,2`, not symmetric `+-`. | `PROVED`; `COUNTEREXAMPLE`/`ERRATUM` to earlier report F1 wording | §3; `checks.py` S1-S2 |
| T3 | Resonance topology: in the finite-momentum flat chart `k in Z^3` the zero locus is the locally finite family of 2-spheres `{A_j=(k_j/2)n, n in S^2}` indexed by `k/2 in (1/2)Z^3` mod `k~-k` (discrete in radius/subspace, **not dense**). In the compact principal Weyl cell `0<=theta_j<pi`, resonances are the finite grid `theta_j=|k_j|/2`, `|k_j|<=6`: `7^3-1=342` absolute angle triples (`13^3-1=2196` signed `k` labels, `1098` spheres). Only a continuum momentum `k in R^3` (or unbounded lift-folding) makes the resonance set fill the commuting cone. | `PROVED`; `ERRATUM` to earlier report F1 "flat chart dense" | §4; `checks.py` S4 |
| T4 | General `k=0` cone at nonzero commuting base `A^0_j=alpha_j n`: for `A_j(t)=alpha_j n+t(w_j n+y_j)`, `lambda_min=4t^2 S_perp+O(t^3)`, `S_perp=sum_j|y_j|^2-|sum_j alpha_j y_j|^2/|alpha|^2>=0`; cusp term `|t|sqrt(S_perp)`. It vanishes on the common-rotation cone `y_j=alpha_j v`; earlier report F2's `|t|sqrt(S_z)` is the exact tilt-gauge `sum alpha_j y_j=0` value. | `PROVED`; sharpening of earlier report F2 | §3.5; `checks.py` S3 |
| T5 | C03-L5 structural consequence: the reduced nonzero-mode contribution is not smooth across the resonance grid/2-spheres; its singular part is the exact cusp above, not removable by a smooth counterterm and not bounded-uniformly approximated near resonances. Any principal-holonomy reduction `H_cl+U` with `U` bounded smooth must subtract/regulate the soft-mode surfaces; in the continuum-momentum limit the soft surfaces become dense in the commuting cone. | `PROVED` (reduced model); actual Wilson `OPEN` | §5 |
| Survival | earlier report F1 zero locus/kernel, witness spectrum `{0,1,4}`, noncommuting no-resonance; F2 non-uniform identity slope and bounds; F3 positive-`cW` scaling and invalid free-rotor bound; F4 `E_harm`/invariant ring; earlier report R2/R4; earlier report centre-stratum cluster obstruction; earlier report finite-box determinants/inversion; earlier report `V_nz` range. | `PROVED`/scope-checked (spot checks only) | §6; `checks.py` S5 |

---

## 1. Setup and inherited objects

Work in the reduced flat-chart constant-connection model of earlier report/earlier report/earlier report. For `A=(A_1,A_2,A_3) in (R^3)^3`, `k in Z^3` and `ad_A v=2A x v`, set
\[
B(A)=i\,ad_A=2i[A]_\times\quad(\text{Hermitian }3\times3),\qquad
L_k(A)=-\sum_{j=1}^3(ik_j+ad_{A_j})^2=\sum_{j=1}^3(k_j I-B(A_j))^2.
\tag{1.1}
\]
Each `k_jI-B(A_j)` is Hermitian, so `L_k(A)>=0` for all real `A,k`; `L_k(A)` is complex Hermitian with real eigenvalues. The literal nonzero-mode Casimir sum is
\[
F(A)=\sum_{k\in\mathbb Z^3}F_k(A),\qquad F_k(A)=\frac12\sum_{\alpha=1}^3\sqrt{\lambda_\alpha(k,A)}
\tag{1.2}
\]
(formally regularized; local statements below concern a single summand `F_k` and the pair `+-k`). At `k=0`, `L_0(A)=-sum_j ad_{A_j}^2=4sum_j(|A_j|^2I-A_jA_j^T)`.

We use the same Fourier normalization as earlier report's witness `A_1=(1/2)e_3, A_2=A_3=0, k=(1,0,0)` (period `2pi` torus, integer momenta). The physical continuum torus convention changes `k` to `2pi n/L`; §4 records the exact difference. No actual Wilson object is represented by (1.1)-(1.2).

---

## 2. T1 - Exact local normal form at nonzero-momentum resonances

### 2.1 Resonance locus and kernel (survives earlier report F1)

Write `B_j^0=i ad_{A^0_j}`. For a commuting triple `A^0_j=alpha_j n` with common unit `n`, choose `e_3=n` and `u_+=(e_1+ie_2)/sqrt(2)`, `u_-=(e_1-ie_2)/sqrt(2)`. One computes
\[
B_j^0 u_+=2\alpha_j u_+,\quad B_j^0 u_-=-2\alpha_j u_-,\quad B_j^0 e_3=0.
\]
Hence `L_k(A^0)` has eigenvalues
\[
\lambda(0)=0\ \text{on }u_+\text{ iff }\alpha_j=k_j/2\ \forall j,\qquad
\lambda(0)=\sum_j(k_j-2\alpha_j)^2\ \text{on }u_+;
\]
on `u_-` the eigenvalue is `sum_j(k_j+2\alpha_j)^2`, on `e_3` it is `|k|^2`. Thus for `k!=0` the kernel appears precisely on `alpha=+-k/2`. For noncollinear `A_i,A_j`, an eigenvector of `B(A_j)` with eigenvalue `k_j!=0` is Hermitian-orthogonal to `A_j` and its complex span is 2D real; a common eigenvector of two noncollinear `A_i,A_j` would have to lie in the 1D real orthogonal complement and be a nonzero-eigenvalue null vector, impossible. So all nonzero-momentum resonances lie on the commuting cone. This part of earlier report F1 (and its `{0,1,4}` witness, `det L_0=0` on the commuting triple, positive determinant on the noncommuting sample) is re-verified exactly in `checks.py` S0. At `A^0_j=(k_j/2)e_3`, `L_0` has kernel `span(e_1+i e_2)` with the other eigenvalues `|k|^2` and `4|k|^2` (simple since `k!=0`).

### 2.2 Second-order eigenvalue: the quadratic form `Q_k`

Let `k!=0`, `A^0_j=(k_j/2)e_3`, and perturb
\[
A_j(t)=A^0_j+t z_j,\qquad z_j=w_j e_3+y_j,\quad y_j=(x_j,y_j,0)\perp e_3.
\]
Put `C_j=i ad_{z_j}` and `D_j^0=k_j I-B_j^0`, so `D_j(t)=D_j^0-t C_j` and `L_k(t)=sum_j D_j(t)^2=L_0+tH_1+t^2H_2`, with `H_1=-sum_j(D_j^0C_j+C_jD_j^0)`, `H_2=sum_j C_j^2`.

Exact matrix elements on the normalized zero mode `u_+` (with `v=e_1+ie_2=sqrt(2)u_+`):
\[
C_j u_+=2w_j u_+-\sqrt{2}(x_j+i y_j)e_3,\qquad
D_j^0u_+=0,\quad D_j^0e_3=k_je_3,\quad D_j^0u_-=2k_ju_-.
\tag{2.1}
\]
Therefore
\[
H_1u_+=\sqrt{2}\Big(\sum_j k_j(x_j+i y_j)\Big)e_3,\qquad
\langle u_+,H_2u_+\rangle=2\sum_j\big(2w_j^2+x_j^2+y_j^2\big).
\tag{2.2}
\]
The eigenvalue `0` is simple. Standard second-order perturbation gives `lambda_min(t)=Q_k(z)t^2+O(t^3)` with
\[
\boxed{\ Q_k(z)=2\sum_j(2w_j^2+x_j^2+y_j^2)-\frac{2\big|\sum_jk_j(x_j+iy_j)\big|^2}{|k|^2}\ }
\tag{2.3}
\]
or invariantly, for any unit `n` (with `z_j^perp=z_j-(z_j.n)n`),
\[
\boxed{\ Q_k(z)=4\sum_j(z_j\cdot n)^2+2\left(\sum_j|z_j^\perp|^2-\frac{\big|\sum_j k_j z_j^\perp\big|^2}{|k|^2}\right)\ }\ge0.
\tag{2.4}
\]
Nonnegativity is immediate from Cauchy-Schwarz:
\[
\Big|\sum_jk_j z_j^\perp\Big|^2\le\Big(\sum_jk_j^2\Big)\Big(\sum_j|z_j^\perp|^2\Big)=|k|^2\sum_j|z_j^\perp|^2.
\]
Equality in (2.4) holds iff `z_j.n=0` for all `j` and the complex vector `(x_j+iy_j)` is proportional to the real vector `(k_j)`, i.e.
\[
Q_k(z)=0\quad\Longleftrightarrow\quad z_j=k_jv\ \ \text{for one fixed }v\perp n.
\tag{2.5}
\]

### 2.3 The cusp theorem and its exact exception

The other two eigenvalues at `t=0` are `|k|^2` and `4|k|^2` (distinct positive), hence are real-analytic in `t`; their square-root sum contributes an analytic linear term `c_1(z)t`.

- If `Q_k(z)>0`, then `lambda_min(t)=Q_k(z)t^2+O(t^3)` and `sqrt(lambda_min)=sqrt(Q_k)|t|+O(t^2)`. Thus
  \[
  F_k(A^0+tz)=F_k(A^0)+c_1(z)t+\tfrac12\sqrt{Q_k(z)}\,|t|+O(t^2),
  \tag{2.6}
  \]
  and the one-sided slopes at `t=0` differ by exactly `sqrt(Q_k(z))` (not necessarily symmetric about `0`, because of `c_1(z)t`).
- If `Q_k(z)=0`, then by (2.5) `z_j=k_jv` with one `v perp n`, so
  `A_j(t)=k_j((1/2)n+tv)=k_jc(t)` are all collinear along the real vector `c(t)`. Let `rho=2|c(t)|=sqrt(1+4t^2|v|^2)`. Then `B(A_j(t))=k_jB(c(t))`, `B(c)` has eigenvalues `0,+-rho`, and
  \[
  \operatorname{spec}L_k(A(t))=\big\{|k|^2,\ |k|^2(1-\rho)^2,\ |k|^2(1+\rho)^2\big\},
  \]
  \[
  F_k(A(t))=\frac{|k|}{2}\big[1+(\rho-1)+(1+\rho)\big]
  =|k|\Big(\frac12+\sqrt{1+4t^2|v|^2}\Big),
  \tag{2.7}
  \]
  which is **real-analytic and even in `t`** (for all real `t`; at `t=0` it equals `3|k|/2`). There is no cusp on the 2D collinear-transverse cone (2.5).

### 2.4 The `+-k` pair in the full sum

At `A^0=(k/2)n`, both `L_k` and `L_{-k}` are singular at the same point: `u_+` is the zero mode of `L_k` and `u_-` is the zero mode of `L_{-k}`. Formula (2.4) is invariant under `k->-k` (the phase modulus is unchanged), so each of the two Fourier modes contributes `1/2 sqrt(Q_k)|t|`; the full sum over all `k in Z^3` has total cusp coefficient `sqrt(Q_k(z))|t|`. (In a real-mode pairing convention one real doubled mode carries the same total `sqrt(Q_k)|t|`; the per-mode coefficient is `1/2 sqrt(Q_k)`.)

---

## 3. T2 - Sharp counterexamples and errata to the "conical cusp" reading

All eigenvalues and characteristic polynomials below are verified by exact rational/complex-rational arithmetic in `checks.py` S1-S2, with no floating-point decisions.

### 3.1 Single-mode pure transverse: an exact analytic counterexample

Take `k=(1,0,0)`, `A^0_1=(1/2)e_3`, `A^0_2=A^0_3=0`, and
\[
A_1(t)=(t,0,1/2),\quad A_2=A_3=0,\quad z_1=e_1.
\]
Then `Q_k(z)=0` by (2.5) (`z_1=k_1v` with `v=e_1`). `L_k(A)=(I-B(A_1))^2`, and `B(A_1)` has eigenvalues `0,+-sqrt(1+4t^2)`; hence
\[
\operatorname{spec}L_k(A(t))=\Big\{1,\ \big(1-\sqrt{1+4t^2}\big)^2,\ \big(1+\sqrt{1+4t^2}\big)^2\Big\},
\]
\[
F_k(t)=\frac{1+\big|1-\sqrt{1+4t^2}\big|+\big(1+\sqrt{1+4t^2}\big)}2
=\frac12+\sqrt{1+4t^2}
=\frac32+2t^2-2t^4+4t^6-\cdots .
\tag{3.1}
\]
The exact characteristic polynomial checked in `checks.py` S2 is
\[
\lambda^3-(5+8t^2)\lambda^2+(4+8t^2+16t^4)\lambda-16t^4,
\]
with `t^2` coefficient of `det L_k(t)` zero and `t^4` coefficient `16`. At the rational Pythagorean point `t=2/3`, the exact eigenvalues are `1, 4/9, 64/9` and `F_k=13/6`. Thus there is **no `|t|` term at all** along this transverse direction: the singularity is not an isotropic 9D cone. (The same path has `Q=0` for every `k` proportional to `e_1`; for `k=(1,1,0)` the analogous common tilt `z_1=z_2=e_1` is also analytic even; see below.)

### 3.2 Transverse relative and spectator perturbations can still cusp

- **Multi-mode relative transverse.** `k=(1,1,0)`, `A^0_1=A^0_2=(1/2)e_3`, `A^0_3=0`, `z_1=e_1`, `z_2=e_2`. Both perturbations are purely transverse (`z_j.e_3=0`), yet
  `Q_k=2(1+1)-2|1+i|^2/2=4-2=2>0`.
  The exact determinant polynomial has `t^2` coefficient `4|k|^4Q_k=4*4*2=32`; the lowest eigenvalue starts `2t^2` and `F_k` has cusp coefficient `(1/2)sqrt2` per Fourier mode. This refutes any attempt to restrict nonzero-momentum cusps to longitudinal directions.
- **Spectator mode with zero momentum component.** `k=(1,0,0)`, `A^0_1=(1/2)e_3`, `A^0_2=A^0_3=0`, `z_2=e_1` (so `z_1=z_3=0`). Here `Q_k=2(1)-0=2>0` (the `j=2` term has `k_2=0`, so the weighted sum vanishes but `|z_2|^2` does not). Exact `det` `t^2` coefficient is `8=4*1*2`. Thus a perturbation in a component with zero Fourier momentum can create the cusp.
- **Common collinear transverse tilt is the unique analytic cone.** For `k=(1,1,0)`, `z_1=z_2=e_1` (`z_j=k_jv`), `Q_k=0`. Exact charpoly:
  \[
  \lambda^3-(10+16t^2)\lambda^2+(16+32t^2+64t^4)\lambda-128t^4,
  \]
  with exact eigenvalues `{2, 2(rho-1)^2, 2(rho+1)^2}`, `rho=sqrt(1+4t^2)`, and
  `F_k(t)=sqrt(2)(1/2+sqrt(1+4t^2))`; at `t=2/3`, eigenvalues are `2, 8/9, 128/9` and `F_k=13 sqrt(2)/6`. This confirms (2.5)/(2.7) exactly.

### 3.3 Longitudinal cusp and non-symmetric one-sided slopes

For `k=(1,0,0)`, `A^0_1=(1/2)e_3`, `z_1=e_3` (`Q_k=4`), direct exact spectrum of `L_k` is `1, (2t)^2, (2+2t)^2` for `|t|<1/2`; hence
\[
F_k(t)=\frac{1+2|t|+(2+2t)}2=\frac32+|t|+t=
\begin{cases}\frac32+2t,&t>0,\\[2pt]\frac32,&t<0.\end{cases}
\tag{3.2}
\]
The one-sided slopes are `0` and `2`; their jump is `2=sqrt(Q_k)` as predicted, and the function is not even in `t`. Checks at `t=1/10` give exact eigenvalues `{1, 1/25, 121/25}` and `F_k=17/10`; at `t=-1/10`, `{1, 1/25, 81/25}` and `F_k=3/2`. Thus "conical" means a derivative jump with magnitude `sqrt(Q_k)`, not a symmetric `c|t|` cone; earlier report's qualitative statement of a cusp survives in the longitudinal/relative sectors, but its geometry needs (2.4)-(2.7).

### 3.4 Exact sample table (`checks.py` S1)

| `k` | perturbation `z` | `Q_k` exact | `det` `t^2` coeff `=4|k|^4Q_k` | leading behavior |
|---|---|---:|---:|---|
| `(1,0,0)` | `z_1=e_3` | `4` | `16` | cusp `|t|` (slopes `0,2`) |
| `(1,0,0)` | `z_1=e_1` | `0` | `0` (`t^4`: `16`) | analytic even (3.1) |
| `(1,0,0)` | `z_2=e_1` | `2` | `8` | cusp `(1/2)sqrt2 |t|` per mode |
| `(1,1,0)` | `z_1=e_1,z_2=e_2` | `2` | `32` | cusp `(1/2)sqrt2 |t|` per mode |
| `(1,1,0)` | `z_1=e_1,z_2=-e_1` | `4` | `64` | cusp `|t|` per mode |
| `(1,1,0)` | `z_1=z_2=e_1` | `0` | `0` (`t^4`: `128`) | analytic even (3.2) |
| `(2,-1,3)` | longitudinal `(1,-2,1/3)e_3` | `184/9` | `144256/9` | cusp |
| `(1,1,0)` | `z_1=(1,0,1), z_2=(0,1,2), z_3=(0,0,-1)` | `26` | `416` | mixed cusp |

### 3.5 T4 - General `k=0` cone (sharpening of earlier report F2)

At `k=0`, `A^0_j=alpha_j n` with `alpha!=0`, `L_0(A)=sum_jB(A_j)^2`, kernel `span(n)` (1D), other eigenvalues `4|alpha|^2,4|alpha|^2`. For `A_j(t)=alpha_j n+t(w_j n+y_j)`, `y_j perp n`, exact second variation gives
\[
\lambda_{\min}(t)=4t^2S_\perp+O(t^3),\qquad
S_\perp=\sum_j|y_j|^2-\frac{\big|\sum_j\alpha_j y_j\big|^2}{|\alpha|^2}\ge0,
\tag{3.3}
\]
so the `F_0=1/2Tr sqrt(L_0)` cusp term is `|t|sqrt(S_perp)`. The longitudinal components `w_j n` do not enter at this order (collinear deformation keeps the zero mode). Equality `S_perp=0` holds iff `y_j=alpha_jv` (common rotation of the axis), where `F_0=2|alpha|sqrt(1+t^2|v|^2)` is analytic even. In the tilt gauge `sum alpha_j y_j=0`, `S_perp=sum|y_j|^2`, recovering earlier report F2's `|t|sqrt(S_z)` independent of `alpha`; in a non-tilt path `alpha=(1,2,0)`, `y_1=e_1,y_2=e_2`, `S_perp=2-5/5=1`, and exact `det L_0(t)` has `t^2` coefficient `64|alpha|^4S_perp=64*25*1=1600` (checked). For earlier report's example `alpha=(1,1,1)`, `z_1=(1,0,0),z_2=(0,1,0),z_3=(-1,-1,0)`, `S_perp=4`, `det` `t^2` coefficient `2304`, exact eigenvalues at `t=1/10` are `4/25,301/25,303/25`, and `L_0e_3=16t^2e_3`. Thus earlier report F2's tilt-gauge result and identity-holonomy nonuniformity (its `Z` example has `Z^TZ` eigenvalues `3,1,0`, slope `3+sqrt3`) survive, while (3.3) supplies the general formula and the exact zero-cusp common-rotation counterexample (`det L_0(t)=0` identically).

---

## 4. T3 - Final correction: resonance-set topology and density (erratum to earlier report F1)

earlier report F1 states: "On the flat chart the resonance set is dense in the commuting cone; in the compact cell it is the finite rational grid `k/2`." In the finite-period Fourier model `k in Z^3` of its own witness:

1. **Flat chart (all lifts, finite momentum).** For fixed `k!=0`, the zero locus is
   \[
   \Sigma_k=\{(A_1,A_2,A_3)=(k_1/2)n,(k_2/2)n,(k_3/2)n:\ n\in S^2\},
   \]
   a 2-sphere of radius `|k|/2` in a 3D subspace of `(R^3)^3`. Since `n` runs over `S^2`, `Sigma_k=Sigma_{-k}`; distinct spheres are indexed by `k` modulo `+-` in `(1/2)Z^3\setminus{0}`. In any ball `|A|<=R`, `|k|/2<=R`, so only finitely many `k` contribute (e.g. `4168` signed lattice `k` with `|k|<=10` in a radius-`5` ball). The union is **locally finite and discrete in radius, not dense** in the commuting cone. (The sphere `Sigma_k` sits inside the 5D rank-1 commuting cone, not in a 9D open set; its codimension in the cone is 3.)
2. **Compact principal Weyl cell.** With the principal lift `0<=theta_j<pi`, a resonance requires `theta_j=|k_j|/2` with integer `|k_j|<2pi`, i.e. `|k_j|<=6` (`6/2=3<pi`, while `7/2=3.5>pi`). The coefficient grid has `7^3-1=342` nonzero absolute triples (`13^3-1=2196` signed `k` labels, `1098` spheres modulo `k~-k`); every resonance lies on pairwise commuting principal holonomies with axes common. The grid is finite, not dense.
3. **Where density does appear.** If one takes continuum spatial momentum `k in R^3` (box size `L->infinity` with `k=2pi n/L` scaled, or a continuum one-loop momentum integral), then for every commuting `alpha` one can take `k=2alpha`, so the resonant soft-mode condition sweeps the whole commuting cone; likewise, if one identifies all lifts modulo `pi` while letting the integer momentum `k` range unbounded, the projected grid `k/2 mod pi` is dense. Neither is the finite-period flat-chart model of earlier report F1. The errata are quantifier/convention corrections; the physical conclusion that nonzero modes produce soft-mode singularities (and obstruct a smooth bounded nonzero-mode potential) is unchanged, and is strengthened by the exact normal form (2.4)-(2.7).

---

## 5. T5 - Consequences for C03-L5, principal holonomy reduction and the principal-box nonzero-mode sheet

All statements in this section are in the reduced flat-chart/finite-torus model; no actual-4D-Wilson upgrade is made.

1. **Nonzero-mode contribution is not a smooth bounded holonomy function.** By (2.6), at every resonance `A^0=(k/2)n` and every perturbation with `Q_k(z)>0`, `F_k` has a nonzero derivative jump `sqrt(Q_k(z))`; by (3.1)/(3.2) the singular locus is the collinear-transverse 2D cone `z_j=k_jv`, where `F_k` is analytic even. Hence the earlier earlier report F1 statement "conical cusps at every resonance" is corrected to: *anisotropic quadratic-form cusp except on the collinear-transverse cone*. The cusp cannot be removed by a local `cW` counterterm (earlier report R1/earlier report F3 show the `k=0` conical term is not smooth and `cW` is smooth in `A`); the same holds here because `cW(A)` is smooth in `A` while `F_k` has a nonzero slope jump along every `Q_k>0` direction.
2. **What a principal holonomy reduction must handle.** A representation of the constant-holonomy sector as `H_cl + U` with bounded measurable SO(3)-invariant `U` (the hypothesis `(P_hol)` used by C03-L4/L8) cannot treat the full nonzero-mode determinant as a smooth bounded function across the resonance surfaces. In the compact principal cell the resonances are only the finite 342-angle grid (a measure-zero set in the 3D holonomy torus), so an `L^2`-a.e. bounded potential is not immediately contradicted; but any continuity/differentiability statement across the holonomy cell, and any uniform approximation by smooth SO(3)-invariant functions, fails at the exact cusp coefficient `sqrt(Q_k)`. In the continuum-momentum limit the resonance surfaces fill the commuting cone, so even a.e. smoothness fails unless all soft resonant modes are subtracted/regulated. This sharpens the C03-L5 "principal holonomy reduction" leaf without claiming its resolution.
3. **Relation to `E_harm` and `cW`.** `E_harm(alpha)=2|alpha|` (earlier report R2; non-periodic, Weyl-oscillation `2sqrt3*pi`) is the transverse ground energy inside `H_cl`, not an independent added potential (earlier report F4); the present result adds that nonzero-momentum soft modes are a separate, explicit non-smooth contribution at the discrete resonance grid, distinct from the `k=0` Cartan cone and from `cW` scheme shifts. earlier report F3's positive-`cW` scaling `H_cl(1)+cW=(1+c)^{1/3}H_cl(1)` and its consequence that large positive `cW` lifts `(B°)` survive: the cusp normal form is orthogonal to the smooth `W` coupling shift.
4. **Actual Wilson scope firewall.** None of T1-T5 is a 4D SU(2) Wilson theorem: `L_k(A)` is a flat-chart adjoint fibre operator, `F_k` is its literal one-loop mode sum, and the resonance grid depends on the finite-period momentum convention. Actual-Wilson `(B°)`, `(B_tun)`, `E`, `V_eff`, mass gap, flux gaps and Clay status remain `OPEN`; no consumer theorem may cite T1-T5 as actual-Wilson input without a separate nonzero-mode control theorem and compact transfer.

---

## 6. Robustness: what survives unchanged (and exact spot checks)

- **earlier report F1 kernel/resonance locus:** `L_k(A)=sum_j(k_jI-B_j)^2`, zero modes on the commuting cone exactly at `alpha=+-k/2`, no noncommuting common eigenvector for `k!=0`; witness `A_1=(1/2)e_3,k=(1,0,0)` has exact spectrum `{0,1,4}`, kernel `e_1+i e_2`; `L_0` commuting kernel classification. Re-verified exactly (S0); general signed `k=(2,-1,3)` exact eigenvalues `{0,14,56}`.
- **earlier report F2 identity-holonomy non-uniformity:** `A=tZ` slope `c(Z)=sum_k sqrt(S_Z-sigma_k^2)` and jump `2 -> 3+sqrt3` survive; the general `k=0` slope (3.3) reduces to their tilt-gauge formula and adds the common-rotation zero-cusp case.
- **earlier report F3:** `H_cl(1)+cW=(1+c)^{1/3}H_cl(1)`; positive-`cW` lift of `(B°)` and invalidity of the free-rotor trial lower bound survive as accepted; coefficient match spot-checked.
- **earlier report F4 / earlier report R2/R4:** `E_harm` non-periodicity; `R[V]^{SO(3)}=R[G]⊕det V R[G]`; odd `O28` sector. Spot-checked.
- **earlier report:** principal-lift uniqueness on `M°`, no continuous global lift, exact centre-stratum cluster sets `[0,3pi^4]` etc., and non-extension of `a_2^*`, `D_0^*`; unaffected (we only use the local resonance algebra, which is separate).
- **earlier report:** finite-box group-link determinants, `L=2` lift blindness, same-traces witness, inversion evenness and finite-group census; unaffected.
- **earlier report:** global `V_nz` range `[-Omega_nz,0]`, `Omega_nz=3.374903941761...`; unaffected.
- **Non-Wilson status:** actual 4D SU(2) Wilson targets remain `OPEN`; no constants from C03-L1 Ritz are changed.

---

## 7. Reproducibility

```sh
cd the working archive/earlier report
python3 checks.py > checks.log    # pure Python 3 stdlib, deterministic, 60 PASS / 0 FAIL, <1 s
```

`checks.py` uses only exact `Fraction` arithmetic (including exact complex-rational `Q(i)` 3x3 matrices and exact entries-as-polynomials-in-`t` for determinant/characteristic polynomials); no floating point enters any PASS/FAIL decision except the harmless topology count loop (which uses exact integer bounds; it could equally be written with rationals). Sections:
- **S0:** `L_k` Hermiticity, earlier report `{0,1,4}` witness, general signed `k`, noncommuting positive-definite sample, earlier report `k=0` eigen/cartan checks.
- **S1:** exact determinant polynomial `det L_k(A^0+tz)` for 9 cases; checks `[t^2]det=4|k|^4 Q_k` and formula values, including exceptional zero cases and `t^4` coefficients.
- **S2:** exact characteristic polynomials for single transverse `A_1(t)=(t,0,1/2)`, single longitudinal, multi common tilt; rational Pythagorean roots at `t=2/3`; exact cusp values at `t=+-1/10`.
- **S3:** `k=0` general `S_perp` formula, report example `det` coeff `2304`, common-rotation `det==0`, non-tilt `alpha=(1,2,0)` coeff `1600`.
- **S4:** compact grid counts `342/2196/1098`, max grid angle `3<pi<7/2`, flat-chart ball local finiteness count.
- **S5:** F2 `Z^TZ` eigenvalues, F3 coefficient match, `E_harm`, invariant dimensions, random Hermiticity/det check.

No files outside `the working archive/earlier report/` are written; seeds are read-only and not imported.

---

## 8. Credits and final labels

Internal inputs only (read-only): earlier report F1-F4, earlier report R1-R4, earlier report, earlier report, earlier report, earlier report, earlier report/earlier report model setup; sibling report CLAIM files read for overlap checking (earlier report owns the finite-torus C03-L3 census; this lane is the C03-L5 local-singularity boundary/counterexample audit). No external code, data or unlicensed material used; pure Python 3 standard library.

**Final labels:** T1 `PROVED` (exact normal form); T2 `PROVED` identities + `COUNTEREXAMPLE`/`ERRATUM` to earlier report F1 "conical at every resonance" (radial-cone reading); T3 `PROVED` topology + `ERRATUM` to earlier report F1 flat-chart density; T4 `PROVED` sharpening of earlier report F2; T5 `PROVED` reduced-model structural consequence / obstruction for smooth bounded nonzero-mode `U`; all actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
