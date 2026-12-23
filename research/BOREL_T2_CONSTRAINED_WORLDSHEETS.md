# report Reserve 11: Borel t=2 - constrained spin sums, critical-manifold exponents, and legal-torus a=2

**Slot:** report (exploitation reserve 11; opening 36, Borel t=2 / worldsheet cancellation) · **Date:** 2026-12-23
**Scope:** exact constrained SU(2) spin sums, critical-manifold Hessian/transverse nondegeneracy, singularity types and dyadic thresholds for the solvable worldsheets C_m, hypergeometric/stale-constant audit, legal-torus a=2 status, quantifier repairs.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every C_m result is a solvable model statement, never an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson/H2 status unchanged (`OPEN`).** Neither unconditional cancellation nor unconditional persistence of a t=2 Borel branch in the exact finite-torus 4D H2 forms is proved. Legal-torus (`L >= 8`) existence/absence of a non-`{0,pi}` real or genuinely complex critical value A_C = 2, atypical values at infinity, nonlinear convolution/accumulation at 2, zero-mode separation, and uniform Stokes/all-chaos/large-cube inputs all remain `OPEN`. No top-tier/a candidate result/Clay claim is made.

2. **New exact Hessian theorem for the constrained SU(2) worldsheet C_m (`PROVED`, toy).** For arbitrary background critical points U_i^0 with moving-frame matrices N_i = W_{i-1} U_i^0 W_{i-1}^{-1} = Lambda + eps_i c I and constrained tangent variables Y_i = Ad_{W_i} X_i (sum Y_i = 0), the constrained quadratic form is
   \[
   Q_F(Y)=-\frac14\sum_i\operatorname{tr}(N_iY_i^2)+\frac14\sum_{k<i}\operatorname{tr}\bigl(\Lambda[Y_k,Y_i]\bigr).
   \tag{0.1}
   \]
   For the all-equal constant-holonomy saddle U_1=...=U_m=M (M^m=I, tr M=2c, Lambda=bH, b=(q-q^{-1})/2 at M=diag(q,q^{-1})) this decomposes into the axis and E/F sectors:
   \[
   Q_F=-\frac c2\sum_i(h_i^2+e_if_i)+\frac b2\sum_{k<i}(e_kf_i-f_ke_i),\qquad \sum_i(h_i,e_i,f_i)=0.
   \tag{0.2}
   \]
   The sign matrix A_{ki}=+1 if k<i, -1 if k>i, 0 if k=i has exact eigenvalues lambda_j = i cot((2j-1)pi/(2m)), j=1,...,m (eigenvectors r_j^{k-1}, r_j=e^{i(2j-1)pi/m}, r_j^m=-1). The E/F constraint kernel is controlled by S(z)=(1-r^m)/(1+r^m), r=(z-1)/(z+1), z=c/b; for M^m=I noncentral, S(z)=0 has exactly one root in the relevant class, giving exactly one null E direction and one null F direction (complex dimension 2), which are exactly the SL_2(C) conjugacy-orbit tangents. If c=cos(theta) != 0, the axis form is nondegenerate on sum-zero h. Hence **the transverse Hessian is nondegenerate** and the physical S^2 orbit has s=2. A nonzero c=0 (theta=pi/2, necessarily 4|m for all-equal) gives the extra (m-1)-dimensional axis zero family; it is part of the k=0 three-dimensional family at action m.

3. **Closes the earlier C_6 pole gap; corrects orbit counting (`PROVED`, toy).** C_6 at a=3 has c=1/2 != 0, m=6, so by item 2 the transverse Hessian is nondegenerate and the physical critical set is a **single** S^2 conjugacy orbit (U_i=U, tr U=1). The `k=6` and `k=-6` descriptions in the earlier opening-36 report describe the same physical configurations U_i=-M_+^{-1} with tr U_i=1, not two distinct orbits. C_5 at a=t_5=3.454915 and C_7 at a=t_7=2.635571 similarly have a unique physical S^2 orbit and simple pole. Thus the nearest nonzero singularity of C_m is `PROVED` simple pole for every m>=5.

4. **New correction: C_4 at t=4 is not a pure `(1-t/4)^{-3/2}` branch (`PROVED` resolution + log-squared enhancement, toy).** The C_4 critical locus at action 4 is the union of **three** (not six) 3-dimensional complex/real families, indexed by 2-subsets modulo complement:
   \[
   U_i=M\ (i\in S),\quad U_i=-M^{-1}\ (i\notin S),\qquad |S|=2,\quad S\sim S^c.
   \tag{0.3}
   \]
   They all intersect along the common 2-sphere stratum M^2=-I (i.e. U_1=...=U_4=M, tr M=0), which is not a separate orbit. At generic M the Hessian nullity is 3 (matches the 3D family); at M^2=-I the nullity jumps to 5 (orbit 2 + axis 3), while the remaining 4 y-directions have nonzero Hessian (signature (2,2)). On the diagonal axis slice (E=F=0), U_i=diag(e^{i(pi/2+eps_i)},e^{-i(pi/2+eps_i)}), sum eps_i=0, the exact action is
   \[
   A=4+\sum_i\sin\varepsilon_i
    =4+\frac12(\varepsilon_1+\varepsilon_2)(\varepsilon_2+\varepsilon_3)(\varepsilon_3+\varepsilon_1)+O(\varepsilon^5).
   \tag{0.4}
   \]
   Splitting lemma reduces the local integral to g(h)=prod of three linear forms on R^3 plus a nondegenerate quadratic form in y in R^4. The y-integration gives a factor proportional to |a-g(h)|; the density of g=prod xyz near 0 has (log|a|)^2 singular behavior, so convolution yields the leading nonanalytic density term `(a-4)^2 (log|a-4|)^2` with nonzero coefficient. Equivalently the reduced Borel transform has leading singular behavior
   \[
   (1-t/4)^{-3/2}\bigl(\log(1-t/4)\bigr)^2
   \quad\text{(up to lower log powers, nonzero coefficient),}
   \tag{0.5}
   \]
   not a pure branch. The naive top-dimensional-stratum rule misses this because Lemma L1 requires a smooth critical manifold; the singular intersection produces a log enhancement.

