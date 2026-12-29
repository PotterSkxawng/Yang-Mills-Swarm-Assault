# Consumer Theorem Cards and Scope Errata for the One-Sided Wilson Defect Seed (`E_WILSON = E^+`)

## Summary

The shortest-chain `E_WILSON` leaf is Smith's one-sided finite-box free-energy defect seed `E^+`, not the tuned-box transfer-trace criterion `X_T <= 1/8192`, not the two-sided campaign target `E^{±}`, and not the terminal clustering hypothesis `E_HYP`. This note gives consumer-ready theorem cards, a line-locked scope/erratum register, and a 43-entry missing-hypothesis register, all enforced by deterministic exact rational and interval checks (115 checks, 0 failures). Every actual 4D SU(2) Wilson input remains **OPEN**; no actual-Wilson theorem or counterexample is claimed.

## 1. Exact statement

Fixed data: compact simple `G` (actual target `SU(2)`), faithful unitary representation `ρ` (actual target fundamental), odd block factor `L >= 13`, `h >= h_F >= h_1`, odd cube side `M_B`, exact-shooting coupling `β_N(h)`, lattice spacing `a_N = L^{-N}`. A side `S` is admissible when `S ∈ 2 M_B ℕ`.

The defect is `D_N(h;S) := 16 log Z_N(S) − log Z_N(2S)`, where `Z_N(S)` is the no-source Wilson partition function on the four-dimensional periodic lattice of spacing `a_N` and period `S` in all four directions.

**`E_WILSON = E^+`.** There exist an admissible `ℓ_0 ∈ 2 M_B ℕ` and an integer `K >= 1` such that `D_N(h;ℓ_0) <= 2/137` for every `N >= K`.

Quantifiers and uniformity: `G, ρ, L, h, M_B` are fixed. `ℓ_0`, `K`, and the gap rate `m_{ℓ_0}` may depend on the fixed data and dictionary constants, but are independent of `N` and the box sides `ℓ_N`. No uniformity in `G`, `h`, or over dictionaries is claimed. The seed is dictionary-free. The bound holds for all `N >= K`, not a subsequence. For continuum consequences the refining family must have `ℓ_N = 2^{j_N} ℓ_0` with integer `j_N >= 1` for large `N` and `N 2^{-j_N} → 0` (for example `j_N = N^2`). Smith's Remark 10.77 explicitly states that the paper does not prove this seed.

## 2. Distinct nodes and exact relations

- **`E^{±}` (two-sided target):** the same with `|D_N(h;ℓ_0)| <= 2/137`. Then `E^{±} ⇒ E^+`, but `E^+` does not imply `E^{±}`. Abstract witness: `log Z_r(S) ≡ −1/15` gives `F = 0`, `G = −1/15`, `ρ = 0`, and `D_r = 15G = −1`, so `D_r <= 2/137` satisfies `E^+` with `K = 1` at every box, while `|D_r| = 1 > 2/137` fails `E^{±}`. This witness is in the abstract positive canonical class, not in reflection-positive Wilson theory.
- **`E_HYP` (terminal clustering, Hypothesis 10.16):** exactly equivalent to `Δ_⊥ > 0` and to the spectral gap (Theorem 10.18, conditional on the existence half). `E^+ ⇒ E_HYP` one-way (Proposition 10.76); no converse is proved. The exact Wightman/E1/existence frontier consumes `E_HYP`, not the finite-box seed `E_WILSON`; `E_WILSON` is a stronger sufficient seed.
- **`D_∞ < 2/137`:** sufficient, not necessary. `E^+` implies `D_∞ <= 2/137`. At the boundary `D_∞ = 2/137` both outcomes occur in abstract positive canonical families: `D_N = (2/137)(1 − 1/(N+1))` satisfies `E^+` with `0 < D_N < 2/137` for every `N` and has `D_∞ = 2/137`; `D_N = 2/137 + 1/(N+1)` fails `E^+` and has the same limit. Both are realized by bounded positive families `G_N ≡ D_N/15` with `F = 0` and `Z > 0`.
- **Actual-Wilson positivity and domain:** reflection positivity plus purity give `D_N >= 0` always for actual Wilson, so `q := C_* sup_{N>=K} D_N >= 0`. The mass-gap formula `m_{ℓ_0} = ℓ_0^{-1} log(1/q)` is asserted only for `0 < q < 1`. The case `q = 0` (`D_N = 0` for all `N >= K`, purity 1) is the degenerate rank-one case, not a positive-gap failure. The abstract witness `D ≡ −1` has `q = −1708/25 < 0` and lies outside reflection-positive Wilson.
- **Tuned-box transfer criterion `X_T <= 1/8192`:** a separate sufficient analytic route to the defect seed, not `E_WILSON` itself. For example `X <= c` implies `D <= Φ_*(c) = 2.79425235×10^{-5} < 2/137`, and the linear MAC(2) bridge is `X <= 1/35072 ⇒ D(2S) <= 512X <= 2/137`. Actual-Wilson fixed-slice ceilings `X_T > c` do not refute `E^+`.

