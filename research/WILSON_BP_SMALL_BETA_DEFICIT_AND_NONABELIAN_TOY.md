# Integrator card

- **Exact claims and labels:**
  1. **`PROVED` (actual 4D SU(2) Wilson, finite torus, fixed single-plaquette observable, small-coupling asymptotic).**
     Let `f_p = Re Tr U_p` be the local gauge-invariant single-plaquette trace on a finite periodic 4D lattice of even side `L >= 2n+4` with the actual Wilson measure `dmu_beta/dHaar = Z(beta)^{-1} exp((beta_W/2) sum_p Re Tr U_p)`. Then, as `beta_W -> 0+`,
     \[
       \frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
       =1+\frac{2}{n}-\frac{\beta_W^2}{4n^2}+O(\beta_W^3).
     \]
     Equivalently the exact positive-coupling deficit `D_p(n;beta_W) := 1+2/n - E_n^{\beta_W}(f_p)/Var_{\beta_W}(f_p)` has the exact coefficient
     `D_p(n;beta_W) = beta_W^2/(4n^2) + O(beta_W^3)` and `sum_{x:V_x meets p} Var_0(h_x) = n^2/4`, where `h_x = E_A[f_p S | outside]` is the first-order conditional-expectation response and `S = sum_q cos theta_q = (1/2) sum_q Re Tr U_q`. Consequently the optimal local cube-resampling constant satisfies
     `lambda_*(n;beta_W) <= E_n^{beta_W}(f_p)/Var_{\beta_W}(f_p) = 1+2/n - beta_W^2/(4n^2) + O(beta_W^3) < 1+2/n` for all sufficiently small `beta_W>0`. This quantifies the previously qualitative strict positive-coupling deficit for actual Wilson. It is a finite-torus, fixed-observable, small-coupling statement; no all-beta, all-tori uniformity, continuum or mass-gap claim is made.
  2. **`PROVED` exact rational computation (finite 2D nonabelian S3 latent-tau layered toy; model class only).**
     On a 2x2 periodic torus with `m=1/4` and the S3 standard character `g` (class values `(2,0,-1)`, `Gmax=2`, `m Gmax=1/2<1`, `Lambda=1/2`, `d=2`), the exact latent-tau measure on gauge-fixed links has `6^5=7776` configurations with positive integer weights `16+g(sigma_0)g(sigma_1)` and partition sum `124416`. On the two-dimensional space of mean-zero class functions of a single plaquette holonomy under the four-plaquette unit-square resampling operator, the exact covariance and Dirichlet matrices are
     `C=[[5,-3],[-3,9]]`, `D=[[20475/4096,-3],[-3,9]] = C - diag(5/4096,0)`.
     The exact characteristic polynomial is `det(D-xC)=36(x-1)(x-16379/16384)` (the fraction `147411/147456` reduces to `16379/16384`). Hence the sharp quotient on this space is exactly
     `16379/16384 = 1 - 5/16384 < 1`, attained by the exact rational vector `(3,1)`. Certified by rational `LDL^T` PSD/PD pivots (`D - (16379/16384)C` PSD rank 1; `D-(99/100)C` positive definite), Sturm root isolation, exact eigenvector residual, and corruption tests. In this toy the maximal rate `1` fails, while the valid uniform rate `1-m^2 Lambda^2 = 63/64` and the inherited target `1-m^4=255/256` both hold (`16379/16384 > 255/256 > 63/64`). Scope: 2D finite layered toy with unit-plaquette resampling, not the pinned 4D cube `BP_loc` operator and not actual Wilson.
  3. **`PROVED` (certificates and corruption tests):** all exact arithmetic verified in pure Python 3 standard library; 83 PASS / 0 FAIL. Corruption tests reject a wrong SU(2) moment denominator, wrong coefficients `1/(2n^2)` and `1/(4n)`, a false `sum Var = n^2/2`, a perturbed Dirichlet entry, a perturbed eigenvector, a false eigenvalue, a wrong Sturm bracket, and an altered configuration weight.
