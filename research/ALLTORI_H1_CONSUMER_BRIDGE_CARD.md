# All-tori `(H1)` coarse block law: consumer bridge card and exact missing hypotheses

**Scope:** actual 4D `SU(2)` Wilson lattice gauge theory along continuum tuning; `(H1)`/`(H2)` coarsest-scale cube-Poincaré input; Smith `E`; continuum mass gap; positive-coupling `BP_loc`; UV-OS/Wightman reconstruction; shortest conditional `CLAY_SU2` proof chain.
**Status:** consumer/bridge card only. Every actual 4D `SU(2)` Wilson target named below remains **OPEN**. Finite-graph, exact-arithmetic and conditional-implication statements are labelled as such. No toy, finite-model, conditional, model-class or adjacent-dimension statement is presented as an actual-Wilson theorem.

---

## 1. Two `(H1)` statements: not equivalent

Two distinct hypotheses appear in the literature and must not be conflated.

### 1.1 Coarsest-scale all-tori `(H1)` (concrete target)

For `G = SU(2)`, block factor `b = 2^k` (`k ≥ k_0`), fine torus side `L = 2^k L_c` with coarse torus side `L_c := L_0` even and `L_c ≥ 2n_0 + 4` (fixed `n_0 ≥ 2`), along tuning `0 ≤ β_k ≤ k+2` or `β_k = O(k)` covering the critical slope `c_crit = 11 ln 2/(3π²) = 0.257511806833...` (`β_k = k+2` has slope 1 and is the upper-envelope sequence, not critical tuning); onset thresholds `k_0=7` at critical tuning and `k_0=10` for the `β_k=k+2` envelope (`k ≥ 12` in Corollary 166):
`B_W = 6β_W`, `q_W = 4β_W/(4β_W+1)`, `η_{b-2} = 48(1+B_W)^2 q_W^{b-4}`, `K_b = B_W η/(1−η)`,
`h_{b-2} = ((B_W²+B_W)η)/(1−η) + (B_W η)²/(1−η)²`, with standing hypotheses `η_{b-2}<1`, `h_{b-2}<1` (`b=4` is vacuous: `η_2 ≥ 48`).

Let `ζ` be the Wilson marginal on the exterior links `W = U_R` of the straight-path block map, `π_V(dW) ∝ ζ(dW) ∏_e p_e(V_e|W)` the posterior given coarse data `V`, and `a_e^X = D_X log p_e(V_e|W)` the single-path score (`|a_e^X| ≤ K_b`). The pinned target (Proposition 168 reduction, all coarse links `j`, unit `X,Y`, all `V`, all `L ∈ L_k`) is
`∃k_0 ∀k≥k_0 ∀L∈L_k ∀j ∀unit X,Y ∀V: Σ_{e≠j} |Cov_{π_V}(a_e^X, a_j^Y)| ≤ (1 − h_{b-2})/3`,
with `4 L_c^4` coarse links in the sum and all `L^4` sums/ceilings in the coarse side `L_c`. A sufficient pointwise condition is
`|Cov_{π_V}(a_e^X, a_j^Y)| ≤ A K_b² (1+|Δ|_∞)^{-p}`, `p > 4`, nonincreasing envelope, uniform in `L,V`, with `A K_b² S_p ≤ (1−h_{b-2})/3`, `S_p = 3 + 320(1+1/(p−4))` (`S_5=643`).

Conclusion if proved: `BP(n_0, 1/2)` holds for the coarsest blocked law `µ^{(0)}_{k,L}` on coarse torus `Λ_{L_c}` for every `n_0 ≥ 2` and every `L ∈ L_k` with `L_c ≥ 2n_0+4`. Here `BP(n,ϖ)` is `ϖ Var_µ(f) ≤ E_n(f)` for every real gauge-invariant `f`, with `E_n(f) = n^{-4} Σ_x µ((f−P_x f)^2)`.

