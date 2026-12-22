# U1_FAILURE_MODE - Does compact U(1) Villain fail `(H1)` or `(H2)` on a dyadic tower?

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **v7 does not decide whether the compact U(1) Villain Coulomb-phase tower fails `(H1)` or `(H2)`.** There is no theorem in v7 proving or disproving `(H1)` for the coarsest U(1) block-variable law on an infinite set of tori, and no theorem proving or disproving `(H2)` for U(1) at `β > 0` (v7 explicitly lists both as not proved: Remark 123, p. 68; Remark 176, p. 93).
2. **The proved Villain obstruction is neither `(H1)` nor `(H2)` as stated.** Cor. 68/Prop. 269 and the paragraph after Thm. 84 (p. 48) prove failure of `D`, `BP`, and `BP_loc` for the **fine** Villain measures on **free-boundary boxes**, not on periodic tori and not for the blocked coarse-law measures appearing in `(H1)`.
3. **`(H1)` is well-defined and meaningful.** Its object is the law `µ^{(0)}_{k,L}` of the composite straight-path block variables with blocks of side `b = 2^k` under the Villain measure at `β_k` (in abelian angles, a sum of `2^k` consecutive fine links along each straight path, modulo `2π`). This law has a smooth positive density, is gauge/translation invariant, is not a Villain or Wilson measure, and inherits a continuous U(1) one-form shift symmetry. It is not product Haar for `β > 0`. It holds trivially in the `β ↓ 0` product-Haar limit, and strong-coupling BP plus descent gives coarsest-scale BP at a shifted cube; its truth in the Coulomb phase is open.
4. **Cor. 102 gives only the conditional implication `(H1) ∧ (H2) ⇒ BP` on the fine periodic tori.** Cor. 68 proves the failure of `BP` on free-boundary boxes, so Cor. 102 plus Cor. 68 **does not by itself** contradict `(H1) ∧ (H2)`; one also needs periodic-torus failure of fine `BP` (or a box version of the bootstrap). Remark 155 itself carefully says “wherever `BP(n_k, ϖ)` fails along a tower of **tori** on which `(H1)` holds, Corollary 102 forces `(H2)` to fail.”
5. **What is rigorously proved here:**
   - `(H1) ∧ (H2) ⇒ BP_fine(tori)` along the tower (v7, `PROVED`).
   - Under the missing periodic-torus analogue `(PT)` of Cor. 68, `(H1) ∧ (H2)` is impossible; in particular `(H1)` would force `¬(H2)` (`PROVED-CONDITIONAL`).
   - If at some tower scale `k` the coarse field-strength covariance fails to decay exponentially uniformly in torus size, then `(H1)` fails (`PROVED` from Thm. 64).
   - `¬(H1)` alone does **not** imply `¬(H2)`; v7 Prop. 132(iii)-(iv) shows the two conditions are logically independent in general, and the free massless scalar testbed is an example where the BP/IR failure sits in `(H1)` while linear `(H2)` is summable.
6. **Two physically plausible, logically inequivalent outcomes remain:**
   - **Scenario A (photon persists in the coarse law):** the blocked U(1) field strength retains non-summable correlations on large tori; then `(H1)` fails and `(H2)` is undecided.
   - **Scenario B (block randomization dominates):** the coarse link law is uniformly close to product Haar in the relevant sense; then `(H1)` could hold, and under `(PT)` the U(1) Coulomb phase would force `(H2)` to fail.
   Scenario B is the route suggested by Remark 155/Cor. 174, but Cor. 174 is for the Gaussian fibre model, “not a lattice gauge measure”, and “gives `(H1)` for none” (v7, p. 92). Scenario A is the direct blocked-field reading of the massless photon. Neither is proved.
7. **Lesson for SU(2) and the diagonal bootstrap.** U(1) does **not** establish that `BP_loc` or `(H2)` must fail at weak coupling for nonabelian theories. It does show that the `(H1)/(H2)` split is not RG-invariant: masslessness can appear as an `(H1)` failure (if coarse photon correlations survive) or as an `(H2)` failure (if coarse path randomization gives `(H1)`). For the SU(2) diagonal bootstrap, Cor. 166 already supplies a finite-torus coarsest-scale `BP` bound, so the remaining analytic wall there is `(H2)`; any weak-coupling `(H2)` proof that is abelian-blind would, in scenario B together with a U(1) finite-torus `H1` bound and the diagonal continuum step, force a gap in the massless U(1) Coulomb phase, so nonabelian/confinement input must enter somewhere.

---

## 1. Pinned statements

### 1.1 Definitions of `BP`, `(H1)`, `(H2)` - QUOTE (v7)

**Definition 62 (p. 38, flow lines 4650-4700):**
> “For `n ≥ 2` and `ϖ > 0`, the condition `BP(n, ϖ)` for `µ` is
> `ϖ Var_µ(f) ≤ (1/n⁴) Σ_{x∈X} µ((f − P_x f)²)`
> for every real `f ∈ A`.”

Here `P_x` is the conditional expectation given all links outside the cube `V_x` based at `x + [0,n)⁴`. Thus `BP` is the cube-resampling Poincaré inequality on gauge-invariant functions.