- **Scope:** actual finite-beta 4D SU(2) Wilson at small `beta_W` on fixed finite tori for the single-plaquette observable; exact finite-dimensional/layered toy model. Actual-Wilson all-`beta`/all-tori `(H1)`, uniform or optimal positive-coupling `BP_loc` margins, `(H2)`, continuum and mass gap remain `OPEN`.
- **Constants:** zero-coupling sharp margin `1+2/n`; actual-Wilson deficit coefficient `c_n=1/(4n^2)` (`n=2: 1/16`, `n=3: 1/36`, `n=4: 1/64`, `n=8: 1/256`); anchor identity `sum_x Var_0(h_x)=n^2/4`; S3 toy sharp quotient `16379/16384=1-5/16384`, other generalized eigenvalue `1`, valid uniform rate `63/64`, `1-m^4=255/256` at `m=1/4`; toy partition sum `124416`.
- **Files:** `REPORT.md` (this), `checks.py` (pure stdlib, exact `Fraction`/integer arithmetic), `checks.log` (83 PASS / 0 FAIL, exit 0), `results.json` (machine-readable tables).
- **One-line public summary:** Exact computation gives the sharp small-coupling positive-defect coefficient `1/(4n^2)` for the actual 4D SU(2) Wilson single-plaquette cube-resampling quotient, and certifies a nonabelian S3 layered toy whose exact sharp quotient is `16379/16384<1` with PSD/Sturm/LDL corruption-tested certificates.
- **Opening exploited:** the corrected zero-coupling sharp margin `1+2/n` and exact positive-coupling variance-deficit identity for the actual-Wilson single-plaquette observable, whose deficit was known only to be strictly positive; the latent-tau nonabelian layered construction and its valid uniform rate `1-m^2 Lambda^2`, left with an unfinished finite nonabelian spectral certificate.
- **Ledger item moved:** actual-Wilson `(H1)` all tori, `BP(n0,varpi)`, and `BP_loc` margins: exact second-order positive-coupling deficit coefficient for actual 4D SU(2) Wilson on finite tori; exact sharp quotient below `1` in a finite nonabelian layered realization.

---

# 1. Actual 4D SU(2) Wilson: exact small-coupling deficit coefficient

## 1.1 Setting and inherited exact identity

Let `Lambda_L=(Z/LZ)^4`, `L` even and `L >= 2n+4`, `n>=2`. A link `e=(x,mu)` has base point `x`; `U_e in SU(2)`. The cube `V_x` is the set of links with base point in `x+[0,n)^4`. Each link lies in exactly `n^4` cubes. Let
`P_x^beta f = E_{mu_beta}[f | links outside V_x]`, `E_n^beta(f)=n^{-4} sum_x E_{mu_beta}[(f-P_x^beta f)^2]`.
The actual Wilson measure is `dmu_beta/dHaar = Z(beta)^{-1} exp(beta_W sum_q cos theta_q)` with `cos theta_q = (1/2) Re Tr U_q`; for SU(2), `Tr U_q = Re Tr U_q = 2 cos theta_q` is real.

For `f_p=Re Tr U_p=Tr U_p` on a unit plaquette `p`, the exact identity of the prior campaign is
\[
\frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
=1+\frac{2}{n}-\frac{1}{n^4\operatorname{Var}_{\beta_W}(f_p)}
  \sum_{x:V_x\cap p\ne\emptyset}\operatorname{Var}_{\beta_W}(P_x^{\beta_W}f_p).
\tag{1.1}
\]
The only previously known information about the subtracted sum was strict positivity at every `beta_W>0`. We compute its exact leading `beta_W^2` coefficient.

## 1.2 First-order conditional response

**Lemma 1 (`PROVED`).** Fix an anchor `x` with `V_x` meeting `p`, let `A_x` be the links inside `V_x`, `Y` the outside links, and `f_p=Tr U_p`, `S=sum_q cos theta_q=(1/2)sum_q Tr U_q`. Since `E_{mu_beta}[f_p|Y]=beta_W E_A[f_p S|Y]+O(beta_W^2)` (because `E_A f_p=0` whenever `A_x` meets `p`), define `h_x(Y)=E_A[f_p S|Y]`. Then
`P_x^{beta_W} f_p = beta_W h_x + O(beta_W^2)` and `Var_{beta_W}(P_x^{beta_W}f_p)=beta_W^2 Var_0(h_x)+O(beta_W^3)`.

