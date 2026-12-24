# Exact Testbed Certification of the Cross-A Gram, A-Seam Orthogonality, and Finite-n Boundaries

## Integrator card

- **Exact claims / labels**
  1. **Product-Gaussian cross-A Gram identity, zero pattern, sign law, fixed-A spectrum, A-seam counterexample** - `PROVED` (product-Gaussian testbed only). Independent exact Hermite/Wick verification of `E[W_{A,sigma}W_{B,tau}]/alpha! = p_{A∪B} 1[agree] - p_A p_B` on 121,240 state pairs (k≤4); zero pattern `K=0 iff A∩B=∅` and sign law on 121,240 pairs; fixed-A blocks `K_A = p_A I - p_A^2 J` on 219 blocks, zero mode iff all masses on A equal 1; explicit A-seam witness `<W_{e,+},W_{ef,++}>=1/8`, incompatible `-1/8`, norms `1/4, 3/16`, same-A opposite sign `-1/16`.
  2. **Non-universality of the cross-A Gram formula over finite-group Haar product laws** - `COUNTEREXAMPLE` (finite-group Haar Z₂ testbed; exact). For two iid uniform group halves x₀,x₁ and coarse c=x₀+x₁, each half is independent of c, hence for every mean-zero coarse g, `E[g(c)|x_σ]=E[g]=0` and all block averages vanish (`W_x=0`, `D=0`). Then Gram is 0 while the product-Gaussian formula predicts nonzero diagonal `p_A(1-p_A)>0`; verified by exhaustive fine-space enumeration for Z₂, k=1,2. So the Gram identity is not a universal consequence of product structure/positivity.
  3. **Non-Gaussian extension of the Gram identity and n'=2 boundary** - `PROVED` (finite Rademacher-sum product testbed). With two iid Rademacher halves s₀,s₁∈{±1}, coarse `C=s₀+s₁`, and `g_S=∏ C_e`, the block averages obey `K_{(A,σ),(B,τ)} = 2^k [p_{A∪B}1[agree]-p_Ap_B]` with `p=1/2`, verified by brute-force fine-space Gram for k=1,2,3 (all states) and proved for general k from local moments. Coherence ratios coincide with the product-Gaussian m=1 law: collinear adjacent pair gives `R_coh=24/11` at n'=2, `R_coh=64` at n'=4, `216` at n'=6; A-seam orthogonality still fails (`<W_{e,+},W_{ef,++}>=1/2`, norms 1 and 3/4). Thus (G) and the n'=2 `24/11` boundary are not Gaussian-exclusive, but they are law-specific (Haar law fails).
  4. **Finite-n / wrapping / low-D certification** - `PROVED` (product-Gaussian finite torus). Single-edge law `R_coh/n'^3=(2^m-2)/(2^m-1)` and per-sign cut count `n'^3` verified on 160 torus cases (no-wrap and wrapping M=5..12) plus low-D d=1,2,3 (count `n'^{d-1}`); collinear n'=2 exact states `{(1,0):8,(2,2):8,(3,1):8}`, `R=24/11`, `R_w=1/10`, `L=11/60`; n'=4,6 saturation `R=n'^3`; aligned transverse n'=4 `R/n'^3=1/11`, n'=6 `4/21`; compact exhaustive pairs (720) and triples (112) satisfy `R≤n'^3` and saturation↔singleton predicate with zero mismatches; wrapping M=6,n'=4 adjacent pair has state `A={e,f}` count 64, `R=64` non-singleton saturation; odd M=5,n'=4 adjacent pair is degenerate (`D=0`); M≤n' degenerate (`D=0`).
  5. **Prior-package audit** - the earlier certification script in the C05 computation lane, when re-run from its current on-disk state, passes `TOTAL PASS=184859 FAIL=0 elapsed=37.0s`; however its stored log was a stale 95-line partial run ending in `ZeroDivisionError`, and no companion report existed. A clean regenerated log and this independent certificate supersede that gap.
  6. **Canonical coherence claim ledger (L1-L8 touched claims)** - table below; all actual 4D SU(2) Wilson inputs remain `OPEN`.
