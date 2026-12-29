# Exact weight-6 dictionary `V_6`: deterministic rank-500 certificate, B4 character, and first-order multiplicity 889

## Integrator card

- **Ledger item moved:** C14-L2 (exact actual weight-6 dictionary quotient `V_6` and first-order `m=1,w=6,d_C=6` B4 multiplicity), with the binding consequence for C14-L3 (first-order `d_C=6` channel decision and `sigma=1`, `kappa<1` margin).
- **Opening exploited:** the unresolved three-level weight-6 multiplicity conflict left by the seed campaign: ambient `Hom_{B4}(S_1,V6big)=1373` (`dim 780`), bosonic/Bianchi quotient bound `Hom_{B4}(S_1,V6bos)=1048` (`dim 590`), and the claimed actual `Hom_{B4}(S_1,V_6)=889` (`dim 500`) which rested either on a randomized jet-rank certificate with a Schwartz-Zippel error bound or on an unproved "no further relations" step. The independent referee verdict left the exact actual multiplicity open in `[1,1048]` (or `<=889` conditional on accepting the kernel certificate).
- **Exact claims and labels:**
  1. **Exactness of the 90-dimensional kernel (`PROVED`, finite algebra).** For `SU(2)` the 590 generators of the weight-6 formal word space `V6bos = Lambda^3(L^2) (+) [L^2 (x) Sym^2 R^4 (x) L^2] (+) Sym^2(DF)` (`dim 590`) span the dictionary `V_6`. The 16 differentiated-Bianchi relation tensors `R_{d;abc}=S_{da}(x)F_{bc}+S_{db}(x)F_{ca}+S_{dc}(x)F_{ab}` in `Sym^2 R^4 (x) L^2` have exact rank `15`; they span a B4-invariant module `R15`, and the quotient `J_4 = S_{(3,1)}R^4` (`dim 45`) has character `h_3 h_1 - h_4` on all 384 elements. Differentiated Bianchi plus Ricci `[D_mu,D_nu]F=[F_{mu nu},F]` give a 90-dimensional relation subspace `K_0 = L^2 (x) R15` inside the kernel of evaluation on connections, so `dim V_6 <= 20 + 270 + 210 = 500`.
  2. **Deterministic lower bound `dim V_6 >= 500` (`PROVED`, exact integer/modular arithmetic, no probabilistic step).** Evaluating all 590 integral weight-6 generators on 500 explicit fixed integer connection 3-jets and performing exact Gaussian elimination modulo the prime `1000003` gives rank `500` (rank reaches `100,200,300,400,500` on jets `99,199,299,399,499`). A nonzero `500 x 500` minor modulo `1000003` is a nonzero integer determinant, hence rank `>= 500` over `Q`. Together with the upper bound this proves **`dim V_6 = 500` exactly**, kernel `K_0 = L^2 (x) R15` (`dim 90`), and no further relations.
  3. **Exact B4 character and channel table (`PROVED`, exact 384-element character algebra).** With `S_m = Sym^m R^4 (x) R^4 (x) V_4`, `V_4 = Sym^2(L^2)`,
     ```
     Hom_{B4}(S_m, V_6)    = (0,  889, 0, 4413, 0, 12326, 0)   for m=0..6,
     Hom_{B4}(S_m, V6bos)  = (0, 1048, 0, 5202, 0, 14534, 0)   [bosonic quotient, dim 590],
     Hom_{B4}(S_m, V6big)  = (0, 1373, 0, 6841, 0, 19142, 0)   [ambient, dim 780].
     ```
     At `m=1` the actual multiplicity splits as `36 (Lambda^3 L^2) + 473 (L^2 (x) J_4) + 380 (Sym^2 DF) = 889`; the ambient split is `36+632+705=1373`; the bosonic split is `36+632+380=1048`. The exact kernel contributions are `1373 = 889 + 159 + 325`, where `325 = 705-380` is the exchange-symmetry sector and `159 = Hom_{B4}(S_1, L^2 (x) R15)` is the differentiated-Bianchi kernel. Order zero remains `Hom(R4 (x) V4, V_6)=0`; the degree-5 control `Hom(R4 (x) V4,V_5)=53` is reproduced.
  4. **Channel consequence (`PROVED-CONDITIONAL` on the named open Wilson inputs).** The first-order `m=1,w=6,d_C=6` channel is nonzero with exact dictionary multiplicity `889`; B4 symmetry and all letter identities cannot remove it. With exact coincident `{0,4,5}` (`d_C<=5`) subtraction, its exact raw factor is `a^{-1}L(1-a)/(L-1) = O(a^{-1})` (checked identically against `raw(m=0,w=7,d=6)`), so the post-subtraction margin is `sigma=1` and the weight-floor tolerance is `kappa<1`. The `sigma=0, kappa<2` improvement requires a separate dynamical cancellation or explicit subtraction through `d_C=6`.
