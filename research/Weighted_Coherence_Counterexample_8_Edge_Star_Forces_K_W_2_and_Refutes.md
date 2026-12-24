# Weighted-Coherence Counterexample: The 8-Edge Vertex Star Forces `K_W >= 2` and Refutes Lemma L (Product-Gaussian Coherence Testbed)

## Integrator card

- **Claims / labels:** (1) `COUNTEREXAMPLE` - the 8-edge vertex star monomial `g = prod_{e in star8} c_e` in the 4D straight-path product-Gaussian all-chaos testbed has exact `R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = C_wc = 2n'/(n'+8)`; hence `n'L = 2n'/(n'+8) > 1` for every `n' > 8` (`n'=10: 10/9`), refuting the geometric cut-charge Lemma L (`L <= 1/n'`) and the conditional weighted-coherence theorem `K_W = 1` built on it. (2) `COUNTEREXAMPLE` / sharp lower bound - `K_W^{prodG} := sup_g R_w(g) >= 2` (limit along the 8-star), refuting `K_W = 1/4`, `5/6`, and `1`. (3) `ERRATUM` (exact) - the overlapping-path weighted-coherence numerator in the seed reports omits all cross-cut-set Gram terms; corrected full-Gram values are given for the 4-star and orthogonal `k`-stars (`k=2,3,4`), including the corrected `k=4, n'=10` value `51187203/61439680 < 5/6` (the stated `51200003/61439680 > 5/6` is false). (4) `PROVED` algebra - full Gram `K_{(A,s),(B,t)} = p_{A u B} 1[compatible] - p_A p_B`, exact 8-star counts `N_I=n'^3(n'+4)`, `D=2n'^3`, `T_0=n'^3(n'+8)`, and exact corrected star tables.
- **Scope:** product-Gaussian 4D straight-path `b=2` block-average testbed only. Actual 4D SU(2) Wilson coherence, weighted `(W)`, M2, `alpha_D`, seams/common modes and the Clay problem remain `OPEN`. No actual-Wilson claim is made.
- **Constants:** `K_W >= 2` (8-star limit `2n'/(n'+8) -> 2`); first even violation `n'=10: R_w=10/9`, `n'=9: 18/17`; 4-star corrected `n'=4: 1044495/1572608`, `n'=6: 3976709/5308224`, `n'=8: 67076111/83885056`; corrected orthogonal stars `(k=2): 19/92, 99/316, 243/668`; `(k=3): 679/1776, 11911/22496, 61351/103632`; `(k=4): 15887/32704, 1044495/1572608, 3976709/5308224, n'=8: 67076111/83885056, n'=10: 51187203/61439680`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (`98 PASS / 0 FAIL`, pure Python 3 stdlib, exact `Fraction`, deterministic); `explore.py` (full-Gram exact engine); `search_max.py`, `test_star.py`.
- **One-line public summary:** An exact 8-edge-star computation in the product-Gaussian coherence testbed refutes the claimed weighted-coherence upper constant `K_W=1` and its cut-charge Lemma L, proving `K_W>=2`, and corrects overlapping-star weighted tables by restoring omitted cross-`A` Gram terms.
- **Opening exploited:** the sharp product-Gaussian `C=1` coherence proof machinery and the weighted-coherence line (`K_W>=1` 4-star, Lemma L `L<=1/n'` left as proof sketch, overlapping-path `C_wc` table) -> full cross-`A` Gram recomputation and exact star geometry -> `K_W=1` conditional theorem refuted; `K_W>=2` proved; overlapping-star table corrected; actual-Wilson weighted coherence remains `OPEN`.
- **Ledger item moved:** coherence-exploitation lane: status change from "conditional `K_W=1` / sharp weighted constant OPEN" to "`COUNTEREXAMPLE`: Lemma L false, `K_W=1` refuted, `K_W>=2`; full-Gram erratum certified; actual-Wilson `OPEN`".

---

## 1. Setup and exact full-Gram formula

