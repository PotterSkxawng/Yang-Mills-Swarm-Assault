# Principal-box limits: kernel-checked circulant obstruction core, finite-abelian dimension ceiling, and exact 2+1D Z2 certificate audit

## Integrator card

- **Claims and labels.**
  1. **Eight-dimensional cubic circulant obstruction family (`KERNEL-CHECKED`, exact rational/finite algebra).** For the `8 × 8` rational matrix `R(r)` with diagonal `(1+7r)/8` and off-diagonal `(1-r)/8`: `R(r)R(s)=R(rs)`, `R(r)^n=R(r^n)`, `R(1)=I`, symmetry, every row and column sums to `1`, all 64 entries are strictly positive for `0<r<1`, `x^T R(r) x = r Σ x_i^2 + ((1-r)/8)(Σ x_i)^2` with nonnegativity for `0≤r≤1` (PSD), and `Tr(R(r)^n)=1+7r^n`. For the two-valued prime/composite weights `r=1/2` and `r=1/4`, the traces differ at every `n≥1`; at `n=1` they are exactly `9/2` and `11/4` with difference `7/4`.
  2. **Finite-abelian dimension and memory-order ceiling arithmetic (`KERNEL-CHECKED`, exact natural-number arithmetic).** For `q≥2`, spatial dimension `n≥2`, block factor `L≥2`, spatial side `S≥1`, the coarse exponent `(n-1)S^n+1`, fine exponent `(n-1)(LS)^n+1`, and ratio exponent `(n-1)(L^n-1)S^n` satisfy `fine = coarse + ratio` with ratio `>0`, hence `q^{coarse} < q^{fine}`. Exact table witnesses: 4D Z2 `L=2,S=1` exponents `3,17,14`, dimensions `8,131072`, ratio `16384`, memory bound `6`; 2+1D Z2 `L=2,S=1` exponents `2,5,3`, dimensions `4,32`, ratio `8`, memory bound `3`; 4D `L=3,S=1` exponents `3,55,52`, bound `19`; 4D `L=2,S=2` exponents `17,129,112`, bound `8`. Along a ray `N_K=L^K N_0`, `N_K` is provably composite for `N_0≥2,K≥1` and for `N_0=1,K≥2`, with the scalar exponent identity `(L^K N_0) = L^K · N_0`.
  3. **Independent exact 2+1D Z2 32×32 transfer certificate audit (`EXACT FINITE CERTIFICATE`).** Rebuilding the gauge-orbit transfer matrix from first principles at `u=1/2`, the integer-scaled matrix `T_int=2^12 T` is strictly positive, `32×32`, with all orbits of size `8`, and invertible (determinant nonzero mod `1000000007` and `998244353`). The blocked trace sequence `b_m=Tr(T_int^{2m})` has exact minimal recurrence order `11`, nonzero exact `11×11` Hankel determinant, and the exact matrix polynomial `P(T_int^2)=0` holds entrywise. Multiplicities force minimal trace-realizing hidden dimension `32` versus coarse spatial-link dimension `4`, giving memory order `r≥3`.
  4. **Actual 4D SU(2) Wilson scope (`OPEN`).** Actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and the mass gap remain **OPEN**. All results here are exact rational/finite-algebra theorems, a finite-group dimension ceiling, or an adjacent-dimension finite certificate; none is a proof or refutation of the actual 4D SU(2) Wilson limit.
