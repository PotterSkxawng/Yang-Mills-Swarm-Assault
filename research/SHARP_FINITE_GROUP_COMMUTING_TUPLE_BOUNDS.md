# Sharp finite-group commuting-tuple bounds and flat-refinement defect constants

**Scope:** exact finite-group algebra and constrained pure-link flat-refinement model classes. Nothing here is a theorem about the actual four-dimensional SU(2) Wilson measure; Wilson existence, the H1/H2/BP_loc inputs, and the mass gap remain open.

## 1. Main result

For a finite group `G`, let `N_r(G)=|Hom(Z^r,G)|` be the number of ordered pairwise-commuting `r`-tuples, `k(H)` the number of conjugacy classes of `H`, and

`κ_r(G) := N_{r+1}(G)/|G|`.

Then `κ_r(G)=|Hom(Z^r,G)/G|` is a positive integer, `κ_1(G)=k(G)`, and

`κ_r(G) = Σ_{[g]∈Conj(G)} κ_{r-1}(C_G(g))`, with `κ_0 := 1`.

**Theorem (sharp nonabelian bounds).** For every finite nonabelian group `G`,

- `κ_2(G) ≥ 8`, with equality iff `G ≅ S_3`;
- `κ_3(G) ≥ 21`, with equality iff `G ≅ S_3`;
- if `G ≇ S_3`, then `κ_2(G) ≥ 10` and `κ_3(G) ≥ 30`.

For every finite nontrivial group `H`, `κ_2(H) ≥ 4`; more precisely,
`κ_2(H)=4 ⇔ H≅C_2`, `κ_2(H)=8 ⇔ H≅S_3`, `κ_2(H)=9 ⇔ H≅C_3`, and `κ_2(H) ≥ 10` for every other finite nontrivial `H`.

### Proof outline

Abelian groups satisfy `N_r(H)=|H|^r`, so `κ_2(H)=|H|^2`, giving `4, 9` and `≥ 16` at orders `2, 3` and `≥ 4`.

For nonabelian `H` with `z=|Z(H)|` and `k=k(H)`, central classes contribute `z k` to `κ_2(H)` and each noncentral class contributes `k(C_H(x)) ≥ 2`:

- if `z=1`, then `κ_2(H) ≥ 3k−2`; for `k≥4` this is `≥10`, while `k=3` forces `H≅S_3` by class-size arithmetic, and `κ_2(S_3)=3+2+3=8`;
- if `z≥2`, then `k≥z+2` and `κ_2(H) ≥ (z+2)k−2z ≥ z^2+2z+4 ≥ 12`.

Thus `κ_2(H)≥8` with equality only at `S_3`, and `κ_2(H)≥10` for nonabelian `H≇S_3`.

For `κ_3(G)=Σ_{[g]} κ_2(C_G(g))`, write `z κ_2(G)` for the central classes plus noncentral terms.

- If `z=1` and `G≇S_3`, then `κ_2(G)≥10`, `k≥4`, and there are `k−1≥3` noncentral classes. Every noncentral centralizer is nontrivial and contributes `≥4`; a contribution `4` occurs only for `C_2`, and at most one noncentral class can have centralizer `C_2` (two such classes plus the identity would exceed `|G|`). All remaining terms are `≥8`, hence `κ_3(G) ≥ 10+4+8(k−2) ≥ 30`. Directly, `κ_3(S_3)=8+4+9=21`.
- If `z≥2` and `G≇S_3`, then `k≥z+2` and `κ_2(G)≥10`; central classes contribute `≥10z≥20`. Every noncentral centralizer contains `⟨Z(G),g⟩` of order `≥2z≥4`, so it contributes either `|C|^2≥16` (abelian centralizer) or `≥8` (nonabelian). Hence `κ_3(G) ≥ 10z+8(k−z) ≥ 20+16=36`.

This also proves the sharp global nonabelian minimum `min_{nonabelian G} κ_3(G)=21`, attained only at `S_3`. Exact census values: `κ_2(S_3)=8, κ_3(S_3)=21`; next `κ_3(A_4)=48`, `κ_3(D_5)=70`, `κ_3(S_4)=84`, `κ_3(D_4)=κ_3(Q_8)=92`, `κ_3(Dic_3)=168`.

## 2. Flat-refinement defect corollary (model class only)

For the constrained pure-link flat-coarse Haar-refinement measure of a finite group `G` on a four-dimensional torus, a spanning-tree count gives `|F|=|G|^{V-1}N_4(G)` and

`D(G) = 15 log(N_4(G)/|G|) = 15 log κ_3(G)`.

Therefore

- `D ≥ 45 log 2 = 31.191623125197538923…` for every nontrivial finite `G`, with equality at `C_2`;
- `D ≥ 15 log 21 = 45.667836565851344947…` for nonabelian `G`, with equality at `S_3`;
- `D ≥ 15 log 30 = 51.017960724932330631…` for nonabelian `G ≇ S_3`.

All are far above the comparison threshold `2/137`; the ratio at `S_3` is `15 log 21 / (2/137) = 3128.2468047608…`. This is a finite-group, constrained pure-link reverse-separator statement; it does not transfer to actual Wilson measures, whose H1/H2/BP_loc and mass gap remain open.

## 3. Corrections to earlier draft statements

1. An earlier theorem statement gave the equivalence “`κ_2(H) ≥ 10` iff `H` is nonabelian and `H ≇ S_3`”. The forward implication fails for abelian groups: `κ_2(C_4)=64/4=16` (and `V_4`, `C_6`, …). The correct classification is the one stated in §1: `κ_2(H)∈{4,8,9}` at `C_2,S_3,C_3` respectively and `κ_2(H) ≥ 10` for all other finite nontrivial `H`.
2. A displayed value `15 log 30 = 51.0194…` in the earlier draft is wrong; the exact value is `15 log 30 = 51.017960724932330631…` (equivalently `log 30 = 3.401197381662…`). Likewise `15 log 21` is `45.667836565851344947…`, not `45.66783703`.

## 4. Reproducibility

A self-contained pure Python 3 standard-library script (exact integer/Fraction arithmetic and 80-digit Decimal logarithms, no file reads) recomputes all invariants from multiplication tables for 13 groups (`C_2,C_3,C_4,C_5,C_6,V_4,S_3,D_4,Q_8,D_5,A_4,Dic_3,S_4`), cross-checks `N_2,N_3,N_4` by brute-force enumeration for orders `≤12`, verifies the sharp bounds, equality cases, the `C_4` correction witness, and the defect constants: **148 checks pass, 0 fail**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