Fine torus side `2L`, coarse torus `Lambda_L`, straight-path `b=2` block map, cube side `n'` even (`n'=2n`), no-wrap legal torus. Per coarse path `e` let `phi_{e,0}, phi_{e,1}` be iid `N(0,1)`, `c_e=(phi_{e,0}+phi_{e,1})/sqrt2`, `d_e=(phi_{e,1}-phi_{e,0})/sqrt2`, and `u_{e,±}=(c_e ± d_e)/sqrt2`. For a coarse Hermite monomial `He_alpha(c)=prod_{e in S} He_{m_e}(c_e)` put `p_e=2^{-m_e}`, `p_A=prod_{e in A} p_e`, `alpha! = prod_e m_e!`.

For a cube anchor `x`, let `A_x subset S` be the set of paths cut by `V'_x` (exactly one fine half inside) with cut signs `sigma_x in {±}^{A_x}`; cubes containing both halves of some path have `P'_x Jg = 0` and `w_x=0`. Let `N_{A,sigma}=#{x: (A_x,sigma_x)=(A,sigma)}`, `N_A=sum_sigma N_{A,sigma}`, and `N_I` the number of anchors with at least one path fully inside.

**Lemma 1 (full cross-`A` Gram; exact Gaussian Wick).** For types `i=(A,sigma)`, `j=(B,tau)`,
`<W_{A,sigma},W_{B,tau}>/alpha! = K_{ij} := p_{A u B} 1[sigma=tau on A∩B] - p_A p_B`.
Consequently the exact weighted numerator is
`N/alpha! = sum_{i,j} N_i N_j K_{ij}`
`= sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2] + sum_{A != B} sum_{sigma,tau} N_{A,sigma} N_{B,tau} (p_{A u B} 1[compat] - p_A p_B)`.
The seed reports kept only the first (diagonal-in-`A`) sum. Cross terms vanish only for disjoint cut sets `A∩B=empty`; they are nonzero (positive or negative) for every overlapping pair. `D_coh/alpha! = sum_A N_A p_A(1-p_A)`, `A(g)/alpha! = n'^{-4}[N_I + sum_A N_A (1-p_A)]`, `L=D_coh/(n'^4 A(g))`, `R_coh=N/D_coh`, `R_w = C_wc = N/(n'^6 A(g)) = R_coh L / n'^2`.

## 2. Main counterexample: the 8-edge vertex star

Take the eight coarse paths incident to one coarse vertex (fine site `0`): `e_{mu,+}=(mu,0)` with fine endpoints `0, +e_mu`, and `e_{mu,-}=(mu,-e_mu)` with endpoints `-e_mu, 0`, `mu=0..3`; all degrees `m_e=1`, so `p_A=2^{-|A|}` (`alpha!=1`). Write `star8` for this support.

**Proposition (exact 8-star invariants; `PROVED` by enumeration and direct count).** For every even `n' >= 4`:
- `N_I = n'^3(n'+4)`;
- the only admissible cut states are the 8 states cutting a single path with one prescribed sign, each with `N_{A,sigma}=n'^3`; every cut set has size 1, so all cross-`A` terms vanish;
- `D_coh = 8 * n'^3 * (1/2)(1-1/2) = 2 n'^3`, `T_0 := N_I + sum_A (1-p_A) N_A = n'^3(n'+4) + 8 n'^3 (1/2) = n'^3(n'+8)`;
- `N = 8 * [(1/2) (n'^3)^2 - (1/4)(n'^3)^2] = 2 n'^6`;
- therefore
  `R_coh = N/D_coh = n'^3` (saturating the sharp `C=1` bound),
  `L = D_coh / (alpha! T_0) = 2/(n'+8)`,
  `R_w = C_wc = N/(n'^6 A(g)) = 2n'/(n'+8)`.

**Corollary (Lemma L false; conditional `K_W=1` refuted; `K_W >= 2`).**
`n' L = 2n'/(n'+8) > 1` for every `n' > 8`; at `n'=10`, `R_w = 10/9 > 1` (at `n'=9`, `18/17 > 1`). Hence Lemma L (`L <= 1/n'` for all `g`) is false, and the conditional theorem `R_w = R_coh L/n'^2 <= n'^3 (1/n')/n'^2 = 1` does not hold. Since `R_w = 2n'/(n'+8) -> 2` as `n' -> infinity`, the sharp product-Gaussian weighted constant satisfies `K_W >= 2` (refuting earlier lower bounds `1/4`, `5/6`, and the conditional value `1`). The fixed-`n'` supremum satisfies `sup_g R_w(g) >= 2n'/(n'+8)` for every `n' >= 4`.

