# Exact rational step-dependence in a block-spin hierarchy, composite Gaussian factors, and line-locked source audit of the Balaban (B3)(c)/Smith second-moment constants

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact rational computation, model class; 76 PASS / 0 FAIL):** In the periodic 1D quartic block-spin hierarchy with block factor `L=2`, quartic coupling `lambda=1`, and `M_c=4` coarse sites, the Gaussian second-moment coefficients at block depths `j=0,1,2` are exactly
     `b_0 = 17/72`, `b_1 = 3624365/3258288`, `b_2 = 1362750495/305166356`.
     Exact comparisons: `b_0 < b_1 < b_2`, `b_1-b_0 = 2855047/3258288 > 7/8`, `b_2-b_1 = 626258325505/186761809872 > 3`, `b_1/b_0 > 4`, `b_2/b_1 > 4`. All restricted Hessians are positive definite by exact rational `LDL^T` pivots; the second-derivative weights are computed by two independent formulas and cross-checked exactly.
  2. **`PROVED` (exact rational computation, fixed-depth composite):** At total depth `n=2` the product/telescoping decomposition of the composite Gaussian factor gives exact level coefficients `b_0^(2) = 366395/592416`, `b_1^(2) = 3624365/3258288`, with sum `B_2 = 663475/383328`. At total depth `n=3`: `b_0^(3) = 89197537863/70225848352`, `b_1^(3) = 21025495753527/11973507144016`, `b_2^(3) = 1362750495/305166356`, with sum `B_3 = 589995063/78752608`. Each decomposition identity holds exactly, the level coefficients are pairwise distinct, and a constant-functional fit (`B_n = n b` or `b_j^(n) = b^(n)`) is contradicted at both depths.
  3. **`COUNTEREXAMPLE` (model class only, not 4D Wilson):** Step invariance `b_j === b` of the second-moment coefficients fails in this single-Hamiltonian block-spin hierarchy. The natural block-spin analogue of the "canonical unit-lattice identification" `log Z^(j) = log Z^(0)` as rooted functionals also fails: the level-`j` factor is built from a genuinely `j`-dependent nested effective action, and the exact coefficients differ.
  4. **`PROVED` (line-locked source audit):** The audited Smith TeX snapshot (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) and Lean snapshot never print or prove `b_j = b` across steps. Line 126 states step-independence of the structural constants, not of the values `b_j`; line 1323 states rescaling invariance of the coefficient functional `c` for a fixed functional; line 1339 states `b_j = c[log Z^(j)]` in the units of step `j+1`; lines 1412-1423 use "its own block lattice" to obtain `B_n`; lines 1475-1477 and 1564-1585 define `Z^(j)` from `G_j + A o U_j` with `U_j` the `j`-fold composite minimizer. Lean `PiZ`, `bcoef`, `bj_eq`, `rescale`, `Bn_eq`, and `TorusData.PT` are all per-step; a whole-tree scan finds no cross-step `bcoef` equality. Balaban OCR: UV3 eq. (61) at line 807 and eq. (63) at line 842 are `k`-indexed (line 845: expansion of the operator `A_k`); RG1 line 473 defines `Z^(k)` by formula (1.4) with `j = k`; no `A_k = A_0`.
  5. **`OPEN`:** Whether the actual 4D SU(2) Wilson constants `b_j` happen to be step-independent; actual 4D SU(2) Wilson existence, UV-OS continuum limit, mass gap, and the Clay problem.
