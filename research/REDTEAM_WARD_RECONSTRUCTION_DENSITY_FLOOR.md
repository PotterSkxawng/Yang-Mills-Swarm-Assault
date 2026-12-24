# Adversarial source-fidelity audit of the Ward/F3-reconstruction chain and the actual-Wilson weighted density floor

## Integrator card

- **Exact claims / labels:**
  1. **Ward/F3 from (I2), scalar E1, scalar Wightman reconstruction:** `PROVED-CONDITIONAL` source-fidelity verdict - the proof-level chain is `(I2)+(SD)+(LF) => (FT) => Ward identity/stress tensor => F3`; `H := Hypothesis 10.16 (terminal clustering) => F4 (scalar Hamiltonian gap) + coordinate clustering/(AN)`; `F3 + F4 + annulus + spin-form => scalar E1`; `E1 + (E0'),(E2),(E3) + H => scalar Wightman reconstruction on H_0`. `(I1)` is not an ancestor of Ward/F3/E1/reconstruction. No circularity.
  2. **Source statement-omission note:** the literal statement of Smith's reconstruction theorem (`sec10.tex:446-471`) says “Assume Hypothesis~\ref{hyp:terminal}” only; its proof invokes (E1) (`sec10.tex:194-198`, via `thm:euclidean(ii)`), hence `(I2)` in the ambient setting of `thm:main` / `thm:main-gap`. The inherited chain claims that state reconstruction conditionally on `(I2)+H` are correct; the literal theorem statement is incomplete as a standalone statement.
  3. **Over-coupling clarification (`ERRATUM-CLARIFICATION`):** the linear consumer display in the campaign synthesis (`(H-I1-ext)+(H-OPE-ext) => ... => Ward => F3 ... => reconstruction`) is valid as a sufficient proof route to `(I2)`, not as a logical-dependency statement. Use the two-branch DAG: `(I1)` enters only the OPE branch; Ward/F3/E1/reconstruction use `(I2)` (and `H`), not `(I1)`.
  4. **Actual-Wilson (I1) / weighted density floor:** `OPEN` - no actual-Wilson `(I1)` or atom-mass density floor is proved in the inherited artifacts; the finite-volume block bound `rho_B >= exp(-768 beta n'^4)` is a valid finite-volume positivity bound with `kappa=infinity` obstruction to that route, not an atom-mass floor. `OPEN` verdict survives unchanged.
  5. **Weighted-norm counterexample quantifier erratum (`ERRATUM`, proof repaired):** the sharp counterexample `m=k^2` equal atoms `p=1/k^2`, `w=1/k` proves a uniform `L^1->L^2` norm (`=1`) and uniform `L^2->L^q` norms for `q>=2`, but its `L^1->L^q` norm is `k^{1-2/q}`, which diverges for `q>2`; it therefore does not exhibit a uniform `L^1->L^q` bound for `q>2`. Repair for every finite `q>=2`: choose `k=t^q`, `p=1/k^2`, `w=p^{1-1/q}=t^{-2(q-1)}`; then `||wP_G||_{L1->Lq}=1` while `C_WPD=w/p=t^2 -> infinity` and `w->0`.
  6. **Exact finite-representation erratum (`PROVED` exact computation):** `Hom_{B4}(Sym^m R4 x R4 x V4, V_d)` at `m=0` is `(V0,V4,V5,V6big) = (0,0,53,0)`; at first Taylor order `m=1` it is `(3,40,0,1373)`, and at `m=2` it is `(0,0,526,0)`. Thus “`d_C=0,4,6` automatically forbidden; only `d_C=5` must be subtracted” is an order-zero-only statement: at first order `d_C=0` (mult. 3) and `d_C=4` (mult. 40) reappear in the low parts, and `d_C=6` (mult. 1373) appears in the high part. Minimal subtraction `{0,4,5}` is not reducible to `{5}`. This extends the earlier first-order `d_C=6` erratum.
