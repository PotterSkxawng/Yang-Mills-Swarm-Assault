# Exact equality rigidity, fixed-D envelope, and corrected lower Schur-bracket equality for C06-L3

## Integrator card

- **Role:** Proof/Breach 3 (P3), Campaign C06 (Fibre margin `alpha_D`, D-block spectrum, weighted M2).
- **Exact claims/labels:** Finite-dimensional block-class algebra, all **PROVED**: (1) **COUNTEREXAMPLE / ERRATUM** to the accepted earlier report Theorem 2(1) lower Schur-bracket equality criterion; (2) corrected exact lower-equality theorem; (3) complete equality classification for the upper Schur bracket, upper sandwich edge, weighted Schur bracket (`q<1`), and effective-margin bound `kappa <= rho s`; (4) exact fixed-`D` `(W) -> M2` envelope `sup kappa n'^2 = min(alpha_D K_W, n'^2)` and a quantifier correction to earlier report Corollary 1.2(2); (5) two-margin Schur ceiling `alpha_SDPI <= alpha_D/(1-rho s)` when `rho s<1`, class version `alpha_SDPI <= a_0/(1-r_* s_max)`, and a certified sharpness sequence approaching `8/3` from below. Exact rational certificate: **65 PASS / 0 FAIL**.
- **Scope:** Finite-dimensional positive block `T=[[A,C],[C*,D]]>0` on `H_c (+) H_v` with `B=C*A^{-1}C`, `S=D-B`, `s=lambda_max(B)=W/n'^2`, `kappa=lambda_max(D^{-1}B)`, `alpha_D=1/lambda_min(D)`, `alpha_SDPI=1/lambda_min(S)`, effective margin `rho=lambda_max((P_R D^{-1}P_R)|_R)` on `R=range B=range C*`. **Actual 4D SU(2) Wilson uniform fibre margin, `(W)`, `(S)`, `(B)`, and the mass gap remain OPEN.** No actual-Wilson theorem or counterexample is claimed.
- **Key constants:** corrected lower equality `alpha_SDPI=alpha_D iff B <= D-lambda_min(D) I`; upper Schur equality iff `E_min(D) cap ker(kappa D-B) != {0}`; weighted/upper-edge equality iff `E_min(D) cap E_max(B) != {0}`; effective-margin equality iff `E_max(B) cap E_min(Sigma) != {0}`; fixed-`D` envelope `min(alpha_D K_W,n'^2)`; two-margin ceiling `alpha_D/(1-rho s)` and class ceiling `a_0/(1-r_* K_W/n'^2)` with `r_*=min(a_0,r_0)`; certified sharpness example ceiling `8/3`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (in this agent directory; pure Python 3 stdlib `fractions.Fraction`, deterministic).
- **One-line public summary:** Exact block-algebra audit refutes the printed lower Schur-bracket equality criterion, proves the corrected Loewner criterion and complete equality rigidity, and gives the exact fixed-`D` M2 envelope plus a sharpened two-margin Schur ceiling with exact rational certificates.
- **Opening exploited:** earlier report accepted effective-margin `rho`, Theorem 2(1) lower-equality iff, and Corollary 1.2(2); earlier report's unfinished exact-rational grid (`checks.log` line 48 `B1 iff mismatch` on admissible blocks, no REPORT); earlier report certified sandwich/bracket; earlier report seed; sibling earlier report (E3 computational testbeds) and earlier report (F1 Lean/formalization) read, no proof lane on equality rigidity.
- **Ledger item moved:** **C06-L3** lower-equality/erratum, complete equality classification, fixed-`D` envelope and two-margin ceiling; directly feeds **C06-L7/L8** corrected finite Schur ceiling and sharpness condition. Actual-Wilson C06-L1/L2/L5/L8 stay OPEN.

---

## 0. Opening -> result -> ledger status change