**Definition 99 (p. 56, flow lines 6857-6865):**
> “For `n, n′ ≥ 2` and `C_A, C_B > 0`, the split inequality `S(n′, n; C_A, C_B)` for `(µ′, c)` is
> `µ′(Var(f | c))/C_A + E_n^c(F_f)/C_B ≤ E_{n′}^{′}(f)`”
> for every real `f ∈ A′`, with `F_f` as in Lemma 98. The separate inequalities are
> `(A) µ′(Var(f | c)) ≤ C_A E_{n′}^{′}(f)` and `(B) E_n^c(F_f) ≤ C_B E_{n′}^{′}(f)` for every real `f ∈ A′`.

**Theorem 101 (upward step across scales, p. 56, flow lines 6908-6930):**
> “Let `n_0, ..., n_K ≥ 2` with `L_j ≥ 2n_j + 4`. Suppose that `BP_{µ_0}(n_0, ϖ_0)` holds and that, for `1 ≤ j ≤ K`, `S(n_j, n_{j−1}; C_{A,j}, C_{B,j})` holds for `(µ_j, c_j)`. Put `Γ_j = ∏_{i=j}^K C_{B,i}` and `Γ_{K+1} = 1`. Then `BP_{µ_K}(n_K, ϖ_K)` holds with
> `ϖ_K = min(ϖ_0/Γ_1, min_{1≤j≤K} 1/(C_{A,j} Γ_{j+1}))`.
> In particular, if `C_{A,j} ≤ C_A` and `Γ_j ≤ Γ` for all `j`, with `Γ ≥ 1`, then `ϖ_K ≥ min(ϖ_0, 1/C_A)/Γ`.”

**Corollary 102 (conditional bootstrap, pp. 57-58, flow lines 6960-6990):**
> “Let `a_k = 2^{−k}a_0`, let `n_0 ≥ 2`, `ℓ = n_0 a_0` and `n_k = 2^k n_0`, so that `n_k a_k = ℓ`. For each `k` let `L_k` be an infinite set of integers `L = 2^k L_0` with `L_0` even and `L_0 ≥ 2n_0 + 4`; for `L ∈ L_k` let `µ_{k,L}` be the Wilson measure of `Λ_L` at `β_k`, ... Suppose that there are `ϖ_0 > 0`, `C_A` and `Γ ≥ 1` such that for all `k` and `L ∈ L_k`:
> **(H1)** `BP(n_0, ϖ_0)` holds for `µ^{(0)}_{k,L}`;
> **(H2)** for `1 ≤ j ≤ k`, `S(n_j, n_{j−1}; C_{A,j}, C_{B,j})` holds for `(µ^{(j)}_{k,L}, c_j)`, with `C_{A,j} ≤ C_A` and `∏_{i=j}^k C_{B,i} ≤ Γ`.
> Then `BP(n_k, ϖ)` holds for `µ_{k,L}` for all `k` and `L ∈ L_k`, with `ϖ = min(ϖ_0, 1/C_A)/Γ`, and every continuum limit as in Theorem 66 satisfies `σ(H) ⊂ {0} ∪ [16ϖ/(625e²ℓ), ∞)`.”

**Product/Haar baseline (Prop. 103(i), p. 58, flow lines 6997-7008):**
> “if `n′ ≥ bn`, then every real `f ∈ L²(µ′)` ... satisfies
> `µ′(Var(f | c)) + (bn/n′)⁴ E_n^c(F_f) ≤ E_{n′}^{′}(f)`;
> so `S(n′, n; 1, (n′/(bn))⁴)` holds.”

For the dyadic geometry `n′ = n_j = 2n_{j−1} = bn`, the factor is `(bn/n′)⁴ = 1`, so the product-Haar baseline is `C_A = C_B = 1` with `Γ = 1`. (This confirms the correction in `GAUSSIAN_H2`; the `C_B ≈ 16` remark in `H1_PROBE` is not the v7 split constant.)

### 1.2 U(1) Villain failure in v7 - only boxes, and only the fine measure - QUOTE

**Corollary 68 (p. 43, flow lines 5012-5027):**
> “Let `G = U(1)` with the Villain weight, and let `β_0` be as in Proposition 269. For `β > β_0` there are no `n ≥ 2` and `ϖ > 0` such that `BP(n, ϖ)` holds for the measures with free boundary of all boxes of side at least `2n`.”

**Proof, first lines (flow lines 5017-5025):**
> “The field strength `Ψ_p` of the proof of Proposition 269 is a bounded gauge-invariant function of the four links of `p`, and its mean vanishes under every box measure by the symmetry `U ↦ \bar U`. If `BP(n, ϖ)` held for all boxes, Theorem 64 would give ... `|W_Λ(Ψ_p Ψ_{p′})| ≤ C(1+d)e^{−ϖd/(e² q_n n)}` ... The state of [55] is the limit of these measures ..., so `Σ_{p′}|ω(Ψ_p Ψ_{p′})| < ∞`, which contradicts [55, Sect. 2] ...”

**`BP_loc` version, paragraph after proof of Thm. 84 (p. 48, flow lines 5893-5906):**
> “The Villain obstruction persists for the local form: the proof of Corollary 68 uses the condition only through Theorem 64 for the functions `Ψ_p`, and through the bound `ϖ ≤ 4` ... So for the Villain theory at `β > β_0` there are no `n` and `ϖ > 0` such that
> `‖K^t(Ψ_p − µ(Ψ_p))‖_2 ≤ (1 − ϖ n⁴/|X|)^t ‖Ψ_p − µ(Ψ_p)‖_2`
> for all `t`, all plaquettes and the measures with free boundary of all boxes of side at least `2n`.”