- **Scope:** exact finite representation theory, source-locked conditional implication audit, exact rational arithmetic, and finite-volume counting. No actual 4D SU(2) Wilson `(I1)`, `(I2)`, `H`/seed, Ward/F3, E1, reconstruction, or mass gap is proved; all remain `OPEN`.
- **Constants certified:** `C_* = 1708/25`, `s_* = 2/137`, `C_*s_* = 3416/3425`, `1-C_*s_* = 9/3425`, `3/274+1/274=2/137`; `26311/10^7 < log(3425/3416) < 26312/10^7`; Smith `b_k,c_k` rational inequalities and printed differences; `(n'+1)^4 <= 16 n'^4` (`24(n'+1)^4 <= 384 n'^4`, `2*384=768`, `768*2^4=12288`); channel raw identities `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)`, `raw(m=2,w=7,d=6)=L^2(1-a)/(L-1)`, `raw(m=2,w=7,d=5)=L^2N`, `raw(m=1,w=6,d=4)=a^{-2}L^2(1-a)/(L-1)`; threshold `m_min = 5+floor(kappa)`.
- **Files:** `REPORT.md`, `redteam_c14.py`, `redteam_c14.log` (**TOTAL PASS 341 FAIL 0**).
- **One-line public summary:** Line-locked audit confirms the conditional Ward/F3/E1/scalar-reconstruction dependency chain and flags one source statement omission, one over-coupled display, a repaired weighted-norm counterexample quantifier, and new first-order B4 channel multiplicities that force the full `{0,4,5}` subtraction.
- **Opening exploited:** Smith TeX locators (`sec01`, `sec05`-`sec10`), the inherited synthesis and weighted-OPE/consumer reports, and the campaign lane definitions.
- **Ledger item moved:** L4 (Ward/F3 from `(I2)`, gap clustering, scalar reconstruction): source-fidelity survival verdict + explicit source-statement note + over-coupling erratum + new exact first-order channel erratum. L1 (actual-Wilson `(I1)`/weighted density floor): `OPEN` survives; finite-volume bound and weighted-norm formulas verified; weighted-norm counterexample quantifier erratum repaired.

---

## 1. Verdict card

| # | Claim | Label | Evidence |
|---:|---|---|---|
| 1 | `(I2)` alone (with standing `(SD),(LF),(CAL)` and local fields) gives `(FT)` and Ward identity/stress tensor `T`, hence `F3`; `H` is not used | `PROVED-CONDITIONAL` (source audit) | Smith `sec07.tex:2098-2109`, `sec07.tex:2690-2737`, `sec08.tex:958-966` |
| 2 | `H` = Hypothesis 10.16 = terminal clustering; `H` gives `F4` (scalar Hamiltonian gap) and coordinate-direction clustering/`(AN)`; equivalence with the spectral gap is `thm:rate` | `PROVED-CONDITIONAL` | Smith `sec09.tex:834-840`, `sec09.tex:905-946`, `sec08.tex:967-976`, `sec09.tex:4803-4843` |
| 3 | Scalar Euclidean covariance `E1` follows from `(I2)+H` (via `F3, F4, (AN)`, annulus, spin-form); `E1` is not an extra independent input | `PROVED-CONDITIONAL` | Smith `sec08.tex:981-1029`, proof `1064-1137`; `sec10.tex:194-198` |
| 4 | Scalar Wightman reconstruction on `H_0` holds conditionally on `(I2)+H` plus standing OS data; literal theorem statement omits `(I2)` | `PROVED-CONDITIONAL` + source-statement note | Smith `sec10.tex:446-471`, proof `473-534`; ambient `sec01.tex:79-93,185-291` |
| 5 | The linear consumer display coupling `(I1)` to Ward/F3/reconstruction over-couples; `(I1)` is only in the OPE branch | `ERRATUM-CLARIFICATION` | Smith `sec01.tex:253-255,272-286`; certified DAG section F |
| 6 | Actual-Wilson `(I1)` and atom-mass/operator-representative density floor | `OPEN` (survives) | Smith `sec06.tex:2867-2875`; no Wilson proof in inherited artifacts |
| 7 | Finite-volume Wilson block density `rho_B >= exp(-768 beta n'^4)` and `kappa=infinity` positivity-route obstruction | `PROVED` finite-volume / abstract obstruction | counting certificate section E; Smith-compatible Wilson action bounds |
| 8 | Weighted conditional-expectation norm formulas; counterexample to uniform finite-`q` norm implying floor | `PROVED` formulas; `ERRATUM` + repaired counterexample for `L^1->L^q`, `q>2` | certificate section B/G |
| 9 | First-order B4 channel multiplicities `(V0,V4,V5,V6big)_{m=1} = (3,40,0,1373)` | `PROVED` exact finite representation + `ERRATUM` to the “only `d_C=5`” claim | certificate section A |
| 10 | Seed/doubling constants and rational `log(3425/3416)` bracket | `PROVED` exact rational arithmetic | certificate section C |
| 11 | Exact channel raw factors, sigma thresholds, minimal cutoff `m_min=5+floor(kappa)` | `PROVED` exact rational algebra | certificate section D |

