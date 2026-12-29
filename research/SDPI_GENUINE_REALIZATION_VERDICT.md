# Genuine conditional-expectation realization of the intermediate-law SDPI counterexample towers and campaign verdict

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **`PROVED` (Theorem R1, realization):** every scalar SDPI invariant triple `(alpha,beta0,kappa)` with `alpha>0`, `beta0>0`, `kappa in (0,1)` is realized exactly by a genuine conditional-expectation SDPI block on the 3-point probability space with masses `p1=1/M`, `p0=p2=(1-p1)/2` for an integer square `M=s^2`: `K'=w P01+(1-w)P12` is a convex combination of the two conditional expectations `P01` (partition `{0,1}|{2}`) and `P12` (partition `{0}|{1,2}`), `T=lambda(I-K')` is positive definite on the mean-zero subspace, and the exact invariants are `alpha`, `beta0`, `kappa`, `beta=beta0/(1-kappa)`, `delta^2=alpha*beta*kappa`, attaining the sharp scalar Gram frontier `C_B*=beta+delta^2/(u-alpha)=beta0(1+r*kappa/(1-kappa))` at `u=alpha+m`, `r=u/m`. **`PROVED` + `COUNTEREXAMPLE` (Theorem R2):** both prior-wave rational tower separators survive in the genuine conditional-expectation class: the convergent tower `alpha_j=1`, `beta0_j=1+B/(j+1)^2`, `kappa_j=1/((j+1)^2+1)` violates `(M1)` and `(M2)` in every power-law form yet has `prod_j G_j <= exp((B+r)(pi^2/6-1)) < 5.02` (at `B=1/2,r=2`, uniform rate `>0.099`); the divergent tower `alpha_j=1`, `beta0_j=1`, `kappa_j=1/(ell^2+1)` on `ell^2<=j<(ell+1)^2` has termwise decay `kappa_j->0`, yet `prod_{j<(L+1)^2} G_j >= exp(2H_L) -> infinity` and no fixed-`u` product can converge. **`PROVED-CONDITIONAL`:** the Cor. 102 consumer holds under the strictly weaker summability hypothesis `(SM)` on genuine block data. **`PROVED` exact rational certificates:** `1510 PASS / 0 FAIL` in `checks.py` / `checks.log`, including 3-point projection identities, realization samples, both towers, tensor-product prefix positivity, the inherited 19-node acyclic Cor. 102 DAG with open leaves, `K_1^{(1,2)}=4`, the `K_1^{(2,2)}` bracket `(2.362669,2.362670)`, and the repaired `varpi0_*` bracket `(0.41665562094,0.41665562095)`. **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, `A'` diagonal-limit/regularity/nontriviality, and mass gap. |
| Scope | Exact finite probability spaces, conditional expectations, positive Hilbert blocks, and exact scalar-block tower products. The 3-point model is a genuine finite conditional-expectation SDPI model, not a 4D Wilson or Gibbs measure; no continuum, mass-gap, or actual-Wilson estimate is claimed. |
| Constants | Square `M=s^2` chosen so `delta=4M/(M+1)^2 < 1/(1-kappa+beta0*kappa)`; explicit `a=((s^2-1)/(s^2+1))^2`, `d=delta`, `c=2s(s^2-1)/(s^2+1)^2`, `w=kappa/(1-delta(1-kappa))`, `a0=w*delta`, `d0=1-w*delta`, `tc=1-beta0*a0 in [0,1)`, `lambda=1/(alpha*d0*(1-kappa))`. Tower A: `G_j=(1+B/(j+1)^2)(1+r/(j+1)^2)`, `sum_j 1/(j+1)^2 <= 129/200`, `exp(129/80) < 5.02`, uniform rate `(1/2)/5.02 > 0.099`. Tower B: block sum `sum_j kappa_j >= 1/ell` on block `ell`, partial product at `L=12` exceeds `490`, `log F_r(kappa) >= c_U kappa` with `c_U=r/(1+r/2)`. Inherited: `K_1^{(1,2)}=4`, `K_1^{(2,2)} in (2.362669,2.362670)`, `varpi0_* in (0.41665562094,0.41665562095)`. |
| Files | `REPORT.md` (this verdict), `checks.py` (pure Python 3 standard library, deterministic, exact `Fraction` arithmetic, reads no input files), `checks.log` (`SUMMARY PASS=1510 FAIL=0 TOTAL=1510`). Campaign ledger, directives, lane board, and dossier are updated in the campaign directory. |
| One-line public summary | The prior-wave intermediate-law SDPI counterexample towers are realized by genuine finite conditional-expectation SDPI blocks: every scalar invariant triple is attained on an explicit rational 3-point probability space, so power-law level-uniformity is strictly stronger than summability and termwise decay is strictly weaker even in the genuine conditional-expectation class. |
| Opening exploited | Prior-wave abstract summability criterion and two rational counterexample towers for intermediate non-Wilson block laws; an unsubmitted prior-wave 3-point construction script (four numeric triples checked) without a proof, closed-form projection identities, positivity certificate, tower instantiation, or scope verdict. |
| Result / ledger item moved | `C07-L6` (SDPI for intermediate non-Wilson block laws and uniformity `(M4)`) moves from uncharacterized `OPEN` to `PROVED` for the genuine conditional-expectation realization theorem and the exact genuine-class tower separators, with actual-Wilson `(M4)` still `OPEN`; `C07-L4` remains `PROVED-CONDITIONAL` with its 19-node DAG and open leaves rechecked; all other items are adjudicated below. |

