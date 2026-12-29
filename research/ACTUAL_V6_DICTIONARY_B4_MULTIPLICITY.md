# Exact actual weight-6 SU(2) B4 dictionary module and first-order channel multiplicity

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite exact representation theory): the actual grade-6 SU(2) gauge-invariant local-polynomial dictionary, as a B4 module, is
     `V_6 = Lambda^3(L^2) (+) [L^2 (x) S_{(3,1)} R^4] (+) Sym^2(L_3)`,
     with `dim V_6 = 20 + 270 + 210 = 500`.
  2. `PROVED` (finite exact): for `S_1 = Sym^1 R^4 (x) R^4 (x) V_4` (`dim S_1 = 336`),
     `dim Hom_{B4}(S_1, V_6) = 36 + 473 + 380 = 889`.
     The trivial B4 isotypic multiplicity of `V_6` is exactly `6` (so the repaired trivial-word lower bound is `Hom(S_1,1)*6 = 3*6 = 18`, and the exact value is `889`).
  3. `PROVED` (finite exact, correction): the previously quoted ambient multiplicity `1373` is for `V_{6,big}` (`dim 780`), not for the actual dictionary. The kernel of `V_{6,big} -> V_6` has dimension `280` and decomposes as `[L^2 (x) K_15] (+) Lambda^2(L_3)` with `dim K_15 = 15`, `dim Lambda^2(L_3) = 190`; its Hom dimension is `159 + 325 = 484`, and `1373 = 889 + 484`.
  4. `PROVED` (finite; inherited consequence): the first-order `d_C=6` channel is nonzero (`889 > 0`). The post-subtraction finite margin `sigma = 1`, weight-loss threshold `kappa < 1` are unchanged; no dynamical vanishing is proved. Actual 4D SU(2) Wilson OPE/subtraction remains `OPEN`.
