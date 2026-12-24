# Sharp effective-range fibre margin and sharp Schur ceiling for `(W) <-> M2` (C06-L3)

## Integrator card

- **Role:** Proof/Breach 3 (P3), Campaign C06 (Fibre margin `alpha_D`, D-block spectrum, weighted M2).
- **Exact claims/labels:** Block/model-class algebra, all **PROVED**; exact counterexample families **PROVED** inside the finite-dimensional block class `0 <= T <= c0 I`; exact rational certificate **70 PASS / 0 FAIL**. Actual 4D SU(2) Wilson uniform fibre margin, `(W)`, `(S)`, `(B)`, and the mass gap remain **OPEN**; no actual-Wilson theorem or counterexample is claimed here.
- **Scope:** finite-dimensional positive blocks `T = [[A,C],[C*,D]]` on `H_c (+) H_v` with `A>0`, `D>0`, `0 <= T <= c0 I`; `B = C* A^{-1} C`, `s = lambda_max(B) = W/n'^2`, `kappa = lambda_max(D^{-1}B)`, `alpha_D = 1/lambda_min(D)`, `S_V = D - B`, `alpha_SDPI = 1/lambda_min(S_V)`. Everything below is exact block algebra/testbed; it does not instantiate actual Wilson.
- **Key constants:** effective fibre margin `rho = ||(P_R D^{-1}P_R)|_R||`, `R = range C* = range B`, with optimal `kappa <= rho * s`; Schur ceiling `sup alpha_SDPI = a0/(1 - a0 K_W/n'^2)` under `alpha_D <= a0`, `W <= K_W`, `0 <= T <= c0 I` when `a0 K_W < n'^2` (attainable), and unbounded `alpha_SDPI` when `a0 K_W >= n'^2`; exact Schur-bracket equality characterized by common bottom/top eigenvectors.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** Exact block-class theorems give the sharp effective-range fibre margin controlling `(W) => M2`, characterize equality in the Schur-threshold bracket, and prove a sharp attainable ceiling for `alpha_SDPI` from fibre-margin plus weighted-coherence bounds, with exact rational witnesses.
- **Opening exploited:** seed `(W)<->M2` sandwich, scalar sharp families S1/S2, the certified scalar Schur bracket, the decoupled-mode erratum (literal "iff `sup alpha_D < infinity`" fails when `C=0`), and the hidden-sector mechanism; the new method is Schur-complement/range-compression minimax over `R = range C*`, distinct from curvature-coupled Wilson attacks and from finite-group testbed certification.
- **Ledger item moved:** **C06-L3** from scalar/sandwich sharpness to (i) the exact optimal constant `rho` in `kappa <= (W/n'^2) rho`, (ii) the corrected uniform `(W)=>M2` criterion `sup rho < infinity` (not `sup alpha_D < infinity`), (iii) exact equality characterization of the Schur bracket beyond `D = d I`, and (iv) the sharp Schur ceiling and exact threshold `a0 K_W = n'^2`. This directly informs C06-L7/L8: fibre margin plus weighted coherence alone bounds the Schur threshold only when `a0 K_W < n'^2`, and even then the sharp ceiling is `a0/(1-a0 K_W/n'^2)`.

---

## 0. Opening -> result -> ledger status change

**Opening.** The seed chain established the exact sandwich `s/c0 <= kappa <= alpha_D s` and the Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`, with equality for scalar `D=dI`, plus the scalar blow-up `T_c`. It left open: the exact optimal constant in `W/n'^2 -> kappa` on classes where `C` may not touch all of `H_v` (hidden or decoupled fibre modes); whether the Schur-bracket equality family is only scalar; and whether uniform bounds `alpha_D <= a0` and `W <= K_W` bound `alpha_SDPI`, with the sharp constant and the exact failure regime.

