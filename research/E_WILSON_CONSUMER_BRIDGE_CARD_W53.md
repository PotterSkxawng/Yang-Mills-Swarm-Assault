# Consumer bridge from the one-sided Wilson defect seed to Smith `E`, the mass-gap floor, `(H2)/H1/BP_loc`, UV-OS and the shortest SU(2) Clay proof chain

**Scope and status.** This is a source-locked consumer/bridge card with exact rational and interval checks and finite proof-graph enumeration. Every actual four-dimensional SU(2) Wilson input remains **OPEN**: the one-sided defect seed `E^+`, actual-Wilson transfer-trace bounds at `T ≥ 2` and on the moving principal box, diagonal `(H2)`, all-tori `(H1)`, `BP_loc`, existence/UV-OS/Wightman reconstruction, continuum mass gap and the Clay target. No finite, fixed-slice, operator-algebra, model-class or conditional statement here is an actual-Wilson theorem.

## 1. Atom statement and quantifiers

```
E_WILSON := E^+ :  ∃ admissible ℓ0 ∈ 2 M_B ℕ, ∃ K ≥ 1, ∀ N ≥ K:
                        D_N(h; ℓ0) ≤ 2/137,      D_N(h; S) = 16 log Z_N(S) − log Z_N(2S).
```

- `Z_N(S)` is the periodic four-torus SU(2) Wilson partition function at spacing `a_N = L^{-N}`, physical side `S`, and exact-shooting bare coupling `β_N(h) → ∞`; `G = SU(2)` fundamental, odd block factor `L ≥ 13`, odd cube side `M_B`, terminal `h ≥ h_F ≥ h_1 ≥ e^{20}`.
- Quantifier order: `∃` admissible `ℓ0 ∈ 2 M_B ℕ`, `∃ K ≥ 1`, `∀ N ≥ K`; all `N` (not a subsequence); `ℓ0, K` independent of `N` and of the refining side `ℓ_N`. For spectral conclusions the refining sides are `ℓ_N = 2^{j_N} ℓ0`, `j_N ≥ 1`, `N 2^{-j_N} → 0`.
- One-sided vs two-sided: `E^{±}` (`|D_N| ≤ 2/137` eventually) is strictly stronger only in a non-reflection-positive abstract positive-partition class (constant `log Z ≡ −1/15` gives `D = −1 ≤ 2/137` and `|D| = 1 > 2/137`; threshold `15·(2/2055) = 2/137`). On actual Wilson, reflection positivity and purity give `D_N = Σ_i w_i (−log P_i) ≥ 0` with `w = (8,4,2,1)` and purity ratios `P_i = Tr A_i^2/(Tr A_i)^2 ∈ (0,1]`, so `E^+ ⇔ E^{±}` there and `E^+ ⇔ ∏ P_i^{w_i} ≥ e^{-2/137}`.
- `D_∞ < 2/137` is sufficient, not necessary (boundary `D_∞ = 2/137` undecided). One-cutoff split: `D_K ≤ 3/274` and `C_B(ℓ0,h) e^{-dK} ≤ 1/274` imply `D_N ≤ 2/137` for all `N ≥ K` since `3/274 + 1/274 = 2/137`.
- `E^+` is **not** the tuned-box trace criterion `X_T ≤ c = 1/8192` or `X_T > c`; it is equivalent to `(B_*(x))` for `0 < x ≤ x_*` only. In the consumer graphs below `E_WILSON` is never a rule head; `E^+ → E_HYP` (Smith Hypothesis 10.16) is one-way only.

## 2. Corrections applied to the class-extremum and tuned-box route

For `T_D = D^{1/2} K D^{1/2}` with `D_e = Σ_{n≥0} (n+1) c_n χ^{(n/2)}`, `c_n(β) = 2 I_{n+1}(β)/β`, `K = ∏_p ω(U_p) = e^{βP} e^{-β S_W}`, `P = 3L^3`, `m = e^{-βP}`, `M = e^{βP}`, define `X_T = log(Tr T_D^T / λ_max(T_D)^T)`.

**Relaxed class** `C = {K positive gauge-invariant: mI ≤ K ≤ MI}` with the exact spectrum of `D`:

- Exact minimum: `min_{K∈C} X_T = log(1 + e^{-2βPT} Σ_{i≥1}(d_i/d_0)^T)`, attained by `K_* = mI + (M−m)P_0`.
- Exact maximum: `max_{K∈C} X_T = log Φ_D(T)` with `Φ_D(T) = max_{L∈[m d_0, M d_0]} [N_D(L) + (M/L)^T Σ_{M d_i < L} d_i^T]`, `N_D(L) = #{i: M d_i ≥ L}`, attained by a `D`-diagonal admissible operator.

