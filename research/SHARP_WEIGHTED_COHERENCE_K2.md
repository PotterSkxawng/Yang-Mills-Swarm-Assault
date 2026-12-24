# Sharp weighted coherence in the 4D product-Gaussian testbed: `K_W = 2`, not `1`

**Scope:** exact theorem and counterexample in the non-gauge 4D straight-path block-average product-Gaussian testbed (`b=2`, coarse side `n`, cube side `n'=2n`, no-wrap legal tori). All arithmetic is exact (`fractions.Fraction`, pure Python 3 stdlib). No actual 4D SU(2) Wilson theorem is claimed; actual-Wilson weighted coherence and common-mode/seam elimination remain open.

## 1. Setup and exact weighted formulas

For a mean-zero coarse observable `g`, let `w_x(g)=P P'_x J g` be the cube leakage, `A(g)=E'_{n'}(g o c)=n'^{-4}\sum_x\|R_x Jg\|^2`, `D(g)=\sum_x\|w_x(g)\|^2`, `R_coh(g)=\|\sum_x w_x(g)\|^2/D(g)`, `L(g)=D(g)/(n'^4 A(g))`, and weighted coherence

`R_w(g) := n'^2 Lambda(g) = \|\sum_x w_x(g)\|^2 / (n'^6 A(g)) = R_coh(g) L(g) / n'^2 = (R_coh(g)/n'^3) (n' L(g))`.

In the product-Gaussian testbed (`c_e,d_e` independent standard normals on each coarse path), for a coarse Hermite monomial `He_alpha(c)=\prod_{e\in S}He_{m_e}(c_e)` with `p_A=\prod_{e\in A}2^{-m_e}` (`m_e>=1`), let `N_I` be the number of cube anchors where some support edge is fully inside, and `N_A` (resp. `N_{A,sigma}`) the number of remaining cut-only anchors with cut set exactly `A` (resp. with signs `sigma`). Exact Gaussian-Wick orthogonality gives

`D = alpha! sum_A p_A(1-p_A) N_A`, `A = (alpha!/n'^4) [N_I + sum_A (1-p_A) N_A]`,

`\|\sum_x w_x\|^2 = alpha! sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2]`.

Different multi-indices `alpha` are orthogonal in both numerator and denominator, so `sup_g R_w(g)=sup_alpha R_w(He_alpha)`. Earlier work proved the sharp diagonal bound `R_coh(g)<=n'^3` (all chaos, all superpositions, legal no-wrap tori). It left the weighted constant `K_W=sup_g R_w(g)` conditional on an unproved "Lemma L" asserting `L(g)<=1/n'`, equivalently `D(g)<=n'^3 A(g)`. This note refutes Lemma L and determines the exact weighted constant.

## 2. The 8-edge vertex star: exact counterexample to Lemma L

Take the coarse vertex at the origin and the 8 coarse edges incident to it: four outgoing edges `e_mu` from the origin in the four coordinate directions (`mu=0,1,2,3`) and four incoming edges `f_mu` ending at the origin. Take `g=\prod_{e\in S} c_e` (all eight coarse path variables, all degrees `1`).

For every `n' >= 3`:

- The inside count is `N_I = n'^4 + 4 n'^3`. The cube anchors inside `[-n'+1,0]^4` all contain at least one star edge; four additional disjoint slabs with one coordinate equal to `-n'` are both-inside for the incoming edges.
- The only cut-only anchors are eight singleton cut faces: for each of the four outgoing edges, the face one step beyond its outer endpoint (area `n'^3`), and for each of the four incoming edges, the analogous outer face (area `n'^3`). Each carries exactly one cut sign, so `N_{e,sigma}=n'^3` for eight states and there are no multi-edge cut states. (For `n'=2` there is one extra all-8 corner cut; `n'=3` already follows the general formula.)

Hence, with all `p_A=2^{-|A|}` and `alpha!=1`:

`D = 8*(1/4)*n'^3 = 2 n'^3`, `A = (1/n'^4)[n'^3(n'+4) + 8*(1/2)*n'^3] = (n'+8)/n'`,

`\|\sum_x w_x\|^2 = 8*((1/2)-(1/4))*n'^6 = 2 n'^6`.

Therefore, for every `n' >= 3`,

`R_coh = n'^3`, `L = 2/(n'+8)`, `n' L = 2n'/(n'+8)`, `R_w = 2n'/(n'+8)`.

Consequences:

- `n'L > 1` exactly when `n' > 8`. Lemma L (`D<=n'^3 A`) is false for every `n' >= 9`; at `n'=8` it holds with equality.
- Explicit `n'=10` witness on any legal torus of coarse side `L>=11` (fine side `>=22>20`): `N_I=14000`, `D=2000`, `A=9/5`, so `n'^3 A=1800 < 2000=D`; `L=1/9 > 1/10=1/n'`; `R_coh=1000=10^3` and `R_w=10/9 > 1`.
- The sequence `2n'/(n'+8)` equals `2/3, 6/7, 1, 10/9, 6/5, 4/3, 10/7` at `n'=4,6,8,10,12,16,20`, increases strictly to `2`, and gives `K_W >= 2`. Earlier tabulations at `n'=4,6` stopped before the crossing at `n'=8`; the data do not support a limit near `1`.