**Opening.** The accepted earlier report block-class report proved the effective-margin bound `kappa <= rho s`, the uniform `(W)=>M2` criterion via `rho`, and the Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`. It stated (Theorem 2(1)) that lower equality `alpha_SDPI=alpha_D` holds iff there exists `0 != v in E_min(D)` with `Bv=0`, and (Corollary 1.2(2)) that `rho_C=infinity` forces uniform `(W)=>M2` to fail on any class. An unfinished earlier report exact grid had already printed `B1 iff mismatch` for three admissible 2-channel blocks but left no report or diagnosis.

**Result.** Exact Loewner-order and spectral-subspace analysis gives:
1. **Refutation of earlier report Theorem 2(1) as printed.** Two explicit rational blocks refute the "exists `v in E_min(D)` with `Bv=0`" condition: one with simple bottom eigenvalue (`dim E_min(D)=1`, so the failure is not merely a multiplicity slip) and one matching the earlier report grid mismatch. The correct iff is `B <= D - lambda_min(D) I` (Theorem 1).
2. **Complete equality rigidity for C06-L3** (Theorems 1-4): exact iff criteria for lower Schur bracket, upper Schur bracket, weighted Schur bracket for `q=alpha_D s<1`, upper sandwich edge, and effective-margin bound. All pass a 289-block rational grid and noncommuting rational orthogonal checks.
3. **Fixed-`D` envelope and Corollary 1.2(2) repair** (Theorem 5): `sup_{B: W<=K_W, T>0} kappa n'^2 = min(alpha_D K_W, n'^2)`. Bounded `n'` caps the product at `n'^2`; a fixed-`n'=2` class with `rho_C=infinity` and uniform M2 with `K_1=2` is certified. The earlier report conclusion is restored for tower classes at `n'_j -> infinity` that contain the rank-one completions.
4. **Two-margin Schur ceiling** (Theorem 6): if `rho s<1`, `alpha_SDPI <= alpha_D/(1-rho s)`, strictly sharper than the `q`-bracket when `rho<alpha_D`, and valid even when `q=alpha_D s>=1`. Under `alpha_D<=a_0`, `rho<=r_0`, `W<=K_W` this yields `alpha_SDPI <= a_0/(1-r_* s_max)` with `r_*=min(a_0,r_0)`, `s_max=K_W/n'^2`. For `r_*<a_0` the ceiling is not attained but is sharp in the unrestricted-`c_0` block class via an exact rational sequence approaching `8/3` (certified intervals at `N=2,5,10,25,100`); for `r_*=a_0` it recovers the earlier report attained ceiling.

**Ledger status change.** C06-L3 moves from an accepted but erroneous lower-equality criterion to a corrected exact theorem plus full equality classification, exact fixed-`D` M2 envelope, and sharpened two-margin Schur ceiling; earlier report Theorem 2(1) is marked **erratum/refuted as printed**, Corollary 1.2(2) gets a fixed-`n'` quantifier correction. C06-L7/L8 receive the corrected pointwise/class Schur bounds. Actual-Wilson targets remain OPEN.

---

## 1. Definitions and elementary facts

