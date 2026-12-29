# SU(2) Wilson Character Expansion at Strong Coupling: Axiom-Free Lean Kernel Core and Exact Rational Certificate

## Summary

The exact SU(2) Wilson character expansion writes the single-plaquette Boltzmann weight as `exp(beta cos theta) = sum_{n >= 0} (n+1) c_n(beta) chi_n(theta)`, with `c_n(beta) = 2 I_{n+1}(beta)/beta` and normalized coefficients `t_n(beta) = (n+1) I_{n+1}(beta)/I_1(beta)`. This note provides a fresh, self-contained Lean 4 kernel core (import `Init` only, no Mathlib), an independent exact rational certificate, and an audit of axioms, `sorry`, `native_decide`, and dependency fingerprints for the strongest finite and rational statements of the exact character-expansion route to weak coupling. The core contains 47 audited theorems: 41 are axiom-free and 6 use only standard core axioms `{propext, Classical.choice, Quot.sound}`; there is no `sorry`, `admit`, `axiom` declaration, or `native_decide`. The work is a finite and rational formalization core only: it proves no actual four-dimensional SU(2) Wilson lattice gauge theory core estimate (H1, H2, BP_loc, Smith E, mass gap, or UV-OS) and no decisive no-go; all those targets remain open.

## Canonical notation

With canonical coupling `beta` and integer spin label `n = 2j` (`dim = n+1`, `chi_n(theta) = sin((n+1)theta)/sin(theta)`):
- `c_n(beta) = 2 I_{n+1}(beta)/beta > 0`, `r_n = I_{n+1}/I_1 = t_n/(n+1)`;
- `t_n(beta) = (n+1) I_{n+1}(beta)/I_1(beta)`, so `t_1 = 2 I_2/I_1` and `t_2 = 3 I_3/I_1`;
- single-plaquette activity `u(beta) = 2 I_1(beta)/beta - 1`;
- cube activity `w_cube(beta) = 4 (I_2/I_1)^6 = t_1^6 / 16`;
- single-plaquette non-vacuum weight `wtilde_P(beta) = beta exp(beta)/(2 I_1) - 1`.

The normalized single-plaquette density is `q(theta) = w_beta/c_0 = 1 + sum_{n >= 1} t_n chi_n(theta)` with `c_0 = 2 I_1/beta`.

## Machine-checked finite rational core

The accompanying Lean 4 file (Lean 4.37.0-rc2, `import Init` only) compiles with exit code 0 and zero warnings or errors. It contains 47 audited theorems: 41 are axiom-free (`#print axioms` reports `does not depend on any axioms`) and 6 use only the standard core axioms `{propext, Classical.choice, Quot.sound}`; there are zero occurrences of `sorryAx`, zero uses of `Lean.ofReduceBool`, and no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `partial`, or `opaque` in the code. Rationals are encoded as pairs of natural numbers with cross-multiplied comparisons so that all concrete certificates reduce in the kernel by `decide`.

Exact finite content:

1. **SU(2) character-ring multiplicities.** For ordered triples with labels at most one, `dim Inv(End(V_a) tensor End(V_b) tensor End(V_c))` in the seed convention `n = 2j` (fusion step 2, `dim = n+1`) is `1, 1, 2, 5`, giving the gauge-invariant table `1, 3, 6, 5` and total 15. In the spin-label convention (fusion step 1, `dim = 2j+1`) the same table is `1, 1, 3, 15`, total 28. Both tables are kernel-checked.

2. **Clebsch-Gordan and Bessel binomial identity.** For all `0 <= n <= 10` and `0 <= k <= 8`, the kernel checks `C(n+2k, k) - C(n+2k, k-1) = (n+1) (n+2k)! / (k! (n+1+k)!)`, the exact identity that converts the character-ring expansion coefficient of `chi_n` in `(chi_1)^{n+2k}` into the k-th term of `c_n(beta) = 2 I_{n+1}(beta)/beta`.

3. **Certified rational Bessel-ratio brackets.** Positive-term Bessel series `I_m(x) = sum_k (x/2)^{m+2k}/(k! (m+k)!)` are enclosed between a finite partial sum and the same sum plus an explicit geometric tail `t_K/(1 - rho_K)`, `rho_K = (x/2)^2/((K+1)(m+K+1)) < 1`. Kernel-checked brackets include:
   - `t_1(1) in (0.480386, 0.480388)`, `u(1) in (0.130318, 0.130319)`;
   - `u(2) in (0.5906, 0.5907)` and `u(2) > 2/5`;
   - `t_1(11/5) in (0.9289, 0.9290)`, `t_2(11/5) in (0.46647, 0.46648)`, `u(11/5) in (0.74008, 0.74009)`, `w_cube(11/5) in (0.040165, 0.040166)`;
   - `u(3) > 7/10`.

4. **Threshold brackets.** With the certified rational enclosure `2.718281828459045 < e < 2.718281828459046`, the kernel checks
   `20 e u(0.382436596) < 1 < 20 e u(0.382436597)` and
   `78 e w_cube(1.402595540) < 1 < 78 e w_cube(1.402595541)`,
   placing the positive Kotecky-Preiss single-plaquette threshold `20 e u = 1` in `(0.382436596, 0.382436597)` and the cube threshold `78 e w_cube = 1` in `(1.402595540, 1.402595541)`.

