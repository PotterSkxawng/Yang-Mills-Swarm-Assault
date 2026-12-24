# Actual-Wilson Coherence: Opening Map, a Certified Fixed-Star Correction, and Five Concrete Attacks

## Scope

This note surveys the newest openings on actual 4D SU(2) Wilson block-average coherence, weighted coherence `(W)`, seams and character chaos. All positive mathematical statements below are exact finite-dimensional/model-class results for the product-Gaussian or independent-product testbeds, or exact arithmetic. Nothing here proves or refutes actual 4D SU(2) Wilson all-`g`/all-order `R_coh <= C n'^3`; actual-Wilson coherence, weighted coherence, common-mode elimination, uniform fibre margin, M2 transport, mass gap and the Clay problem remain open.

## 1. Weighted coherence and a certified fixed-star correction

The product-Gaussian weighted coherence constant is `K_W^* = 2` (supremum, not attained at finite `n'`). The sharp upper bound follows from the charging/incidence chain

- `D/alpha! <= C/4` (using `p_A <= 1/2`),
- `T_0 >= N_I + C/2` (using `p_A >= 0`),
- incidence `C(n'-1) <= 8 N_I`,
- hence `L = D/T_0 <= C/(4N_I+2C) <= 2/(n'+3)` and, with `R_coh <= n'^3`, `R_w = R_coh L/n'^2 <= 2n'/(n'+3) < 2`.

The matching lower bound is the 8-edge vertex star: for every legal even `n' >= 4`,

`N_I = n'^3(n'+4)`, `D/alpha! = 2n'^3`, `T_0 = n'^3(n'+8)`,
`R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8) -> 2`.

Consequences: Lemma L (`L <= 1/n'` for all mean-zero coarse `g`) is false for `n' > 8`; at `n' = 10`, `L = 1/9 > 1/10` and `R_w = 10/9 > 1`. The earlier weaker upper bound `2 <= K_W <= 12/5` (from `L <= 2/(n'-1)`) is superseded.

**Certified correction.** An earlier illustrative comparison claimed that the 4-star at `n' = 4` gives `1048591/1572608 > 2/3`, beating the star-8 lower value `2/3`. That fraction is the superseded diagonal-only value. The corrected full-Gram 4-star value is

`R_w = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16)`, at `n' = 4`: `1044495/1572608`,

and exact arithmetic gives `2/3 - 1044495/1572608 = 11731/4717824 > 0`, while `1048591/1572608 - 2/3 = 557/4717824 > 0`. Thus the corrected 4-star is below the star-8 lower bound at `n' = 4`; the sharp constant `K_W^* = 2` is unaffected, but the passed-down diagonal-only fraction must not be used in any certificate or consumer constant. The same audit corrects the old 4-star value `1048591/16399` for `R_coh` to `1044495/16399`.

## 2. Map of current openings

