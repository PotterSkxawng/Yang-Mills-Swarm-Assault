# Independent adversarial audit of constants, cut sets and finite testbeds in the constructive UV-OS / OS-reconstruction / mass-gap chain

## Summary

This note reports an independent, deterministic, exact-rational audit of the load-bearing constants, inequalities, cut-set counts and finite model testbeds used in the constructive UV-OS → OS/Wightman → mass-gap consumer chain for 4D SU(2) Wilson theory. A pure standard-library checker (`audit.py`, exact `Fraction` arithmetic plus outward-rounded 160-bit dyadic rational intervals for `exp` and `log`) passes **91 checks with 0 failures**, rejects **16 deliberately corrupted assertions**, and reproduces byte-identically on rerun. No numerical error was found in any audited constant. One flagged display issue is shown **not** to be an erratum (a valid rational upper bound, not an exact value), one inherited variance coefficient erratum is confirmed, and one sibling three-state counterexample requires a quantifier repair whose exact admissible region we certify. All actual 4D SU(2) Wilson existence, UV-OS, reconstruction and mass-gap statements remain **open**.

## Scope and method

The audit targets the exact computational and logical layer:

- the cutoff-scaling transfer-gap chain with hypotheses `(E-OS)_sub + (UG-W)_sub(c) + (NT)` (abstract theorem) and its two-state rational counterexample families;
- the finite-volume E/H2 consumer constants and the six-leaf consumer cut-set;
- the strong-coupling single-plaquette expansion to order `beta^5`, the unit-cube amplitude and variance errata;
- the exact two-sided class extremum for the tuned-box transfer trace;
- exact finite testbeds and O4c leaf constants in the supporting literature.

All transcendental comparisons use strict rational interval enclosures, never floating point. The checker reads no files, uses no network, and is deterministic.

## Certified results

### 1. Cutoff-scaling constants

With `c = 1/8192`, exact and interval checks certify:

- `2c - 1/4097 = 1/16781312 > 0`;
- `delta = e^c - 1 ∈ (1.2207776338377107e-4, 1.2207776338377109e-4)`;
- `a_* = log(1/delta) ∈ (9.01085231150, 9.01085231151)`;
- `eps_c = log(1+delta^2) ∈ (1.4902980e-8, 1.4902981e-8)`;
- with `g(u) = 2u - log(1+(e^u-1)^2)`, the exact identity `g'(u) = 2(2-e^u)/(1+(e^u-1)^2)` holds, `g` increases on `[0, ln 2]`, `g'(1) ∈ (-0.3634576608, -0.3634576606)`, and `x_M = g^{-1}(1/4097) ∈ (1.220479662138e-4, 1.220479662139e-4)` with `1/8192 - x_M ≈ 2.23463e-8`.

### 2. E/H2 consumer constants and cut sets

- `D_* = 2/137`, `C_* = 1708/25`, `q_max = C_* D_* = 3416/3425`;
- `delta_10^max = (25/1708)(3416/3425)^1024 = 9.89266264832659e-4`, `delta_11^max = 6.686121378e-5`, `delta_12^max = 3.054192248e-7`, with exact ordering `delta_11^max < 1/8192 < 1/4097 < delta_10^max < 13/5000`;
- for `Phi_*(x) = 2 Σ_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`, `Phi_*(13/5000) ∈ (0.0133898425, 0.0133898426)`, and `Phi_*(13/5000) < 0.014300116441 < 2/137`; the second number is a certified rational upper bound, not the value of `Phi_*`;
- the positive root `x_*^E` of `Phi_*(x) = 2/137` lies in `(0.002711571818314, 0.002711571818315)`, with `s_* = e^{x_*^E} - 1 ∈ (0.0027152514542, 0.0027152514544)` and `log(3425/3416) ∈ (0.0026311957, 0.0026311958)`;
- the finite-`n` H2 rate `m(n) = varpi / (e^2 (2+1/n)^4 ell)` satisfies `16/625 ≤ 1/q_n < 1/16` for `n ≥ 2`, equality at `n = 2`, and `(16/625)(625/256) = 1/16`;
- the six-leaf consumer input set yields exactly **2** inclusion-minimal sufficient routes and **5** inclusion-minimal cut sets (`{existence}`, `{OS-Wightman}`, `{E,H2}`, `{E,Def44}`, `{E,AC}`); the six-leaf set is a sufficient cut set but **not** inclusion-minimal.

