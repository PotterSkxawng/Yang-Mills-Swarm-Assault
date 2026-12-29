# Consumer DAG and Bridge Card: Transfer/Hamiltonian Spectral Mass-Gap Route to Smith E, Mass Gap, (H2)/H1 and BP_loc

## Summary

This report supplies a machine-audited consumer DAG and exact-constant certificate mapping accepted transfer/Hamiltonian spectral mass-gap results to the Wall-I, Wall-II and continuum targets: Smith E, the continuum mass gap, `(H2)_diag`, all-tori `(H1)`, `BP_loc`, existence/OS and Clay. Every accepted transfer/Hamiltonian/toron result is either a finite-volume actual-Wilson algebraic/finite-`L` statement (single-link heat-bath gap collapse; rational `L=2` toron Hessian rank/PSD) or a reduced/finite-dimensional/model-class result (2D SU(2) transfer series, reduced flat-chart Ritz constants, finite-`N` flux/twist algebra, abstract trace-class or block-class transfer counterexamples). None of them supplies an actual-Wilson target edge. The DAG names twelve root missing hypotheses and the shortest conditional proof chains.

## Exact claims and labels

1. **`PROVED` (graph certificate).** `consumer_dag.json` (41 nodes, 29 edges: 26 conditional, 3 proof; 12 accepted result seeds, 10 consumer rules, 12 root hypotheses, 7 OPEN targets, 84 blocked result-target pairs). Kahn sort covers 41/41 (acyclic); every conditional edge requires only OPEN root hypotheses; every hypothesis has in-degree 0; every target is OPEN with in-degree at least 1 and out-degree 0; no result seed reaches any target; all 84 result-target pairs are path-free; all 12 root hypotheses are used.
2. **`PROVED` (exact constant recomputation, exact rational + 70-digit Decimal).** `c=1/8192`; `delta=e^c-1=1.22077763383771e-4`; `a_*=-log delta=9.0108523115`; `log(1+delta)=c`; `30c=15/4096 < 2/137`, ratio `(30c)/(2/137)=2055/8192`; `Phi(1/8192)=2.3014909717e-4 < 2/137` with MAC margin `63.43x`, `x_crit=9.544279e-4`; `eta_*=e^{1/2055}-1=4.867364226e-4`, `C_opt=1/eta_*=2054.50004055`, `s5=eta_*^{1/32}=0.7879123951`, `32 log s5=log eta_*`, `30 log(1+eta_*)=30/2055=2/137` exact, `-log eta_*=7.627787808`; `q=2^34/63^8=(32/63)^8/64=6.9230179388e-5`; `beta_N(h)>=e^20/2=2.425825977e8`; `log(3425/3416)=0.0026312`, `log(63/32)=0.677`; `dim X=12L^4`, `dim M_reg=3L^4+3`, `c_L=9L^4-3`, `dim M_cent=3L^4-3`, central codim `c_L+6=9L^4+3`; `L=2`: `(192,51,141,45,147)`, `51=47+4`, central nullity `57=45+12`; exponent identity `(9L^4-5)/2=139/2=c_L/2-1` versus printed `c_L/2+1=143/2`, gap `2`; random scan `(L/6)/(4L^4)=1/(24L^3)`; exact source lock on the `L=2` certificate (`rank_Q=141`, `nullity=51`, exact minors `12230590464/244140625` and `-36864/625`, 51 kernel vectors, 141 pivot columns, 141 positive `LDL^T` pivots in `[2,6]`, central rank `135`, nullity `57`, erratum gap `2`, four scaling records rank `141`).
3. **`PROVED-CONDITIONAL` shortest chains (rooted in OPEN hypotheses).**
   - Smith E: `CORE-SPECTRAL`/`S1_5` (`theta_i(l0/32)<=s5=0.7879123951` => `D<=30log(1+eta*)=2/137`) or pinned `(B°)` (`X_{(2T)^3}(T)<=1/8192` along exact-shooting tuning, equivalent up to fixed dyadic shift `j>=11/12` and `O(theta^2)` slack via `Phi(1/8192)=2.3014909717e-4<2/137`).
   - Mass gap: `(E-OS)_sub+(UG-W)_sub(c)+(NT) =>` nontrivial RP continuum theory, unique vacuum, mass gap `>=c`; or `(H2)_diag+Def.-44 existence/nontriviality+observable regularity/AC` (plus quoted diagonal coarse-tori `(H1)`) `=> BP(n_k,varpi)`, `varpi=min(1/2,1/C_A)/Gamma`, `m*=16 varpi/(625 e^2 ell)` (improved `varpi/(16 e^2 ell)` if `n_k->infty`); or `E =>` lattice gap `m_l0>=l0^{-1}log(3425/3416)=0.0026312/l0` (v4 `Delta>=0.677/t0`) plus continuum reconstruction.
