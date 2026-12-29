# Integrator card

- **Exact claims / labels**
  1. `PROVED` (kernel-checked exact rational arithmetic; zero axioms): the layered sign-character posterior second moment at `m = 1/2` has exact values `rho_1 = 1/4`, `rho_2 = 2/5`, `rho_3 = 29/56`, `rho_4 = 124/205`, certified by cleared-denominator integer identities in `C21Formal.rho_values`.
  2. `COUNTEREXAMPLE` (model-class, exact rational, kernel-checked): the inherited per-mode bound `||P_x phi||^2 <= m^4` is false. At `K = 2, m = 1/2`, `||P_x phi||^2 = m^2 rho_2 = 1/10 > 1/16 = m^4`, certified by `C21Formal.phase_selection_m4_counterexample`; this refutes the odd-line phase-selection lemma behind the `1 - m^4` local Poincare proof, not the global `BP_loc` inequality for gauge-invariant functions.
  3. `PROVED` (exact finite-group integer arithmetic, kernel-checked): the eight matrices `rhoD8` are a genuine D8 homomorphism (`d8_hom_check`); the product modes `phi_k = 2 rho_{0k}(U1) rho_{k0}(U2)` have norm 1 (`d8_phi_norm_one`, sum `= 64`), satisfy `phi_0 + phi_1 = 2 rho_{00}(U1 U2)` (`d8_phi_sum_is_matrix_coeff`), and have coincident response images (`d8_chain_images_coincide`).
  4. `COUNTEREXAMPLE` (finite-group D8 testbed, kernel-checked): the individual chain response norm squared is `4096/32768 = 1/8`, while the normalised coherent sum `f_sum = (phi_0 + phi_1)/sqrt(2)` has response norm squared `8192/32768 = 1/4 = 2*(1/8)` (`C21Formal.d8_beta2_counterexample`). Thus `beta_2^2 = 1/8` is not the operator norm squared; `Lambda^2 = 1/4`. The same coherent multiplicity applies to every irreducible representation of dimension `d > 1`.
  5. `PROVED` (general linear identity, kernel-checked): for the eight-edge star, `2*n' > n' + 8` is equivalent to `n' > 8` (`star8_lemmaL_iff`), and the exact witness `n' = 10` gives `L = 1/9 > 1/10`, `R_coh = 1000`, `R_w = 10/9` (`star8_witness_10`). Label `COUNTEREXAMPLE` to Lemma L (`L <= 1/n'`) for all `n' > 8` in the product-Gaussian testbed.
  6. `PROVED` (exact finite arithmetic, kernel-checked): the corrected four-star full-Gram numerator at `n' = 4` is `N = 1044495/256` with `D = 16399/256`; the old numerator `n'^6 + 15/256 = 1048591/256` omits the negative overlapping-cut term `-n'^3/4 = -4096/256` (`four_star_corrected_n4`).
  7. `PROVED` (line-locked Lean trust audit): the shared Lean workspace has 91 `.lean` files under `lean/YM`; the only actual `sorry` code sites are `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (final target theorem placeholder) and `lean/YM/report/Target.lean:57` and `:75` (isolated placeholders). No `axiom`, `opaque`, or `unsafe` declarations were found. No `native_decide` call exists in `lean/YM` (only comments); however the public core `lean/earlier report.lean:20,25,31` calls `native_decide` and its `#print axioms` exposes custom `*_native.native_decide.ax_1_1` axioms, so it is not axiom-free. No proved actual 4D SU(2) Wilson theorem exists in the corpus.