- **Scope:** Every positive result is an exact finite-dimensional theorem or exact finite arithmetic for a named non-gauge testbed: 4D straight-path product-Gaussian coherence, a finite Rademacher-sum product law, or a finite-group Haar product law. None is an actual 4D SU(2) Wilson proof or counterexample. Actual Wilson coherence, weighted coherence, seams/common-mode, M2 transport inputs, and mass gap remain `OPEN`; only the conditional algebra of the consumer chain is inherited.
- **Constants:** `K_{e,ef}=1/8` (Gaussian), `-1/8`, norms `1/4, 3/16`, same-A `-1/16`; Rademacher-sum `K=2^k[p_{A∪B}1[agree]-p_Ap_B]`, witness `1/2`, norms `1, 3/4`, same-A `-1/4`; `R_coh(n'=2 collinear)=24/11`, `R_w=1/10`, `L=11/60`; `R/n'^3=1/11,4/21` (transverse), single-edge ratio `(2^m-2)/(2^m-1)`; wrapping M=6,n'=4 state count 64, `R=64`.
- **Files:** `certify.py` (pure Python 3 stdlib, exact `Fraction`/`Q(√2)`, deterministic, reads no files), `checks.log` (`TOTAL PASS=250201 FAIL=0 elapsed=154.9s`), `audit_w39_091_certify.log` (regenerated prior-script log), `CLAIM.md`, `probe.py` (targeted wrapping-state probe).
- **One-line public summary:** Exact testbed certification confirms the product-Gaussian cross-A Gram and sealed A-seam counterexample, proves a finite non-Gaussian product law shares the Gram formula while finite-group Haar laws degenerate, and audits the finite-n, wrapping, and n'=2 saturation boundaries with explicit non-Wilson scope flags.
- **Opening exploited:** the repaired product-Gaussian coherence Gram and the L3/L7 certification lane (cross-A Gram identity, old A-seam orthogonality status, canonical claim ledger, finite-n/torsion/boundary checks); extended by new finite non-Gaussian and finite-group exact testbeds.
- **Ledger item moved:** C05-L3 primary (cross-A Gram scope/universality, A-seam orthogonality status, canonical ledger) and C05-L7 secondary (finite-n/wrapping/low-D boundaries); feeds C05-L5 non-Gaussian coherence classification.

---

## 1. Audit of inherited L3/L7 claims and prior certification package

Inherited seeds: product-Gaussian cross-A Gram `K/alpha! = p_{A∪B}1[agree]-p_Ap_B`, the A-seam counterexample (`+1/8` on `A={e}`, `B={e,f}` for masses `(1,1)`), the `n'=2` collinear boundary `R_coh=24/11=(3/11)n'^3`, `R_w=1/10`, `L=11/60`, and wrapping saturation phenomena.

Audit findings:
- The earlier C05 computation script's stored log was a stale partial log (95 lines) terminating in `ZeroDivisionError: Fraction(0,0)` inside its wrapping section; no `REPORT.md` accompanied it. Re-running the current script on disk completes: `TOTAL PASS=184859 FAIL=0 elapsed=37.0s` (saved as `audit_w39_091_certify.log`). Its current sections A-G cover local Hermite moments, zero/sign law, sign-block spectrum, PSD/rank tables, exhaustive no-wrap pairs/triples, wrapping/odd torus, and finite-alphabet cylinder variance.
- Targeted recheck of its wrapping case M=6, n'=4, adjacent pair gives state `(mask=3, signbits=2)` count 64, `R=64`, non-singleton saturation for masses `(1,1),(2,1),(2,2)`. Our independent implementation below confirms these values and also records that the odd torus M=5 adjacent pair is degenerate (`D=0`), which must not be reported as a ratio.
- No line-locked canonical claim ledger had been delivered as a single consumer-ready table; Section 4 supplies one.

## 2. Independent exact certification (product-Gaussian testbed)

