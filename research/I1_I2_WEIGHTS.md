# State-dependent weights for (I1') and the (I2) channel margin

**Labels (strict):** `QUOTE` = verbatim/equation-level source text with locator; `PROVED` = complete elementary argument or exact finite algebra checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/samples only; `COUNTEREXAMPLE` = explicit finite model/kinematic identity refuting a proposed implication (not the actual Wilson theory unless stated); `OPEN`.

---

## 0. Bottom line

1. **`(I1)` remains `OPEN`.** `QUOTE` Smith (`sec06.tex:2851-2876`, `s06:rem:UVL`): the averaged ultraviolet localization estimate and the tower property do not imply the joining-scale history-weighted local insertion norm; that norm must come from the density/operator representative and its scalar cavities. The target of Opening 26 is the precise pointwise/weighted replacement `(I1')_varpi`.

2. **A state-dependent/sequential weight does exist in the weak (weighted-pointwise) sense, and is maximal.** `PROVED` finite-state characterization (§2, Theorem 2.1): for a coarse sigma-algebra `F_j` and a weight `w_j` independent of the coefficient `h`, weighted pointwise domination
   `w_j(ω)|E[h|F_j](ω)| <= C E|h|` for every bounded `F_{k+1}`-measurable `h`
   holds with sharp constant `C_WPD(w_j) = max_ω w_j(ω)/P(E_j(ω))`, where `E_j(ω)` is the `F_j`-state/atom containing `ω`. Hence the **maximal state-dependent weight** is the state probability
   `w_j^*(E) = P(E)` (`= ν_j(E)` on the state event `E`), and it satisfies `w_j^* |E[h|F_j]| <= E|h|` pointwise with `C=1`. It is sequential (computed from the Markov kernel by `P_j(E)=Σ_{E'⊂E}P_{j+1}(E')` or by transition likelihoods), resolves arbitrary fine subevents inside a fixed coarse geometry, and every universal weight satisfies `w_j <= C w_j^*`.

3. **But no admissible weight in the strong (non-degenerate) sense exists.** `PROVED` (§3):
   - Any universal weight must satisfy `w_j(E) <= C P(E)` (sharp: test `h=1_A` on a fine subevent `A⊂E`). A uniform positive lower bound `w_j >= c_0>0` therefore forces `C >= c_0/P(E)` for every state; on an `M`-state partition `C >= c_0 M`, and on a non-atomic `F_j` every universal weight is `0` a.e. (no strictly positive weight at all).
   - If the sequential weight is tower-normalized as a likelihood/density (`E[w_j]=1`, in particular any martingale `w_j=E[w_{j+1}|F_j]` with `E[w_N]=1`), WPD forces `C >= 1/κ_j`, where `κ_j=Σ_E P(E)^2` is the collision probability. On a uniform binary tree of depth `j`, `κ_j=2^{-j}`, so `C >= 2^j` grows without bound. The maximal atom-mass weight is only a supermartingale: `E[w_{j+1}^*|F_j] <= w_j^*`, with expectation `κ_j → 0`; normalizing it by `1/κ_j` multiplies its WPD constant by `1/κ_j`.

4. **Refinement obstruction, strengthened.** `PROVED` / `COUNTEREXAMPLE` finite Model B (`Z` prob `p_Z`, refined subevent `B⊂Z` prob `q`, geometry-fixed `w_Z`): the WPD constant is `w_Z/q → ∞` as `q↓0`, so no geometry-fixed weight works. A state-dependent weight `w(B)=q` succeeds with `C=1`, but then `min w <= q → 0`; on `B` the unweighted conditional expectation is `ε/q` while the weighted norm stays `ε`. Thus state-dependent weights escape the geometry-fixed obstruction **only** by becoming arbitrarily small on refined states; they cannot deliver an unweighted `(I1)` bound or any bound uniform over bad block fields.

