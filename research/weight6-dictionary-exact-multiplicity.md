# Integrator card

- **Exact claims / labels:**
  1. **PROVED (exact finite):** the actual weight-6 gauge-invariant local-polynomial dictionary `V_6` of Smith `s05:def:dictionary` (functions `A -> O(A)(0)` on smooth `su(2)` connections modulo all identities) has exact dimension **`dim_R V_6 = 500`**. Certified by 590 explicit integer polynomial generators in the 420 third-order jet coordinates of a connection, 90 independent integer relations verified symbolically as identically-zero polynomials (upper bound `590 - 90 = 500`), and evaluation rank 500 at 590 deterministic generic integer jets mod `2^31-1` (lower bound).
  2. **PROVED (exact finite B4 character):** with `V_6 = W/K`, `dim W = 590`, `dim K = 90`, `K` B4-invariant, exact class-sum characters give `chi_{V6}(1) = 500`, `<chi,chi> = 1375`, `dim V_6^{B4} = 6`, `Hom_{B4}(Lambda^2,V_6) = 11`, `Hom(V_4,V_6) = 66`, `Hom(sign,V_6) = 4`, `Hom(R^4,V_6) = 0`, `Hom(V_5,V_6) = 0`, `Hom_{B4}(R^4 x V_4,V_6) = 0`, and **`Hom_{B4}(S_1,V_6) = 889` exact**, where `S_1 = Sym^1 R^4 x R^4 x V_4` (dim 336). This is the exact actual first-order `(m=1,w=6,d_C=6)` multiplicity.
  3. **QUALIFICATION / ERRATUM to the inherited multiplicity:** ambient `Hom_{B4}(S_1,V_{6,big}) = 1373` (780-dimensional ambient) is **not** an actual-`V_6` multiplicity; the exact actual value is **889** (ambient overcounts by 484). earlier report's `>= 3` bound is valid but far from sharp; its `C_6` trivial-channel argument improves immediately to `3 * 6 = 18` using `dim V_6^{B4} = 6`; the full exact multiplicity is 889. Hence the first-order `d_C=6` channel is nonvanishing with exact dimension 889, and the full-source margin `sigma=1`, fixed-subtraction threshold `kappa<1` are unchanged and now carried by an exact actual multiplicity.
  4. **Explicit `C_6` word:** `C_6` is an explicit integer combination of the 20 cubic generators, invariant under all 384 B4 matrices, and evaluates to `6` on the witness curvature jet `F_0`; hence its class in `V_6 = W/K` is nonzero. There are six independent B4-invariant weight-6 words in total (`dim V_6^{B4}=6`).
  5. **OPEN (actual 4D SU(2) Wilson):** analytic exact coincident subtraction of all `d_C <= 5` channels in the residual-frame OPE, `(I1)`, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction, mass gap all remain OPEN. No analytic Wilson subtraction theorem or counterexample is claimed; this report closes the finite exact dictionary-quotient/multiplicity part of C14-L2 only.
- **Scope:** exact finite representation theory and exact polynomial identities on 3-jets of smooth `su(2)` connections; nothing here is a 4D SU(2) Wilson measure, continuum, OPE-remainder, or mass-gap theorem.
- **Constants:** 590 generators; 420 jet coordinates; 90 exact relations; `dim V_6 = 500`; `dim V_6^{B4} = 6`; `Hom(Lambda^2,V_6) = 11`; `Hom(V_4,V_6) = 66`; `Hom(sign,V_6) = 4`; `Hom(R^4,V_6) = 0`; `Hom(V_5,V_6) = 0`; `Hom(R^4 x V_4,V_6) = 0`; actual `Hom(S_1,V_6) = 889` vs ambient 1373; `<chi,chi> = 1375`; `C_6(F_0) = 6`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic, `32 PASS / 0 FAIL` in `checks.log`); `core.py` (symbolic/numeric generator realization); `relation_certs.json` (90 certified relation vectors); `run_stage1.py`, `verify_relations.py`, `char_stage.py` (stage scripts); `REPORT.md`.
- **One-line public summary:** The actual weight-6 gauge-invariant dictionary has exact dimension 500 and its exact B4 first-order multiplicity is 889 (the ambient 1373 overcounts), proving with exact finite arithmetic that the weight-6 `d_C=6` channel is nonzero with dimension 889 while actual-Wilson coincident subtraction remains open.
- **Opening exploited:** earlier report `E-C14-1` repair left the exact actual weight-6 dictionary quotient and exact actual multiplicity OPEN (only `>= 3`, ambient `1373`); Smith `s05:def:dictionary` defines `V_d` as functions on connections; earlier report/315 built the 780-dimensional ambient `V_{6,big}`; report dossier remaining-open item 2 named the exact actual `V_6` quotient/multiplicity target.
- **Ledger item moved:** C14-L2 (exact actual weight-6 dictionary quotient `dim V_6 = 500`; exact actual multiplicity `Hom_{B4}(S_1,V_6) = 889`; ambient 1373 adjudicated as ambient-only). Consequence for C14-L3: exact actual first-order channel dimension 889, `sigma=1, kappa<1` unchanged.