**Result.** Theorems 1-3 below answer all three in the block class, with exact rational constructions in `checks.py` (`checks.log`: 70 PASS / 0 FAIL):
1. Optimal effective constant `rho` on `R = range C* = range B`: `kappa <= rho s`, sharp for fixed `D`, and `rho <= alpha_D` with equality iff `R` meets the bottom eigenspace of `D`.
2. Uniform `(W) => M2` holds on a class iff `sup rho < infinity`; the full fibre margin `sup alpha_D < infinity` is sufficient but not necessary. Explicit coupled-mode counterexample: `D = diag(1, eps)`, `C=(1/2,0)` has `alpha_D = 1/eps -> infinity` while `W=1`, `rho=1`, `kappa=1/4` stay fixed; and a coupled-bottom family has `rho=alpha_D=k^2/2 -> infinity`, `W=4/k^2 -> 0`, while `kappa=1/2` stays fixed, so no uniform `(W)=>M2` follows when `sup rho=infinity`.
3. Exact Schur-bracket equality: upper equality iff a bottom eigenvector `v` of `D` satisfies `B v = kappa lambda_min(D) v`; lower equality iff a bottom eigenvector lies in `ker B`. Explicit non-scalar upper-equality block `D=diag(1,2)`, `C=(1/2,0)` gives `alpha_D=1`, `kappa=1/4`, `alpha_SDPI=4/3=alpha_D/(1-kappa)`.
4. Sharp Schur ceiling under `alpha_D <= a0`, `W <= K_W`, `0 <= T <= c0 I` (`a0 > 1/c0`): with `q := a0 K_W / n'^2`, if `q < 1` then `sup alpha_SDPI = a0/(1-q)` attained exactly; if `q >= 1` then `alpha_SDPI` is unbounded under the same two ceilings.