- **Scope.** Finite rational `8×8` matrix algebra and rational vector quadratic forms; natural-number exponent arithmetic for finite abelian gauge dimensions; exact integer matrix computation for 2+1D Z2 on spatial torus `2×2 -> 1×1`. No real exponentials/logarithms, measures, transfer-operator convergence, Blaschke/Montel theory, Schatten bounds, or Wilson action are formalized.
- **Constants.** Circulant entries `(1+7r)/8`, `(1-r)/8`; trace-power law `1+7r^n`; `n=1` traces `9/2` and `11/4`, difference `7/4`; dimension table exponents `(3,17,14)`, `(2,5,3)`, `(3,55,52)`, `(17,129,112)`; dimensions `2^17=131072` vs `2^3=8`, `2^5=32` vs `2^2=4`; memory bounds `6`, `3`, `19`, `8`; scaling `2^12=4096`; determinant residues `52373451 (mod 1000000007)` and `187574523 (mod 998244353)`; `b_1=4876442128`, `b_2=21135786911792898112`, `b_3=97021547947139639971918037248`; recurrence order `11`; `H_11` bit length `2772`; minimal hidden dimension `32`; coarse dimension `4`; memory order `r≥3`.
- **Files.** `REPORT.md`; `PrincipalObstructionCore.lean` (self-contained Lean 4, `import Init` only; 55 declarations; renamed `PrincipalObstructionCore.lean` in the public package); `CheckAxioms.lean`; `axioms.log` (39 declarations); `checks.py`; `checks.log` (68 PASS / 0 FAIL, deterministic, pure Python 3 stdlib); `run_all.sh`; `lean_compile.log`; `lean_version.log`.
- **One-line public summary.** A self-contained Lean 4 development kernel-checks the exact rational algebra of the 8-dimensional cubic circulant obstruction family, its prime/composite trace separation, and the finite-abelian dimension/memory-ceiling arithmetic, while an independent Python certificate re-derives the exact 2+1D Z2 recurrence order 11, nonzero 11×11 Hankel determinant, and matrix polynomial `P(T_int^2)=0`; all actual 4D SU(2) Wilson limits remain open.
- **Opening exploited -> result -> ledger item moved.** The strictly positive symmetric PSD cubic circulant family with nontrivial all-ray coarse limit yet failing trace convergence, and the finite-abelian dimension/memory ceiling plus exact 2+1D Z2 minimal-hidden-dimension witness -> new Lean formalization of the circulant product/power/trace/PSD core and prime/composite separation, new Lean arithmetic for exact dimension/ratio/memory bounds and ray compositeness, plus an independent exact matrix-polynomial certificate audit -> moves the principal-box obstruction core, finite-abelian dimension-ceiling arithmetic, and all-ray coarse-limit arithmetic from prose/check scripts to kernel-checked and independently reproducible certificates; actual 4D SU(2) Wilson targets remain OPEN.

---

## 1. Circulant obstruction family (`KERNEL-CHECKED`)

Let `Mat := Fin 8 -> Fin 8 -> Rat`, `sum8 f := f 0 + ... + f 7`, `(A B)_{ij} := Σ_k A_{ik} B_{kj}`, `I_{ij} := if i=j then 1 else 0`, and

\[
R(r)_{ij}=\begin{cases}(1+7r)/8,&i=j,\\(1-r)/8,&i\ne j.\end{cases}
\]

Lean declarations in `PrincipalObstructionCore.lean`:

- `matR_mul_matR : matMul (matR r) (matR s) = matR (r*s)` for all rational `r,s`. The proof uses the exact diagonal/off-diagonal two-value sums `sum8_delta` (one distinguished index: `a + 7b`) and `sum8_two` (two distinct distinguished indices: `a + b + 6c`) on `Fin 8`.
- `matR_one : matR 1 = matOne` and `matR_pow : matPow (matR r) n = matR (r^n)` by induction.
- `trace_matR : trace (matR r) = 1 + 7r` and `matR_trace_pow : trace (matPow (matR r) n) = 1 + 7 r^n`.
- `matR_symm`, `matR_row_sum`, `matR_col_sum` (each row/column sum equals `1`).
- `matR_entry_pos : 0 < r -> r < 1 -> 0 < matR r i j` for every `i,j : Fin 8`.
- `quadForm_matR : quadForm (matR r) x = r * sum8 (fun i => x i * x i) + (1-r)/8 * (sum8 x) * (sum8 x)` for every rational vector `x : Fin 8 -> Rat`.
- `rat_sq_nonneg` and `matR_psd : 0 <= r -> r <= 1 -> 0 <= quadForm (matR r) x`.
- Two-valued prime/composite weights `lamPrime = 1/2`, `lamComp = 1/4`: `lamComp_lt_lamPrime`, `rat_pow_quarter_lt_half` (`(1/4)^n < (1/2)^n` for `n≥1`), `prime_composite_trace_sep` (`trace (R(1/2)^n) ≠ trace (R(1/4)^n)` for every `n≥1`), and exact `n=1` values `trace_n1_prime : 9/2`, `trace_n1_comp : 11/4`, `trace_n1_sep : 7/4`.