**Corrected SU(2) Peter-Weyl gauge-invariant class exponents at `β = 1`, `L = 1`.** The single-link block dimension on spin `j = n/2` is `(n+1)^2` (not `(2n+1)^2`); gauge-invariant multiplicities on the low sector `n_i ≤ 1` are `1, 3, 6, 5`. With `G_2` the exact gauge-invariant second-moment sum (`G_2 = 0.199898074115...`) and `G_3 = 0.042929690642...`:

| `T` | gauge class exponent | ratio to `δ = e^c − 1` | tight product upper | full-space upper | old full-space overcount |
|---:|---|---:|---|---|---|
| 2 | `e^{-12} G_2 = 1.228216216384e-6` | `0.0100609331` | `2.4902034455e-6` (`0.0203985015 δ`) | `5.7127925046e-6` (`0.0467963399 δ`) | `1.7131150406e-5` (`0.14032982 δ`, superseded) |
| 3 | `e^{-18} G_3 = 6.538183189e-10` | `5.3557528e-6` | - | `2.7033e-9` (`2.2144e-5 δ`) | `6.5262080586e-9` (`5.34594e-5 δ`, superseded) |

All corrected values are `< δ = 1.2207776338377108e-4 < c = 1/8192`. Hence the class infimum is `< c` at `β = 1, L = 1` for every `T ≥ 2`; the `T ≥ 2` no-go survives the multiplicity correction (the old numbers are conservative overcounts, non-load-bearing).

**Opposite class-only inequality `X_T ≤ c` fails.**

- `K = mI` gives `X_T = log(1 + G_T) ≥ log(1 + Q_T)` with `Q_T = 3 r_1^T + 6 r_1^{2T} + 5 r_1^{3T}`, `r_1 = I_2(1)/I_1(1) = 0.240193723870...`: `Q_1 = 1.136026834094`, `Q_2 = 0.194010137632`, `Q_3 = 0.042737995101`, `Q_7 = 1.38386239e-4 > δ`, so `log(1+Q_2) > 1452 c`, `log(1+Q_3) > 342 c`. At `T = 8` this witness crosses: `Q_8 = 3.3237176e-5`, `G_8 ≤ 3.323732759786e-5 = 0.272264 δ < δ`, so `K = mI` works only for `1 ≤ T ≤ 7`.
- `K_multi` (canonical T-uniform class witness): `K_multi = m d_0 D^{-1}` on every gauge-invariant eigenspace with `d(n)/d_0 ≥ e^{-6}` and `m` elsewhere. At `β = 1, L = 1` the eligible labels `(100)×3, (110)×6, (111)×5, (200)×3, (210)×12, (300)×3` (dimension 32) plus the vacuum give **33 tied top eigenvalues**, and every triple with some `n_i ≥ 4` is ineligible (`r_4 < e^{-6}`). Hence `K_multi ∈ C` and `X_T(K_multi) ≥ log 33 > c` for every `T ≥ 1`. This strictly sharpens the 15-state equalizing operator `K_eq` admissible since `r_1^3 = 0.013857502513 > e^{-6} = 0.002478752177` (`X_T(K_eq) ≥ log 15 > c`) and the 4-state witness (`log 4 > c`).
- On every spatial torus `L ≥ 2`, `β ≥ 1`, two winding-loop states have ratio `r_1(1)^L > e^{-6L^3}` (`r_1(1)e^6 ≥ 96.901064 > 1`), so `K_loop ∈ C` gives `X_T ≥ log 2 > c` for every `T ≥ 1`.

**Exact scope of the class-only kill.**

- Class-only `X_T > c` is dead at `β = 1, L = 1` for `T = 2` and `T = 3`; at one-site `L = 1`, `T ≥ 3` for every `β > 0`; at `L ≥ 2, T ≥ 3` for every `β > 0`; and on the moving principal box `(2T_N)^3 × T_N`, `T_N ≥ 2` (imported principal-box class no-go `L = 4, T = 2` and `T ≥ 3`).
- It is **not** dead everywhere at `T = 2`: on `L = 1, T = 2`, `β ∈ [1/30, 12/25]` the class-valid low-sector bound proves actual-Wilson `X_2 > c` (`β = 1/6`: lower exponent `5.78 δ > δ`). Certified class-infimum phase diagram at `L = 1, T = 2`: `> c` on `[3/32, 15/32]`, `< c` on `[9/16, 3/2]`, crossing bracket `(15/32, 9/16)`; at `L = 1, T = 3`: `< c` on `[3/32, 3/2]` and for all `β > 0`.
- Therefore class-only arguments decide neither `X_T > c` nor `X_T ≤ c` at `β = 1, L = 1, T ≥ 2`, nor on principal boxes in the stated ranges. This is a route-kill only; actual-Wilson `X_T` and `E_WILSON` remain OPEN.