**Ledger status change.** C06-L3 block-class proof/certification now includes the effective-range constant, corrected equivalence criterion, equality characterization, and sharp Schur ceiling/threshold; C06-L7's "fibre plus weighted coherence" route gets the exact sharp condition `a0 K_W < n'^2` and sharp constant. Actual-Wilson C06-L1/L2/L7/L8 inputs stay `OPEN`.

---

## 1. Definitions and elementary identities

Let `T = [[A,C],[C*,D]]` on `H_c (+) H_v` with `A>0`, `D>0`, `0 <= T <= c0 I`. Put
`B := C* A^{-1} C >= 0`, `s := lambda_max(B) = W/n'^2` (where `W := n'^2 ||C* A^{-1/2}||^2`),
`kappa := lambda_max(D^{-1} B) = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`,
`alpha_D := 1/lambda_min(D)`,
`S_V := D - B`, `alpha_SDPI := 1/lambda_min(S_V)`,
and `Pi_V` the projection onto `H_v`. For `T>0`, `S_V>0` and `kappa<1`.

**Lemma 0.1 (range identity).** `ker B = ker C`, hence `R := range B = range C*`.

*Proof.* `<f,Bf> = <f,C*A^{-1}Cf> = ||A^{-1/2} C f||^2`, so `Bf=0` iff `Cf=0` (using `B>=0` and `A^{-1}>0`). Therefore `ker B = ker C` and `range B = (ker B)^perp = (ker C)^perp = range C*`. ∎

---

## 2. Theorem 1 - optimal effective-range fibre margin `rho`

Assume `R != {0}` and set `P_R` the orthogonal projection onto `R`. Define
\[
E := (P_R D^{-1} P_R)|_R > 0,\qquad
\rho := \lambda_{\max}(E) = \left\| (P_R D^{-1} P_R)|_R \right\|
= \bigl(\lambda_{\min}\Sigma\bigr)^{-1},
\]
where `Sigma = D_{RR} - D_{R R^\perp} D_{R^\perp R^\perp}^{-1} D_{R^\perp R}` is the Schur complement of `D` on `R` (equivalently `E = Sigma^{-1}`). If `R={0}`, set `rho=0`.

**Theorem 1 (sharp effective margin).** For every admissible block,
\[
\boxed{\ \kappa \ \le\ \rho\, s = \rho\,\frac{W}{n'^2}\ }
\tag{1.1}
\]
and `rho` is the exact optimal constant for fixed `D`: for every `0<s<1/rho` there is a block with `B=s ww*`, `w` a top eigenvector of `E`, `A=I`, `C=sqrt(s) u w*` (`u` any unit vector in `H_c`) such that
\[
\kappa = \rho s = \rho\,\frac{W}{n'^2},\qquad W=n'^2 s,
\tag{1.2}
\]
with `T>=0`; for small enough `a` in `A=aI`, `C=sqrt(a s) u w*` the same is admissible in `0<=T<=c0 I` whenever `D<c0 I` (or `lambda_max(D)<c0`) and `a <= c0 - lambda_max(D)`.

Moreover:
\[
\boxed{\ \rho \le \alpha_D,\qquad
\rho = \alpha_D \iff R \cap E_{\min}(D)\neq\{0\}\ }
\tag{1.3}
\]
where `E_min(D)` is the bottom eigenspace of `D`.

*Proof.*
(i) `kappa = ||D^{-1/2} B^{1/2}||^2 = sup_{f != 0} <f,Bf>/<f,Df>`. Since `Bf = P_R B P_R f`, writing `f=w+z` with `w=P_R f in R`, `z in R^perp`, the numerator equals `<w,Bw>` and the denominator is minimized over `z` at `<w,Sigma w> = <w,E^{-1}w>` (Schur complement / block inverse identity). Therefore
\[
\kappa = \sup_{0\ne w\in R} \frac{\langle w,Bw\rangle}{\langle w,E^{-1}w\rangle}
\le \sup_{0\ne w\in R} \frac{s\|w\|^2}{\langle w,E^{-1}w\rangle}
= s\,\lambda_{\max}(E)=s\rho.
\]

(ii) Sharpness: let `Ew=rho w`, `||w||=1`. Then `w in R` and `<w,D^{-1}w> = rho`. With `B=s ww*` and `0<s<1/rho`, the Schur complement `D-B = D-sw ww* >0` (matrix determinant lemma: `det(I - s D^{-1/2} w w* D^{-1/2}) = 1 - s rho > 0`), so `T=[[I,C],[C*,D]]>=0`. Also
`kappa = sup_f s|<w,f>|^2/<f,Df> = s<w,D^{-1}w> = s rho`. The realization `C=sqrt(s) u w*` with `A=I` gives `C*A^{-1}C=s ww*` and `range C*=span w`. Replacing `I` by `aI` and `C` by `sqrt(a s) u w*` keeps `B`, gives `T>=0` because `a(d-s?)` reduces to `T = [[aI, sqrt(as) u w*],[sqrt(as) w u*, D]]` with `T<= (a+lambda_max(D)) I` on the coupled channel and `D<=lambda_max(D)I` on the orthogonal complement; hence `a <= c0-lambda_max(D)` ensures `T<=c0 I`.

(iii) Since `D^{-1} <= alpha_D I`, its compression `E <= alpha_D I_R`, so `rho <= alpha_D`. If `rho=alpha_D`, a unit top vector `w in R` satisfies `alpha_D = <w,D^{-1}w> <= alpha_D`, with equality in `alpha_D I - D^{-1} >= 0` forcing `w in E_min(D)`. Conversely `w in R cap E_min(D)`, `||w||=1`, gives `<w,D^{-1}w>=alpha_D`, so `rho>=alpha_D` and `rho=alpha_D`. ∎

**Corollary 1.2 (corrected uniform `(W) => M2` criterion).** Let `C` be any class of admissible blocks with `rho_C := sup_{T in C} rho`.
1. If `rho_C < infinity` and `W <= K_W` uniformly on `C`, then `kappa <= rho_C K_W / n'^2`: uniform `M2` holds with `K_1 = rho_C K_W`. No bound on full `alpha_D` is needed.
2. If `rho_C = infinity`, then uniform `(W) => M2` fails: one can choose blocks in `C` with `W <= K_W` bounded (or `W -> 0`) while `kappa n'^2 = W rho` is unbounded. Explicitly, choose `W_j = min(K_W, n_j'^2/(2 rho_j))` along `rho_j -> infinity`; then `W_j rho_j = min(K_W rho_j, n_j'^2/2) -> infinity` with the rank-one construction above (and small `a` for `c0` admissibility).
3. Over a class closed under arbitrary `C` with `range C*` allowed to be any line in `H_v`, `sup rho = sup alpha_D`; hence the earlier broad-class "iff `sup alpha_D<infinity`" is recovered on that full class, but it is **false** on restricted-coupling classes.