**Proposition 269 (pp. 143-144, flow lines 19314-19354):**
> “There is `β_0` such that for the Villain theory at every `β > β_0` the condition `D(n, α)` fails for every even `n ≥ 2` and every `α < 1`. ...”
> Proof uses `Ψ_p = φ_β′(θ_p)/φ_β(θ_p)` as the Frohlich-Spencer field strength; the state is the free-boundary box limit; Frohlich-Spencer prove the Fourier transform of the two-plaquette field-strength function is discontinuous at zero momentum, so the parallel-plaquette covariance sum diverges.

Thus v7 proves a **box** obstruction for the **fine** Villain measure and its free-boundary thermodynamic state. It does not state the same for `Λ_L` periodic tori, nor for the pushforward `c_*^{(k)} µ_{β,L}`.

### 1.3 The conditional role of `(H2)` - QUOTE (Remark 155)

**Remark 155 (p. 83, flow lines 10652-10673):**
> “For `G = U(1)` Lemma 126 does not apply, since `κ_G = 0`, while Lemmas 146 and 147, Proposition 148 and Corollary 149 do, with `D = π`, and the Gaussian model is the quadratic part of the Wilson action. Nothing in Propositions 152 and 153 distinguishes `U(1)` from a direction of the Lie algebra of `SU(2)`. A proof of `(FC)` through the Gaussian model would therefore apply to `U(1)` in its Coulomb phase as well, at fixed `β`, and give `(H1)` there for large `k`. This does not contradict the massless photon of that phase [55, 64]. Condition `(H1)` concerns only the law of the block variables at the spacing `a_0`; it is independent of `(H2)` (Proposition 132), and the product of the Haar measures, the law towards which the straight-path maps randomise the coarse links, satisfies `BP(n, 1)` (Proposition 67(ii)). The averaged condition fails in the Coulomb phase of the Villain theory (Corollary 68, **on boxes**), and **wherever `BP(n_k, ϖ)` fails along a tower of tori on which `(H1)` holds, Corollary 102 forces `(H2)` to fail.** So the route of this subsection, completed, would prove `(H1)` and nothing about the gap: as for the averaged condition itself (Remark 69), the gap has to come from the non-abelian structure, and through Corollary 102 it has to enter `(H2)`.”

Audit note: Remark 155 explicitly inserts both qualifications missing from the one-line paraphrase in `GAUSSIAN_H2` §2.5:
(i) Cor. 68 is “on boxes”;
(ii) the forcing statement is “wherever `BP(n_k, ϖ)` fails along a tower of **tori** on which `(H1)` holds”.
The sentence is conditional on a periodic-torus failure not itself supplied by Cor. 68.

### 1.4 Scope of the Gaussian fibre result and what is explicitly not proved - QUOTE

**Corollary 174(iii) (pp. 91-92, flow lines 11951-12024):**
> “Along every sequence `b = 2^k`, `β_k` with `kβ_k 2^{−k} → 0`, ... the inequalities of `(FC)` for `J^G` hold with `c = 1/17` and `R = 1` for all large `k`, uniformly in `L_0`, and the column sums tend to zero.”

**Sentence immediately after Cor. 174 (p. 92, flow line 12024):**
> “The model is not a lattice gauge measure, and Corollary 174 gives `(H1)` for none.”

**Remark 176 (p. 93, flow lines 12058-12080), final sentence:**
> “Not proved: ... any decay of the score covariances under `π_V` in the distance of the coarse links, uniform in `V` and in the torus; `(H1)` along the tuning; **`(H1)` for `U(1)`**. Neither `BP` along the tuning nor the mass gap is proved here.”

**Remark 123 (p. 68, flow lines 8417-8442):**
> “Not proved: the split inequality with constants independent of the torus for the laws `µ^{(j)}` of the block variables below the finest scale of a tower, which are not Wilson measures and to which the proofs of Theorems 118-120 do not apply; the split inequality with constants independent of the torus for the Wilson measure outside the strong-coupling range, in particular along the tuning, ... **for `U(1)` at `β > 0`** and for `SU(2)` on calm fibres, where none of `(F)`, `(X)`, `(D)` is proved; ... **whether the split inequality holds or fails at weak coupling, on small tori or on large ones**; `(H1)` along the tuning.”

**Sec. X S (pp. 93-95, flow lines 12120-12365):** Proves that for a scale-by-scale proof of `(H2)` by site-additive metrics on Gaussian reconstructions, a sign-changing conditional mean forces a factor `θ_i > 1` at every scale, e.g. `∏ θ_i ≥ (√2)^k` in the 1D block-average chain; a value-plus-gradient/deviation chain (Thm. 181) can compose with bounded loss, conditional on a two-term inequality not proved for Wilson weak coupling. This is a **proof-method obstruction**, not a counterexample to `(H2)` and not specific to U(1).

---

## 2. The coarsest block-variable law and the exact logical alternatives

### 2.1 What `µ^{(0)}_{k,L}` is for U(1) Villain - PROVED (from v7 Lemma 128)