- **Scope:** Exact rational computation in a finite-dimensional 1D scalar block-spin model class plus read-only line-level source audit. The model counterexample refutes the formal inference from rescaling invariance plus block-spin structure to step invariance; it is not a computation of Balaban's actual 4D SU(2) Wilson operator and makes no actual-Wilson theorem claim.
- **Constants:** `L=2`, `lambda=1`, `M_c=4` coarse sites; `n=8,16,32` fine sites for depths `j=0,1,2`; `b_0=17/72=0.236111111111...`, `b_1=3624365/3258288=1.112352560608515883...`, `b_2=1362750495/305166356=4.465598740511224638...`; `b_1-b_0=2855047/3258288=0.876241449497405...`; `b_2-b_1=626258325505/186761809872=3.35324617990271...`; `b_1/b_0=4.71114025669489...`; `b_2/b_1=4.01455338770318...`. Composite: `B_2=663475/383328`, `B_3=589995063/78752608`; level coefficients as in item 2. All computations in exact `Fraction` arithmetic.
- **Files:** `REPORT.md`, `exact_step_invariance.py`, `exact_step_invariance.log`.
- **One-line public summary:** A clean exact-rational certificate proves strict step-dependence of the nested Gaussian second-moment constants through depth `j=2`, exhibits the exact fixed-depth composite Gaussian decomposition and its distinct level coefficients, and line-locks the source verdict that Smith/Balaban print per-step factors but never a step-equality `b_j = b`.
- **Opening exploited:** The prior-wave line-locked source obstruction and floating-point 1D quartic block-spin counterexample; an unfinished exact-rational predecessor script (no submitted report; rerun here gives 53 PASS / 7 FAIL from three flawed control checks, while its reported exact rational values are independently reproduced); concurrent independent exact-rational lanes that derive `b_0,b_1` at `M_c=4,6,8`; the Smith TeX/Lean snapshot and Balaban OCR extracts (UV3, RG1).
- **Ledger item moved:** Step invariance of the Balaban (B3)(c)/Smith second-moment constants. The model-class counterexample is now exact-certified in a clean 76/0 certificate through depth `j=2` (including the previously unfiled `b_2`) with exact fixed-depth composite decomposition `B_2,B_3`, and the alternative product-formula route is obstructed at its exact failing identity `F_j = F_0`; the line-locked source verdict is re-verified at exact lines and extended to a whole-tree Lean scan. The actual 4D SU(2) Wilson step-invariance question remains `OPEN`.

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** A prior-wave study of the step-invariance premise in the Balaban/Smith UV trajectory reached a model-class `COUNTEREXAMPLE` with a 1D quartic block-spin computation performed by Newton minimization and finite differences, and a source obstruction: Smith's TeX defines `log Z^(j)` per step and never prints `b_j = b`. An unfinished exact-rational predecessor script computed exact `b_0,b_1,b_2` but failed seven of its own control checks and was never written up as a report. Concurrent exact-rational lanes have since certified `b_0 != b_1` at `M_c = 2,4,6,8`.

**Result.**
1. A clean-room exact-rational certificate (`exact_step_invariance.py` -> `exact_step_invariance.log`, **76 PASS / 0 FAIL**) independently reproduces `b_0=17/72` and `b_1=3624365/3258288` at `M_c=4` (agreeing exactly with the concurrent exact-rational report), and adds the depth `j=2` value `b_2=1362750495/305166356`, exact gaps/growth bounds, and exact fixed-depth composite decompositions at `n=2,3` with distinct level coefficients.
2. The computation uses two independent exact weight formulas on every constraint subspace (`Z`-basis trace versus zero-sum Schur complement/pseudoinverse), exact basis-scaling invariance, exact minimizer linear-response checks (constraint satisfaction and block-constant `K_0 phi`), and exact `LDL^T` positive-definiteness certificates. Corruption controls reject false invariance, sign-flipped Hessians, the singular full periodic Laplacian, wrong block-sum normalization, omission of the nested term, dimensionful rescaling, and tampered source locators.
3. The alternative proof route via the exact product formula `e^{lambda_n(W)} = const * prod_{j<n} Z^(j)(U_n(W))` and rescaling invariance of `c` fails at the identity `Z^(j) = Z^(0)` as rooted functionals. The source definition is `j`-dependent (`G_j + A o U_j` with `U_j` the `j`-fold composite minimizer), and the exact model yields pairwise distinct `b_0,b_1,b_2` and pairwise distinct fixed-depth level coefficients at `n=3`.
4. The source audit re-verifies the Smith TeX SHA-256 and exact line content, confirms no `b_j = b` or `F_j = F_0` is printed, shows `depends on the step` appears only at line 126 about constants, verifies Lean step-indexing and no cross-step `bcoef` equality across the whole Lean tree, and locates the `k`-indexed Balaban operators in UV3 (61)/(63) and RG1 line 473.
5. An erratum is recorded against the predecessor script: rerun gives 53 PASS / 7 FAIL because it asserts simple Sturm spectra for restricted Hessians with repeated eigenvalues, cites line 1321 instead of 1323 for rescaling invariance, and tampers the first rather than the targeted occurrence of "(63)"; none of its exact rational values is altered, and this report does not rely on its code.

