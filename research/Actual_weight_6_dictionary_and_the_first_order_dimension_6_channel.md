# Actual weight-6 dictionary module: the first-order `m=1, w=6, d_C=6` channel survives at multiplicity 889

## Integrator card

| Field | Entry |
|---|---|
| Claim | The actual Smith weight-6 covariant-letter dictionary is `V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF)` with `dim V_6 = 20+270+210 = 500` (not the 780-dimensional ambient `V6big`, nor the 690-dimensional `V6red`); exact B4 channel table `Hom_{B4}(Sym^m R4 (x) R4 (x) V4, V_6) = (0, 889, 0, 4413, 0)` for `m=0..4`. The first-order `m=1, w=6, d_C=6` channel is nonzero in the **actual** dictionary (`889 = 36+473+380` across the three sectors), and the order-zero selection `m=0 -> 0` remains exact. |
| Labels | `PROVED` (exact finite representation/character theorem over all 384 B4 elements plus exact rational linear algebra on the 60-dimensional weight-4 letter space); `PROVED-CONDITIONAL` (channel-margin consequences on named open Wilson hypotheses); actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, mass gap `OPEN`. |
| Scope | Hyperoctahedral `B4`-equivariant dictionary channels in the sense of Smith's `s05:def:dictionary`; letter identities (antisymmetry, Bianchi, Ricci, differentiated Bianchi) and commuting-letter multiplicities are fully quotient-resolved. Not an O(4)-only count and not an actual-Wilson theorem. |
| Constants | `dim L^2=6`, `dim DF=20`, `dim J_4=45`, `dim Sym^2(DF)=210`, `dim V_6=500`; differentiated-Bianchi relation rank `15` in `dim(Sym^2 R4 (x) L^2)=60`; `Hom m=1: 889` actual vs `1373` ambient (kernel `484`); sectors `36, 473, 380`; `Hom m=3: 4413` actual vs `6841` ambient; `Hom(R4 (x) V4, V_6)=0` (order zero), `Hom(R4 (x) V4, V_5)=53`. |
| Files | `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (`TOTAL PASS=44 FAIL=0`), this report. |
| One-line public summary | Resolving the actual weight-6 gauge-invariant local-polynomial dictionary (dimension 500) instead of an ambient 780-dimensional over-space gives exact B4 channel multiplicity 889 for the first-order dimension-6 residual-frame channel; the channel is genuinely present, so B4 symmetry and all letter identities cannot remove it. |
| Opening exploited | earlier report §2 inferred that B4 symmetry allows `m=1, w=6, d_C=6` from `Hom(S_1, V6big)=1373 != 0`, and earlier report proved order-zero vanishing on the ambient `V6big` (dim 780). Because `V6big` surjects onto the actual dictionary `V_6`, a nonzero Hom into the ambient space does not by itself prove a nonzero Hom into its quotient; no seed computed the actual quotient module. |
| Ledger item moved | C14-L2 / C14-L3 cross-item bottleneck: exact status of the first-order `m=1, w=6, d_C=6` channel and the order-zero `d_C=6` selection, now decided in the **actual** dictionary. |

---

## 0. Bottom line

1. **Actual dictionary decomposition (`PROVED`).** For `SU(2)` in four dimensions, Smith's weight-6 dictionary of gauge-invariant covariant-letter functions at a point reduces, using antisymmetry of `F`, the Bianchi identity, the differentiated Bianchi identity and the Ricci identity, to the direct sum
   ```
   V_6 = Lambda^3(L^2)  (+)  (L^2 (x) J_4)  (+)  Sym^2(DF),
   L^2 = Lambda^2 R^4,   DF = (R^4 (x) L^2)/Lambda^3 R^4,   J_4 = S_(3,1) R^4,
   ```
   with dimensions `20 + 6*45 + (20*21)/2 = 20 + 270 + 210 = 500`.
   The weight-4 letter space is `Sym^2(R^4) (x) L^2` (60-dimensional, antisymmetric derivative pairs converted by Ricci to the cubic-`F` sector) modulo the 16 differentiated Bianchi relations, which have rank exactly `15`; the quotient character computed directly from rational B4 action on the 45-dimensional complement equals `h_3 h_1 - h_4` on all 384 signed permutations.
2. **Exact actual channel table (`PROVED`).** With `S_m = Sym^m R^4 (x) R^4 (x) V_4` and `V_4 = Sym^2(L^2)`,
   ```
   Hom_{B4}(S_m, V_6big)    = (0, 1373, 0, 6841, 0)   for m=0..4  [ambient, reproduces earlier report]
   Hom_{B4}(S_m, V_6)        = (0,  889, 0, 4413, 0)   for m=0..4  [actual dictionary]
   ```
   At `m=1` the actual multiplicity splits as `36` (`Lambda^3(L^2)`), `473` (`L^2 (x) J_4`), `380` (`Sym^2(DF)`), all nonzero; the ambient-to-actual kernel carries `484` of the ambient `1373`.
3. **Adjudication.** earlier report's conclusion ("B4 symmetry does not exclude the first-order `m=1,w=6,d_C=6` channel") is correct, but its announced multiplicity `1373` is an ambient overcount; the actual dictionary multiplicity is `889 != 0`. The logical gap in the seed is closed. earlier report's order-zero selection is confirmed in the actual dictionary (`Hom(R4 (x) V4, V_6)=0`), and its `V6red` (dim 690, using full `DF (x) DF`) is still an ambient space, not the actual dictionary; the actual dimension is 500. `Hom(R4 (x) V4, V_5)=53` is reproduced.
4. **Channel consequence (`PROVED-CONDITIONAL`).** Because the `m=1, w=6, d_C=6` channel exists in the actual local dictionary, no B4 or letter-identity argument can eliminate it: absent an extra dynamical vanishing of its coefficient or exact subtraction through `d_C=6`, the post-`d_C<=5` margin is `sigma=1` and the weight-loss tolerance is `kappa<1`. If a future dynamical cancellation removes the `m=1` coefficient (or `d_C=6` is subtracted), the margin improves to `sigma=0, kappa<2`. Actual Wilson `(I1)`, `(I2)`, `E` and mass gap remain `OPEN`.

---

## 1. The actual weight-6 dictionary as a B4-module (`PROVED`)

### 1.1 Covariant-letter classification

Smith's `s05:def:dictionary` defines `V_d` as the real vector space of functions `A |-> O(A)(0)` built from covariant letters `D_{mu1}...D_{muk} F_{nu rho}` of weight `k+2`, with `SU(2)`-invariant multilinear forms on the adjoint, and with all letter identities (antisymmetry, Bianchi, Ricci and invariant-theoretic relations) already imposed. A single invariant linear form on `su(2)` is zero, so every weight-6 term has `n = 2` or `n = 3` letters (weights each at least 2; `n >= 4` has weight `>= 8`):

- **`n=3`, weights `(2,2,2)`:** three curvature letters `F`. The only `SU(2)`-invariant trilinear form is `f^{abc}` (antisymmetric); the symmetric `d^{abc}` vanishes for `SU(2)`. Hence the Lorentz tensor word space is `Lambda^3(L^2)`, dimension `C(6,3)=20`.
- **`n=2`, weights `(2,4)`:** one `F` and one weight-4 letter. Writing `D_mu D_nu F_(rho sigma) = D_(mu D_nu) F_(rho sigma) + 1/2 [F_{mu nu}, F_{rho sigma}]`, the antisymmetric derivative part is a product of two `F`'s and belongs to the `n=3` sector when multiplied by `F`; the linear weight-4 letter lives in `Sym^2(R^4) (x) L^2` modulo differentiated Bianchi. The unique invariant bilinear form on `su(2)` is the symmetric metric, giving `L^2 (x) J_4`.
- **`n=2`, weights `(3,3)`:** two letters `D_mu F_{nu rho}` in `DF = (R^4 (x) L^2)/Lambda^3 R^4` (`dim 24-4=20`). The metric is symmetric and the two letters have the same weight, so the product space is the symmetric square `Sym^2(DF)`, dimension `20*21/2 = 210`.

No invariant antisymmetric bilinear form on `su(2)` exists (`Hom_{SU(2)}(3 (x) 3, 1) = 1`, symmetric), and no invariant linear form exists, so the list is exhaustive.

### 1.2 Weight-4 quotient `J_4` (`dim 45`)

The differentiated Bianchi relations in `Sym^2(R^4) (x) L^2` (dimension 60) are
```
R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab},
  d in {0,1,2,3},  a<b<c,