Let `b = 2^k`, `L = b L_0`, and let `c^{(k)} : Λ_{bL_0} → Λ_{L_0}` be the composite straight-path map of blocks of side `b` (v7 Cor. 102 proof and Lemma 128(ii): `c^{(k)} = c_1 ∘ ... ∘ c_k`). Write angles `θ_e ∈ R/2πZ` for the fine links. Then for every coarse link `(y, μ)`,
```
φ^{(k)}_{(y,μ)} = Σ_{t=0}^{b−1} θ_{(by+te_μ, μ)}   (mod 2π).
```
The coarsest law is the pushforward
```
µ^{(0)}_{k,L_0} := c^{(k)}_* µ^{Vill}_{β_k, Λ_{bL_0}}.
```
By v7 Lemma 128(i), with `r(V) = ∏_p φ_β(U_p)`, its density with respect to Haar measure on the coarse links is
```
(dµ^{(0)}/dV)(V) = Z^{−1} ν_V(r),     ν_V(r) = ∫ r(Φ(V,u)) du,
```
where `Φ(V,u)` is the lift of `V` with path-interior links `u` Haar-distributed and the final link of each path fixed to produce `V`. Since `φ_β > 0` is continuous, `ν_V(r) > 0` and smooth; hence `µ^{(0)}` is a gauge-invariant, translation-invariant probability measure with a smooth positive density on all coarse configurations.

**Immediate consequences (`PROVED`):**
- `µ^{(0)}` is **not** a Villain measure and **not** a Wilson measure. Its induced action `H^{(0)}_{k,L} = −log ν_V(r)` couples coarse links at all distances (v7 text p. 68, flow lines 8459-8464).
- In the `β ↓ 0` product-Haar limit (or taking the normalized Villain weight constant at `β = 0`) `µ^{(0)}` is product Haar on every torus and satisfies `(H1)` with `ϖ_0 = 1` (v7 Prop. 67(ii), Prop. 103(i)); at fixed small strong coupling, Cor. 74 fine BP plus descent (Prop. 130) gives coarsest BP at the shifted cube. So `(H1)` is meaningful and not identically false for U(1).
- **Continuous one-form symmetry (`PROVED` from the definitions).** The fine Villain weight depends only on plaquette angles. Shifting every fine link in direction `μ` by the same `α ∈ R/2πZ` leaves all plaquettes unchanged, and Haar measure is invariant. Under `c^{(k)}`, every coarse link in direction `μ` - and only those links - shifts by `bα`. Since `α ↦ bα` covers the circle, `µ^{(0)}` is invariant under an arbitrary constant shift of all coarse links in each direction `μ`. This is a U(1)-specific continuous symmetry, stronger than the finite-centre twists of SU(N) (v7 Prop. 82). It is not by itself an obstruction to `(H1)`, since product Haar has the same symmetry and satisfies `BP(n,1)`; as in Prop. 132, the obstruction to BP comes from the interaction between the holonomy mode and the curvature, not the symmetry alone.
- In abelian angles, the coarse plaquette angle is the mod-`2π` sum of the fine plaquette angles over the enclosed `b × b` sheet (discrete Stokes identity).

### 2.2 Exact logical statement

Fix a dyadic tower as in Cor. 102 with `b = 2`, `a_j = 2^{−j}a_0`, `n_j = 2^j n_0`, `β_k > β_0` in the U(1) Coulomb phase. Let:
- `A := (H1)` - there exist `n_0 ≥ 2`, `ϖ_0 > 0` such that for all `k` and all `L = 2^k L_0` with `L_0` in the prescribed infinite sets, `BP_{µ^{(0)}_{k,L}}(n_0, ϖ_0)` holds;
- `B := (H2)` - there exist `C_A > 0`, `Γ ≥ 1` such that for all `k`, `L`, `j`, `S(n_j, n_{j−1}; C_{A,j}, C_{B,j})` holds with `C_{A,j} ≤ C_A` and `∏_{i=j}^k C_{B,i} ≤ Γ`;
- `C_tor := BP_{µ_{β_k,Λ_L}}(n_k, ϖ)` holds for all `k`, `L ∈ L_k` with some `ϖ > 0` independent of `k,L`;
- `C_box :=` the analogous uniform assertion on all free-boundary boxes of side at least `2n_k` at fixed `β > β_0`.

**Theorem L1 (`PROVED`, v7 Cor. 102).**
```
A ∧ B  ⇒  C_tor .
```

**Corollary L2 (`PROVED` logic).** `¬C_tor ⇒ ¬A ∨ ¬B`. If `A` is independently proved, then `¬C_tor ⇒ ¬B`. If `B` is independently proved, then `¬C_tor ⇒ ¬A`.

**What v7 proves about `C`:**
- `¬C_box` at each fixed `β > β_0` (Cor. 68; more precisely, no `(n,ϖ)` works uniformly on all free-boundary boxes at that `β`; the proof applies to cube sizes `n_k` as well).
- `¬C_tor` is **not** stated in v7. There is no proved implication `¬C_box ⇒ ¬C_tor` or `C_tor ⇒ C_box`.
- Therefore v7 does **not** prove `¬(A ∧ B)`. An audit correction to `GAUSSIAN_H2` §2.5 is required here: Cor. 68 alone does not contradict the torus conclusion of Cor. 102. The correct v7 statement is the conditional in Remark 155, requiring failure on a tower of tori.