## 3. Consumer theorem cards

### Card MG - `E^+` to fixed-box/continuum mass-gap floor (PROVED-CONDITIONAL)

Hypotheses: `E^+` at admissible `ℓ_0`, `K`; `0 < q < 1` (with `D_N >= 0` automatic for actual Wilson; the `q = 0` rank-one case handled separately); dyadic sides `ℓ_N = 2^{j_N}ℓ_0`, `N 2^{-j_N} → 0`; the Smith existence half for `H`, `Ω`, translations, and Hamiltonian; full Wightman/all-field conclusions additionally require `I2`, frame inputs, and `SHARP_TIME` (`I1` feeds only the OPE).

Conclusions with printed `C_* = 1708/25`: `q <= 3416/3425 < 1`, `1 − q >= 9/3425`, and `m_{ℓ_0} >= ℓ_0^{-1} log(3425/3416) > 0.00263119578/ℓ_0`; excited trace `ϑ <= (50/1708) q^{2^{j-1}}`.

Conclusions with the exact-envelope constant `C_exp(2/137)`, certified by outward interval arithmetic in `(680041/10000, 6800419/100000)` (central value `68.004180688439...`): `q_exp = (2/137) C_exp < 1` (central `0.992761761875...`), and `m_{ℓ_0} >= ℓ_0^{-1} log(1/q_exp) > 363/(50000 ℓ_0) = 0.00726/ℓ_0`. This improves the clean constant `93/20000` by the exact factor `242/155`, with excited trace `ϑ <= (2/C_exp) q^{2^{j-1}}`. The recursion gives `δ_{j+1} <= C δ_j^2` and `0 < δ_j <= C^{-1} q^{2^j}`. Consequently `ker H = CΩ`, `Δ_⊥ >= m_{ℓ_0}`, and Hypothesis 10.16 holds at every rate `<= Δ_⊥`.

The rounded-rational-majorant optimum `C_opt = 68.182209174104...` (bracket `(681822091741/10^10, 681822091742/10^10)`) is optimal only inside Smith's rounded majorant envelope; the exact-envelope constant governs new work. The fallback `C_new = 426149/6250 = 68.18384` remains valid and gives the weaker clean gap bound `> 23/(5000 ℓ_0)`. Missing: `E^+` itself, the existence half and named leaves, and the Wightman enrichments. No unconditional actual-Wilson mass gap follows.

### Card TUNED-BOX-SCOPE - bridges and class-extremum scope