---

## 1. Exact setup and complete generator family

Let `g = su(2)` with basis `e_0,e_1,e_2`, bracket `[X,Y] = X x Y`, and invariant inner product `<X,Y> = X . Y`. A covariant letter `D_{mu_1}...D_{mu_k} F_{nu rho}` has weight `k+2`; `F_{nu rho} = d_nu A_rho - d_rho A_nu + [A_nu,A_rho]`, `D_mu = d_mu + ad A_mu`.

By Smith `s05:def:dictionary`, `V_6` is the real vector space of functions `A -> O(A)(0)` on smooth connections that are sums of `G`-invariant multilinear forms `t(X_1,...,X_n)` in letters of total weight 6. Since every letter has weight `>= 2`, a weight-6 term has `n <= 3`:

- `n = 1`: an invariant linear form on `g` vanishes because `g = [g,g]`.
- `n = 2`: the only invariant bilinear form on simple `su(2)` is `<.,.>` (symmetric; `Lambda^2 g` has no invariant). Weights split as `(2,4)` and `(3,3)`.
- `n = 3`: weights `(2,2,2)`; the invariant trilinear forms are spanned by the alternating cubic `epsilon_{abc}` (the symmetric cubic vanishes for `su(2)`).
- `n >= 4`: impossible (`8 > 6`).

The 420 jet coordinates at the origin are `A_mu^a` (12), `d_{alpha}A_mu^a` (48), `d_{alpha}d_{beta}A_mu^a` with `alpha <= beta` (120), and `d_{alpha}d_{beta}d_{gamma}A_mu^a` with `alpha <= beta <= gamma` (240). Every 420-tuple is realized by the 3-jet of a smooth connection, and weight-6 letters need jet order at most 3 (`F` uses order 1, `DF` order 2, `DDF` order 3). Relations among the generators as functions are therefore exactly polynomial identities in these 420 coordinates.

**Generator family `W` (590 integer polynomials):**

1. **Cubic sector, 20 generators:** `P_{ABC} = <F_A x F_B, F_C>` for unordered triples `A<B<C` among the six coordinate 2-planes `01,02,03,12,13,23`. This spans the `Lambda^3(Lambda^2 R^4)` sector (`dim 20`).
2. **Bilinear sector, 360 generators:** `<F_A, (D_alpha D_beta + D_beta D_alpha) F_B>` for `A,B` among the six planes and `alpha <= beta` (`6 * 10 * 6 = 360`). The antisymmetric part of `D_alpha D_beta F` is `[F_{alpha beta},F]` by the Ricci identity, which is cubic in `F` and therefore lies in the cubic sector.
3. **`DF` pair sector, 210 generators:** `D_mu F_{nu rho}` has 24 components (`4 x 6`). The four Bianchi identities `D_a F_{bc} + D_b F_{ca} + D_c F_{ab} = 0` for triples `a<b<c` are four independent linear relations (verified symbolically), leaving 20 free components `T_1,...,T_20` spanning `L_3`. We take `<T_i,T_j>` for `i <= j` (`20*21/2 = 210`). The symmetric contraction `<.,.>` factors through `Sym^2 L_3`, not through the ordered `L_3 (x) L_3` (dim 400) used in the ambient `V_{6,big}`.

