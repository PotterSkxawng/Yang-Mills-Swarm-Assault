# Shared-Half Obstruction to Sharp Product-Law Coherence and the Shortest Actual-Wilson Chain

**Summary.** Exact rational computation shows that the sharp product-law coherence bound `R_coh <= n'^3` (`C=1`) fails as soon as two perpendicular coarse paths at one coarse vertex share a single fine half variable, even though every individual edge still has iid exchangeable halves, a symmetric coarse map, and canonical single-edge contraction `0 <= A_e <= I/2`. Exact two-edge vertex-star ratios `R_coh/n'^3 = 839/838, 573/533, 2975/2588` at cube sides `n'=2,3,4` (binary symmetric OR, `P(1)=2/3`) and `1627/998, 1341/703, 7531/3628` (`P(1)=1/3`) strictly exceed `1`, while independent product-law controls stay below `1` (`367/414, 277/303, 1487/1596`). This isolates cross-path fine-half independence as the load-bearing failing lemma in the harvested coherence-to-operator chain and confirms that all actual 4D SU(2) Wilson targets remain open.

## 1. Model and exact result

On a 4D no-wrap legal torus with cube side `n' >= 2`, a coarse path `e=(b,b+e_d)` has two fine half-sites `b` and `b+e_d`; a cube anchor `x` cuts `e` if exactly one half lies in `[x,x+n'-1]^4`. For a coarse function `g`:

```
Jg = g o c,   Q = E[ . | c_e ],   P = I - Q,
P'_x = conditional expectation fixing all fine variables outside cube x,
w_x(g) = P P'_x J g,   R_coh(g) = ||sum_x w_x(g)||^2 / sum_x ||w_x(g)||^2.
```

The repaired product-Gaussian and product-law coherence theorems prove `R_coh(g) <= n'^3` for every mean-zero coarse `g` when the fine halves are an independent product law across paths (Gaussian or arbitrary pure-point symmetric coarse maps); `C=1` is sharp.

**Shared-half vertex star.** Take the two perpendicular paths at one coarse vertex, `e_0=((0,0,0,0),0)` and `e_1=((0,0,0,0),1)`, with half-sites `(0,0,0,0),(1,0,0,0)` and `(0,0,0,0),(0,1,0,0)`. Identify the two copies of the base half into one binary variable `Z`, with independent Bernoulli endpoint halves `X_0,X_1`, each `P(1)=p in {2/3,1/3}`, and symmetric OR map `c_d = Z OR X_d`. Each edge pair `(Z,X_d)` is iid and exchangeable; the single-edge mean-zero coarse eigenvalue is `mu=1/4` (`p=2/3`) or `mu=2/5` (`p=1/3`), and single-edge `R_coh/n'^3 = (1-2mu)/(1-mu) = 2/3` or `1/3`. Let `h(0)=P(c=1)`, `h(1)=-P(c=0)` and `g(c_0,c_1)=h(c_0)h(c_1)-E[h(c_0)h(c_1)]`.

Direct exact-rational enumeration of all fine states, anchors, and conditional expectations gives (`R_coh/n'^3`):

| model (`k=2` perpendicular star) | `n'=2` | `n'=3` | `n'=4` | `n'=6` | `n'=8` |
|---|---:|---:|---:|---:|---:|
| **shared half, OR, p=2/3** | **839/838** | **573/533** | **2975/2588** | 63/50 | 11759/8824 |
| product law, OR, p=2/3 | 367/414 | 277/303 | 1487/1596 | - | - |
| **shared half, OR, p=1/3** | **1627/998** | **1341/703** | **7531/3628** | 5961/2630 | 32683/13784 |
| product law, OR, p=1/3 | 241/342 | 32/41 | 1061/1284 | - | - |
| **shared half, XOR, p=2/3** | **3269/2554** | **3057/2089** | **18053/11604** | 14919/9050 | 83381/49192 |

Exact shared-half values at `n'=2,3,4` are `3356/419, 15471/533, 47600/647` (`p=2/3`) and `6508/499, 36207/703, 120496/907` (`p=1/3`). Single-edge controls and product-law controls satisfy the `C=1` bound; the shared-half values violate it at every tested cube side.