*Proof.* The density on the finitely many links of `V_x` given `Y` is analytic in `beta_W` with positive normalization. Expanding `E_A[f_p e^{beta S}]/E_A[e^{beta S}]` at `beta=0` gives the first term `E_A[f_p S]-E_A[f_p]E_A[S]=E_A[f_p S]` since `E_A f_p=0`. The variance expansion follows by analyticity. qed.

**Lemma 2 (which plaquettes contribute; `PROVED`).** In `h_x(Y)`, a unit plaquette `q` contributes to `E_A[f_p cos theta_q|Y]` only if `q` contains every inside link of `p`, i.e. `q cap A_x = p cap A_x`. If `q` has an inside link not in `p`, integrating that Haar link makes `Tr U_q` mean zero. If `q` misses an inside link of `p`, integrating that link makes `Tr U_p` mean zero. If `q cap A_x = p cap A_x = empty`, `q` is outside-measurable and contributes zero because `E_A f_p=0`. Thus
\[
h_x(Y)=\frac12\sum_{q:\,q\cap A_x=p\cap A_x} E_{A_x}\big[\operatorname{Tr}U_p\,\operatorname{Tr}U_q\,\big|\,Y\big].
\tag{1.2}
\]

## 1.3 Exact anchor classification and `h_x` variance

Put `p` in the `(0,1)` plane with base vertex `0`; its four positive links are based at the three vertices `0`, `e_0`, `e_1` (two links at `0`, one at `e_0`, one at `e_1`). An anchor `x` meets `p` iff `V_x` contains at least one of these three base points. Exhaustive classification (verified for `n=2,...,8`, exact integers) gives:

| inside links `|p cap A_x|` | number of anchors | `Q_x={q:q cap A_x=p cap A_x}` | exact `Var_0(h_x)` |
|---:|---:|---|---:|
| 4 (full) | `n^2(n-1)^2` | `{p}` | `0` |
| 3 | `2n^2(n-1)` | `{p}` | `0` |
| 2 | `n^2` | `{p}` | `0` |
| 1 (only `e_0` or `e_1` side) | `2n^3` total (`n^3` per side) | `{p}` plus 0, 1 or 2 transverse crossing plaquettes | `0`, `1/16`, `1/8` |

For one side (say the cube contains the link based at `e_0` only), parameterize the cube boundary by `u_1,u_2,u_3 in {0,...,n-1}`, the numbers of positive boundary steps in the three remaining coordinates. Then:
- `Q_x={p}` when `u_2<n-1` and `u_3<n-1`; `h_x=1/2` (constant), `Var_0(h_x)=0`.
- `Q_x={p,q_2}` or `{p,q_3}` when exactly one of `u_2,u_3` equals `n-1`; two orthogonal mean-zero crossing-plaquette contributions, exact `Var_0(h_x)=1/16`; count `2n(n-1)` per side.
- `Q_x={p,q_2,q_3}` when `u_2=u_3=n-1`; the two crossing contributions are orthogonal, exact `Var_0(h_x)=1/16+1/16=1/8`; count `n` per side.

The exact rational values follow by symbolic SU(2) integration over the single inside link and the outside links using the calibrated S^3 moment formula
`E[a^p (a*)^q b^r (b*)^s] = delta_{p,q} delta_{r,s} p! r!/(p+r+1)!` for `U=[[a,b],[-b*,a*]]` (equivalently `E[Tr U]=0`, `E[(Tr U)^2]=1`, `E[(Tr U)^4]=2`). Every cache class has mean `E_Y[h_x]=1/2`; for `|p cap A_x|>=2` one has `Q_x={p}` and `E_A[Tr U_p^2]=1` by Schur orthogonality, so `h_x=1/2` constant. For `|p cap A_x|=1`, `p` contributes the constant `1/2` and each extra crossing plaquette contributes a mean-zero variance-`1/16` polynomial; the two extra plaquettes involve disjoint transverse link pairs, so their covariance is zero.