Thus `W = Q^590` maps onto the actual dictionary `V_6`: every weight-6 term is in the span of these 590 functions. The ambient 780-dimensional space of earlier report/315 uses 400 ordered `DF` pair slots instead of 210 symmetric pairs and therefore overcounts by 190 dimensions before any polynomial relation (`780 - 190 = 590`).

## 2. Exact dimension `dim V_6 = 500`

Let `K = ker(W -> functions)` be the space of linear relations among the 590 generators.

**Upper bound (`dim V_6 <= 500`).** `relation_certs.json` stores 90 integer coefficient vectors `c^{(m)} in Z^590`. `checks.py` expands every polynomial `sum_j c^{(m)}_j P_j` in the 420-variable monomial basis and verifies it is identically zero (C1). Their reductions mod `P = 2^31-1` have rank 90 (C2), so the 90 relations are linearly independent over Q. Hence `dim K >= 90` and `dim V_6 <= 590 - 90 = 500`.

**Lower bound (`dim V_6 >= 500`).** Evaluating the 590 generators at 590 deterministic generic integer jets (entries in `[-19,19]`, seed 314159) gives a `590 x 590` integer matrix whose rank mod `P` is 500 (D1). Therefore 500 of the generator functions are linearly independent and `dim V_6 >= 500`.

Combining both bounds: **`dim_R V_6 = 500`**, **`dim_Q K = 90`**, `V_6 ~= W/K`. Labels: `PROVED` (exact finite polynomial identity certificate plus exact modular rank). All relation certificates are also verified symbolically independently of their mod-`P` origin.

## 3. Exact B4 character and exact actual multiplicity

The 384-element signed permutation group `B_4` acts on 3-jets by `(R.A)_mu(x) = R_{mu nu} A_nu(R^{-1}x)`. On `W` this induces an explicit sparse integer action `Q_g` from the tensor transformation of the letters `F` (`Lambda^2`), `S_{alpha beta}F` (`Sym^2 x Lambda^2`) and `T_i` (`L_3`); the four Bianchi pivot components are substituted by their two-term free-component expressions. `Q_g` is not a pure signed permutation on the 210 `DF` pairs (a free `DF` component may map to a sum of one or two free components), but is sparse with integer entries.

Checks performed in `checks.py`:

- `Q_g` equivariance is verified against actual jet evaluation `gens(rho(g)J) = Q_g^T gens(J)` for random `g,J` (E2).
- `Q_id = I`; the four elements `(01),(12),(23)` and sign flip of coordinate 0 generate all 384 elements (E3).
- Every B4 generator preserves `K` (E4); hence `K` is a B4-submodule of `W` and `V_6 = W/K` is a genuine B4-module.
- `B_4` has 20 conjugacy classes with sizes summing to 384 (E5).

For each conjugacy-class representative `g`, with `S` being 90 generator indices whose restriction of `K` is invertible (`K_S K_S^{-1} = I` mod `P`, E1),

```
chi_{V6}(g) = trace(Q_g | W) - trace(Q_g | K),     |chi_{V6}(g)| <= 590,
```

computed mod `P` and centered. At the identity representative `chi_{V6}(1) = 590 - 90 = 500`, matching Section 2 (E6). Exact class sums `(1/384) sum_g chi_rho(g) chi_{V6}(g)` are all integers (E7). Results:

| `B_4` representation (dimension) | multiplicity in `V_6` |
|---|---|
| trivial (1) | **6** |
| sign / determinant (1) | **4** |
| standard `R^4` (4) | **0** |
| `Lambda^2 R^4` (6) | **11** |
| `V_4 = Sym^2(Lambda^2 R^4)` (21) | **66** |
| `V_5` (120) | **0** |
| `R^4 x V_4` (84) | **0** |
| `S_1 = Sym^1 R^4 x R^4 x V_4` (336) | **889** |