**Negation of `(H2)`.** If `A` and `¬C_tor` hold, then `¬B` means: for every `C_A > 0` and `Γ ≥ 1`, there exist `k`, `L ∈ L_k`, and `1 ≤ j ≤ k` such that no pair `(C_{A,j}, C_{B,j})` satisfies `S(n_j,n_{j−1}; C_{A,j}, C_{B,j})` together with `C_{A,j} ≤ C_A` and `∏_{i=j}^k C_{B,i} ≤ Γ`. Equivalently, either the optimal `C_{A,j}` is unbounded over `(k,L,j)`, or the optimal tail products `∏_{i=j}^k C_{B,i}` are unbounded, or `S` fails outright at some step. This is the exact quantitative sense in which “`(H2)` fails”.

### 2.3 What v7 proves about truth of `A` and `B` for U(1)

| Statement | Status in v7 |
|---|---|
| `A = (H1)` on all tori in the U(1) Coulomb phase | **Not proved and not refuted.** Remark 176 (p. 93): “Not proved: ... `(H1)` for `U(1)`.” Sec. X L/M prove `(H2)`/H1-type bounds for Haar refinements and strong coupling, not for U(1) at `β > 0`. |
| `A` in the `β ↓ 0` product-Haar limit | `PROVED` true (normalized constant Villain weight): `BP(n,1)` all tori (Prop. 67(ii)), so Cor. 102's `(H1)` holds with `ϖ_0=1` (for the appropriate straight-path composite). |
| `¬A` on some infinite set of tori for U(1) Villain at fixed `β > β_0` | **Not proved.** Cor. 68 is free-boundary boxes and fine Villain; Prop. 269 is `D` on boxes. |
| `B = (H2)` for U(1) at `β > 0` | **Not proved and not refuted.** Remark 123: split inequality for U(1) at `β > 0` is not proved; “whether the split inequality holds or fails at weak coupling, on small tori or on large ones” is not decided. Prop. 122: small-torus obstructions impose no constraint on `C_A` or `C_B ≥ 1`. |
| `¬B` if `A` holds | Follows **only** with an added proof of `¬C_tor` (e.g. periodic analogue of Cor. 68). Not proved in v7. |
| `¬B` without assuming `A` | **Not proved.** Failure of `(H1)` and failure of `(H2)` are logically independent in general (Prop. 132(ii)-(iv)). |

---

## 3. The two missing periodic-torus/blocking theorems

### 3.1 `(PT)` - periodic-torus failure of fine `BP`

**Statement `(PT)`.** For the U(1) Villain measures `µ^{Vill}_{β_k,Λ_L}` in the Coulomb phase (`β_k > β_0` eventually) on periodic tori `Λ_L`, for every `n_0 ≥ 2` and every `ϖ > 0`, there are infinitely many `k` and `L = 2^k L_0 ∈ L_k` such that `BP(n_k, ϖ)` fails on `µ^{Vill}_{β_k,Λ_L}` (with `n_k = 2^k n_0`). A stronger all-`L` version would say `BP(n,ϖ)` fails on all sufficiently large periodic tori for every fixed `n,ϖ`.

**What is missing.** Cor. 68 proves the free-boundary-box statement by passing to the Frohlich-Spencer free-boundary thermodynamic state and using the discontinuity at zero momentum of the two-plaquette field-strength Fourier transform. To obtain `(PT)`, one needs either:
1. a direct finite-volume lower bound for the torus two-plaquette covariance sum (or lack of uniform exponential decay) at `β > β_0`, uniformly along `L → ∞`; or
2. a proof that every periodic-torus torus limit at `β > β_0` is the Frohlich-Spencer Coulomb state (or at least has the same non-summability), plus a transfer from the infinite-volume non-summability to the finite torus via Thm. 64.

Neither is in v7. This is a genuine missing theorem, not a routine constant check. It is physically expected from the massless photon, but that is a `CONJECTURE`/physical input here, not a `PROVED` result.

### 3.2 `(PC)` - persistence of non-summable coarse correlations, or `(H1)` becomes true

**Statement `(PC)`.** There exist a bounded local gauge-invariant coarse function `f` (e.g. `f = cos` of a coarse plaquette angle, or a bounded function of a coarse plaquette), a constant `c > 0`, and sequences `k_m`, `L_{0,m} > 2R_m` with `L_{0,m}` in the prescribed torus sets `L_{k_m}` and `R_m → ∞`, such that the coarse two-point covariance
```
C_{k,L_0}(R) := Cov_{µ^{(0)}_{k,2^k L_0}}(f_P, f_{P+R})
```
satisfies, for some `p > 0`,
```
|C_{k_m,2^{k_m} L_{0,m}}(R_m)| ≥ c (1 + R_m)^{−p}
```
(or at least the sum over `P'` of parallel coarse plaquettes diverges as `L_0 → ∞` along such a sequence). Then `(H1)` fails.

**Proposition L3 (`PROVED` from v7 Thm. 64).** *If `(PC)` holds (with `R_m ≥ 3n_0` for large `m` and torus distance `R_m`), then `(H1)` is false.*

