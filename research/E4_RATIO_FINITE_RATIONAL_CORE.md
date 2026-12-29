# Machine-Checked Finite/Rational Core for the Averaged Winding-Loop E4 Ratio Statement (4D SU(2) Wilson)

**Claim labels:** finite/rational identities and kernel-checked finite statements `PROVED`; the actual 4D SU(2) Wilson averaged winding-loop E4 ratio statement at `beta > 0` along the UV wing `OPEN`. **Scope:** finite combinatorics, exact rational arithmetic, and abstract finite model-class countermodels only. No actual-Wilson theorem or counterexample, no mass-gap, `(H2)`, `BP_loc`, existence, or Clay claim is made.

## Summary

For even `k >= 12` and fixed `n_0 >= 2`, set `beta_k = k + 2`, `L_{0,k} = 2^{k/2}`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`, and for a finite `4D` torus `(Z/L)^4` with SU(2) link variables let

`E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`,  `lambda_n(mu) = inf_{f real gauge-invariant, Var(f)>0} E'_n(f)/Var(f)`.

The averaged winding loops (using `Re Tr`, no `1/2`) are the temporal Polyakov average `bar W_0` and the fixed-time spatial winding average `bar W_1`. The positive target asks for a uniform `c > 0` with `E'_{n_k}(bar W_j) >= c Var(bar W_j)` for all sufficiently large even `k`, both `j`; the negative witness asks for `E'_{n_k}(bar W_j)/Var(bar W_j) -> 0` along an infinite even subsequence (or all large even `k`). This note gives a machine-checked finite/rational core: an `Init`-only Lean 4 formalization (no Mathlib, no `sorry`, no local axioms, no `native_decide`, no `unsafe`) and an independent pure standard-library Python exact-`Fraction` certificate (`128 PASS / 0 FAIL`, 23 corruption controls rejected).

Key exact results:

1. **Abstract ratio algebra (`PROVED`, kernel-checked).** A BP-style bound `c Var(f) <= E'(f)` implies `c <= E'(f)/Var(f)`; a witness `E'(f) < c Var(f)` refutes the corresponding BP bound. A zero numerator lies below `c Var` for every `c > 0`, `Var > 0`. Two quantifier traps are certified by explicit sequences: `stair(k) = 0` for even `k` and `1` for odd `k` has a zero subsequence but is not eventually `<= 1/2` (a subsequence witness does not imply the all-index statement); `invSeq(k) = 1/(k+1)` satisfies `invSeq(100) < 1/50`, so a fixed-`vartheta` bound can fail along a sequence even when `E'/Var -> 0`.
2. **Finite weighted-measure E4 functional (`PROVED`, kernel-checked).** On lists of `(weight, state)` atoms we define `wvar = W^2 Var`, `cvNum = W E[Var(.|e)]` as a manifest sum of squares over fibers, and `EprimeW = W^2 E'_n`. We prove that if every exterior map fixes `f` (`cvNum = 0`), then `E'_n(f) = 0`. Kernel-checked finite models:
   - an 8-state hidden-loop model: `Var(ell) = 1`, `E'(ell) = 0` for two exterior maps, ratio `0` (abstract probability model only);
   - a 2-bit Hilbert model: under the exterior `sigma(A)`, the observable `A` has ratio `0` while `B` has ratio `1`, showing an E4-positive bound on one observable coexists with `lambda = 0` on another;
   - the 4-edge `F_2` single-plaquette model: `Var(chi) = 1`, `E'_1(chi) = 4`, ratio `4` on the gauge-invariant plaquette parity, while the edge character has `E'_1 = 1`, ratio `1`; the full spectrum `Pbar chi_S = (4-|S|)/4 chi_S` gives `lambda_gi = 4` versus `lambda_all = 1` (strict gap `3`).
3. **Exact `beta = 0` finite actual SU(2) Wilson torus benchmark (`PROVED`, exact rational).** At `beta = 0` (product Haar) on `(Z/L)^4` with cube side `1 <= n <= L`, both averaged winding loops satisfy
   `Var_U(bar W_0) = 1/L^3`, `Var_U(bar W_1) = 1/L^2`, `E'_U(bar W_0) = 1/(n L^2)`, `E'_U(bar W_1) = 1/(n L)`, hence `E'_U(bar W_j)/Var_U(bar W_j) = L/n` (in particular `1` at `n = L`). The identity is checked by exact loop/cube incidence counting for `L = 1..16` and by brute-force enumeration at `L = 2` over all `256` temporal and `16` spatial loop-sign configurations (`n = 1`: ratio `2`; `n = 2`: ratio `1`). Along the UV wing (`n_0 = 2`), the `beta = 0` ratios are `32, 512, 524288` at `k = 12, 20, 40`; at `k = 12` the exact values are `E'_0 = 2^-49`, `Var_0 = 2^-54`, `E'_1 = 2^-31`, `Var_1 = 2^-36`, and all four accepted upper bounds (`16*2^-k`, `32*2^-k`, `8*2^-k/2`, `16*2^-k/2`) hold. Since the `beta = 0` ratio is `>= 32` on all even `k = 12..60`, product Haar is not an E4 witness. The separate upper bounds have ratio `1/2` but give no bound on `E'/Var` (at `k = 12` the true `beta = 0` ratio is `32 > 1/2` while both bounds hold).