5. **Exact `d_C<=5` subtraction and `(I2)` power margin.** `PROVED` exact algebra (§4; independently confirms and sharpens earlier working reports): with `s_j=aL^j`, `a=L^{-N}`, a residual of weighted order `w` contributes per step `β_N a^{w-5} s_j^{d_C-w}` up to logs. For `w=7`, after exact removal of `d_C<=5`, the remaining channels `d_C>=6` sum to
   `O(β_N a (log(1/a))^Q)`, i.e. raw pairing `O(a^{-1}(log)^Q)`, `σ=1<2`.
   Without exact subtraction, `d_C=4` gives `β_N a^{-1}` (raw `σ=3`, divergent) and `d_C=5` gives `β_N` (raw `σ=2`, critical, no margin). A consistently counted hypothetical `w=6` residual gives `d_C=6: β_N a N = β_N a log(1/a)` (raw `σ=1` with a log), **not** `O(β_N)` (`σ=2`); parity `w>=7` removes only the critical `d_C=6` logarithm, not the source of the power margin.

6. **Consumer chain unchanged.** Post-subtraction residual-OPE bound `C a^{-σ}(log)^Q` with `σ<2` gives `(IB)` with `γ=1+η`, `η=2-σ` (here `σ=1 ⇒ η=1, γ=2`; threshold `γ>1`, where `γ=2` gives `a log(1/a)`). The exact `d_C<=5` coincident subtraction and the extended `R_nu` OPE/`(I1)` inputs remain `OPEN`, so `(I2)`, Ward/stress `F3`, scalar `E1`, and Wightman reconstruction remain `PROVED-CONDITIONAL`/`OPEN`, not proved. Actual `(I1)`, `(I2)`, `E`, and the mass gap remain `OPEN`; no actual-Wilson counterexample is claimed.

---

## 1. Source anchors and definitions

### 1.1 Source quotes (`QUOTE`)

- Smith `sec06.tex:2867-2874` (`s06:rem:UVL`): (I1) is “the conditional expectations of the born coefficients in the joining-scale history-weighted local insertion norm of \eqref{s06:eq:joint-size}. The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.”
- Smith `sec06.tex:2581-2585` (`s06:eq:UVL`, Theorem `s06:thm:averaged-UVL`): `ν_{k+1}(1_{Ω^{loc}}|h_k^{lf}|+1_{(Ω^{loc})^c}|h_k|) <= C varpi(2g_k)^{1/2} n_1n_2 a_1a_2 e^{-δ_0 d_Ξ/s_k}`; “These are averaged bounds; no joining-scale conditional insertion norm is asserted here” (`sec06.tex:2602-2604`).
- Smith `sec06.tex:255-282`: history-weighted class: a large-field component active at scale `k` carries `varpi(g_k)` per scale-`k` cell relative to the complete majorant; `varpi(g)=exp(-c_varpi p(g))` tends to zero faster than every power (`sec06.tex:155-166`).
- Smith `sec06.tex:4802-4817` (`s06:eq:joint-size`): at bad block fields the joining factor in the local insertion norm is input `(I1)`; `||G_j||^{loc}_j <= C r^{-d_A-d_B}(1+|log μ r|)^{P_A+P_B}p(Ψ)` in the history-weighted class.
- Smith `sec07.tex:2241-2261, 2430-2468` (`s07:lem:parity-ward`, `s07:rem:IB`): `R_ν` starts at weighted order `7`; `A^χ_0 - (β_N/(2aD))Σ_xχ(ax)H_ν^{<=5}(x) = (β_N a^2/(2D)) a^4 Σ_xχ(ax) a^{-7}R_ν(x)`; remaining channel `d_C` contributes `β_N a^2 s_j^{d_C-7}` up to logs (`β_N a^2 s_j^{-1}` for `d_C=6`), summed `O(β_N a)`; residual OPE with coincident subtraction is not proved; `σ<2` is the needed bound.

### 1.2 Definitions

Let `0<=j<=k<N`. Let `F_j ⊂ F_{k+1}` be the coarse-graining filtration on a probability space `(Ω,P)` (finite in the exact models below). Let `h=h_k` be a bounded `F_{k+1}`-measurable born coefficient with averaged bound `E|h| <= M`; let `G_j = Σ_{k<j-m_0} T_{j:k+1}h_k`, `T_{j:k+1}h=E[h|F_j]`.