Let `H_c,H_v` be finite-dimensional Hilbert spaces and
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}>0
\quad\text{on }H_c\oplus H_v ,
\]
so `A>0`, `D>0`, and by the Schur complement criterion
\[
B:=C^*A^{-1}C\ge 0,\qquad S:=D-B>0 .
\]
Put
\[
s:=\lambda_{\max}(B)=\frac{W}{n'^2},\quad
\kappa:=\lambda_{\max}(D^{-1}B)=\|D^{-1/2}BD^{-1/2}\|<1,
\]
\[
\alpha_D:=\frac1{\lambda_{\min}(D)},\qquad
\alpha_{\rm SDPI}:=\frac1{\lambda_{\min}(S)}\ge \alpha_D .
\]
Let `R:=range B=range C*` (since `<f,Bf>=||A^{-1/2}Cf||^2` gives `ker B=ker C`), `P_R` the orthogonal projection onto `R`. If `R!={0}` define
\[
E:=(P_R D^{-1}P_R)|_R>0,\qquad \rho:=\lambda_{\max}(E),\qquad
\Sigma:=E^{-1}=D_{RR}-D_{R R^\perp}D_{R^\perp R^\perp}^{-1}D_{R^\perp R}>0 .
\]
If `R={0}` (equivalently `B=0`), set `rho=0`. Write `E_min(D)` for the bottom eigenspace of `D`, `E_max(B)` for the top eigenspace of `B` (`ker(B-sI)`; `H_v` if `B=0`), and for `kappa<1` write `E_kappa:=ker(kappa D-B)`. Standard identities from earlier report/earlier report/earlier report are re-derived where used; inherited constants are rechecked in `checks.log` §1.

---

## 2. Lower Schur-bracket equality: refutation and correction

### 2.1 Counterexamples to earlier report Theorem 2(1)

earlier report Theorem 2(1) states: `alpha_SDPI=alpha_D` iff there exists `0 != v in E_min(D)` with `Bv=0`. This is false in two independent ways.

**Counterexample C1 (simple bottom eigenvalue, `dim E_min(D)=1`).** On `H_c=H_v=R^2` take
\[
A=I_2,\qquad C=\operatorname{diag}(0,1),\qquad D=\operatorname{diag}(1,3/2).
\]
Then `T` is positive definite and `T<=3I`, `B=C^T C=diag(0,1)`, `S=D-B=diag(1,1/2)>0`. Hence
\[
\alpha_D=1,\qquad \alpha_{\rm SDPI}=2\ne \alpha_D .
\]
Here `E_min(D)=span(e_1)` and `Be_1=0`, so the printed condition is satisfied, yet `alpha_SDPI>alpha_D`. The reason: the necessary condition `Bv=0` on the bottom vector does not control `B` on `E_min(D)^\perp`; indeed `D-lambda_min(D)I-B=diag(0,1/2)-diag(0,1)=diag(0,-1/2)` is not PSD. This refutes the theorem even when `E_min(D)` is one-dimensional.

**Counterexample C2 (multiplicity bottom, matches the earlier report grid mismatch).** Take
\[
A=I_2,\qquad C=\operatorname{diag}(0,1/4),\qquad D=\operatorname{diag}(1/2,1/2).
\]
Then `T>0`, `T<=2I`, `B=diag(0,1/16)`, `S=diag(1/2,7/16)`, so
\[
\alpha_D=2,\qquad \alpha_{\rm SDPI}=\frac{16}{7}>2.
\]
Now `E_min(D)=R^2` and `e_1 in ker B`, so the printed "exists" condition holds, yet equality fails. This is exactly the mismatch pattern printed in the unfinished earlier report grid (`d_1=d_2=1/2`, `c=(0,1/4)` or `(1/4,0)`).

**Positive control.** The valid earlier report example `D=diag(1,2)`, `B=diag(0,1/4)` satisfies the corrected condition `B<=D-lambda_min(D)I=diag(0,1)` and indeed has `alpha_SDPI=1=alpha_D`; the saturated boundary `D=diag(1,2)`, `B=diag(0,1)` has `S=I` and satisfies it with equality.

### 2.2 Theorem 1 (corrected lower Schur-bracket equality)

For `T>0` the following are equivalent:
\[
\boxed{\ \alpha_{\rm SDPI}=\alpha_D\ }
\iff
\lambda_{\min}(D-B)=\lambda_{\min}(D)
\iff
D-B\ge \lambda_{\min}(D)I_v
\iff
\boxed{\ B\le D-\lambda_{\min}(D)I_v\ } . \tag{1.1}
\]
Moreover (1.1) is equivalent to the pair
\[
E_{\min}(D)\subseteq\ker B
\qquad\text{and}\qquad
B|_{E_{\min}(D)^\perp}\le (D-\lambda_{\min}(D)I)|_{E_{\min}(D)^\perp}, \tag{1.2}
\]
where `B` has zero cross blocks with `E_min(D)` (equivalently `B P_0=0` for the orthogonal projection `P_0` onto `E_min(D)`).

*Proof.* Since `S=D-B<=D`, `lambda_min(S)<=lambda_min(D)` always, so `alpha_SDPI>=alpha_D`. Equality of minima holds iff `S>=lambda_min(D)I` (because `lambda_min(S)>=lambda_min(D)` is equivalent to the Loewner bound), which rearranges to `B<=D-lambda_min(D)I`. For (1.2): `M:=D-lambda_min(D)I>=0` has kernel `E_min(D)` and leaves `E_min(D)\oplus E_min(D)^\perp` invariant. If `B<=M`, then for `v in E_min(D)`, `0<=<v,Bv><=<v,Mv>=0`, so `P_0BP_0=0`; since `B>=0`, `B^{1/2}P_0=0`, hence `BP_0=0` and `B=0\oplus B_\perp`, and `B_\perp<=M|_{E_min^\perp}`. Conversely these two conditions give `B<=M`. ∎

**Corollary (no "exists" shortcut).** If `dim E_min(D)=1`, equality requires `Bv=0` for its generator **and** `B|_{v^\perp}<=(D-lambda_min(D)I)|_{v^\perp}`. If `dim E_min(D)>=2`, a single bottom kernel vector is insufficient; all of `E_min(D)` must lie in `ker B`, and the complement inequality must also hold.

---

## 3. Complete equality classification for C06-L3

All statements assume `T>0`; `E_max(B)` denotes the top eigenspace of `B`, and `E_kappa=ker(kappa D-B)` the top `kappa`-generalized eigenspace.

### 3.1 Theorem 2 (upper Schur-bracket equality; confirms earlier report Theorem 2(2))

With `S=D-B>0`, `kappa<1`,
\[
\alpha_D\le\alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\kappa},
\]
and
\[
\boxed{\ \alpha_{\rm SDPI}=\frac{\alpha_D}{1-\kappa}
\iff E_{\min}(D)\cap E_\kappa\ne\{0\}\ } \tag{2.1}
\]
equivalently `exists 0!=v` with `Dv=lambda_min(D)v` and `Bv=kappa lambda_min(D)v`. If `kappa=0` (i.e. `B=0`) the condition is automatic; if `kappa>0` any such `v` lies in `R`, so upper equality implies `R\cap E_min(D)!={0}` and hence `rho=alpha_D` (earlier report (1.3)).

