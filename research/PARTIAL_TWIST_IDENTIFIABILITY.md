# Partial-twist identifiability, heterogeneous twist-budget LP, and neutral spectral input

## Integrator card

- **Exact claims/labels:** (1) Partial-twist identifiability dichotomy for finite-`N` centre-graded transfer data (`PROVED`, exact finite algebra): for every nonempty subset `S` of the seven twists, `dim ker T_S = 7-|S|`; for proper `S`, `dim(ker T_S ∩ {flux-preserving}) = 6-|S|`. Hence `|S|<=5` leaves a flux-preserving mixed-sign kernel direction (dominant nonzero flux sector can flip with identical measured twists, `z`, and `X`), while `|S|=6` has **zero** flux-preserving kernel: six twists + flux weight `p_flux` (equivalently six twists + `(z,X)`) determine all sector weights and the seventh twist. **Erratum:** the inherited assertion that every proper spanning subset (including `|S|=6`) admits a flux-preserving ambiguity direction is false at `|S|=6`; its kernel is one-dimensional and flux-changing. Shape-orbit version (`PROVED`): cubic `S_3` has `N=3` twist/flux orbits, tetragonal `S_2` `N=5`, scalene `N=7`; `N-1` orbit twists + `p_flux` determine all orbit weights, `<=N-2` orbit twists cannot determine the dominant nonzero flux orbit even with `p_flux` fixed. (2) Heterogeneous twist-budget LP (`PROVED`, exact rational LP dual): for arbitrary nonnegative defects `d_k<=eps_k`, `max p_flux = min_{y in D_S} sum_k eps_k y_k`; all extreme dual vertices certified: counts `1,4,5,13,31,64` for basis/line-4/cap-4/5-set/6-set/all-7; uniform specialization recovers `K_S=(3/2,5/4,1,1,1,7/8)` and the sharp threshold `sum eps_k y_k <= (delta-A)/(1+delta)` with `z<=A` implies `X<=c`. (3) Neutral spectral invariance (`PROVED`): neutral spectral data enter only through trace `z`; tensoring with any neutral block multiplies `Z,Z_0` by its trace and leaves all twists unchanged. (4) Cubic order blindness (`COUNTEREXAMPLE` in positive centre-graded kernel class, not actual Wilson): strictly positive cubic kernels under `X<c` can make weight-2 or weight-3 dominate weight-1, so no algebraic shortest-cycle/weight-1 gap ordering theorem follows from positivity alone.
- **Scope:** finite-`N` centre-graded transfer algebra and strictly positive centre-graded convolution-kernel witnesses. No actual 4D SU(2) Wilson principal-box value, continuum limit, or mass-gap statement is claimed; actual Wilson values remain `OPEN`.
- **Exact constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `P=delta/(1+delta)=1.2206286222...e-4`; thresholds `r_1c=0.999918624758518`, `r_23=0.999902349710222`, `r_13=0.999877937137777`, `r_all=0.999860499586031`; witness probabilities and kernels exact rationals in `checks.log`.
- **Files:** `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer linear algebra, 80-digit `Decimal` thresholds), `checks.log` (`SUMMARY: PASS=52 FAIL=0`).
- **One-line public summary:** Exact partial-twist identifiability classification (with a six-twist erratum), sharp heterogeneous twist-ratio LP budgets, neutral-trace reduction, and positive-kernel order-blindness witnesses.
- **Opening exploited:** prior-wave shape-resolved flux/twist LP theorem and its partial-twist non-identifiability proposition, anisotropic twist-budget audit, tetragonal orbit dictionary, and certified LP/dual rerun.
- **Ledger item moved:** Campaign 4 item L4, "Twisted-ratio constraints with z/A/neutral spectral input; partial-twist blindness and sharp witnesses": status `OPEN -> PROVED (finite algebra + positive-kernel witnesses)` with an explicit inherited-statement erratum at `|S|=6`; feeds L1/L3 consumers and L2 order obstruction.

---

## 1. Setup and exact identities

For a finite-`N` transfer datum with centre group `K=Z_2^3`, nonzero flux sectors `e in {1,...,7}`, sector traces `Z_e>=0`, `Z=sum_e Z_e`, `p_e=Z_e/Z`, neutral trace `z=Z_0-1`, flux weight `p_flux=1-p_0`, and twists `r_k=sum_e (-1)^{k.e} p_e`, put `d_k:=1-r_k=2 sum_{e:k.e=1} p_e`. Walsh inversion gives

`p_e = (1/8) sum_k chi_e(k) r_k`, `p_flux = (1/8) sum_{k!=0} d_k`, `X=log Z=log(1+z)-log p_0=log(1+z)+log(1/(1-p_flux))`.

The exact passing criterion is `X<=c` iff `(1+z)/(1-p_flux)<=1+delta`. In particular, for any `A in [0,delta)`, `z<=A` and `p_flux<=P_A:=(delta-A)/(1+delta)` imply `Z <= (1+A)/(1-P_A)=1+delta`, hence `X<=c`; equality at `z=A`, `p_flux=P_A` is sharp in the positive centre-graded class. Constants `c, delta, P` were rechecked from the exact definitions (`r_min`, `r_c`, `r_all`, `r_1c`, `r_23`, `r_13`, `r_all` reproduce the inherited 15-digit values).

## 2. Partial-twist identifiability and the six-twist erratum

Let `p` be a probability vector on `Z_2^3`; perturb `p -> p+eta` with `sum_e eta_e=0`. The twist variation is `delta d_k = 2 sum_{e:k.e=1} eta_e` (equivalently `delta r_k=-delta d_k`). Define the `7 x |S|` incidence system `T_S eta=(sum_{e:k.e=1} eta_e)_{k in S}` on the seven coordinates `eta_e, e!=0`.

**Theorem 1 (`PROVED`, exact rational linear algebra).** The seven incidence vectors `f_k=(1_{k.e=1})_{e=1..7}` are linearly independent. Hence for every nonempty `S` of size `s=|S|`:

1. `dim ker T_S = 7-s`; `dim ker T_S^flux := dim{eta in ker T_S : sum_{e!=0} eta_e=0} = 6-s` for `s<=6`, and `0` for `s=7`.
2. If `s<=5`, `ker T_S^flux` contains a vector with both positive and negative nonzero coordinates. Thus for any strictly positive base `p` with `p_0>1/2`, small `p_+ = p + t eta`, `p_- = p - t eta` yield strictly positive convolution kernels with identical twists on `S`, identical `p_flux`, identical `z` and `X`, but reversed ordering of two nonzero sectors. For `S={1,...,5}`, `eta=(1,0,-1,0,-1,0,1)`.
3. If `s=6`, `ker T_S^flux={0}`: the one-dimensional `ker T_S` is generated by a vector with **nonzero** flux sum (`sum_e eta_e != 0`). Therefore **six twists alone are rank 6 and leave a one-parameter family changing `p_flux` and `X`**, while **six twists together with `p_flux` are rank 7 and determine every sector weight and the missing seventh twist exactly**. Equivalently, six twists plus `(z,X)` determine all sectors (since `p_0=(1+z)/e^X`), whereas six twists plus `z` alone still leave `X` undetermined.
4. If `s=7`, `T_S` is invertible (rank 7): all seven twists determine the entire sector distribution.

**Erratum to the inherited partial-twist proposition.** The prior-wave claim "for any proper spanning `S` with `|S|<7` there is a nonzero kernel direction `eta` with `sum_{e!=0} eta_e=0`, giving identical `p_flux` and `X`" is correct for `|S|<=5` but **false for `|S|=6`**. For `S={1,2,3,4,5,6}`, `ker T_S = span{(1,1,-1,1,-1,-1,1)}`, whose flux sum is `+1`; `dim ker T_S^flux=0`. The corrected statement is the `|S|<=5` / `|S|=6` split in Theorem 1(2)-(3).

**Explicit witnesses (`PROVED` in positive centre-graded convolution-kernel class, not actual Wilson).**
- *Five-twist order flip with identical `z,X` and `X<=c`.* Take `S={1,...,5}`, `eta=(1,0,-1,0,-1,0,1)`, base nonzero probabilities `q=1.5e-5`, perturbation `t=5e-6`. Then `p_+` and `p_-` have all eight probabilities nonnegative (`p_0=199979/200000`), identical twists on `S`, identical `p_flux=1.05e-4`, `z=0`, `X=log(200000/199979)=1.05006e-4<c`, but sector `1` vs sector `3` probabilities are `(2e-5,1e-5)` versus `(1e-5,2e-5)`. The associated row-stochastic convolution kernels `k(z)=(1/(8p_0)) sum_e p_e chi_e(z)` are strictly positive (minimum entry `49993/399958>0.1249`). Since `p_flux<P`, both pass the exact `X<=c` region.
- *Six-twist undetermined `X` with one pass and one fail.* Take `S={1,...,6}`, `eta=(1,1,-1,1,-1,-1,1)` (sum `+1`), `q=173/10^7`, `t=1.3e-5`. Both `p_±` have nonnegative probabilities (minimum nonzero `4.3e-6`), strictly positive kernels, identical `z=0`, and identical twists on all six measured twists. But `p_flux^+=1.341e-4>P` gives `Z^+=1.0001341>1+delta` (`X>c`), while `p_flux^-=1.081e-4<P` gives `Z^-=1.0001081<1+delta` (`X<=c`). Thus even a pass/fail verdict cannot be certified from six twists and the neutral trace alone; six twists + `p_flux` (or `(z,X)`) reconstructs all sectors and the missing twist exactly (exact rational solve in `checks.py`).

**Shape-orbit version (`PROVED`).** For rectangular spatial tori with residual symmetry `H`, the number of nonzero flux/twist orbits is `N=3` (`H=S_3`, cubic), `N=5` (`H=S_2`, tetragonal), `N=7` (`H=1`, scalene). The exact orbit incidence matrices are invertible (`rank=N`; cubic and tetragonal rows verified against the eight-sector Walsh deficits on rational orbit vectors; tetragonal dictionary from the prior wave). For any subset of `s` orbit-twist classes:
- `s<=N-2`: the flux-preserving orbit kernel has dimension `N-1-s>=1` and contains mixed-sign directions (verified for all `N=3` and `N=5` orbit subsets); even fixing `p_flux` cannot identify the dominant nonzero flux orbit.
- `s=N-1`: the twist kernel is one-dimensional and flux-changing (`ker^flux=0`); `N-1` orbit twists + `p_flux` have rank `N` and determine all orbit weights and the missing orbit twist.
- `s=N`: orbit twists alone determine all orbit weights.

## 3. Heterogeneous twist-budget LP theorem

Previous budgets assume one common defect `d_k<=eps` on `S`. Measurement errors differ per twist, so define for arbitrary `eps_k>=0` (`k in S`)

`L_S(eps) := max{ sum_{e!=0} p_e : p_e>=0, 2 sum_{e:k.e=1} p_e <= eps_k  for all k in S }`.

**Theorem 2 (`PROVED`, exact LP duality).** If `S` does not span `Z_2^3`, then `L_S(eps)=+infinity` for every `eps>0` (mass in `e in S^perp` is invisible). If `S` spans, let

`D_S := { y in R_+^S : 2 sum_{k in S : k.e=1} y_k >= 1  for every e!=0 }`.

Then `L_S(eps) = min_{y in D_S} sum_{k in S} eps_k y_k`, and this minimum is attained at an extreme point of `D_S`. Consequently, for `0<=A<delta`, the sharp sufficient condition is: if `z<=A` and there exists `y in D_S` with `sum_k eps_k y_k <= (delta-A)/(1+delta)`, then `X<=c`. It is sharp in the positive centre-graded convolution-kernel class at equality (take a primal optimal vertex scaled to the defect bounds, neutralize with a positive block of trace `A`; at the boundary `p_flux<=1.221e-4` forces every convolution kernel entry `>0.124`).

**Exact extreme dual vertices (rational, certified).**

| `S` representative | extreme vertices | uniform `K_S` | exact heterogeneous bound `L_S(eps)` |
|---|---:|---:|---|
| basis `{1,2,4}` | 1 | `3/2` | `(eps_1+eps_2+eps_3)/2` |
| line 4-set `{1,2,3,4}` | 4 | `5/4` | `min{ (e2+e3+e4)/2, (e1+e3+e4)/2, (e1+e2+e4)/2, (e1+e2+e3)/4+e4/2 }` |
| cap 4-set `{1,2,4,7}` | 5 | `1` | `min{ (e1+e2+e3+e4)/4, min_j (sum_{i!=j} e_i)/2 }` |
| 5-set `{1,2,3,4,5}` | 13 | `1` | finitely many vertices (explicit table in code) |
| 6-set `{1..6}` | 31 | `1` | finitely many vertices (explicit table in code) |
| all 7 | 64 | `7/8` | min over 64 exact rational vertices (including `y=(1/8,...,1/8)`) |

Uniform specialization `eps_k=eps` gives `L_S(eps)=K_S eps`, reproducing the full exact table `(3/2,5/4,1,1,1,7/8)` for the six spanning `GL(3,2)` orbits and `+infinity` for the three non-spanning orbits. Primal witnesses verify strong duality: basis `x=(1/2,1/2,1/2)` on `{1,2,4}`; line-4 `x=(1/4,1/4,1/4,1/2)` on `{1,2,3,4}`; cap-4 `x=(1/2,1/2)` on `{1,6}`; 5-set `x=(1/2,1/2)` on `{2,4}`; 6-set `x=(1/4)^4` on `{1,2,4,7}`; all-7 `x=(1/8)^7`.

**Heterogeneous gain example.** For all seven twists with `eps_k=1` (`k=1..6`) and `eps_7=10`, `L_S(eps)=1` (using an extreme vertex with `y_7=0` and sum `1`), whereas the uniform worst-case value is `(7/8)*10=8.75`; the heterogeneous LP is `8.75x` tighter. The sharp uniform threshold remains `r_S(A)=1-(delta-A)/(K_S(1+delta))`; at `A=0`: `r_1c=0.999918624758518` (`K=3/2`), `r_23=0.999902349710222` (`5/4`), `r_13=0.999877937137777` (`1`), `r_all=0.999860499586031` (`7/8`). At the all-seven boundary the strictly positive kernel with `p_0=1-P`, `p_e=P/7` (`e!=0`) has all twists equal to `r_all` and `Z=1+delta` exactly.

## 4. Neutral spectral input and cubic order blindness

**Proposition 3 (neutral spectral invariance; `PROVED`).** Tensoring a positive centre-graded transfer operator with any neutral positive block `M` (trivial centre action, trace `T=Tr M`) multiplies every sector trace `Z_e` and the total trace by `T`, leaves every twist ratio `r_k` unchanged, and maps

`Z -> T Z`, `Z_0 = 1+z -> T`, `z -> T-1`, `X -> log T + log Z`.

Hence neutral spectral data affect the twist threshold only through the scalar neutral trace `z=Tr M-1` (equivalently its permit `A`); two neutral blocks with the same trace and different spectra give identical `z`, twists, `Z`, and `X` (verified with rational blocks `[[t/2, 1/1000],[1/1000,t/2]]` and `diag(1,A)` at `t=1+A`). Conversely, without a neutral trace bound, even all seven twists can be `1` while `X` diverges (take `Tr M` large), so twist data alone never control `X`.

**Proposition 4 (positive-kernel order blindness, feeds L2; `COUNTEREXAMPLE` in positive centre-graded class).** For a cubic-symmetric positive convolution kernel with orbit eigenvalues `(lambda_1,lambda_2,lambda_3)` on Hamming weights `(1,2,3)`, `k(z)=(1/8)[1+lambda_1 sum_{wt1} chi + lambda_2 sum_{wt2} chi + lambda_3 chi_111]` is strictly positive for small positive `lambda`'s, has `Z=1+3 lambda_1+3 lambda_2+lambda_3`, and orbit traces proportional to `lambda_i`. Exact rational choices `(delta/100, delta/50, delta/200)`, `(delta/50,delta/100,delta/200)`, and `(delta/200,delta/100,delta/50)` give strictly positive kernels (`min entry >0.1249`) with `X<c` in which respectively the weight-2, weight-1, or weight-3 orbit is dominant. Thus no ordering theorem for nonzero flux gaps/probabilities (shortest-cycle/weight-1 dominance) follows from centre-graded positivity, cubic symmetry, or `X<=c` alone; actual Wilson dynamics is required.

## 5. Reproducibility and verdicts

`python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, reads no files) runs in a few seconds and reports **`SUMMARY: PASS=52 FAIL=0`**, covering: certified `delta` bracket and exact thresholds; all 127 subset kernel dimensions; all mixed-sign flux-preserving kernels for `|S|<=5`; explicit `|S|=6` erratum and rank-7 reconstruction with `p_flux`; exact strictly positive witnesses (five-twist order flip with `X<=c`; six-twist pass/fail split with identical twists and `z`, both under the S5/S6 nonnegative-probability conditions); cubic/tetragonal orbit rank and dichotomy tables and tetragonal incidence validation; exact dual vertex enumeration (`1,4,5,13,31,64` vertices) and primal witnesses; heterogeneous closed forms; boundary sharp kernels; neutral block invariance; cubic order-blindness kernels.

**Opening exploited -> result -> ledger change.** Prior-wave partial-twist non-identifiability and uniform LP thresholds -> exact identifiability dichotomy with six-twist erratum and explicit positive-kernel witnesses; exact heterogeneous twist-budget LP with all dual vertices; neutral-trace reduction; cubic order-blindness witnesses -> Campaign 4 item L4 moves from `OPEN` to `PROVED` (finite algebra and positive-sector witnesses), with an inherited-statement erratum at `|S|=6` and a named obstruction feeding L1/L2/L3 consumers.

**Final labels.** `PROVED`: finite-`N` centre-graded algebra: Theorem 1 (all 127 subsets), shape-orbit identifiability `N=3,5,7`, Theorem 2 LP duality/vertex table/threshold, Proposition 3 neutral invariance. `COUNTEREXAMPLE` (strictly positive centre-graded kernels only, not actual 4D SU(2) Wilson): Theorem 1 explicit order-flip and pass/fail-split witnesses; Proposition 4 cubic order-blindness. `OPEN`: actual 4D SU(2) Wilson values `z_N(s), r_{k,N}(s), E_{e,0}` at a principal box, sector-resolved convergence, `(B_tun)`, Smith `E`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