- **Scope:** finite B4 character/representation computation for the weight-6 SU(2) gauge-invariant local-polynomial dictionary of a connection jet at a point. No actual 4D SU(2) Wilson theorem, OPE, Ward identity, or mass-gap claim is made.
- **Constants:** `dim V_6 = 500`; component dimensions `20, 270, 210`; component Hom multiplicities `36, 473, 380`; exact actual first-order multiplicity `889`; ambient `1373`; kernel dim `280`, kernel Hom `484`; `dim V_{6,big} = 780`; trivial multiplicities `6` (actual) and `7` (ambient); `dim S_1 = 336`; `dim Hlin = 45`.
- **Files:** `checks.py`, `checks.log` (pure-stdlib exact character/Hom certificate, `20 PASS / 0 FAIL`), `actual_v6.c`, `actual_v6.log` (independent finite-field jet-evaluation rank and character certificate: `S6 dim 290`, `S10 dim 210`, `Hom = 889`), `actual_v6.py` (readable reference implementation of the same jet model), `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** exact B4 decomposition of the actual weight-6 SU(2) local-polynomial dictionary (`dim 500`) and exact first-order channel multiplicity `889`, correcting the ambient count `1373` by an explicit `280`-dimensional relation kernel.
- **Opening exploited:** the seed/previous-wave ledger left open the exact actual-dictionary first-order multiplicity `dim Hom_{B4}(S_1, V_6)` beyond the repaired trivial-channel bound `>= 3`, while quoting `1373` only for the 780-dimensional ambient space `V_{6,big}`.
- **Ledger item moved:** C14-L2 finite exact multiplicity/character (from `actual >= 3, exact OPEN, ambient 1373` to exact `889`, actual module `dim 500`, ambient-to-actual kernel explicitly decomposed); C14-L3 nonzero-channel status confirmed with corrected constant (`sigma = 1`, `kappa < 1` unchanged); actual-Wilson subtraction remains `OPEN`.

## 1. Definitions and setup

Let `B_4` be the 384-element group of signed `4 x 4` permutation matrices acting on `R^4`. Put
`L^2 = Lambda^2 R^4` (`dim 6`, the space of antisymmetric field-strength index pairs),
`V_4 = Sym^2(L^2)` (`dim 21`, the grade-4 dictionary),
`L_3 = (R^4 (x) L^2) / Lambda^3 R^4` (`dim 24 - 4 = 20`, the grade-5 derivative/Bianchi space), and
`S_1 = Sym^1 R^4 (x) R^4 (x) V_4` (`dim 4*4*21 = 336`).

A weight-6 gauge-invariant local polynomial in a connection `A` at a point is a contraction of letters of weights `>= 2` with total weight `6`. The only allowed partitions are
`6 = 2+2+2`, `2+4`, and `3+3` (single-letter weight 6 terms vanish for a connection; even-parity/odd central arguments are already those of the seed reports). We keep all open tensor indices, as in the dictionary representation `V_6`.

## 2. Exact module decomposition

### 2.1 Sector `3+3`: two covariant first derivatives
Let `G_{rho mu nu} = D_rho F_{mu nu}`. The Bianchi identity says `G` takes values in `L_3`, `dim 20`, for each SU(2) colour. Two `G` letters are contracted with the unique symmetric colour invariant `delta^{ab}`; since the letters commute as local polynomials, the word lies in `Sym^2(L_3)`, of dimension `20*21/2 = 210`. Polarization (`G` arbitrary in `L_3 (x) su(2)`) shows every element of `Sym^2(L_3)` occurs. Thus this sector is exactly
`Sym^2(L_3)`, `dim 210`.

The ambient seed space used `L_3 (x) L_3` (`dim 400`), which contains the unphysical antisymmetric exchange copy `Lambda^2(L_3)` (`dim 190`); the actual commuting local-polynomial dictionary quotients it.

### 2.2 Sector `2+4`: one curvature and two covariant derivatives
Write `H_{rho sigma mu nu} = D_rho D_sigma F_{mu nu}`. Split the derivative pair into symmetric and antisymmetric parts:
`H_{rho sigma mu nu} = h_{rho sigma mu nu} + (1/2)[D_rho, D_sigma]F_{mu nu}`, with `h` symmetric in `rho sigma`.
Using `[D_rho, D_sigma]F_{mu nu} = [F_{rho sigma}, F_{mu nu}]` and the SU(2) colour tensor, the antisymmetric part multiplied by `F_{alpha beta}^a` is exactly the three-curvature contraction `epsilon^{abc} F^a_{alpha beta} F^b_{rho sigma} F^c_{mu nu}`. Hence it lies in `Lambda^3(L^2)` (`dim C(6,3) = 20`), and as `F` varies it spans that full 20-dimensional space.

The symmetric part `h_{rho sigma mu nu}` lies in `Sym^2 R^4 (x) L^2`. Its leading third-derivative part comes from a tensor `T in Sym^3 R^4 (x) R^4` (`dim 20*4 = 80`) via
`phi(T)_{rho sigma mu nu} = T_{rho sigma mu; nu} - T_{rho sigma nu; mu}`.
The kernel of `phi` is the totally symmetric `Sym^4 R^4` (`dim 35`), because total symmetry in all four indices is equivalent to vanishing of the antisymmetrised last pair. Therefore `im(phi)` has dimension `80 - 35 = 45` and is the Schur module `S_{(3,1)} R^4`. The differentiated Bianchi identity imposes the same 15 linear constraints on `Sym^2 R^4 (x) L^2` (the non-image part `K_{15}`, `dim 15`); the lower-order (connection-dependent) terms obey the inhomogeneous identity and lie in the same `S_{(3,1)}` module modulo the three-curvature sector already counted. Thus the actual `h` module is `Hlin = S_{(3,1)} R^4` (`dim 45`), and contracting with the first curvature letter `F in L^2` (three independent colour components) spans
`L^2 (x) Hlin = L^2 (x) S_{(3,1)} R^4`, `dim 6*45 = 270`.

### 2.3 Sector `2+2+2` and direct-sum assembly
The three-curvature contraction is the antisymmetric-derivative part of the `2+4` sector already described; it is `Lambda^3(L^2)` (`dim 20`). As a tensor with three open `L^2` pairs it has antisymmetric derivative-pair symmetry, whereas the `2+4` symmetric part lies in the symmetric derivative-pair summand, so they are disjoint. The `3+3` sector has ten open indices versus six for the `2+2+2`/`2+4` sectors, so it is a direct summand. Therefore
`V_6 = Lambda^3(L^2) (+) [L^2 (x) S_{(3,1)} R^4] (+) Sym^2(L_3)`,
`dim V_6 = 20 + 270 + 210 = 500`.

This is 280 dimensions smaller than the ambient `V_{6,big}` (`dim 780`): the kernel is
`K = [L^2 (x) K_{15}] (+) Lambda^2(L_3)`, `dim K = 6*15 + 190 = 90 + 190 = 280`.

## 3. Exact B4 characters and Hom multiplicities

All characters are evaluated exactly over the 384 signed permutation matrices by trace-of-powers formulas. With `p_k(g) = tr(g^k)`:
- `chi_{L^2}(g) = (p_1^2 - p_2)/2`;
- `chi_{Lambda^3(L^2)} = (a^3 - 3ab + 2c)/6`, where `a=chi_{L^2}(g)`, `b=chi_{L^2}(g^2)`, `c=chi_{L^2}(g^3)`;
- `chi_{Hlin} = chi_{Sym^3 R^4} chi_{R^4} - chi_{Sym^4 R^4}` (Newton recurrence gives `Sym^m R^4`);
- `chi_{L_3} = chi_{R^4} chi_{L^2} - chi_{Lambda^3 R^4}`;
- `chi_{Sym^2(L_3)}(g) = (chi_{L_3}(g)^2 + chi_{L_3}(g^2))/2`;
- `chi_{V_6} = chi_{Lambda^3(L^2)} + chi_{L^2} chi_{Hlin} + chi_{Sym^2(L_3)}`;
- `chi_{S_1} = chi_{R^4}^2 chi_{V_4}`, `chi_{V_4}(g) = (chi_{L^2}(g)^2 + chi_{L^2}(g^2))/2`.

Exact inner products `(1/384) sum_g chi_A(g) chi_B(g)` give:

| B4 module | dimension | `Hom_{B4}(S_1, -)` |
|---|---:|---:|
| `Lambda^3(L^2)` | 20 | 36 |
| `L^2 (x) S_{(3,1)} R^4` | 270 | 473 |
| `Sym^2(L_3)` | 210 | 380 |
| **actual `V_6`** | **500** | **889** |
| `L^2 (x) K_{15}` (kernel part) | 90 | 159 |
| `Lambda^2(L_3)` (kernel part) | 190 | 325 |
| **kernel `K`** | **280** | **484** |
| **ambient `V_{6,big}`** | **780** | **1373** |

The ambient reproduction `1373 = 36 + 473 + 380 + 159 + 325 = 889 + 484` verifies the convention match with the seed character calculation. The trivial isotypic multiplicities are `mult_1(V_6) = 6` and `mult_1(V_{6,big}) = 7`; consequently the elementary trivial-word channel contributes `Hom(S_1,1)*mult_1(V_6) = 3*6 = 18` dimensions inside the exact `889`.

## 4. Independent checks

1. **Exact character certificate (`checks.py`, `checks.log`):** pure Python 3 stdlib, deterministic, enumerates all 384 `B_4` matrices; exact integer characters; verifies dimensions `20, 45, 20, 210, 500, 336, 780, 280`, kernel components `15` and `190`, ambient `1373`, actual `889`, components `36+473+380`, kernel `159+325=484`, trivial multiplicity `6`, `20 PASS / 0 FAIL`.
2. **Independent finite-field jet-evaluation certificate (`actual_v6.c`, `actual_v6.log`):** a separate implementation constructs random truncated connection jets `(A, dA, d^2A, d^3A)` satisfying symmetric derivative commutation, computes `F`, `G=D F`, `H=D D F`, evaluates the rank-6 tensor word `F^a_{alpha beta} H^a_{rho sigma mu nu}` in the 576-dimensional space `L^2 (x) R^4 (x) R^4 (x) L^2` and the rank-10 word `G^a G^a` in `(R^4 (x) L^2)^{x 2}`, and takes the exact modular span over `P = 1000003`. It obtains `dim S_6 = 290 = 20 + 270`, `dim S_10 = 210`, and, after computing the induced B4 character on the spans, `Hom(S_1, V_6) = 889` (`Hom` on `S_6` is `509 = 36 + 473`; on `S_10` is `380`). First character values match the exact character formula (`chi_{S_6}=290,0,0,10,...`, `chi_{S_{10}}=210,12,12,10,...`, total `500,12,12,20,...`). The finite-field rank was stable (`S_6` 290 after 293 samples, `S_10` 210 after 213 samples; three consecutive non-increases ending the sample loop).

## 5. Ledger change and scope

- **C14-L2 (weight-6 selection/multiplicity):** exact actual dictionary module `V_6` (`dim 500`, decomposition above) and exact actual first-order multiplicity `Hom_{B4}(S_1,V_6) = 889` are now `PROVED` finite. The ambient number `1373` is no longer quoted as an actual-dictionary multiplicity; its exact excess is the 280-dimensional kernel with Hom dimension 484. The earlier `actual >= 3` open clause is closed; the trivial-channel lower bound improves to `18` but is far from sharp (`889`).
- **C14-L3 (channel/margin theorem):** the first-order `d_C=6` channel remains nonzero (`889 > 0`), so the post-subtraction finite margin remains `sigma = 1` and the weight-loss threshold remains `kappa < 1`; there is no dynamical vanishing and no change to the order-zero selection (`Hom(R^4 (x) V_4, V_6) = 0`, `Hom(R^4 (x) V_4, V_5) = 53`). The exact finite correction is that the ambient overcount `1373` is replaced by the actual `889`.
- **Actual 4D SU(2) Wilson:** unchanged `OPEN`. This is finite representation theory of the local-polynomial dictionary, not an actual Wilson OPE, coincident-subtraction, Ward/F3, reconstruction, or mass-gap theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