*Proof.* From `B<=kappa D`, `S>= (1-kappa)D>= (1-kappa)lambda_min(D)I`, giving the bracket. Equality holds iff `lambda_min(S)=(1-kappa)lambda_min(D)`. A unit minimizer `v` of `S` must then saturate both `D>=lambda_min(D)I` and `B<=kappa D`, so `Dv=lambda_min(D)v` and `(kappa D-B)v=0`. Conversely such `v` gives `Sv=(1-kappa)lambda_min(D)v`, which is the global lower bound. ∎

### 3.2 Theorem 3 (upper sandwich edge and weighted Schur equality)

1. **Upper sandwich edge.** With `s=lambda_max(B)`, `alpha_D=1/lambda_min(D)`,
   \[
   \kappa\le \alpha_D s=\frac{\alpha_D W}{n'^2},
   \qquad
   \boxed{\ \kappa=\alpha_D s\iff E_{\min}(D)\cap E_{\max}(B)\ne\{0\}\ } . \tag{3.1}
   \]
   If `s>0`, any `v` in this intersection lies in `R`, hence `R\cap E_min(D)!={0}`, `rho=alpha_D`, and `kappa=rho s=alpha_D s` simultaneously.
2. **Weighted Schur bracket (`q<1`).** Put `q:=alpha_D s`. If `q<1`, then
   \[
   \boxed{\ \alpha_{\rm SDPI}\le \frac{\alpha_D}{1-q}\ }
   \tag{3.2}
   \]
   and equality holds iff `E_min(D)\cap E_max(B)!={0}`, equivalently iff `kappa=q`, equivalently iff the upper sandwich edge (3.1) saturates.
3. **Pointwise vs class quantifier for `q>=1`.** When `q>=1` the denominator in (3.2) is non-positive and the pointwise inequality is vacuous; `q>=1` does **not** force `alpha_SDPI=infinity` pointwise. Certified finite examples: `D=diag(1,2)`, `B=diag(0,1)` has `q=1`, `S=I`, `alpha_SDPI=1`; `D=diag(1,10)`, `B=diag(0,4)` has `q=4`, `S=diag(1,6)`, `alpha_SDPI=1`. Only the class supremum under `alpha_D<=a_0,W<=K_W` with `a_0K_W/n'^2>=1` is unbounded (earlier report Theorem 3).

*Proof.* (1) `kappa=max_{v!=0}<v,Bv>/<v,Dv> <= s/lambda_min(D)=alpha_D s`. Equality requires a unit `v` with `<v,Bv>=s` and `<v,Dv>=lambda_min(D)`, i.e. `v in E_max(B)\cap E_min(D)`. Converse is immediate. (2) Since `D>=lambda_min(D)I` and `B<=sI`, `S=D-B>=(lambda_min(D)-s)I=(1-q)lambda_min(D)I`; when `q<1` this is positive and gives (3.2), with equality iff a unit `v` has `<v,Dv>=lambda_min(D)` and `<v,Bv>=s`, i.e. `v in E_min(D)\cap E_max(B)`. Such `v` gives `<v,Bv>/<v,Dv>=s/ lambda_min(D)=q`, so `kappa=q`; conversely `kappa=q` yields a maximizer saturating both bounds. ∎

### 3.3 Theorem 4 (equality in the effective-margin bound; refinement of earlier report Theorem 1)

For `B!=0`, `R!=0` and
\[
\kappa\le \rho s,
\]
with equality iff
\[
\boxed{\ E_{\max}(B)\cap E_{\min}(\Sigma)\ne\{0\}\ } \tag{4.1}
\]
(identifying `E_max(B)\subseteq R`). If `B=0` both sides are zero and equality is trivial.

*Proof.* Since `B` is supported on `R`, for `f=w+z` with `w=P_R f in R`, `z in R^\perp`,
\[
\kappa=\sup_{0\ne f}\frac{\langle f,Bf\rangle}{\langle f,Df\rangle}
=\sup_{0\ne w\in R}\frac{\langle w,Bw\rangle}{\langle w,\Sigma w\rangle} .
\]
For fixed `w`, the denominator is minimized over `z` at `z=-D_{R^\perp R^\perp}^{-1}D_{R^\perp R}w`, giving `<f,Df>=<w,\Sigma w>`. Then `kappa<=sup_w s||w||^2/<w,\Sigma w>=s lambda_max(\Sigma^{-1})=s\rho`. Equality requires a nonzero `w in R` achieving both `Bw=s w` and `\Sigma w=\lambda_min(\Sigma)w`, i.e. `w in E_max(B)\cap E_min(\Sigma)`. Conversely any such `w` gives `kappa>=s\rho` and hence equality. ∎

### 3.4 Combined equality picture

- `alpha_SDPI=alpha_D` is governed by the Loewner bound (1.1), **not** by the existence of one bottom kernel vector.
- `alpha_SDPI=alpha_D/(1-kappa)`, `alpha_SDPI=alpha_D/(1-q)` (`q<1`), and `kappa=alpha_D s` all share the condition `E_min(D)\cap E_max(B)!={0}` when `q<1`/`s>0`; the first uses `E_kappa`, which can coincide with a bottom vector even when `E_max(B)` does not meet `E_min(D)` (certified `q>1` example with upper Schur equality and strict weighted bound: `D=diag(1,10)`, `B=diag(361/400,9)`, `q=9`, `alpha_SDPI=400/39=alpha_D/(1-kappa)`).
- `kappa=rho s` is governed by the effective Schur complement `Sigma`, i.e. by the bottom generalized direction of `D` on `R`; its equality condition is (4.1).
- The equality grid in `checks.log` §3 (289 blocks) verifies every iff with zero failures, records 28 mismatches of the old lower predicate, and finds 60 lower-equality, 199 upper-equality, 181 weighted/upper-edge equality, and 243 `q<1` cases; noncommuting rational orthogonal witnesses (§3.13-3.14) confirm the criteria beyond diagonal matrices.

---

## 4. Fixed-`D` `(W)->M2` envelope and correction to earlier report Corollary 1.2(2)

### 4.1 Theorem 5 (exact fixed-`D` envelope)

Fix `D>0`, `n'>0`, `K_W>0`. Among all blocks
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}>0,\qquad B=C^*A^{-1}C\ge0,\qquad W:=n'^2s\le K_W,
\]
one has
\[
\boxed{\ \sup\ \kappa n'^2=\min(\alpha_D K_W,\ n'^2)\ } \tag{5.1}
\]
where `alpha_D=1/lambda_min(D)`.