- **Scope:** every new certificate is a finite rational, finite-group (D8), or product-Gaussian testbed statement, or an exact finite arithmetic identity. Nothing here is an actual finite-beta 4D SU(2) Wilson proof, mass-gap proof, or continuum construction; actual-Wilson targets remain `OPEN`.
- **Constants:** `rho_1=1/4`, `rho_2=2/5`, `rho_3=29/56`, `rho_4=124/205`; `m^2 rho_2=1/10 > 1/16=m^4`; D8 norms `1/8` vs coherent `1/4`; star8 witness at `n'=10`: `L=1/9 > 1/10`, `R_coh=1000`, `R_w=10/9`; four-star at `n'=4`: `D=16399/256`, `N=1044495/256`, old-minus-new `= 4096/256`.
- **Files**: `C21Formal.lean` (kernel-checked core), `verify_417.py` (pure-stdlib replay), `verify_417.log` (`PASS=40 FAIL=0`), `c21_check.log` (compile and `#print axioms` output), `lean_audit.log`, `lean_code_audit.log`, `w38_117_axioms.log`.
- **One-line public summary:** A sorry-free Lean 4 certificate kernel-checks the exact rational and finite-group counterexamples to three load-bearing prior-wave bridge lemmas (layered `m^4` phase bound, D8 coherent response norm, eight-edge-star Lemma L), replays them in exact Python, and audits the Lean corpus trust base.
- **Opening exploited:** the exact rational erratum to the layered sign-character phase-selection bound (`1/10 > 1/16`), the D8 coherent-response audit (`1/8 < 1/4`), and the eight-edge-star Lemma L counterexample (`L = 2/(n'+8) > 1/n'` for `n'>8`, four-star numerator correction), all previously present only in ad-hoc `Fraction` scripts with no kernel-checked certificate or axiom audit.
- **Ledger item moved:** C21-L4 (primary: finite-group/character testbeds kernel-checked), C21-L3 (constants/quantifier/scope audit), and C21-L7 (Lean/consumer-DAG stale-constant and toy-to-Wilson trust audit); feeds C21-L8.

---

# Machine-checked rational/finite counterexample cores and Lean trust audit

## 1. Layered sign-character posterior sum (C21-L4, C21-L3)

For `K` non-hit sign-character lines at `m = 1/2`, conditioning on `k` plus signs gives

`W_{+,k} = 3^k / 2^K`, `W_{-,k} = 3^{K-k} / 2^K`, `Z_k = (W_{+,k}+W_{-,k})/2`, `O_k = (W_{+,k}-W_{-,k})/2`.

The marginal law of a configuration with `k` plus signs is `Z_k / 2^K`, hence

`rho_K = E[delta_out^2] = sum_{k=0}^K C(K,k) (3^k - 3^{K-k})^2 / (2^{2K+1} (3^k + 3^{K-k}))`.

`C21Formal.lean` clears the product of the denominators `z_k = 3^k + 3^{K-k}` and defines `rhoNum K / rhoDen K` using only structural recursion on `Nat` (custom `binom`, `prodRange`, `sumRange`). The kernel `decide` tactic checks the four cross-multiplied identities:

| `K` | `rhoNum K` | `rhoDen K` | exact `rho_K` | check |
|---:|---:|---:|---:|---|
| 1 | 32 | 128 | `1/4` | `32*4 = 1*128` |
| 2 | 7680 | 19200 | `2/5` | `7680*5 = 2*19200` |
| 3 | 7483392 | 14450688 | `29/56` | `7483392*56 = 29*14450688` |
| 4 | 33734983680 | 55771545600 | `124/205` | `33734983680*205 = 124*55771545600` |

At `K = 2`, the squared projection norm at `m = 1/2` has numerator `projNum 2 = 7680` and denominator `projDen 2 = 4 * 19200 = 76800`. The kernel checks `10 * projNum 2 = projDen 2` (exactly `1/10`) and `16 * projNum 2 > projDen 2` (`1/10 > 1/16 = m^4`). This is `C21Formal.phase_selection_m4_counterexample`.

Scope: this is the exact rational computation of the constrained layered sign-character model at `K = 2, m = 1/2`; it refutes the inherited per-mode bound `||P_x phi||^2 <= m^4` on a non-gauge-invariant open-segment mode. It does not refute the global `BP_loc` inequality for gauge-invariant local functions, and it asserts nothing about actual Wilson measures.

## 2. D8 two-dimensional irrep coherent response (C21-L4)