- **Scope:** exact finite B4 representation theory, connection-jet algebra and rational channel algebra. This is **not** an actual 4D SU(2) Wilson theorem: the Wilson OPE coefficient of the first-order `d_C=6` channel, `(I1)`, `(H-OPE-ext)`, exact coincident subtraction in the Wilson OPE, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, frame/scalar E1, Wightman reconstruction and the mass gap remain `OPEN`. Continuous `O(4)`/`SO(4)` refinements are outside this report.
- **Constants:** `dim L^2=6`, `dim DF=20`, `dim Sym^2 R^4=10`, `dim J_4=45`, `dim Sym^2(DF)=210`, `dim V_6=500`, `dim V6bos=590`, `dim V6big=780`; differentiated-Bianchi rank `15`; kernel `K_0 = L^2 (x) R15`, `dim 90`; `R15 = S_{(2,1,1)}R^4`; `J_4 = S_{(3,1)}R^4`; `Hom_{B4}(S_m,V_6)=(0,889,0,4413,0,12326,0)` for `m=0..6`; sector split `36+473+380=889`; kernel split `484=159+325`; `Hom_{B4}(S_1,L^2(x)R15)=159`; prime `1000003`; rank reach `(100,200,300,400,500)` at jets `(99,199,299,399,499)`; `sigma=1`, `kappa<1`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`TOTAL PASS 39 FAIL 0`, reproducible runtime about 100 s dominated by the exact rank certificate).
- **One-line public summary:** A deterministic connection-jet rank certificate proves the actual weight-6 gauge-invariant dictionary has dimension exactly 500 with kernel `L^2 (x) R15` (dim 90), yielding exact B4 first-order multiplicity 889 (rather than ambient 1373 or bosonic 1048), so the first-order dimension-6 OPE channel survives and `sigma=1`, `kappa<1` stand at the finite-dictionary level.
- **Opening exploited -> result -> ledger change:** the referee-flagged three-level weight-6 conflict (`1373` ambient / `1048` bosonic / `889` actual conditional) -> deterministic rank-500 proof of `dim V_6=500`, exact kernel `L^2 (x) R15`, exact B4 character and `Hom` table with `889` unconditional in the finite B4 dictionary -> C14-L2 moves from "exact actual multiplicity open in `[1,1048]` / `889` conditional" to `PROVED` finite dictionary `dim V_6=500`, exact first-order B4 multiplicity `889`; C14-L3 retains `sigma=1`, `kappa<1` (actual-Wilson subtraction/dynamics remain `OPEN`).

---

## 1. The weight-6 dictionary and its candidate generators

Fix `SU(2)` with Lie algebra `su(2)` and the unique (up to scale) invariant symmetric bilinear form `<.,.>`. Let `L^2 = Lambda^2 R^4` (`dim 6`), with basis the coordinate planes `F_{ij}` (`i<j`), and let a covariant letter be `D_{mu_1}...D_{mu_k}F_{nu rho}` of weight `k+2`. The dictionary `V_d` of gauge-invariant local polynomials of weighted degree `d` (all letter identities - antisymmetry, Bianchi, Ricci, invariant-theoretic - already imposed as functions on smooth connections) is spanned at weight 6 by terms with `n=1,2,3` letters:

- `n=1`: an invariant linear form on `su(2)` vanishes (`su(2)=[su(2),su(2)]`), so there are no single-letter terms.
- `n=3`, weights `(2,2,2)`: three curvature letters `F`. For `SU(2)` the unique invariant trilinear form is the alternating `f^{abc}` (the symmetric `d^{abc}` vanishes). Thus the three-curvature sector is `Lambda^3(L^2)`, dimension `C(6,3)=20`.
- `n=2`, weights `(3,3)`: two letters `D_mu F_{nu rho}`, where the Bianchi identity `D_{[rho}F_{mu nu]}=0` reduces `R^4 (x) L^2` (`dim 24`) to `DF = (R^4 (x) L^2)/Lambda^3 R^4` (`dim 20`). The invariant bilinear form is symmetric and the two letters have equal weight, so the antisymmetric part maps to zero and the sector is `Sym^2(DF)`, dimension `20*21/2=210`.
- `n=2`, weights `(2,4)`: one curvature `F` (`L^2`) and one weight-4 letter `D_mu D_nu F_{rho sigma}`. Decompose
  `D_mu D_nu F = D_{(mu}D_{nu)}F + (1/2)[D_mu,D_nu]F`.
  The Ricci identity `[D_mu,D_nu]F=[F_{mu nu},F]` makes the antisymmetric derivative part a product of two curvature letters; contracted with the standalone `F` it is cubic in `F` and therefore lies in the three-curvature sector `Lambda^3(L^2)`. The symmetric second derivative lives in `Sym^2(R^4) (x) L^2` (`dim 10*6=60`), tensored with the standalone `F` (`L^2`) for the color pairing: ambient `L^2 (x) Sym^2(R^4) (x) L^2`, dimension `360`. This is further quotiented by the differentiated Bianchi identities in Section 2.

Hence the formal bosonic weight-6 word space is

```
V6bos = Lambda^3(L^2)  (+)  [L^2 (x) Sym^2(R^4) (x) L^2]  (+)  Sym^2(DF),
dim V6bos = 20 + 360 + 210 = 590.
```

The unsymmetrized ambient `V6big = Lambda^3(L^2) (+) [L^2 (x) Sym^2 R^4 (x) L^2] (+) (DF (x) DF)` has `dim 780`; replacing `Sym^2(DF)` (`210`) by `DF (x) DF` (`400`) is the exchange-symmetry overcount `+190` in the `C`-sector, producing the `1373 -> 1048` correction in the table below.

## 2. Upper bound `dim V_6 <= 500` and the 90-dimensional relation space

The weight-4 letter `D_mu D_nu F_{rho sigma}` symmetric in `mu,nu` sits in `VJ = Sym^2(R^4) (x) L^2` (`dim 60`). The differentiated Bianchi identity `D_d(D_a F_{bc}+D_b F_{ca}+D_c F_{ab})=0` yields, for each direction `d` and triple `{a,b,c} ⊂ {0,1,2,3}`, the tensor

```
R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab}  in  Sym^2(R^4) (x) L^2,
```

where `S_{da}` is the symmetric pair basis element. There are `4*C(4,3)=16` vectors; exact rational row reduction gives rank **15** (the 15-dimensional submodule is `R15 = S_{(2,1,1)}R^4`). The quotient `J_4 = VJ/R15` has dimension `60-15=45` and character `h_3 h_1 - h_4 = chi_{S_{(3,1)}R^4}` on every one of the 384 B4 elements (checked directly from the rational B4 action on `VJ` and on the relation span; the span is B4-invariant).

Now fix a relation `r in R15` and a standalone curvature plane `X`. Contracting the symmetric second-derivative combination with `F_X` gives, using `D_dD_a = D_{(d}D_{a)} + (1/2)[D_d,D_a]` and the differentiated Bianchi identity `D_d(D_aF_{bc}+D_bF_{ca}+D_cF_{ab})=0`,

```
<F_X, [D_(d}D_{a)}F_{bc} + cyc]> = <F_X, [F_{da},F_{bc}] + cyc>.
```