**Why the seed 4-star check missed it.** The 4-edge positive star cuts all 4 paths at one corner cube; its single-cut state has the opposite sign on the shared edge from the all-cut state, so the 4 cross terms are negative (`-n'^3/4` total). The 8-edge star has no multi-cut state at all, so its diagonal-only formula is exact and its `L` is strictly larger (`2/(n'+8)` vs `(n'^3+15/256)/(n'^4+2n'^3-1/16)`); the weighted constant grows to 2, not 1.

## 3. Exact errata for overlapping-star tables

**4-star.** `N_diag = n'^6 + 15/256`; full `N = n'^6 + 15/256 - n'^3/4` (four incompatible pairs `({mu}, 1)` vs `(all, 0)`, each `K=-1/32`, ordered contribution `2 * 4 * n'^3 * (-1/32) = -n'^3/4`). Corrected `R_w = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16)`:
`n'=4: 1044495/1572608` (seed printed `1048591/1572608`), `n'=6: 3976709/5308224` (seed `3981317/5308224`), `n'=8: 67076111/83885056` (seed `67108879/83885056`). Limit remains 1.

**Orthogonal `k`-stars (`k=2,3,4`), corrected full-Gram `C_wc`:**
- `k=2`: `n'=2: 19/92`, `n'=4: 99/316`, `n'=6: 243/668` (seed `35/92, 131/316, 291/668`).
- `k=3`: `n'=2: 679/1776`, `n'=4: 11911/22496`, `n'=6: 61351/103632` (seed `775/1776, 12295/22496, 62215/103632`).
- `k=4`: `n'=2: 15887/32704`, `n'=4: 1044495/1572608`, `n'=6: 3976709/5308224`, `n'=8: 67076111/83885056`, `n'=10: 51187203/61439680`. The corrected `k=4, n'=10` value satisfies `51187203/61439680 < 5/6`; the seed's `51200003/61439680 > 5/6` claim used the diagonal-only numerator and is refuted as stated. (The strict-limit `sup_{n'} C_wc = 1` for the 4-star family survives; the `8-star` gives the larger `K_W >= 2`.)

## 4. Verification (`checks.py` -> `checks.log`, 98 PASS / 0 FAIL)

Pure Python 3 stdlib, exact `Fraction`, deterministic; independent exact enumerator (`classify`) over the union of cube anchors touching the support, full Gram matrix sum `K_{ij}` including all cross-`A` pairs, plus closed-form certificates. It verifies: 8-star counts `N_I, D, T_0, N, R_coh=n'^3, L=2/(n'+8), R_w=2n'/(n'+8)` by enumeration for `n'=4,6,8` and direct enumeration at `n'=10` (`N_I=14000, D=2000, T_0=18000, N=2000000, R_w=10/9, R_coh=1000`); monotonic `R_w>1` iff `n'>8`, `R_w<2`, first violations `n'=9,10`; 4-star full-vs-diagonal identity `N_diag-N=n'^3/4` and corrected values; corrected `k=2,3,4` tables; and the refutation of `k=4,n'=10 > 5/6`.

## 5. Scope and actual-Wilson status

Everything above is an exact theorem/counterexample in the product-Gaussian straight-path testbed. It does not construct an actual 4D SU(2) Wilson counterexample. What it changes for the actual-Wilson coherence program: (i) the weighted-coherence constant cannot be bounded by 1 even in the maximally independent pathwise model; any `(W)`-based route needing `K_W <= 1` must be replaced by a target `K_W >= 2` (upper ceiling remains `OPEN`; numerical search shows no candidate above 2 but no proof is claimed); (ii) the `C=1` coherence mechanism relies on cut-sign conservation and pathwise independence, not on the weighted inequality, so the diagonal `R_coh <= n'^3` theorem is unaffected; (iii) actual 4D SU(2) Wilson `R_coh <= C n'^3`, weighted `(W)`, `alpha_D`, M2, common-mode elimination and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