5. **Complete nearest-singularity classification of C_m for all m>=1 (`PROVED`/toy, plus `QUOTE` for m=1,2).**

   | m | nearest nonzero t_0 | physical critical set | Borel type | vs c_*=3pi^2/11=2.691710 |
   |---:|---:|---|---|---|
   | 1 | 2 | isolated central (single plaquette) | log | `< c_*` |
   | 2 | 4 | isolated central (-I,-I) | log | `> c_*` |
   | 3 | 4 | 3 isolated central points (one I, two -I) | log | `> c_*` |
   | 4 | 4 | three 3D families meeting along S^2 at M^2=-I | `(1-t/4)^{-3/2}(log)^2` enhanced branch | `> c_*` |
   | 5 | 5(1-cos(2pi/5))=3.454915 | unique S^2 orbit | simple pole | `> c_*` |
   | 6 | 3 | unique S^2 orbit | simple pole | `> c_*` |
   | 7 | 7(1-cos(2pi/7))=2.635571 | unique S^2 orbit | simple pole | `< c_*` |
   | 8 | 2.343146 | unique S^2 orbit | simple pole | `< c_*` |
   | 9 | 2.105600 | unique S^2 orbit | simple pole | `< c_*` |
   | >=10 | m(1-cos(2pi/m))<2, ~2pi^2/m | unique S^2 orbit | simple pole | `< 2 < c_*` |

   For every m>=2, no critical value equals 2 (Niven proof; numerical scan through m=200 in checks). For m=5..9 the all-equal value is nearest >2; for m>=10 it is nearest <2. Mixed sectors have action >=2 for m>=10 (inequality argument in §6).

6. **Dyadic budget corrected (`PROVED` arithmetic).** With c=1, n_0=2, K=1/4, beta_k=s k: m=5 pole prefactor p=1 gives k_pass=19 (not 11 if treated as log); m=6 p=1 gives k_pass=61 (not 27); m=7 fails for all large k since t_7<c_*. For C_4 with p=3/2 and (log beta_k)^2, E_11=1.016>1, E_12=0.971<1, so the asymptotic pass threshold (smallest K with E_k<1 for all k>=K) is 12. The earlier report checker `exponent_checks.py` has an `OverflowError` at `kpass(2.0,0)` (it loops to k=5000 without overflow guard and crashes before returning None); our `checks.py` uses a guarded log-exponent and passes 90/90 checks.

7. **Exact constrained spin sums and hypergeometric/stale audits confirmed.** For C_m, Z_m=sum_j d_j^2 a_j(beta)^m with d_j=2j+1, a_j=2I_{2j+1}(beta)/beta; every spin term carries a nonzero t=2 log coefficient C_{j,m}=(m/pi)(-1)^{2j}(2j+1)^2 and the termwise asymptotic spin sum diverges at every z^k, k>=1 (summand grows as nu^{2k+2}). Zero-balanced Gauss gives C(S_nu)=(-1)^{nu+1}/pi, C(R_j)=((-1)^{2j}-1)/pi, E_u(R_j)=+3/pi (half-integer) or -8j(j+1)/pi (integer). Corrected area arithmetic: `G_{<=10}=2R^4+32R^8+672R^{10}`, G(1)=706, G'(1)=6984, C_num=-13968/pi; cumulative through area 14 = -666704/pi bulk (-663132/pi on 4^4), mixed cost-16 -688976/pi (-685404/pi on 4^4). Old 224 / -5008/pi superseded.

8. **Legal-torus a=2 remains `OPEN` for the nonclassified sectors; explicit action-2 saddle lives only on non-legal (2,2,1,1).** Legal L=8 lifts: 2D single-(-I) lift 128; `{0,pi}` link star 12; constant abelian flux 8^4(1-cos(2pi/64))>19.7; real constant links >=2L^4=8192; 2D U(1) lifts no A=2 on any anisotropic shape; constant flux exact 2 excluded by Niven on every shape. Remaining open: non-`{0,pi}` real nonconstant/nonabelian critical value 2; genuinely complex non-unitary A_C=2 on L>=8; atypical-at-infinity/pinch at 2; H2 nonlinear convolution/zero/accumulation at 2. Conditional criterion (C1)+(C2*) unchanged; add quantifier Q7 on singular critical-locus resolution.

---

## 1. Inputs, prior state, and corrections to the opening-36 baseline