- **WPD** (weighted pointwise domination at level `j`): a positive weight `w_j` (independent of `h`, `F_{k+1}`- or `F_j`-measurable) satisfies `w_j(ω)|E[h|F_j](ω)| <= C E|h|` pointwise for every bounded `F_{k+1}`-measurable `h`.
- **Admissible sequential weight** (strong sense): a family `(w_j)` with (a) positivity and measurability independent of `h`; (b) WPD with constant `C` independent of the state/refinement; (c) sequential/tower structure - either state masses `w_j(E)=ν_j(E)`, or a normalized likelihood/martingale `w_j=E[w_{j+1}|F_j]`, `E[w_j]=1`; and (d) a non-degeneracy/lower bound `w_j >= c_0>0` (or at least `w_j` bounded below by a known history weight) so that the weighted bound implies the unweighted `(I1)` estimate required by the deterministic OPE coefficient extraction.
- **`(I1')_varpi`:** any pointwise weighted version of the joining-scale bound on all receiving states/histories; weak weighted bounds with vanishing weights are not automatically substitutes for unweighted `(I1)`.

---

## 2. State-dependent/sequential weight: characterization and maximal weight

### 2.1 Exact finite-state theorem - `PROVED`

**Theorem 2.1.** Let `Ω` be finite, `P>0` on singletons, `F_0⊂F_1⊂2^Ω`, and for `ω∈Ω` let `E_0(ω)` be the `F_0`-atom containing `ω`, with `p(ω)=P(E_0(ω))>0`. For any weight `w:Ω→(0,∞)` (not depending on `h`),
```
sup_{h F_1-meas, E|h|>0}  max_ω  w(ω)|E[h|F_0](ω)| / E|h|  =  C_WPD(w) := max_ω w(ω)/p(ω).
```
**Proof.** Upper bound: `|E[h|F_0](ω)| = |P(E_0(ω))^{-1}∫_{E_0(ω)}h dP| <= E|h|/p(ω)`, so `w(ω)|E[h|F_0](ω)| <= C_WPD(w) E|h|`. Lower bound: for each `ω`, let `A=A_1(ω)` be the `F_1`-atom containing `ω` (if `F_1` is full, `A={ω}`) and set `h=1_A`. Then `A⊂E_0(ω)`, `E|h|=P(A)`, and `E[h|F_0]=P(A)/p(ω)` on `E_0(ω)`; the ratio at `ω` is exactly `w(ω)/p(ω)`. Maximizing gives equality. `q.e.d.`

**Corollary 2.2 (maximal state-dependent weight; `PROVED`).**
- `w^*(ω)=p(ω)` satisfies `C_WPD(w^*)=1`, and every WPD weight obeys `w(ω) <= C p(ω)` pointwise. Thus `w^*` is the pointwise-maximal state-dependent weight, and `w^*` is automatically `F_0`-measurable (constant on each coarse state `E`), with `w^*(E)=P(E)`.
- In a Markov chain with transition kernels `κ_j`, `w_j^*(E)=ν_j(E)` is computed sequentially from the law/transition probabilities; **tower/supermartingale identity**:
  ```
  E[w_{j+1}^* | F_j](E) = (1/P(E)) Σ_{E'⊂E} P(E')^2 <= P(E) = w_j^*(E),
  ```
  with equality iff the transition from `E` is deterministic. Its mean is the collision probability `κ_j=Σ_E P(E)^2`.
- It handles every refinement: if `B⊂Z` has `P(B)=q`, then `w^*(B)=q`, so `w^*(B)|E[h|B]| <= ∫_B|h| <= E|h|`; the WPD constant does not blow up as `q↓0`.

### 2.2 What the maximal weight does not give - `PROVED` / `COUNTEREXAMPLE`

- At a state `E`, `w^*(E)=P(E)` gives only the trivial conditional bound
  `|E[h|E]| <= E|h|/P(E)`. The weighted bound `w^*(E)|E[h|E]| <= E|h|` hides this in the weight.
