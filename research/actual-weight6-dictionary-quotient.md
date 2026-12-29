# Exact actual weight-6 dictionary quotient, first-order channel multiplicity 889, and exact d_C <= 5 subtraction scope

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact finite representation theory and deterministic connection-jet linear algebra).** The actual Smith weight-6 gauge-invariant local-polynomial dictionary is
     `V_6 = Lambda^3(L^2) (+) [L^2 (x) J_4] (+) Sym^2(L^3)`, with `dim V_6 = 20 + 6*45 + 210 = 500`, where `L^2 = Lambda^2 R^4` (dim 6), `DF = (R^4 (x) L^2)/Lambda^3 R^4 = L^3` (dim 20), `J_4 = S_(3,1) R^4` (dim 45) is the quotient of `Sym^2 R^4 (x) L^2` (dim 60) by the 15-dimensional differentiated-Bianchi relation module `R_15`, and `Sym^2(L^3)` uses the bosonic exchange symmetry of the two weight-3 letters. The evaluation map on the 590-dimensional bosonic ambient `V6bos = Lambda^3(L^2) (+) [L^2 (x) Sym^2 R^4 (x) L^2] (+) Sym^2(L^3)` has kernel exactly the 90-dimensional `B_4`-module `L^2 (x) R_15`; hence `dim V_6 = 590 - 90 = 500`.
  2. **`PROVED` (exact B_4 character averages over all 384 signed permutation matrices).** For `S_m = Sym^m R^4 (x) R^4 (x) V_4` with `V_4 = Sym^2(L^2)` (dim 21):
     ```
     Hom_{B4}(S_m, V6big) = (0, 1373, 0, 6841, 0, 19142, 0, 40998, 0)   [ambient, dim 780]
     Hom_{B4}(S_m, V6bos) = (0, 1048, 0, 5202, 0, 14534, 0, 31102, 0)   [bosonic ambient, dim 590]
     Hom_{B4}(S_m, V_6)   = (0,  889, 0, 4413, 0, 12326, 0, 26374, 0)   [ACTUAL dictionary, dim 500], m=0..8.
     ```
     The actual first-order (`m=1, w=6, d_C=6`) multiplicity is exactly **889**, not 1373: `36` (`Lambda^3(L^2)`) + `473` (`L^2 (x) J_4`) + `380` (`Sym^2(L^3)`) = `889`. Order-zero selection is exact: `Hom_{B4}(R^4 (x) V_4, V_6) = 0`; `Hom_{B4}(R^4 (x) V_4, V_5) = 53`.
  3. **`PROVED` (exact deterministic certificate, no probabilistic sampling).** The 16 differentiated-Bianchi relation vectors in `Sym^2 R^4 (x) L^2` have exact rational rank 15; the resulting `R_15` is `B_4`-invariant and its direct action trace equals `chi_{h2*L2 - h1*h3 + h4}` for all 384 `g`. All 90 relation vectors (`6` choices of `F` index times `15` relations) are constructed explicitly with exact integral `Lambda^3(L^2)` cubic corrections, verified symbolically as polynomial identities in the jet variables. Fixed deterministic integer 3-jets give evaluation rank **500** over `F_1000000007` and independently over `F_1000000009` (500 samples each; rank 500 at sample 500 and stable over the remaining samples). Rank 500 over a prime field proves rank over `Q` at least 500; the 90 explicit independent kernel vectors prove image dimension at most 500; hence kernel dimension is exactly 90 and `dim V_6 = 500`.
  4. **`ERRATUM` / adjudication of the three-level multiplicity.** The quoted `1373` is an **ambient** (`V6big`, dim 780) multiplicity and must not be used as the actual dictionary multiplicity. The intermediate `1048` is only the bosonic-ambient upper bound (`V6bos`, dim 590). The exact actual dictionary multiplicity is **889**, with `1373 - 889 = 484 = 159 + 325`: `159 = dim Hom_{B4}(S_1, L^2 (x) R_15)` from differentiated-Bianchi relations and `325 = dim Hom(S_1, Lambda^2(L^3))` from the exchange antisymmetry killed by passing `DF (x) DF` (dim 400) to `Sym^2(DF)` (dim 210).
  5. **`PROVED` (finite/kinematic exact subtraction scope for `d_C <= 5`).** The degree-5 dictionary is `V_5 = L^2 (x) DF` (dim 120), containing the total-derivative subspace `TDF = partial(V_4) = R^4 (x) V_4` (dim 84) and the non-total-derivative quotient `Q = V_5/TDF` (dim 36). Exact character averages give `Hom_{B4}(R^4, Q)=0` (order-zero total-derivative lemma) but `Hom_{B4}(Sym^2 R^4 (x) R^4, Q)=4` (and `18, 48` at `m=4,6`; closed form `r(r+1)^2` at `m=2r`), so exact coincident subtraction of the full `d_C=5` channel must include the `Q`-sector and cannot be reduced to total derivatives. The low subtraction space has dimension `1 + 21 + 120 = 142` (`141` under connectedness killing `d_C=0`); the unique inclusion-minimal downward-closed passing set with `sigma_worst<2` at `(w,kappa,theta)=(7,0,0)` is `{0,4,5}` (`{4,5}` connected). Unremoved `d_C=0,4,5` give `sigma=7,3,2`; any unremoved `d_C<=5` piece leaves `sigma>=2`.
  6. **`PROVED-CONDITIONAL` (channel margin from named Wilson OPE inputs).** The first-order `m=1,w=6,d_C=6` channel is genuinely present in the actual dictionary (dim 889), so no `B_4` character or local-letter identity removes it; absent an extra dynamical vanishing or exact `d_C=6` subtraction, after exact `d_C<=5` subtraction the worst remaining dictionary channel is `d_C=6` with raw factor `a^{-1} L(1-a)/(L-1)` (equal to the `m=0,w=7,d_C=6` factor), giving `sigma=1` and fixed-subtraction weight-floor tolerance `kappa<1`. If that channel is dynamically killed or subtracted, `d_C=7` is critical and gives `sigma=0` with `kappa<2`.