## 1. Verdict at a glance

1. **Every scalar SDPI invariant triple is genuinely realizable (`PROVED`).** The 3-point space with masses `p1=1/M`, `p0=p2=(1-p1)/2` carries two conditional expectations `P01`, `P12` and an explicit rational mixing weight `w` such that `K'=wP01+(1-w)P12` and `T=lambda(I-K')` have exact invariants `alpha`, `beta0`, `kappa`, `beta=beta0/(1-kappa)`, `delta^2=alpha*beta*kappa`, with `T` positive definite and the sharp scalar frontier attained. Choosing `M=s^2` a perfect square makes every entry rational.
2. **The convergent tower violating every power law is genuine (`COUNTEREXAMPLE`).** Each rung of the rational tower `alpha_j=1`, `beta0_j=1+B/(j+1)^2`, `kappa_j=1/((j+1)^2+1)` is realized by a genuine conditional-expectation block with exact frontier constant `G_j`; `n_j(beta0_j-1)` and `n_j^p kappa_j` diverge for every `p>0`, while `prod_j G_j < inf` uniformly. Hence any candidate intermediate-law inequality that excludes this tower must use more than the conditional-expectation SDPI axioms.
3. **The divergent tower with termwise decay is genuine (`COUNTEREXAMPLE`).** Each rung `kappa_j=1/(ell^2+1)` on block `ell^2<=j<(ell+1)^2` is realized genuinely, `kappa_j -> 0`, yet the product diverges at least as `exp(2H_L)` and no fixed-`u` Cor. 102 rate survives. Hence termwise SDPI decay does not imply a uniform positive rate even in the genuine class.
4. **The exact criterion in the genuine class is summability (`PROVED`).** For scalar genuine blocks, `prod_j G_j < inf` iff `sum_j [(beta0_j-1)+kappa_j/(1-kappa_j)] < inf`; the strict hierarchy is `power-law level uniformity` strictly contained in `summability` strictly contained in `termwise decay`. This settles the genuine-realizability question for the abstract tower construction.
5. **The Cor. 102 chain stays conditional with explicit open leaves.** The 19-node acyclic DAG is rechecked (Kahn visit, rank increase, sink, open-leaf antichain, no conditional node produces an open leaf, every consumer has an open-leaf ancestor). All actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, and `A'` remain `OPEN`.

## 2. Theorem R1: exact 3-point conditional-expectation realization