- The constant is sharp: take a fine event `A⊂E` with `P(A)=r` and `h=(M/r)1_A`; then `E|h|=M` and `E[h|E]=M/P(E)`, independent of `r`. The unweighted value is `M/P(E)` and the weighted value is `M`. On a state whose probability `P(E)<<1`, the unweighted bound degenerates like `1/P(E)`.
- In a non-atomic law on the receiving block field (e.g. Smith's one-step chart law is a non-degenerate Gaussian perturbation on the small-field chart, `sec06.tex:289-309`, hence non-atomic on open chart sets), `P(E)=0` for point states; the measurable analogue of `w^*` is only a local probability/density weight, and no strictly positive pointwise weight can satisfy WPD for all bounded `h` (§3.2). This is the exact abstract content of Smith's “original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.”

---

## 3. No admissible weight in the strong sense; refinement and tower no-go

### 3.1 Uniform lower bound kills admissibility - `PROVED`

**Proposition 3.1a (finite `M`-state partition).** Let `F_0` have `M` equal atoms of mass `1/M` (the most favorable case where `F_0` distinguishes fine states). If `w>=c_0>0` and WPD holds with constant `C`, then `w(E)<=C/M` for every atom, so `c_0 <= C/M`, i.e. `C >= c_0 M`. For fixed `C` and `c_0`, no weight can satisfy both once `M> C/c_0`. Exact checks: `M=2,4,...,64` in `checks.log` §3.

**Corollary 3.1b (non-atomic `F_0`; measure-theoretic form).** Let `(Ω,F,P)` be a standard probability space, `F_0⊂F_1` countably generated, and `w>0` an `F_1`-measurable weight independent of `h` satisfying WPD for all bounded `F_1`-measurable `h` (`w|E[h|F_0]|<=C||h||_1` a.e.). For every `E∈F_0` of positive probability and every `F_1`-event `A⊂E` with `P(A)>0`, taking `h=1_A` gives `w(ω)<=C P(E)` for a.e. `ω∈E`. On the non-atomic part of `F_0`, for a.e. `ω` there are `F_0`-events `E_m∋ω` with `P(E_m)↓0` (take finite intersections of a countable generator); hence `w(ω)<=C P(E_m)→0`, so `w=0` a.e. Thus no strictly positive weight exists at all on a non-atomic filtration. Scope: abstract probability + non-atomicity of the relevant conditional law (Smith's chart Gaussian law on open small-field charts; for bad-field persistent components the finite refinement models below already give the same uniform-in-`M` obstruction).

**Corollary 3.1c (unweighted `(I1)` is not obtained).** If `w` satisfies WPD universally, then `w(v)<=C P(E(v))`. A weighted bound `w(v)|G_j(v)|<=C M` divided by `w(v)` is at best `|G_j(v)|<=C M/P(E(v))`, and this is sharp by the spike `h=(M/r)1_A` above. To replace unweighted `(I1)` one needs `w` bounded below by a state-independent `c_0` (or by a known `varpi`-history weight), which Proposition 3.1a/b rules out uniformly.

### 3.2 Sequential/tower-controlled weights - `PROVED`

**Proposition 3.2 (collision-probability lower bound).** Suppose at level `j` the sequential weight is `F_j`-measurable, tower-normalized (`E[w_j]=1`, e.g. `w_j=E[w_N|F_j]` with `E[w_N]=1`, or a likelihood ratio of a normalized reference measure), and satisfies WPD with constant `C`. WPD implies `w_j(E)<=C P(E)` on each `F_j`-atom `E`. Hence
```
1 = Σ_E P(E) w_j(E) <= C Σ_E P(E)^2 = C κ_j,     so     C >= 1/κ_j.
```
For a uniform binary tree of depth `j`, `κ_j=2^{-j}`, so `C>=2^j`; on the nonuniform exact tree in `checks.py` (`κ_1=13/25`, `κ_2=11/50`, decreasing), `1/κ_j` increases. For a general unnormalized weight with mean `m_j=E[w_j]`, WPD gives `m_j<=Cκ_j`; if a lower bound `w_j>=c_0` is also required, then `c_0<=m_j<=Cκ_j`, so `κ_j>=c_0/C>0` is necessary, impossible along a refining sequence with `κ_j→0`. The atom-mass weight `w_j^*=P(E)` has mean `κ_j`; its normalized version `w_j^*/κ_j` has WPD constant `1/κ_j`. Thus **sequential tower control cannot produce a uniform admissible weight**: either one keeps the widespread supermartingale weight (which decays in mean like `κ_j` and vanishes on rare states), or one renormalizes it and the WPD constant blows up like `1/κ_j`.

### 3.3 Refinement no-go with state-dependent weights - `PROVED` / `COUNTEREXAMPLE`

Revisit report Model B. Let coarse geometry `Z` have probability `p_Z`, split `Z=B ⊔ (Z\setminus B)` with `P(B)=q`, and put on the fine fiber over `B` two halves of mass `q/2`; set `h=2ε/q` on one half and `0` elsewhere. Then:
- `E|h|=ε`, `E[h|F_0]=ε/q` on `B` (zero on `Z\setminus B`);
- a geometry-fixed weight `w_Z` constant on `Z` has WPD ratio `w_Z*(ε/q)/ε = w_Z/q`, so `C>=w_Z/q→∞` as `q↓0` (exact table in `checks.log` §2: `q=1/2,1/4,...,1/64` gives `C=2,4,...,64`);
- a state-dependent weight with `w(B)=q` has ratio `1`, i.e. succeeds weakly, but `min w<=q→0` and unweighted `|E[h|B]|=ε/q→infty`.
- If `w` is any WPD weight on fine states and `c_0` is required on `B`, then `c_0<=w(ω)<=C P(B)=Cq` forces `q>=c_0/C`; no fixed positive lower bound survives arbitrary refinement inside one geometry.
So the state-dependent weight is a weak escape from the geometry-fixed refinement obstruction, but it is **not admissible** for discharging `(I1)`; this refines report's geometry-fixed no-go rather than contradicting it.

### 3.4 Completion: weights depending on `h` are not admissible - `PROVED` logic

A weight allowed to depend on the coefficient `h` can always be chosen `w=ε/|G_j|` (or `w=ε/(|G_j|+δ)`), making the weighted inequality tautological while giving no unweighted bound: at a bad state where `|G_j|` is large, `w` is tiny and WPD/pointwise control says nothing about `|G_j|` itself. Admissibility must therefore require `w` independent of `h` (or uniform over the coefficient class); under that requirement, §2-§3 above gives the complete finite-state classification and no-go. Actual Wilson-specific extra structure (analyticity/density/cavity lower bounds) is outside the averaged-UVL+tower axioms and is exactly the missing input of Smith's remark; whether that structure can yield a genuine pointwise `(I1)` remains `OPEN`.

---

## 4. Exact `d_C<=5` subtraction and `(I2)` channel power count - `PROVED` algebra

Let `s_j=L^{j-N}=a L^j`, `j=0,...,N-1`, `a=L^{-N}` (odd `L>=3`); `β_N` is Smith's terminal coupling factor. For a residual `R_ν` starting at weighted order `w` (`R_ν=a^w W_w+...`, `W_w` a bounded local word of dimension `w`), the Ward source is
```
(β_N/(2aD)) Σ_x χ(ax) R_ν(x) = (β_N a^{w-5}/(2D)) · a^4 Σ_x χ(ax) W_w(x),
```
so the insertion prefactor is `β_N a^{w-5}` (`β_N a^2` for `w=7`, `β_N a` for `w=6`). By the dimension count of Smith Theorem `s06:thm:short-distance`(iii), the OPE coefficient of `W_w` against a dimension-4 frame field into a channel of dimension `d_C` has singularity `r^{d_C-w-4}`; smearing over a dyadic shell of radius `s_j` (4-volume `s_j^4`) gives
```
B_j(d_C; w) <= C β_N a^{w-5} s_j^{d_C-w} (1+log(1/s_j))^P.
```
(For `w=7` this is `β_N a^2 s_j^{d_C-7}`; for `w=6`, `β_N a s_j^{d_C-6}`.) Exact geometric sums (`checks.py` §4, 806 exact fraction checks across `L=3,5,7`, `N=1..8`):

| quantity | exact sum | consequence |
|---|---|---|
| `Σ_j s_j^{-1}` | `a^{-1} L(1-a)/(L-1)` | `w=7,d_C=6`: lattice total `β_N a L(1-a)/(L-1) <= β_N a L/(L-1)`, raw `σ=1` |
| `a^2 Σ_j s_j^{-2}` | `L^2(1-a^2)/(L^2-1) >= 1` | unremoved `d_C=5`: lattice total `>= β_N`, raw `Σs_j^{-2} >= a^{-2}`, `σ=2` critical |
| `a^2 Σ_j s_j^{-3}` | `a^{-1} L^3(1-a^3)/(L^3-1) >= a^{-1}` | unremoved `d_C=4`: lattice total `>= β_N a^{-1}`, raw `σ=3` |
| `a^2 Σ_j 1` | `a^2 N` | `w=7,d_C=7`: `<= β_N a`, raw `O(log)` (with logs `<= β_N a (log 1/a)^{P+1}`) |
| `a^2 Σ_j s_j^p`, `p>=1` | `a^2(1-a^p)/(L^p-1) <= a^2/(L^p-1)` | `w=7,d_C>=8`: lattice `O(β_N a^2)`, raw `O(1)` |

Channel table (lattice-scale total; logs suppressed except noted; raw pairing = lattice total divided by `β_N a^2`):

| `w` | `d_C=4` | `d_C=5` | `d_C=6` | `d_C=7` | `d_C>=8` |
|---|---|---|---|---|---|
| `w=7` | `β_N a^{-1}` (raw `σ=3`) | `β_N` (raw `σ=2`, no margin) | `O(β_N a)` (raw `σ=1`) | `O(β_N a^2 (log)^{P+1}) <= O(β_N a (log)^Q)` | `<= O(β_N a^2)` (raw `O(1)`) |
| `w=6` hypothetical | `β_N a^{-1}` (raw `σ=3`) | `β_N` (raw `σ=2`) | `β_N a N = β_N a log(1/a)/log L` (raw `N/a`, `σ=1` with log) | `O(β_N a)` (raw `O(a^{-1})`, `σ=1`) | `O(β_N a)` (raw `O(a^{-1})`, `σ=1`) |

**Conclusions (`PROVED` algebra).**
1. **Exact `d_C<=5` subtraction is load-bearing.** Without removing `d_C=4,5`, even a `w=7` residual yields raw `σ=3` (divergent `β_N a^{-1}` lattice total) from `d_C=4`, and raw `σ=2` (no margin, nondecaying `β_N`) from `d_C=5`. No parity/weight improvement changes these `d_C<w` totals: they equal `β_N a^{d_C-5}` independent of `w`.
2. **After exact removal, `w=7` gives `σ=1<2`.** Worst remaining channel `d_C=6` has raw `O(a^{-1})` (lattice `O(β_N a)`); `d_C=7` is logarithmic harmless; `d_C>=8` is `O(a^2)` lattice.
3. **Weight-6 correction confirmed.** If `R_ν=a^6 W_6`, both the Ward prefactor (`a^2→a`) and the singularity (`r^{d_C-11}→r^{d_C-10}`) shift; the critical `d_C=6` channel gives `β_N a N = β_N a log(1/a)/log L`, raw `O(a^{-1}log)`, still `σ=1<2`. The shortcut keeping the weight-7 singularity `s_j^{-1}` with prefactor `a` gives `a Σ s_j^{-1} = L(1-a)/(L-1) = O(1)` (raw `σ=2`) and is inconsistent (checked unequal at `L=3,5`, `N=2,4,6`). Parity `w>=7` removes only the `d_C=6` `N`-log factor (`log^{P+1}→log^P`), not a power of `a`.
4. **`(IB_γ)` threshold.** Under the producer bound `||I_j||_j <= C q_j β_N a s_j^{-2}`, `(IB_γ)` contributes `C q_j β_N a s_j^{γ-2}`. Summing: `γ<1` grows, `γ=1` is `O(1)` critical, `γ>1` vanishes (`1<γ<2`: `O(a^{γ-1})`; `γ=2`: `O(a log(1/a))`; `γ>2`: `O(a)`). A post-subtraction residual bound `C a^{-σ}(log)^Q` gives lattice `O(β_N a^{2-σ}(log)^Q)`, so `σ<2 ⇔ γ=3-σ>1`; here `σ=1 ⇒ γ=2` (`η=1`), comfortably inside the sufficient range. Exact finite checks in `checks.log` §5 for `γ=0.5,0.8,1.0,1.2,1.5,2.0,2.5`.

**Remaining open inputs (`OPEN`).** The OPE of `R_ν` against frame fields with exact coincident subtraction of all `d_C<=5` channels (H-OPE-ext(iii)), its coefficient singularity bound (H-OPE-ext(ii)), the extended dictionary/pointwise `(I1)` for `W_7=a^{-7}R_ν` and lower-mixing partners (H-I1-ext), and the complex-chart/localized assembly remain unproved in Smith. The algebra above is conditional on those inputs; it does not prove `(I2)`.

---

## 5. Connection to the consumer chain and reconstruction (`I2`)

- **`(I1)` → OPE Theorem 7.43 → short-distance/nontriviality:** state-dependent weight `w^*` only yields the weak `(I1')_varpi`-type bound with weight equal to coarse state probability; its degeneracy (`1/P(E)`) prevents supplying the deterministic pointwise jet/Taylor bound `|κ|<=C||G_j||^{ch,loc}_j` used in the proof of Theorem `s06:thm:ope`(b). Thus `(I1)` remains `OPEN`; the required input is the density/operator-representative scalar-cavity lower bound, not a tower weight.
- **`(I2)` → `(FT1)` → Ward/stress `F3` → scalar `E1` → Wightman reconstruction:** the exact channel count confirms that once the open residual OPE with exact `d_C<=5` coincident subtraction is supplied at `σ<2`, `(IB)` holds (`γ=3-σ>1`) and the conditional chain `(I2) ⇒ (FT) ⇒ Theorem 8.46 Ward/F3 ⇒ Theorem 9.21(ii) E1_scalar ⇒ Theorem 11.5 Wightman reconstruction (on H_0, scalar D_0)` is unchanged. Without the subtraction, no `σ<2` margin exists; without the residual OPE/dictionary inputs, `(I2)` is `OPEN`.
- **Status/RESULTS/OPEN_PROBLEMS mapping:** no public claim of actual-Wilson progress; findings are an abstract weight classification/no-go for `(I1')_varpi`, a sharpened finite refinement obstruction, and exact power-counting certification for `(I2)` conditional on the same open OPE/subtraction hypotheses already listed.

---

## 6. Reproducibility

- Script: the accompanying checks script (pure Python stdlib, no reads outside repo sources; deterministic, seeded).
- Log: the accompanying checks script - run from ``:
  `python3 the working archive > the working archive 2>&1`
- Result: **847 passed, 0 failed**. Coverage: Smith `sec06/sec07` phrase/label locators and prior-report presence; finite-state WPD characterization (exact rational random checks and necessity tests); Model B refinement table and state-dependent `w(E)=P(E)` equality; `M`-state uniform lower-bound obstruction; binary-tree collision-probability and supermartingale checks; nonuniform tree; nested-event sharpness; exact channel geometric sums (`L=3,5,7`, `N=1..8`), low-channel divergences/criticality, weight-6 corrected vs wrong shortcut, log-factor bound, `(IB_γ)` threshold numerics, and subtraction-dominance ratios.

---

## 7. Status table

| Item | Result | Label |
|---|---|---|
| Smith `(I1)` pointwise joining-scale history-weighted local norm | Not implied by averaged UVL+tower; needs density/operator representative and scalar cavities | `QUOTE` / `OPEN` |
| Universal state-dependent WPD weight characterization | `C_WPD(w)=max_ω w(ω)/P(E_j(ω))`; maximal weight `w^*(E)=P(E)` achieves `C=1`; sequential/supermartingale, mean `κ_j` | `PROVED` |
| Geometry-fixed weight / refinement `B⊂Z` | WPD constant `w_Z/q→∞`; fixed weight impossible | `PROVED` / `COUNTEREXAMPLE` (finite model) |
| Admissible uniform weight (lower bound `c_0>0`, independent of `h`) | Impossible: finite `M` states need `C>=c_0 M`; non-atomic `F_0` forces `w=0` a.e.; tower-normalized `E[w]=1` needs `C>=1/κ_j` (`2^j` on binary tree) | `PROVED` no-go |
| State-dependent weight as substitute for unweighted `(I1)` | Gives only `|E[h|E]|<=E|h|/P(E)`, sharp via spike `h=(M/r)1_A`; not admissible | `PROVED` / `COUNTEREXAMPLE` |
| Exact `d_C<=5` removal for `w=7` | Remaining `d_C>=6` sum `O(β_N a log^Q)`, raw `σ=1<2`; unremoved `d_C=4,5` give raw `σ=3,2` | `PROVED` algebra; `d_C<=5` subtraction `OPEN` |
| Hypothetical `w=6` consistent count | `d_C=6` gives `β_N a N` (raw `σ=1` with log), not `O(β_N)` (`σ=2`); parity removes log only | `PROVED` algebra |
| `(IB_γ)` threshold | `γ>1` sufficient (`γ=1` critical, `γ<1` fails); post-subtraction `σ<2 ⇔ γ=3-σ>1` | `PROVED` algebra |
| Actual Wilson `(I1)`, `(I2)`, `E`, mass gap, Wightman reconstruction | Unchanged; `(I1)`, `(I2)` `OPEN`; reconstruction conditional on `E+I2` | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