Also `<chi_{V6},chi_{V6}> = 1375` (E14), the sum of squares of irreducible multiplicities. The ambient computation `Hom_{B4}(S_1,V_{6,big}) = 1373` is independently reconfirmed (A2), and ambient order-zero selection gives `Hom(R^4 x V_4,V_{6,big}) = 0`, `Hom(R^4 x V_4,V_5) = 53`, `Hom(R^4 x V_4,Lambda^2)=0` (A4). Since `V_{6,big} -> V_6` is a surjection and `Hom(R^4 x V_4,V_{6,big})=0`, exactness gives `Hom(R^4 x V_4,V_6)=0`, independently confirmed on the actual character (E10).

**Theorem (exact actual first-order multiplicity).** `dim Hom_{B4}(S_1,V_6) = 889`. Label: `PROVED` (exact finite character inner product on the exact quotient `V_6 = W/K`). This strictly improves the earlier report bound `>= 3` (which sharpens to `3 * dim V_6^{B4} = 3 * 6 = 18` inside the trivial isotypic sector alone) and replaces the ambient number 1373 for every actual-`V_6` statement.

## 4. Explicit words and consequences for C14-L2 / C14-L3

- **`C_6`:** the ordered sum `C_6 = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}>` over distinct indices is expressed in `checks.py` F0 as an explicit integer combination of the 20 cubic generators; on the jet realizing `F_01=(1,0,0)`, `F_12=(0,1,0)`, `F_02=(0,0,-1)` it evaluates to 6 mod `P` (F0-F1). Hence its class in `V_6 = W/K` is nonzero. It is one of the six independent B4-invariant weight-6 words (`dim V_6^{B4}=6`).
- **`Lambda^2` words:** `Hom_{B4}(Lambda^2,V_6)=11`, so the actual weight-6 dictionary contains eleven copies of the 6-dimensional `Lambda^2 R^4` representation; in particular the explicit `Lambda^2` tensor word of earlier report (and the `V_6` channel it exhibits) survives in the actual quotient.
- **Ambient 1373 adjudication:** `1373` is a correct ambient multiplicity for the 780-dimensional `V_{6,big}`, but `V_{6,big}` is not the actual `V_6` (it uses 400 ordered `DF` pair slots where the actual function space uses 210 symmetric pairs, plus has 100 further polynomial relations in the remaining space). The actual multiplicity is 889. Any statement citing 1373 as the actual weight-6 first-order multiplicity is corrected to 889; earlier report `E-C14-1` is confirmed and sharpened.
- **First-order `d_C=6` channel:** nonvanishing is now exact with dimension 889; no B4 selection rule or accidental cancellation in the actual dictionary can remove it. The full-source channel margin remains `sigma=1`, and the fixed-`d_C<=5` subtraction weight-loss threshold remains `kappa<1`; the order-zero selection `d_C=0,4,6 -> 0`, `d_C=5 -> 53` on `R^4 x V_4` is untouched.
- **Exact coincident subtraction of `d_C <= 5`:** the analytic Wilson statement (construction of exact coincident subtractions in the residual-frame OPE) remains **OPEN**. This work does not produce a Wilson subtraction theorem, nor a counterexample to one; it supplies the exact finite actual dictionary dimension `500` and exact actual weight-6 multiplicity `889` needed by that program.

## 5. Reproducibility

Run `python3 the working archive report/checks.py` (pure Python 3 standard library, deterministic). `checks.log` reports **TOTAL PASS 32 FAIL 0** (about 3 minutes, dominated by the exact rank-500 evaluation/elimination; small deterministic seeds). The script certifies B4 character algebra including ambient 1373, symbolic Bianchi/Ricci identities, numeric-symbolic agreement, all 90 relation certificates symbolically and their independence, the rank-500 lower bound, the full exact character computation for `V_6`, the representation multiplicities, and the explicit `C_6` witness. Intermediate stage scripts (`run_stage1.py`, `verify_relations.py`, `char_stage.py`) reproduce the same certificates and stage outputs.

## 6. Limits and open scope

All results in Sections 2-4 are exact finite statements about smooth `su(2)` connections and the B4 representation on 3-jets. They do not involve the 4D SU(2) Wilson measure, lattice renormalization, the analytic residual-frame OPE, or any continuum limit. Actual-Wilson `(I1)`/weighted floor, exact coincident subtraction of `d_C<=5`, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar Wightman reconstruction, frame `E1`, and the mass gap remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