**Residual lemma `WILSON-LATENT-BOUND(k0,C)` (latent conclusion form).** With `µ^{(0)}_{k,L} = ∫ ν_W ζ(dW)`, `ν_W = ⊗_e p_e(·|W)`, `W(f)=E_ζ Var_{ν_W}(f) ≤ E_n(f)`, `L(f)=Var_ζ(E_{ν_W} f)`, `Var = W+L`, `Λ = sup_f L(f)/E_n(f)`: `1/(1+Λ) ≤ ϖ_max ≤ 1/Λ`, and `WILSON-LATENT-BOUND(k_0,C)` asserts `L(f) ≤ C E_n^{µ^c}(f)` uniformly in `k≥k_0`, `L∈L_k`, real coarse `f`. The existence-form equivalence `BP(ϖ_0) ⇒ Λ≤1/ϖ_0`, `Λ≤C ⇒ BP(1/(1+C))` is to the coarsest all-tori BP conclusion `T` (`BP(n_0,ϖ_0)` on all `L∈L_k`), **not** to the stronger Proposition-168 `sup_V` column-sum bound `B2` (`B2 ⇒ T` only; `T ⇒ B2` unproved); the same-constant `Λ≤1/ϖ_0 ⇒ BP(ϖ_0)` is false (only `BP(ϖ_0/(1+ϖ_0))`). **Erratum correction:** the intermediate inequality `E_n(f) ≤ W(f)+L(f) = Var(f)` is false (counterexamples `E_n=1+2/n>1=Var` for a fundamental plaquette character and `E_n=L_c/n>1` in 1D); the correct bound is `E_n(f) ≤ (L_c^4/n^4) Var(f)`.

**Known partial results.** `BP(n,1/2)` is proved on the restricted finite range `L_c ≤ e^{2^k/(17k)}`, `k ≥ 12`, `0 ≤ β_W ≤ k+2` (Corollary 166; `log10 L_max(k=12)=8.72`, `log10 L_max(k=20)=1339.4`); routine re-optimisation gives `e^{2^k/(8k)}`, and the factor-12 entrywise ceiling gives `L_c ≤ L_entry(k):=[(1−h)/(12 K_b²)]^{1/4}` with `log10 L_entry(k=12)=11.725`. At strong coupling `β_W < 2/9`, posterior score covariances decay. No spatial decay is proved at weak coupling/tuning; no actual-Wilson counterexample is known. **Status: OPEN.**

### 1.3 Late route state: all four pre-registered routes method-obstructed; residual lemma and new attacks N1-N4

All four pre-registered routes are method-obstructed only; none is a decisive actual-Wilson no-go and the target remains **OPEN**:

- **Route 1, one-scale fixed-radius polymer expansion:** plaquette KP radius `β_* ∈ (0.007,0.008)` (root `0.007642235...`), cube `z_box=1/e` at `β_box=4.195113...`, tilt layer harmless (`η≤9.953e-25` for `k≥12`), finite Corollary-166 range. Resummed/multiscale polymer remains OPEN.
- **Route 2, exact-flow/linearised Polchinski RG:** exact first-variation/transport identities for latent variance, sign-indefinite source `dL/dε=+4/25>0`, sign-mixture `Λ ≥ L_c^4/6,220,800 − 1 → ∞` while local data are `O(ε)`. Local source bounds and linearised transport do not close ζ-mixing; resummed/multiscale RG remains OPEN.
- **Route 3, local entropy/Poincare tensorization:** exact latent-variance characterization (`1/(1+Λ)≤ϖ_max≤1/Λ`); local tensorization alone fails via the RP gauge-invariant sign-mode `ρ_L`, which matches all single-link density/score/curvature and entrywise covariance bounds yet `BP(n,ϖ) ⇒ L_c^4 ≤ 196608(n+1)^4 B_W^4/(ϖ η²)` (`log10 L_crit = 16.76` at `k=12, n=2, ϖ=1/2`). Erratum correction: `E_n≤Var` is false; use `E_n≤(L_c^4/n^4)Var`.
- **Route 4, exact character RG (positivity/local-character/contractible-loop scope):** 0D exact blocked `SU(2)` density has positive density coefficients but negative adjoint action-log coefficient `α_2<0` (directed-rounding intervals: `β=2,b=8: α_2∈[−9.20353e−7,−9.20352e−7]`; `β=2,b=4: [−5.08991e−4,−5.08990e−4]`; `β=1,b=4: [−5.01886e−6,−5.01885e−6]`; `β=3,b=8: [−6.60601e−5,−6.60600e−5]`), and in the 0D action-log class `sign α_N(κ,b) = (−1)^{N+1}` for all sufficiently large `b` (negative for all integer-spin `N even`, positive for `N odd`), with leading `α_N ~ (−1)^{N+1}(2 c_1^b)^N/(N(N+1))`, `c_1=I_2/I_1`; this is 0D/action-log scope only, not a 4D Wilson result. **Withdrawn:** the earlier claim that blocked-density positive-definiteness follows from a group-homomorphism argument is withdrawn (the straight-path product `Q_b` is not a homomorphism for nonabelian SU(2)); blocked-density positive-definiteness in the Peter-Weyl sense is OPEN for SU(2) (it holds for abelian U(1), Z2). Non-PD consequences survive: nonnegative plaquette-variable expansion plus single-link Haar-closeness `[1−ε,1+ε]` still yields `ϖ ≤ 768(n+1)^4/(ε² L_c^4)→0`; the flat-connection law with noncontractible holonomy `g_θ` has all contractible Wilson loop characters equal to the trivial flat law but `BP(n,ϖ)` fails for every `ϖ>0` (winding/twisted-sector blindness); U(1) character-only no-go. **Retracted:** the earlier numerical claim of negative 6-staple local vertex coefficients `a_7<0` was a Gauss-Chebyshev aliasing artifact; accurate recurrence gives `a_n>0` for all `n≤10` at `β=4,5` (`β=4: a_7=4233.89`; `β=5: a_7=3.75e6`), all local `m`-staple vertices are positive definite, and no local vertex frustration exists. The Route-4 obstruction rests only on the action-log signs above. Nonlocal/resummed character RG plus twisted/winding control remains OPEN.
- **New attacks N1-N4 (OPEN):** N1 resummed/multiscale twisted-sector-aware ζ-RG for `WILSON-LATENT-BOUND(k0,C)` across all 8 centre sectors (no hidden small parameter at coarse scale; no silent zero-flux reduction); N2 diagonal-torus finite-torus transfer-gap lemma `(M3)` (requires `(H2)_diag`; must distinguish physical vs lattice-unit gap; operator-gap vs local-decay gap open); N3 twisted/winding-sector reduction to zero flux plus TCL `|Tr(C_k T^T)−Tr T^T|≤C_k e^{−mT}Tr T^T` (TCL proved only `β≤1/1250`; zero-flux KP conditional only `β≤7/12500`; unconditional volume-uniform transfer gap only `0<β<β_*` with `β_*∈(117/10000,59/5000)`); N4 decisive actual-Wilson no-go search via criteria C1-C4 (no actual-Wilson no-go; toron EFT invalid along tuning; only model-class sharpness). Escalation to director/reserve recorded.
- **Sharpness of `WILSON-LATENT-BOUND`:** the local bounds of v7 Theorems 160/161, Lemma 163, Theorem 164, Corollaries 165-166 and `H_perp` contraction are each insufficient (sign-mixture matches local data while `Λ→∞`); a proof needs genuinely collective Wilson-specific input (ζ-cumulant/tree mixing, twisted-sector control, holonomy/Polyakov control, allowed `k`-dependent decay profile, no circularity with `(H2)`). A further wildcard gauge-loop parity/order-8 route was also method-obstructed for all tori at `4 L_c^4 η^4 > c0`, with next-route attacks now on reference-ζ connected-cumulant reduction and twisted/winding control; method-only, target still OPEN.

---

### 1.2 RG block-map `(H1)` (abstract form preservation)

For the straight-path fiber-integral block map `T_b(x,R)=(x',R')` on `Λ_M`: there exist `X_0,r_0>0`, `M_0≥1`, and for each `M≥M_0` an intensive localised Banach space `E_M` of gauge-invariant actions mod constants with section `ℓ_M(S_W)=1`, `ℓ_M(1)=0`, `E_M^0 = ker ℓ_M`, such that on `D_0 = {x≥X_0, R∈E_M^0, ‖R‖_{E_M}≤r_0}`: `T_b` is well-defined, `x'>0`, `R'∈E_M^0` with positive real gauge-invariant density, locally bounded on compact `x`-sets, jointly `C^1` with bounded derivatives, covariant under gauge/hypercubic/reflection/charge-conjugation symmetries, all data and bounds independent of `M`, and total density retained (no large-field region dropped).