| Opening | Established in the cited scope | Still open / exploitable |
|---|---|---|
| Product-Gaussian sharp `C=1` coherence | `R_coh(g) <= n'^3` for all mean-zero coarse `g`, sharp `C=1`; cross-`A` Gram `alpha![p_{A u B} 1(agree) - p_A p_B]`; old `A`-seam orthogonality has counterexample `+1/8` | Actual-Wilson `R_coh <= C n'^3`; product-Gaussian proof uses pathwise product coordinates, Hermite scaling and cut-state sufficiency, which fail/vacuum for Wilson (`beta_W=0`: Haar averaging gives `w_x = 0`; `beta_W != 0`: plaquettes couple paths and cut-state sufficiency fails) |
| Product-law extension and non-abelian testbeds | Every symmetric iid two-half pure-point product law obeys `R_coh <= n'^3` with sharp `C=1`; product-Haar group-product coarse map is exactly degenerate (`T_e = 0`); S3 commutator class spectrum `{1, 2/9}`, single-edge ratio `5/7`; Q8 spectrum `{1,1/5}`, ratio `3/4`; asymmetric-map single-edge ceiling `2` attained | Actual Wilson is not a product law; no Wilson analogue of `A_e`; coupled non-product character Gibbs testbed untested at first interaction order |
| Weighted coherence `(W)` | `K_W^* = 2` in product-Gaussian testbed; star-8 law; Lemma L false for `n' > 8`; seam polynomials | Actual-Wilson weighted coherence, seam orthogonality/decay and common-mode elimination; exact fixed-`n'` maximum bracket |
| Seam conventions | SITE row sum `T_full = 64n'^3 - 216n'^2 + 248n' - 97` (`47, 1535, 7439, 20831, 44783` at `n' = 2,4,6,8,10`); BASE row sum `D_BASE = 96n'^3 - 312n'^2 + 344n' - 129` (`79, 2399, 11439, 31807`); exact difference `D_BASE - T_full = 32(n'-1)^3`; row-sum routes give at best constants `64` (SITE) / `96` (BASE) and need seam-support orthogonality | BASE Wilson boundary-plaquette counts and anchor lists; seam-support orthogonality at `beta_W > 0`; sealing Wilson seam Gram at small `beta_W` |
| Character chaos / intermediate laws | Exact `beta_W^2` trial ratios `R_A = n/(n+1) + beta_W^2/[16(n+1)^2]`, `R_B = 1 - 3/((2n+1)(2n+3)) + beta_W^2 (n+2)(17n+16)/[16(2n+1)^2(2n+3)^2]` (`R_B < 1` at `n=2` iff `beta_W^2 < 42/5`); zero-tail defect law `mu = (1/25) nu_c + (24/25)(1+cos theta)dU` (`r_1 = 6/25`, `r_{2k} = 1/25`, `r_{2k+1} = 0`, `W_n = 0`, non-Wilson); rank-one Gaussian `R_coh(g_c) = M O det Gamma/[V(1+alpha)+O det Gamma]`, `Gamma=[[1+alpha,beta],[beta,1+delta]]`; `beta = 0` gives `R_coh = 0`, every `beta != 0` gives `Theta(n'^4)` and is discontinuous at `beta = 0` (`N=16,V=1,M=16`: `720/47` at `alpha=beta=delta=1`, `15` as `beta->0` for `alpha=delta=0` vs `0` at `beta=0`) | `R_A, R_B` are trial lower bounds, not upper margins; defect-law coherence separation not computed; Wilson cross-mode `Cov(c,d)` not computed |
| Scope and consumer inputs | Conditional transport `kappa <= alpha_D C/n'`, weighted `kappa <= alpha_D K_W/n'^2`; coherence price `K_Gram > K_0 + 3 alpha_D C`; anti-correlated fair bits `R_coh = 2(1-2a)n'^3` (`3/2 n'^3` at `a=1/8`), so marginal counts alone cannot give `C < 2`; Wilson `V_2` ratio `1 - (n'-1)/(n'(2n'-1)) -> 1` and weighted quotient `q_2 = (2n'^2-2n'+1)/[128(n'+1)(n'+3)] < 1/64 -> 1/64` force `C >= 1` | All actual-Wilson inputs remain open: coherence, uniform `alpha_D`, `(SO)/(CM)`, level-uniform SDPI/Gram, thermal/tuned-box inputs, constructive RG, existence |
| External research | No external 4D Wilson coherence theorem exists; the handoff has zero occurrences of "coherence". External items are guards/comparators: Tanaka `2612.04204v1` (CC BY 4.0) disproves non-Abelian Griffiths I/II for 4D SU(3) periodic `M >= 63`; SO(3)/adjoint box counterexample in `arhancanli/yang-mills-mass-gap` `f81981ce12` (no licence, cite-only); Francescato 3D SU(2) `2612.00919v3`/`2612.03348v2` (CC BY 4.0, not 4D); Yi Yu Zenodo `25530047` v10 (SU(3) plaquette certificates, methodology only) | No external coherence input; only guards on non-Abelian monotonicity and centre-blind box tests |

## 3. Five concrete attacks with exact credits

### Attack 1 - Coupled non-product character Gibbs testbed and SCF/marginal-bound boundary

- **Credits:** finite non-abelian coupled spectra and product-Haar degeneracy from the non-Gaussian/product-law lift work; sharp product-law ceiling `2` and non-Gaussian seams `1/32, 2/9, 9/512, 1/384` from the product-law Gram/seam classification; non-lift Lemma (`PG1-PG3` fail; boundary-plaquette counts `{11,12,13}` at `n'=4,6`) from the proof/breach report; anti-correlated fair-bit witness `R_coh = 2(1-2a)n'^3` from the scope contract.
- **Method:** couple the two halves by a local Gibbs weight `exp(beta Re chi(U_p))` on a finite non-abelian group (S3/Q8/A4 or a truncated SU(2) character model), exact rational enumeration on small tori; compute coherence directly from conditional expectations, not from product-law formulas. Test whether `R_coh/n'^3 <= 1` persists at first coupled order, whether a single-edge operator `A_e` exists, and whether the signed cut-channel factorization can hold.
- **Decision test:** an exact rational coupled-group measure with `R_coh/n'^3 > 1` at named `(n', beta)` (a non-product obstruction to product-law-only proofs, not a Wilson counterexample), or a proof that the first-order deformation preserves `C=1` with explicit radius. Guards: no non-Abelian Griffiths monotonicity (Tanaka), no centre-blind box lifts (SO(3) counterexample).

### Attack 2 - Transfer the repaired charging/incidence `L`-chain to Wilson cut states and isolate the first failing lemma

