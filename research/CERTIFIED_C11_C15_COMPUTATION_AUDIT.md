# Independent exact-arithmetic audit of renormalization, moving-coboundary, UV-transfer, OPE-boundary and dilation-defect computations

## Summary

An independent clean-room audit re-derived the load-bearing exact constants, identities and interval certificates of ten computation reports spanning the renormalization-chain, moving-coboundary, UV-transfer, OPE-boundary and dilation-defect campaigns. The audit harness reports 162 PASS and 0 FAIL, all 15 shipped standard-library scripts replay deterministically with matching summaries, and all 28 machine certificates from the direct-cutoff suite are independently verified. Three single-token corruption experiments on the audit harness were rejected. Two stale-paperwork errata and one source-currency flag were identified; no mathematical claim failed independent replay. All statements remain exact finite, local, abstract or model-class results, and all actual four-dimensional SU(2) Wilson targets remain open.

## Scope

The audited objects are:

- exact rational right-trivialized and ordinary-coordinate Gaussian determinant tails on a single SU(2) plaquette and a two-plaquette ladder (finite local model with mass regulator m^2 = 1);
- residual algebra and a pinned cancellation locus for a scalar determinant cascade (exact rational polynomial and interval brackets);
- deterministic E-gate constants and a Schur-complement H2 threshold (finite matrix algebra);
- a sharpened moving-coboundary constant and a pointwise-margin threshold counterexample (abstract sequence inequalities);
- the DS1/DS2 band, optimized UV-transfer constants and the exact R47 threshold (trajectory algebra and conditional bookkeeping);
- an exact three-depth block-spin Hessian table (one-dimensional scalar periodic model, lambda = 1, L = 2, four coarse sites);
- centered weighted conditional-expectation norms, an absolute-budget minimax value and scale-adaptive cutoff criteria (finite or abstract probability);
- a certified direct-existence cutoff based on the KP envelope, endpoint response suprema and Gaussian/model-class separators;
- a log-defect-to-seed bridge and a sharp margin-allocation criterion (exact algebra and conditional consumer logic).

None of these is a four-dimensional SU(2) Wilson theorem, a mass-gap proof, a continuum-limit construction or a Clay-problem claim. Every actual-Wilson input remains open.

## Independently reproduced constants

Renormalization-chain computations:

- Right-trivialized versus ordinary-coordinate tail differences: L_G - L_G^ord = -2405/36864 and Q_G - Q_G^ord = 749/18432.
- Scalar determinant cascade with c_2^0 = 6725/18432: single-plaquette values B_eff(1/2) = 157/2304 and B_eff(3/4) = 21779/18432, with shifts -1823/6144 and +2509/3072. Ladder values B_eff(3/4) = 6867098874646427235455/46204321255735924905984 and B_eff(1/2) = 12743085239324144378495/46204321255735924905984.
- Exact rational interval bracket 149/1000 < B_L(13) < 3/20, independently certified using a Machin pi interval and an atanh log decomposition of log 13.
- Pinned cancellation polynomial c_2(tau) = 1507/6144 - (167/384) tau + (1/8) tau^2: vertex at 167/96, minimum -9805/73728, values c_2(1/4) = 887/6144, c_2(1) = -397/6144, c_2(7/2) = 521/2048. The two roots are certified in (0.237046998244909, 0.237046998244910) and (3.24211966842175, 3.24211966842177). For the pinned 2x2 map F, ||F||_inf = 5/8 and ell((I - F)^-1) = 400/529.
- Consumer constants: C_* = 1708/25, q = 3416/3425, 1 - q = 9/3425, delta_1 bound 6832/469225, and 9/3425 < log(3425/3416) < 9/3425 + (9/3425)^2 / (2(1 - 9/3425)). H2 example alpha_* = 3/2, C_A^* = 2/3, frontier values 6, 3, 9/4; the singular alternative L' = [[1,1],[1,1]] is infeasible.

Moving-coboundary, transfer and OPE computations:

- At the rational test point A = 2/5, B = 1/16, C_c = 13/80, C_a = 1/10, U_* = 6/5, M = 0: new C_v = 1417031/3110400 versus inherited 478/675; at U_* = 2 the new value is 401759/960000. The ratio bound (1 + eps)^2 = 5929/5184 < 16/9 and the wrong-direction counterexample u = 1/2, v = 1 are exact. The pointwise-margin M = 32 counterexample with A = 1/10, C_r = 1/20, U_* = 1, u_0 = 2^45 gives u_1 = 1.
- UV transfer: R1(1/7) = 15/49, R2(1/7) = 15/64; optimized constants D_* = A_L + 2E and rho_* = (2E - A_L)_+; separation threshold eta_* = 9A_L/32; exact short-window threshold E < 3A_L/8, with a valid large-E witness at N = 2.
- Clean-room block-spin Hessian reconstruction at depths 0, 1, 2 reproduces rows [-323/288, 0, 17/288, 0], [-19503169/6516576, -6089/53856, 2180567/6516576, -6089/53856] and [-47693570117/4272328984, -40011879/99356488, 181609101/137817064, -40011879/99356488], together with b_0 = 17/72, b_1 = 3624365/3258288, b_2 = 1362750495/305166356 and restricted determinants 1152, 2973696, 10663493632.
- OPE boundary: centered q = 2 squared norms 8/9 for three equal atoms and 99/2500 for masses (1/100, 99/100); vanishing-weight norm squared 9/100; pointwise-versus-mixed separation 3 versus 3/5; absolute-budget minimax value 19C/27 and exact chain 19/54 < 1427/3822 < 3/8; adaptive cutoff threshold m_min(kappa) = 5 + floor(kappa); alternating-cap tower shift bar_mu = 1/2 versus log_2(max cap) = 1.

Dilation-defect and series computations:

- All 28 direct-cutoff certificates independently verify: 12 certified root brackets for psi(x) = x^4 e^{-x}(1 + e^{-x}), the unique positive critical point in (3.92395, 3.92396), psi_max in [4.777967872499139, 4.778016578369050], nine response-supremum certificates, envelope-coefficient witnesses, two constant-family separation certificates, a disjoint 3^k profile and a sparse 2^j subsequence. Exact cutoff gains K_0 = 7, 6, 3 are confirmed by boundary evaluations.
- Gaussian separator: delta_1 = (1/2) log[2/(1 - e^-2)] lies in (0.4192803192, 0.4192803193) and delta_27 = (1/2) log[54/(1 - e^-54)] lies in (1.9944920232, 1.9944920233); both exceed 0.4. The odd/even remainder r_K = 4 ceil(K^2/4) - K^2 lies in {0, 3}, and beta_1 = log(4/3) < 1/3.
- Margin allocation: with x = 1/8192, eps_c = log(1 + (e^x - 1)^2) lies in [1.4902980201734586e-8, 1.4902980312783997e-8], g(x) = 2x - eps_c exceeds 1/4097, and the stale-edge witness satisfies theta + C = 2x - 10^-9 > g(x). The integer certificate 2^57 < 137^10 <= 2^76 and 137^5 <= 2^38 is exact. The corrected piecewise conversion constant c_p^*(b) is confirmed: the old displayed max formula returns about 2.12295 at p = 0, b = 1 where the correct value is 1.

## Replay, determinism and corruption controls

All 15 shipped pure-standard-library scripts were re-executed in isolated copies. Every script exited with code 0, every PASS/FAIL total matched its shipped canonical log or output, and repeated runs produced identical semantic stdout (timing text aside). The 44-case corruption suite from the direct-cutoff work was replayed and rejected 44/44 corruptions. Three single-token mutations of the audit harness (a moving-coboundary constant, a block-spin b_0 value, and an envelope coefficient) were each rejected with at least one FAIL.

## Errata and flags

1. A stale intermediate log in the consumer-contract directory records 43 PASS and 4 FAIL from an earlier 39-node version, whereas the canonical output and fresh replay of the current script give 47 PASS and 0 FAIL with 10 contract rows. The stale log is superseded and should not be cited.
2. Campaign paperwork for the renormalization-chain verdict cites 61 PASS for the chief check script, whereas the shipped check log and report state 69 PASS and 0 FAIL. The count is stale; the PASS/FAIL outcome is unchanged.
3. The accepted renormalization-chain dossier still names an added-family localisation clause as the first failing actual-Wilson input, while a later filed source re-audit reports that the current source text contains the relevant repaired lemma and that the first unproved input is a complex first-stage localisation statement designated Stage1C. This is a source-currency conflict for the campaign chief to adjudicate; it is not a computation failure.

## Reproducibility

The audit harness, replay runner, comparison script and corruption driver use only the Python 3 standard library. Exact rational arithmetic is used for every deciding comparison; pi is certified by Machin's formula, logarithms by atanh series with geometric tails, and exponentials by Taylor series with explicit tail bounds. No floating-point value decides any predicate. Full logs and the clean-room script are stored with the audit report package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