**Theorem 1 (`PROVED`; exact small-coupling coefficient).** For every `n>=2` and every even `L>=2n+4`,
\[
\sum_{x:V_x\cap p\ne\emptyset}\operatorname{Var}_0(h_x)
=2\cdot n^3\cdot 0
 +2\Big[2n(n-1)\frac1{16}+n\frac18\Big]
=\frac{n^2}{4},
\tag{1.3}
\]
and hence the actual-Wilson single-plaquette quotient satisfies, as `beta_W -> 0+`,
\[
\boxed{\ \frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
=1+\frac{2}{n}-\frac{\beta_W^2}{4n^2}+O(\beta_W^3)\ }.
\tag{1.4}
\]
Consequently `lambda_*(n;beta_W) <= 1+2/n - beta_W^2/(4n^2)+O(beta_W^3) < 1+2/n` for all sufficiently small `beta_W>0`.

*Proof.* The anchor-count sum is (1.3); insert into (1.1). The denominator satisfies `Var_0(f_p)=E[(Tr U_p)^2]=1` and its first derivative `E_0[f_p^2 S]` vanishes because `S` contains `(1/2)Tr U_p` giving `(1/2)E[(Tr U_p)^3]=0` by centre `-I` parity, while every other plaquette has zero mean (`E[Tr U_p^2 Tr U_q]=0` for `q!=p` by integrating a non-shared link if `q` shares links, or by independence). Thus `Var_{beta_W}(f_p)=1+O(beta_W^2)`, and (1.4) follows. qed.

**Remark (scope of sharpness).** Equation (1.4) is for the fixed local observable `f_p`, an actual-Wilson statement on every finite legal torus. It does not assert that `f_p` minimizes `E_n/Var` at positive coupling; the exact optimal positive-coupling constant `lambda_*(n;beta_W)` (over all local gauge-invariant `f`) and all-tori uniformity remain `OPEN`. The coefficient `1/(4n^2)` is independent of `L` and exact.

---

# 2. Finite nonabelian S3 latent-tau layered toy: sharp quotient below 1

## 2.1 Model and exact enumeration

Take a 2D `2x2` periodic torus (4 vertices, 8 links, two horizontal rows of length 2). Horizontal row holonomies are `sigma_0,sigma_1 in G=S3`; there is one latent `tau in {+1,-1}` shared by the two rows, with conditional density `(1+tau m g(sigma_y))/6` per row. Averaging `tau` gives row density `1+m^2 g(sigma_0)g(sigma_1)`; vertical links are independent Haar. With `g` the standard 2D character of S3 (values `2,0,-1` on classes of sizes `1,3,2`), `m=1/4`, `Gmax=2`, `m Gmax=1/2<1`, variance `E[g^2]=1`, and `Lambda=1/2` (`d=2`).

Gauge-fixing a spanning tree (`H00,V00,V10=1`) leaves 5 free S3 links (`6^5=7776` configurations). At `m=1/4`, `16(1+m^2 g(sigma_0)g(sigma_1))=16+g(sigma_0)g(sigma_1)>0`; enumeration gives exact integer partition sum `Z=124416=16*7776`.

## 2.2 Plaquette-resampling operator and exact spectrum

Let `h_0,h_1` be the two scaled mean-zero class indicators `h_a(g)=6*1_{C_a}(g)-|C_a|` of S3. The full space of class functions of a single plaquette holonomy modulo constants has dimension 2, spanned by `h_0,h_1`. The exact `2x2` covariance Gram of `h(P_{00})` and the Dirichlet matrix for the average of the four unit-plaquette unit-square resampling projections `P_pi` (conditioning on the four links outside plaquette `pi`) are
\[
C=\begin{pmatrix}5&-3\\-3&9\end{pmatrix},\qquad
D=\begin{pmatrix}20475/4096&-3\\-3&9\end{pmatrix}
=C-\begin{pmatrix}5/4096&0\\0&0\end{pmatrix}.
\tag{2.1}
\]
For any nonzero vector `v`, the quotient `v^T D v / v^T C v` is the ratio of the averaged squared residual under the four plaquette projections to the variance of the corresponding local class function. Since `D-C=-diag(5/4096,0)`,
\[
\det(D-xC)=36(x-1)\Big(x-\frac{16379}{16384}\Big),
\tag{2.2}
\]
and by Cauchy-Schwarz `v_1^2/(v^T C v) <= (C^{-1})_{11}=9/36=1/4`, attained at `v=(3,1)` (or scalar multiple). Therefore
\[
\lambda_{\rm toy}:=\inf_{v\ne0}\frac{v^T D v}{v^T C v}
=1-\frac{5}{4096}\cdot\frac14
=1-\frac{5}{16384}
=\frac{16379}{16384}
=\frac{147411}{147456}\approx 0.999694824.
\tag{2.3}
\]
The exact generalized eigenvector `v=(-3,-1)` (or `(3,1)`) satisfies `Dv=lambda_toy C v` and has positive variance `v^T C v=36` (for `v=(3,1)`). Certificates in `checks.py`: `D - lambda_toy C` is PSD rank 1 (LDL pivots `5/16384, 0`); `D-(99/100)C` is positive definite (pivots `999/20480, 3971/55500`); Sturm chain of (2.2) isolates one root in `(lambda_toy-1/100000, lambda_toy+1/100000)` and one in `(1-1/100000,1+1/100000)` and none below `lambda_toy-1/100000`.