**Ledger status change.** From "model-class counterexample (floating-point) + source obstruction" to "model-class counterexample `PROVED` in exact rational arithmetic through depth `j=2`, with exact fixed-depth composite decomposition `B_2,B_3` and an exact obstruction to the product-formula alternative route; line-locked source verdict re-verified and extended; actual 4D SU(2) Wilson step invariance `OPEN`." No promotion to actual Wilson.

---

## 1. Model and exact second-variation formula

Fix `M_c=4`, `L=2`, `lambda=1`. On the periodic cycle of `n = M_c L^(j+1)` sites let

```
S(phi) = sum_i [ 1/2 (phi_{i+1} - phi_i)^2 + lambda/4 phi_i^4 ],
K_0 = periodic graph Laplacian (diag 2, off-diagonal -1 on neighbours),
K(phi) = K_0 + 3 lambda diag(phi_i^2).
```

Let `M_B` be the `M_c x n` block-average matrix, `(M_B phi)_q = (1/B) sum_{i in block q} phi_i`, with `B = L^(j+1)`. For `W in R^M_c`, let `U_B(W)` be the minimizer of `S` subject to `M_B phi = W` near `W=0`. For `k >= 0` let `E_k = ker M_(L^k)` (block sums vanish; `E_0 = {0}`), a subspace of the zero-sum hyperplane `1^perp`. On `1^perp` the cycle Laplacian `K_0` is strictly positive definite. Define the level-`j` Gaussian factor

```
log Z^(j)(W) = const + 1/2 log det( K(U_B(W)) | E_j )
                        - 1/2 log det( K(U_B(W)) | E_(j+1) ),
```

with `B = L^(j+1)`. This is the 1D scalar analogue of the nested Schur-complement Gaussian factor: at depth `j`, the fine-to-level-`j` kernel and the final constraint kernel are `E_j` and `E_(j+1)`.

Define the 1D second-moment coefficient (raw per-coarse-cell normalization, the same convention as the prior numerical and exact studies)

```
b_j = sum_{q=0}^{M_c-1} (d^2 log Z^(j) / dW_0 dW_q)|_{W=0} d(q)^2,
d = (0, 1, 2, -1)  (signed periodic distance on the 4-cycle).
```

**Second-variation lemma (exact rational).** Let `phi_q = d U_B / dW_q |_{W=0}`. Since the constrained minimizer is odd in `W`, `U_B(W) = H W + O(|W|^3)` with `H` the quadratic-energy minimizer; thus `K(U_B(W)) = K_0 + 3 lambda diag(phi(W)^2) + O(W^4)`. The `W`-derivative of `K` at `0` vanishes, so for any subspace `E subset 1^perp` with basis rows `Z_E`,

```
(d^2 / dW_a dW_b)|_0 (1/2 log det K(U_B(W))|_E)
  = 3 lambda sum_i phi_a(i) phi_b(i) w_E(i),
w_E(i) = [ Z_E^T (Z_E K_0 Z_E^T)^(-1) Z_E ]_{ii}.
```

Subtracting the `E_(j+1)` and `E_j` terms gives

```
row_j[q] := (d^2 log Z^(j) / dW_0 dW_q)|_{W=0}
           = 3 lambda sum_i phi_0(i) phi_q(i) ( w_(E_j)(i) - w_(E_(j+1))(i) ),
b_j = sum_q row_j[q] d(q)^2,        w_(E_0) = 0.
```

All quantities are rational because `K_0`, `M_B`, and the basis `Z_E` are integer matrices. In the certificate, `phi_q` is computed from the exact zero-sum pseudoinverse of `K_0` and the reduced Schur complement on zero-mean coarse vectors, with exact checks `M_B phi_q = e_q` and `K_0 phi_q` block-constant on each block. The weights `w_E(i)` are computed both from the `Z_E`-basis formula above and from the Schur-complement formula `G - G M_B^T (M_B G M_B^T)^+ M_B G` with `G = K_0^+` on zero sums; the two agree exactly on every used subspace `(n,B) in {(8,2),(16,2),(16,4),(32,4),(32,8)}`, and the `Z`-basis weights are invariant under scaling a basis by 2. Every restricted matrix is certified positive definite by exact `LDL^T` pivots (all strictly positive).

---

## 2. Exact results

