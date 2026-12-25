# Exact weight-6 gauge-invariant dictionary quotient and first-order B4 channel multiplicity 889

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite/exact linear algebra): the 16 differentiated-Bianchi relation vectors on the symmetric second-jet letter space `Sym^2(R^4) (x) Lambda^2 R^4` (dimension 60) have exact rank `15`; their span is a B4-invariant module `R15` (dimension 15), the quotient `J4 = S_(3,1) R^4` has dimension `45`, and its computed B4 character equals `h_3 h_1 - h_4` on all 384 signed permutations.
  2. `PROVED` (exact symbol/representation theory): the third-jet symbol map `Sym^3(R^4) (x) R^4 -> Sym^2(R^4) (x) Lambda^2 R^4` has exact rank `45`, is orthogonal to all 16 relations, and therefore has image exactly `R15^perp`. Combined with the injectivity of the cubic-curvature sector `Lambda^3(L^2)` and of the symmetric quadratic `Sym^2(DF)` sector, the kernel of the 590-dimensional reduced ambient evaluation map is exactly `K6 = L^2 (x) R15`, of dimension `6 * 15 = 90`.
  3. `PROVED` (exact B4 character theorem): the actual weight-6 dictionary is `V6 = Lambda^3(L^2) (+) [L^2 (x) J4] (+) Sym^2(DF)` with `dim V6 = 20 + 6*45 + 210 = 500` (not the 780-dimensional ambient `V6big`, and not the 590-dimensional reduced ambient `V6red`). For `S_m = Sym^m R^4 (x) R^4 (x) V4` and `m = 0..6`:
     `Hom_{B4}(S_m, V6big) = (0, 1373, 0, 6841, 0, 19142, 0)` (ambient control),
     `Hom_{B4}(S_m, V6red) = (0, 1048, 0, 5202, 0, 14534, 0)` (unreduced bosonic ambient),
     `Hom_{B4}(S_m, V6) = (0, 889, 0, 4413, 0, 12326, 0)` (actual dictionary).
     At first order `m=1`, the actual multiplicity splits as `889 = 36 + 473 + 380` across the three sectors, all nonzero.
  4. `PROVED` (exact reconciliation): `1373 - 1048 = 325 = 705 - 380` is the exchange-symmetry correction replacing unsymmetrized `DF (x) DF` by `Sym^2(DF)`; `1048 - 889 = 159 = dim Hom_{B4}(S_1, L^2 (x) R15)` is the differentiated-Bianchi kernel; `1373 - 889 = 484`. The value `1048` is a valid but non-sharp upper bound; `1373` is ambient only; `889` is the exact actual B4-equivariant multiplicity.
  5. `PROVED-CONDITIONAL` channel consequence: because the actual `m=1, w=6, d_C=6` channel is nonzero (dimension 889), no B4 symmetry or letter identity removes it. Absent an extra dynamical cancellation or exact subtraction through `d_C=6`, the post-`d_C<=5` margin remains `sigma=1` with weight-loss threshold `kappa<1` (if that channel is removed, `sigma=0`, `kappa<2`).
