# Consumer Bridge Card: the Two-Loop Coupling-Flow Target in the Actual SU(2) Wilson Proof Chain

**Scope:** finite consumer-graph logic, exact rational constants, and conditional implication cards for the actual 4D SU(2) Wilson measure. **No actual 4D SU(2) Wilson existence, mass gap, block-averaging bound, UV-OS or Clay theorem is proved or refuted here; every analytic leaf is open.**

## Summary

The target "literal L10 two-loop asymptotic-freedom flow, or a rigorous replacement delivering continuum tuning and nontriviality with explicit constants" is not a node on the shortest actual-Wilson proof chain. Our bridge card places its ingredients in exactly one place of the accepted unified consumer DAG: the five-leaf O4/pinning alternative route `{O4a, O4bplus, O4c, UNIF_C2, V4_P}` to the one-sided seed `E^+`. A proof of the flow/order-`g^4`/uniform-`c2` half still needs the independent IR one-box input `V4_P` to produce Smith `E`; without it, no mass gap follows. The flow target has no edge to `(H2)/(H1)/BP_loc` and lies off the shortest 11-leaf Wightman/Clay frontier.

## 1. The three statements hidden under "literal L10" (all open for actual Wilson)

- **Fixed-coordinate two-loop increment `(E1)`:** for every admitted history, step, depth, torus, the infinite-volume increment satisfies `β^B_{j+1} = A_L + B_L/u_j + r_{j+1}`, `|r_{j+1}| ≤ C_* u_j^{-2}(1+log u_j)^M`, with `A_L = c_G log L`, `B_L = c_* log L`, `c_G = 8β0 = 11/(3π²)`, `c_* = 32β1 = 17/(3π⁴)`. Smith's `O(u^{-1}(1+½log u)^{20})` bound is strictly weaker and cannot extract or exclude `c_*`.
- **Normal-form tail tube `(L10-NF)`/`(ME)`:** `β^B_{j+1} = A_L + [B_eff + ℓ(δ_j)]/u_j + r_j` with `|r_j| ≤ C_r u_j^{-2}(1+log u_j)^{M_r}`, a contractive tail map `δ_{j+1} = F(δ_j) + Ψ_j(δ_j)` with `Lip(F) = ρ < 1` and `||Ψ_j|| ≤ C_ψ u_j^{-1}(1+log u_j)^{M_ψ}`, tube closure, step-size margin, and a coefficient condition `B_eff ≤ B_L` (upper containment) or `B_eff = B_L` (two-sided).
- **Forward invariant region `(L10-B)` and Smith exact shooting `(L10-C)`:** `(L10-B)` is proved conditionally from `(L10-NF)` by an explicit barrier/Fatou argument (forward induction, no shooting); `(L10-C)` (Smith Thm 4.8(i)-(iv)) is proved conditionally on Balaban `(B1)-(B3)` plus the one-loop chain and does not require `(E1)`.

Exact missing estimates: `(E1)` statement lock `b_j = A_L`; `(O4a)` finite-torus holomorphic setup (conditional on Smith `(B1),(B3)(a),(b)`, Lemma 4.13); `(O4b+)` order-`g^4` real-square expansion with bidisc bound, `a=6` (conditional on complexified `(B3)(b)` readings `(A1)-(A3)`); `(O4c)` infinite-volume order-`g^2` kernel with exponential decay and torus comparison (conditional on `(LOC2)`, which is a proof sketch with gaps from `(B1),(B2),(B5)`); history-uniform tail realization `(E3b)`; and the coefficient identity `c_2^* = c_* log L` or upper bound `c_2 ≤ B_L`, including control of `q=0` linear tail feedback (a finite-dimensional counterexample shows `(O4a-c)` alone cannot imply any uniform coefficient; finite jets at the Wilson point cannot decide `B_eff`).

## 2. Exact rational constants

- `c_G = 8β0 = 11/(3π²) = 0.371511006688…`, `c_* = 32β1 = 17/(3π⁴) = 0.058173899443…`, `γ2 = c_*/(c_G²) = 51/121 = 0.421487603305…`, `c_*/c_G = c_G γ2 = 17/(11π²)`.
- `A_L(L=3) = 0.408146557323…`, `B_L(L=3) = 0.063910560808…`; `A_L(L=13) = 0.952906917895…`, `B_L(L=13) = 0.149213105998…`.
- Note (display erratum in an earlier research note): `c_*/c_G` is `17/(11π²)`, not `17/(22π²)`; numeric cards are correct.
- Exponent bookkeeping `M = 4a + 8`: `a = 6` gives `M = 32` (crude, not optimal; `M = 20` would require `a = 3`, unproved).

## 3. Seeding Smith `E` and the mass gap

For the one-sided seed `E^+`: there exist admissible `ℓ0` and `K` with `D_N(h;ℓ0) = 16 log Z_N(ℓ0) − log Z_N(2ℓ0) ≤ 2/137` for all `N ≥ K`. The O4 pinning route proves `E^+` only from `(E1)` with `B_eff ≤ B_L` (or `(F1)+(F2)` supplied by `O4a + O4bplus + O4c + UNIF_C2`) **and** the independent v4 one-box pressure input `V4_P`. With `OS_BASE = {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`, the shortest gap chain is `OS_BASE + e`, `e ∈ {E_HYP, E_SEED, CB0, CB1, UPT}` (6 leaves, 4 tied for strict `GAP_SEED`; `E_HYP` is the exact spectral-gap-equivalent node, `E_SEED` carries the quantitative rate).