- **Scope:** exact finite `B_4` representation theory, exact connection-jet polynomial identities, and exact kinematic channel algebra. `889` is a multiplicity in the local-polynomial dictionary, **not** a statement that the actual 4D SU(2) Wilson OPE coefficient is nonzero. Actual-Wilson OPE subtraction, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `E`/Hypothesis 10.16, Ward/F3 as Wilson theorems, scalar Wightman reconstruction, and mass gap remain `OPEN`.
- **Constants:** `dim R^4=4`; `dim L^2=6`; `dim V_4=21`; `dim DF=L_3=20`; `dim R_15=15`; `dim J_4=45`; `dim V_5=120`; `dim TDF=84`; `dim Q=36`; `dim V6big=780`; `dim V6bos=590`; `dim V_6=500`; kernel `dim=90`; `Hom(S_1,V6big)=1373`; `Hom(S_1,V6bos)=1048`; `Hom(S_1,V_6)=889=36+473+380`; excess `484=159+325`; `Hom(S_m,V_6)=(0,889,0,4413,0,12326,0,26374,0)` for `m=0..8`; `Hom(Sym^2 R^4 (x) R^4,Q)=4`; raw identity `a^{-1}L(1-a)/(L-1)`; `sigma=1`, `kappa<1`; low space `142` / connected `141`; minimal subtraction `{0,4,5}` / `{4,5}`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (**34 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no third-party imports, no file reads).
- **One-line public summary:** The actual weight-6 gauge-invariant local-polynomial dictionary has dimension 500 and exact `B_4` first-order residual-frame multiplicity 889 (decomposed as 36+473+380), correcting the ambient overcount 1373 and the bosonic bound 1048; exact `d_C<=5` subtraction must include the full degree-5 quotient `Q` (dim 36), with minimal subtraction set `{0,4,5}` and margin `sigma=1`, `kappa<1` conditional on the named Wilson OPE inputs.
- **Opening exploited:** the seed chain's first-order `d_C=6` decision used the ambient `V6big` multiplicity 1373; prior repairs left only `dim Hom(S_1,V_6) >= 3` or a randomized-sampling claim of 889, with `1048` as a bosonic upper bound and the exact actual quotient unresolved. This lane independently resolved the actual quotient deterministically (explicit 90 kernel vectors with exact cubic corrections plus fixed-jet rank 500 over two prime fields) and folded in the `d_C=5` quotient `Q` obstruction to state the full `d_C<=5` subtraction scope.
- **Ledger item moved:** C14-L2 ("Exact OPE coincident subtraction of `d_C <= 5`; B4 weight-6 selection and multiplicity 1373"): the finite dictionary/representation status moves from ambient/upper-bound/random claims to exact `V_6` (dim 500), exact actual multiplicity `889`, exact kernel `L^2 (x) R_15` (dim 90), and exact `Q`-inclusive `d_C<=5` subtraction scope; actual 4D SU(2) Wilson coincident subtraction and OPE remain `OPEN`.