---

## 2. Source-locked audit of the Ward/F3/E1/reconstruction chain (L4)

### 2.1 What Smith actually assumes

- **`(I1)`** is the joining-scale history-weighted local-norm assertion of `s06:rem:UVL` (`sec06.tex:2851-2876`, used in `s06:thm:ope` `4763-4789`): conditional expectations of born coefficients in the joining-scale history-weighted local insertion norm of `s06:eq:joint-size` (`sec06.tex:4813-4817`). The remark explicitly states that the averaged estimate and the tower property do **not** imply it; “the history-weighted norm has to be produced by the density/operator representative and its scalar cavities” (`sec06.tex:2867-2875`). It is not used in the scalar short-distance law (`sec06.tex:2909-2911`) or the averaged results. This confirms the `OPEN` scope in the inherited reports.
- **`(I2)`** is the increment-birth bound `(IB)` assumed in `s07:prop:FT` (`sec07.tex:2098-2109`): `|Cov_{mu_a}(F_pi,D_j)| <= C_{pi,eta}||chi||_{C^3}L^{(1+eta)(j-N)}||I_j||_j/||chi||_inf`, `0<=j<N`, for some `eta in (0,1)`. `sec01.tex:91-92` takes exactly this as input for the stress tensor; `sec01.tex:254-255` says `(I2)` is used only through `(FT)` and enters (d).
- **Hypothesis 10.16** in the older printed numbering is the current label `hyp:terminal` (“Terminal clustering”, `sec09.tex:834-840`); `sec01.tex:293-308` explains it as the native long-time decay test on the Wilson laws. By `thm:rate` (`sec09.tex:905-946`) it is equivalent to `ker H = C Omega`, `spec H subset {0} U [m,infty)` for some `m>0`, with all rates `0<m<=Delta_perp`.
- **Ward/F3:** `thm:ward` (`sec07.tex:2690-2737`) assumes the hypotheses of `thm:local-fields(ii)` and `(I2)`; under them `(SD),(CAL),(LF),(FT)` hold (`sec07.tex:2691-2695`), and it constructs `T_{mu nu}=x A_{mu nu}+y delta_{mu nu}A_{mu mu}+z delta_{mu nu}S` with the scalar-sector Ward identity, conservation away from insertions, canonical flux normalization, and nontriviality. `F3` (`sec08.tex:958-966`) is precisely `thm:ward(1)` on scalar-sector lists. No `H`/`hyp:terminal` appears in these hypotheses.
- **`F4` (gap) and coordinate clustering:** `F4` (`sec08.tex:967-976`) holds under `hyp:terminal` and comes from `thm:mass-gap(i)`; `thm:mass-gap(i)` uses only `thm:rate` and the spectral theorem (`sec09.tex:4803-4812,4837,4846-4849`). Coordinate-direction clustering `(iii)` and the arbitrary-word `(iv)` rate-`m/2` bound use in addition only translation invariance and `B_4` covariance (`sec09.tex:4837-4842`).
- **Scalar `E1`:** `thm:euclidean(ii)` (`sec08.tex:981-1029`) assumes `hyp:terminal` for (ii)-(iv); its proof (`sec08.tex:1064-1137`) uses `F3` for the twisted identity (`1096-1100`), `F4` for the scalar gap (`1070-1084`), clustering/`(AN)` (`1086-1094`), annulus, and spin-form (`1102-1105`). It yields `S_n(tau_y(R.f))=S_n(f)` for `f in S_{n,neq}` and scalar-sector lists. Thus proof-level inputs are `(I2)+H` (plus standing local-field/OS data); `E1` is derived, not assumed.
- **Reconstruction:** `s10:os-axioms` (`sec10.tex:103-151`) proves `(E1)` at `sec10.tex:194-198` directly from `thm:euclidean(ii)` under `hyp:terminal`; `(E0'),(E2),(E3)` are proved in the same proposition without `H`. `s10:reconstruction-thm` (`sec10.tex:446-471`) then invokes the Osterwalder-Schrader reconstruction from `(E0'),(E1),(E2),(E3)` (`sec10.tex:473-534`), including uniqueness of the vacuum via `ker H=C Omega` (`532-534`). Therefore, at proof level, `s10:reconstruction-thm` needs `(I2)` through `(E1)` plus `H`; this matches the inherited conditional statements.