5. **Specific positive-activity walls at beta = 11/5.** `20 e u(11/5) > 40` and `78 e w_cube(11/5) > 17/2`. These are failures of those specific sufficient positive single-plaquette and cube Kotecky-Preiss test functions only; they are not a universal no-go, not a refutation of the exact character expansion, and not a decisive actual-Wilson no-go. Signed, resummed, block-RG, and multiscale character methods are not excluded.

6. **Truncation-positivity tail certificates.** With `delta_N(beta) = exp(beta) sum_{n > N} (n+1)^2 c_n(beta)`, the kernel checks `delta_8(1) < 1`, `delta_8(2) < 1`, and `delta_9(3) < 1` through the exact closed-form geometric majorant for the tail, so the truncated single-plaquette density is strictly positive in those cases.

7. **Fixed-order positivity wall at beta = 11/5.** At `theta = pi`, the truncated density is `q_N(pi) = sum_{n=0}^N (-1)^n (n+1) t_n`. The kernel checks `q_1(pi) = 1 - 2 t_1 < 0 < q_2(pi) = 1 - 2 t_1 + 3 t_2`, demonstrating that the fixed order `N = 1` fails positivity at `theta = pi` while `N = 2` succeeds there. This is the naive fixed-truncation non-uniformity obstruction only, not a no-go for adaptive order `N(beta)`.

8. **Exact rational Taylor-product identities modulo `beta^21` and root brackets.** Using `(integer numerator, natural denominator)` coefficient pairs, the kernel checks `(I_1/beta) * t_1 = 2 I_2/beta`, `(I_1/beta) * t_2 = 3 I_3/beta`, and `u` coefficients equal `2 (I_1/beta)` coefficients for `k = 1..10` (these six checks use only standard core axioms). The kernel also checks the rational bracket `wtilde_P(11/5) in (4.186, 4.187)` and the root brackets `wtilde_P(0.765528217) < 1 < wtilde_P(0.765528218)`, `t_1(2.446918311) < 1 < t_1(2.446918312)`, and `t_2(3.906186964) < 1 < t_2(3.906186965)`.

## Independent exact rational certificate and audit

The independent Python standard-library certificate is deterministic, uses exact `Fraction` arithmetic only, and reports 71 checks passed and zero failed. It produces:
- exact Taylor series modulo `beta^21`: `t_1 = beta/2 - beta^3/48 + beta^5/768 - beta^7/11520 + 13 beta^9/2211840 - ...`, `t_2 = beta^2/8 - beta^4/128 + beta^6/1920 - 13 beta^8/368640 + ...`, `r_1 = I_2/I_1 = t_1/2`, and the all-positive series `u = beta^2/8 + beta^4/192 + beta^6/9216 + ...`;
- certified brackets at `beta = 1, 2, 11/5, 3, 5, 10` for `t_1, t_2, t_3, u, w_cube, wtilde_P`;
- certified values at `beta = 11/5`: `t_1 = 0.928958050541`, `t_2 = 0.466478043980`, `I_2/I_1 = 0.464479025270`, `u = 0.740086045988`, `w_cube = 0.0401658197`, `wtilde_P = 4.1865328845`, `20 e u = 40.23524901`, `78 e w_cube = 8.51619738`;
- root brackets: `beta_KP in [0.382436596393, 0.382436596394]`, `beta_cube in [1.402595540094, 1.402595540095]`, `beta(t_1 = 1) in [2.446918311289, 2.446918311290]`, `beta(wtilde_P = 1) in [0.765528217952, 0.765528217953]`, and `beta(t_2 = 1) in [3.906186964663, 3.906186964664]`;
- tail upper bounds `1.597e-7` at `(N = 8, beta = 1)`, `2.558e-4` at `(8, 2)`, and `5.131e-3` at `(9, 3)`, each below 1;
- `q_1(pi) = -0.8579161 < 0 < q_2(pi) = +0.5415180` at `beta = 11/5`, and the Plancherel-at-identity anchor `sum_{n <= 12} (n+1) t_n(1) = 2.40488192551075` against `1 + wtilde_P(1) = 2.40488192551101`;
- an independent 220-digit decimal cross-check of 12 brackets and corruption controls that reject malformed bounds.

A separate audit verifier checks the Lean source (only `import Init`, zero forbidden tokens after comment stripping, 47 of 47 theorem names audited, 41 axiom-free and 6 using only the standard core axioms, compile logs with exit 0 and zero warnings or errors), recomputes the certificate digest, records SHA-256 fingerprints of all artifacts, and detects four injected corruptions (an injected `native_decide`, an injected `sorryAx` line, a tampered digest, and a dropped theorem). Its transcript reports 23 checks passed and zero failed.

## Scope firewall

All conclusions are exact finite arithmetic, finite character-ring enumeration, positive-series rational enclosure, and axiom/dependency auditing. The analytic transfer facts (convergence of positive Bessel series, monotonicity of Bessel ratios used for root brackets, and the character bound `|chi_n| <= n+1` used for truncation positivity) are short paper proofs recorded alongside the checked rational certificates, not formalized in a proof assistant. The activity walls above concern specific positive Kotecky-Preiss test functions at `beta = 11/5`; the fixed-order wall concerns naive truncation at `theta = pi`. None of these statements is a new actual-Wilson theorem or a decisive no-go. For actual four-dimensional SU(2) Wilson lattice gauge theory, the exact character-expansion route to weak coupling, H1, H2, BP_loc, Smith E, mass gap, UV-OS existence, and the Clay target remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