4. **Exact SU(2) Haar moments (`PROVED`, exact rational).** For `chi(U) = Re Tr U = 2 cos theta` under the SU(2) Weyl measure `(2/pi) sin^2(theta) dtheta`, `E[chi^{2m+1}] = 0` and `E[chi^{2m}] = Catalan(m) = binom(2m,m)/(m+1)` for `m = 0..12`; in particular `E[chi] = 0` and `E[chi^2] = 1` (for `(1/2)Re Tr`, variance `1/4`, both numerator and denominator scale by `1/4`, ratio unchanged).
5. **Exact rational constants (`PROVED`).** Sample block-averaging endpoint constant `vartheta = min(1/2, 1/C_A)/Gamma`: with `Gamma <= 1792002/1000000`, `vartheta >= (1/2)/(1792002/1000000) = 250000/896001 >= 279017/1000000` and `vartheta <= 1/2`. Smith constants: `C_* = 1708/25`, `C_*(2/137) = 3416/3425 < 1`, `(2/137)/(1/4097) = 8194/137 in (59.8102, 59.8103)`, `log(3425/3416) in (0.002631195, 0.002631196)`, `q_* in (0.000913242517, 0.000913242518)` (verified by exact series brackets `f(q) = 2 log(1+q) - log(1+q^2)`), `log(1/q_*) in (6.998509, 6.998510)`, fixed-box/uniform gap ratio in `(2659.8, 2659.9)`, twist `(1-q_*)/(1+q_*) in (0.99817518, 0.99817519)`, `15 f(e^-7) > 2/137`. Wilson density gate at `k = 12`: `12 * 14 * (2^18)^4 = 168 * 2^72`. UV-wing sequence legality (`2n_0+4 <= L_{0,k}`, `17k^2 log 2 <= 2^{k+1}`, `3n_k-2 <= d_k <= L_k/4`, `n_k^4/L_k^4 = n_0^4 2^{-2k}`) holds for all even `k = 12..60`.

## Verification

- **Lean 4 kernel core:** `E4RatioCore.lean` imports only `Init`, uses the pinned toolchain `leanprover/lean4:v4.37.0-rc2`, and compiles with 0 errors. No Mathlib, no lake build, no `.olean` cache required.
- **Axiom/sorry audit (`lean_audit_summary.json`):** `E4AxiomAudit.lean` compiles exit 0; 85 audited declarations: 79 standard-only (subset `{propext, Classical.choice, Quot.sound}`), 6 axiom-free (`density_gate_k12`, `ellBit`, `extA8`, `extB8`, `extA4`, duplicate `ellBit` entry), **0 bad axioms**, zero `sorryAx`, zero `Lean.ofReduceBool`/`native_decide`, zero compiler-trust axioms. Comment/string-aware code scan: all ten banned tokens count 0. Kernel corruption probe `(2^74 < 2^73) := by decide` rejected (exit 1). Lean core compile exit 0, 0 errors (322.6 s queued); axiom audit exit 0 (275.8 s).
- **Kernel corruption probe:** a mutated false inequality `(2 : Nat)^74 < (2 : Nat)^73 := by decide` is rejected by the kernel (non-zero exit).
- **Exact Python certificate:** pure standard-library exact `Fraction` arithmetic, deterministic, no network, `128 PASS / 0 FAIL`, including exact rational enclosures for `exp`/`log`/`atan`, the `L = 2` brute-force enumerations, operator-spectrum enumeration, and 23 rejected tamper controls (wrong `beta = 0` ratio, wrong SU(2) variance, wrong incidence power, false upper-bound-to-ratio inference, `vartheta >= 0.28`, `Gamma <= 1.792000`, `q_max >= 1`, `2/137 <= 1/4097`, hidden-witness nonzero variance/E', and forbidden `E4-positive => BP` inference).

## What remains open

Every claim above is finite, exact rational, or an abstract finite model-class statement. Whether actual 4D SU(2) Wilson at `beta > 0` along the UV wing satisfies a uniform positive averaged-loop E4 ratio bound or admits an averaged-loop ratio witness remains **OPEN**. The `beta = 0` benchmark is a single finite-coupling point; the 8-state hidden-loop, 2-bit Hilbert, and 4-edge plaquette models are not Gibbs or Wilson measures and are never promoted to actual-Wilson results. The 4D SU(2) Wilson energy, mass gap, full-range `(H2)`, all-tori `(H1)`, `BP_loc`, existence/Wightman/stress, and Clay targets remain open.

## Reproduction

- Lean core: `lean E4RatioCore.lean` using Lean `v4.37.0-rc2` (Init-only, bounded single file).
- Axiom/compile audit: `python3 run_lean_audit.py` (bounded sequential compiles, generates `E4AxiomAudit.lean` and `lean_audit_summary.json`).
- Python certificate: `python3 e4_ratio_cert.py` (expects `SUMMARY PASS=128 FAIL=0`, exit 0).
- Credits: exact definitions and constants follow the averaged winding-loop E4 ratio lane (earlier working reports/earlier working reports/report reports on the E4 obstruction, bounded-density barriers, and bridge constants); the gauge counterexample to the full-`L^2_0` operator identity follows the 4-edge `F_2` plaquette audit; the audit-script method follows the earlier Init-only E4 core. No external code is copied; all scripts here are pure standard-library or Init-only and self-contained.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