## 3. Matching upper bound and exact sharp constant `K_W=2`

**Geometric cut-to-inside lemma.** For any finite support `S` and any monomial `He_alpha`, let `C=\sum_A N_A` be the number of cut-only anchors. Then

`C <= 8 N_I / (n'-1)`.

Proof: assign each cut-only anchor `x` one direction `mu` for which a support edge in direction `mu` is cut at `x`. Fix `mu` and a line parallel to the `mu`-axis. Each direction-`mu` support edge whose transverse window contains the line contributes to that line a both-inside interval of length `n'-1`; the union `U` of these intervals therefore has connected components of size at least `n'-1`. A cut-only anchor assigned direction `mu` lies one lattice step outside an interval endpoint and not in `U`, so it is an outer neighbor of a component of `U`. Each component has at most two outer neighbors, hence the number on the line is at most `2|U|/(n'-1)`. Summing over lines gives at most `2|U_mu|/(n'-1)`, where `U_mu` is the set of all anchors where some direction-`mu` support edge is both-inside; `|U_mu|<=N_I`. Summing over the four coordinate directions gives `C<=8N_I/(n'-1)`. (On a legal torus `M>2n'`, a component is either a proper union of intervals or the whole cycle with no outer neighbors, so the same bound holds.)

For nonempty `A`, `p_A<=1/2`, hence `p_A(1-p_A)<=1/4` and `1-p_A>=1/2`. Writing `D_alpha=sum_A p_A(1-p_A)N_A` and `A_alpha=N_I+sum_A(1-p_A)N_A`, we get `D_alpha<=C/4` and `A_alpha>=N_I+C/2`, so

`n' D_alpha/A_alpha <= n' C/(4N_I+2C) <= n' (8N_I/(n'-1)) / (4N_I + 16N_I/(n'-1)) = 2n'/(n'+3) < 2`.

Since `R_coh(He_alpha)<=n'^3` and `R_w=(R_coh/n'^3)(n'D_alpha/A_alpha)`,

`R_w(g) <= 2n'/(n'+3) < 2` for every mean-zero coarse `g`, all chaos orders, all superpositions and all legal no-wrap tori.

Combining with the star lower bound `2n'/(n'+8) -> 2` gives

`K_W := sup_{n',g} R_w(g) = 2` exactly, and `sup_g n' L(g) = 2` (the sharp replacement of Lemma L's false constant `1`).

## 4. Consequences and scope

- The sharp weighted constant in the product-Gaussian testbed is `2`, not `1` (and not `1/4`, `5/6` or the 4-star limit `1`). The former conditional `K_W=1` theorem is refuted by the star witness.
- The star witness is common-mode-free (`Cov(c_f,d_g)=0`); the factor `2` is a boundary cut-count effect, not a cross-path common mode. The separate dense reflection-positive common-mode counterexample `R_coh=Theta(n'^4)` is unchanged.
- In the exact fibre sandwich `kappa <= alpha_D W/n'^2` with `W=n'^2 Lambda <= K_W`, the product-Gaussian testbed has `alpha_D=1` and hence `kappa <= 2/n'^2` (replacing the conditional `1/n'^2`). Consumer constants depending on `K_W` (for example `K_1=a_0 K_W/8`) double.
- Actual 4D SU(2) Wilson weighted coherence `(W)`, diagonal `R_coh<=C n'^3`, common-mode elimination, seam control, uniform fibre margin `alpha_D`, M2, SDPI and mass gap remain open. The product-Gaussian calculation is not an actual-Wilson theorem.

## 5. Reproduction

`certify.py` (pure Python 3 stdlib, deterministic, exact `Fraction`, reads no files) verifies with **574 PASS / 0 FAIL**:

1. brute-force geometry enumeration for the 8-star at `n'=3..12`: `N_I=n'^4+4n'^3`, eight singleton cut states of size `n'^3` (and the `n'=2` special case `N_I=47`);
2. exact star formulas `D=2n'^3`, `A_alpha=n'^3(n'+8)`, `\|\sum w_x\|^2=2n'^6`, `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)` for `n'=3..12`;
3. violation of Lemma L and `R_w>1` for all `n'>=9`, with the `n'=10` witness numbers `D=2000 > 1800=n'^3 A`, `L=1/9>1/10`, `R_w=10/9`;
4. the geometric bound `C<=8N_I/(n'-1)` and `n'D_alpha/A_alpha<=2n'/(n'+3)<=2` on single-edge, 4-star, 8-star and 40 seeded random mixed-degree supports, plus the algebra for `n'=2..49` and the sharpness approach `2*1600/1608=400/201>1.99`;
5. reproduction of inherited single-edge `n'/(4n'+2)`, 4-star formula and `n'=4` value `1048591/1572608`;
6. errata checks for the truncated star table (`2/3,6/7` at `n'=4,6`, crossing at `n'=8`, `>1` for all `n'>=9`).

## 6. Credits and archive note

This note uses only the non-gauge product-Gaussian straight-path model and the exact Gram/weighted-coherence formulas of the earlier coherence reports. No external code or unlicensed material was used. All files and logs are self-contained in the submission package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