**Counterexample 1.3 (full margin is not necessary for `(W) => M2`).** Fix `n'=2`, `c0=2`, `H_c=R`, `H_v=R^2`, `A=1`, `D=diag(1,eps)`, `C=(1/2,0)` with `0<eps<3/4`. Then `B=diag(1/4,0)`, `R=span e_1`,
- `T=[[1,1/2,0],[1/2,1,0],[0,0,eps]]` is PSD and `T <= 2I`;
- `alpha_D = 1/eps -> infinity` as `eps -> 0` (full fibre margin fails);
- `rho = <e_1,D^{-1}e_1> = 1` and `s=1/4`, so `W=n'^2 s=1`, `kappa=s rho=1/4` are independent of `eps` (`M2` with `K_1 = 1` since `kappa=1/4 = 1/n'^2`).

Thus hidden/decoupled small `D` eigenvalues with `C*` orthogonal to them leave `W` and `kappa` unchanged; `alpha_D` is not necessary for `M2`. This is the exact block-algebra mechanism behind the hidden-Z2 and decoupled `C=0` witnesses. At the same time `alpha_SDPI = 1/min(3/4,eps) = 1/eps` blows up: the Schur threshold does see the full `D` spectrum, so `M2` and `(S)` genuinely separate.

**Counterexample 1.4 (when `R` does see the small mode, bounded `W` does not give `M2`).** Fix `n'=2`, `c0=2`, `H_c=R`, `H_v=R^2`, `A=1`, `D=diag(1,2/k^2)`, `C=(0,1/k)` for `k>=5`. Then `B=diag(0,1/k^2)`, `rho=alpha_D=k^2/2`, `W=4/k^2 -> 0`, yet `kappa = s rho = (1/k^2)(k^2/2)=1/2` for every `k`. All blocks satisfy `T>=0`, `T<=2I`. Hence `W -> 0` does not force `kappa -> 0` (or `kappa <= K_1/n'^2` uniformly) once `sup rho = infinity`.

*Checks:* `checks.py` §A (A2 non-aligned exact `rho=17/25 < alpha_D=1`, `kappa=153/625`; A3 hidden family `eps=10^{-1},10^{-2},10^{-3},10^{-6}`; A4 coupled-bottom `k=5,10,20`; A5 decoupled `C=0`).

---

## 3. Theorem 2 - exact Schur-bracket equality characterization

**Theorem 2.** Let `T>0`, so `kappa<1`, `lambda_min(D)=1/alpha_D`, `S_V=D-B>0`.
1. (Lower equality) `alpha_SDPI = alpha_D` iff there exists `0 != v in E_min(D)` with `Bv = 0`.
2. (Upper equality) `alpha_SDPI = alpha_D/(1-kappa)` iff there exists `0 != v in E_min(D)` with `Bv = kappa lambda_min(D) v` (equivalently, `v` lies in the bottom eigenspace of `D` and the top `kappa`-eigenspace of `D^{-1/2} B D^{-1/2}`).
3. (Strictness) If `E_min(D)` contains no such common vector, the corresponding inequality is strict.

*Proof.* Since `S_V = D-B <= D`, `alpha_SDPI >= alpha_D`. Equality holds iff `lambda_min(S_V)=lambda_min(D)`. For any unit `v in E_min(D)`, `v*S_V v = lambda_min(D) - v*Bv <= lambda_min(D)`. Since `S_V>=0`, equality of minima forces `v*S_V v = lambda_min(D)` for every such minimizer, hence `v*Bv=0`, i.e. `Bv=0` (`B>=0`). Conversely `Bv=0` gives `S_V v=Dv=lambda_min(D)v`. This proves (1).

For the upper bound, `B <= kappa D` (because `D^{-1/2} B D^{-1/2} <= kappa I`), hence `S_V >= (1-kappa)D >= (1-kappa)lambda_min(D) I`, giving `alpha_SDPI <= alpha_D/(1-kappa)`. Equality holds iff `lambda_min(S_V)=(1-kappa)lambda_min(D)`. A unit minimizer `v` of `S_V` must then saturate both inequalities: `v in E_min(D)` and `v*Bv = kappa lambda_min(D)`, i.e. `Bv=kappa lambda_min(D)v`. Conversely such `v` gives `S_V v=(1-kappa)lambda_min(D)v` and equality. This proves (2)-(3). ∎