---

## 1. Actual weight-6 dictionary as a function space

Let `A` be a smooth `su(2)`-valued connection on `R^4`, `F_{mu nu} = partial_mu A_nu - partial_nu A_mu + [A_mu,A_nu]`, and `D_mu = partial_mu + ad(A_mu)`. Smith's dictionary `V_d` consists of gauge-invariant functions `A |-> O(A)(0)` formed from covariant letters `D_{mu_1}...D_{mu_k}F_{nu rho}` of weight `k+2`, with all letter identities (antisymmetry, Bianchi, Ricci, and invariant-theoretic relations) imposed. At weight 6 there are three possible letter-type sectors:

1. **Three weight-2 curvature letters (`n=3`, weights `2+2+2`).** The unique `SU(2)`-invariant trilinear form on `su(2)` is the alternating form `epsilon^{abc}` (the symmetric `d^{abc}` vanishes for `su(2)`). The tensor word space is `Lambda^3(L^2)`, dimension `C(6,3)=20`, represented by the 20 determinants `det(F_a,F_b,F_c)` for triples of coordinate planes `a<b<c`. These are independent cubic polynomials in the 18 components of `F` (fixing three vectors to the standard color basis isolates each coefficient).
2. **One curvature and one weight-4 letter (`n=2`, weights `2+4`).** The unique invariant bilinear form on `su(2)` is symmetric, giving `<F, D^2 F>`. Writing `D_mu D_nu F = D_{(mu}D_{nu)}F + (1/2)[F_{mu nu},F]`, the commutator part is a product of two curvatures; contracted with the outer `F` it lies in the `Lambda^3(L^2)` cubic sector. Thus modulo the cubic sector the weight-4 letter is the symmetric second derivative in `Sym^2 R^4 (x) L^2` (dimension `10*6=60`), subject to the differentiated-Bianchi relations of Section 2, giving `L^2 (x) J_4` (dimension `6*45=270`).
3. **Two weight-3 letters (`n=2`, weights `3+3`).** Each letter `D_a F_{bc}` satisfies the four Bianchi relations `D_a F_{bc}+D_b F_{ca}+D_c F_{ab}=0` in `R^4 (x) L^2` (dimension 24), so it lies in `L_3 = (R^4 (x) L^2)/Lambda^3 R^4` (dimension 20; `L_3 = DF` as `B_4`-modules). The symmetric invariant bilinear form and identical letter types make the word symmetric under exchange of the two letters; the antisymmetric `Lambda^2(L_3)` (dimension 190) is killed, leaving `Sym^2(L_3)` (dimension `20*21/2=210`).