*Proof.* For every admissible block `kappa<=alpha_D s=alpha_D W/n'^2`, so `kappa n'^2<=alpha_D W<=alpha_D K_W`; also `T>0` implies `kappa<1`, so `kappa n'^2<n'^2`. Hence the left side is at most `min(alpha_D K_W,n'^2)`.

For the lower bound: if `alpha_D K_W<n'^2`, take a unit `w in E_min(D)` and `B=s ww*` with `s=K_W/n'^2`. Then `s<1/alpha_D=lambda_min(D)`, so `D-B>= (lambda_min(D)-s)I>0`; choose `A=I`, `C=sqrt(s) w*` (or scalar multiple on a one-dimensional coarse space). Then `W=n'^2 s=K_W`, `rho=alpha_D`, `kappa=s alpha_D=alpha_D K_W/n'^2<1`, and `kappa n'^2=alpha_D K_W`. If `alpha_D K_W>=n'^2`, take `B=s_j ww*` with `w in E_min(D)` and `s_j -> 1/alpha_D` from below; then `D-B>0` for each `j`, `W=n'^2s_j -> n'^2/alpha_D <= K_W`, `kappa=s_j alpha_D ->1`, and `kappa n'^2 -> n'^2`. ∎

### 4.2 Consequence and fixed-`n'` counterexample to Corollary 1.2(2)