**Proposition 2 (toy sharpness and rate comparison; `PROVED` finite model, `TOY` scope).** In this 2D S3 latent-tau layered realization with unit-plaquette resampling:
- the exact sharp quotient on the local single-plaquette class-function space is `16379/16384 < 1`; hence the maximal rate `1` (i.e. `BP_loc(n,1)` in this toy operator) fails;
- the valid uniform bound `1-m^2 Lambda^2=63/64=0.984375` holds, as does the inherited target `1-m^4=255/256=0.99609375` (`16379/16384 > 255/256 > 63/64`);
- this is a finite 2D nonabelian toy with unit-plaquette resampling, not a pinned 4D cube `BP_loc` realization and not an actual-Wilson statement. The contrast with the sign-character Z2 toy (whose exact sharp quotient is `1`) shows that nonabelian class functions can reduce the sharp quotient strictly below `1` even though all known valid lower bounds remain satisfied.

**Corruption tests (all rejected).** In Section B of `checks.py`: lowering `D[0][0]` by `1/100` makes `D-lambda_toy C` indefinite; changing one coordinate of the eigenvector produces a nonzero residual; `16380/16384` is not a root; the wrong Sturm bracket `(lambda_toy+1/100000, 1-1/100000)` has zero roots; altering one configuration weight changes `Z`. In Section A: a wrong SU(2) S^3 moment denominator gives `E|a|^2=1` instead of `1/2`; false coefficients `1/(2n^2)` and `1/(4n)` and a false anchor sum `n^2/2` are rejected by exact equality checks.

---

# 3. Reproducible checks, ledger change, and remaining open scope

Run from the report directory:
```
python3 checks.py
```
Pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic. It writes `checks.log` (83 PASS / 0 FAIL, exit 0) and `results.json`. Section A verifies the SU(2) moment engine, the exact anchor classification and variance values for `n=2,3,4,5,6,7,8`, the identity `sum_x Var_0(h_x)=n^2/4`, and `c_n=1/(4n^2)`. Section B enumerates all `7776` S3 gauge-fixed configurations, builds the exact matrices `C,D`, verifies the factorization and Sturm/PSD/eigenvector certificates for `16379/16384`, and runs the corruption tests.

- **Opening -> result -> ledger change.** (i) The exact positive-coupling deficit identity for the actual-Wilson single-plaquette observable with only qualitative positivity is sharpened to the exact small-coupling expansion `E_n^{beta_W}(f_p)/Var_{beta_W}(f_p)=1+2/n-beta_W^2/(4n^2)+O(beta_W^3)` and exact anchor identity `sum_x Var_0(h_x)=n^2/4`. (ii) The unfinished finite nonabelian layered-toy spectral certificate is closed: exact sharp quotient `16379/16384<1`, exact rational eigenvector, PSD/LDL and Sturm certificates, corruption tests.
- **Labels:** Theorem 1, Lemma 1, Lemma 2, exact anchor/variance computations, S3 enumeration, exact `C,D` matrices, generalized spectrum `16379/16384,1`, PSD/LDL/Sturm certificates, and corruption rejections are `PROVED`/certified in their stated scopes. The toy quotient below `1` is a finite-model fact only.
- **Still `OPEN`:** actual-Wilson all-`beta`/all-tori `(H1)`, optimal positive-coupling `BP_loc`/`BP` margins beyond the small-coupling fixed-observable coefficient, uniform-in-torus or weak-coupling constants, `(H2)`, `(H2)_diag`, continuum and mass gap. No toy/model-class result above is presented as an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