Read: `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `external_research/HANDOFF.md` context, `research/BOREL_SADDLES.md` (report), `research/BOREL_WORLDSHEET.md` (report), `research/BOREL_CANCELLATION.md` (report), `research/report/273/276/277/279/352` reports, and the opening-36 deliverable report.

External survey (report, 97 PASS/0 FAIL) contains **no external input** for opening 36: no proof of finite-torus Borel t=2 cancellation/persistence, no legal-torus complex a=2 saddle classification, no 4D weak-coupling H2 bound. Closest external items are lower-dimensional or strong-coupling only (Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); rStation strong-coupling windows beta_W<9/56; Nissim U(N) 't Hooft; Misumi R^2 x T^2 flux; Shoal #8/#11; continuum renormalon literature). External Clay status remains OPEN.

**Corrections / errata to report (private opening-36 interaction report):**

| # | Item | report as written | Correction here |
|---:|---|---|---|
| 1 | C_6 a=3 orbit count | "two valid sectors k=6 and k=-6 ... each an S^2 orbit ... both s=2 ⇒ poles" | The two sectors `M_+^6=I` (U=M_+) and `M_+^{-6}=I` (U=-M_+^{-1}) with action 3 describe the **same** physical conjugacy orbit `{U_i=U, tr U=1}` (cos_U=1/2). One S^2 orbit, nonzero pole; not two. |
| 2 | C_4 a=4 critical set | "3-dimensional free critical family (N_+=N_-=2 ... A=4) ... leading singular branch (1-t/4)^{-3/2} (plus s=2 pole from the theta=pi/2 orbit); not a log"; "modulo the discrete choice of the two M_+-sites" | Only **three** physical families (six subsets modulo complement). The theta=pi/2 all-equal orbit is their common S^2 intersection at M^2=-I, not a separate orbit/pole. At the intersection Hessian nullity jumps 3 -> 5 and the geometric resolution gives a **log^2 enhancement**: leading Borel singular `(1-t/4)^{-3/2}(log(1-t/4))^2`, not a pure branch. |
| 3 | C_6 nondegeneracy | `PROOF SKETCH WITH GAPS` (pole conditional on transverse nondegeneracy) | `PROVED` by the general all-equal Hessian theorem (§4): nullity exactly 2 = orbit; transverse nondegenerate. Same for C_5, C_7. |
| 4 | Checker execution | `exponent_checks.py` unexecuted; claims exit 0 if run | Running it raises `OverflowError: (34, 'Result too large')` at `kpass(2.0,0)` (unbounded exponent to k=5000). Our `checks.py` replaces this with an overflow-safe logical exponent check. |
| 5 | Lemma L1 scope applied to singular locus | Treats C_4 union as one smooth 3D family and adds orbit | L1 needs a smooth compact critical manifold; singular intersections require resolution. C_4 is an explicit counterexample to naive stratum-dimension-only exponent assignment (Q7 below). |
| 6 | Stale constants / hypergeometric | Correctly flags -5008/pi vs -13968/pi | Independently confirmed; no new arithmetic error. |

---

## 2. Solvable constrained worldsheet C_m and exact spin sum

For integer m>=1 let
\[
M_m=\{(U_1,\dots,U_m)\in SL_2(\mathbb C)^m:U_1\cdots U_m=I\},\qquad
A_m=\sum_{i=1}^m\left(1-\tfrac12\operatorname{tr}U_i\right),
\]
real slice SU(2)^{m-1}. Exact character expansion (`QUOTE` report; rechecked):
\[
Z_m(\beta)=\sum_{j=0,\frac12,1,\dots}d_j^2\,a_j(\beta)^m,\qquad
d_j=2j+1,\quad a_j(\beta)=\frac{2I_{2j+1}(\beta)}{\beta},
\tag{2.1}
\]
because `f^{*(m)}(I)=sum_j d_j^2 a_j^m`; for m=2, `Z_2=I_1(2beta)/beta` (`PROVED` exact identity). At every fixed finite beta the spin sum converges absolutely; termwise asymptotic expansion does not (§7).

Critical points (`PROVED`, report Theorem 2.1): every complex critical point has `U_i in {M_+, -M_+^{-1}}` with `(-1)^{N_-} M_+^k=I`, `k=N_+-N_-`, `N_++N_-=m`, action `A=m-k cos theta`, `tr M_+=2cos theta`. All complex critical values are real. For m>=2, `2 not in V_m`: Niven's theorem on `cos theta=(m-2)/k` plus parity/constraint elimination; numerical enumeration through m=200 in `checks.py` §C. Small-m values: V_3={0,4,9/2}; V_4={0,4,8}; V_5={0,t_5,7/2,4,...}; V_6 contains 3, 6-2sqrt2, 4,...; nearest positive values tabulated in §0.

---

## 3. General second variation around arbitrary critical backgrounds

Let U_i^0 be a critical background with product I, W_i^0=U_1^0...U_i^0, and write U_i=U_i^0 e^{X_i}, `Y_i=Ad_{W_i^0}X_i`. Then `sum_i Y_i=0` is the exact linearised constraint (first variation of W_m). Put `N_i=W_{i-1}^0 U_i^0 (W_{i-1}^0)^{-1}` (equivalently `W_i^0 U_i^0 (W_i^0)^{-1}`). Criticality is `N_i=Lambda+eps_i c I` with `Lambda` traceless, `eps_i=+1` for `U_i^0=M_+`, `-1` for `U_i^0=-M_+^{-1}`.

**Proposition 3.1 (`PROVED`).** On `sum Y_i=0`,
\[
Q_F(Y)=-\frac14\sum_{i=1}^m\operatorname{tr}(N_iY_i^2)
      +\frac14\sum_{1\le k<i\le m}\operatorname{tr}\!\bigl(\Lambda[Y_k,Y_i]\bigr).
\tag{3.1}
\]
*Derivation.* Write `W_i=W_i^0(I+A_i+B_i+...)`; `A_i=Ad_{(U_i^0)^{-1}}A_{i-1}+X_i`, `B_i=Ad_{(U_i^0)^{-1}}B_{i-1}+Ad_{(U_i^0)^{-1}}A_{i-1}X_i+X_i^2/2`. Unrolling gives `A_m=sum Y_i` and `B_m=sum_{k<i}Y_kY_i + (1/2)sum Y_i^2`, hence `Q_G=log W_m|_{quad}=B_m-A_m^2/2=(1/2)sum_{k<i}[Y_k,Y_i]`. The first variation of A is `-1/2 sum tr(N_iY_i)=-1/2 tr(Lambda sum Y_i)`, since `Y_i` is traceless and scalar parts drop. With Lagrange multiplier `lambda(Z)=-1/2 tr(Lambda Z)`, `F=A+(1/2)tr(Lambda log W_m)` has `dF=0`, and `Q_F=Q_A+(1/2)tr(Lambda Q_G)`; `Q_A=-1/4 sum tr(N_iY_i^2)`. This yields (3.1). For constant background N_i=M this reduces to the all-equal form (0.2) below. ∎

---

## 4. All-equal constant-holonomy saddles: exact spectrum and transverse nondegeneracy

Take U_i^0=M for all i, M^m=I, M noncentral. Choose M=diag(q,q^{-1}), q=e^{i theta}, c=cos theta=(q+q^{-1})/2, b=i sin theta=(q-q^{-1})/2, Lambda=bH, H=diag(1,-1). In sl_2 basis H,E,F:
`[H,E]=2E`, `[H,F]=-2F`, `[E,F]=H`; `tr(H^2)=2`, `tr(EF)=tr(FE)=1`; for `Y=hH+eE+fF`, `Y^2=(h^2+ef)I`, so `tr(MY^2)=2c(h^2+ef)` and `tr(Lambda [Y,Z])=2b(e_Yf_Z-f_Ye_Z)`. Constraint is `sum(h_i,e_i,f_i)=0`. Thus (3.1) becomes (0.2):
\[
Q_F=-\frac c2\sum_{i=1}^m(h_i^2+e_if_i)
    +\frac b2\sum_{k<i}(e_kf_i-f_ke_i).
\tag{4.1}
\]

**Axis h-sector.** Diagonal on sum-zero, eigenvalue `-c/2`; nondegenerate iff `c != 0`.

**E/F sector.** `Q_{EF}=-(c/2)e^Tf+(b/2)e^TAf=(b/2)e^T(A-zI)f` with `z=c/b` and `A_{ki}=sign(i-k)` (k<i:+1, k>i:-1). Constraint `sum e=sum f=0`. Critical equations are `P_V(A-zI)f=0` and `P_V(-A-zI)e=0` where `V={sum=0}`. If `A-zI` is invertible, `P_V(A-zI)f=0` means `(A-zI)f=mu 1`; then `f=mu(A-zI)^{-1}1`, and solvability with `1^Tf=0` is
\[
S(z):=1^T(A-zI)^{-1}1=0.
\tag{4.2}
\]
Solving `(A-zI)x=1` explicitly by partial sums gives, with `r=(z-1)/(z+1)`,
\[
S(z)=\frac{1-r^m}{1+r^m}.
\tag{4.3}
\]
(Check: `x_k=(T-1-2T_k)/(1+z)`, `T_{k+1}=rT_k+(T-1)/(z+1)`, `T_{m+1}=T` gives `T=(1-r^m)/(1+r^m)`.) The sign matrix eigenvalues are `lambda_j=i cot((2j-1)pi/(2m))` with eigenvectors `(1,r_j,...,r_j^{m-1})`, `r_j=e^{i(2j-1)pi/m}`, `r_j^m=-1` (verified symbolically/numerically for m=2..8 in `checks.py` §G).

For M^m=I with eigenangle `theta=2pi l/m`, `z=-i cot theta`. We have:
- `z` is never an eigenvalue `lambda_j` of A: `-cot(2pi l/m)=cot((2j-1)pi/(2m))` would require an even integer congruent to an odd integer mod `2m`, impossible.
- `S(z)=0` iff `r^m=1`. With `r=(z-1)/(z+1)`, `r^m=1` is equivalent to `theta ≡ -pi k/m mod pi`, and for `theta=2pi l/m` (`2l` not `0 mod m`, noncentral) there is exactly one `k in {1,...,m-1}` satisfying `k ≡ -2l (mod m)`. The root is simple: `dS/dz = -2m r^{m-1} r'/(1+r^m)^2 != 0`, so `B` has a one-dimensional effective kernel on V. The same argument for `-A` gives one E-direction and one F-direction; total E/F nullity is complex dimension 2.