### 3. Two-state rational transfer families

For the trivial-limit family `p_N = 2(N-1)/(N(2N+1))`, `q_N = 2/(N(2N+1))`, `pi_N = (1/N, 1-1/N)` and the companion family `p_N = q_N = 1/(2N+1)`, exact checks for `N = 2..80` confirm positivity, detailed balance, eigenvalues `1` and `r_N = (2N-1)/(2N+1)`, `1 < Delta_N = N log((2N+1)/(2N-1)) ≤ 2N/(2N-1)`, and strict monotonicity `Delta_{N+1} < Delta_N`. At `N = 100`, `r_100^100 = 0.3678763755`, `Delta_100 = 1.0000083335`, trivial `C_100(100) = 0.003641976`, nontrivial `C_100(100) = 0.091969094`. The one-box trace bound gives `r_N^{10N} < e^{-10} < 4.54e-5 < delta` and `log(1+e^{-10}) < c`. The exact one-step Poincare identity is verified on a rational symmetric three-state chain and the two-state family, and an adversarial search over `N = 2..4000` finds no violation. The sharp squeeze `1 + 1/(12N^2) < Delta_N < 1 + 1/(12N^2-3)` is verified for `N = 2..200`.

### 4. Strong-coupling finite-lattice series and cube amplitude

Exact truncated power-series division for `t_j(beta) = (2j+1) I_{2j+1}(beta)/I_1(beta)` gives

- `t_{1/2} = beta/2 - beta^3/48 + beta^5/768 - ...`;
- `⟨chi_{1/2}⟩ = t_{1/2} + (1/4) t_{1/2}^5 = beta/2 - beta^3/48 + 7 beta^5/768 + ...`;
- `⟨W⟩ = t_{1/2}/2 + t_{1/2}^5/8 = beta/4 - beta^3/96 + 7 beta^5/1536 + ...` (the abbreviated form `t_{1/2}/2 + beta^5/256` is consistent only when `t_{1/2}/2` is left unexpanded).

The earlier variance coefficient `-beta^6/128` is withdrawn; the corrected coefficients are `-beta^6/256` for `chi_{1/2}` and `-beta^6/1024` for the half-trace `W`, a factor-2/factor-4 convention mismatch. The unit-cube amplitude is `2^{8-12} = 1/16`; four unit cubes contain a fixed plaquette, giving coefficient `4(1/16) = 1/4` of `t_{1/2}^5`.

### 5. Exact two-sided class extremum

From the Bessel ratios `r_n = I_{n+1}(1)/I_1(1)` and `S_T = Σ_n (2n+1)^2 r_n^T`, certified enclosures give `r_1 = 0.24019372`, `r_2 = 0.0392251`, `r_3 = 0.0048431`; `S_1 = 4.423925318`, `S_2 = 1.558870650`, `S_3 = 1.126231900185`; `A_T = e^{-6T}(S_T^3 - 1) = 0.2121344671, 1.7131150406e-5, 6.5262080586e-9` for `T = 1, 2, 3`. Thus `A_2 < 0.141 delta`, `A_3 < 6e-5 delta`, while the invariant low-sector lower exponent satisfies `e^{-6} Q_1 = 2.81592899e-3 > delta` (ratio about 23.07), with `log(1+A_2)/c = 0.140337`. Exact attainment of the class minimum at `K_* = mI + (M-m)P_0` is verified for `T = 1, 2, 3` and non-diagonal Loewner bounds are tested. This is a statement about the relaxed two-sided operator class only, not about actual Wilson transfer traces.

### 6. Cross-audit of supporting computations