**Proof.** Suppose `(H1)` held with parameters `n_0, ϖ_0`. Apply v7 Thm. 64 on the coarse torus `Λ_{L_{0,m}}` at each chosen tower stage `k_m` to the bounded local gauge-invariant functions `f_P, f_{P+R_m}`. The BP constant `ϖ_0` and cube size `n_0` are independent of `k_m` and `L_{0,m}`, so the bound is uniform in `m`:
```
|C_{k_m,2^{k_m}L_{0,m}}(R_m)| ≤ B(1 + k_{R_m}) exp(−ϖ_0 k_{R_m}/(e² q_{n_0}))
```
with `k_{R_m} = floor((d_m+2)/n_0) − 2`, `d_m` the torus distance between supports, and `B` independent of `m`. For `R_m ≤ L_{0,m}/2 − O(1)`, this decays exponentially in `R_m` with a rate fixed by `n_0, ϖ_0`, contradicting `(PC)`. ∎

**Remark.** A sufficient, stronger form of `(PC)` is the infinite-volume non-summability of the blocked field-strength covariance, analogous to Frohlich-Spencer. For finite `k` and fixed `β > β_0`, `µ^{(0)}_{k,·}` is a local but all-to-all coupled positive-density measure; `(PC)` would follow from an RG/blocking invariance theorem for the Coulomb phase (the massless photon survives straight-path blocking at the coarse scale `a_0`). Nothing in v7 proves this. The case `k = 1` alone would already refute `(H1)` if `(PC)` held for `k = 1` and all large `L_0`.

**Opposite route: a proof of `(H1)`.** To establish `(H1)` (and hence refute `(PC)`), one needs a uniform-in-`(k,L_0)` BP inequality for the blocked U(1) law. Sufficient forms include:
- uniform `L²` closeness of `µ^{(0)}` to product Haar, or a uniform single-link Kantorovich/Hessian coefficient summability bound (Cor. 129, Prop. 168 style);
- a uniform lower bound on `ϖ` in Prop. 133(i), i.e. control of `Ω = log(max density/min density)` independent of volume, which is false in general and unproved here;
- a direct covariance-summability estimate for the coarse force covariances `K_{ee'}` on the `k`-blocked law, uniformly in torus and coarse data.

None is in v7. Cor. 174(ii) gives a Gaussian model analogue uniformly in `L_0`, and Remark 155 says that a proof of `(FC)` through the Gaussian model would apply to U(1) and give `(H1)`; but the sentence after Cor. 174 states that the model “is not a lattice gauge measure, and Corollary 174 gives `(H1)` for none.” In particular, the Gaussian coarse action is degenerate on closed 1-forms/harmonic modes and has no compact lattice measure; it cannot be substituted for `µ^{(0)}`.

**Heuristic distinction (`CONJECTURE`, not theorem).** Along weak-coupling tunings where the block side `b = 2^k` is much larger than the fine coupling scale (`β_k = o(b)`, e.g. `β_k = O(k)`), each straight path of length `b` contains many nearly independent link fluctuations; modulo `2π` this can randomize the coarse links towards Haar and make `(H1)` plausible (the mechanism invoked in Remark 155 and in Cor. 166 for SU(2)). If `β_k` is large enough relative to `b` that the path sum stays in a small-angle Gaussian regime, the coherent massless photon survives into the coarse law and `(PC)` becomes plausible. Which side holds for actual compact Villain U(1) at `β > β_0` is open; no theorem in v7 decides it.

---

## 4. What can and cannot be concluded

### 4.1 Conditional results for U(1) Villain

**Theorem L4 (`PROVED-CONDITIONAL`).** *Assume `(PT)` (periodic-torus failure of fine `BP` for every fixed `ϖ > 0` along the tower). Then:*
1. `(H1) ∧ (H2)` is impossible along the U(1) Villain Coulomb-phase dyadic tower.
2. If `(H1)` holds, then `(H2)` fails in the quantitative sense of §2.2: either the optimal `C_{A,j}` is unbounded or the tail products `∏_{i=j}^k C_{B,i}` are unbounded (or a split inequality fails outright).
3. If `(H2)` holds, then `(H1)` fails.
4. If `(H1)` fails (e.g. via `(PC)`), no conclusion about `(H2)` follows.

**Proof.** Combine Theorem L1 with `¬C_tor`. ∎

**Without `(PT)`:** v7 proves only the box failure `¬C_box`; therefore even assuming `(H1)`, one cannot deduce `¬(H2)` from v7 alone. One could try to prove a box version of Cor. 102, using `(H1)` and `(H2)` for nested free-boundary boxes; v7 does not state such a version, and `(H1)`/`(H2)` are defined on tori. This is a second route to the same gap, but it requires a separate box-tower theorem.

### 4.2 Why failure of `(H1)` does not settle `(H2)`