**Fixed-slice actual-Wilson ceilings are not `E_WILSON`.** At fixed `(1,1,1)`, `β = 1`, `T = 1`, `X_1 > 0.699862173 = 5733.2709 c` (target-operator trace lower bound `12.643831475` and top eigenvalue upper bound `6.279606331`, margin above `e^c U_hi`). Parity-sector four-state compression gives `X_T ≥ log(1 + 3(α/U_hi)^T) > c` for `T = 1..7` (`α = 1.758811885305`, `U_hi = 6.279606331929`; ratios `522.9223c, 149.8583c, 42.2499c, 11.8555c, 3.3222c` for `T = 3..7`); at `T = 8` the method bound is `0.9306c < c` and actual `X_8` is OPEN (thresholds `U_crit ∈ (6.223432422402, 6.223432422403)`, `α_crit ∈ (1.774687262912, 1.774687262913)`). Fixed slice only; they neither prove nor refute `E^+` nor touch the moving principal box.

## 3. Consumer cards (conditional on open leaves)

### 3.1 Wall-I: `E_WILSON →` Smith `E →` mass-gap floor

Assume `E^+` at admissible `(ℓ0, K)`, the existence/Wightman Hamiltonian package, dyadic sides `ℓ_N = 2^{j_N} ℓ0` with `N 2^{-j_N} → 0`, and the quoted Smith chain (Lemma 10.75, Proposition 10.76, Hypothesis 10.16, Theorem 10.18). Then:

- Printed conservative constants: `C_* = 1708/25`, `q = C_* sup_{N≥K} D_N ≤ (1708/25)(2/137) = 3416/3425 < 1`, `1 − q = 9/3425`, `m_{ℓ0} = ℓ0^{-1} log(1/q) ≥ ℓ0^{-1} log(3425/3416) > 0.002631195787865.../ℓ0`, `ker H = ℂΩ`, `spec H ⊂ {0} ∪ [m, ∞)`, and excited trace `θ(2^{j−1}ℓ0/a_N) ≤ (50/1708) q^{2^{j−1}}`.
- Exact-envelope sharpening: `C_exp ∈ (680041/10000, 6800419/100000)` (central `68.004180688439417...`), `q_exp = (2/137)C_exp = 0.992761761875028...`, `−log q_exp = 0.007264561269... > 363/50000 = 0.00726`, hence `m_{ℓ0} > 363/(50000 ℓ0)` and `θ ≤ (2/C_exp) q_exp^{2^{j−1}}`. Certified self-consistent threshold `s_opt_exp = 0.014692268124327772... > 2/137`; `C_exp < C_opt_rat = 681822091741/10^10 < C_new = 426149/6250 < C_*`.
- Floor labels in strength order: `363/50000 (0.00726)` exact envelope `>` `93/20000 (0.00465)` C_opt route `>` `29/6250` `>` `23/5000` `>` `0.002631195787865` printed conservative. The printed `C_*` and the exact envelope `C_exp` are both valid and separately labelled.
- Domain caveat: `log(1/q)` is asserted for `0 < q < 1`; actual Wilson has `D_N ≥ 0`, `q ≥ 0`; the endpoint `q = 0` (rank-one purity) is not a gap failure.
- Minimal bundle `{E_WILSON}` (one cut).

### 3.2 Tuned-box route to `E^+` and absolute floor