All checks are in `certify.py`; `checks.log` records every printed verdict. `TOTAL PASS=250201 FAIL=0`.

**Section A (Hermite/Wick Gram).** Builds `He_m((x+y)/√2)` and `λ_m He_m(y)`, `λ_m He_m(x)` as exact polynomials in two independent standard Gaussian halves over `Q(√2)`; computes exact Wick expectations by double factorials; verifies local moments for `1≤m≤5` and the cross-A Gram formula on every state pair for k≤4 (masses 1..3 for k≤3, 1..2 for k=4): 121,240 pairs. Explicit witnesses: `<W_{e,+},W_{ef,++}>=1/8`, disagree `-1/8`, norms `||W_e||²=1/4`, `||W_{ef}||²=3/16`, same-A opposite sign `-1/16`.

**Section B (zero pattern, spectrum).** Exhaustive 121,240 pairs verify: `K=0 iff A∩B=∅`; if `A∩B≠∅`, compatible signs give `K=p_Ap_B(1/p_{A∩B}-1)>0`, incompatible signs give `K=-p_Ap_B<0`. Every nonempty fixed-A block (219 blocks, k≤3) satisfies `K_A=p_A I-p_A^2 J`; eigenvalues `p_A` (multiplicity `2^|A|-1`) and `p_A(1-2^|A|p_A)` (multiplicity 1); the latter vanishes iff every `m_e=1` on A (45 such blocks).