**Consequences.**
- Equality at the upper edge is **not** limited to `D=dI`. Non-scalar example: `D=diag(1,2)`, `A=1`, `C=(1/2,0)`, `c0=4`. Then `B=diag(1/4,0)`, `alpha_D=1`, `kappa=1/4`, `S_V=diag(3/4,2)`, so `alpha_SDPI=4/3=alpha_D/(1-kappa)`; the common vector is `v=e_1` (bottom of `D`, eigenvector of `D^{-1/2}BD^{-1/2}` with top eigenvalue `1/4`).
- Lower equality can hold with `B != 0`: `D=diag(1,2)`, `A=1`, `C=(0,1/2)`, `c0=4` gives `B=diag(0,1/4)`, `alpha_D=1`, `kappa=1/8`, `S_V=diag(1,7/4)`, `alpha_SDPI=1=alpha_D`, while the upper bound `alpha_D/(1-kappa)=8/7` is strict; here `B e_1=0`.
- Mixed case strictness: `D=diag(1,2)`, `A=1`, `C=(3/17,4/17)`, `c0=4` gives `s=25/289`, `rho=17/25`, `kappa=17/289`, `alpha_D=1`. The Schur complement certificate `M:=kappa D - B >=0` has `e_1^T M e_1 = 8/289 >0`, so `e_1` is not in `ker M`; since `E_min(D)=span e_1`, the upper equality condition fails and `alpha_SDPI > 1/(1-kappa)` strictly (and the naive bound `s alpha_D=25/289` is also strict).

*Checks:* `checks.py` §B (B1-B3 exact rational spectra/certificates; B4 deterministic 31-block rational scalar grid verifying the bracket and ceiling chain).

---

## 4. Theorem 3 - sharp Schur ceiling from fibre margin plus weighted coherence