### 2.2 No circularity

The proof-level DAG is acyclic (certificate F, 35 edges, 20 nodes, Kahn order length equals node count). `F4` uses only `H` + `thm:rate`; coordinate clustering/`(AN)` uses only `F4` + translation + `B_4`; `F3` uses only `(I2)` + standing frame propositions, not `H` or `E1`; `E1` uses `F3+F4+(AN)`; reconstruction uses `E1` and `H` plus OS axioms. `(I1)` has edges only to `OPE`; it is not in the ancestor sets of `WARD`, `F3`, `E1`, `RECON`, or `WIGHTMAN`. The certificate checks these non-reachabilities explicitly (F2, F5, F7).

### 2.3 Source-fidelity notes and errata

- **L4-N1 (statement omission, not chain refutation):** `s10:reconstruction-thm` lines `447-449` print “Assume Hypothesis~\ref{hyp:terminal}, with a rate `m>0` as in Theorem~\ref{thm:main-gap}” without naming `(I2)`. Its proof uses `s10:os-axioms(E1)`, which is `thm:euclidean(ii)` and hence uses `F3` from `thm:ward` (`(I2)`). Read literally as a standalone theorem, the statement omits `(I2)`; read inside `thm:main-gap` (“In the setting of Theorem~\ref{thm:main}”, which includes `(I2)`) it is correct. The inherited reports already state reconstruction conditionally on `(I2)+H`, so no correction to their conditional theorems is needed; this note records the exact source status. Label: source-fidelity note (literal theorem statement incomplete as standalone).
- **L4-N2 (`ERRATUM-CLARIFICATION`, over-coupling):** the campaign-synthesis consumer display writing `(H-I1-ext)+(H-OPE-ext) => ... => Ward => F3 ... => reconstruction` presents a sufficient proof route to `(I2)` as if it were the logical dependency order. In Smith, `(I1)` occurs only in the OPE theorem; `(I2)` is the direct input to `(FT)`/Ward/F3; reconstruction uses `(I2)+H`, not `(I1)`. Use the two-branch DAG. The later consumer report already flags the analogous over-coupling in older displays; this audit extends that correction to the campaign-synthesis display and certifies the two-branch ancestors.

---

## 3. Actual-Wilson (I1) / weighted density floor (L1)

### 3.1 Survival and scope

Smith's `(I1)` remains `OPEN`; nothing in the inherited finite-volume or weighted-norm arguments proves it. The finite-volume block density calculation is a valid bound for the conditional density of block links with respect to product Haar, but it is not an atom-mass probability floor for the coarse fields and does not produce the history-weighted norm.