The fixed-`M`, `C^0`/sup-norm version is proved; the open content is closure in a localised intensive class, `M`-uniformity, and uniform derivative bounds. This statement is **not equivalent** to §1.1 and no implication either way is proved. Even with the RG `(H2)-(H5)` (two-loop marginal flow, contraction, regularity, positivity), it yields only a UV invariant tube, with no crossover, landing, Smith `E`, or mass gap. **Status: OPEN.**

---

## 2. Consumer map at a glance

- Proving §1.1 supplies the `H1` leaf of the canonical Wall-II bundle `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 leaves) and `BRIDGE_H2 = OS5 ∪ GAP_H2 ∪ {FB,RB}` (11 leaves). Bundle sizes then become `GAP_H2: 4→3`, `BRIDGE_H2: 11→10`, and the `BP_LOC` frontier `{H1,H2_DIAG}` becomes `{H2_DIAG}`.
- Shortest `CLAY_SU2` bundles are unchanged: OS + quantitative gap `GAP_SEED` = 6 leaves (4 tied `OS5+{E_SEED|CB0|CB1|UPT}`; 5 tied if exact-hypothesis `E_HYP` is counted in the extended gap rule); scalar Wightman `WIGHTMAN_SCALAR` = 7 leaves (5 tied); full `WIGHTMAN_ALL` = 11 leaves (5 tied); all-groups adds `ALL_G_LIFT` (12 leaves shortest).
- The canonical 41-node/16-rule reduced proof graph has exact bundle/cut tables: `OS_BASE` 1/[5]/5; `E_PLUS` 6/[1,1,1,1,3,5]/15; `GAP_SEED` 6/[6,6,6,6,8,10]/20; `GAP_H2` 1/[4]/4; `BRIDGE_H2` 1/[11]/11; `WIGHTMAN_SCALAR` 7/[7,7,7,7,7,9,11]/21; `WIGHTMAN_ALL` 7/[11,11,11,11,11,13,15]/25. Census: 28 pure open leaves + 1 hybrid `E_HYP` + 2 bases (`BAL_PRINT`, `UV_FEAS_ETA`) + 10 other derived = 41.
- `OS5 = {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; `R47` is a proof sketch with gaps; `UV_FEAS_ETA` is constructible; `BAL_PRINT` is an imported-package convention (under the atom convention `BALABAN_B1_B3` is an open atom).

A Python-stdlib check reproduces the census, all bundle/cut tables, the `H1=True` update, the no-dependency assertions (`H1` is not an ancestor of `OS_BASE`, `E_PLUS`, `GAP_SEED`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `WIGHTMAN_ALL`), the exact rational constants and late-state constants/errata below, and corruption controls: **94 PASS / 0 FAIL**.

---

## 3. Smith `E`: separate Wall-I target, not implied by all-tori `(H1)`

- `E+` (source-faithful one-sided seed): `∃ ℓ_0 ∈ 2 M_B ℕ, ∃ K ≥ 1`: `D_N(h;ℓ_0) := 16 log Z_N(ℓ_0) − log Z_N(2ℓ_0) ≤ 2/137` for all `N ≥ K` at cutoff `a_N = L^{-N}` and exact-shooting coupling `β_N(h)`. **OPEN.**
- Equivalences to `D_∞ < 2/137` need a Cauchy rate and existence of `D_∞`; one-cutoff form needs `D_K ≤ 3/274` **and** tail `|D_N−D_K| ≤ C_B e^{-dK} ≤ 1/274`; general sequences need a rate condition. `E±` (two-sided) is strictly stronger (witness `log Z ≡ −1/15 ⇒ D = −1`); `E_HYP` (terminal clustering at some rate `m>0`) is exactly equivalent to a spectral gap under Thm. 10.18 conditional on existence, and `E+ ⇒ E_HYP` one-way.
- Conditional constants if `E+` + OS/existence half: printed baseline `C*=1708/25`, `q* = C*·2/137 = 3416/3425`, `1−q* = 9/3425`, gap `≥ ℓ_0^{-1} log(3425/3416) ≈ 0.0026311958/ℓ_0`; exact-envelope sharpening `Φ(u) = −log(1−(e^u−1)^2/2)`, `C_exp(2/137) = 68.004180688439...`, `q_exp = (2/137)C_exp = 0.992761761875...`, gap `≥ ℓ_0^{-1} log(1/q_exp) > 363/(50000 ℓ_0) = 0.00726/ℓ_0` (central `0.00726456...`); rational-majorant fallbacks `93/(20000ℓ_0)`, `23/(5000ℓ_0)`.
- Torus route constants: exact root `x_*` of `Φ_*(x_*)=2/137`; safe rational lower point `x_0=13/5000` with `Φ_*(x_0)=0.013389842534680... < 0.014300116441340... < 2/137` (the latter is a rational majorant, not `Φ_*`); `x_pub=0.002711571818314235` lies above the root by ~1e-18 and must not be used as an equality endpoint; `δ_10^max = 9.8926626483e-4 > 1/8192 > δ_11^max = 6.6861213784e-5` (repair at `j=11`); `MAC(2)`: `512/35072 = 2/137`; `1/35072 < 1/8192 < x_0`.
- Required separately for the Smith gap: OS/existence half along exact-shooting Wilson boxes, dyadic family `ℓ_N = 2^{j_N}ℓ_0`, `N 2^{-j_N} → 0`, fixed `G,ρ,L,h,M_B` (no group/dictionary uniformity), Balaban `(B1)-(B6)` imported package with citation patches, four open reading leaves and `R47`.
- No implication `all-tori (H1) ⇔ E+` or either direction is proved. Matching One-Cube tuning (`β_W = β_k`, `b=2^k`) to Smith's exact-shooting coupling (`x = h/4`, cutoff `a_N = L^{-N}`) is only a proof sketch with gaps (normalisation, torus geometry, Smith existence conditional). **Smith `E+` remains OPEN and is not changed by proving all-tori `(H1)`.**

---

## 4. Mass gap via the One-Cube / Theorem A route

Conditional chain (quoted external One-Cube results, not re-proved here):
`BP(n_0,1/2)` on coarsest law (`ϖ_0 = 1/2`) + One-Cube split inequality `(H2)` at every scale (`C_A < ∞` uniform, product `Γ < ∞`) ⇒ `BP(n_k, ϖ)` with `ϖ = min(1/2, 1/C_A)/Γ` ⇒ `BP_loc` ⇒ every Def.-44 continuum limit satisfies `σ(H) ⊂ {0} ∪ [m*,∞)`, `0` simple, with
`m* = 16ϖ/(625 e² ℓ)`, and improved rate (requires `n_k → ∞`) `m*_imp = ϖ/(16 e² ℓ) = (625/256) m*`.
With `Γ ≥ 1` WLOG (`C_A=1, Γ=1/2` would otherwise give `ϖ=1`): `ϖ ≤ 1/2`, `m*_imp ≤ 1/(32 e² ℓ) ≈ 0.0042292276/ℓ`, `m* ≤ 8/(625 e² ℓ) ≈ 0.0017322916/ℓ`; at matched length the Wall-II ceiling beats the printed Smith floor.

**Exact missing hypotheses (all OPEN):**
1. `H2_DIAG`: the split inequality `S(n_j,n_{j-1}; C_{A,j}, C_{B,j})` for `1 ≤ j ≤ k`, with `C_{A,j} ≤ C_A < ∞` and `∏_{i=j}^k C_{B,i} ≤ Γ < ∞`, including intermediate non-Wilson tower laws. `H1` and `H2_DIAG` are logically independent in general.
2. `DEF44_DIAG`: existence of the Def.-44 diagonal limit object and nontriviality `H ≠ CΩ`. Def. 44 is only a weak two-point/vacuum-level limit statement; cube estimates hold at constant strong-coupling tunings whose limits are trivial, and short-range clustering forces every Def.-44 limit of bounded gauge-invariant smearings to be trivial in that regime.
3. `REG_Z_AC`: uniform renormalisation `sup_k max_j |Z_{k,j}| < ∞`, or the AC autocorrelation-kernel bound.
4. The quoted One-Cube implication (`Cor. 102/Thm. 101`, `Thm. 84`, `Cor. 65/Thm. 66`), not independently re-proved in this note.
5. `Γ ≥ 1` WLOG; `n_k → ∞` for `m*_imp`; compatibility of the all-tori tuning/tower with the diagonal family `a_k = 2^{-k}a_0`, `n_k = 2^k n_0`, `ℓ = n_0 a_0`, `L_k = 2^k L_0`.
6. `FB`, `RB`: fine-block and coarse-block boundary inputs in `BRIDGE_H2` (bridge from coarse blocked law to fine Wilson measure).

Model-class no-compression caution: product Bernoulli towers can satisfy the exact split inequality and `BP(n,ϖ)` for all `ϖ ≤ 1` yet have a trivial diagonal limit, or a nontrivial limit with unbounded `Z_k`; hence `DEF44_DIAG` and `REG_Z_AC` cannot be omitted. The diagonal Corollary-166 route supplies restricted-range `(H1)` directly and leaves `H2_DIAG` as the residual analytic wall; all-tori `(H1)` removes the exponential torus ceiling and supports all-torus limits, not the split inequality.

---

## 5. `(H2)`, `(H1)`, `BP_loc` relations

- `BP ⇒ BP⁰ (SU(N)) ⇒ BP_loc`; `BP_loc` is strictly weaker than `BP` (flat-connection law satisfies `BP_loc` trivially while `BP` fails); `BP_loc` suffices for the lattice/continuum transfer gap (`m*` form).
- `(H1) + (H2_DIAG) ⇒ BP(n_k,ϖ) ⇒ BP_loc(n_k,ϖ)`. `H1` alone yields only coarsest-scale `BP`, not fine-scale or positive-coupling `BP_loc`.
- Positive-coupling `BP_loc`: zero-coupling sharp margin is `1+2/n`; for every `β_W>0` on finite legal tori `λ_*(n;β_W) < 1+2/n`, so `BP_loc(n,1+2/n)` fails. Positive-coupling `BP_loc` along tuning remains **OPEN**.
- Naming collisions: RG block-map `(H2)` (two-loop marginal flow `x'=x−A−B/x+e`) is distinct from One-Cube `(H2)` (split inequality `H2_DIAG`); RG block-map `(H1)` is distinct from coarsest-scale all-tori `(H1)`.

---

## 6. UV-OS / Wightman: no dependency on all-tori `(H1)`

- `OS_BASE` rests on `BAL_FULL` (imported printed package plus four open reading leaves `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11`), `R47` (`PROOF SKETCH WITH GAPS`), and constructible `UV_FEAS_ETA`. Open cut `OS5` has 5 leaves.
- Smith Theorem 1.1 supplies temperedness, reflection positivity, symmetry, translations/`B_4`, local fields and `H≥0` without `E`; it does not state O(4) covariance E1 or clustering E4. E4 coordinate needs `E`; scalar E1 and scalar Wightman need `E + I2`; nonscalar/frame E1 additionally needs `SD_FRAME, WARD_FRAME, AN_FRAME`; `SHARP_TIME` is separate; `I1` feeds only the OPE word.
- All-tori `(H1)` has no edge to `OS_BASE`, `WIGHTMAN_ALL` or UV-OS existence; even `H1+H2_DIAG+DEF44_DIAG+REG_Z_AC` produces only a continuum spectral gap for canonical smeared/AC-regular observables in an assumed Def.-44 limit, not OS axioms, Euclidean invariance, field content, stress tensor or reconstruction. **UV-OS remains OPEN.**

---

## 7. Shortest `CLAY_SU2` chain

Canonical reduced 41-node/16-rule DAG (all names; base nodes `BAL_PRINT`, `UV_FEAS_ETA`; hybrid `E_HYP`):
- shortest OS+quantitative gap (`GAP_SEED`): 6 open leaves, 4 tied bundles `OS5+{E_SEED|CB0|CB1|UPT}`;
- independent Wall-II bundle `GAP_H2`: `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 leaves);
- `BRIDGE_H2`: `OS5 ∪ GAP_H2 ∪ {FB,RB}` (11 leaves);
- scalar Wightman `WIGHTMAN_SCALAR`: 7 leaves (5 tied);
- full Wightman / `CLAY_SU2`: 11 leaves (5 tied): `OS5 + I2 + {SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME} + {E_HYP|E_SEED|CB0|CB1|UPT}`; unified graph has 7 bundles `[11×5,13,15]`, 25 cuts;
- all compact simple groups adds `ALL_G_LIFT` (12 leaves shortest).

**Effect of proving all-tori `(H1)`:** `GAP_H2` 4→3, `BRIDGE_H2` 11→10, `BP_LOC` 2→1; shortest `GAP_SEED`/`WIGHTMAN_SCALAR`/`WIGHTMAN_ALL`/`CLAY_SU2` bundles and cuts are **unchanged**. Other gap routes (`E_HYP` singleton, `{H2_DIAG_IR, FT_W}`, `M0` with `Δ ≥ t_0^{-1} log(63/32)`) are separate and open. `GAP_H2` minimality is specific to this 41-node projection; in the unified graph smaller accepted bundles exist.

**Alternative graph encoding.** In the repaired shortest-chain DAG with `BALABAN_B1_B3` open and `UV_FEAS` constructible, the existence bundle `B_ex` has 8 leaves (`BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME`), `GAP_TARGET` has 7 bundles / 18 cuts, and the all-tori Wall-II bundle `G5 = {GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}` gives an `H1`-route `CLAY_SU2 = B_ex ∪ G5` of 12 leaves (not the shortest chain); supplying `H1` shrinks `G5` 4→3. Both encodings agree that `H1` is not in the shortest `CLAY_SU2` bundle.

---

## 8. Target status summary

**Latest status:** all four pre-registered routes are method-obstructed; residual `WILSON-LATENT-BOUND(k0,C)`; attacks N1-N4 open; escalation to director/reserve recorded; **no theorem, no director-accepted decisive no-go/reduction, no strictly easier concrete theorem obtained yet**. Every actual-Wilson target below remains `OPEN`.

| Target | Status | Effect of proving all-tori `(H1)` |
|---|---|---|
| all-tori `(H1)` (coarse block law) | OPEN; would be a principal-target result in itself if proved actual-Wilson with all-tori uniformity | closes `H1` leaf |
| Smith `E+`/`E±`/`E_HYP` | OPEN | none; no implication |
| mass gap / `GAP_H2` | OPEN | `GAP_H2` 4→3, `BRIDGE_H2` 11→10 only |
| `H2_DIAG` | OPEN | none |
| positive-coupling `BP_loc` | OPEN | frontier `{H1,H2_DIAG}`→`{H2_DIAG}` |
| UV-OS / Wightman | OPEN | none |
| `CLAY_SU2` / `CLAY_ALL_G` | OPEN | shortest bundles unchanged |
| RG block-map `(H1)` | OPEN | separate; with RG `(H2)-(H5)` gives UV tube only |

No actual 4D `SU(2)` Wilson existence, mass gap, or Clay theorem is proved or refuted here. Fixed-`k` finite-torus estimates, strong-coupling windows, model-class/abstract counterexamples and conditional implications are never promoted to actual-Wilson principal-target results.

---

## Sources

- One Cube preprint `2610.00341v7`: Definitions 44, 62, 83; Theorems 64, 65, 66, 79, 84, 101, 102, 160, 161, 164, 168, 192; Corollary 166.
- Smith 2026 preprint: Section 4, Lemma 4.5, Lemma 10.75, Proposition 10.76, Theorem 10.18, Theorem 11.5 (as recorded in corpus audits).
- Accepted consumer/source audits: shortest-chain canonical graph (41 nodes/16 rules; bundle/cut tables; `OS_BASE`/`E_PLUS`/`GAP_SEED`/`GAP_H2`/`BRIDGE_H2`/`WIGHTMAN_SCALAR`/`WIGHTMAN_ALL`), bridge-card errata (six line-locked corrections, fifteen named missing hypotheses), robustness grid `GAP_H2=4−h`, `BRIDGE_H2=11+b−h`, H1/H2 audits, UV-OS dependency audits.
- No external text copied; mathematical statements are short quotations/paraphrases with named locators. Pure-Python stdlib verification script attached separately.
- Late-state errata and route-kill records: directed-rounding 0D `α_2<0` intervals, 0D action-log sign law, sign-mode latent divergence, corrected `E_n` bound, and Blocked-density PD withdrawal are cited as recorded in the internal audits; 0D/model-class scope only, not actual 4D Wilson results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