```
with `S_{ij}=S_{ji}` the symmetric derivative basis and `F_{bc}=-F_{cb}`. There are `4 * C(4,3) = 16` such vectors. `checks.py` computes their exact rational rank = `15`, so `dim J_4 = 60 - 15 = 45`. The script further builds the B4 action on `Sym^2(R^4) (x) L^2` and on the 15-dimensional relation subspace, and computes the quotient trace `tr_full(g) - tr_R(g)` for every one of the 384 signed permutation matrices; the resulting character equals `h_3 h_1 - h_4` (the Schur `(3,1)` character) at all 384 elements and has identity value 45. This avoids assuming the representation-theoretic identification.

### 1.3 No cross-sector or within-sector linear relations

The canonical jet coordinates at a point are `F`, `DF` (modulo Bianchi) and the symmetric second derivative `D^2F` (modulo differentiated Bianchi and Ricci); they are independent linear coordinates on the connection jet. The weight-6 words are polynomial functions of multidegree `(3,0,0)` in `F`, `(1,0,1)` in `(F, D^2F)`, and `(0,2,0)` in `DF`, so the three sectors are linearly independent as functions of `A`. Within each sector, the word is a nonzero multilinear contraction of independent jet components:
- `Lambda^3(L^2)`: the 20 `3 x 3` minors of the `3 x 6` adjoint-component matrix of `F` are independent cubic polynomials;
- `L^2 (x) J_4`: evaluating at a single adjoint component shows the products of independent linear coordinates are independent;
- `Sym^2(DF)`: setting the `DF` adjoint components to a fixed direction gives the independent quadratic monomials `u_i u_j`, `1 <= i <= j <= 20`.
Hence `V_6` is isomorphic, as a B4-module and as a function space, to the 500-dimensional direct sum above.

**Scope caveat.** The count is `B4`-equivariant (the lattice hyperoctahedral group used by Smith's B4 averaging and by earlier report/315). Imposing the full continuous `O(4)` could reduce the channel multiplicity further; that stronger count is not claimed here. All constants and statements are in the B4 dictionary scope.

---

## 2. Exact B4 character computation

Let `p_k(g)=tr(g^k)` on the 384 signed permutation matrices. The script uses exact integer characters:
```
chi_R4 = p_1,
chi_{L^2} = (p_1^2 - p_2)/2,
chi_{DF} = chi_R4 chi_{L^2} - chi_{Lambda^3 R4},
chi_{J4} = h_3 h_1 - h_4,                h_m = character of Sym^m R^4,
chi_{V4} = (chi_{L^2}^2 + chi_{L^2}(g^2))/2,
chi_{Lambda^3(L^2)} = (chi_{L^2}^3 - 3 chi_{L^2}(g^2) chi_{L^2} + 2 chi_{L^2}(g^3))/6,
chi_{Sym^2(DF)} = (chi_{DF}^2 + chi_{DF}(g^2))/2,
chi_{V6actual} = chi_{Lambda^3(L^2)} + chi_{L^2} chi_{J4} + chi_{Sym^2(DF)},
chi_{V6big}    = chi_{Lambda^3(L^2)} + chi_{L^2} chi_{J4amb} + chi_{DF}^2,
chi_{Sm} = h_m chi_R4 chi_{V4}.
```
Every multiplicity is the exact integer `(1/384) sum_{g in B4} chi_{Sm}(g) chi_T(g)`. Results:

| `m` | `Hom(S_m, V6big)` | `Hom(S_m, V6actual)` |
|---:|---:|---:|
| 0 | 0 | 0 |
| 1 | 1373 | **889** |
| 2 | 0 | 0 |
| 3 | 6841 | 4413 |
| 4 | 0 | 0 |

At `m=1`:
```
V6big:    F^3 sector 36 + (L^2 x J4amb) 632 + (DF x DF) 705 = 1373
V6actual: F^3 sector 36 + (L^2 x J4)    473 + Sym^2(DF) 380 =  889
ambient-to-actual kernel contribution: 1373 - 889 = 484
```
Positive controls: `Hom(R4 (x) V4, V_5)=53` and `Hom(R4 (x) V4, V_6actual)=0`; both reproduce the known order-zero/order-five values. The computed quotient character `J_4` equals `h_3 h_1 - h_4` for all 384 group elements (38 initial checks + 6 linear-algebra witness checks; total 44 PASS / 0 FAIL).

---

## 3. What this changes in the inherited record

1. **earlier report §2.** The conclusion "B4 symmetry does not exclude a `d_C=6` channel at first Taylor order" is correct, but the displayed multiplicity `1373` is the ambient `V6big` multiplicity, not the actual dictionary multiplicity. The actual value is `889`, still nonzero in all three sectors. The inference "vanishing would have to hold on `V6big`; it does not" was logically backwards as a nonvanishing proof; this report supplies the correct quotient-level nonvanishing proof.
2. **earlier report §1.** Its order-zero vanishing `Hom(R4 (x) V4, V6big)=0` implies vanishing on the quotient and remains valid; the actual dictionary also confirms `Hom(R4 (x) V4, V_6)=0`. However its `V6red` (dim 690) uses `DF (x) DF` rather than `Sym^2(DF)` and is not the actual dictionary; the actual dimension is 500. Its `d_C=5` multiplicity `53` is unchanged.
3. **Channel-margin status.** At the level of B4 symmetry and Smith letter identities alone, the `m=1, w=6, d_C=6` channel cannot be removed. The sharp post-`d_C<=5` margin remains `sigma=1` and the weight-floor tolerance remains `kappa<1` unless a dynamical cancellation of that coefficient is proved or the subtraction set is extended through `d_C=6`. If removed, `sigma=0` and `kappa<2` follow as in earlier report/earlier report.

---

## 4. Reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact integers/rationals only. It prints 44 PASS / 0 FAIL. Contents:
- exact 384-element B4 enumeration, power traces, characters `R4, L2, Lambda^3 R4, DF, J4amb, J4, V4, Lambda^3(L2), Sym^2(DF), V6big, V6actual, V5`;
- dimension checks (`dim V6big=780`, `dim V6actual=500`, `dim Sym^2(DF)=210`, `dim J4=45`);
- Hom tables for `m=0..4` with reproduction of ambient `1373/6841` and sector decompositions;
- explicit 16 differentiated Bianchi relation vectors in `Sym^2 R4 (x) L2`, exact Gaussian rank = 15, basis of 15 relations, exact rational B4 action on 60-dimensional space, trace on quotient for all 384 elements, equality with `h_3 h_1 - h_4`;
- order-zero and `d_C=5` controls.

---

## 5. Final exact labels

- **PROVED (finite/exact):** actual dictionary decomposition `V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF)`, `dim=500`; differentiated-Bianchi rank `15` and quotient character `J_4=S_(3,1)`; exact B4 Hom table `(0,889,0,4413,0)`; nonzero first-order `m=1` channel `889=36+473+380`; order-zero selection `m=0 -> 0`; `d_C=5` multiplicity `53`.
- **PROVED-CONDITIONAL:** `sigma=1`, `kappa<1` at dictionary level absent dynamical cancellation or `d_C=6` subtraction; `sigma=0`, `kappa<2` under such removal.
- **OPEN:** actual 4D SU(2) Wilson `(I1)`, `(H-OPE-ext)`, exact coincident subtraction, weight/density floor, `(I2)`, `E`, Ward/F3, scalar reconstruction, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