**Theorem (finite-volume block bound; `PROVED`, finite volume).** For SU(2) Wilson action `S=beta sum_p (1 - 1/2 Tr U_p)` with `beta>=0`, block `B` of `n'^4` sites, `U_B` links touching `B`: every plaquette weight lies in `[0,2]` (since `Tr U_p in [-2,2]`), so `0<=S_B<=2 beta N_P(B)`; the number of links touching `B` is at most `4(n'+1)^4`, each lies in 6 plaquettes, giving `N_P(B)<=24(n'+1)^4 <= 384 n'^4`; hence `rho_B(U_B)=e^{-S_B}/int e^{-S_B'} >= e^{-2 beta N_P(B)} >= exp(-768 beta n'^4)`. The certificate verifies the integer inequalities for `n'=1..20`, equality `24*16=384` at `n'=1`, and `768*(2n)^4=12288 n^4`.

The inference that bounded-action positivity alone gives only an inverse-scale exponential (`kappa=infinity` in the power classification) is correct as an obstruction to that particular route; it does not assert that the actual Wilson RG weight has no better floor. Actual Wilson density/operator-representative floor: `OPEN`.

### 3.2 Weighted-norm formulas and repaired counterexample (`ERRATUM`)

For a finite filtration with `G`-atom masses `p_A` and `G`-measurable weight `w_A>=0`, the sharp operator norms are:
`||w P_G||_{L1->Linf}=max_A w_A/p_A` (the only norm giving the pointwise domination `w<=C p_G`), `||w P_G||_{L1->Lq}=max_A w_A p_A^{1/q-1}` for `1<=q<infty`, `||wP_G||_{L2->L2}=max_A w_A`, and `||wP_G||_{L2->Lq}=max_A w_A p_A^{1/q-1/2}` for `2<=q<=inf`. These formulas are correct (certificate G and the exact finite checks in B).

**Erratum:** the original counterexample family `m=k^2` equal atoms `p=1/k^2`, `w=1/k` has `L^1->L^q` norm `w p^{1/q-1}=k^{1-2/q}`. This is `1` at `q=2` and `<=1` for `1<=q<=2`, but **diverges as `k^{1-2/q}` for `q>2`**. Hence that family does not establish a *uniform* `L^1->L^q` bound for `q>2`; the sentence claiming it covers “all finite `q`” needs the following repair.

**Repaired family:** for any finite `q>=2` and `t>=2`, let `k=t^q`, `m=k^2` equal atoms, `p=1/k^2`, and `w=p^{1-1/q}=t^{-2(q-1)}`. Then `w p^{-(q-1)/q}=t^{-2(q-1)} * t^{2(q-1)}=1` exactly, while `C_WPD=w/p=t^2 -> infinity` and `w->0`. Certificate B checks exact rational identities for `q=2,3,4,5` and `t=2,3`. The conclusion (no finite-`q` averaged norm implies the pointwise floor) survives; only the quantifier on the original family is corrected. The original family does give uniform `L^2->L^q` (`q>=2`) and `L^2->L^2` norms `<=1` (certificate B8-B9).

**Minor wording note:** a finite `c_eff` large-field weight of the form `exp[-c_eff (log(1/s))^{p_0}]` with `p_0>1` has power exponent `kappa_* = 0`, but describing it as “logarithmic loss” understates its strength; it is stretched-exponential/super-logarithmic in `log(1/s)`. The power classification `kappa_*=0` is unaffected.

---

## 4. New exact finite-representation erratum (first-order channels)

Independent 384-element `B_4` character summation (pure integer arithmetic; certificate A) gives (`V0=trivial`, `V4=Sym^2(Lambda^2 R4)` dim 21, `V5` dim 120, `V6big` dim 780):

```
Hom_{B4}(Sym^m R4 x R4 x V4, Vd)
m=0:  V0=0,  V4=0,   V5=53,  V6big=0
m=1:  V0=3,  V4=40,  V5=0,   V6big=1373
m=2:  V0=0,  V4=0,   V5=526, V6big=0
m=3:  V0=12, V4=193, V5=0,   V6big=6841
m=4:  V0=0,  V4=0,   V5=1839,V6big=0
m=5:  V0=31, V4=533, V5=0,   V6big=19142
```