- Exact constants: `c = 1/8192`; `Φ_*(c) = 2.79425235232×10^{-5} < 2/137`; `512/35072 = 2/137`; `1/35072 < c < x0 = 13/5000`; `Φ_*(x_*) = 2/137` with `271157/10^8 < x_* < 271158/10^8` (central `2.711571818314235×10^{-3}`); `σ_W1 = e^{x_* − 1} = 2.715251454291×10^{-3}`; `Φ_*(13/5000) <= 4510755686051960411795948830/315434892055266535668205698961 < 2/137` (a rational upper-bound certificate; direct interval evaluation is about `0.01338984`); `δ_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483×10^{-4} > 1/8192 > δ_11^max = 6.6861213784×10^{-5}` (the dyadic repair for printed `C_*` is at level `j = 11`).
- Over the relaxed two-sided class `mI <= K <= MI` with spectrum of `D`, the exact class infimum of `X_T` is `log(1 + e^{-2βPT} Σ_{i>=1} (d_i/d_0)^T)`, attained at `K_* = mI + (M − m)P_0`. At `β = 1, L = 1` this class infimum is below `c` for `T = 2, 3`. This kills only the class-only lower-bound route to the tuned-box obstruction ceiling `X_T > c`. It does not refute `X_T <= c` and makes no statement about actual-Wilson `X_T` or about `E_WILSON`.
- The quoted `S_T = Σ (2n+1)^2 r_n^T` table is an overcount erratum. The single-link Peter-Weyl block is `End(V_{n/2})` of dimension `(n+1)^2`; gauge-invariant multiplicity is at most `∏(n_i+1)` with low-sector values `1, 3, 6, 5`. Since `2n+1 >= n+1`, the old expression is conservative: the `T >= 2` class no-go survives, with corrected `T = 2` class exponent about `0.0204 δ` instead of the reported `0.1403 δ`. Do not quote those old `S_T/A_T/Q_T` numbers as certified.
- Actual-Wilson fixed-slice ceilings `X_T > c` (for example parity-sector compression at fixed `(1,1,1)`, `β = 1` for `T = 3..7`) concern a single fixed slice and do not refute `E^+`.

### Card H2-H1-BPLOC - the distinct `(H2)/H1/BP_loc` branch (PROVED-CONDITIONAL on quoted One-Cube implication)

Constants: `ϖ = min(1/2, 1/C_A)/Γ <= 1/2` (equality iff `C_A <= 2` and `Γ = 1`); `m_*^{imp} = ϖ/(16 e^2 ℓ) <= 1/(32 e^2 ℓ) ≈ 0.0042292276/ℓ`; the older `m_* = 16ϖ/(625 e^2 ℓ) <= 8/(625 e^2 ℓ) ≈ 0.0017322916/ℓ`; ratio `m_*^{imp}/m_* = 625/256 = 2.44140625`, and `(625/256)(16/625) = 1/16`.