Assume `(B_tun)` plus exact side/trajectory matching `M2_TRAJ` at fixed admissible `t_1 = R t_0`, `R = t_1/t_0 ≥ R_*`, and the quoted chain. Then `X(T_1) < x_R := u^{R/2}/64 ≤ x_*` (`u = 32/63`), `D(2T_1) ≤ Φ_*(X(T_1)) ≤ Φ_*(x_*) = 2/137`, hence `E^+` and the mass-gap floor above. Constants: `c = 1/8192`, `δ = e^c − 1 = 1.2207776338377108e-4`, `a_* = log(1/δ) = 9.010852311502...`, `Φ_*(c) = 2.7942523523224949e-5 < 2/137` (factor `> 500`), `x_* ∈ (271157/10^8, 271158/10^8)` (`0.002711571818314...`), tuned spacing `s_tun = e^{x_*} − 1 = 0.002715251454291...` (do not confuse with the frozen shorthand `s* = 2/137` for the defect seed), safe rational `x_0 = 13/5000` with `Φ_*(x_0) = 0.01338984253468... < 2/137` and rational upper bound `4510755686051960411795948830/315434892055266535668205698961 < 2/137`; `R_* ∈ (5.170781654175, 5.170792542572)`, `R = 26/5` works, `R = 5` fails; dyadic repair: `δ_10^max = 9.8926626483e-4 > c > δ_11^max = 6.6861213784e-5` (level 11 needed; level 9 also insufficient); `L = (1/2) log(63/32) = 0.338699411795903...`, absolute floor `Δ ≥ L/t_0`; finite-`R` floors `g(6) = 0.048222..., g(20) = 0.252686..., g(64) = 0.311823..., g(128) = 0.325261...`; direct fixed-side rate `6.261158339362721/ℓ0`; generic `E` worst case `0.002631195787865/ℓ0`. `X_T ≤ c` is not equivalent to `E_WILSON`; `(B_tun)`, `(FL_princ)`, `M2_TRAJ` remain OPEN.

### 3.3 Independent Wall-II branch: `(H2)/H1/BP_loc`