The `m=0` row confirms the order-zero selection (0,0,53,0). At first Taylor order `m=1`, however, the channels `d_C=0` (multiplicity 3) and `d_C=4` (multiplicity 40) are nonzero in the low-grade dictionary modules `V0,V4`, while `d_C=5` vanishes and `d_C=6` is nonzero with multiplicity 1373. At `m=2`, `d_C=5` is nonzero with multiplicity 526. Consequently:
- the statement “`d_C=0,4,6` automatically forbidden; exact coincident subtraction needs to remove only `d_C=5`” is valid only at order zero (`m=0`);
- for the full Taylor/Ward source, the first-order low parts contain `d_C=0,4` channels and the first-order high part contains `d_C=6`; the minimal subtraction set remains `{0,4,5}`, not `{5}`;
- the earlier reported first-order `d_C=6` erratum is confirmed and extended with the exact low-grade multiplicities `(3,40)`.

This is `PROVED` finite representation theory; exact channel raw-factor identities and the threshold `m_min=5+floor(kappa)` are re-verified in certificate D.

---

## 5. Certified checks

Run `python3 redteam_c14.py` (pure Python 3 standard library, deterministic, no file reads). Log: `redteam_c14.log`, **TOTAL PASS 341 FAIL 0**.

- **A (B4 characters):** 384 signed permutation matrices; dims `(4,21,120,780)`; `Lambda^2` irreducible; Hom table `m=0..5` into `V0,V4,V5,V6big`; integrality assertions; new first-order multiplicities 3 and 40; 1373; 526; 6841; 19142.
- **B (weighted norms):** exact original-family norms; divergence for `L^1->L^4`; repaired family for `q=2,3,4,5`; `L^2->L^q` bounds.
- **C (seed constants):** exact `C_*,s_*` products; `3/274+1/274`; all Smith `b_k,c_k` inequalities; all four printed `c_k` differences and three printed `b` differences; exact atanh-series bracket for `log(3425/3416)`.
- **D (channel algebra):** exact raw-factor identities for `L=3,5,7`, `N=1,2,3,5`; threshold `sigma_worst<2 iff w>=6 and m>=m_min`; `m_min=5+floor(kappa)`; endpoint window arithmetic.
- **E (finite-volume count):** `24(n'+1)^4 <= 384 n'^4` for `n'=1..20`; equality at `n'=1`; `2*384=768`; `768(2n)^4=12288n^4`.
- **F (proof-level DAG):** acyclicity; Ward/F3 ancestors exclude `I1,H` and include `I2`; `E1` ancestors include `I2,H` and exclude `I1`; reconstruction ancestors include `I2,H,E1` and exclude `I1`; proof-level reconstruction needs `E1`, while the literal source statement omits `I2`.
- **G (norm example):** exact finite-atom sharp constants.

---

## 6. Final labels and open leaves

- `PROVED` (finite/exact): B4 character table incl. new `m=1` multiplicities `(3,40,0,1373)`; exact channel raw identities and sigma threshold; seed/doubling rational constants and log bracket; finite-volume counting; weighted norm formulas; proof-level DAG acyclicity.
- `PROVED-CONDITIONAL` (source-fidelity): `(I2) => F3`; `(I2)+H => E1`; `(I2)+H => scalar Wightman reconstruction on H_0`; seed+dyadic sides => `H`.
- `ERRATUM`: weighted-norm original counterexample coverage for `L^1->L^q`, `q>2` (repaired); “only `d_C=5` subtraction” beyond order zero (corrected by exact B4 table); over-coupled linear consumer display (`ERRATUM-CLARIFICATION`). Source-fidelity note: literal reconstruction theorem statement omits `(I2)` though the ambient proof reads it in the `(I2)` setting.
- `OPEN`: actual 4D SU(2) Wilson `(I1)` (history-weighted joining-scale local norm), actual-Wilson weighted atom/density/operator-representative floor, `(H-OPE-ext)` with exact coincident subtraction and bounded subtraction map, `(I2)` on the Wilson trajectory, `H = hypothesis:terminal`/seed `D_N(h;l_0)<=2/137`, frame/nonscalar `E1` extra `(SD)`/Ward/`(AN)` inputs, sharp-time fields/spatial-coincidence contacts, actual Ward/F3/E1/reconstruction theorems for Wilson, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