Exact second-derivative rows at `W=0`:

```
row_0 = ( -323/288,          0,                 17/288,        0 )
row_1 = ( -19503169/6516576, -6089/53856,       2180567/6516576, -6089/53856 )
row_2 = ( -47693570117/4272328984, -40011879/99356488, 181609101/137817064, -40011879/99356488 )
```

Every row satisfies reflection symmetry `row[1] = row[3]`. The exact coefficients, with 50-digit directed decimal enclosures:

| depth `j` | fine sites `n` | block `B` | `dim E_j` | `dim E_(j+1)` | `b_j` exact | decimal interval |
|---|---|---|---|---|---|---|
| 0 | 8 | 2 | 0 | 4 | `17/72` | `[0.23611111111111111111111111111111111111111111111111, ...12]` |
| 1 | 16 | 4 | 8 | 12 | `3624365/3258288` | `[1.11235256060851588318773539969456352538511021739023, ...24]` |
| 2 | 32 | 8 | 24 | 28 | `1362750495/305166356` | `[4.46559874051122463840673183514371420419621879942754, ...55]` |

Exact inequalities and comparisons (all checked as exact `Fraction` comparisons):

- `b_0 < b_1 < b_2`, all positive;
- `b_1 - b_0 = 2855047/3258288 = 0.876241449497405... > 7/8 > 0`;
- `b_2 - b_1 = 626258325505/186761809872 = 3.35324617990271... > 3 > 0`;
- `b_1 / b_0 = 4.71114025669489... > 4`, `b_2 / b_1 = 4.01455338770318... > 4`.

**Cross-check against the prior floating-point values.** The prior numerical table at `M_c=4` reported `b_0=0.236110922647` and `b_1=1.112350097476`; the exact values differ by `1.8846e-7` and `2.4631e-6` respectively, consistent with the prior `h=2e-3` central-difference error and its recorded halving shifts. The exact rationals replace those entries and establish `b_0 != b_1` with zero numerical tolerance. An independent concurrent exact-rational derivation reports the same `b_0=17/72` and `b_1=3624365/3258288` at `M_c=4`.

**Exactness and corruption controls (all pass).** `LDL^T` positivity for all restricted kernels and zero-sum matrices; constraint and stationarity checks for every `phi_q`; two independent weight formulas agree; basis-scaling invariance; false `b_0=b_1` rejected; negated restricted Hessian rejected; full periodic `K_0` on 8 sites rejected as singular (constant zero mode); sign-swapping `w_(E_j) - w_(E_(j+1))` makes `b_1` negative and different; wrong block-sum normalization gives different values and is still non-invariant; dropping the nested `E_j` term changes `b_1`; rescaling `b_1` by `2^(-2m)` for `m=1,2,3` never equals `b_0`; tampered TeX line and deleted line-1339 locator are detected; tampered UV3 eq. (63) line is detected.

---

## 3. Fixed-depth composite Gaussian factors and the product-formula route

A tempting alternative proof of step invariance starts from the exact product formula for the composite Gaussian factor at depth `n`,

```
e^(lambda_n(W)) = const * prod_{j<n} Z^(j)(U_n(W)),
```

and argues that after rescaling each step to its own unit block lattice every `Z^(j)` is the same rooted functional, hence every coefficient `c[log Z^(j)]` is the same number. The certificate tests the exact algebra of this product at fixed depth `n = 2, 3` on the same 4-site coarse lattice, without assuming the conclusion.

Because `log Z^(j)` is `+1/2 log det K | E_j - 1/2 log det K | E_(j+1)` and the sum telescopes in the kernels, the composite determinant is `-1/2 log det K | E_n`. Evaluating all level factors at the same total depth `n` (so that all use the same constrained minimizer `U_(L^n)` and the same 4-site coarse field `W`) gives:

| total depth `n` | level 0 coefficient `b_0^(n)` | level 1 coefficient `b_1^(n)` | level 2 coefficient `b_2^(n)` | composite `B_n` |
|---|---|---|---|---|
| 2 | `366395/592416` | `3624365/3258288` (= standalone `b_1`) | - | `663475/383328` |
| 3 | `89197537863/70225848352` | `21025495753527/11973507144016` | `1362750495/305166356` (= standalone `b_2`) | `589995063/78752608` |