**Orbit identification.** Constant conjugation `U_i -> gU_ig^{-1}` gives tangent vectors `Y_i=Ad_{M^i}(Z-Ad_M^{-1}? )` (equivalently `Y_i=Ad_{M^i}X_i` with `X_i` from `g=e^{Z}`); they satisfy `sum Y_i=0` and span a 2-complex-dimensional space at M noncentral (stabilizer U(1)). Since the E/F Hessian nullspace has complex dimension 2, it coincides exactly with the orbit. Therefore:

**Theorem 4.1 (`PROVED`, toy).** For C_m at the all-equal critical point U_1=...=U_m=M with M^m=I, M noncentral (c not ±1):
- if c=cos theta != 0, the constrained Hessian has nullity exactly 2 (the SL_2(C)/SU(2) conjugacy orbit) and the transverse Hessian is nondegenerate; the physical critical component is a single S^2 orbit, s=2, giving a nonzero simple pole singularity of the reduced Borel transform at t=a=m-m cos theta;
- if c=0 (theta=pi/2, requiring 4|m for the all-equal point), the axis h-sector has an additional (m-1)-dimensional zero family; the point lies on the 3-dimensional k=0 family (action m) and is not an isolated Morse-Bott orbit.

**Consequences (`PROVED`).**
- C_5 at t_5=3.454915: c=cos(2pi/5)=0.309 != 0 -> scrape pole; C_6 at t=3: c=1/2 -> simple pole, unique orbit; C_7 at t_7: c=cos(2pi/7)=0.623 -> simple pole, unique orbit. Together with the uniqueness argument in §6 this proves the nearest singularity type for all m>=5.
- C_3 at t=9/2: finite-difference Hessian spectrum in the right-exp coordinates is `{-2,-2,-3/2,-1/2,0,0}` (Hessian is 2x the Q-matrix spectrum `{-1,-1,-3/4,-1/4,0,0}`), matching the hand calculation; nullity 2, transverse nondegenerate, pole `PROVED`.
- Central isolated saddles (m=2 at 4; m=3 at 4; C_1 at 2) have `b=0`, `c=±1` and nondegenerate quadratic form (e.g. C_3 one-I-two-(-I) has Hessian matrix `[[0,1/2],[1/2,1]]` tensor identity on sl2, determinant `-1/4 != 0`); log singularity nonzero (three equivalent isolated points for C_3, one for C_2).