earlier report Corollary 1.2(2) states that if `rho_C=infinity` on an admissible class `C`, then uniform `(W)=>M2` fails because one can choose blocks with `W<=K_W` and `kappa n'^2=W rho` unbounded. The algebra is only valid when the cap `n'^2` diverges: at bounded `n'`, `(W)` plus `T>0` caps `kappa n'^2` at `min(alpha_D K_W,n'^2)`. An explicit exact rational counterexample class at fixed `n'=2`, `K_W=1`:

For `0<c<=1/2` let `A=1`, `C=[0,c]`, `D=diag(1,2c^2)` on `H_c=R`, `H_v=R^2`. Then
\[
T=\begin{pmatrix}1&0&c\\0&1&0\\c&0&2c^2\end{pmatrix}>0,\qquad T\le 2I,
\]
\[
B=\operatorname{diag}(0,c^2),\qquad W=4c^2\le1,\qquad
\rho=\frac{1}{2c^2}\to\infty,\qquad
\kappa=\frac{c^2}{2c^2}=\frac12 .
\]
Thus `rho_C=infinity`, yet every block has `kappa n'^2=2`, so uniform M2 holds on `C` with `K_1=2` (certified for `c=1/2,1/4,1/10`; `checks.log` §4.3-4.4). The earlier report proof's `min(K_W rho_j,n'^2/2)` tends to `n'^2/2=2`, not infinity.

**Corrected statement.** On an arbitrary class with `W<=K_W`, uniform M2 is equivalent to `sup_C kappa n'^2<infinity`. The `rho_C=infinity` conclusion is valid for a **tower class** with `n'_j -> infinity` that contains the rank-one sharp completions (`B_j=s_j w_jw_j*` with `w_j` top effective direction and `s_j=min(K_W/n_j'^2,1/(2rho_j))`); then `kappa_j n_j'^2 >= min(K_W rho_j,n_j'^2)/2 -> infinity` whenever `rho_j -> infinity` along blocks with `n'_j -> infinity`. Without such a tower/completion structure, `rho_C=infinity` alone is insufficient (fixed-`n'` class above).