The ambient spaces are therefore
```
V6big = Lambda^3(L^2) (+) [L^2 (x) Sym^2 R^4 (x) L^2] (+) [DF (x) DF],  dim = 20+360+400 = 780,
V6bos = Lambda^3(L^2) (+) [L^2 (x) Sym^2 R^4 (x) L^2] (+) Sym^2(L^3),  dim = 20+360+210 = 590.
```
`V6big` is the formal ambient before imposing bosonic exchange and the differentiated-Bianchi quotient on second derivatives; `V6bos` still overcounts the actual function space because the differentiated-Bianchi relations identify 90 linear combinations of the `B`-sector generators with cubic `F` polynomials and the relation components are not independent coordinates.

---

## 2. Differentiated-Bianchi relation module `R_15` and `J_4`

Differentiating the Bianchi identity `D_b F_{cd} + D_c F_{db} + D_d F_{bc}=0` covariantly by `D_e` and using `[D_e,D_b] = ad(F_{eb})` gives, after symmetrizing the second derivative `S_{eb}F_{cd} = D_eD_bF_{cd} + D_bD_eF_{cd}`,
```
S_{ea}F_{bc} + S_{eb}F_{ca} + S_{ec}F_{ab}
  = -([F_{ea},F_{bc}] + [F_{eb},F_{ca}] + [F_{ec},F_{ab}]).
```
The left side is a relation vector `R_{e;abc}` in `Sym^2 R^4 (x) L^2` (dimension 60): for each triple `a<b<c` and each `e in {0,1,2,3}` there are `4*4=16` vectors
```
R_{e;abc} = S_{ea} (x) F_{bc} + S_{eb} (x) F_{ca} + S_{ec} (x) F_{ab}.
```
Exact rational Gaussian elimination gives rank **15**; one linear combination vanishes identically, and the 15-dimensional subspace `R_15` is `B_4`-invariant. The quotient `J_4 = Sym^2 R^4 (x) L^2 / R_15` has dimension `60-15=45`; its character is `chi_{J4}(g) = h_1(g)h_3(g)-h_4(g)` (the Schur `(3,1)` character) for all 384 `g in B_4`. Direct exact trace computation of the `B_4` action on the 15-dimensional row space confirms `chi_{R15}(g) = h_2(g) chi_{L2}(g) - chi_{J4}(g)` and `chi_{R15}(e)=15`.

When contracted with the outer curvature `F_b` to form the `B`-sector weight-6 words, each relation gives a `B_4`-equivariant linear identity between `B`-sector generators and a cubic `F` polynomial in the `A`-sector. There are `6 * 15 = 90` such identities (one for each first curvature plane `b` and each basis relation of `R_15`); their `B`-components span `L^2 (x) R_15` (dim 90) and are linearly independent.

---

## 3. Kernel theorem and deterministic rank certificate

**Theorem 3.1 (`PROVED`).** The connection-3-jet evaluation map `ev : V6bos -> C^infty(J^3 A)` has kernel exactly `L^2 (x) R_15` (dim 90) and image `V_6` with `dim V_6 = 500`.

**Proof.**

*(i) Upper bound: 90 explicit kernel vectors.* For every basis relation `R in R_15` and every `b in {0,...,5}`, the differentiated-Bianchi identity expresses the `B`-combination `sum_{p,a} R_{p,a} <F_b, DDF_{p,a}>` as the contraction `<F_b, Q_R(F)>` of a quadratic `su(2)`-valued polynomial `Q_R(F)` (the bracket sum above). The space of `SU(2)`-invariant cubic polynomials in `F` is exactly the 20-dimensional `Lambda^3(L^2)` span of the determinants `det(F_a,F_b,F_c)`. Our `checks.py` solves the exact rational linear system expanding `<F_b,Q_R(F)>` in this 20-element determinant basis for every `(R,b)` and obtains **integral** coefficients (all denominators 1). Thus for each of the 90 pairs `(R,b)` we obtain an explicit vector `ker_{R,b} = B_{R,b} - A_{R,b}` in `A (+) B` whose `B`-component is the `6 x 15` relation vector and whose `A`-component is the cubic correction; symbolically the polynomial identity `B_{R,b} = A_{R,b}` holds identically on all connections by the differentiated-Bianchi and Ricci identities. The 90 vectors are linearly independent (their `B`-projections have rank 90 over `F_p` and over `Q`), so `dim ker ev >= 90` and `dim im ev <= 590-90 = 500`.