Let `M=s^2` with integer `s>=2`, `p1=1/M`, `p0=p2=(1-p1)/2`, and `Omega={0,1,2}` with inner product `<x,y>_p=sum_i p_i x_i y_i`. Define
`e_c=(p1+p2,-p0,-p0)`, `e_v=(0,p0,-p1)`.
Then `<e_c,e_v>_p=0` and both vectors have mean zero; they span the mean-zero subspace `H={f: sum_i p_i f_i=0}`.

Let `P01` be the conditional expectation on the partition `{0,1}|{2}` and `P12` on `{0}|{1,2}`. In the orthogonal basis `(e_c,e_v)`:
`P12 = diag(1,0)` and `P01` has matrix `[[a,c],[c,d]]` in the normalized basis `(e_c/|e_c|, e_v/|e_v|)` with
`a=((M-1)/(M+1))^2`, `d=delta=4M/(M+1)^2`, `c^2=a*d`, `c=2*sqrt(M)(M-1)/(M+1)^2`.
The identities `a+d=1` and `c^2=a*d` hold exactly; they express that `P01` is a rank-one orthogonal projection (idempotent, self-adjoint). When `M=s^2`, `c=2s(s^2-1)/(s^2+1)^2` is rational.

Fix rational `alpha>0`, `beta0>0`, `kappa in (0,1)`. Since `delta=4M/(M+1)^2 -> 0` as `M -> infinity`, choose an integer square `M=s^2` with
`delta*(1-kappa+beta0*kappa) < 1`.
Put
`w = kappa / (1 - delta*(1-kappa))`, `a0 = w*delta`, `d0 = 1 - w*delta`, `c0 = w*c`, `tc = 1 - beta0*a0`, `lambda = 1/(alpha*d0*(1-kappa))`, and define the self-adjoint operator
`T = lambda * (I-K')` on `H`, `K' = w P01 + (1-w) P12`.
In the normalized basis, `I-K' = [[a0,-c0],[-c0,d0]]`, so `T = [[A,C],[C,D]]` with `A=lambda*a0`, `D=lambda*d0`, `C=-lambda*c0`. Set `B_c = lambda*(1-tc)`.

**Theorem R1 (`PROVED`).** Under the above choices:
(i) `0<w<=1`, so `K'` is a convex combination of two conditional expectations, hence a self-adjoint Markov contraction on `H`;
(ii) `0<=tc<1`, so `B_c >= 0`;
(iii) `A>0` and `det(T)=A*D-C^2>0`, so `T>0`;
(iv) the SDPI invariants of `(T,B_c)` are exactly `alpha`, `beta0`, `kappa`, `beta=beta0/(1-kappa)`, and `delta^2=alpha*beta*kappa`;
(v) for every margin `m>0` with `u=alpha+m`, `r=u/m`, the sharp scalar Gram frontier value is attained: `beta+delta^2/(u-alpha)=beta0(1+r*kappa/(1-kappa))`.

*Proof.* (i) `1-delta*(1-kappa) >= kappa` because `delta<=1`, so `w<=1`; `w>0` since `kappa>0` and the denominator is positive. Convex combinations of orthogonal projections on `H` are self-adjoint contractions; the direct `2x2` determinant/trace check is also certified in `checks.py`.
(ii) `beta0*a0 = beta0*kappa*delta/(1-delta*(1-kappa)) <= 1` is exactly the choice of `M`, so `tc=1-beta0*a0 in [0,1)`.
(iii) `a0>0` and `d0>0`; `c0^2/(a0*d0) = w^2*a*d/(w*delta*(1-w*delta)) = w(1-delta)/(1-w*delta) = kappa` by definition of `w`. Hence `A*D-C^2 = lambda^2*a0*d0*(1-kappa)>0`.
(iv) For a positive scalar `2x2` block, `alpha=A/det`, `beta0=B_c/A`, `kappa=C^2/(A*D)`, `beta=B_c*D/det`, `delta^2=C^2*B_c/det^2`. Substituting `det=lambda^2*a0*d0*(1-kappa)` gives `alpha=1/(lambda*d0*(1-kappa))`, `beta=C^2 B_c/det^2`... explicitly `beta0=B_c/A=(1-tc)/a0=beta0`, `beta=B_c*D/det=beta0/(1-kappa)`, and `delta^2=(C^2/(A*D))*(B_c*D/det)*(A/det)=kappa*beta*alpha`.
(v) `beta+delta^2/(u-alpha) = beta0/(1-kappa) + alpha*beta0*kappa/((1-kappa)m) = beta0(1+(alpha+m)kappa/(m(1-kappa))) = beta0(1+r*kappa/(1-kappa))`. QED.