---

## 5. Two-margin Schur ceiling and sharpness

### 5.1 Theorem 6 (pointwise two-margin bound)

Assume `T>0`, `B!=0`, and `rho s<1`. Then
\[
\boxed{\ \alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\rho s}\ } \tag{6.1}
\]
and equality holds iff `E_min(D)\cap E_max(B)!={0}` (equivalently `rho=alpha_D`, `kappa=rho s`, and weighted/upper-edge equality; for `B=0` both sides equal `alpha_D`).

*Proof.* By Theorem 2 and Theorem 4, `alpha_SDPI<=alpha_D/(1-kappa)<=alpha_D/(1-rho s)` since `0<=kappa<=rho s<1`. Equality requires both upper Schur equality and `kappa=rho s`. If `B!=0` and equality holds, `kappa>0`, so Theorem 2 gives `v in E_min(D)` with `Bv=kappa lambda_min(D)v`; then `v in R\cap E_min(D)`, which forces `rho=alpha_D` (earlier report (1.3)), hence `kappa=rho s=alpha_D s=s/lambda_min(D)` and `Bv=s v`, so `v in E_min(D)\cap E_max(B)`. Conversely `v` in this intersection gives `rho=alpha_D`, `kappa=alpha_D s=rho s`, and equality in both steps. ∎

### 5.2 Class ceiling

Assume `alpha_D<=a_0`, `rho<=r_0` (allow `r_0=infinity` if only `alpha_D` is bounded), and `W<=K_W`. Because `rho<=alpha_D<=a_0`, put `r_*:=min(a_0,r_0)` and `s_max:=K_W/n'^2`. If `r_*s_max<1`, then every admissible block satisfies
\[
\boxed{\ \alpha_{\rm SDPI}\le \frac{a_0}{1-r_*s_{\max}}\ } . \tag{6.2}
\]
Indeed `rho s<=r_*s_max<1`, so (6.1) gives `alpha_SDPI<=alpha_D/(1-rho s)<=a_0/(1-r_*s_max)`. When `r_0>=a_0` this is exactly the earlier report Theorem 3 ceiling `a_0/(1-a_0K_W/n'^2)`; when `r_0<a_0` it gives a strictly stronger bound and remains finite even in cases `a_0K_W/n'^2>=1` where earlier report's supremum-without-`rho`-cap is unbounded. For equality in (6.2) with `r_*<a_0`, one would need `alpha_D=a_0`, `rho=r_0`, and equality in (6.1); but equality in (6.1) forces `rho=alpha_D=a_0`, contradiction, so the ceiling is **not attained** when `r_*<a_0` (and `r_*s_max<1`).

### 5.3 Sharpness in the unrestricted-`c_0` block class

For `r_*<a_0`, the ceiling (6.2) is a supremum over the union of block classes with `c_0` allowed to grow (no uniform bound on `lambda_max(D)`). Explicit certified family for `a_0=2`, `r_0=1`, `K_W=1`, `n'=2` (`s_max=1/4`, `r_*=1`, ceiling `a_0/(1-r_*s_max)=2/(3/4)=8/3`):