**Statement fidelity.** This is the exact finite-dimensional algebra of the 8-point cubic circulant family `R(r)=rI+((1-r)/8)J` on `Z_2^3`: product law, spectrum powering, positive-semidefiniteness on rational vectors, and trace-power separation. The Lean development does not formalize the analytic transfer-operator realization, the reflection-positivity chain realization, real-time exponentials `r^t`, or any actual 4D SU(2) Wilson operator; it formalizes the finite rational core.

## 2. Finite-abelian dimension and memory-order ceiling (`KERNEL-CHECKED`)

For finite abelian `Z_q` (`q≥2`), spatial dimension `n≥2`, block factor `L≥2`, and spatial torus side `S≥1`:

\[
d_{\rm coarse}=q^{(n-1)S^n+1},\qquad d_{\rm fine}=q^{(n-1)(LS)^n+1},\qquad
\frac{d_{\rm fine}}{d_{\rm coarse}}=q^{(n-1)(L^n-1)S^n}.
\]

Lean declarations:

- `gaugeDimExp n S = (n-1)*S^n+1`, `fineGaugeDimExp n L S = (n-1)*(L*S)^n+1`, `dimRatioExp n L S = (n-1)*(L^n-1)*S^n`.
- `fineExp_eq_add_ratio` proves `fineGaugeDimExp (m+1) L S = gaugeDimExp (m+1) S + dimRatioExp (m+1) L S` for `L≥2`.
- `gaugeDimExp_lt_fine`, `dimRatioExp_pos`, `gaugeDim_lt_fineDim`, and `gaugeDim_fine_eq_mul_ratio` prove strict exponent and dimension growth and the exact multiplicative ratio decomposition.
- `ceilDiv a b = (a+b-1)/b` and `memoryBound n L S = ceilDiv (fineGaugeDimExp n L S) (gaugeDimExp n S)`.
- Exact `decide`-checked table theorems: `table_4D_L2_S1` (exponents `3,17,14`; dimensions `8,131072`; ratio `16384`; bound `6`), `table_2p1D_L2_S1` (`2,5,3`; `4,32`; ratio `8`; bound `3`), `table_4D_L3_S1` (`3,55,52`; bound `19`), `table_4D_L2_S2` (`17,129,112`; bound `8`), `table_2p1D_memory_chain` (`4^2=16<32<=4^3=64`), `table_4D_memory_chain` (`8^5<131072<=8^6`).
- Ray arithmetic: `two_le_pow_of_two_le`, `ray_composite_N0` (`N_0≥2, L≥2, K≥1 => ∃ a,b≥2, L^K N_0 = a b`), `ray_composite_N1` (`L≥2, K≥2 => ∃ a,b≥2, L^K = a b`), `ray_coarse_exponent_cast` (`(L^K N_0 : Rat) = (L^K : Rat)*(N_0 : Rat)`), and `exceptional_ray_arithmetic` (`L=2, N_0=1`: `N_1=2`, `N_2=4`).

**Statement fidelity.** The exponent formulas and memory ceiling are exact natural-number consequences of the finite-abelian orbit-dimension count `q^E / q^{V-1}`. The Lean development formalizes the arithmetic identities, strict growth, concrete table values, and compositeness witnesses; it does not formalize the gauge-orbit space construction, trace-determinant dimension theorem, or the 32×32 matrix itself. Those are audited independently in Section 4. The ceiling applies to finite abelian `Z_q` only, not to compact continuous SU(2).

## 3. Axiom, sorry, and reproducibility audit