- **Credits:** repaired chain `D/alpha! <= C/4`, `T_0 >= N_I + C/2`, `C(n'-1) <= 8N_I`, `L <= C/(4N_I+2C) <= 2/(n'+3)` from the live weighted-constant adjudication; ray-uniqueness charging proof; SITE/BASE seam row sums and `D_BASE - T_full = 32(n'-1)^3`; Wilson cut-state failure (`{11,12,13}` boundary-plaquette counts) from the proof/breach report.
- **Method:** restate the repaired charging proof with explicit BASE anchors; test for actual Wilson at `beta_W > 0` whether `D <= C/4`, whether incidence stays a purely geometric identity under Wilson admissibility, and which step needs product-law/Gaussian structure. Derive the minimal missing Wilson lemma.
- **Decision test:** a complete lemma-level transfer proof with named hypotheses and constants, or an exact rational non-product/testbed witness identifying the failing step; report the minimal missing input in the consumer register.

### Attack 3 - Rank-one cross-mode / rigidity test for intermediate laws and zero-tail defect mixtures

- **Credits:** rank-one Gaussian theorem `R_coh(g_c) = M O det Gamma/[V(1+alpha)+O det Gamma]` and discontinuity at `beta = 0`; zero-tail defect law `mu = (1/25)nu_c + (24/25)(1+cos theta)dU` with `r_1 = 6/25`, `r_{2k} = 1/25`, `r_{2k+1} = 0`; product-law baseline `C=1`; lower-bound caveat on `R_A, R_B`.
- **Method:** compute the exact coarse-fibre cross-mode coefficient `beta_eff = Cov(c,d)` (or its rank-one projection) for the defect law and mixtures `(1-t)mu_defect + t mu_Wilson(beta_W)` on 2/4-block finite models; compare coherence and single-edge spectra at leading character order (`r_2 = 1/25` vs Wilson `r_2(beta_W)`).
- **Decision test:** exact character-coefficient proof that a proposed coherence constraint fails to distinguish the defect law from Wilson, or a defect-law/mixture witness exceeding the claimed bound at named `(n', beta_W)`. For Wilson, compute `beta_eff` at first order in `beta_W`: nonzero is an obstruction to continuity/interpolation proofs (not to the `C n'^3` inequality).

### Attack 4 - Formalize the repaired `K_W=2` chain, corrected 4-star and product-law theorem; audit statement fidelity

- **Credits:** repaired 49-check weighted-constant adjudication; exact full-Gram weighted formulas and corrected 4-star `1044495/1572608`; 770-check Product-Law Coherence Theorem; 145-check canonical claim ledger; scope contract (anchor ceiling, anti-correlated witness, budget inversion, price lemma `K_Gram > K_0 + 3 alpha_D C`); consumer DAG v2.
- **Method:** formalize in Lean 4 (or a self-contained machine-checkable certificate if Lean is unavailable) the finite rational core: star-8 closed law, corrected 4-star formula, Lemma L witness `n'=10`, incidence/charging chain `D <= C/4`, `T_0 >= N_I + C/2`, `C(n'-1) <= 8N_I`, repair `L <= 2/(n'+3)`, and the Product-Law Coherence Theorem hypotheses/conclusion. Audit axioms, `sorry`, and statement fidelity against the consumer statements (normalization `W = n'^2 Lambda` vs `W_op`, no testbed-to-Wilson upgrade).
- **Decision test:** compiled artifact with zero `sorry`, standard axioms, exact constants (`2n'/(n'+3)`, `1044495/1572608`, `n'=10` witness), or an explicit statement-fidelity mismatch list with corrections.

### Attack 5 - Independent adversarial replication of the repaired `K_W=2` chain with mutation tests

- **Credits:** repaired adjudication 49 checks; 270-check full-Gram weighted audit; 234-check weighted certificate with 5 corruption tests; 42,900-check full-Gram weighted study; 1,419-check independent referee replication (pre-dating the final sharp-constant repair).
- **Method:** independent clean-room exact rational engine (full cross-`A` Gram only): 4-star full vs diagonal `S` at `n'=4,6,8`; star-8 at `n'=4,6,8,10,12`; Lemma L at `n'=10`; collinear `n'=2,4,6`; single-edge `m=1..4`; `V_2`; SITE/BASE seam polynomials; dense RP `720/47`; cross-`A` `+1/8`; repaired chain over all small supports. Mutation tests: replace corrected 4-star by old `1048591/1572608` (must reject), replace `2/(n'+3)` by `2/(n'-1)`/`12/5` as sharp (must reject), break incidence pairing or sign capacity (must reject), swap SITE/BASE seam constants (must reject).
- **Decision test:** all independent checks pass with zero mismatch and every corruption detected; or an exact rational witness `R_w > 2`, `L > 2/n'`, or failing chain step with source citation is reported as an erratum/counterexample.

## 4. Reproducibility note

All arithmetic in Section 1 and the constants in Section 2 were checked with pure Python 3 standard-library exact `Fraction` arithmetic and line-locked source anchors (81 checks, 0 failures). The external handoff check confirms zero occurrences of "coherence" and verifies the cited external anchors. External material is credited with licence/DOI; no unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