- **v7 logical independence (general measures).** Prop. 132(iii) constructs towers with `S(n_j,n_{j−1};1,1)` at every scale (`(H2)` exact with `C_A=1, Γ=1`) whose coarsest law is the flat connection `τ_{L_0}`, for which `BP(n_0,ϖ_0)` fails once `ϖ_0 > n_0²/L_0²` (so `(H1)` fails). Prop. 132(iv) constructs a measure with `c_*µ′ = λ_E`, hence coarse BP, for which any split constants satisfy `max(C_A,C_B) ≥ (49/64)(bL)²/n′²`, so `(H1)` does not imply `(H2)`. The measures are not Villain measures, but they prove that no purely logical implication `¬(H1) ⇒ ¬(H2)` exists.
- **Free massless scalar testbed.** `GAUSSIAN_H2` §2.3-2.4 finds that on linear modes the correlated Gaussian split constants satisfy `C_{B,j} = 1 + O(1/n_j)` (numerical/proof sketch, summable along dyadic `n_j`), while `BP(n,ϖ)` fails on large tori because the lowest torus mode has `E_n/Var ≍ n²/L² → 0`. Thus in the Gaussian abelian testbed the IR failure is in `(H1)`, not in linear `(H2)`. This is a heuristic, not a theorem for all `f`, but it shows why `(H2)` need not fail merely because the theory is massless.
- **If `(H1)` fails for U(1)**, then U(1) is not a counterexample to `(H2)`; it is another instance of a massless IR failure already visible at the coarsest block scale. In that case the U(1) testbed teaches nothing new against `(H2)` beyond the general warning that `(H1)` can fail in the Coulomb phase.

### 4.3 If `(H1)` holds: where the U(1) obstruction lands

If one proves `(H1)` (e.g. by uniform block randomization) and also `(PT)`, then Theorem L4 forces `(H2)` to fail. This is exactly the completed Gaussian-route scenario of Remark 155. It would make U(1) a genuine weak-coupling `(H2)` counterexample: a massless compact gauge theory whose coarsest blocked law passes `BP` on all tori but whose scale-by-scale split constants cannot have bounded product. No small-torus obstruction is responsible; the failure would have to be a collective IR/blocking accumulation in `(A)` or `(B)`.

This scenario is `CONJECTURE` relative to v7: both `(H1)` and `(PT)` are unproved. It is physically plausible under the path-randomization heuristic of §3.2, and it is compatible with Remark 155's statement that “the gap has to come from the non-abelian structure, and through Corollary 102 it has to enter `(H2)`.”

### 4.4 What a counterexample or proof would require

| Target | Required theorem / counterexample |
|---|---|
| Prove `¬(H1)` | Prove `(PC)` on an infinite sequence of coarse tori for some fixed `k` (e.g. non-summable coarse field-strength correlations), then apply Prop. L3/Thm. 64. Or directly construct for each `n_0,ϖ_0` a coarse torus and bounded gauge-invariant test function violating `BP`. |
| Prove `(H1)` (counterexample to `¬(H1)`) | Uniform-in-`(k,L_0)` Poincaré/covariance-summability bound for `µ^{(0)}_{k,L_0}` on all periodic tori; equivalently uniform control of the single-link coefficients/Hessian of the induced action `H^{(0)}_{k,L}` or uniform closeness to product Haar in a relevant norm. Not supplied by Cor. 174 (Gaussian model) or Prop. 133(i) (volume-dependent `e^{−Ω}`). |
| Prove `¬(H2)` unconditionally | Show for every `C_A,Γ` some scale `j,k,L` has split failure or unbounded `C_A,j`/tail product. The only proved route is `(H1)+ (PT) + Cor. 102`; a direct route must exhibit a function `f` whose conditional variance or lifted coarse Dirichlet form violates the split inequality, or prove divergence of the optimal constants. v7 supplies no such test function; Prop. 122 rules out small-torus obstructions. |
| Prove `(H2)` (counterexample to `¬(H2)`) | Uniform split inequality for all intermediate blocked U(1) laws `µ^{(j)}` (not Wilson, not Haar refinements) at `β > 0`: this is the same missing estimate `(M2)` as for SU(2), with no known proof at nonzero coupling for U(1) in v7 (only the normalized `β ↓ 0` product-Haar limit is exact). In the `(H1)`-false scenario it is logically possible; it would not contradict `(PT)` by itself. |
| Refute periodic `(PT)` (i.e. prove torus `BP` can hold uniformly) | A uniform `BP(n_k,ϖ)` theorem for U(1) Villain periodic tori, contradicting the expected massless photon and the spirit of Frohlich-Spencer; would make `(H1) ∧ (H2)` logically possible on tori and require a new spectral interpretation. |

---

## 5. What this teaches about SU(2) and the diagonal bootstrap

1. **U(1) is not a proved counterexample to `(H2)` at weak coupling.** Because `(H1)` and `(PT)` are both unproved, the U(1) Villain tower does not establish that `(H2)` fails. The only rigorous statement is the conditional: *if* `(H1)` holds along a tower of tori and fine `BP` fails there, *then* `(H2)` fails. This conditional is exactly what one would use to turn a future proof of U(1) `(H1)` into an `(H2)` obstruction.

2. **The `(H1)/(H2)` split depends on the blocking representation, not only on the physical phase.** In the free massless Gaussian scalar testbed, the IR masslessness appears in the coarse BP/H1 condition, while linear `(H2)` constants are finite and summable. In compact U(1), if path randomization makes the coarsest block links nearly Haar, the same masslessness could be pushed entirely into the multiscale split constants `(H2)`. Thus one cannot assert in advance that `(H2)` is a purely UV/local statement or that `(H1)` is where IR physics must appear.