Exact identities checked: `b_0^(2) + b_1^(2) = B_2`, `b_0^(3) + b_1^(3) + b_2^(3) = B_3`, `b_1^(2) = b_1`, `b_2^(3) = b_2`. At depth 2, `b_0^(2) != b_1^(2)` and `B_2 != 2 b_0^(2), 2 b_1^(2)`. At depth 3, `b_0^(3), b_1^(3), b_2^(3)` are pairwise distinct and `B_3 != 3 b_2^(3)`. Note: the standalone `b_j` above are each evaluated on the same own-level 4-site coarse lattice in units of step `j+1`; the composite row is a separate fixed-depth identity and we do not claim `B_n` equals a sum of standalone `b_j` on this finite torus (the level-0 factor evaluated inside a deeper composite differs from the standalone level-0 factor by finite-torus effects; `b_0^(2) = 366395/592416 != 17/72 = b_0`). This only reinforces the point: the level-`j` factor is not literally the same functional across depths.

**What this obstructs.** The product-formula route would force all level coefficients at a fixed depth to be equal. Exact computation gives `b_0^(2) != b_1^(2)` and three distinct level coefficients at depth 3. Therefore the route's load-bearing identity `Z^(j) = Z^(0)` (same rooted functional on the unit block lattice) is false already in this minimal block-spin hierarchy.

---

## 4. Line-locked source verdict and alternative-route obstruction