All computations are exact rationals; `checks.py` S0 certifies the projection geometry for `s=2,3,4,5,10` and S1 certifies the realization theorem on seven triples including `(1,11/10,1/10)`, `(1,3/2,1/3)`, `(7/3,10000,99/100)`, and `(1/100,1/100,1/2)`.

## 3. Theorem R2: genuine tower separators and tensor coherence

### 3.1 Convergent tower violating all power laws

Fix `B>0`, `r>1` (benchmark `B=1/2`, `r=2`), `n_j=2^j n_0`, `n_0=2`. At rung `j>=1` take
`alpha_j=1`, `beta0_j=1+B/(j+1)^2`, `kappa_j=1/((j+1)^2+1)`.
Theorem R1 realizes every rung by a genuine 3-point conditional-expectation block with exact frontier constant
`G_j = beta0_j(1+r*kappa_j/(1-kappa_j)) = (1+B/(j+1)^2)(1+r/(j+1)^2)`.
Power-law failure: `n_j(beta0_j-1)=2^j/(j+1)^2` is strictly increasing for `j>=2` (ratio `2(j+1)^2/(j+2)^2>1`) and exceeds `10^9` at `j=60`, so no constant `K0` gives `(M1)`; `n_j^p kappa_j = (2^{j+1})^p/((j+1)^2+1)` diverges for every `p>0` (certified for `p=1,3/2,2,5/2`, and monotone in `p` since `n_j>1`), so no `K1` gives `(M2)` in any power-law form.
Uniform rate survives: `log prod_j G_j <= (B+r) sum_{j>=1} 1/(j+1)^2 <= (5/2)*(129/200) = 129/80`, using the certified bound `sum 1/(j+1)^2 <= 129/200` (partial sum to `j=199` plus convex midpoint tail `2/401`). Thus `exp(129/80) < 5.02` and Cor. 102 gives `BP(n_k,varpi)` with `varpi >= (1/2)/5.02 > 0.099` uniformly in `k`.

### 3.2 Divergent tower with termwise decay

On blocks `ell^2 <= j < (ell+1)^2` (`ell>=1`, length `2ell+1`) take
`alpha_j=1`, `beta0_j=1`, `kappa_j=1/(ell^2+1)`.
Again Theorem R1 realizes every rung genuinely with `G_j=1+2/ell^2`. Each block gives
`(2ell+1) log(1+2/ell^2) >= (2ell+1)*2/(ell^2+2) >= 2/ell` for all `ell>=1` (equivalently `(ell+2)(ell-1)>=0`), so `prod_{j<(L+1)^2} G_j >= exp(2H_L) -> infinity`; at `L=12` the exact rational partial product exceeds `490`. Yet `kappa_j<=1/ell -> 0`, and `n_j^p kappa_j -> infinity` at block starts. For any fixed `u>1`, `r_U=u/(u-1)`, `F_{r_U}(kappa)>=1+r_U*kappa` and `log F_{r_U}(kappa) >= r_U*kappa/(1+r_U*kappa) >= c_U*kappa` for `kappa<=1/2` with `c_U=r_U/(1+r_U/2)>0`; since the block sum of `kappa_j` is at least `1/ell`, the total product diverges. Thus no fixed positive Cor. 102 rate survives.

### 3.3 Summability identity and strict hierarchy