The right side is a sum of cubic curvature invariants, i.e. an element of the `Lambda^3(L^2)` sector. Therefore each of the `6*15 = 90` pairs `(X,r)` produces a linear relation between the `B`-sector generator and an `A`-sector cubic word. These 90 relations are linearly independent because their projections to the `B`-sector `L^2 (x) R15` are linearly independent. Consequently there is a 90-dimensional subspace `K_0 ≅ L^2 (x) R15` in the kernel of evaluation on connections, so the image of the 590 generators has dimension at most

```
20 + (360 - 90) + 210 = 20 + 270 + 210 = 500.
```

Thus `dim V_6 <= 500` and `chi_{V_6}` is at most

```
chi_{V_6} = chi_{Lambda^3 L^2} + chi_{L^2} chi_{J_4} + chi_{Sym^2 DF}.
```

Equality requires that the 500 remaining generators are linearly independent as functions on connections; Section 3 supplies a deterministic certificate.

## 3. Deterministic rank-500 connection-jet certificate (`PROVED`)

### 3.1 Jet evaluation

Gauge-fix the connection at the origin by `A_mu(0)=0` (every smooth connection is gauge-equivalent to one with this condition, and all words are gauge invariant). Taylor-expand `A_mu^a(x)` through total degree 3:

```
A_mu^a(x) = sum_{1<=|alpha|<=3} c_{mu,a,alpha} x^alpha,   a in {1,2,3}, mu in {0,1,2,3},
```

giving `4*3*(4+10+20)=408` jet coordinates. The value at the origin of any weight-6 letter uses at most these 3-jets:

```
F_{mu nu}(0) = d_mu A_nu(0) - d_nu A_mu(0),
(D_rho F_{mu nu})(0) = coefficient of x^rho in d_rho F_{mu nu},
(D_mu D_nu F_{rho sigma})(0) = coefficient of x^mu in D_nu F_{rho sigma}(x),
```

where `F = dA - dA + [A,A]` truncated to degree 2 and `D_nu F = d_nu F + [A_nu,F]` to degree 1; the polynomial identity `D_aF_{bc}+D_bF_{ca}+D_cF_{ab}=0` holds exactly on the truncated jet polynomials (checked).

The 590 generator functionals are:

- `A`-sector (20): `det(F_p,F_q,F_r)` (`f^{abc}` contraction) for the 20 triples of planes;
- `B`-sector (360): `<F_p, (D_mu D_nu + D_nu D_mu)F_q>` for `p,q in 0..5`, `0<=mu<=nu<=3`;
- `C`-sector (210): `<f_alpha, f_beta>` for `alpha<=beta` over 20 independent components of `DF` (obtained by deleting one term from each of the four Bianchi relations `DF_a F_bc + cyclic=0`; the remaining 20 coordinates are a basis).

Every entry is an explicit polynomial with integer coefficients in the 408 integer jet coordinates. The evaluation uses no division and no floating point.

### 3.2 Deterministic jets and exact modular elimination

For jet index `i=0,...,499` the 408 coefficients are generated deterministically by the LCG

```
state = state0(i) = 1000+i;   state <- (1103515245*state + 12345) mod 2^31;   c <- state mod 1000003.
```

The modulus `p=1000003` is prime (verified by trial division). For each of the 500 fixed integer jets, the 590 integer polynomial values are computed in `F_p` by exact modular arithmetic. Incremental Gaussian elimination over `F_p` on the resulting `500 x 590` matrix gives rank exactly **500**, reaching ranks `100, 200, 300, 400, 500` at jets `99, 199, 299, 399, 499` (see `checks.log`). Hence the matrix contains a `500 x 500` minor with determinant nonzero modulo `p`. That determinant is an integer nonzero mod `p`, therefore nonzero over `Q`, so the 590 generator functions have `Q`-rank at least 500. This is a fully deterministic certificate: the 500 jets are an explicit finite list and the rank calculation is exact; there is no random sampling and no Schwartz-Zippel error term.

Combining with the upper bound `<= 500` of Section 2:

> **Theorem.** The weight-6 gauge-invariant dictionary `V_6` has dimension exactly `500`, kernel exactly `K_0 = L^2 (x) R15` (dimension `90`) in the 590-dimensional formal word space `V6bos`, and B4-character
> `chi_{V_6} = chi_{Lambda^3 L^2} + chi_{L^2} chi_{J_4} + chi_{Sym^2 DF}`.

The checks also verify that the four Bianchi relations hold on the truncated jet polynomials and that the 90 Bianchi `B`-combinations lie in the 20-dimensional `A`-sector span on a sample of jets (rank stays 20).

## 4. Exact B4 character and channel multiplicities

For `g` in the 384-element hyperoctahedral group `B4` of signed permutation matrices, let `p_k(g)=tr(g^k | R^4)`. The exact character formulas are

```
chi_R4 = p1,                         chi_L2 = (p1^2 - p2)/2,
chi_Lambda3R4 = (p1^3 - 3 p1 p2 + 2 p3)/6,
chi_DF = p1 chi_L2 - chi_Lambda3R4 = (p1^3 - p3)/3,
chi_V4 = (chi_L2^2 + chi_L2(g^2))/2, chi_J4 = h3 h1 - h4,
chi_V6 = e3(chi_L2) + chi_L2 chi_J4 + Sym^2(chi_DF),
chi_{S_m} = h_m p1 chi_V4,           h_m via m h_m = sum_{k=1}^m p_k h_{m-k}.
```

Exact inner products `(1/384) sum_{g in B4} chi_X(g) chi_Y(g)` give:

| source `S_m = Sym^m R^4 (x) R^4 (x) V_4` | m=0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Hom_{B4}(S_m, V6big)` (ambient, dim 780) | 0 | 1373 | 0 | 6841 | 0 | 19142 | 0 |
| `Hom_{B4}(S_m, V6bos)` (bosonic, dim 590) | 0 | 1048 | 0 | 5202 | 0 | 14534 | 0 |
| `Hom_{B4}(S_m, V_6)` (actual, dim 500) | 0 | **889** | 0 | 4413 | 0 | 12326 | 0 |

At `m=1` the exact sector splits are:

```
V6big: 36 (Lambda^3 L^2) + 632 (L^2 (x) Sym^2 R^4 (x) L^2) + 705 (DF (x) DF) = 1373
V6bos: 36                    + 632                                  + 380 (Sym^2 DF) = 1048
V_6:   36                    + 473 (L^2 (x) J_4)                   + 380 (Sym^2 DF) = 889
kernel: 1373 - 889 = 484 = 325 (exchange sector DF (x) DF -> Sym^2 DF) + 159 (L^2 (x) R15)
```

with `Hom_{B4}(S_1, L^2 (x) R15)=159` computed from the exact trace on `R15`. Controls: `Hom_{B4}(R^4 (x) V_4, V_6)=0` (order-zero selection), `Hom_{B4}(R^4 (x) V_4, V_5)=53` (degree-5 channel), and `dim V_5=120`. The `J_4` quotient character agrees with `h_3 h_1 - h_4` on all 384 group elements; `R15` is B4-invariant (checked by reconstructing every transformed basis vector from the 15-dimensional basis).

## 5. Consequence for the channel margin

The first-order `m=1,w=6,d_C=6` channel multiplicity is the exact integer `889`, not merely `>=3`, not `1048`, and not the ambient `1373`. Therefore B4 symmetry, antisymmetry/Bianchi/Ricci identities and the full weight-6 dictionary relations do not remove it. Its exact raw factor (checked on the grid `L in {2,3,5,7,16}`, `N in {1,2,3,5,8}` with exact `Fraction` arithmetic) is

```
raw(m=1,w=6,d_C=6) = a^{-1} L sum_{j=0}^{N-1} s_j
                    = a^{-1} L (1-a)/(L-1)
                    = sum_{j=0}^{N-1} s_j^{-1}
                    = raw(m=0,w=7,d_C=6).
