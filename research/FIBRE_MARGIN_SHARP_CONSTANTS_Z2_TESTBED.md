# earlier report - Campaign C06 E3: exact-rational certificates for (W)<->M2 sharp constants, Schur threshold vs fibre margin, and a 1D Z2 finite-group block testbed

## Integrator card

- **Slot/role:** earlier report, Campaign C06 (Fibre margin alpha_D, D-block spectrum, and weighted M2), Computation/Certification 3 (E3).
- **Ledger item moved:** **C06-L3** - Exact `(W) <-> M2` fibre-factor equivalence and sharp constants; Schur threshold vs fibre margin. Independent E3 certification + sharp-constant refinement + finite-group testbed; overlaps proof lanes earlier report/earlier report only as independent exact certificate/testbed (no priority claim on their proof write-up).
- **Exact claims/labels:**
  1. **`PROVED` (finite-dimensional block algebra; exact rational certificate): sandwich edge sharpness and admissibility.** For `T=[[A,C],[C*,D]]` with `A>0`, `D>0`, `0<=T<=c0 I`, put `B=C*A^{-1}C>=0`, `s=lambda_max(B)=W/n'^2`, `kappa=lambda_max(D^{-1}B)`, `alpha_D=1/lambda_min(D)`. Then `s/c0 <= kappa <= alpha_D s`. The upper edge is attained in the admissible class: by S1 (`A=1,C=1/n',D=1/n'^2`, `W=1`, `kappa=1`, `alpha_D=n'^2`) when `c0>=1+1/n'^2` (and by the positive family `T_c` below at `c0=2`). The `c0=1` S1 instance has `lambda_max(T)=1+1/n'^2>1` and is **not** admissible in `0<=T<=c0 I`; every legal cube-Dirichlet torus (`L>n`, `n'=2n`, `c0=(L/n)^4`) has `c0>1+1/n'^2`, so S1 is admissible there. The lower edge is **strict for every finite nonzero admissible block with `W>0`**: `T<=c0 I` forces `C` to annihilate the top `c0`-eigenspace of `D`, so `lambda_max(D|_{range C*})=:d_*<c0` and `kappa>=s/d_*>s/c0`; `c0` is the sharp infimum, approached by exact rational `T_delta` (`kappa/(s/c0)=c0/(c0-delta)->1`). S2 (`A=1,C=1,D=n'^2`) is non-realizable once `n'^2>c0`.
  2. **`PROVED` (same; exact rational certificate): sharp Schur-threshold-vs-fibre bracket.** With `S_V=D-B`, `alpha_SDPI=1/lambda_min(S_V)`, and `kappa=lambda_max(D^{-1}B)<1` for `T>0`: `B<=kappa D`, hence `S_V>=(1-kappa)D` and
     `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`.
     The exact admissible-shift threshold is `t*=lambda_min(S_V)` (`T-t Pi_V>=0 iff t<=t*`), so `C_A^{min}=1/t*=alpha_SDPI`. The upper bound is **attained exactly** whenever `D` is a scalar multiple of identity (certified for the scalar `T_c=[[1,c],[c,1]]` family and multi-channel scalar `A=aI,D=dI` trials): `kappa=c^2`, `alpha_D=1`, `alpha_SDPI=1/(1-c^2)`. **Fibre margin alone does not bound the Schur threshold:** as `c->1`, `alpha_D=1` stays fixed while `alpha_SDPI=1/(1-c^2)->infinity` (`100/19, 10000/199, 1000000/1999` at `c=9/10,99/100,999/1000`). With weighted coherence, if `alpha_D W/n'^2<1` then `alpha_SDPI<=alpha_D/(1-alpha_D W/n'^2)`, sharp on `T_c` (`alpha_D W/n'^2=c^2=kappa`); S1 saturates `alpha_D W/n'^2=1` with `alpha_SDPI=infinity`.
  3. **Exact certified finite-group testbed (model-class computation, not Wilson).** 1D `Z2` block-map torus `M=4`, `n'=2`, `c0=M/n'=2`: 4 fine `Z2` spins uniform, two coarse blocks of 2, `Q=E[.|block sums]`, `P'_x` conditions on the exterior of `V_x={x,x+1}`, `T=n'^{-1} sum_x(I-P'_x)`. Exact rational operator dictionary on `H_c0 (+) H_v` (`dim 8+7`): spectra `A={1^2,(3/2)^2,7/4,2^3}`, `D_block={1^2,3/2,7/4,2^3}`, `B={0^6,1/28}`, `S_V={1^2,3/2,12/7,2^3}`, `D^{-1}B={0^6,1/49}`. Invariants `alpha_D=1`, `alpha_SDPI=1`, `W=1/7`, `kappa=1/49`; sandwich `1/56 < 1/49 < 1/28` (both strict); Schur bracket `1=1<=49/48`; `kappa D-B` PSD singular; lower Schur equality holds with `C!=0` because `B` sits in the `7/4` eigenspace; the dim-3 top `c0=2` eigenspace is annihilated by `C`, realizing the strict lower-edge mechanism in a genuine block operator.
  4. **Scope:** Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda0`, `(W)`, `M2`, SDPI margin, and mass gap remain **`OPEN`**. No toy/finite-group/block-class result is presented as actual Wilson. Inherited wording/scope flags: S1 `c0=1` admissibility slip; S1/S2 "equality at every step" needs the `c0` vs `tau=lambda_max(D)` distinction; S2 non-realizability.
- **Constants (certified in `checks.py` -> `checks.log`):** `123 PASS / 0 FAIL`, exit 0; pure Python 3 stdlib (`fractions.Fraction`, fixed-seed `random`); deterministic. Key exact values: S1 eigen `{0, 1+1/n'^2}`; `T_c` values `alpha_SDPI=1/(1-c^2)`; `T_delta` `kappa/lower=c0/(c0-delta)`; Z2 testbed `kappa=1/49`, `W=1/7`, `S_V` replacement `7/4 -> 12/7`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}`.
- **One-line public summary:** Exact-rational certification of sharp constants and edge admissibility for the `(W)<->M2` fibre sandwich, the sharp two-sided Schur-threshold-vs-fibre-margin bound with an unbounded-gap family, and a fully rational 1D Z2 finite-group block testbed.
- **Opening exploited:** earlier report Thm 2.1/Cor 2.2 exact sandwich and Schur dictionary (`S_V=D-C*A^{-1}C`, `alpha_SDPI>=alpha_D`), S1/S2 sharp families; earlier report fibre audit; earlier report exact-rational certificate/scope discipline.
- **Ledger item moved:** C06-L3 moves from seed-level algebra with unexamined edge admissibility/attainability and open Schur-vs-fibre sharpness to a certified exact computation: upper edge attained iff `c0>=1+1/n'^2` (S1), lower edge strict/unattained but sharp supremum `c0`, exact bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` with exact equality family and unbounded-gap counterexample, plus rational finite-group testbed. Actual-Wilson targets untouched/`OPEN`.

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** The C06 seed earlier report proved the exact block sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2` (`c0=(L/n)^4=(M/n')^4`) and the Schur inequality `alpha_SDPI=1/lambda_min(S_V)>=alpha_D`, with scalar S1/S2 sharpness witnesses. It did not resolve: (i) whether each edge is attained inside the actual admissible class `0<=T<=c0 I` (S1 at `c0=1` violates `T<=c0 I`); (ii) whether the lower-edge constant `c0` is sharp/attained; (iii) the exact quantitative relation between the exact Schur threshold `alpha_SDPI` and fibre margin `alpha_D`.

**Result.** `checks.py` certifies, in exact rational arithmetic (`Fraction` only), the two sandwich edge theorems and the sharp two-sided bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`, the exact admissible-shift threshold `C_A^{min}=alpha_SDPI`, sharp equality family `T_c`, the unbounded-gap fibre-only counterexample family, and the admissibility repair of S1/S2. It also builds and exactly solves a 1D `Z2` finite-group block-map torus (`M=4`, `n'=2`) whose `A`, `D_block`, `B`, `S_V`, `D^{-1}B` have fully rational spectra, verifying all inequalities and the strict lower-edge mechanism on a real block operator.

**Ledger status change.** C06-L3 exact algebra/attainability is now certified with exact rational checks (`PROVED` block-class algebra plus model-class exact computation); the actual-Wilson fibre-margin target stays `OPEN`.

---

## 1. Definitions and exact theorems certified

Let `T = [[A,C],[C*,D]]` on `H_c (+) H_v` with `A>0`, `D>0`, and `0<=T<=c0 I`; set
`B := C* A^{-1} C >= 0`, `s := lambda_max(B) = W/n'^2`, `kappa := lambda_max(D^{-1}B)`, `alpha_D := 1/lambda_min(D)`, `S_V := D - B`, `alpha_SDPI := 1/lambda_min(S_V)`, and let `Pi_V` be the projection onto `H_v`. For any positive block `T>0`, `S_V>0` and `kappa<1`.

**Theorem 1 (sandwich with edge attainability; certified).**
1. (Sandwich) `s/c0 <= kappa <= alpha_D s`, equivalently `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`.
   Proof: `B` is PSD and `(1/c0)I <= D^{-1} <= alpha_D I`; generalized Rayleigh quotients give `lambda_max(D^{-1}B)` between `(1/c0)lambda_max(B)` and `alpha_D lambda_max(B)`.
2. (Upper edge) S1 `A=1,C=1/n',D=1/n'^2` has char. poly `lambda(lambda-(1+1/n'^2))`, `W=1`, `kappa=1`, `alpha_D=n'^2` and attains `kappa=alpha_D W/n'^2` iff `c0>=1+1/n'^2`. At `c0=1` it is not in `0<=T<=c0 I` (`lambda_max(T)=1+1/n'^2>1`), but every legal cube-Dirichlet torus `L>n`, `n'=2n` satisfies `c0=(L/n)^4 >= (1+1/n)^4 > 1+1/n'^2`; hence S1 is admissible at every legal torus. The positive family `T_c=[[1,c],[c,1]]` (`0<c<1`, `c0=2`) also attains the upper edge exactly with `kappa=c^2=alpha_D W/n'^2`.
3. (Lower edge strict; sharp infimum `c0`) If `T<=c0 I` and `Dv=c0v`, PSD of `c0 I-T=[[c0I-A,-C],[-C*,c0I-D]]` forces `Cv=0` (Schur/range condition). Hence `range(B) perpendicular to` the top `c0`-eigenspace of `D`, so `d_*:=lambda_max(D|_{range B})<c0` unless `B=0`. For every finite admissible block with `B!=0`, `kappa>=s/d_*>s/c0` (strict). The constant `c0` is the sharp infimum: for `c0=2`, `A=1`, `C=[eps,0]`, `D=diag(c0-delta,1/2)`, `delta=2 eps^2`, one has `0<T<=c0 I`, `s=eps^2`, `kappa=eps^2/(c0-delta)`, and `kappa/(s/c0)=c0/(c0-delta)->1` as `eps->0` (certified `eps=10^{-1},10^{-2},10^{-3}`); `d_*=c0-delta`.
4. (S2 non-realizability) For `A=1,C=1,D=n'^2`, `D<=c0` fails once `n'^2>c0` (certified `n'=8,c0=16`: `c0I-T` not PSD).

**Theorem 2 (sharp Schur threshold vs fibre margin; certified).**
1. (Two-sided bracket) For `T>0`: `B<=kappa D`, hence `S_V=D-B>=(1-kappa)D` and
   `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`.
   Proof: `D^{-1/2}BD^{-1/2}` is PSD with top eigenvalue `kappa`, so `D^{-1/2}BD^{-1/2}<=kappa I`; multiplying by `D^{1/2}` gives `B<=kappa D`; `S_V<=D` gives the lower bound; `(1-kappa)D<=S_V` gives `lambda_min(S_V)>=(1-kappa)lambda_min(D)`.
2. (Exact threshold) `T-t Pi_V=[[A,C],[C*,D-tI]]>=0` iff `S_V-tI>=0` iff `t<=lambda_min(S_V)`. Hence `C_A^{min}=1/lambda_min(S_V)=alpha_SDPI` (and `C_A^{min}>=alpha_D`, strict whenever `B` lowers the bottom eigenspace).
3. (Exact equality) If `D=dI`, then `lambda_min(S_V)=d-lambda_max(B)=d(1-kappa)` and `alpha_SDPI=alpha_D/(1-kappa)` exactly. Certified for `T_c=[[1,c],[c,1]]` (`c0=2`, `c in {0,1/2,2/3,3/4,9/10,99/100,999/1000}`): `S_V=1-c^2`, `kappa=c^2`, `alpha_D=1`, `alpha_SDPI=1/(1-c^2)=alpha_D/(1-kappa)`; and for 38 valid deterministic random multi-channel blocks with `A=aI`, `D=dI`.
4. (Fibre-only failure; sharp blow-up) On `T_c`, `alpha_D=1` is constant while `alpha_SDPI=1/(1-c^2)` takes `100/19 < 10000/199 < 1000000/1999` for `c=9/10,99/100,999/1000`, hence is unbounded. Fibre margin alone gives no bound on the Schur threshold; additionally the M2/kappa or `(W)` control is required.
5. (Via weighted coherence) Since `kappa<=alpha_D W/n'^2`, if `q:=alpha_D W/n'^2<1` then `alpha_SDPI<=alpha_D/(1-q)`. This is an equality on `T_c` (`q=c^2=kappa`); S1 has `q=1`, `alpha_SDPI=infinity`. For random non-scalar `D` (`60/60` valid deterministic trials), exact PSD certificates of `kappa_up D-B` with `kappa_up=tr(D^{-1}B)>=kappa` and `S_V-(1-kappa_up)D` certify the bracket without floating point.

**Theorem 3 (exact 1D Z2 finite-group testbed; certified computation).** On `M=4` fine `Z2` spins with two length-2 blocks, `n'=2`, `c0=M/n'=2`, `Q=E[.|block sums]`, `P'_x=E[.|exterior of {x,x+1}]`, `T=n'^{-1}sum_x(I-P'_x)`, the exact rational operator decomposition on `H_c0 (+) H_v` (`dim 8+7`) is certificate-verified:
`spec(A)={1^2,(3/2)^2,7/4,2^3}`, `spec(D_block)={1^2,3/2,7/4,2^3}`, `spec(B)={0^6,1/28}`, `spec(S_V)={1^2,3/2,12/7,2^3}`, `spec(D^{-1}B)={0^6,1/49}`. Thus `alpha_D=1`, `alpha_SDPI=1`, `W=1/7`, `kappa=1/49`, sandwich `1/56<1/49<1/28`, Schur bracket `1=1<=49/48`, `kappa D-B` PSD singular, and the top `c0=2` eigenspace (`dim 3`) is killed by `C`; `range(B)` sits in the `7/4` eigenspace, so `kappa=(1/28)/(7/4)=1/49` and the lower sandwich edge is strict for a genuine finite-group block operator.

---

## 2. Certified checks summary (`checks.py` -> `checks.log`: 123 PASS / 0 FAIL)

- **A1 (S1, 4 `n'` values + 4 legal tori):** spectrum `{0,1+1/n'^2}`, PSD at `c0=1+1/n'^2`, non-admissibility at `c0=1`, upper-edge equality `kappa=alpha_D W/n'^2`, lower strict `1/(c0 n'^2)<1`, `S_V=0`, legal-torus `c0` identities and `c0>=1+1/n'^2`.
- **A2 (lower-edge family, 3 `eps`):** exact PSD of `T` and `c0 I-T`; strict lower gaps `1/198>1/200`, `1/19998>1/20000`, `1/1999998>1/2000000`; ratio `100/99, 10000/9999, 1000000/999999`; effective `d_*=c0-delta`.
- **A3 (top-eigenvalue lemma):** `C=[1,0]` with `D=diag(c0,1)` violates `c0I-T` PSD; `C=[0,1/2]` is admissible and has `kappa/(W/n'^2)=1=lambda_max(D|_{range C*})<c0=2`.
- **B1 (`T_c`, 7 `c` values):** PSD/contraction; exact bracket equality; `B=kappa D`; exact Schur threshold `t*=1-c^2` (`T-t*Pi_V` PSD, `t*+1/10` not PSD); upper sandwich equality; fibre-only W-bound equality; exact blow-up values.
- **B2 (multi-channel scalar `A=aI,D=dI`):** exact `alpha_SDPI=alpha_D/(1-kappa)` on 38 valid deterministic trials (of 40; 2 skipped as non-positive).
- **B3 (random non-scalar `D`, 2x2 blocks):** 60/60 valid deterministic trials pass exact PSD certificates `B>=0`, `kappa_up D-B>=0`, `S_V>0`, and `S_V-(1-kappa_up)D>=0`.
- **C1-C5 (1D Z2 testbed):** `Q` orthogonal projection; `T` symmetric, `T1=0`, PSD, `c0 I-T` PSD; `rank(T)=15`; dims `H_c0=8`, `H_v=7`; Gram/operator dictionary exact; all five rational spectra certified by exact nullities + trace; quadratic-form identity `G_v B=B_{cv}^T B_{cc}^{-1}B_{cv}`; exact sandwich/Schur certificates; top-eigenspace annihilation and `D`-eigenvector check.
- **D1-D2 (scope flags):** S2 non-realizability (`n'=8,c0=16`); S1 `c0=1` flag recorded; explicit scope lines stating no actual 4D SU(2) Wilson claim.

Reproduce: `cd the working archive report && python3 checks.py > checks.log` (pure stdlib, deterministic, exits 0 iff all pass).

---

## 3. Relation to seed and sibling lanes

- **earlier report/453 seed algebra.** The sandwich and Schur dictionary are re-derived from scratch; S1 upper-edge admissibility is repaired to `c0>=1+1/n'^2` (automatic on legal cube tori), S2 non-realizability is confirmed, and the previously unstated lower-edge strictness/sharp infimum is certified. Note the chain with `tau=lambda_max(D)` (`W/tau <= n'^2 kappa <= alpha_D W <= alpha W`) has equality for S1 at `tau=1/n'^2`, while the `c0` lower-edge chain is strict; the two chains must not be conflated.
- **earlier report/earlier report (C06-L3 proof lanes).** Parallel proof write-ups target the same C06-L3 theorem; this slot is the independent E3 exact-rational computation and finite-group testbed, with the explicit admissibility repair, equality family, and rational toy block operator. No priority claim on their proof text.
- **earlier report/118 (F1/F2).** Their Lean/Fraction and clean-rerun lanes certify seed constants/product-Gaussian/Z2 tables; this slot adds the edge-attainability theorems, sharp Schur bracket, and 1D Z2 block-map realization.
- **Scope.** No actual 4D SU(2) Wilson theorem is claimed. The 1D Z2 model is a finite classical spin/block-map testbed, not a gauge Gibbs measure; S1/S2/`T_c`/`T_delta` are exact finite-dimensional block-family witnesses in the cube-Dirichlet block class.

---

## 4. Exact OPEN items

1. Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda0>0`, `(W)<=K_W`, `M2`, `alpha_SDPI<=u-m`, relative coarse excess, and the mass gap remain `OPEN`.
2. Whether the exact Schur-bracket equality characterization extends beyond `D=dI` to a full if-and-only-if statement is not needed for the certified inequalities and is left as a clean algebraic exercise; the scalar/multi-channel equality family and fibre-only counterexample are certified.
3. Whether any finite-group block-map toy in dimension >=2 realizes strict `alpha_SDPI>alpha_D` with `C` coupling to the bottom eigenspace is left for a future E3 testbed; the abstract `T_c` family already realizes unbounded strict gap with exact constants.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