- **Lean version:** Lean 4.37.0-rc2 (commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`), recorded in `lean_version.log`.
- **Compile:** `run_all.sh` compiles `PrincipalObstructionCore.lean` with `import Init` only; exit `0`; `lean_compile.log` empty of errors and warnings.
- **Axioms:** `CheckAxioms.lean` prints `#print axioms` for 39 required declarations into `axioms.log`. Every line is either `does not depend on any axioms` or `depends on axioms: [propext, Classical.choice, Quot.sound]`; no other axiom appears.
- **Forbidden tokens:** `checks.py` Section A verifies the Lean core contains zero `sorry`, `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, new `axiom` declarations, or `partial def`; 55 `theorem`/`def` declarations are parsed.
- **Python checks:** `python3 checks.py > checks.log` gives **`SUMMARY PASS=68 FAIL=0`**, `ALL CHECKS PASSED`. Pure Python 3 stdlib; deterministic; reads only own files.
  - Section A: 26 hygiene/axiom checks.
  - Section B: exact `Fraction` verification of `matR_mul_matR` on 9×9 rational pairs; `matR_one`; `matR_pow` and `matR_trace_pow` on 6 values of `r` and `n=0..7`; symmetry; row/column sums; strict positivity of all 64 entries; quadratic-form identity on 5 values of `r` and 6 vectors; PSD samples; prime/composite separation for `n=1..30`; exact `n=1` values `9/2,11/4,7/4`.
  - Section C: exponent decomposition on `n=2..6, L=2..7, S=1..5`; exponent growth; small-exponent dimension comparisons for `q=2,3,5,7`; all four exact table theorems; 4D `L=2` memory bounds for `S=1..8` (`[6,8,8,8,8,8,8,8]`); ray compositeness for `N_0=2..15, L=2..7, K=1..5` and `L=2..9, K=2..6`; exceptional ray witness.
  - Section D: exact 2+1D Z2 certificate audit (Section 4).
- **Reproduce:** from this directory run `bash run_all.sh` (or `python3 checks.py`). Logs: `lean_compile.log`, `lean_version.log`, `axioms.log`, `checks.log`.

## 4. Exact 2+1D Z2 32×32 transfer certificate audit (`EXACT FINITE CERTIFICATE`)

Section D of `checks.py` independently rebuilds the 2+1D Z2 gauge-orbit transfer matrix on spatial torus `2×2` blocked by `L=2` to `1×1`, at rational weight `u=e^{-2β}=1/2`, with slab scaling `2^12`:

- **Orbit space:** `256` link configurations; `32` gauge orbits, each of size `8`; `T_int=2^12 T` is a strictly positive integer `32×32` matrix.
- **Invertibility:** `det(T_int) mod 1000000007 = 52373451 ≠ 0` and `det(T_int) mod 998244353 = 187574523 ≠ 0`, certifying `det(T_int)≠0` and hence invertibility of `T` and `B:=T_int^2`.
- **Blocked traces:** `b_m = Tr(T_int^{2m})` for `m=1..24` are positive; `b_1=4876442128`, `b_2=21135786911792898112`, `b_3=97021547947139639971918037248` match the seed exact values.
- **Recurrence order:** exact rational Berlekamp-Massey on `b_1..b_24` returns `L_rec = 11`; the order-11 recurrence holds on all `13` available terms; the exact `11×11` Hankel determinant computed by fraction-free Bareiss elimination is nonzero (`bit length 2772`), so no shorter scalar recurrence exists.
- **Matrix polynomial:** after clearing recurrence denominators, the exact integer matrix identity `P(B)=0` with `B=T_int^2` holds entrywise in all `32×32` entries.
- **Hidden dimension and memory:** `B` is nonsingular `32×32`, so `deg det(I-xB)=32`; equal trace powers for all `m≥1` force any trace-realizing operator to have dimension at least `32`. The fibre operator `B` attains `32`; the coarse `1×1` spatial-link space has dimension `4`, and `4^2=16<32≤64=4^3`, so a coarse-slice memory operator requires order `r≥3`.

**Statement fidelity.** This is a certified exact computation for 2+1D Z2 gauge on a fixed `2×2` spatial torus with `u=1/2`, confirming the order-11 recurrence and the minimal trace dimension 32. It is not a 4D Wilson computation, not a continuum limit, and not a claim about actual 4D SU(2) Wilson spectra.

## 5. Ledger impact and remaining open items

- **Obstruction core (principal-box trace limit):** the exact rational circulant algebra, PSD/trace-power law, and prime/composite separation are now kernel-checked; the non-analytic model-class obstruction is sharpened into machine-checked finite algebra.
- **All-ray coarse-limit arithmetic:** ray compositeness and the scalar exponent identity are kernel-checked; the non-constant/nontrivial all-ray coarse-limit statement remains a model-family interpretation, not an actual-Wilson theorem.
- **Finite-abelian dimension and memory ceiling:** exact exponent decomposition, strict growth, table values, and memory bounds are kernel-checked; the 2+1D Z2 32×32 order-11/Hankel/matrix-polynomial certificate is independently rerun.
- **Remaining OPEN:** actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and the mass gap. No actual-Wilson proof, counterexample, or toy-to-Wilson promotion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