*(ii) Lower bound: deterministic rank 500.* `checks.py` evaluates the 590 `V6bos` basis polynomials on fixed deterministic integer connection 3-jets modulo two independent primes `p1=1000000007` and `p2=1000000009` (a fixed 64-bit LCG with seed 20261224, no probability used in the proof). At each prime, exact incremental Gaussian elimination reaches rank **500** at sample 500 and remains stable through 505 samples (500 samples at the second prime). The 500x500 evaluation minor is nonzero modulo each prime, so the same fixed integer evaluation matrix has rank at least 500 over `Q`; therefore `dim im ev >= 500`. Together with the 90 kernel vectors, `dim im ev = 500` and `dim ker ev = 90`.

*(iii) Kernel module.* The evaluation map is `B_4`-equivariant; the 90 graph vectors have `B`-projections spanning `L^2 (x) R_15`, and projection to the `B`-sector is injective on them (their `A`-components are uniquely determined cubic corrections). Since `dim ker ev = 90 = dim(L^2 (x) R_15)`, the kernel is exactly `L^2 (x) R_15` as a `B_4`-module.

*(iv) Sector injection and C-sector independence.* At the level of 3-jets, the coordinates `F` (18 components), `DF` (60 components modulo 4 Bianchi relations) and symmetric `DDF` modulo the 15 differentiated-Bianchi relations (135 free components) are independent: the linearized map from Taylor coefficients `(b,c,d)` of a connection to `(F_lin, DF_lin, DDF_lin)` has ranks `18`, `60`, `135` (total 213), and the differentiated-Bianchi relations express 45 `DDF` components polynomially in terms of `F` and the remaining 135 free `DDF` components. Hence the coordinate ring of the jet image is a polynomial ring in `(F, DF, free DDF)`. The `A`-sector cubic polynomials in `F` are 20-dimensional and independent; after eliminating the relation components, the `B`-sector contributes `360-90=270` independent functions linear in `free DDF` with `F`-linear coefficients (and its 90 relation combinations land in the `A`-sector, already counted); the `C`-sector is quadratic in `DF` with constant coefficients and the space of `SO(3)`-invariant quadratic forms on `L^3 (x) su(2)` is `Sym^2(L^3)`, dimension 210, intersecting the `A+B` sector trivially because `DF` is an independent coordinate. Thus `dim V_6 = (20+270)+210 = 500`, matching the evaluation rank.
`q.e.d.`

---

## 4. Exact `B_4` multiplicities and adjudication: 1373 (ambient) vs 1048 (bosonic) vs 889 (actual)