**Section C (finite-n/torsion/wrapping/low-D).** Modular torus cube enumeration with endpoints `2·base` and `2·base+e_μ`; direct candidate generation and modular containment. Verified:
- Single edge: `R_coh/n'^3=(2^m-2)/(2^m-1)`, per-sign cut anchors `n'^3`, on 160 torus cases (M=24 no-wrap; M=5,6,7,8,9,10,12 wrapping; n'=1..4; m=1..5). Low-D d=1,2,3: per-sign cut anchors `n'^{d-1}` and the same ratio, 36 cases. Degenerate M≤n' gives empty cut set, `D=0`.
- Collinear adjacent pair: n'=2 states `{(1,0):8,(2,2):8,(3,1):8}`, `NI=16`, `R=24/11`, `R_w=1/10`, `L=11/60`; n'=4 masses (1,1),(2,1),(2,2) and n'=6 masses (1,1),(2,2): two single-edge states count `n'^3` each, `R=n'^3`, singleton predicate true.
- Aligned transverse pair: n'=4 `R/n'^3=1/11`, n'=6 `4/21`.
- Compact exhaustive no-wrap pairs (16-edge universe, 720 cases, n'=2,3,4, masses (1,1),(2,1)): `R≤n'^3` always, saturation matches `pred_singleton` with 0 mismatches (16 saturated); chain triples (8-edge chain, 112 cases, n'=3,4): 0 mismatches (10 saturated).
- Wrapping M=6,n'=4 adjacent pair masses (1,1),(2,1),(2,2): state `A={e,f}`, count 64, `R=64`, non-singleton (the wrapping cube cuts both paths and no cube cuts just one). Exhaustive compact wrapping pairs: M=6 valid 120, max R=64, 4 saturated all non-singleton; odd M=5 valid 116, max R=1584/35≤64, 0 over. Odd M=5,n'=4 adjacent pair itself has `NI=320`, no cut states, `D=0`.

## 3. New non-Gaussian / finite-group testbeds

### 3.1 Rademacher-sum finite product law (positive non-Gaussian extension)

Take two iid uniform Rademacher halves `s₀,s₁∈{±1}` per edge; coarse variable `C=s₀+s₁∈{-2,0,2}` (mean 0, variance 2); coarse observable on support S: `g_S(C)=∏_{e∈S}C_e`. Conditional on one outside half `s_{e,σ}`, `E[C_e|s_{e,σ}]=s_{e,σ}`; conditional on C_e, `E[s_{e,σ}|C_e]=C_e/2`. Hence for a valid cube state `(A,σ)`:

`W_{A,σ} = ∏_{e∈A} s_{e,σ} ∏_{e∉A} C_e - 2^{-|A|} ∏_{e∈S} C_e`.

Local moment table: per edge, `E[s_σ s_τ]=δ_{στ}`, `E[s_σ C]=1`, `E[C²]=2`, and the analogous mixed moments with the `C/2` factor; each local expectation is exactly twice the product-Gaussian p=1/2 local expectation, giving

`E[W_{A,σ}W_{B,τ}] = 2^k [p_{A∪B}1[agree]-p_Ap_B]`, `p=1/2`, `α!=1`.

Brute-force exact fine-space (4^k configs) checks for k=1,2,3 verify the closed W formula on every config and the Gram matrix on all state pairs (4, 64, 676 entries). Explicit seam values: `<W_{e,+},W_{ef,++}>=1/2`, disagree `-1/2`, norms 1 and 3/4, same-A opposite `-1/4`. Because both numerator and denominator scale by `2^k`, coherence ratios equal the product-Gaussian m=1 law: collinear adjacent n'=2 `R=24/11`, n'=4 `R=64`, n'=6 `R=216`. **Conclusion:** the Gram formula and the n'=2 boundary extend beyond Gaussian distributions, so they are not Gaussian-exclusive; but they are still law-specific.

### 3.2 Finite-group Haar product law (obstruction to universality)

Let G be any finite group, x₀,x₁ iid uniform in G, coarse c=x₀+x₁ (or product), and g any mean-zero coarse function. Because the other half is uniform, x_σ is independent of c; therefore `E[g(c)|x_σ]=E[g(c)]=0`, so every block average `W_x=P P'_x Jg` is identically zero for every cube state and `D=0` (no coherence ratio exists). Direct fine-space brute force for G=Z₂ at k=1,2 confirms all mean-zero coarse g (1 and 3 basis functions) give `W≡0`, Gram 0. Yet the product-Gaussian formula predicts diagonal `p_A(1-p_A)>0`; hence (G) is **false** as a universal identity over finite-group product laws. This is an exact structural obstruction to naive finite-group character lifts of the Gaussian coherence mechanism, not a Wilson statement.

### 3.3 Scope flags (no toy-to-Wilson overclaim)

- Product-Gaussian, Rademacher-sum, and finite-group Haar models are non-gauge testbeds; none is 4D SU(2) lattice gauge Wilson theory.
- The Haar degeneracy does **not** refute actual Wilson coherence; it only shows that a naive finite-group character/Fourier analogue cannot replace shared-link Wilson structure.
- The Rademacher-sum Gram identity does **not** prove actual Wilson coherence or the actual-Wilson `n'=2` boundary; it shows the identity is not uniquely Gaussian, while its failure for Haar laws shows it requires specific local-moment structure absent in that toy.
- The A-seam counterexample refutes any proof step assuming universal `A≠A' ⇒ <W_A,W_A'>=0` in the product-Gaussian/testbed class; actual-Wilson seam status remains `OPEN`.

## 4. Canonical coherence claim ledger (line-locked, scope explicit)

| Item | Claim | Label | Scope | Evidence / credit |
|---|---|---|---|---|
| L1 | Product-Gaussian all-g/all-order `R_coh≤n'^3`, sharp `C=1` | PROVED | product-Gaussian testbed only | earlier report §1.2-1.3; earlier report; earlier report §1; earlier report §A-E; this report §2 |
| L1 | Actual 4D SU(2) Wilson `R_coh≤C n'^3` all g/orders | OPEN | actual Wilson | report/C05 DOSSIER; report/C05 LEDGER C05-L1 |
| L2 | Weighted (W); 4-star/8-star laws; `K_W≥2` sup; Lemma L false for n'>8 | PROVED/ERRATUM | product-Gaussian testbed only | earlier report §2.1-2.3; report/C05 DOSSIER |
| L2 | Sharp `K_W` and actual-Wilson weighted (W) | OPEN | testbed upper / actual Wilson | report/C05 DOSSIER |
| L3 | Cross-A Gram `K=α![p_{A∪B}1(agree)-p_Ap_B]` | PROVED | product-Gaussian testbed only | earlier report §0; earlier report §1.2; earlier report §A; this report §2 |
| L3 | Universality of (G) over product laws | COUNTEREXAMPLE | finite-group Haar Z₂: W≡0, D=0, (G) predicts nonzero diagonal | this report §3.2 |
| L3 | Non-Gaussian (G) with p=1/2 up to `2^k` | PROVED | Rademacher-sum finite product law | this report §3.1 |
| L3 | Zero pattern / sign law / fixed-A spectrum | PROVED | product-Gaussian testbed only | earlier report §B-C; this report §2 |
| L3 | A-seam orthogonality `A≠A'⇒<W_A,W_A'>=0` | COUNTEREXAMPLE | product-Gaussian: `+1/8`; Rademacher-sum: `+1/2` | earlier report; earlier report; earlier report; this report §2-3 |
| L3 | Finite-group Haar character block averages | COUNTEREXAMPLE | finite Z₂/Z_q Haar testbed: `W_x=0` identically | this report §3.2 |
| L3 | Actual-Wilson cross-A Gram / seam status | OPEN | actual 4D SU(2) Wilson | earlier report §2.4; report/C05 LEDGER C05-L3 |
| L4 | Transport `κ≤α_D C/n'`, seam polynomials | PROVED-CONDITIONAL | conditional on actual-Wilson inputs | earlier report §2.5; report/C05 DOSSIER |
| L5 | Rademacher-sum non-Gaussian coherence ratios | PROVED | Rademacher-sum testbed; matches Gaussian m=1 | this report §3.1 |
| L5 | Finite-group Haar character coherence | COUNTEREXAMPLE | Z₂ Haar: degenerate `D=0` | this report §3.2 |
| L5 | Actual SU(2) Wilson character chaos all-order | OPEN | actual Wilson | earlier report; report/C05 DOSSIER |
| L6 | Rigidity / intermediate-law coherence | OPEN | actual Wilson | report/C05 LEDGER |
| L7 | Collinear n'=2 boundary `24/11`, `R_w=1/10`, `L=11/60` | PROVED/ERRATUM | product-Gaussian and Rademacher-sum testbeds | earlier report §2.3; earlier report §F; this report §2-3 |
| L7 | n'=2 saturation over all finite-group/product laws | OPEN | Haar law degenerate; Rademacher-sum shares 24/11 | this report §3 |
| L7 | Wrapping M=6,n'=4 state `A={e,f}` count 64, `R=64`; singleton predicate fails | PROVED | product-Gaussian, wrapping `n'<M` | earlier report §F; this report §2 |
| L7 | Degenerate `M≤n'` (and odd M=5,n'=4 adjacent pair): `D=0` | PROVED | product-Gaussian finite torus | earlier report §F; this report §2 |
| L8 | Consumer bridge to mass-gap/Cor.102/E; missing Wilson inputs named | PROVED-CONDITIONAL | conditional algebra only; existence/mass gap OPEN | earlier report §2.5; report/C05 DOSSIER |

## 5. Consumer bridge and open items

The L3 output is a clean testbed classification: (i) the product-Gaussian Gram formula and seam counterexample are exact; (ii) the Gram formula is not a universal product-law identity (finite-group Haar counterexample); (iii) a finite non-Gaussian product law realizes the same Gram family and n'=2 boundary, so Gaussianity itself is not the dividing line; (iv) actual 4D SU(2) Wilson cross-A Gram, seam orthogonality, coherence bound, weighted (W), and M2 transport inputs remain `OPEN`. Missing actual-Wilson inputs are unchanged: `(WC)` all-g/all-order coherence, uniform `α_D=O(1)`, Wilson-specific seam/common-mode elimination `(SO)/(CM)`, level-uniform SDPI/Gram, thermal tuned-box inputs, constructive RG inputs, and existence inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
