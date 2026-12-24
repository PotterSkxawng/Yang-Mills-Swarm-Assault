# report Certified Computation 2 - Independent exact audits: product-Gaussian coherence, toron parity erratum, fibre, Gram optimizer and truncation

**Slot:** earlier report · **Wave:** report · Pure-stdlib exact `Fraction` certificates.
**Scope:** finite-dimensional / model-class statements only. No actual 4D SU(2) Wilson theorem, no top-tier/a candidate result or Clay claim; all actual-Wilson targets remain `OPEN`.

## 1. Product-Gaussian coherence: independent full-Gram replay and exhaustive k=3 signed-packing audit

A clean-room exact cube-cut engine on the 4D straight-path `b=2` torus testbed was implemented with two independent evaluators for `R_coh(He_alpha)`: (i) the full cross-`A` Gram formula
`<W_{A,sigma},W_{B,tau}> = alpha! * [1_{agree on A cap B} p_{A cup B} - p_A p_B]`, and (ii) the fine-monomial Fourier channel identity. The two evaluators agree exactly (`Fraction` equality) on all tested cases at `n'=4,6,8`. The full-Gram calculation confirms the corrected table of earlier report (not the stale earlier report/368 table that omitted cross-`A` terms):

| pair (aligned transverse) | `n'=4` | `n'=6` | `n'=8` |
|---|---:|---:|---:|
| `He_1He_1` | `1/11` | `4/21` | `9/34` |
| `He_2He_2` | `55/111` | `92/189` | `143/282` |
| `He_1He_2` | `11/35` | `8/21` | `43/98` |
| `He_3He_3` | `73/137` | `100/219` | `951/2170` |

It also confirms: cross-`A` inner product `+1/8` (so `A`-seam orthogonality is false); longitudinal adjacent and 8-edge-star `R_coh=n'^3` exactly; star4 exact values below 1 (e.g. `1044495/1049536` at `n'=4,m=1`); exact closed formula P for aligned pairs; and the earlier report sign-kernel reduction, including the exact per-`B` failure `rho_{ef}=288>n'^3=216` at `n'=6,m=(1,1)` (whole kernel weighted average equals `R_gram=288/7`).

**New finite certificate:** exhaustive vertex audit of the abstract signed-packing polytope for `k=3` (`26` states, `6` signed-atom constraints), evaluating `(SIG-PACK)`: `w^T G w <= sum_s w_s G_{ss}` for all nonnegative feasible weights. Since the objective is convex and `G` is positive semidefinite, vertices suffice. The enumeration (all connected supports, all tight-row subsets) processed `347,199` pairs, found and exact-verified `1,410` distinct fractional vertices and `499` integral 0/1 packings. Over the full parameter grid `m=(m_1,m_2,m_3) in {1,2,3,4,8}^3` plus `(16,16,16)`:
- maximum over fractional vertices: `18598716867435644973119/18598858767632305483839 < 1`;
- maximum over integral packings: `1` (singleton/disjoint equality);
- no violation.

This certifies `(SIG-PACK)` exhaustively for `k=3` on that grid. General-`k` product-Gaussian sharp `C_*` remains `OPEN` (`1<=C_*<=2`).

## 2. Toron parity sector: exact erratum to the odd kinetic matrix (`earlier report`)

For `H_cl(beta)=-(4 beta)^{-1} Delta_V + beta W(V)`, `G=VV^T`, `W=sum_{i<j}|v_i x v_j|^2`, the odd invariant sector is `det(V) P(G) e^{-a Tr G}`. The correct kinetic identity is
`4*kinetic_{PQ}=E[W P Q + 2 E_3(P Tr A_Q + Q Tr A_P) + 4 E_3 Tr(A_P G A_Q)]`, `A_P=S_P-a P I`, `E_3=det G`.
The earlier report implementation uses `-6a` where the correct coefficient is `-12a` (missing the factor 2 in `2E_3(P Tr A_Q + Q Tr A_P)`). For the one-dimensional odd trial `det(V)e^{-a Tr G}` at `a=1`, exact 9-variable Gaussian moments give `S=3/32`, `E[W]=9/8`, `E[E_3 TrG]=E[E_3 W]=45/128`, so `4*kinetic=45/32` and the exact odd Ritz eigenvalue is **`15/2 = 7.5`**; the `-6a` expression gives `63/32` and eigenvalue **`9`**. At `a=107/100` the two values are `6675129/915920` vs `40725903/4579600`.

Therefore earlier report's combined `K=112` values `B/delta_ub=577.578559`, `log=6.358844`, and "odd28 contributes `2.6963 delta`" are invalid; the corrected earlier report/009 values are `B/delta_ub >= 586.9661`, `log ~ 6.3750`, with odd28 contribution `>12 delta` (independently, the exact singleton alone forces `B_odd >= e^{-7.5}`, i.e. `>4.53 delta`; replay of the 28-dimensional odd block certifies `B_odd/delta > 12`). earlier report's larger `578.1184/590.7596` values are not contradictory because they use Gaussian width `a=107/100`.

## 3. Fibre, Gram-optimizer and truncation spot certificates

- **Fibre (`earlier report` 1D check):** exact `Fraction` reconstruction of the `C`-orthogonal exterior projector on the `M=4,n'=2,m^2=1` torus gives a circulant `T` with row `[1,-3/16,-1/8,-3/16]` and exact eigenvalues `1/2, 5/4, 9/8, 9/8` (mult 2).
- **Gram optimizer (`C12`):** exact rational truncation plus rigorous geometric tail gives `Phi(5941/10000) < 1/2 < Phi(5942/10000)` and `Phi(20834/10000) < 1/2 < Phi(20835/10000)`, certifying `0.5941<K_1^{**}<0.5942` (linear tower) and `2.0834<K_1^{**}<2.0835` (`n^{-2}` tower); at `m=7/5` the benchmark certifies `Phi_max >= 0.063245731824 > 0.06324`.
- **Truncation (`C06`):** exact rational Bessel partial sums with rigorous decreasing-ratio tails certify the negative witness `q_40(u=7046/7056)<0` at `beta=20` (upper endpoint `-1.433802e-9 < 0`), consistent with `N_pos(20)=44`.

## 4. Labels and reproducibility

`PROVED` finite exact: coherent Gram table/formula P/star/kernel reduction; exhaustive `k=3` `(SIG-PACK)` grid audit; earlier report 1D fibre eigenvalues; C12 threshold brackets and benchmark; C06 negative witness. `COUNTEREXAMPLE`/`ERRATUM`: earlier report odd `-6a` formula (`15/2 != 9`) and its combined K=112 numbers. `OPEN`: general-`k` `(SIG-PACK)`/product-Gaussian sharp `C_*`; actual 4D SU(2) Wilson coherence, toron `(B°)`/`E`, uniform fibre margin, `(W)`/M2, truncation. All code is deterministic pure Python 3 stdlib (`fractions`, `itertools`, `math`) with logged exact outputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