4. **`PROVED` scope separation.** The finite-torus gauge-invariant single-link heat-bath gap `gap^gi_ct` (`limsup beta*gap^gi_ct<=L/6`, random scan `<=1/(24L^3)`) is a Dirichlet gap of the single-link heat-bath generator, not the transfer gap `gamma=-log lambda_1(T)`, not a Hamiltonian gap and not a cube-block Dirichlet form. Zero edges and zero constants run from any transfer/toron/reduced result to Smith E, mass gap, `(H2)_diag`, `(H1)`, `BP_loc`, existence or Clay.
5. **`COUNTEREXAMPLE` (model classes only).** Rational 0+1D trivial-limit transfer family (`Delta_N=N log((2N+1)/(2N-1))->1`, one-box trace `X_N(10)<1/8192`, trivial `H=0`) proves `(NT)` necessary; strictly positive rational finite-dimensional trace-bootstrap pairs (`d>=K+1` sharp for `K=1..5`, K=4/K=5 spectra, mismatch `-1209600`, determinant-aware `d>=K+2`); finite-depth centre-graded spectral twins (identical depth-`L` observables, opposite flux-gap ordering, rank bound `L+1`). None is actual 4D SU(2) Wilson.

## Scope

All actual 4D SU(2) Wilson targets - Smith E, continuum/infinite-volume mass gap, `(H2)_diag`, all-tori `(H1)`, `BP_loc`, existence/OS and the Clay problem - remain **OPEN**. No legal actual-Wilson transfer/Hamiltonian gap->0 sequence is constructed and no uniform positive lower bound is proved. Reduced flat-chart Ritz constants (single-width `Omega in (6.547290,6.547291)`, failure `0.088180983411`, sheet `0.088180973062`; adaptive leader `Omega in (6.547702,6.547703)`, failure `0.0881740863`, sheet `0.0881739686`) and the separate compact `W_c` model (bracket `[0.0735,0.076]`, `Omega_allow^c>7.79`) are never mixed with actual-Wilson statements.

## Target-by-target bridge card

| Target | Shortest conditional chain | Transfer/Hamiltonian result edges | Missing hypotheses | Status |
|---|---|---|---|---|
| Smith E | `S1_5` => `D<=30log(1+eta*)=2/137`; or pinned `(B°)`/MAC `Phi(1/8192)<2/137` | none | `CORE-SPECTRAL`/`S1_5` or pinned `(B°)`; tuning/pinning alignment | OPEN |
| Mass gap | `(E-OS)_sub+(UG-W)_sub(c)+(NT)`; or `(H2)_diag`+Def.-44+regularity => `BP_loc` (`m*=16 varpi/(625e^2 ell)`); or `E`+reconstruction | none (single-link heat-bath collapse is not transfer gap) | `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT)`, or `(H2)_diag`+Def.-44+regularity+quoted `(H1)`, or `CORE-SPECTRAL`+reconstruction | OPEN |
| `(H2)_diag` | root split inequality on intermediate non-Wilson dyadic tower laws with `C_A`, `Gamma<inf` | zero edges/constants | `(H2)_diag` | OPEN |
| All-tori `(H1)` | all-tori block Poincare outside diagonal coarse-tori quote | none | `(H1)` all-tori | OPEN |
| `BP_loc` | uniform cube-block Poincare `||K^t f-mu(f)||_2 <= (1-varpi n^4/L^4)^t ||f-mu(f)||_2`, or One-Cube chain | zero edges/constants | uniform `varpi>0`, or `(H2)_diag`+Def.-44+regularity | OPEN |
| Existence / OS | independent Balaban/OPE/stress/L10/UCE/UTL/OS roots | none | existence roots + reconstruction | OPEN |
| Clay | existence + mass gap chains combined | none | union of roots | OPEN |

## Checks and corruption controls

`build_consumer_dag.py` (pure Python 3 stdlib, deterministic, read-only seed access) produces `checks.log` with `SUMMARY PASS=59 FAIL=0`, exit 0: 27 exact constant/source-lock checks, 2 DAG structure checks and 15 rejected corruption controls (direct result-to-target edge, unknown requires, target relabeled PROVED, conditional with empty requires, cycle, hypothesis relabeled result creating a path, orphan target, result-to-rule chain path, requires non-OPEN hypothesis, target outgoing edge, rank `141->140`, exponent gap `2->1`, minor `+1`, `Phi>2/137`, corrupted `s5` exceeding `eta_*`). It writes `consumer_dag.json` (26,416 bytes).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