For scalar blocks with fixed margin `alpha_j<=u-m`, `u=u0+m`, `r=u/m>1`, the exact identity
`G_j-1 = (beta0_j-1) + beta0_j*r*kappa_j/(1-kappa_j)` implies `prod_j G_j < infinity` iff `sum_j[(beta0_j-1)+kappa_j/(1-kappa_j)] < infinity`. Together with Theorems R1-R2 and the two towers, the inclusion
`power-law level-uniform (M1)+(M2)  subsetneq  summable (SM)  subsetneq  termwise decay`
is strict on both sides inside the genuine conditional-expectation class. The Cor. 102 consumer therefore holds `PROVED-CONDITIONAL` under `(SM)` plus `(H1)` and the separate `A'` package, with the same explicit constants `varpi=min(varpi0,1/u)/Gamma`.

### 3.4 Finite-prefix coherence

For a prefix of `k` rungs, take the product probability space with product measure and the tensor-product operator `K'^{(k)} = tensor_j K'_j` (a convex combination of product conditional expectations). The tensor product block `T_1 tensor ... tensor T_k` is positive definite; `checks.py` S4 certifies all Sylvester leading principal minors positive for the first `k=2` and `k=3` rungs of the convergent tower, and the rung invariants are unchanged. The infinite tower is realized rung-by-rung and by the infinite product probability space; a single finite-state system containing infinitely many distinct rungs is not claimed and is not needed for the separators.

## 4. Certificate summary (`checks.py`, 1510 PASS / 0 FAIL)

- **S0:** 3-point geometry for `s=2,3,4,5,10`: probability vector, orthogonality and mean-zero of `e_c,e_v`, closed forms for `a,d,c`, projection idempotence, convex-combination contraction for test weights `w in {0,1/3,1/2,4/5,1}`.
- **S1:** realization theorem on seven rational triples: projection-vector identities, `P01` matrix action, mean-zero preservation of `P01`, `w in (0,1]`, `tc in [0,1)`, `T>0`, exact recovery of `alpha,beta0,kappa,beta=beta0/(1-kappa),delta^2=alpha*beta*kappa`, and frontier saturation `C_B*=G`.
- **S2:** Tower A: exact `G_j`, simplified `G_j`, `kappa/(1-kappa)` for `j=1..30`; tail and `129/200` bound; `exp(129/80)<5.02`; rate `>0.099`; strict growth of `n_j(beta0_j-1)` and power-law divergence witnesses. Tower B: exact `G_j` for `ell=1..4` (24 rungs), block lower bounds for `ell=1..100`, exact partial product exceeding `490` at `L=12`, decay and block-sum divergence witnesses, `c_U` log bound.
- **S3:** exact summability identity, two lower bounds, and sufficiency upper bound on rational samples.
- **S4:** tensor-product Sylvester positivity for prefixes of length 2 and 3.
- **S5:** 19-node DAG: 19 distinct nodes, Kahn visits all 19, every edge increases rank, unique sink `TARGET_4D_SU2`, open leaves are never produced and form an antichain, every consumer has an open-leaf ancestor; inherited constants: scalar witness `beta=11/9`, `delta^2=11/90`; `K_1^{(1,2)}=4`; exact quadratic `3kappa^2+5kappa-4=0` bracketed by `sqrt(73) in (8.5440037,8.5440038)`; `K_1^{(2,2)} in (2.362669,2.362670)`; `varpi0_* in (0.41665562094,0.41665562095)` refuting the previously printed truncated upper endpoint `0.4166556209`.

## 5. Campaign adjudication and ledger status