For `S_m = Sym^m R^4 (x) R^4 (x) V_4` with `V_4 = Sym^2(L^2)`, the multiplicity is the exact integer average
```
Hom_{B4}(S_m, V) = (1/384) sum_{g in B4} chi_{S_m}(g) chi_V(g).
```
The characters used (all exact integers from `p_k(g)=tr(g^k)` on signed permutation matrices, with `h_m` the complete homogeneous characters via Newton's recurrence `m h_m = sum_{k=1}^m p_k h_{m-k}`) are
```
chi_R4 = p1,  chi_L2 = (p1^2-p2)/2,  chi_Lambda3R4 = (p1^3-3 p1 p2 + 2 p3)/6,
chi_L3 = chi_R4*chi_L2 - chi_Lambda3R4 = chi_DF,  chi_J4 = h1*h3 - h4,
chi_V4 = (chi_L2(g)^2 + chi_L2(g^2))/2,
chi_Lambda3L2 = (chi_L2(g)^3 - 3 chi_L2(g)chi_L2(g^2) + 2 chi_L2(g^3))/6,
chi_Sym2L3 = (chi_L3(g)^2 + chi_L3(g^2))/2,
chi_V6actual = chi_Lambda3L2 + chi_L2*chi_J4 + chi_Sym2L3,
chi_V6big = chi_Lambda3L2 + chi_L2*h2*chi_L2 + chi_L3^2,
chi_V6bos = chi_Lambda3L2 + chi_L2*h2*chi_L2 + chi_Sym2L3.
```
Exact character averages over all 384 elements give the table displayed in the Integrator card. The `m=1` sector decompositions are:
```
ambient V6big: Lambda^3(L2) 36 + [L2 (x) Sym^2R4 (x) L2] 632 + [DF (x) DF] 705 = 1373
bosonic V6bos: Lambda^3(L2) 36 + [L2 (x) Sym^2R4 (x) L2] 632 + Sym^2(L3)   380 = 1048
actual  V_6  : Lambda^3(L2) 36 + [L2 (x) J4]          473 + Sym^2(L3)   380 =  889
```
The differences are exact: `1373 - 1048 = 325 = 705 - 380` (exchange antisymmetry `Lambda^2(L^3)` killed), and `1048 - 889 = 159 = dim Hom_{B4}(S_1, L^2 (x) R_15)` (differentiated-Bianchi quotient); total ambient-to-actual difference `484 = 159 + 325`. Order-zero (`m=0`) vanishes on `V6big` (hence on every quotient) and equals 0 on `V6bos` and `V_6`; `Hom_{B4}(R^4 (x) V_4, V_5)=53` is reproduced.

**Errata and credits.** The ambient computation in earlier reports is correct but `1373` is not an actual-`V_6` multiplicity; `1048` is a bosonic-ambient upper bound, not the actual value. Earlier randomized-sampling/character-assumption claims of 889 are superseded by the deterministic certificate here (same numerical value 889, now proved with explicit kernel vectors and fixed-jet rank over two primes). The order-zero selection rule `Hom(R^4 (x) V_4,V_6)=0` and the `d_C=5` multiplicity 53 stand.

---

## 5. Exact `d_C <= 5` subtraction scope including the degree-5 quotient `Q`

The degree-5 dictionary is `V_5 = L^2 (x) DF` (dimension `6*20=120`). The total derivatives of degree-4 words form `TDF = partial(V_4) = R^4 (x) V_4` (dimension `4*21=84`), and `Q = V_5/TDF` has dimension 36. Exact character computation gives (for `m=0..8`)
```
Hom_{B4}(Sym^m R^4 (x) R^4, V_5) = (3,0,26,0,89,0,212,0,415)
Hom_{B4}(Sym^m R^4 (x) R^4, TDF) = (3,0,22,0,71,0,164,0,315)
Hom_{B4}(Sym^m R^4 (x) R^4, Q)   = (0,0, 4,0,18,0, 48,0,100),
```
with closed form `r(r+1)^2` for even `m=2r` on `Q`, and `Hom_{B4}(R^4,Q)=0` (checked). Also `Hom_{B4}(R^4,TDF)=Hom_{B4}(R^4,V_5)=3` (Smith's order-zero total-derivative lemma), but at Taylor order `m=2` there are `4` independent `B_4`-equivariant degree-5 maps into the non-total-derivative quotient `Q`, parity-allowed (`Sym^2 R^4 (x) R^4` has central-inversion sign `-1`, `Q` sign `-1`) while `Hom_{B4}(Sym^2 R^4 (x) R^4, V_4)=0`. Therefore exact coincident subtraction of the full `d_C=5` channel must include the 36-dimensional `Q` sector and cannot be achieved by subtracting only total derivatives `TDF` or relying on `B_4` symmetry; an unremoved `Q` component leaves a `d_C=5` channel with `sigma=max(7-w,2+kappa)>=2` at `w=7`.

The low subtraction space is `V_0 (+) V_4 (+) V_5` of dimension `1+21+120=142` (`141` if connectedness kills the constant `d_C=0` channel; `Hom_{B4}(R^4,V_5)=3` and `Q` are the non-total-derivative content). Among downward-closed subsets of the allowed physical dimensions `{0,4,5,6,7,8}` (allowed dimensions are `{0} cup {d>=4}`; `V_1=V_2=V_3=0`), the subsets whose remaining channels all have `sigma<2` at `(w,kappa,theta)=(7,0,0)` are exactly `{0,4,5}`, `{0,4,5,6}`, `{0,4,5,6,7}`, `{0,4,5,6,7,8}`; the unique inclusion-minimal one is `{0,4,5}`, and under connectedness (`allowed={4,5,6,7,8}`) the unique minimal one is `{4,5}`. Unremoved `d_C=0,4,5` give `sigma=7,3,2`.

**Channel algebra and first-order `d_C=6`.** With `a=L^{-N}`, `s_j=aL^j`, floor loss `kappa`, damping `theta`, the exact channel exponent is `sigma(w,d;kappa,theta)=max(7-w-theta, 7-d+kappa-theta)`. After exact `d_C<=5` subtraction, the first-order `m=1,w=6,d_C=6` dictionary channel gives
```
raw(m=1,w=6,d_C=6) = a^{-1} L sum_{j=0}^{N-1} s_j = a^{-1} L(1-a)/(L-1)
                   = sum_{j=0}^{N-1} s_j^{-1} = raw(m=0,w=7,d_C=6),
```
verified exactly for `L in {2,3,5,7,16}`, `N in {1,2,3,5,8}`. Its actual dictionary multiplicity is `889 != 0`, so `B_4` symmetry alone does not exclude it; absent dynamical vanishing of the Wilson OPE coefficient or exact subtraction through `d_C=6`, the post-`d_C<=5` worst exponent is `sigma=1` and the fixed-subtraction weight-loss tolerance is `kappa<1` (with the `(IB_eta)` window as established previously; at `kappa<1` nonempty). If the `m=1,d_C=6` channel is dynamically removed or subtracted, `d_C=7` is critical (`sigma=0` with a log) and the tolerance improves to `kappa<2`. Leaving any `d_C<=5` piece unremoved (including a `Q` piece at `d_C=5`) forces `sigma>=2` and destroys the margin.

---

## 6. What is and is not proved

- **`PROVED` (finite/exact):** actual `V_6` decomposition and dimension 500; exact kernel `L^2 (x) R_15` dimension 90 via 90 explicit relation vectors with symbolic cubic corrections and deterministic rank 500 over two prime fields; exact `B_4` character of `R_15` and `V_6`; exact Hom table `(0,889,0,4413,0,12326,0,26374,0)` for `m=0..8`; sector split `36+473+380`; order-zero selection `0`; `d_C=5` multiplicity `53`; ambient/bosonic/actual adjudication `1373/1048/889` with `484=159+325`; `dim V_5=120`, `dim TDF=84`, `dim Q=36`, `Hom(Sym^2 R^4 (x) R^4,Q)=4`, quotient Hom table and closed form `r(r+1)^2`; minimal subtraction sets `{0,4,5}` and `{4,5}`; exact raw-factor identity and channel exponent table.
- **`ERRATUM`:** `1373` as an actual-`V_6` multiplicity (it is ambient only); `1048` as exact actual multiplicity (it is a bosonic upper bound); any claim that total derivatives alone subtract the `d_C=5` channel (the 36-dimensional `Q` sector, with its 4-dimensional `m=2` equivariant part, must be included).
- **`PROVED-CONDITIONAL`:** the margin `sigma=1`, `kappa<1` after exact `d_C<=5` subtraction for the actual Wilson OPE on the named open hypotheses `(H-I1-ext)`, `(H-OPE-ext)` (with `Q`-inclusive subtraction), and nonvanishing of the Wilson `m=1,d_C=6` coefficient; conditional improvement to `sigma=0`, `kappa<2` only if that channel is dynamically killed or subtracted.
- **`OPEN` (actual 4D SU(2) Wilson):** the Wilson OPE itself (`(H-OPE-ext)`), exact coincident subtraction of the full `d_C<=5` channels in the actual measure, the actual Wilson OPE coefficient of the first-order `d_C=6` channel (dictionary multiplicity 889 does not imply dynamical nonvanishing), weighted density/operator-representative floor `(I1)`/`(H-I1-ext)`, `(I2)`, `E`/Hypothesis 10.16, Ward/F3 as Wilson theorems, scalar Wightman reconstruction, mass gap, and the Clay problem.

---

## 7. Reproducibility

Run from the repository root or the lane directory:
```
python3 -u checks.py > checks.log 2>&1
```
`checks.py` is pure Python 3 standard library, deterministic, reads no files, and logs **TOTAL PASS=34 FAIL=0** (about 160 s on the reference machine, dominated by the two prime-field rank runs). It certifies:
- Section A: 384-element `B_4` enumeration, exact power traces and characters, dims `4/6/21/20/45/15/120/84/36/780/590/500/20/360/270/400/210`, Hom tables for `V6big`, `V6bos`, `V6act`, sectors `A/B_amb/B_act/C_amb/C_sym`, `V4`, `V5`, `Q`, order-zero selection, `1373/1048/889` adjudication, exact RREF rank 15 of the 16 differentiated-Bianchi relations, `B_4`-invariance of `R_15`, direct trace character of `R_15` for all 384 `g`, and quotient character identity.
- Section B: construction of all 90 explicit kernel vectors `ker_{R,b}` with exact rational/integral expansion of the cubic `A`-sector corrections, symbolic polynomial identity verification, rank 90 of the 90 vectors, and rank 90 of their `B`-projections.
- Section C: exact Bianchi coordinate reduction `24 -> 20`; deterministic fixed-integer 3-jet evaluations with LCG seed 20261224; verification of all 16 differentiated-Bianchi identities in `su(2)` and annihilation of all 90 kernel vectors on the first test samples; incremental Gaussian elimination rank **500** over `F_1000000007` (500 of 505 samples) and over `F_1000000009` (500 of 500 samples); rank-500 plus kernel-90 conclusion `dim V_6=500`.
- Section D: `V_5/TDF/Q` dimensions, `Hom(R4,Q)=0`, `Hom(R^4,V5)=Hom(R^4,TDF)=3`, `Hom(Sym^2,R4,Q)=4` and `Q` table closed form; exact passing subtraction-set enumeration (`4` passing sets; minimal `{0,4,5}`; connected minimal `{4,5}`); low-space dimensions `142/141`; `sigma` table `(7,3,2,1,0)`; exact raw-factor identity on 25 `(L,N)` pairs; final margin checks `sigma=1`, `kappa<1`, and conditional `d_C=7` / unremoved-`Q` cases.

**Credits and source anchors.** Smith, "Yang-Mills mass gap" manuscript (`sec05.tex:36-100` dictionary and low grades; `sec07.tex` OPE/FT/dictionary conventions; Zenodo 24094979, CC-BY-4.0) for definitions and source locators. Internal prior work read-only: earlier report (ambient weight-6 character/Hom table and 1373), earlier report/311/314/315/320 (channel sums, `Q` quotient, selection rules), earlier report (ambient-to-actual gap and `C_6` repair), earlier report/earlier report (randomized-sampling/character claims of actual `V_6` dim 500 and `889`), earlier report (bosonic bound 1048), earlier report (ambient certificates), earlier report/§5 and earlier report/266/267/270/279 CLAIM files (unresolved adjudication targets). External items are not used as proof inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