Frontiers: `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 open leaves); the 3-leaf form drops `H1` only inside the quoted Corollary 166 tower range (`k >= 12`, `0 <= β_k <= k+2`, `2n0+4 <= L_{0,k} <= exp(2^k/(17k))`, `ϖ_0 = 1/2`). `GAP_TARGET` has 30 minimal cuts with `H1` open and 18 only conditional on that range. `BRIDGE_H2` has 11 open leaves: `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`. No accepted edge exists from `E^+` to `(H2)_diag`/`BP_loc` or from `(H2)_diag` to `E^+`. Model-class separators only: closed-flat pure-link law has `(H2)` and `BP_loc` yet `D = 45 log 2 > 30 > 2/137`; a reflection-positive two-sector model has `D = 15 log 2` in `(10.39, 10.40)`; inert multiplicity gives `D = 15 log M − 14 + o(1)` with exact budget `15·(128/137) − 14 = 2/137` and `exp(128/137) ∈ (5/2, 3)`. These are not actual Wilson dynamics and do not refute actual Wilson `E^+` or `(H2)_diag`. Missing: `H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB`, plus all additional Wall-II route leaves (`BP_LOC_WILSON_TUNING, CUBE_D_ALPHA, N_U_RATIO_LOWER, GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, SC_W, FT_W`).

### Card SHORTEST-CHAIN - canonical proof-chain frontier (finite graph PROVED; targets PROVED-CONDITIONAL)

The canonical 41-node acyclic graph has 29 open leaves, 16 rules, 43 edges. Exact minimal bundles and cuts:

- `OS_BASE`: 1 bundle `[5] = {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`, 5 singleton cuts.
- `E_PLUS`: 6 inclusion-minimal proof sets of sizes `[1,1,1,1,3,5]`: `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN, REF_KP, L7_TAIL_TRUNC}`, `{O4a, O4bplus, O4c, UNIF_C2, V4_P}`; 15 cuts.
- `GAP_SEED`: 6 bundles of sizes `[6,6,6,6,8,10]`, 20 minimal cuts; shortest uses `OS_BASE + {E_SEED}` (or `CB0/CB1/UPT`), with gap floor `> 363/(50000 ℓ_0)`.
- `GAP_H2`: 1 bundle `[4]`, 4 singleton cuts. `BRIDGE_H2`: 1 bundle `[11]`, 11 cuts.
- `WIGHTMAN_SCALAR`: 7 bundles of sizes `[7,7,7,7,7,9,11]`, 21 cuts.
- `WIGHTMAN_ALL`: 7 bundles of sizes `[11,11,11,11,11,13,15]`, 25 cuts.
- `E_PLUS → E_HYP` is one-way; `I1` feeds only the OPE and is absent from scalar/all-field Wightman bundles.

Node identity: the exact Wightman/E1/existence frontier consumes `E_HYP`, not `E_WILSON`; `E_WILSON ⇒ E_HYP` one-way is a stronger sufficient seed. Convention hierarchy: the coarse repaired bundle `B_ex` has 8 leaves/8 cuts (7 if the printed Balaban package is accepted); the leaf-explicit statement-locked bundle has 11 leaves/11 singleton cuts (12 with the all-group lift `ALL_G_LIFT`); the C14 refinement of `I2` gives 14 leaves/14 cuts. All 29 canonical open leaves are **OPEN** (with `R47` at proof-sketch-with-gaps level); the printed Balaban package is imported printed input requiring citation patches, and `UV_FEAS_ETA` is constructible.

## 4. Scope and erratum register

1. **Tuned-box conflation:** the opening ledger's `E_WILSON` scope ("Wall-I defect bound and tuned-box transfer") and its kill test conflate the defect seed `E^+` with the tuned-box trace criterion `X_T <= 1/8192`. Correction: `E_WILSON = E^+`; the tuned-box criterion is a separate sufficient analytic route. The two-sided class extremum kills only the class-only lower-bound route to the tuned-box obstruction ceiling `X_T > c`; it does not refute `X_T <= c`, and fixed-slice ceilings `X_T > c` do not refute `E^+`. Printed `C_*` and exact-envelope `C_exp` must be labelled separately; the displayed equal-endpoint interval `(1.713115041e-5, 1.713115041e-5)` is a rounded enclosure display, not an open interval.
2. **`log(1/q)` domain:** consumer cards must state the gap formula only for `0 < q < 1`. Actual Wilson has `D_N >= 0`, so `q >= 0`; `q = 0` is the degenerate rank-one case. The abstract `D ≡ −1` witness has `q = −1708/25 < 0` and is outside reflection-positive Wilson.
3. **Boundary equivalence:** `D_∞ < 2/137` is sufficient, not necessary, for `E^+`; `E^+ ⇒ D_∞ <= 2/137`; at `D_∞ = 2/137` both outcomes occur in abstract positive canonical families (explicit sequences above).
4. **One-sided versus two-sided:** the source-faithful target is one-sided `E^+`; the campaign `E^{±}` is strictly stronger, and the abstract witness `log Z_r ≡ −1/15` satisfies `E^+` while failing `E^{±}`. Consumers must split the two nodes.
5. **Node identity and leaf-explicit count:** the exact Wightman/E1/existence frontier consumes `E_HYP`, not `E_WILSON`; `E_WILSON ⇒ E_HYP` one-way. The leaf-explicit bundle has 11 leaves/11 cuts (12 with the all-group lift), superseding coarse 8-leaf wording; the coarse 8/8 (7/7 with printed Balaban package accepted) is valid only under the coarse convention.
6. **`H1` open and cut counts:** `H1` along the tuning is not proved by the quoted Corollary 166 source, whose bound holds only on its stated tower range. The actual-Wilson `GAP_H2` bundle is `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `GAP_TARGET` has 30 minimal cuts with `H1` open and 18 only conditionally.
7. **Threshold notation collision:** `s_seed = 2/137` for the finite-box seed; `x_W1 = 2.711571818314235×10^{-3}`; `σ_W1 = e^{x_W1} − 1 = 2.715251454291×10^{-3}`; `s_opt_exp` is bracketed by `1469226812432777/10^17` and `1469226812432778/10^17`. Do not reuse one symbol for these distinct thresholds.
8. **Multiplicity overcount:** the quoted `S_T = Σ (2n+1)^2 r_n^T` overcounts. The single-link block dimension is `(n+1)^2`, gauge multiplicity at most `∏(n_i+1)`, low-sector values `1, 3, 6, 5`. Because `2n+1 >= n+1`, the `T >= 2` class no-go survives; the corrected `T = 2` class exponent is about `0.0204 δ` instead of `0.1403 δ`. Do not quote the old table values as certified.
9. **Coarse feasibility recipe and constant currency:** the coarse UV feasibility recipe `0 < γ^2 <= 15/(49D')` is incomplete for `E > 0`; it also requires `2E γ^2 <= 15/64` (witness `A = 1, E = 9, γ^2 = 10/637` passes `15/49` but gives `180/637 > 15/64`). The exact feasibility node `UV_FEAS_ETA` is unaffected. Quote `C_* = 68.32` as the printed baseline, `C_exp = 68.004180688439...` as the exact-envelope optimum, and `C_opt = 68.182209174104...` only as the rounded-majorant optimum.