**Label and scope.** `COUNTEREXAMPLE` in a coupled, non-gauge, non-product binary model in the straight-path cube geometry. It is not an actual 4D SU(2) Wilson measure and does not claim actual-Wilson `R_coh>n'^3`. It proves that the product-law hypothesis (independence of fine halves across coarse paths, used by the product-coordinate variance bound and cut-anchor marginal counts) is load-bearing; per-edge symmetry, exchangeability and `A_e<=I/2` alone do not imply `C=1`.

## 2. Shortest chain and failing lemma

The shortest chain from the coherence opening to the actual-Wilson targets is:

1. **Product-law coherence** `R_coh<=n'^3` (`PROVED` for independent product fine laws; sharp `C=1`; collinear saturation `n'^3` for `n'>=3`, `24/11` at `n'=2`). Actual-Wilson status: `OPEN`; **first failing lemma:** cross-path fine-half independence (exact shared-half breach above; a Wilson vertex shares fine link variables across incident paths).
2. **Weighted coherence (W)** needs a uniform `K_W`. In the product-Gaussian testbed the 8-edge vertex star gives exact `L=2/(n'+8)` and `R_w=2n'/(n'+8)->2`, so `K_W>=2`; `L>1/n'` for every `n'>8` (e.g. `L=1/9>1/10` at `n'=10`), refuting Lemma L and the conditional `K_W=1` claim. The corrected 4-star (`n'=4`) is `R_coh=1044495/16399`, `R_w=1044495/1572608`. Sharp `K_W` remains OPEN in `[2,infinity)`; actual-Wilson `(W)` is OPEN.
3. **Fibre transport:** exact sandwich `W/(c_0 n'^2) <= kappa <= alpha_D W/n'^2`, `(W) <=> M2` iff `sup alpha_D < infinity`; diagonal coherence route `kappa <= alpha_D C/n'` (`C=1, n'=2n => kappa <= alpha_D/(2n)`), conditional on uniform `alpha_D`. Actual Wilson `alpha_D` is OPEN; a local product-Wilson hidden-layer model drives `lambda_min(D_block)->0` with `alpha_D=n'^2`.
4. **SDPI / Cor.102:** exact block closure, exact-product optimizer and conditional `varpi=min(varpi0,1/C_A)/Gamma` hold only under all-`f` `(M1)-(M4)+(H1)`, all OPEN for actual Wilson.

The remaining harvested openings do not close the gap:

- **Flat/twist boundary 1027/1028:** exact rational bounds certify `1027<q=1/(e^{2/2055}-1)<1028`, `D(1027)>2/137>D(1028)` (excess `>1.152294e-9`, deficit `<-1.419285e-5`). Realized only in the restricted-flat finite-group class; finite-`beta` SU(2) Wilson flat-support rigidity forces `mu_beta(F)=0` and blocks lifting the flat-layer separator to actual Wilson.
- **Toron Ritz K=210/238:** reduced constant-mode local-chart certificates only: `ln 684.827802=6.529167...>6.528`, `ln 680.315562=6.522556...>6.5225`, with the floor chain `6.528>6.5225>6.3116>3.374904`. Actual nonzero-mode/holonomy lift and tuned box remain OPEN.
- **Moving CFN / constructive chain:** unnormalised moving-coboundary theorem, scalar bounded-partial-sum classification, sharp exponent `32`, Abel `2M/h`, transient minimax `1` and `4/h` are conditional on printed localization readings and `(O4c)/(SI+)/B_eff`; exact constants `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `B_L/A_L=17/(11pi^2)` with `(11/3)^2(51/121)=17/3`. Actual Wilson inputs OPEN.
- **Certified engines and audits:** replication/statement fidelity only; `q_new=426149/428125=0.9953845` (not `0.995397`); two distinct `Phi` functions; `g` monotone only on `[0,log2]`.

**Verdict.** Every actual-Wilson target remains OPEN; no harvested non-Wilson result closes one. The shared-half breach identifies the precise first failing lemma for the `C=1` coherence route, and the remaining routes fail at weighted uniform bounds, uniform fibre margin, or all-`f` SDPI inputs.

## 3. Reproducibility

The accompanying pure-stdlib Python script (`SHARED_HALF_COHERENCE_OBSTRUCTION_checks.py`) is deterministic, reads no files, and checks exact rational/interval constants and the generalized-joint coherence engine. It reports 117 checks passed and 0 failed, including exact shared-half ratios, product-law controls, single-edge controls, Wilson `V_2` channel identities, 4-star/8-star weighted identities, seam polynomials, and the rational Taylor/log certificates for the 1027/1028 boundary and toron log hierarchy.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