| Item | Status at this checkpoint | Reason / exact open leaf |
|---|---|---|
| C07-L1: actual-Wilson all-f level-uniform Gram inequality and `(M1)-(M4)` | `OPEN` (actual Wilson); algebra `PROVED` | Algebra chain stays proved. Open leaves: all-f `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` or `K1/n^2`, `(M3)` fixed margin `alpha<=1+a` uniform, `(M4)` intermediate-law uniformity on Wilson. |
| C07-L2: cross-leakage and optimized `K0,K1`; finite-n exact product optimizer and Wilson instantiation | algebra `PROVED` (inherited); Wilson instantiation `OPEN` | Cross-leakage, scalar extremizer, finite-horizon `p=1,2` optimizers, and arbitrary-`varpi0` optimizer remain accepted. Wilson instantiation needs `(M1)-(M4)`. |
| C07-L3: `n^{-2}` branch, fixed margin `(M3)`, boundary thresholds with exact constants | algebra + certified thresholds `PROVED` (inherited); Wilson `OPEN` | Certified `K_1^{(k,2)}` table `k=1..10`, closed forms, finite-vs-infinite counterexample, and `Theta(4^{-k})` / `2^{-k}` finite-horizon laws stand as reported; sibling replication pending. All-f Wilson `kappa<=K1/n^2` and `(M3)` remain `OPEN`. |
| C07-L4: full Cor. 102 chain with sharp constants and a non-circular DAG | `PROVED-CONDITIONAL` | 19-node DAG and open leaves rechecked in S5; constants rechecked; consumer chain consumes `(H1)`, `(M1)-(M4)`, and `A'`. |
| C07-L5: coarse `(H1)` all tori and `A'` diagonal limit, regularity, nontriviality | `OPEN` | Only the restricted straight-path corridor is inherited; all-tori `(H1)` and diagonal-limit existence/nontriviality/regularity remain unproved. |
| C07-L6: SDPI for intermediate non-Wilson block laws and uniformity `(M4)` | `PROVED` for genuine realization and tower separators; actual-Wilson `(M4)` `OPEN` | Theorems R1-R2: every scalar invariant triple is realized by a genuine conditional-expectation block; both tower separators survive in the genuine class; exact summability criterion and strict hierarchy proved. Actual-Wilson intermediate-law uniformity remains the exact open leaf. |
| C07-L7: finite-n/Gram/Gaussian/character testbeds and separators; no toy-to-Wilson leak | `PROVED` testbeds; scope-separated | The 3-point models are genuine finite conditional-expectation models, explicitly labelled as finite models, not Wilson or Gibbs measures. |
| C07-L8: bridge to downstream consumers and exact missing Wilson estimates | `OPEN` (as Wilson estimate) | Exact missing Wilson estimates remain `(H1)` all-tori, `(M1)-(M4)`, and the `A'` diagonal-limit/nontriviality/regularity package. |

Lane control: the seeded ledger's owner-slot column had drifted from the lane board for C07-L5..L8; it was repaired to line-lock the lane board. No sibling claim duplicates the C07-L6 genuine-realization lane at this checkpoint. No thread without a ledger item was accepted.

## 6. Scope and obstruction register

- **`PROVED`:** Theorem R1 (exact 3-point realization), Theorem R2 (genuine tower instantiation, tensor-prefix positivity), S0-S5 exact rational certificates.
- **`COUNTEREXAMPLE`:** the genuine convergent tower violates every power-law `(M1)/(M2)` form; the genuine divergent tower has termwise decay but no uniform positive Cor. 102 rate.
- **`PROVED-CONDITIONAL`:** Cor. 102 consumer under `(SM)` plus `(H1)` and `A'`.
- **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, `A'`, mass gap, continuum existence. The finite-model results in this report are not evidence for a 4D Wilson estimate; they show that the intermediate-law obstruction is intrinsic to the conditional-expectation SDPI axioms, not an artifact of free matrix blocks.

## 7. Credit and provenance

The abstract summability criterion, the two rational tower definitions, and their exact estimates are prior-wave results cited read-only. The 3-point ansatz was explored in an unsubmitted prior-wave verification script for four numeric triples. The new contributions of this verdict are: the general proof of Theorem R1, the square-`M` rational construction, the closed-form projection geometry and exact invariant recovery, the `T>0` and `K'` contraction certificates, the theorem-level instantiation of both towers as genuine conditional-expectation data, the tensor-product prefix positivity certificate, the inherited DAG and constant rechecks, and the campaign adjudication. No external source was used; all code and proofs are self-contained pure standard library.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
