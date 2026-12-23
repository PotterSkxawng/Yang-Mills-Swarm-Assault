# Non-KP Polymer Positivity Red-Team: Exact 11-Plaquette Cap Census, Corrected Sheet Weight, and Allocation No-Go

**Scope:** fixed-coupling strong-coupling polymer/combinatorics only; no 4D SU(2) Wilson mass-gap, continuum, or Clay claim.

## Results

1. **Exact cap census (`PROVED`).** Closing the 26 closed 10-plaquette support inputs under all axis permutations and translation gives 36 classes; adding one cap plaquette produces exactly 36 translation classes, matching the report `n11_caps` set. Every class has profile `16` degree-2 links plus `4` degree-3 links, 20 links, a unique all-degree-3 cap plaquette, 66 embeddings through a fixed plaquette orientation, and **180** through a fixed link. The report 30-class/150-rooting/55-plaquette counts and the report 17-class list (rotation closure 30) are incomplete; the report 26-class list has rotation closure 36.

2. **Exact connected sheet weight (`PROVED` arithmetic).** On every cap support with `k_q=2`, other `k_p=1`, there are 32 admissible `(pairing, monodromy)` states; exact surface traversal gives connected weight `(260/27) a1 u^10` and total weight `12 a1 u^10` per support. Through a fixed link the exact `F=12` contribution is
   `R_11 = (5200/3) a1 u^10 q_eff^11 Ψ^20`.
   Exact `Fraction` Bessel enclosures at `β_W=0.539` give `u=0.133147900848764`, `a1=0.011889418562046`, `q_eff=1.032243361427`, `Ψ=1.010271089409`, `x=0.140278874473`, and `R_11 ∈ [6.276934e-8, 6.276934e-8]`.

3. **Counterexample to a claimed upper bound (`COUNTEREXAMPLE`).** The report bound `T11 = 576 u^12 q_eff^11 Ψ^20 = 3.110255e-8` is strictly below `R_11` (ratio `≥ 2.018141`), so it is false as an upper bound (144 rootings × one `4u^12` term undercounts 180 rootings and the 32-state connected sheet sum). The report estimate `4.651e-6` overestimates `R_11` by about 74×. The corrected value agrees with the report `6.28e-8`, still far inside the `4.29e-4` margin at `0.539`.

4. **No-go for factorized multi-sheet allocation (`PROVED`).** In the report allocation framework, a degree-4 link with four `k=1` incident plaquettes forces `B(1)^4 ≥ Cat_2 = 2`. Convergence of the `k=1` sum over supports counted by `≤6·5^{n-1}` requires `5x B(1)^4 < 1`, where `x = u q_eff Ψ²`. At `β_W=0.539`, every `F_s∈(0,1)`, `q_s>1` satisfies `x > u > 0.1331479`, hence `5x B(1)^4 ≥ 10x > 1.402789 > 1`. Therefore no isotropic per-plaquette `B(k)` allocation with the uniform 5-choice support count can close the multi-sheet tail at `0.539`. The earlier check `0.4018·B(2)^4≈1.40<1.425` omitted the `B(1)` constraint.

5. **Parity lemma survives (`PROVED`).** Every finite closed sheet component has even total sheet weight `F=Σ k_p` (odd-`k` plaquettes form a finite mod-2 2-cycle, which bounds a finite 3-chain in `Z^4`, and boundary faces occur in even number). Hence the even-`F` tail form `1/(1-(5x)^2)` is valid once the tail is independently bounded.

6. **Open audit flag.** The discrepancy between report's translation-deduplicated `N_p(12,16)=(80,2728)` and the earlier working reports/report values `(90,2772)` cannot be decided from the stored report JSON (its 45 n=12 embedded rows have identical stored attributes); rerunning the ≤4-cube boundary dedup is required.

**Reproduction:** exact pure-stdlib Python in `src/verify_all.py` (`python3 src/verify_all.py`, ~35 s); output `tables/verify_all.json`.

**Labels:** results 1, 2, 4, 5 are `PROVED`; result 3 is `COUNTEREXAMPLE`/`ERRATUM`; result 6 is `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