- A three-state reversible rational family with uniform stationary distribution, eigenvalues `1`, `1 - 3/(4N)` and `1/2 - 1/(4N)`: on its odd invariant sector the one-step Poincare inequality with `c = 1` holds for every `N ≥ 2`, while on the full algebra it fails and the rescaled gap tends to `3/4 < 1`. Exact checks for `N = 2..60` confirm the separation and the bound `Delta_full ≤ 111/136 < 1`.
- A separate three-state family with `pi_N = ((N^2-1)/(2N^2), (N^2-1)/(2N^2), 1/N^2)` and spectrum `{1, 1 - m/N, 1 - 1/N^2}`: strict positivity of all entries holds iff `1/N^3 < m < 2N - 1/N^3` (and the spectral radius of a stochastic matrix additionally requires `m ≤ 2N`). The unrestricted wording "for every rational `m > 0` and each `N ≥ 2`" is false: for `m = 1/100, N = 2` one entry is `-23/800 < 0`, and for `m = 10, N = 2` a diagonal entry is `-49/32 < 0`. For every fixed `m > 0` and all sufficiently large `N` the family is valid; its eigenvalues, detailed balance and the limit correlation `((f_1-f_2)^2/4) e^{-m tau}` (with vanishing hidden-mode weight) are confirmed.
- O4c leaf constants: `c_G = 11/(3 pi^2)`, `c_* = 17/(3 pi^4)`, `B_L/A_L = 17/(11 pi^2)`, `B_L(13) = 0.149213105998`, `B_L(3) = 0.063910560808`, the `(UCA)` defect `256 log(101/100) = 2.547284698411 > 2/137`, the monomial count `463` versus the erroneous `437`, the Racah `6j` values `{1/2 1/2 1; 1/2 1/2 1} = +1/6` and `{1/2 1/2 1; 1/2 3/2 1} = -1/3`, and an exact three-state rational transfer testbed with spectrum `{1, r_N, r_N^2}`.
- Finite-statement counterexamples: two four-atom distributions on `{0,1,2,3}` with identical first two moments `(1, 7/3)` but third moments `6` and `25/4`; variables `X_k = ±k` with probability `1/(2k^2)` having `E[X_k^2] = 1` but `E[X_k^4] = k^2 → ∞`; and `D_N(ℓ) = |N-ℓ|` separating `∀N ∃ℓ` from `∃ℓ ∀N ≥ K`.

## Errata and admissibility dispositions

- **Not an erratum (rational bound vs exact value):** `Phi_*(13/5000) = 0.01338984253468...`; the fraction `4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441...` is a valid rational upper bound `< 2/137`, not the value of `Phi_*`. The equivalence using `x_0 = 13/5000` is unaffected.
- **Confirmed erratum:** the strong-coupling variance coefficient `-beta^6/128` is withdrawn; use `-beta^6/256` (`chi_{1/2}`) and `-beta^6/1024` (`W`).
- **Confirmed wording/label items:** the six-leaf consumer set is complete/sufficient but not inclusion-minimal (2 routes, 5 minimal cut sets); the cutoff-scaling hypothesis `(E-OS)_sub` must not absorb nontriviality, which is a separate `(NT)` clause; the finite-volume `E` equivalence is conditional on quoted Smith/v4 inputs, not unconditional; `x_M` and the root `x_*^E` are distinct thresholds; the formal `(E-OS)_sub` clauses need all-`n` convergence, uniform moment bounds and cyclicity (`(E-OS)_sub^+`).
- **New quantifier repair for the three-state family:** replace "every rational `m > 0` and each `N ≥ 2`" by `1/N^3 < m < 2N - 1/N^3` (or each fixed `m > 0` and all sufficiently large `N`).

## Scope

Everything certified here is exact finite arithmetic, finite-state/finite-distribution model computation, or line-locked source and quantifier auditing. **No actual 4D SU(2) Wilson existence, UV-OS, O4c, OS/Wightman reconstruction, continuum mass-gap or Clay statement is proved or refuted.** Those targets remain open; no finite, model-class, abstract or conditional result is presented as an actual Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