```

After exact coincident subtraction of `{0,4,5}` (`d_C<=5`), the worst retained channel has `sigma=1` and the fixed-subtraction weight-floor tolerance is `kappa<1` (equivalently `eta in (0,1-kappa)` in the `(IB_eta)` chain; the endpoint is closed iff the net log power `<=0`). The alternative `sigma=0, kappa<2` margin requires an additional dynamical vanishing of this first-order channel or explicit subtraction through `d_C<=6`; neither is proved for the actual Wilson measure. All assumptions about the Wilson OPE, the extended joining-scale `(I1)` and the density floor remain `OPEN`.

## 6. Reproducibility and checks

`python3 checks.py > checks.log 2>&1` (pure Python 3 standard library, deterministic, reads no files). `checks.log` records **TOTAL PASS 39 FAIL 0**:

- **A (characters):** 384 signed permutation matrices; exact dimensions of `L^2`, `DF`, `V_4`, `V_5`, `Lambda^3(L^2)`, `Sym^2(DF)`, `Sym^m R^4`.
- **B (relations/character):** rank 15 of the 16 differentiated-Bianchi tensors; B4-invariance of `R15`; `dim J_4=45`; `J_4` character equals `h_3 h_1 - h_4` on all 384 elements; `dim V_6=500`, `dim V6bos=590`, `dim V6big=780`; Hom tables `(0,1373,0,6841,0,19142,0)`, `(0,1048,0,5202,0,14534,0)`, `(0,889,0,4413,0,12326,0)`; sector splits `36+473+380`, `36+632+705`, `36+632+380`; kernel `159+325=484`; `Hom(S_1,L^2(x)R15)=159`; order-zero `0` and `V_5` control `53`.
- **C (deterministic rank):** prime `1000003`; Bianchi identity on jet polynomial; rank of 500 explicit integer jets x 590 features mod `1000003` equals 500, with rank progression recorded; combined exact `dim V_6=500`; 90 Bianchi `B`-combinations lie in the 20-dimensional `A`-span on sample.
- **D (channel arithmetic):** exact raw-factor identity on the `(L,N)` grid; `kappa<1` window arithmetic; final dictionary-level consequence `889>0`, order-zero `0`.

The only non-instant step is Section C's modular elimination (about 100 seconds in pure Python); it prints progress at ranks `100,200,300,400,500`.

## 7. Scope, open leaves, and credits

- **PROVED (finite exact):** `dim V_6=500` via deterministic rank-500 certificate and explicit 90-dimensional kernel `L^2 (x) R15`; exact B4 character of `V_6`; exact B4 Hom table `(0,889,0,4413,0,12326,0)` and ambient/bosonic controls; sector and kernel decompositions; `J_4 = S_{(3,1)}R^4`; order-zero `0` and `V_5` control `53`; exact raw-factor identity and `kappa<1` window arithmetic.
- **PROVED-CONDITIONAL:** with exact `{0,4,5}` subtraction and the dictionary-nonzero first-order `m=1,w=6,d_C=6` channel retained, the post-subtraction margin is `sigma=1` and the weight-floor tolerance is `kappa<1`.
- **OPEN (actual 4D SU(2) Wilson):** the actual Wilson OPE coefficient of the first-order `d_C=6` channel; extended `(I1)`; `(H-OPE-ext)` with exact coincident subtraction of `d_C<=5`; `(I2)`; `E`/Hypothesis 10.16; Ward/F3; frame/scalar E1; scalar Wightman reconstruction; mass gap; Clay problem. The dictionary results here are finite representation theory and do not assert a dynamical Wilson OPE coefficient.
- **Credits:** Smith, "Yang-Mills mass gap" manuscript (Zenodo `24094979`, CC-BY-4.0), `sec05.tex` dictionary definition `s05:def:dictionary` and `sec07.tex` `s07:rem:IB` for statement-fidelity context only; prior-wave internal computations for the ambient `1373`, bosonic `1048`, connection-jet `500/889` proposal and channel/subtraction theorem were read as claims and independently re-derived/certified here. No external unlicensed material was copied or used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