**Audited snapshots and exact lines.** Smith `sec03.tex` SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`; Lean `TwoLoop.lean`, `SecondMomentScale.lean`, `Continuity.lean` and the whole Lean source tree; Balaban OCR `uv3.txt`, `rg1.txt`.

- **Line 126:** "none depends on the step, the depth, the torus or the couplings ..." - a statement about the structural constants of Balaban's theorem, not equality of the values `b_j`. It is the only occurrence of "depends on the step" in `sec03.tex`.
- **Line 188:** `(B3)(c)` defines `log Z^(k)(U)` through `Delta^(k)(U)`; the superscript is the step index.
- **Line 1323:** "The coefficient is invariant under rescaling, because the action density of a constant curvature is dimensionless in four dimensions." This concerns the coefficient functional `c[Psi]` for a fixed functional `Psi`; it does not equate distinct functionals `log Z^(j)` and `log Z^(j')`.
- **Line 1339:** "In particular `b_j = c[log Z^(j)]` in the units of step `j+1`." Per-step identification.
- **Lines 1412-1423:** The proof uses "the step-`(j+1)` Gaussian factor at the constant-curvature potential of its own block lattice" and "the invariance of `c` under rescaling and additivity" to conclude `c[Phi_n] = sum_{j<n} b_j = B_n`. This is an infinite-volume coefficient argument; it does not identify `Delta^(j)` with `Delta^(0)` as operators, nor `b_j` across `j`.
- **Lines 1475-1477:** `U^* = U_n(W)`, `V_j = M^j(U^*)`, and `U^* = U_j(V_j)` for every `j`; `U_j` is the `j`-fold composite minimizer on the fibre `M^j(U) = V_j`.
- **Lines 1564-1585:** `V_j = V^(j)(V_(j+1))` is the critical point of `G_j + A o U_j` on `{M(V) = V_(j+1)}`, and `Delta^(j)` is the second-order Taylor form of `B -> [G_j + A o U_j](e^(i(B - h D~(B))) V_j)` on `ker Q~_lin`; by the coarea formula `e^(lambda_n(W)) = const * prod_{j<n} Z^(j)(U_n(W))`. Here `G_j` and `A o U_j` are the level-`j` gauge-fixing and the `j`-fold constrained effective action: genuinely `j`-dependent. This is the exact structural site where the canonical unit-lattice identification fails.
- **Lines 1161-1168 (two-loop proposition):** `b_k` "does not depend on the depth or the torus"; it does not say "does not depend on the step" (those words are absent).
- **Whole-file checks:** no printed `b_j == b`, no `b_j = b_0`, no `F_j = F_0`; tampering checks confirm the detector works and the line-1339 locator check rejects deletion.

**Lean snapshot.** `TwoLoop.lean`: `def PiZ (T : TorusData I) (k : Nat) ...` and `def bcoef (T : TorusData I) (k : Nat) : Real` are step-indexed. `SecondMomentScale.lean`: `theorem bj_eq ... (T : TorusData I) (j : Nat) ...` is per-`j`; `theorem rescale ... (Blk : Finset Z4) (s : Real) (hBs : (Blk.card : Real) * s^2 = 1) ...` carries the explicit block-cardinality-times-`s^2` side condition; `theorem Bn_eq ...` sums per-level `b j`. `Continuity.lean`: `structure TorusData ...` has `PT : Nat -> (k : Nat) -> (Fin (k+1) -> Real) -> ...`, indexed by step with continuity and nearness fields and no field equating different `k`. A regex scan of the whole Lean source tree finds no theorem or expression of the form `bcoef ... = bcoef ...` across steps. Thus step invariance `b_j === b` is neither printed in the TeX snapshot nor formalized in Lean.

**Balaban OCR.** UV3 line 807, eq. (61): `log Z^(k)(B(A_(k+1)), U_(k+1)) - log Z^(k)(B(A_(k+1)), 1)` - `k`-indexed. UV3 line 842, eq. (63): the localized expansion of `1/2 log det(C* A_k C) - 1` - `k`-indexed operator `A_k`. UV3 line 845: use of formula (3.156) for the operator `A_k` expanded into generalized random walks. No `A_k = A_0`. RG1 line 473: "this quadratic form defines the k-th normalization factor `Z^(k)(U_(k+1))` given by the formula (1.4) with `j = k`". Again `k`-indexed; bounds are uniform in `k`, not equality across `k`.

**Alternative route verdict.** The attempted alternative proof ("product formula + rescaling invariance of `c` implies `b_j === b`") fails at the load-bearing identity `F_j = F_0`, where `F_j` is the rooted functional `log Z^(j)` on its unit block lattice. Line 1564-1578 builds `F_j` from `G_j + A o U_j`, and lines 1475-1477 make `U_j` the `j`-fold composite minimizer; rescaling invariance of `c` cannot equate these distinct nested functionals. The exact rational model realizes the failure: `b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356` and the fixed-depth level coefficients are pairwise distinct. No printed line in Smith or Balaban supplies the missing exact RG identity (e.g. isospectrality/identity of `Delta^(j)` after rescaling, or a direct proof of `b_j = b_(j+1)` from the definitions).

---

## 5. Predecessor script audit (erratum) and reproduction

An unfinished prior exact-rational block-spin script (claim and scripts only; no submitted report) was rerun read-only into our log: **53 PASS / 7 FAIL out of 60 checks**. The seven failures are: three Sturm "all positive simple" checks, which fail because the restricted Hessians have repeated eigenvalues (gcd degree 1, 3, 3, 7) even though all exact `LDL^T` pivots are positive; one locator off by two lines (it checks line 1321 for rescaling invariance, which is at line 1323; line 1321 is the preceding sentence about decomposition independence); one tamper test that replaces the first occurrence of "(63)" in UV3 (an earlier cross-reference) rather than the eq. (63) line; and one tamper-locator check coupled to that replacement. None of these affects its exact rational values `b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356`, which our independent derivation reproduces exactly. Our certificate fixes these locators, relies only on exact `LDL^T` positivity (no simple-spectrum assumption), and tests tampering on the actual eq. (63) line.

**Reproduction.** Pure Python 3 standard library, deterministic, no third-party packages:
`python3 exact_step_invariance.py > exact_step_invariance.log`, producing **76 PASS / 0 FAIL / 76 total**. The script reads the fixed source snapshot read-only and performs all model arithmetic in `fractions.Fraction`; decimal enclosures are directed 50-digit `Decimal` bounds.

**Credits.** T. Balaban, Comm. Math. Phys. 85, 86, 98, 99, 102, 109, 116, 119, 122 (publisher-OCR extracts, no page images); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0 (TeX/Lean snapshot). No external code copied. Independent concurrent exact-rational studies of the same 1D block-spin model agree on `b_0=17/72`, `b_1=3624365/3258288` at `M_c=4`.

**Final labels.** `PROVED` exact rational computation (model class, 76/0) and line-locked source audit. `COUNTEREXAMPLE` (model class only): exact step-dependence `b_0 != b_1 != b_2` and distinct fixed-depth level coefficients; failure of the identity `Z^(j) = Z^(0)`. `OPEN`: actual 4D SU(2) Wilson step invariance of `b_j`, actual-Wilson UV-OS continuum/existence, mass gap, and Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