- **No cross-wall edge:** no implication `E_WILSON ⇒ (H2)_diag`, `BP_loc`, `SDPI`, coherence, fibre bound or `H1` is proved for actual Wilson, nor any converse. Overclaims (`E ⇒ (H2)_diag`, `E ⇒` gap via H2, `(R_p) ⇒ (H2)_diag`, `UPT ⇒ H2`) are rejected. The only forward cross-wall entry is the consumer-normalized bundle `{E_WILSON, SC_W, DEF44_LIMIT, REG_AC} → WALL_II_GAP`; the reverse-form `GAP_TARGET` bundle is `{H2_DIAG_IR, FT_W}`.
- `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 open leaves, 4 cuts); conditional on the quoted Cor. 166 tower range (`k ≥ 12`, `0 ≤ β_k ≤ k+2`, even `2n_0+4 ≤ L_{0,k} ≤ exp(2^k/(17k))`, `varpi_0 = 1/2`) it drops to `{H2_DIAG, DEF44_DIAG, REG_Z_AC}`; otherwise `H1` stays OPEN. `BRIDGE_H2` unique bundle `OS_BASE` (5) + `GAP_H2` (4) + `{FB, RB}` = 11 leaves, 11 cuts.
- Under `(H2)_diag(C_A, Γ)` + quoted `(H1)` + diagonal Def.-44 limit/nontriviality + uniform Z/AC regularity: `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Γ ≤ 1/2` (equality iff `C_A ≤ 2`, `Γ = 1`); `m_* = 16 varpi/(625 e^2 ℓ)`, `m_*^imp = varpi/(16 e^2 ℓ) ≤ 1/(32 e^2 ℓ) < 1/(236 ℓ)`, `m_*^imp/m_* = 625/256 = 2.44140625`, `(625/256)(16/625) = 1/16`.
- `BP_loc(n, varpi)` on `Λ_L = (Z/LZ)^4`: `‖K^t f − μ(f)‖_2 ≤ (1 − varpi n^4/L^4)^t ‖f − μ(f)‖_2` for all local real `f`, `t ≥ 0`; quoted Theorem 84(i)/(ii) and Cor. 65 transfer gap `≥ varpi/(e^2 q_n n) ≥ 16 varpi/(625 e^2 n)`. `m_*^imp` is not an actual-Wilson mass gap.

### 3.4 UV-OS and canonical 41-node graph

`BAL_FULL ← BAL_PRINT ∧ {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}`; `OS_BASE ← BAL_FULL ∧ R47 ∧ UV_FEAS_ETA`; `E_PLUS` has six minimal proof sets `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN, REF_KP, L7_TAIL_TRUNC}`, `{O4a, O4bplus, O4c, UNIF_C2, V4_P}`; `E_HYP ← E_PLUS` one-way (with `E_HYP` also an open leaf); `GAP_SEED ← OS_BASE ∧ E_PLUS`; `GAP_H2 ← {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; `BRIDGE_H2 ← OS_BASE ∧ GAP_H2 ∧ FB ∧ RB`; `E1_SCALAR ← OS_BASE ∧ E_HYP ∧ I2`; `WIGHTMAN_SCALAR ← E1_SCALAR`; `E1_FRAME ← OS_BASE ∧ E_HYP ∧ I2 ∧ SD_FRAME ∧ WARD_FRAME ∧ AN_FRAME`; `WIGHTMAN_ALL ← E1_FRAME ∧ SHARP_TIME`. `I1_OPE` is OPE-only and absent from scalar/all-field Wightman.

Certified frontiers (41 nodes = 29 open leaves + 2 bases + 10 derived; 16 rules; 43 support edges; acyclic):

| Target | Minimal bundles | Bundle sizes | Minimal cuts |
|---|---:|---|---:|
| `OS_BASE` | 1 | `[5]` | 5 singletons |
| `GAP_H2` | 1 | `[4]` | 4 singletons |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 (5 singleton + 15 E-supply of size 6) |
| `BRIDGE_H2` | 1 | `[11]` | 11 singletons |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 (6 singleton + 15 E-supply of size 7) |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 (10 singleton + 15 E-supply of size 7) |

`E_PLUS` proof-set sizes `[1,1,1,1,3,5]`; `E_HYP` 7 proof sets, 15 cuts all containing `E_HYP`; `GAP_H2` ancestry disjoint from `WIGHTMAN_ALL` ancestry; `BRIDGE_H2` ancestry exact; closure from the two bases (`BAL_PRINT`, constructible `UV_FEAS_ETA`) derives no consumer target. `UV_FEAS_ETA` is constructible: `β_B = 1/7`, `0 < γ^2 ≤ 15/(49D')`, `D' = 3A_L/2 + 2E`, and `2Eγ^2 ≤ 15/64`.

### 3.5 Shortest SU(2) Clay chain

Repaired graph (23 open leaves + constructible base `UV_FEAS` + 13 derived; acyclic):

- `OS_BASE ← BALABAN_B1_B3 ∧ R47 ∧ UV_FEAS`; `E1_SCALAR ← OS_BASE ∧ I2_STRESS ∧ E_WILSON`; `E1_FRAME ← E1_SCALAR ∧ SD_FRAME ∧ WARD_FRAME ∧ AN_FRAME`; `WIGHTMAN_ALL ← E1_FRAME ∧ SHARP_TIME`; `EXIST_AXIOMATIC_SU2 ← WIGHTMAN_ALL`; `WALL_I_GAP ← E_WILSON`; `WALL_II_GAP` has six AND rules; `GAP_TARGET ← {E_WILSON} | WALL_II_GAP | {H2_DIAG_IR, FT_W}`; `CLAY_SU2 ← EXIST_AXIOMATIC_SU2 ∧ GAP_TARGET`; `CLAY_ALL_G ← CLAY_SU2 ∧ ALL_G_LIFT`.
- `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` is the unique `EXIST_AXIOMATIC_SU2`/`WIGHTMAN_ALL` bundle (size 8, deletion-minimal, 8 singleton cuts).
- `CLAY_SU2`: unique bundle `B_ex`, size 8, 8 cuts (7/7 if the printed Balaban package is accepted). `CLAY_ALL_G`: unique bundle `B_ex ∪ {ALL_G_LIFT}`, size 9, 9 cuts (8/8 printed-accepted).
- `GAP_TARGET`: 7 bundles sizes `[1,2,3,3,3,4,5]`, 18 minimal cuts, every cut contains `E_WILSON`. `WALL_II_GAP`: 6 bundles sizes `[2,3,3,3,4,5]`, `DEF44_LIMIT` in 5/6. `WALL_I_GAP`: unique bundle `{E_WILSON}`, 1 cut. `OS_BASE + Wall-I`: unique bundle `{BALABAN_B1_B3, R47, E_WILSON}` size 3 (2 printed-accepted).
- Because `E_WILSON ∈ B_ex`, closing `EXIST_AXIOMATIC_SU2` automatically triggers the Wall-I gap, so the Clay mass-gap conjunct adds no independent open leaf in the repaired graph.
- The earlier 8-leaf pack omitting `R47`, `E_WILSON` and the frame inputs is insufficient: closing it derives none of `OS_BASE`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` (intersection 2, symmetric difference 12, Jaccard `1/7`).
- Refinement: `BALABAN_B1_B3 → {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}`, `R47 → R47`, `I2_STRESS → I2`, `E_WILSON →` an E-supply proof set (shortest `E_SEED`) or direct `E_HYP`, frames unchanged; the refined `B_ex` is the 11-leaf shortest `WIGHTMAN_ALL` bundle.

## 4. Missing hypotheses (all actual-Wilson leaves OPEN)

- **Canonical open leaves (29):** `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`; `E_SEED` (`E_WILSON`), `E_HYP`, `I2`; `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`; `FB`, `RB`; `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`; `CB0`, `CB1`, `UPT`, `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC`, `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P`.
- **Actual-Wilson open leaves (17):** `E_WILSON`, `H2_DIAG_IR`, `BP_LOC_WILSON_TUNING`, `CUBE_D_ALPHA`, `N_U_RATIO_LOWER`, `GS2_W_POSTERIOR_MIXING`, `H2_W_SUMMABLE`, `DEF44_LIMIT`, `REG_AC`, `SC_W`, `FT_W`, `LD_WILSON`, `SC_GIBBS_WILSON`, `BP_F_WILSON`, `GC_STAR`, `CD_POLY_W`, `SVG_W`.
- **Coarse extras:** `BALABAN_B1_B3`, `I2_STRESS`, `I1_OPE` (OPE-only), `ALL_G_LIFT`, `W_HAMILTONIAN_PACKAGE`.
- **Non-open nodes:** `BAL_PRINT` (imported printed Balaban package (B1)-(B6) with formal citation patches), `UV_FEAS_ETA`/`UV_FEAS` (constructible).
- **Independent open targets:** `F-E`, `(PDL)`, `(PM)`, `P_BOX`, `IT_Q_GAP_FLUX`, `M2_TRAJ`, `(B_tun)`, `(P)_s`, `M0/(M^o)`, `FL_princ`, `(B_*(x))`.
- **Quoted chain:** Smith Lemma 10.75, Proposition 10.76, Hypothesis 10.16, Theorem 10.18; One-Cube Cor. 166 tower range, Theorem 84, Cor. 65, Cor. 102.
- **Domain hypotheses:** SU(2) fundamental; odd `L ≥ 13`; odd `M_B`; `h ≥ h_F ≥ h_1 ≥ e^{20}`; exact-shooting `β_N(h) → ∞`; admissible `ℓ0 ∈ 2 M_B ℕ`; `K ≥ 1`; dyadic sides `ℓ_N = 2^{j_N} ℓ0`, `N 2^{-j_N} → 0`; purity `D_N ≥ 0` and `0 < q < 1` log domain (`q = 0` rank-one endpoint handled separately); existence/Wightman Hamiltonian package; Cor. 166 tower range for the `H1` drop; `FB`, `RB` for `BRIDGE_H2`; `E_WILSON` never a rule head and `E_WILSON → E_HYP` one-way.

## 5. Verification

A deterministic pure-stdlib checker reproduces every rational identity, directed fixed-point interval enclosure (scale `10^{-45}`, exact rational tails; no floating point in any pass/fail decision), the Bessel/gauge-sum table with certified tail bounds, the 33-state `K_multi` eligibility count, all bundle/cut enumerations of both graphs, the missing-hypothesis registers and the 24-atom campaign crosswalk, plus 15 corruption controls (promoting the atom, mutating row kind, deleting `E_WILSON` from the bundle rule, a cut missing `E_WILSON`, fake constants, false class-only claims, false `X_8(K=mI) > c`, dropping `H1`, forged ledger hash, injecting `E_HYP → E_WILSON`, the `Q_3 = 0.042735` typo, etc.) - all rejected or detected. Result: **209 PASS / 0 FAIL**, exit 0.

**Final labels.** Exact rational/interval/enumeration certificates and source locks: `PROVED` at their finite/operator-algebra scope. Consumer cards: `PROVED-CONDITIONAL` on named open leaves. Actual four-dimensional SU(2) Wilson `E_WILSON = E^+`, actual-Wilson `X_T` at `T ≥ 2` and on the moving principal box, `(H2)_diag`, `H1`, `BP_loc`, existence/UV-OS/Wightman, continuum mass gap and Clay: **OPEN**.

**Credits (cited, not copied).** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, unrefereed) for the exact-shooting setting, `E^+`, Lemma 10.75, Proposition 10.76, Theorem 10.18 and constants `C_* = 1708/25`, `2/137`; T. Balaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 printed package (B1)-(B6); One Cube / Hexagon arXiv:2610.00341v7 for quoted One-Cube/Cor. 166/Theorem 84/Cor. 102 constants (not re-proved).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