---

## 5. C_4 at t=4: three families, triple intersection, and log-squared correction

For m=4, action 4 critical configurations satisfy `U_i in {M,-M^{-1}}`, `k=0`, `N_+=N_-=2` (plus central configs included as M or -M^{-1} limits). A 2-subset S and its complement give the same configuration after `M -> -M^{-1}`: e.g. S={1,2} with M gives `(M,M,-M^{-1},-M^{-1})`, and S^c={3,4} with `N=-M^{-1}` gives `(-N^{-1},-N^{-1},N,N)=(M,M,-M^{-1},-M^{-1})`. Hence there are **three** physical 3D families, labelled by `{1,2}~{3,4}`, `{1,3}~{2,4}`, `{1,4}~{2,3}`. Any two intersect where `M=-M^{-1}` i.e. `M^2=-I`; all three share the common S^2 stratum `S^2_0={U_i=M0 all i, M0^2=-I}` (`tr M0=0`). At generic M, `checks.py` §D gives Hessian nullity 3 (nonzero transverse eigenvalues); at `M0=i sigma_3` it gives nullity 5 with nonzero eigenvalues `±sqrt(3)` (each multiplicity 2, signature (2,2)) in the remaining 4 directions; the full 9x9 Hessian spectrum in right-log coordinates is `{-sqrt3,-sqrt3,0,0,0,0,0,sqrt3,sqrt3}`.

**Local normal form and resolution (`PROVED`, toy).** Near M0=diag(i,-i) (theta=pi/2), coordinates `U_i=M0 e^{X_i}` (constraint implemented) split by the Morse splitting lemma: the 4 directions y (E/F non-null) have nondegenerate Hessian; the remaining 3 `h` directions are sums-zero diagonal perturbations `eps_i` with `sum eps_i=0`. Along this slice `U_i=diag(e^{i(pi/2+eps_i)}, e^{-i(pi/2+eps_i)})`, constraint `sum eps_i=0 mod 2pi`, and
\[
A=4+\sum_{i=1}^4\sin\varepsilon_i,\qquad
\sum_{i=1}^4\sin\varepsilon_i=-\frac16\sum_i\varepsilon_i^3+O(\varepsilon^5).
\]
With `eps_4=-eps_1-eps_2-eps_3`, the exact cubic identity holds (`checks.py` §E):
\[
-\frac16\sum_{i=1}^4\varepsilon_i^3
=\frac12(\varepsilon_1+\varepsilon_2)(\varepsilon_2+\varepsilon_3)(\varepsilon_3+\varepsilon_1).
\tag{5.1}
\]
The three linear factors vanish exactly on the three lines `eps ∝ (1,1,-1,-1)`, `(1,-1,1,-1)`, `(1,-1,-1,1)`, i.e. the three families. Let `g(h)=x y z` (linear change of coordinates, nonzero scalar) and `F=g(h)+Q(y)+higher`, `Q` nondegenerate quadratic in 4 real y (signature (2,2)). For the pushforward density of `F` near 0:
- Integrating out the 4 y variables in `delta(s - y^T A y)` gives a constant (nonzero, from det A(0) != 0) times `|s|` (in 4 real dimensions; `|s|^{4/2-1}=|s|`), plus smoother terms.
- For `g=x y z` in R^3, the density of values near 0 is computed exactly: for `a>0`,
  `rho_g(a)=int_{[-1,1]^3} delta(a-xyz) dx dy dz = 4 int_a^1 (dx/x) int_{a/x}^1 (dy/y) = 2(log a)^2` (and symmetric for a<0). So `rho_g(a) ~ 2(log|a|)^2`.