- **Scope:** finite exact B4 representation theory and local-polynomial jet identities. The count is B4-equivariant (the lattice hyperoctahedral group); imposing full continuous O(4) could reduce the channel multiplicity and is not claimed here. No actual 4D SU(2) Wilson `(I1)`, density floor, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`, Ward/F3, Wightman reconstruction or mass gap theorem is proved or refuted; all remain `OPEN`.
- **Constants:** `dim V6big=780`; `dim V6red=590`; `dim K6=90`; `dim V6=500`; `dim J4=45`; `dim R15=15`; `dim DF=20`; `dim Sym^2(DF)=210`; `dim Lambda^3(L^2)=20`; ambient table `(0,1373,0,6841,0,19142,0)`; reduced ambient table `(0,1048,0,5202,0,14534,0)`; actual table `(0,889,0,4413,0,12326,0)`; first-order split `889=36+473+380`; kernel first-order `159`; exchange excess `325`; `sigma=1`, `kappa<1` under named Wilson inputs.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, exact integer/rational/modular arithmetic), `checks.log` (`TOTAL PASS=90 FAIL=0`).
- **One-line public summary:** Exact finite representation theory and differentiated-Bianchi linear algebra give `dim V6=500` and actual first-order B4 multiplicity `889=36+473+380`, reconciling the ambient `1373` and intermediate `1048` and removing the last ambiguity in the weight-6 OPE channel count.
- **Opening exploited:** the three-level multiplicity conflict left open by the prior campaign: ambient `Hom(S1,V6big)=1373` (dim 780), reduced bosonic ambient upper bound `Hom(S1,V6red)=1048` (dim 590), and claimed exact actual `889` (dim 500) not yet independently adjudicated. The earlier seed inference from ambient `1373` to the actual dictionary was invalid because quotienting can kill Hom maps; the exact kernel computation supplied here closes that gap deterministically.
- **Ledger item moved:** exact actual weight-6 dictionary quotient `V6` and first-order B4 channel multiplicity (OPE weight-6 selection/multiplicity item): from `1 <= m1 <= 1048` with unadjudicated `889` claim to exact `dim V6=500`, `dim Hom(S1,V6)=889=36+473+380`; finer Wilson OPE constants remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger change

The ambient weight-6 formal space `V6big` has dimension 780 and `Hom_{B4}(S1,V6big)=1373`. A first reduction imposed antisymmetry of the two weight-3 letters (`DF = (R^4 (x) L^2)/Lambda^3 R^4`, `dim DF=20`), replacing unsymmetrized `DF (x) DF` by `Sym^2(DF)`; the resulting 590-dimensional reduced ambient had `Hom_{B4}(S1,V6red)=1048`, giving only an upper bound on the actual dictionary. A separate line claimed the differentiated-Bianchi relations cut `Sym^2(R^4) (x) L^2` from 60 to 45 dimensions and produce exact `dim V6=500`, `Hom(S1,V6)=889`.

The decisive question is whether the 90-dimensional differentiated-Bianchi kernel `K6 = L^2 (x) R15` is exact, i.e. whether any further relation reduces the multiplicity below 889. This report settles it by exact deterministic linear algebra and exact character computation: `R15` has rank 15; its B4 quotient character is Schur `(3,1)`; the third-jet symbol map has rank 45 with image exactly `R15^perp`; the three weight-6 sectors are independently injective modulo that kernel. Hence `K6` is exact and `Hom(S1,V6)=889`. Ledger change: the exact actual multiplicity is established (`V6=500`, `889=36+473+380`), the ambient value `1373` is confirmed as ambient-only, and `1048` is identified as the non-sharp reduced-ambient bound with excess `159`.

## 2. Dictionary decomposition and differentiated-Bianchi quotient

Let `L^2 = Lambda^2 R^4` (`dim 6`), `V4 = Sym^2(L^2)` (`dim 21`), `W = R^4 (x) L^2` (`dim 24`), `B = Lambda^3 R^4` (`dim 4`), and `DF = W/B` (`dim 20`). Weight-6 gauge-invariant local polynomials consist of three sectors:

1. three curvature letters (`n=3`, weights `(2,2,2)`): the unique SU(2) invariant trilinear form is antisymmetric (`f^{abc}`; the symmetric `d^{abc}` vanishes for SU(2)), giving `Lambda^3(L^2)` (`dim 20`);
2. one curvature and one weight-4 letter (`n=2`, weights `(2,4)`): `F` paired with the symmetric second covariant derivative `D_(mu D_nu) F_(rho sigma)`, in `L^2 (x) J4amb` where `J4amb = Sym^2(R^4) (x) L^2` (`dim 6*60=360`);
3. two first covariant-derivative letters (`n=2`, weights `(3,3)`): because the SU(2) metric is symmetric the product is `Sym^2(DF)` (`dim 210`).

No single weight-6 letter exists (`SU(2)` has no invariant linear form); four letters would have weight at least 8. Thus every weight-6 word lies in `V6red = Lambda^3(L^2) (+) [L^2 (x) J4amb] (+) Sym^2(DF)` of dimension `20+360+210=590`. The unsymmetrized ambient replaces `Sym^2(DF)` by `DF (x) DF` (`dim 400`), giving `V6big` of dimension 780.

**Theorem 1 (exact relation module R15).** In `J4amb = Sym^2(R^4) (x) Lambda^2 R^4` (dimension 60), the 16 differentiated-Bianchi vectors
`R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab}` (`d in {0,1,2,3}`, `a<b<c`)
have exact rank 15 over Q. Their span `R15` is B4-invariant, and the quotient `J4 = J4amb/R15` has dimension 45 with character `chi_{J4}(g)=h_3(g)h_1(g)-h_4(g)` (Schur module `S_(3,1) R^4`) for every one of the 384 signed permutation matrices.

*Check.* Exact rational row reduction of the 16 vectors gives rank 15 and an RREF basis of 15 rows; the four standard generators (three adjacent coordinate swaps and one sign flip) preserve this span, so all 384 B4 elements do. The trace of each group element on `R15` was computed in the RREF basis over the prime `1000000007`; `trace(J4amb)-trace(R15)` lies in `[-45,45]` and equals `h_3h_1-h_4` at all 384 elements (0 mismatches). See `checks.py` sections "relation module R15" and `checks.log`.

## 3. Exact kernel K6 = L^2 (x) R15

Set coordinates on the connection 3-jet at the origin with `A_mu(0)=0`: first derivatives `a1`, second derivatives `a2`, third derivatives `a3`. Then:
- `F_{mu nu}(0) = a1_{nu,mu}-a1_{mu,nu}` is linear in `a1` and otherwise free in `Lambda^2 R^4 (x) su(2)`;
- `DF_{rho,mu nu}(0) = a2_{nu,rho mu}-a2_{mu,rho nu}` is linear in `a2` and ranges over `DF (x) su(2)` (the Bianchi identities hold);
- the symmetric second covariant derivative `D_(rho D_sigma) F_{mu nu}(0)` has leading symbol in `a3` given by
  `T_{rho sigma, mu nu} = C_{nu, rho sigma mu} - C_{mu, rho sigma nu}` in `Sym^2(R^4) (x) Lambda^2 R^4`, plus a quadratic term in `a1`; every value satisfies the 16 relations `R15`.

**Theorem 2.** The exact kernel of the evaluation map `V6red -> {functions of connection 3-jets}` is `K6 = L^2 (x) R15`, of dimension `6*15=90`.

*Proof.* (a) **R15 is exact.** Build the 60 x 80 symbol matrix `T(C)` from `C in Sym^3(R^4) (x) R^4`. Exact rational column reduction gives rank 45. Every column is orthogonal to all 16 relation vectors (differentiating the Bianchi identity and symmetrizing derivative indices), so `im(T) subset R15^perp`; both spaces have dimension `60-15=45`, hence `im(T)=R15^perp`. Thus the only linear relations among the 60 second-jet coordinates are `R15`, and all 45 quotient coordinates are attained by third derivatives.

(b) **B-sector kernel.** The B sector consists of contractions `sum_A c_{A,B} sum_a F_A^a T_B^a` with `F_A` (`A=0..5`, plane index) and `T_B` (`B=0..59`, second-jet index). This bilinear form vanishes for all `F` and all allowed `T in R15^perp` iff `c_{A,B}` is orthogonal to `R^6 (x) R15^perp`, i.e. `c in R^6 (x) R15`, dimension `90`. Hence the B sector image has dimension `360-90=270`.

(c) **A and C sectors inject.** The 20 cubic `3x3` minors of the `3x6` curvature matrix are linearly independent (evaluate on the 20 coordinate 3-plane witnesses). The 210 quadratic forms `u_alpha u_beta` (`1<=alpha<=beta<=20`) on `DF (x) su(2)` are linearly independent (restrict to one color component; a symmetric matrix vanishing on all vectors is zero). So A (`20`) and C (`210`) have zero kernel.

(d) **No cross-sector relations.** Use the grading by `a3`-degree on the slice `A(0)=0`. Only the B sector has an `a3`-linear term, proportional to `T_sym`; by (a)-(b), a combination whose `a3`-linear part vanishes has B-coefficient in `L^2 (x) R15`, which annihilates the full differentiated-Bianchi identity and gives zero B contribution. The remaining `A+C=0` has `A` cubic in `a1` and `C` quadratic in `a2`, so both vanish separately; by (c) both coefficients are zero. Therefore `ker(ev) = K6`, dimension 90, and `dim V6 = 590 - 90 = 500`. `q.e.d.`

**Corollary.** `V6 = Lambda^3(L^2) (+) [L^2 (x) J4] (+) Sym^2(DF)` with character `chi_V6 = chi_{Lambda^3(L^2)} + chi_{L^2} chi_{J4} + chi_{Sym^2(DF)}`.

## 4. Exact B4 Hom table and reconciliation of 1373, 1048, 889

For `S_m = Sym^m R^4 (x) R^4 (x) V4`, the character is `chi_{S_m}(g) = h_m(g) p_1(g) chi_{V4}(g)` and
`dim Hom_{B4}(S_m,M) = (1/384) sum_{g in B4} chi_{S_m}(g) chi_M(g)`.
All characters are evaluated exactly from power traces `p_k(g)=tr(g^k)` using Newton's recurrence; all inner products are exact integers. The certified table is:

| m | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `V6big` (ambient, dim 780) | 0 | 1373 | 0 | 6841 | 0 | 19142 | 0 |
| `V6red` (reduced ambient, dim 590) | 0 | 1048 | 0 | 5202 | 0 | 14534 | 0 |
| `V6` (actual, dim 500) | **0** | **889** | **0** | **4413** | **0** | **12326** | **0** |
| `K6 = L^2 (x) R15` (dim 90) | 0 | 159 | 0 | 789 | 0 | 2208 | 0 |

At `m=1` the exact sector split is:
- `V6big`: `Lambda^3(L^2) = 36`, `L^2 (x) J4amb = 632`, `DF (x) DF = 705`, total `1373`;
- `V6red`: `36 + 632 + Sym^2(DF) 380 = 1048`; the unsymmetrized exchange correction is `705 - 380 = 325`;
- `V6`: `36 + L^2 (x) J4 473 + Sym^2(DF) 380 = 889`; the exact kernel contributes `1048 - 889 = 159`, and `1373 - 889 = 484`.

The comparison with the earlier `1048` upper bound is therefore exact: `1048` is the Hom dimension into the 590-dimensional reduced ambient before the 90-dimensional differentiated-Bianchi kernel; `159` of those maps are pure identity artifacts supported on `L^2 (x) R15`. All other controls reproduce: `Hom(R^4 (x) V4, V6)=0`, `Hom(R^4 (x) V4, V5)=53`, and order-zero selection `m=0 -> 0` in all three columns.

## 5. Consequence for the channel and honest scope

1. The actual `m=1, w=6, d_C=6` residual-frame channel space is nonzero and has exact B4 multiplicity `889 = 36+473+380`; all three sectors contribute. Symmetry and letter identities alone cannot eliminate it.
2. Accordingly the post-`d_C<=5` worst margin remains `sigma=1` with weight-loss threshold `kappa<1` unless a dynamical cancellation of that coefficient or exact subtraction through `d_C=6` is supplied; under such removal `sigma=0, kappa<2`. This is `PROVED-CONDITIONAL` on the named open Wilson OPE/floor hypotheses.
3. The value `889` is B4-equivariant (the lattice hyperoctahedral group used in the dictionary). A stronger continuous `O(4)` count is not claimed.
4. **OPEN, not proved here:** actual 4D SU(2) Wilson `(I1)`/density floor, exact coincident subtraction of `d_C<=5` in the Wilson OPE, `(H-OPE-ext)`, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar Wightman reconstruction, the mass gap, and the Clay problem. No finite/kinematic result here discharges any actual-Wilson analytic input.

## 6. Reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact integer/rational arithmetic plus one prime-field trace audit with the exact integer bound `|trace|<=45`. Running `python3 checks.py` gives `TOTAL PASS=90 FAIL=0` (`checks.log`), certifying: all 384 B4 elements and power traces; dimensions `R4=4`, `L2=6`, `V4=21`, `DF=20`, `J4amb=60`, `J4=45`, `R15=15`, `V6big=780`, `V6red=590`, `V6=500`, `K6=90`, `V5=120`; the complete Hom tables and sector splits; exact rank 15 of the 16 differentiated-Bianchi relations; B4 invariance of R15 under generators; equality of the computed quotient character with `h_3h_1-h_4` on all 384 elements; exact rank 45 of the third-jet symbol map and orthogonality to `R15`; and the reconciliation identities `325`, `159`, `484`.

*Credits:* dictionary and Bianchi/Ricci conventions follow the cited Smith manuscript (`sec05.tex`, Zenodo 24094979, CC-BY-4.0); all computations and proofs above are self-contained and pure-stdlib.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