**Theorem 3.** Assume `0 <= T <= c0 I`, `alpha_D <= a0`, `W <= K_W` with `a0 > 1/c0` (nondegenerate range; at the boundary `a0=1/c0`, `D=c0 I` and `T<=c0 I` force `C=0`, so `W=0`, `alpha_SDPI=alpha_D=c0`). Put
\[
q := \frac{a_0 K_W}{n'^2}.
\]
1. **Subcritical case `q<1`:** then `kappa <= alpha_D W/n'^2 <= q <1` and
   \[
   \boxed{\ \sup \alpha_{\rm SDPI} = \frac{a_0}{1-q}
   = \frac{a_0}{1-a_0 K_W/n'^2}\ }
   \tag{3.1}
   \]
   over all admissible blocks with `alpha_D <= a0` and `W <= K_W`. The ceiling is **attained exactly**: choose `d=1/a0`, `s=K_W/n'^2` (`s<d` because `q<1`), `D=d I`, `B=s e_1 e_1*`, `A=aI`, `C=sqrt(as) u e_1*` with `u` unit in `H_c` and `0<a<=c0-d`. Then `alpha_D=a0`, `W=K_W`, `kappa=q`, `lambda_min(S_V)=d-s=(1-q)/a0`, hence `alpha_SDPI=a0/(1-q)`.
2. **Critical/supercritical case `q>=1`:** `alpha_SDPI` is **unbounded** under `alpha_D<=a0` and `W<=K_W`. For any `0<eps<d=1/a0`, set `s=d-eps`, `D=d I`, `B=s e_1e_1*`, `A=aI`, `C=sqrt(as)u e_1*` with `0<a<=c0-d`. Then `alpha_D=a0`, `W=n'^2(d-eps)<n'^2 d<=K_W` (strict; at `q=1`, `K_W=n'^2/a0=n'^2 d`), `kappa=s/d<1`, and `lambda_min(S_V)=eps`, so `alpha_SDPI=1/eps->infinity`. The realizations are admissible: `T>=0` since `a(d-s)=a eps>0`, and `lambda_max(T)<=a+d<=c0` since a `2x2` PSD matrix has spectral radius at most its trace.
3. **Sharpness of the threshold:** the sufficient condition `alpha_D W/n'^2<1` in the earlier weighted bracket cannot be relaxed to a uniform condition on `(alpha_D,W)` alone: the exact uniform condition is `a0 K_W < n'^2`. Already at `a0 K_W = n'^2`, finite fibre-margin and weighted-coherence constants do not yield any Schur margin.

**Proof.** By Theorem 2 bracket and `kappa <= alpha_D W/n'^2` (from `s=W/n'^2`, `kappa<=alpha_D s`):
\[
\alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\kappa}
\le \frac{a_0}{1-a_0 K_W/n'^2}
\]
for `q<1`. The constructions verify attainability and failure as stated; exact rational values are certified in `checks.py` §C. ∎

**Certified exact instances.**
- `n'=2`, `c0=4`, `a0=2`, `K_W=1` (`q=1/2`): `a=1/4`, `c=1/4`, `d=1/2` gives `alpha_D=2`, `W=1`, `kappa=1/2`, `alpha_SDPI=4=a0/(1-q)`.
- `n'=4`, `c0=4`, `a0=2`, `K_W=4` (`q=1/2`): same block gives `W=4`, `alpha_SDPI=4`.
- `n'=2`, `c0=4`, `a0=3`, `K_W=1` (`q=3/4`): `a=4/9`, `c=1/3`, `d=1/3` gives `alpha_D=3`, `W=1`, `kappa=3/4`, `alpha_SDPI=12=a0/(1-q)`.
- Threshold `q=1`: `n'=2`, `c0=4`, `a0=2`, `K_W=2`, `d=1/2`, `s=1/2-eps`, `a=1/(4s)`, `c=1/2` gives `alpha_D=2`, `W=4(d-eps)<2`, `alpha_SDPI=1/eps=10,100,1000` for `eps=10^{-1},10^{-2},10^{-3}`. For `q>1` (`K_W=3`) the same blocks have `W<2<3` and still `alpha_SDPI=10,100,1000`. All satisfy `T>=0` and `T<=4I`.

**Consumer implication (C06-L7/L8).** In the mass-gap routeI consumer, `(F)` (`alpha_D<=a0`) and `(W)` (`W<=K_W`) imply a finite Schur ceiling only under `a0 K_W<n'^2`, with sharp value `a0/(1-a0 K_W/n'^2)`; they never imply a uniform `(S)` margin `alpha_SDPI<=u-m` when `a0 K_W>=n'^2`. Since along any fixed-aspect tower `n'->infinity`, `q->0` and the sharp ceiling tends to `a0`; the separate coarse/Schur hypothesis `(S)` remains indispensable at finite `n'` and whenever `a0 K_W>=n'^2`. Actual-Wilson values of `a0` and `K_W` remain `OPEN`.

---

## 5. Exact rational certificate and reproducibility

`checks.py` uses only Python 3 stdlib `fractions.Fraction`; no floating point, no randomness. It verifies:
- **§0** exact determinant/PSD helpers (all principal minors nonnegative) on sanity matrices.
- **§A** Theorem 1/counterexamples: non-aligned rank-one block (`rho=17/25`, `kappa=153/625`), hidden-mode family (`eps` down to `10^{-6}`), coupled-bottom family (`k=5,10,20`), decoupled `C=0`.
- **§B** Theorem 2 examples (upper equality with non-scalar `D`, lower equality with `B!=0`, mixed strict case) and a 31-block deterministic rational scalar grid.
- **§C** Theorem 3 exact attainments (`q=1/2` at `n'=2` and `n'=4`, `q=3/4`), unbounded threshold sequences at `q=1` and `q=3/2`, and the boundary flag.
- **§D** scope checks (no actual-Wilson claim; no floating point).

Result: `python3 checks.py > checks.log` -> **70 PASS / 0 FAIL**, exit 0. `checks.log` is the committed log.

**Relation to seed and sibling lanes.** This is the P3 block-algebra proof lane for C06-L3, independent of and complementary to E3 testbed certification and to actual-Wilson proof lanes on C06-L1/L2. The effective-range condition explains the decoupled-mode erratum and the hidden-Z2 mechanism at the block level; the sharp Schur ceiling supplies the exact boundary for the C06-L7 consumer.

**Scope discipline.** No statement above is a theorem for actual 4D SU(2) Wilson lattice gauge theory. Actual-Wilson `(F)`, `(W)`, `(S)`, `(B)`, coarse BP, and the mass gap remain `OPEN`; finite-dimensional block witnesses are labeled `PROVED`/model-class only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