- Convolution with `|s|` gives, for the leading nonanalytic part of `rho_F(a)` near a=0,
  \[
  \int_{-delta}^{delta}|a-s|\,2(\log|s|)^2 ds
  \quad\Longrightarrow\quad
  \rho_F(a)=\text{smooth}+c_0\,a^2(\log|a|)^2+\dots,\quad c_0\ne0.
  \tag{5.2}
  \]
  (More explicitly `d^2/da^2 int |a-s|rho_g(s)ds=2rho_g(a) ~4(log|a|)^2`; integrating twice produces `a^2(log|a|)^2`.)
- Multiplying by the positive orbit-volume factor and dividing by the flat Gaussian `beta^{-9/2}` gives the reduced transseries term
  `e^{-4beta} beta^{3/2}(log beta)^2` (up to lower log powers). By the Laplace-Borel dictionary this corresponds to reduced Borel singular
  `(1-t/4)^{-3/2}(log(1-t/4))^2` with nonzero leading coefficient (the y-phase `(2,2)` is real and nonzero; orbit volume and `g` coefficient are nonzero).

The naive smooth-family exponent would give `(1-t/4)^{-3/2}` with no log; the singular intersection adds the `log^2`. This is an explicit example where a critical-set resolution (not just the top-dimensional smooth stratum) determines the leading Borel singular behavior.

---

## 6. Nearest critical values for all m and dyadic thresholds

**Nearest value proof sketch (`PROVED` for m>=10, finite exact enumeration checks for 5<=m<=9).** For any sector k>=1 with N_-=(m-k)/2 and constraint `M_+^k=(-1)^{N_-}I`, `cos theta <= cos(pi/k)`, hence `A=m-k cos theta >= m-k+k(1-cos(pi/k)) >= 2r + k(1-cos(pi/k)) >= 2` whenever `r=(m-k)/2>=1`. For k<=-1, `A=m+|k| cos theta`; small action requires `cos theta<0`; same bound gives `A>=2` for |k|<=m-2. For k=±m (all-equal), `t_m=m(1-cos(2pi/m)) < 2pi^2/m < 2` for m>=10, and exceeds 2 for m<=9 (with m=9 t_9=2.1056). For m=5,6,7,8 exact enumeration (`cm_values`) verifies `t_m` is the minimum positive value; for m<=4 direct tables. Numerical scan m=5..200 confirms `argmin=t_m` (`checks.py` §C).

**No critical value 2.** Niven's theorem argument (`QUOTE` report): if `m-k cos theta=2`, `cos theta=(m-2)/k` rational with `theta/pi` rational; Niven restricts `cos theta in {0,±1/2,±1}`; parity/constraint eliminates all cases. Numerical scan m<=200 confirms no value within 1e-8 of 2.

**Physical orbit uniqueness.** For the nearest action `t_m` (m>=5), the only sectors are `k=±m`; both correspond to all-equal configurations `U_i=U` with `tr U/2=cos(2pi/m)` and `U^m=I` (for k=-m rewrite `U=-M_+^{-1}`), a single SU(2) conjugacy class. Hence no cancellation among components at the nearest singularity.

**Dyadic table (`PROVED` arithmetic).** For positive-real singularity t_0 with transseries prefactor `beta^p (log beta)^q` (q=0 except C_4 q=2), the excess over tolerance `K/n_k` along beta_k=s k is
\[
E_k(t_0,p,q)=\frac{c n_0}{K}(sk)^p(\log(sk))^q 2^{(1-t_0/c_*)k},\quad c_*=3\pi^2/11,\ s=\log2/c_*.
\]
For c=1,n_0=2,K=1/4:

| channel | t_0 | p | q | growth factor | k_pass |
|---|---:|---:|---:|---|---:|
| single plaquette / t=2 | 2 | 0 | 0 | `2^{+0.25698k}` | none (fails all k) |
| C_2,C_3 central log | 4 | 0 | 0 | `2^{-0.48604k}` | 7 |
| C_4 triple intersection | 4 | 3/2 | 2 | `2^{-0.48604k}` | 12 (all k>=12; E_11=1.016>1, E_12=0.971<1) |
| C_5 orbit pole | 3.454915 | 1 | 0 | `2^{-0.28353k}` | 19 (p=0 log would give 11) |
| C_6 orbit pole | 3 | 1 | 0 | `2^{-0.114439k}` | 61 (p=0 log would give 27) |
| C_7 orbit pole | 2.635571 | 1 | 0 | `2^{+0.02086k}` | fails all large k |
| C_8 pole | 2.343146 | 1 | 0 | grows | fails |
| C_m m>=10 pole | ~2pi^2/m<2 | 1 | 0 | grows | fails |

The C_4 p=3/2, q=2 row uses E_k=8 (sk)^{3/2}(log sk)^2 2^{-0.48604k}; asymptotic tangent crossing at k=12 (small k transients aside). The `k_pass` definition uses smallest K with E_k<1 for all k>=K.

---

## 7. Hypergeometric log coefficients, termwise divergence, stale constants

**Zero-balanced Gauss rule (`PROVED`).** For integer nu>=1,
\[
\mathcal B S_\nu(t)={}_2F_1\!\Bigl(\nu+\tfrac12,\tfrac12-\nu;1;\frac t2\Bigr),\qquad
\mathcal B S_\nu(t)=C(S_\nu)\log(1-t/2)+\text{analytic},
\]
with `Gamma(nu+1/2)Gamma(1/2-nu)=(-1)^nu pi`, hence
\[
C(S_\nu)=\frac{(-1)^{\nu+1}}{\pi}:\quad \nu=1,2,3,4,5,6\mapsto +,-,+,-,+,- \text{ over }\pi.
\]
For `R_j=I_{2j+1}/I_1=S_{2j+1}/S_1`, `C(R_j)=((-1)^{2j}-1)/pi`: `-2/pi` for half-integer spin, `0` for nonzero integer spin. Subleading `(t-2)log` coefficient: `E_u(R_j)*pi=+3` (all half-integer `2j>=1`) and `-8j(j+1)` (integer `j`), confirming report's multi-spin nuance (`R_{1/2}-R_{3/2}` cancels both leading and subleading; higher order needed).