Gap constants: `C* = 1708/25`, `q* = 3416/3425`, `1−q* = 9/3425`, `310547/33032192 < 2/137`; printed gap `Δ ≥ ℓ0^{-1} log(3425/3416) = 0.002631195787865…/ℓ0`; preferred exact-envelope gap `Δ > 363/(50000 ℓ0) = 0.00726/ℓ0` (`C_exp = 68.004180688439…`, `q_exp = 0.992761761875…`); dyadic repair `δ_11^max < 1/8192 < δ_10^max`.

## 4. `(H2)/(H1)/BP_loc`: no edge to the flow target

- `(H1)`: coarsest-scale block averaging on all tori; open outside the quoted restricted diagonal range.
- `(H2)_diag`: split inequality on the dyadic tower with uniform `C_A < ∞` and product `Γ < ∞`, quantified over all intermediate non-Wilson laws; open.
- `BP_loc(n, ϖ)`: local spectral gap of the cube-resampling chain, `||K^t f − μ(f)||_2 ≤ (1−ε)^t ||f − μ(f)||_2` with `ε = ϖ n^4 / L^4`; it is the sufficient hypothesis (`BP ⇒ BP⁰ ⇒ BP_loc`); averaged `BP` fails in charged sectors on small tori at weak coupling.
- `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 leaves, 4 cuts); `BP_LOC = {H1, H2_DIAG}`. Constant `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2` (equality iff `C_A ≤ 2`, `Γ = 1`); improved gap `m*_imp = ϖ/(16 e² ℓ) ≤ 1/(32 e² ℓ) = 0.0042292276…/ℓ` (requires a separate `n_k → ∞` hypothesis); older constant `m* = 16ϖ/(625 e² ℓ) ≤ 8/(625 e² ℓ) = 0.0017322916…/ℓ`; ratio `625/256`.

The flow/O4/pinning leaves are not ancestors of any Wall-II target, and Wall-II leaves derive none of `E_PLUS, E_HYP, OS_BASE, WIGHTMAN_ALL, CLAY_SU2`. The order-`g²` kernel `(O4c)` must not be confused with the block-averaging split inequality `(H2)_diag`.

## 5. UV-OS and the shortest Wightman/Clay chain

Containment for UV transfer is already supplied conditionally by Smith's exact shooting (no literal L10 needed). UV transfer needs the Remark 4.7 reading `R47` and `β_B ∈ (0, 1/7]`; the rest of OS existence needs `B5_READING, B6_READING, SMITH_5-11`, the `(B4)/(B5)/(B6)` readings, `I1` (OPE only), `I2` (stress tensor/Ward), `E_HYP` and frames, plus the sharp-time split (`CONTACT_EXT` for the contact target; `SHARP_TIME_OP` for the literal operator target, obstructed for the literal dimension-4 operator reading).

Canonical unified frontier: `CLAY_SU2 = WIGHTMAN_ALL` has 7 minimal bundles of sizes `[11, 11, 11, 11, 11, 13, 15]` and 25 minimal cuts (10 singleton cuts `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` plus 15 size-7 cuts). The five tied shortest bundles are `OS5 + {I2, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME} + e`, `e ∈ {E_HYP, E_SEED, CB0, CB1, UPT}`. Under the standard distributional reading (no sharp-time contact), `WIGHTMAN_STD = E1_FRAME` gives `[10×5, 12, 14]` and 24 cuts; contact adds `CONTACT_EXT`; literal operator adds `SHARP_TIME_OP` `[12×5, 14, 16]`, 26 cuts. The O4/L10 bundle is the unique size-15 bundle `OS5 + {I2, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME} + {O4a, O4bplus, O4c, UNIF_C2, V4_P}`; `CLAY_ALL_G` adds `ALL_G_LIFT` (shortest 12 under the literal reading).

## 6. What would change (conditional graph consequence only)

A complete actual-Wilson proof of `(E1)` with `B_eff ≤ B_L` would retire `O4a, O4bplus, O4c, UNIF_C2`, reducing the O4 route to `{V4_P}` and shrinking the O4 `CLAY_SU2` bundle from 15 to 11 leaves. If `V4_P` were also proved, `E_HYP` would lose open-leaf status and the shortest Wightman/Clay bundles would drop by one leaf. Neither is proved; no secondary-tier claim is made.

## 7. Verification

A pure-standard-library Python check reproduces all 16 consumer-DAG target tables (bundles and minimal cuts), the 45-leaf deletion sweep, the T2-hook reachability and Wall-separation non-edges, the O4-only variant, four corruption controls, and the exact rational constant identities/log brackets. All claims are finite graph algebra and exact arithmetic; the analytic leaves stay open.

**Primary sources credited:** L10 status/literal/two-loop/remainder/region/pinning/a candidate result conversion audits; O4b lemma and O4a/O4c/c2 identification proof; UV-OS and existence-chain audits; unified consumer-DAG reconciliation and scope-enforced consumer contract (Wave 52); S-07R consumer card (Wave 53); the breakthrough log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