## 5. Missing-hypothesis register

All 29 canonical open leaves are **OPEN** (`R47` at proof-sketch-with-gaps level): `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47; E_SEED, E_HYP, I2; H1, H2_DIAG, DEF44_DIAG, REG_Z_AC; FB, RB; SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME; CB0, CB1, UPT, CF_SN, REF_KP, L7_TAIL_TRUNC; O4a, O4bplus, O4c, UNIF_C2, V4_P`.

Additional entries: imported printed Balaban package (requires citation patches, not an analytic leaf); constructible `UV_FEAS_ETA` (not an open leaf); `I1` (OPE only); Wall-II route leaves `BP_LOC_WILSON_TUNING, CUBE_D_ALPHA, N_U_RATIO_LOWER, GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, SC_W, FT_W`; and `ALL_G_LIFT` for general compact simple groups. All are **OPEN** except the explicitly imported/constructible nodes.

## 6. Verification and labels

Deterministic checker (pure Python 3 standard library; exact `Fraction` and directed fixed-point interval arithmetic at scale `10^40`; no network; read-only source anchors) reports **115 PASS / 0 FAIL**, exit 0. It independently re-derives the constants `C_exp(2/137)` and `C_opt` brackets, `q_exp`, `-log q_exp > 363/50000`, the exact-envelope `s_opt_exp` bracket, `Φ_*(c)`, the `x_*` bracket, `Φ_*(13/5000)` rational certificate, the dyadic maxima `δ_10^max/δ_11^max`, the `e`-based H2 intervals, separator inequalities, abstract witnesses and boundary sequences; validates JSON card schema, scope labels, all 29 open leaves, and source anchors; and exercises corruption/negative controls (mutated sequence, shifted bounds, mislabelled card, fabricated anchor, multiplicity direction, positivity violation, public-hygiene scan).

Final labels: definitions, exact arithmetic, finite-graph facts, and the scope certificate are **PROVED**; consumer statements are **PROVED-CONDITIONAL** on the named open leaves; all nine entries in the erratum register are wording/scope/domain corrections with no load-bearing change. Actual 4D SU(2) Wilson `E_WILSON = E^+`, `E^{±}`, `E_HYP`, `(H2)_diag`, `H1`, `DEF44_DIAG`, `REG_Z_AC`, existence, continuum, Wightman fields, mass gap, and the Clay problem remain **OPEN**. No toy, finite-model, conditional, or adjacent-dimension result is presented as an actual-Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