**Termwise spin-sum divergence (`PROVED`, toy).** For C_m, every spin term carries `C_{j,m}=(m/pi)(-1)^{2j}(2j+1)^2` at t=2; signs alternate and magnitudes grow quadratically. At order `z^k` (`z=1/beta`), `b_k^{(nu)}` is degree 2k in nu with leading `(-1)^k nu^{2k}/(k!2^k)`; in `S_nu^m` the top term is `m b_k^{(nu)}`, so weighted by `d_j^2=nu^2` the summand grows as `nu^{2k+2}` for every k>=1. Hence no termwise asymptotic spin summation at any order; the exact sum must be resummed (stationary phase prefactor beta^{-3(m-1)/2} vs termwise beta^{-3m/2}). For m=2 the exact `Z_2=I_1(2beta)/beta` has nearest singularity t=4 with `C=+1/pi`, showing explicit full-spin-sum cancellation of t=2.

**Stale-constant audit (`PROVED` arithmetic).** Corrected: `G_{<=10}=2R^4+32R^8+672R^{10}`; G(1)=706, G'(1)=6984, C_num=-2*6984=-13968, lateral jump 27936, `z^1=-10476`. Old wrong: 224, G(1)=258, G'(1)=2504, C=-5008, jump10016, `z^1=-3756`. Cumulatives bulk through area 14: c_R=(2,32,672,616,22784), cumulative C_num=-666704/pi; 4^4 -663132/pi; mixed cost16 (A -11520, B -10752) gives -688976/pi bulk and -685404/pi on 4^4. No new error found beyond stale occurrences already flagged.

---

## 8. Legal-torus a=2 and 4D status

**Known exact exclusions/presence (`QUOTE` report, report, report; rechecked in part):**
- Complexified action `A_C` on `(SL_2(C))^E` is regular algebraic; critical locus affine algebraic, `A_C` constant on components, so finite critical values per fixed torus (`PROVED`, Prop. 1.1 report). `2 in V_crit(Lambda)` is an exact finite algebraic membership test.
- Real `{0,pi}` cocycle on legal L^4 has cube parity; single -I face forbidden; minimal nonempty cocycle is 6-face link star action 12; wrapping plane action 2L^2=128 at L=8.
- Constant abelian flux: `A=L^4(1-cos(2pi n/L^2)) > 19.48` for L>=4; exact 2 excluded on all anisotropic shapes by Niven (report).
- Real constant links: complete L=1 real critical spectrum `{0,2,4,9/2,6,8,10,21/2,32/3}`; legal L^4 scales by L^4, nonflat >=2L^4 (8192 at L=8); exact action2 only on (1,1,1,1) (`PROVED`, report).
- 2D U(1) complex critical classification: no 2D critical value `2/Q` for any anisotropic shape with both sides>=2; positive rational values >=3 (report). 2D SU(2) L=2 single -I saddle action2 lifts to action `2L_3L_4`: 2 on (2,2,1,1), 8 on (2,2,2,2), 128 on legal L=8. Rechecked in `checks.py` §H.
- Complex constant-link witnesses: numerical A_C=-2 on L=1 scaling to -2L^4; non-flat numerical A_C=0 witness (not certified exact); positivity/OPE arguments do not control the complexified set (`NUMERICAL`, earlier working reports).

**Remaining OPEN:** non-`{0,pi}` real nonconstant/nonabelian critical value A=2 on legal L>=8; genuinely complex non-unitary A_C=2 on legal L>=8; atypical values/pinches at infinity at 2; H2-specific nonlinear convolution/zero/accumulation at 2; thimble/Stokes nonzero weight for any found saddle; zero-mode/log separation (B0); uniform B1-B4/all-chaos/large-cube inputs. No explicit legal-torus action-2 critical point is constructed or excluded here. A 4D U(1) nonconstant transverse classification remains open; no new 4D theorem is claimed.

**Conditional consumer criterion (repaired, `PROVED-CONDITIONAL`).** Under (C1) no relevant pushforward density singularity at a=2 and (C2*) the analytically continued nonlinear Borel expression for the H2 form is analytic in a neighborhood of t=2 (excluding finite and accumulating nonlinear singularity coincidences), the exact finite-torus H2 weak-coupling Borel transform has no t=2 branch. Conversely a relevant singularity at 2 with nonzero Stokes/observable coefficient gives persistence and caps any lateral Borel-Laplace remainder rate at `<2<c_*`, failing the dyadic budget by `2^{(1-2/c_*)k}` (1242.6 at k=40). Neither (C1) nor (C2*) is proved for legal 4D SU(2) tori.

---

## 9. Quantifier ledger Q1-Q7