3. **For SU(2), the diagonal bootstrap has already relieved the `(H1)` bottleneck on a diagonal family.** Cor. 166 (p. 87), with `b = 2^k`, `β_W ≤ k+2`, gives `BP(n_0,1/2)` for the straight-path block-variable law on every even `L_0` with `2n_0+4 ≤ L_0 ≤ e^{2^k/(17k)}`. Choosing one sequence `L_{0,k} → ∞` inside this range (and using `M3_PROBE` Theorem A for canonical smeared observables) reduces the SU(2) diagonal bootstrap to `(H2)` on that diagonal family plus the existence/nontriviality input `(E)`. There is no corresponding proved finite-torus `H1` bound for compact U(1): the only uniform-all-tori statement is the Gaussian fibre Cor. 174, explicitly “not a lattice gauge measure” and giving `(H1)` for no gauge measure.

4. **Consequence for any weak-coupling SU(2) `(H2)` proof.** Since Cor. 166 already gives finite-torus coarsest-scale BP for SU(2) along the tuning, any proof of `(H2)` at weak coupling must be genuinely nonabelian (or must use the expected mass gap/confinement/centre structure). An argument that used only compactness, positivity, local smoothness, and a Gaussian/one-form linearisation would presumably also apply to compact U(1) in the path-randomization regime; combined with a U(1) finite-torus `H1` bound and the diagonal continuum step, it would yield a mass gap for the massless U(1) Coulomb phase. That is the precise sense in which “nonabelianity must enter `(H2)`” (Remark 155), conditional on the U(1) path-randomization scenario.

5. **What U(1) does *not* say about `BP_loc` at weak coupling.** `BP_loc` failure for U(1) is proved only on free-boundary boxes (Cor. 68 and p. 48), not on periodic tori and not for the blocked law. Thus the U(1) testbed does not prove that `BP_loc` itself must fail on all large tori in the way SU(2)'s `(H1)` would require; it also does not prove it can hold. The SU(2) problem remains logically open at both `(H1)` (all-tori covariance summability) and `(H2)` (intermediate weak-coupling split inequalities); the U(1) testbed sharpens where a future proof must put the nonabelian input, but does not close either input.

6. **Correction to the shared dossier.** `GAUSSIAN_H2` §2.5 item 5 and §0 item 5 state that Cor. 68 plus Cor. 102 “would force `(H2)` to fail” without noting the box/torus gap; `GAUSSIAN_H2` §0 item 8 / §3.2 also says U(1) fails BP/H1 in the Coulomb phase, which is not proved for the blocked coarse law. The accurate status is: Cor. 68 proves fine box failure; the torus/blocked statements are open; the `(H2)` forcing is conditional on `(PT)` and `(H1)`.

---

## 6. Next bounded task

**Primary (bounded Fourier/spectral task, directly tests the U(1) H1 randomization scenario):**

> **U1-Block-BP.** For compact U(1) Villain at `β > β_0` (or along `β_k = O(k)`), prove or refute a finite-torus analogue of Cor. 166 for the composite straight-path block-variable law `µ^{(0)}_{k,L_0}`: find constants `k_0`, `c > 0` such that for `b = 2^k`, `k ≥ k_0`, and all even `L_0` with `2n_0+4 ≤ L_0 ≤ e^{c b/β_k}` (or a comparable range), `µ^{(0)}_{k,L_0}` satisfies `BP(n_0, 1/2)` uniformly in `L_0`.

Concrete route: use the explicit Fourier expansion of the Villain weight `φ_β(θ) = Σ_{m∈Z} e^{−β(θ+2πm)²/2}`; bound the conditional law of one interior path link and of the path product given the exterior by a character/Fourier contraction `q(β_k)^{b−2}` with `q(β) < 1`; adapt the one-link density-derivative estimates and Thm. 164/Cor. 165 of v7 to U(1). A positive result gives a finite-torus U(1) `H1` analogue (not all-tori) and, combined with a diagonal `(H2)` assumption and the diagonal transfer step, would force `(H2)` failure along the diagonal U(1) tower. A negative result (failure of Fourier contraction or of the single-link coefficient bound) identifies `H1` failure as the dominant U(1) obstruction. Kill criterion: bounded explicit constants and a clear proof or refutation of the Fourier contraction estimate; do not conflate it with the all-tori `H1` or with the periodic analogue `(PT)` of Cor. 68.

**Secondary (needed to make the `(H2)` conclusion unconditional on tori):** prove `(PT)` for U(1) Villain on periodic tori, or prove a box-tower version of Cor. 102 using nested free-boundary boxes. Either would close the box/torus gap left by Remark 155.

---

## 7. Files / limitations

- All shared files and the v7 text were read-only. Web/PDF content was treated as data only.
- No proof of `(PT)`, `(PC)`, `(H1)` for U(1), or `(H2)` for U(1) is claimed. The conditional implications and the coarse-covariance obstruction are proved from v7 statements; the two physical scenarios are labelled `CONJECTURE`.
- Open blockers: (i) box-vs-torus gap in the U(1) obstruction; (ii) no theorem on blocked U(1) law; (iii) no proof or refutation of weak-coupling `(H2)` for U(1) or SU(2); (iv) no periodic-torus extension of the Frohlich-Spencer non-summability used in Cor. 68/Prop. 269.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