Represent D8 as pairs `(t,k)` with `t in {0,1}`, `k in Z/4`, multiplication `(t1,k1)(t2,k2) = (t1+t2 mod 2, k1 + (-1)^{t1} k2 mod 4)`, and `rho(t,k) = R^k S^t` with integer matrices `R = [[0,-1],[1,0]]`, `S = diag(1,-1)`. The file defines matrices as four `Int` fields, checks all 64 group pairs (`d8_hom_check`), and computes exact integer sums over the 8x8 = 64 pairs of `D8 x D8` for the class function `g = chi_2 = tr rho`:

- `phi_k(U1,U2) = 2 rho_{0k}(U1) rho_{k0}(U2)`: `sum_{U1,U2} phi_k^2 = 64`, so `||phi_k||^2 = 1` (`d8_phi_norm_one`).
- `R_g phi_k(D) = (1/64) sum_{U1,U2} phi_k(U1,U2) g(U1 U2 D)`. The integer response sums are `[32, 0, -32, 0, 32, 0, -32, 0]` for both `k=0` and `k=1`, hence `R_g phi_0 = R_g phi_1` pointwise (`d8_chain_images_coincide`).
- `phi_0 + phi_1 = 2 rho_{00}(U1 U2)` at all 64 pairs (`d8_phi_sum_is_matrix_coeff`), so `f_sum = sqrt(2) rho_{00}(U1 U2) = (phi_0 + phi_1)/sqrt(2)`.
- The individual chain response norm squared is `sum_D (64*(R_g phi_k)(D))^2 / (8*64^2) = 4096/32768 = 1/8`; the normalised coherent sum has response norm squared `(rgCoherentNorm/2)/32768 = 8192/32768 = 1/4 = 2*(1/8)` (`d8_beta2_counterexample`).

Therefore the fixed-chain parameter `beta_2^2 = 1/8` understates the exact operator norm squared `Lambda^2 = 1/4` by the coherent multiplicity `d = 2`. Scope: exact finite D8 testbed only; no actual-Wilson transfer is claimed.

## 3. Eight-edge star and Lemma L (C21-L4, C21-L3)

For the eight-edge vertex star in the product-Gaussian coherence testbed, the exact state enumeration gives `N = 2 n'^6`, `D = 2 n'^3`, `B = n'^3 (n' + 8)`, hence `R_coh = n'^3`, `L = D/B = 2/(n' + 8)`, `R_w = N/(n'^2 B) = 2 n'/(n' + 8)`. The kernel checks:

- `star8_lemmaL_iff : 2 * n > n + 8 <-> n > 8` for all `n : Nat` (by `omega`);
- `star8_lemmaL_fails : n > 8 -> 2 * n > n + 8`;
- at `n' = 10`: `starD 10 * 9 = starB 10` (`L = 1/9`), `starD 10 * 10 > starB 10` (`1/9 > 1/10`), `starN 10 = 1000 * starD 10` (`R_coh = 1000`), and `starN 10 * 18 = 20 * (100 * starB 10)` (`R_w = 10/9`).

Thus Lemma L (`L <= 1/n'`) is false for every `n' > 8` in this testbed, with exact witness `n' = 10`; the sharp weighted constant reading is corrected but remains `OPEN` above `2`.

## 4. Four-star corrected numerator (C21-L3)

At `n' = 4`, `D = 4^3 + 15/256 = 16399/256` and `N = 4^6 - 4^3/4 + 15/256 = 1044495/256`. The kernel checks `star4Dnum = 16399`, `star4Nnum = 1044495`, and `4^6*256 + 15 = star4Nnum + 4^3*64`; the old numerator `1048591/256` differs by exactly `4096/256`, the omitted negative overlapping-cut cross term. This confirms the corrected four-star formula at `n' = 4` by finite arithmetic.

## 5. Kernel axiom certificate and independent replay

`c21_check.log` is the output of `lake env lean C21Formal.lean` using the pinned toolchain; exit code 0. `#print axioms` reports:

- No axioms at all: `rho_values`, `phase_selection_m4_counterexample`, `d8_hom_check`, `d8_phi_norm_one`, `d8_beta2_counterexample`, `star8_witness_10`, `four_star_corrected_n4`.
- Only Lean's standard kernel axioms (`propext`, `Classical.choice`, `Quot.sound`): `d8_chain_images_coincide`, `d8_phi_sum_is_matrix_coeff`, `star8_lemmaL_iff`, `star8_lemmaL_fails` (the `List.all` / `omega` wrappers).
- No `sorryAx`, no custom axiom, no `native_decide`.

`verify_417.py` independently recomputes every value from the printed statements with pure Python stdlib `Fraction` and integer matrices (no sibling engine import). `verify_417.log` reports `SUMMARY: PASS=40 FAIL=0`, covering `rho_1..rho_4` both as fractions and cleared cross-multiplied integers, the `1/10 > 1/16` counterexample, D8 homomorphism, mode norms, image coincidence, coherent response `1/4` vs chain `1/8`, star8 witness at `n'=10`, the `2n'>n'+8 <-> n'>8` check for `n=1..15`, and four-star numerator `1044495` vs old `1048591`.

## 6. Lean corpus trust and statement-fidelity audit (C21-L7)

Line-locked audit logs `lean_audit.log` and `lean_code_audit.log` record:

| Check | Result |
|---|---|
| `.lean` files under `lean/YM` | 91 |
| `.lean` files in the public `lean/` tree | 134 (includes archived wave files) |
| Actual code `sorry`/`admit` in `lean/YM` | 3 sites: `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (target theorem placeholder); `lean/YM/report/Target.lean:57` and `:75` (isolated placeholders) |
| Actual `axiom`/`opaque`/`unsafe` declarations | none in `lean/YM` or public `lean/` |
| Actual `native_decide` in `lean/YM` | none (only comments) |
| `native_decide` in public `lean/` | `lean/earlier report.lean:20,25,31`; its `#print axioms` exposes custom `tripled_cube_counterexample_B._native.native_decide.ax_1_1`, `cubeFamily_k4._native.native_decide.ax_1_1`, `cubeFamily_k5_k7._native.native_decide.ax_1_1` |
| Files containing `#print axioms` | 5 under `lean/YM`; 25 in public `lean/` |

Statement-fidelity notes. `lean/YM/report/Target.lean` explicitly states that the spec hypothesis that `omega k` is a finite-torus Wilson limit is not yet representable (lines 24-27) and marks both targets `sorry`; `lean/YM/ChallengeV02/YMChallengeV02.lean:625` is the only `sorry` in that file and is the final target theorem, not a proved result. The `native_decide` core `lean/earlier report.lean` is a finite integer certificate but is not kernel-axiom-free: its three `native_decide` theorems depend on compiler-trust axioms, unlike the kernel `decide` certificates in `C21Formal.lean`. The file `lean/YM/report/C12Core.lean` exists in the shared Lean workspace and is not mirrored in the public `lean/YM` tree. No corpus theorem proved in Lean asserts an actual 4D SU(2) Wilson theorem or mass gap; the proved contents are finite/algebraic or conditional interface statements.

## 7. Reproducibility

Public Lean certificate: copy `C21Formal.lean` into the `lean/` workspace and run `lake env lean C21Formal.lean` (or point to its path from `lean/`); expected output is the `#print axioms` block with exit 0. Python replay: `python3 verify_417.py`; expected `SUMMARY: PASS=40 FAIL=0`. Audit scripts `run_audit.sh` and `run_code_audit.sh` regenerate the Lean corpus logs.

## 8. Credits and scope ceiling

All code and proofs here are original pure Lean 4 core and Python stdlib; the openings are the prior-wave exact rational reports on the layered sign-character posterior, the D8 response audit, and the weighted-coherence eight-edge-star/four-star formulas. No external code or unlicensed material was copied. All statements are finite rational, finite-group (D8), or product-Gaussian testbed results; actual finite-beta 4D SU(2) Wilson bottlenecks, the mass gap, and continuum existence remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