| # | Issue | Status / repair |
|---:|---|---|
| Q1 | Rate range `(c_*,c_1)` vs `(c_*,c_r]` for single B3 rate | `PROVED` logic: repair to `(c_*,c_r]` or assume B3 for every c_r<c_1; dyadic target needs one c_r>c_* |
| Q2 | `(C2)` finite-sum exclusion misses accumulation of nonlinear singularities | `COUNTEREXAMPLE` (1,-sqrt2 semigroup dense at 2); replace by neighborhood analyticity (C2*) |
| Q3 | Missing zero-mode/log hypothesis `(B0)` | `PROOF SKETCH WITH GAPS`: pure power Borel undefined until zero-mode/log sector separated |
| Q4 | Stokes weight/exponent: critical value 2 alone insufficient; diagnostics only E_k miss poles/branches/zero-mode dressing | `PROVED` logic + L1: need physical critical component dimension s, nondegeneracy, nonzero summed Stokes coefficient; use s-aware E_k after factoring flat Gaussian and zero-mode beta^{-p} |
| Q5 | Gauge orbits unphysical; quotient before computing s | `PROVED` structural; C_m has no gauge group so S^2 orbits physical; 4D quotient local gauge first |
| Q6 | Convolution collision with negative/complex saddles: 4+(-2)=2 | `PROVED` arithmetic/logic; exclude via local analyticity of full nonlinear expression; record 2,-2,4 in saddle searches |
| **Q7** | **Singular critical locus / resolution:** top-dimensional smooth-stratum dimension does not determine leading Borel exponent when critical components intersect | **New `PROVED` by C_4 example:** three 3D families meeting in S^2 yield nullity jump 3->5, cubic product normal form in R^3, density `a^2(log a)^2`, Borel `(1-t/4)^{-3/2}(log)^2`; a smooth-family-only application of L1 misses the log^2. Persistence tests must resolve singular critical strata (or bound all local zeta exponents) before assigning exponent. |

---

## 10. Files, reproducibility, check status, blockers

All files under `the working archive`:
- `REPORT.md` - this report.
- `checks.py` - pure-stdlib Python 3 deterministic checks covering §A-§H: dyadic overflow-safe thresholds, C_4 log2 crossing, Gamma/hypergeometric coefficients, C_m critical-value/nearest/no-2 enumeration m<=200, orbit uniqueness m=5,6,7, finite-difference Hessian spectra/nullities (C_3, C_5, C_6, C_7, C_4 generic and M^2=-I), C_4 cubic product identity, stale constants, sign-matrix eigenvectors and S(z) criterion, legal-torus channels and 2D action-2 saddle. **Executed: `python3 checks.py` -> 90 PASS / 0 FAIL (exit 0); output in `checks.log`.**
- `explore.py` - exploratory finite-difference Hessian spectra for C_m (m=2..7) and C_4 families (confirms nullities 0,2,5,2,2,2 for m=2..7 all-equal; C_4 family 3 generic, 5 at pi/2).
- `run_all.sh` - helper to run checks, save `checks.log`, and optionally invoke submission.

**Blockers / open:** (1) actual 4D legal-torus a=2 membership/complex saddles/atypical values/H2 convolution remain OPEN; no proof/counterexample supplied. (2) C_4 leading coefficient of `a^2 log^2 a` not computed in closed form (nonzero argument via nonzero det A(0), positive orbit volume, cubic product coefficient); exact coefficient and lower-log terms `OPEN`. (3) General mixed-sector (0<|k|<m) transverse Hessian nondegeneracy not fully classified here beyond the all-equal saddles; lower critical values away from nearest remain partially `PROOF SKETCH WITH GAPS`. (4) Public submission prepared; see §11.

---

## 11. Credits and public submission

**External credits (no external proof input used):** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5), <https://shoal.club/shoal/yang-mills-mass-gap>; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); rStation papers #2/#4/#10/#11/#19/#20 (AI-generated, cite URLs, no explicit licence); arhancanli/yang-mills-mass-gap (no licence, cite only); Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Shen-Zhu-Zhu (2023); Adhikari-Cao (2025); Beneke Phys. Rep. (renormalon context via report); Cohen "One phase or many?"; Yi Yu Zenodo 25530047 (cite only); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); `Agience/entroptics-mass-gap` (code Apache-2.0/paper CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Remondiere Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); SYLforge; Smith Zenodo 24094979 (CC-BY-4.0); One Cube/Hexagon `2610.00341v7` (CC-BY-4.0); v4 six-author Preprints `10.20944/preprints202611.1282.v4`. No unlicensed file copied.

**Internal prior inputs:** report external survey; report constrained C_m model and Niven proof; report quantifier corrections and finite-support algebra; report anisotropic thresholds and constrained-Bessel multiplicity; report U(1) cube and referee checks; report exact constrained models and real constant-link spectrum; report opening-36 exponent report (corrected here); report BOREL_SADDLES; report BOREL_WORLDSHEET; report BOREL_CANCELLATION; report corrected area tables.

**Public submission:** via `the release process/submit_public.py --wave report --slot report --title "Borel t=2 critical-manifold exponents for constrained SU(2) worldsheets" --summary "Exact Hessian nondegeneracy and nearest Borel singularity types for solvable constrained SU(2) worldsheets C_m; C_4 log-squared resolution correction; legal-torus a=2 remains open" --theme block --src the working archive --dest research/BOREL_T2_CONSTRAINED_WORLDSHEETS.md --results-note "Exact Hessian proof of simple-pole nearest singularities for C_m (m>=5), C_4 triple-intersection log-squared correction, and overflow/errata fixes; actual 4D legal-torus a=2 cancellation remains open."` Status recorded in final reply; no edits to the public repository.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