For `N>=2`, put `p=N-1`, `q=N`, `d_1=1/2`, `d_2=N^2/(2N-1)`, `D=diag(d_1,d_2)`,
\[
B=\frac{1}{4(p^2+q^2)}
\begin{pmatrix}p^2&pq\\ pq&q^2\end{pmatrix},
\qquad
A=4(p^2+q^2),\qquad C=[\,p\ \ q\,].
\]
Then `B=C^*A^{-1}C`, `W=4*(1/4)=1`, and a direct computation gives
\[
\rho=\frac{p^2/d_1+q^2/d_2}{p^2+q^2}
=\frac{2(N-1)^2+(2N-1)}{2N^2-2N+1}=1=r_0,
\]
`alpha_D=2=a_0`, and `D-B>0`, `T>0`, `T<=c_0I` with `c_0=A+d_2+1`. Writing `S=D-B` with entries converging as `N->infinity`,
\[
S_{11}\to \frac12-\frac14\cdot\frac12=\frac38,\qquad
S_{12}\to-\frac18,\qquad
S_{22}=d_2-\frac14\frac{q^2}{p^2+q^2}\to\infty,
\]
so the smaller eigenvalue of `S` tends to `3/8` and
\[
\alpha_{\rm SDPI}=\frac1{\lambda_{\min}(S)}\longrightarrow \frac83 .
\]
The ceiling `8/3` is an upper bound by (6.2), and exact rational bisection certifies `alpha_SDPI` in intervals approaching `8/3` from below (`N=2`: ~2.2953; `N=5`: ~2.5267; `N=10`: ~2.5983; `N=25`: ~2.6397; `N=100`: ~2.6600, within `1/100` of `8/3`), with `rho=1`, `alpha_D=2`, `W=1` exactly at every step (`checks.log` §4.5). For fixed `c_0`, (6.2) remains a valid upper bound, but the exhibited approach uses `lambda_max(D)=d_2->infinity`; no fixed-`c_0` sharpness is claimed for `r_*<a_0`. For `r_*=a_0` the earlier report scalar attained construction gives exact sharpness at fixed `c_0` (rechecked §1.5).

---

## 6. Exact rational certificate and reproducibility

`checks.py` uses only Python 3 stdlib `fractions.Fraction`; no floating point, no randomness, deterministic. Run:
```
python3 checks.py > checks.log
```
Result: **65 PASS / 0 FAIL**, exit 0. Sections:
- **§0** exact PSD/inertia, nullspace/intersection sanity.
- **§1** independent recheck of inherited constants: S1 `n'=2,3,4` (`c_* = 1+1/n'^2`, `W=1`, `kappa=1`, `alpha_D=n'^2`); `T_c` at `c=1/2,9/10,99/100`; non-scalar upper equality E1; earlier report lower-equality valid example; earlier report Theorem 3 attained ceiling instance `alpha_SDPI=4`.
- **§2** counterexamples C1 and C2 to earlier report Theorem 2(1), saturated boundary, non-diagonal rational orthogonal valid lower equality.
- **§3** 289-block exact rational grid + noncommuting rational orthogonal checks: corrected lower iff exact (0 fail; old condition has 28 mismatches), upper Schur iff exact, upper-edge/weighted iff exact, effective-margin equality iff exact, two-margin bound/equality exact; pointwise `q=1` and `q=4` finite witnesses; counts `lower_eq=60, upper_eq=199, weighted q<1=243, equality/upper-edge=181, two-margin=257, strict improvements=32, q>=1 finite two-margin=14`.
- **§4** fixed-`D` envelope examples (subcritical and capped), fixed-`n'=2` counterexample class to Corollary 1.2(2), two-margin sharpness sequence with exact rational eigenvalue brackets and `rho=1, alpha_D=2, W=1, T>0` certified at `N=2,5,10,25,100`.
- **§5** negative/corruption controls and explicit scope line.

**Relation to sibling lanes and inherited reports.** This is the P3 proof/breach lane for C06-L3. earlier report (E3) supplies independent exact-rational testbeds and earlier report (F1) formalizes the finite-dimensional core; both should adopt the corrected lower-equality condition (1.1) and the fixed-`n'` correction to Corollary 1.2(2). earlier report's other results (effective margin `rho`, upper equality, Theorem 3 class ceiling under `alpha_D<=a_0,W<=K_W`, and scalar attainability) are rechecked and remain valid within their stated block scope. earlier report's unfinished grid failure is explained exactly by C2 and the general proof error in the old converse.

**Scope discipline.** No statement above is a theorem for actual 4D SU(2) Wilson lattice gauge theory. Actual-Wilson `(F)`, `(W)`, `(S)`, `(B)`, uniform `lambda_min(D_block)>=lambda_0`, coarse BP, and the mass gap remain `OPEN`; finite-dimensional block witnesses are labeled `PROVED` / `COUNTEREXAMPLE` in the block model class only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
