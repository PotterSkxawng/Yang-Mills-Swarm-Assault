# report - E1 Exploit-Recent: Opening 32 / R10 weighted `(I1')_varpi` - exact admissibility classification, density-floor criterion, sequential martingales, `d_C≤5` subtraction and channel-power/window theorem

**Slot:** report (E1 Exploit-Recent, Opening 32 / R10) · **Date:** 2026-12-23
**Reproducibility:** `the working archive` (pure Python 3 stdlib; exact `Fraction` arithmetic plus certified rational `ln` enclosures; deterministic; writes only `tables/*.csv` in this slot) → `the working archive`: **14,839 passed, 0 failed**. Tables: `tables/channel_table.csv`, `tables/kappa_thresholds.csv`, `tables/eta_window_table.csv`, `tables/b4_hom_table.csv`, `tables/tower_example.csv`.

**Labels (strict):** `QUOTE` = source text with locator; `PROVED` = complete elementary proof or exact finite algebra/representation computation checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/sample only; `COUNTEREXAMPLE` = explicit finite/abstract model or kinematic identity refuting a proposed implication (**not** a counterexample to the actual 4D SU(2) Wilson measure unless stated); `OPEN`. Every actual-Wilson step discussed below remains `OPEN`; the Clay problem remains unsolved.

---

## 0. Verdict card

| # | Result | New element vs report platoon | Label |
|---|---|---|---|
| 1 | Finite-state admissibility duality: for an `F_j`-measurable weight `w`, `C(w)=max_{A∈Atoms(F_j)} max_{ω∈A} w(ω)/ν(A)`; admissible iff `w(ω)≤Cν(A_j(ω))`; unique maximal weight `w_*=ν(A_j(ω))` with `C=1`; every admissible weight is `w=w_*·b`, `0≤b≤C` | Self-contained proof + exact enumeration checks | `PROVED` (finite/atomic) |
| 2 | Coarse-history/geometry weights (`H⊂F_j`): `C(w)=max_Z w_Z/min_{A⊂Z}ν(A)`; no positive `H`-fixed weight survives refinement (Model B, `m`-fold factor `m`, binary tree `2^{d-m}`) | Exact criterion + checks | `PROVED` / `COUNTEREXAMPLE` (finite/abstract) |
| 3 | Atom-mass density floor criterion: a prescribed weight `w` gives weighted pointwise `(I1')_varpi` for all `h` with `ν|h|≤ε` iff `w(A)≤Cν(A)` on every conditioning atom; a floor family `w_j≥c s_j^κ(log(1/s_j))^K` is feasible iff `min_A ν(A) ≥ (c/C)s_j^κ(log(1/s_j))^K`; on a non-atomic law every strictly positive admissible weight is `0` a.e. | Equivalence + continuum form + exact threshold for floor families | `PROVED` (finite/abstract); actual Wilson density floor `OPEN` |
| 4 | Sequential/tower: `p_j(ω)=ν(A_j(ω))` is a **strict supermartingale** (`E[p_{j+1}‖F_j]=p_j·CP_{j,j+1}≤p_j`); the unique maximal tower-controlled ν-martingale admissible weight is `q_{j,N}=E[p_N‖F_j]=ν(A)CP_{j,N}` (`C=1`, `q≤p`); normalized martingale needs `C≥1/κ_j`, `κ_j=Σ_Aν(A)^2` (`C≥2^j` on binary tree) | Corrects report “martingale” wording; explicit tower + collision-probability theorem/checks | `PROVED` (finite tower) |
| 5 | Exact channel summation: with `s_j=a L^j`, `a=L^{-N}`, residual order `w`, channel dimension `d`, floor-loss exponent `κ≥0`, raw post-Ward pairing is `Raw=a^{w-7}S(d-w-κ)`, `S(q)=Σ_j s_j^q=(1-a^q)/(L^q-1)` (`q≠0`), `S(0)=N`; hence exact `σ(w,d,κ)=max(7-w, 7-d+κ)` with critical log only at `d=w+κ` | Unified closed form, exact constants, fractional-κ exact checks | `PROVED` algebra (conditional on `(H-OPE-ext)` for actual `(I2)`) |
| 6 | Minimal subtraction theorem: after a downward-closed subtraction of all channels `d≤m`, `σ<2` for all remaining channels iff `w≥6` and `m≥floor(5+κ)`; leaving `d=m` gives `σ≥2`. At `κ=0`, `{d_C≤5}` is the unique minimal subtraction set; `w≥7` parity buys only removal of the `d_C=6` critical logarithm; `d_C=0,4,5` unremoved give `σ=7+κ,3+κ,2+κ` independent of `w` | Exact minimality including `κ` and log gain; partial-suppression thresholds `θ>5-d+κ` | `PROVED` algebra |
| 7 | `B_4` parity certificates: `dim Λ²R⁴=6`, `dim V_4=21`, `dim V_5=120`; `(V_4)^{B_4}=1`, `(V_5)^{B_4}=0`; `χ_{V_4}(-I)=+21`, `χ_{V_5}(-I)=-120`; `Hom_{B_4}(Sym^mR⁴⊗R⁴,V_4)=(0,3,0,12)`, `…,V_5)=(3,0,26,0)` for `m=0..3`; parity minima `7,6,7,6,7`. The even-dimensional representation `Λ²R⁴` (dimension 6) is not excluded by central-inversion parity, so the parity lemma does not forbid an even `d_C=6` channel | Exact 384-element character computation + representation observation | `PROVED` (finite rep theory); occurrence of `Λ²` in the `R_ν`-frame OPE `OPEN` |
| 8 | Exact consumer tolerance window for floor `w_j≥c s_j^κ(log(1/s_j))^K` and channel log power `P`: with `δ=1-η-κ`, per-step `(IB_η)` holds for all scales iff `δ>0` (any fixed `P-K`), or `δ=0` and `P≤K`; fails if `δ<0` or (`δ=0`, `P>K`). Hence `κ<1` is necessary/sufficient for a nonempty window; the exact window is `(0,1-κ]` if `P≤K` and `(0,1-κ)` if `P>K` (in particular open `(0,1-κ)` for worst-case `P>0,K=0`, correcting the unqualified closed-endpoint reading of report/§2.3) | Exact endpoint/log correction + sharpness in the deterministic channel model | `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)+exact subtraction+floor` |
| 9 | Per-step vs sum-only distinction: a summed `(FT1)` remainder bound is strictly weaker than per-step `(IB_η)`. Exact example `L=4,N=4,η=1/2`: a loss spike at the coarsest scale requires `A≤128` per step but `A≤1920` for the sum (factor 15 dilution) | Explicit exact counterexample to replacing per-step by summed | `PROVED` (deterministic channel model) |
| 10 | Downstream chain unchanged and still conditional: `(H-I1-ext)+(H-OPE-ext)+exact d_C≤5 subtraction+floor κ<1` ⇒ `(IB_η)` ⇒ `(FT1)` ⇒ Ward/stress (`thm:ward`, scalar-sector probes only) ⇒ `F3` ⇒ scalar `E1` (needs `E`) ⇒ scalar-`D_0` Wightman reconstruction; actual Wilson `(I1),(I2),E`, mass gap `OPEN` | Quantifier audit + endpoint correction | `PROVED-CONDITIONAL` / `OPEN` |

**Bottom line.** Opening 32's algebraic/abstract content is now closed: the admissibility classification is exact (only the atom-mass/likelihood weight `w_*=ν(A_j)`, and under tower control only its martingale projection `q_{j,N}`), no non-degenerate/history/geometry/floor weight follows from averaged UVL+tower without a density floor, `d_C≤5` subtraction is the unique minimal subtraction for `σ<2`, and the consumer window is exactly `κ<1` with endpoint `η=1-κ` governed by `P≤K`. What remains `OPEN` is precisely the analytic input Smith already names: the extended dictionary `(I1)`/`(H-I1-ext)`, the `R_ν`-frame OPE with exact coincident subtraction of all `d_C≤5` channels `(H-OPE-ext)`, and the density/operator-representative lower bound for actual 4D SU(2) Wilson. No claim of actual-Wilson progress is made.

---

## 1. Source anchors and notation

### 1.1 Source quotes (`QUOTE`, Whitespace-normalized; `checks.py` §1)

- Smith `s06:rem:UVL` (`sec06.tex:2851-2876`): “The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.”
- Smith `s06:thm:averaged-UVL` (`sec06.tex:2573-2606`): averaged bound `ν_{k+1}(1_{Ω^{loc}}|h^{lf}|+1_{(Ω^{loc})^c}|h|)≤Cϖ(2g_k)^{1/2}n_1n_2a_1a_2e^{-δ_0d_Ξ/s_k}`; “These are averaged bounds; no joining-scale conditional insertion norm is asserted here.” The history-weighted class attaches `varpi(g_k)` per large-field scale-`k` cell (`s06:eq:varpi`, `sec06.tex:155-166,255-282`).
- Smith `s07:lem:parity-ward` (`sec07.tex:2241-2261`) and `s07:rem:IB` (`sec07.tex:2430-2469`): order-zero residual of `R_ν` starts at weighted order `≥7` with prefactor `β_N a^2/(2D)`; first order starts at `6` with extra factor `L^{j+1-N}`. Dimension-`d_C` channel contributes `β_N a^2 s_j^{d_C-7}` up to logs (`s_j^{-1}` for `d_C=6`); summed `O(β_N a)` up to logs. Proof needs the `R_ν`-frame OPE with coincident subtraction, equivalently a bound `C_π a^{-σ}(1+log(1/a))^Q` with some `σ<2`; “This is not proved here: the dictionary of Theorem `s06:thm:ope` … does not contain `R_ν`, and that theorem itself takes the input `(I1)`.”
- Smith `s07:def:FT` / `s07:prop:FT` (`sec07.tex:1984-2028,2098-2108`): `(FT1)` requires some `η∈(0,1)`; `(IB)` is `|Cov_{μ_a}(F_π,D_j)|≤C_{π,η}‖χ‖_{C^3} L^{(1+η)(j-N)}‖I_j‖_j/‖χ‖_∞`; producer bound `‖I_j‖_j≤C q_j β_N a s_j^{-2}‖χ‖_∞`, `q_j≥1` (`s07:thm:producer`). Ward/stress `thm:ward` is for scalar-sector probes only.

### 1.2 Setup

Fix a finite probability space `(Ω,F,ν)` with `ν(ω)>0` for every `ω`, and a filtration `F_0⊂F_1⊂…⊂F_N⊂F` (coarse to fine; Smith's decreasing `G_k` is the reverse indexing). Write `Atoms(F_j)` for the atoms of `F_j`, `A_j(ω)` for the atom containing `ω`, and
```
p_j(ω) := ν(A_j(ω)) > 0,      κ_j := Σ_{A∈Atoms(F_j)} ν(A)^2 = E_ν[p_j]   (collision probability / purity).
```
Let `h` be a bounded `F_l`-measurable coefficient (`l≥j`, in applications `l=k+1`), with averaged bound `ν|h|≤ε` (`ν:=ν_N`); let `G_j=Σ_{k<j-m_0}T_{j:k+1}h_k`, `T_{j:k+1}h_k=E[h_k|F_j]`.

**Weighted pointwise domination (WPD) at level `j`.** A positive `F_j`-measurable weight `w_j`, independent of `h`, is `(C,j)`-admissible if for every bounded `F_l`-measurable `h` (`l≥j`) and every `ω∈Ω`,
```
w_j(ω) |E_ν[h|F_j](ω)| ≤ C ν|h|.                     (WPD)
```
`(I1')_varpi` is the corresponding pointwise weighted replacement of Smith's joining-scale history-weighted bound; converting a weighted bound into the unweighted deterministic pointwise control used for OPE coefficients requires a lower bound/floor on `w_j` on the bad receiving states.

---

## 2. Admissibility classification of weights (finite/atomic core and continuum boundary)

### 2.1 Theorem A1 - exact finite-state constant and unique maximal weight (`PROVED`)

**Theorem A1.** Let `w:Ω→(0,∞)` be `F_j`-measurable and independent of `h`. Then
```
C(w,j) := sup_{h F_l-meas, l≥j, ν|h|>0} max_{ω}  w(ω)|E_ν[h|F_j](ω)| / ν|h|
        = max_{A∈Atoms(F_j)}  max_{ω∈A} w(ω)/ν(A).
```
Consequently:
1. `w` is `(C,j)`-admissible iff `w(ω) ≤ C ν(A_j(ω))` for every `ω∈Ω`.
2. The **unique maximal** admissible weight is the atom-mass weight `w_*(ω)=ν(A_j(ω))=p_j(ω)`, with `C(w_*,j)=1`; every admissible `w` factors as `w=w_*·b` with `0≤b≤C(w,j)`.
3. The supremum is attained on each atom `A` by the spike `h=1_A/ν(A)` (which is `F_j`-measurable, `ν|h|=1`, `E[h|F_j]=1_A/ν(A)`).

**Proof.** (≤) On atom `A`, `|E[h|F_j](ω)|=|ν(h1_A)|/ν(A)≤ν(|h|1_A)/ν(A)`, so `w(ω)|E[h|F_j](ω)|≤(max_A max_A w/ν(A))ν(|h|1_A)`; summing/maximizing over atoms gives `≤C(w,j)ν|h|`. (≥) Take `A=A_j(ω_*)` maximizing `w(ω_*)/ν(A)` and `h=1_A/ν(A)`: `ν|h|=1` and `w(ω_*)|E[h|F_j](ω_*)|=w(ω_*)/ν(A)`. ∎

`checks.py` §2 verifies this on 6 rational partitions (including exhaustive grid tests for small partitions), spike attainment, rigidity `w≤Cw_*`, and canonical constant `1`.

### 2.2 Theorem A2 - coarser history/geometry weights (`PROVED` / `COUNTEREXAMPLE` finite model)

Let `H⊂F_j` be a coarser sigma-algebra with atoms `Z` (a “coarse history geometry” or `varpi`-product constant on history-label fibers), and let `w` be `H`-measurable with value `w_Z>0` on `Z`. Then
```
C(w,H)= max_{Z∈Atoms(H)}  w_Z / min{ ν(A) : A∈Atoms(F_j), A⊂Z }.
```
If an `H`-atom `Z` contains `F_j`-atoms of arbitrarily small mass, `C(w,H)=∞` for every `w_Z>0`. In particular:
- **Model B (one-step refinement).** Split `Z` by `B⊂Z` with `ν(B)=q`, set `h=(ε/q)1_B`; then `ν|h|=ε`, `E[h|F_j]=h=ε/q` on `B`, and `w_Z·sup_Z|E[h|F_j]|=w_Zε/q>Cε` iff `q<w_Z/C`. Exact threshold `C≥w_Z/q`.
- **`m`-fold equal refinement** inside an `H`-atom of mass `p_Z`: the coarse atom-mass weight `w_Z=p_Z` suffers exact factor `C=m`; the worst case is `m` and it exceeds any fixed `C` once `m>C`.
- **Binary refinement tree** of depth `d` with a weight fixed at depth `m<d`: exact factor `2^{d-m}` (the immediately preceding level always fails by `2`).
- **Dyadic diffuse toy** (`ν` Lebesgue on `[0,1]`, `G_n` dyadic, `h_n=2^n1_{[0,2^{-n})}`): `ν|h_n|=1`; atom-mass weight `2^{-n}` gives weighted value `1`; density weight `ρ≡1` gives `2^n→∞`; a weight equal to cell mass at coarse depth `m<n` gives `2^{n-m}→∞`.

`checks.py` §2 verifies the coarse criterion on three multi-block partitions, Model B exact tables, factors `m=2,3,5,10,100`, binary trees `d≤8`, and dyadic `n≤12`. These are **abstract finite models**, not counterexamples to actual Wilson: they show that averaged UVL+tower cannot yield a geometry-fixed weight.

### 2.3 Theorem A3 - atom-mass density-floor criterion and floor families (`PROVED` abstract; actual Wilson floor `OPEN`)

**Corollary A3 (equivalence with a density/atom floor).**
1. A prescribed `F_j`-measurable weight `w` supports `(WPD)` for all bounded `h` with `ν|h|≤ε` iff `w(A)≤Cν(A)` on every `F_j`-atom `A` - i.e. iff `w` is dominated by `C` times the atom mass. Thus a **floor** `w_j≥f_j` on all receiving atoms is achievable with some admissible weight iff
   ```
   min_{A∈Atoms(F_j)} ν(A) ≥ f_j / C.                       (density floor)
   ```
   Writing `f_j=c s_j^κ (log(1/s_j))^K` (`κ≥0`, `K∈R`), the condition is `min_A ν(A) ≥ (c/C)s_j^κ(log(1/s_j))^K`. For `κ>0` this is weaker than a constant atom floor (since `s_j<1`), but it is still a power density floor; `κ=0` is a uniform floor; `K>0` strengthens it by a logarithmic factor.
2. **No uniform/polynomial floor from averaged data.** If `h` may concentrate on a subevent `B` inside an atom with `q=ν(B)`, taking `h=(ε/q)1_B` gives weighted value `w·ε/q`, so any floor `f_j` is defeated by `q<f_j/C`. Exact check (`checks.py` §2): `L=4,N=6,κ=1/2,c=1,C=10`, `j=0` gives `s_0=4^{-6}=1/4096`, `f_0=s_0^{1/2}=1/64`; with `q=1/1000`, `f_0/q=15.625>10`.
3. **Non-atomic no-go (`PROVED` abstract).** On a standard non-atomic probability space there is no strictly positive `F_j`-measurable weight `w` that is universal-admissible: pick `t>0` with `ν({w>t})>0`, a density point `ω_0`, balls `B_n→ω_0` with `ν(B_n)→0` and `ν({w>t}∩B_n)/ν(B_n)→1`, and `g_n=ν(B_n)^{-1}1_{B_n}` (`ν|g_n|=1`); then `w|g_n|>t/ν(B_n)→∞` on positive measure. A measurable density weight is admissible only relative to a reference `μ` with a cell floor `μ(cell)≥δ>0`: the likelihood ratio `Z_j=dν_j/dμ_j` has `C=1/δ`, and its sequential version is a `μ`-martingale; in the continuum `δ→0`.
4. **Reference-measure/likelihood form (`PROVED` finite / `PROOF SKETCH WITH GAPS` continuum sup norm).** For `ν≪μ` on `F_j`-cells, `Z_j(ω)=dν_j/dμ_j(ω)=ν(A_j(ω))/μ(A_j(ω))` satisfies `E_μ[Z_j|F_i]=Z_i` (`i≤j`) and `Z_j` is `(1/δ_min,j)`-admissible, `δ_min=min_cells μ(cell)`. This is the finite shadow of a local density/bounded-oscillation estimate; for Smith's chain the missing input is a local density/cell-volume lower bound on the bad block fields (`s06:rem:UVL`).

**Reading for `(I1')_varpi`.** The atom-mass weight `w_*=ν(A_j)` makes the weighted bound tautological (`Σ_Aν(A)|E[h|F_j](A)|≤ν|h|`) and carries no unweighted pointwise information; every floor that would convert it to unweighted `(I1)` requires the density floor above. Actual Wilson `(I1')_varpi` remains `OPEN`.

### 2.4 Theorem A4 - sequential/tower weights and strict supermartingale correction (`PROVED` finite tower)

Define `p_j(ω)=ν(A_j(ω))`.

**Proposition A4 (atom-mass tower identity and maximal martingale).**
1. For `F_j⊂F_{j+1}`, an atom `A∈Atoms(F_j)`,
   ```
   E_ν[p_{j+1}|F_j](A) = (1/ν(A))Σ_{B∈Atoms(F_{j+1}), B⊂A} ν(B)^2
                        = ν(A) · CP_{j,j+1}(A) ≤ ν(A)=p_j(A),
   CP_{j,j+1}(A):=Σ_{B⊂A}(ν(B)/ν(A))^2 ∈ [1/m_A,1],
   ```
   with equality iff `A` has a single positive child. So `(p_j)` is a **strict supermartingale**, not a martingale; its mean is `E[p_j]=κ_j=Σ_Aν(A)^2`.
2. Fix terminal depth `N`. For `j≤N` and `A∈Atoms(F_j)`, define
   ```
   q_{j,N}(A) := E_ν[p_N|F_j](A) = ν(A) CP_{j,N}(A) ≤ p_j(A),
   CP_{j,N}(A) = Σ_{B∈Atoms(F_N),B⊂A} (ν(B)/ν(A))^2.
   ```
   Then `(q_{j,N})_{j≤N}` is a ν-martingale (`E_ν[q_{l,N}|F_j]=q_{j,N}`), `q_{j,N}` is admissible with `C=1`, `q_{N,N}=p_N`, and any nonnegative ν-martingale `W` with terminal bound `W_N≤C p_N` satisfies `W_j≤C q_{j,N}`. Thus `q_{j,N}` is the **unique maximal tower-controlled sequential admissible weight**. Moreover `q_{j,N}/p_j=CP_{j,N}`, and an `m`-way balanced refinement at the terminal level gives `q_{j,N}(A)=ν(A)/m`.
3. **Collision-probability lower bound.** Any `(C,j)`-admissible `F_j`-weight has `E[w]≤Cκ_j`; if `w≥f_j` then `κ_j≥f_j/C` and every atom mass `≥f_j/C`. If a sequential weight is normalized `E[w_j]=1` (likelihood martingale), `C≥1/κ_j`; on the uniform binary tree `κ_j=2^{-j}`, so `C≥2^j` grows without bound. On a refining cascade with chosen-child probability `q_min`, a depth-`N` floor `c` requires `N≤N_max(c,q_min)=floor(log(1/c)/log(1/q_min))`.
4. **Likelihood-ratio martingale is not admissible at fine atoms.** For `L_j=dν̃/dν` on `F_j`-cells, `L_j(A)=ν̃(A)/ν(A)` does not decay with `ν(A)`; on `n` equal atoms with `L≡1`, `C(L)=n`; for a tilted law with `max L=2` on `n=16` atoms, `C=32`.

`checks.py` §3 verifies all identities on the explicit 11-leaf, 4-level rational tower (`tables/tower_example.csv`; `F_1` block of mass `5/12` has `q_{1,3}=13/120`, `p_1=5/12`, `CP=13/50`), exact martingale relations, strictness under splitting, `E[p_N]=κ_N`, likelihood-ratio constants, binary-tree collision probabilities, refinement cascades, and `m`-way refinement.

**Weight classification conclusion (`PROVED` finite/atomic):**
- **Exists:** the canonical state-dependent weight `p_j=ν(A_j)` (maximal without tower constraint) and its tower martingale projection `q_{j,N}=E[p_N|F_j]` (maximal among sequential/tower-controlled weights); both have `C=1`, are lower-unbounded, and give only tautological/weak weighted control.
- **Does not exist:** any positive coarse-history/geometry weight, any uniformly positive weight, any power/log floor weight `w_j≥c s_j^κ(log)^K`, any nonzero-mean normalized martingale weight with `C` uniform in depth - absent the density/atom floor `ν(A_j)≥f_j/C`.

**Erratum to report.** report §0 row 5 (and §2.3) calls the atom-mass weight `w_i=ν(A_i)` “a martingale under refinement”; it is a **strict supermartingale** under `ν` whenever atoms split (report/229/232/233/291 agree). The unique martingale is `q_{j,N}=E[p_N|F_j]`, equal to `p_j` only if there is no splitting down to `N`.

---

## 3. Exact `d_C≤5` subtraction and channel-power theorem

### 3.1 Per-step contribution with a weight floor loss

Let `a=L^{-N}`, `s_j=aL^j=L^{j-N}` for `j=0,…,N-1` (odd `L≥3`; identities hold for any integer `L≥2` and exact-fraction `L` perfect powers). Let `R_ν=a^w W_w+…` be a residual starting at weighted order `w` with `W_w` a bounded local word of dimension `w`. The Ward source prefactor is `β_N a^{w-5}/(2D)` (`β_N a^2` for `w=7`, `β_N a` for `w=6`). A channel of dimension `d` contributes `r^{d-w-4}` in the `W_w`-frame OPE; smearing over a 4-volume shell radius `s_j` gives per-step
```
B_j(w,d;κ,K) = C β_N a^{w-5} s_j^{d-w-κ} (1+log(1/s_j))^{P-K},       (3.1)
```
where the factor `s_j^{-κ}(log(1/s_j))^{-K}` is the inverse of a floor `w_j≥c s_j^κ(log(1/s_j))^K` (`κ≥0`, `K∈R`; `κ=K=0` is the unweighted case), and `P≥0` is the channel coefficient log power. The **raw** post-Ward pairing (dividing by the Ward prefactor `β_N a^2/(2D)`, as in Smith's `C_π a^{-σ}(1+log(1/a))^Q`) is
```
Raw(w,d;κ) = a^{w-7} S(d-w-κ),      S(q) := Σ_{j=0}^{N-1} s_j^q.                (3.2)
```

### 3.2 Theorem B1 - unified exact sum and exponent (`PROVED` algebra)

For any real `q≠0` with `L^q≠1`, the geometric sum is
```
S(q) = Σ_{j=0}^{N-1} L^{q(j-N)} = (1 - a^q)/(L^q - 1),        S(0)=N.           (3.3)
```
Let `m:=w+κ-d` (so `q=-m`). Then
```
d < w+κ  (q<0):   Raw = a^{-(7-d+κ)} · (1-a^{m})/(1-L^{-m}),       m=w+κ-d>0;
d = w+κ  (q=0):   Raw = a^{-(7-w)} · N = a^{-(7-d+κ)} N;
d > w+κ  (q>0):   Raw = a^{-(7-w)} · (1-a^{q})/(L^{q}-1).
```
Therefore, uniformly for integers `w,d≥4` and `κ≥0`,
```
σ(w,d;κ) := max(7-w, 7-d+κ)      (critical log at 7-w = 7-d+κ, i.e. d=w+κ).
```
The asymptotic constants are explicit: as `a→0`, for `q<0`, `(1-a^m)/(1-L^{-m})→1/(1-L^{-m})∈(1,1/(1-L^{-1})]`; for `q>0`, `(1-a^q)/(L^q-1)→1/(L^q-1)`; at `q=0`, `N=log_L(1/a)`.

**Exact checks.** `checks.py` §4 verifies the direct-vs-closed identity (3.3) for 3,600 integer `(L,N,w,d)` cases (`L∈{2,3,4,5,7,16}`, `N=1..10`, `w=4..9`, `d=3..12`), all scaled constants for integer and quarter-fractional `κ` (`L∈{16,81}`, `κ∈{0,1/4,…,2}`), and the closed form `Raw=S(-1-κ)=Lpos(Lpos^N-1)/(Lpos-1)` for `w=7,d=6`, `Lpos=L^{1+κ}`.

### 3.3 Corollary B2 - minimal subtraction theorem (`PROVED` algebra)

Suppose a downward-closed set of channels `{d≤m}` is subtracted exactly (all channels with `d≤m`, including `d=0` or its connectedness vanishing). For remaining channels `d≥m+1`, the largest `σ` is at `d=m+1` (or `7-w` if larger):
```
sup_{d≥m+1} σ(w,d;κ) = max(7-w, 7-(m+1)+κ) = max(7-w, 6+κ-m).
```
Hence `σ<2` for every remaining channel **if and only if**
```
w ≥ 6            and            m ≥ floor(5+κ)      (equiv. m>4+κ).                 (3.4)
```
Minimality is exact:
- Leaving `d=m` unsubtracted gives `σ(w,m;κ)=max(7-w,7-m+κ)≥2` whenever `m≤5+κ` (in particular the integer `m=floor(5+κ)` fails by a `σ=2` or larger channel); so `{d≤floor(5+κ)}` is the **unique minimal downward-closed integer subtraction set** for `σ<2`.
- `w=5` gives `σ≥2` at `d≥6` (critical `σ=2`, no margin); `w=4` gives `σ≥3`.
- At `κ=0`: `{d_C≤5}` is the unique minimal subtraction set; `w=6` and `w=7` both give `σ=1<2`, with a critical log `N` at `d_C=6` for `w=6` and no log for `w=7`.
- At `κ=1`: `m_min=6` (must subtract `d_C≤6`); at `κ=2`: `m_min=7`, etc. (`tables/kappa_thresholds.csv`).

**Specific exact values at `κ=0` (all rechecked in `checks.py` §4; `β_N` suppressed in raw):**

| residual | `d_C=4` | `d_C=5` | `d_C=6` | `d_C=7` | `d_C≥8` |
|---|---|---|---|---|---|
| `w=7` lattice | `β_N a^{-1}` (`σ=3`) | `β_N` (`σ=2`, critical) | `β_N a L(1-a)/(L-1)≤2β_N a` (`σ=1`) | `β_N a^2 N` (`σ=0`+log) | `β_N a^2(1-a^p)/(L^p-1)` (`σ=0`) |
| `w=7` raw | `a^{-3}L^3(1-a^3)/(L^3-1)` | `a^{-2}L^2(1-a^2)/(L^2-1)` | `a^{-1}L(1-a)/(L-1)` | `N` | `(1-a^p)/(L^p-1)` |
| `w=6` lattice | `β_N a^{-1}` (`σ=3`) | `β_N` (`σ=2`) | `β_N a N = β_N a log(1/a)/log L` (`σ=1`+log) | `β_N a(1-a)/(L-1)` (`σ=1`) | `β_N a(1-a^p)/(L^p-1)` (`σ=1`) |
| `w=6` raw | `a^{-3}L^2(1-a^2)/(L^2-1)` | `a^{-2}L(1-a)/(L-1)` | `a^{-1}N` | `a^{-1}(1-a)/(L-1)` | `a^{-1}(1-a^p)/(L^p-1)` |

Here `p=d_C-w`; the exact `d<w` constants are `(1-a^{w-d})/(1-L^{-(w-d)})`, independent of `w` apart from the exponent, and the first-order-in-`χ` `w=6` term carries `L^{j+1-N}`, whose `d_C=6` sum is `aΣ_jL^{j+1-N}=aL(1-a)/(L-1)` (raw `a^{-1}L(1-a)/(L-1)`, log-free). The `d_C=0` constant channel gives raw `a^{-7}(1-a^7)/(1-L^{-7})` (`σ=7`), even more divergent if unsubtracted; exact subtraction of all `d_C≤5` (or connectedness vanishing of `d_C=0`) is load-bearing. **Parity `w≥7` removes only a logarithm, not the power source of the `σ<2` margin; exact `d_C≤5` subtraction is the load-bearing hypothesis.**

**Partial suppression.** If a channel `d<w+κ` carries an extra coefficient factor `a^θ`, its effective exponent is `σ_eff=7-d+κ-θ`; `σ_eff<2` requires `θ>5-d+κ` (`d=4`: `θ>1+κ`; `d=5`: `θ>κ` at `κ≥0`). With `θ=0`, unremoved `d=4` gives `σ=3+κ`, `d=5` gives `σ=2+κ`, for every `w≥6` and `κ≥0`.

### 3.4 B4 parity and the `d_C=6` channel (`PROVED` finite representation theory)

Using exact characters on all 384 signed permutation matrices (`checks.py` §6):
- `Λ²R⁴` has dimension `6`; `V_4=Sym²(Λ²R⁴)` has dim `21`; `V_5=Λ²R⁴⊗(R⁴⊗Λ²R⁴/Λ³R⁴)` has dim `120`; `(V_4)^{B_4}=1`, `(V_5)^{B_4}=0`; central inversion `-I` has `χ_{V_4}(-I)=+21`, `χ_{V_5}(-I)=-120`, `χ_{Λ²}(-I)=+6`.
- `Hom_{B_4}(Sym^mR⁴⊗R⁴,V_4)=(0,3,0,12)` and `Hom_{B_4}(Sym^mR⁴⊗R⁴,V_5)=(3,0,26,0)` for `m=0,1,2,3` (`tables/b4_hom_table.csv`), vanishing exactly when `w≠m+1 mod 2`; monomial weights `w=2r+k` give minimum allowed weight `>5` equal to `(7,6,7,6,7)` for `m=0..4`.
- **No parity exclusion of even-dimensional channels.** The parity lemma constrains jet weights (`w≡m+1 mod2`) and the central signs of the frame words; it does not say all remaining channel representations are odd-dimensional. `Λ²R⁴` is an explicit even-dimensional (dimension 6) `B_4`/`O(4)` representation with `χ_{Λ²}(-I)=+6`, so an even `d_C=6` channel is consistent with central-inversion parity. Whether the actual `R_ν`-frame OPE channel is `Λ²` (and nonzero) is part of the `OPEN` `(H-OPE-ext)` input; we do not assume it. This supports keeping `d_C=6` as the worst nominal remaining channel and shows subtracting `d_C≤6` would be an additional hypothesis beyond parity.

---

## 4. Consumer tolerance window, sharpness, and per-step vs summed

### 4.1 Theorem C1 - exact per-step `(IB_η)` criterion (`PROVED-CONDITIONAL` algebra)

Assume `(H-I1-ext)+(H-OPE-ext)` for the residual `R_ν` with exact coincident subtraction of all `d_C≤5` channels, residual order `w≥6` (in practice `w=7`), and a deterministic weight floor
```
w_j ≥ c s_j^κ (log(1/s_j))^K,        κ≥0, K∈R, c>0.
```
The worst remaining channel (`d_C=6`) has `d_C=6<w+κ` for `κ<1` (or for relevant small `κ`), so `σ=1+κ`; assuming its coefficient is bounded below/nonzero (or merely for the upper-bound check), the per-step contribution is
```
B_j^(6) = C β_N a^2 s_j^{-1-κ} (1+log(1/s_j))^{P-K}.                         (4.1)
```
Smith's `(IB_η)` RHS per step is, using `‖I_j‖_j≤C q_j β_N a s_j^{-2}` (`q_j≥1`),
```
RHS_j^(η) = C_{π,η} ||χ||_{C^3} s_j^{1+η} ||I_j||_j/||χ||_∞
          = C' q_j β_N a s_j^{η-1}.                                          (4.2)
```
Their ratio is exactly
```
R_j(η) = [B_j^(6)]/[RHS_j^(η)] = (1/q_j) · a s_j^{-(η+κ)} (1+log(1/s_j))^{P-K}.
```
Since `s_j=aL^j` and `η+κ>0`, the power factor `a s_j^{-(η+κ)}=a^{1-η-κ}L^{-(η+κ)j}` is maximized at `j=0`, and the log factor `1+log(1/s_j)=1+(N-j)log L` is also maximized at `j=0`. Hence, since `q_j≥1`,
```
R_j(η) ≤ a^{1-η-κ} L^{-(η+κ)j} (1+log(1/s_j))^{P-K}
       ≤ a^{1-η-κ} (1+log(1/a))^{P-K} =: R_*(a),        R_0(η)=R_*(a)/q_0.  (4.3)
```
The boundedness criterion below is exact for the upper bound with any `q_j≥1`; for the converse (failure/sharpness) we use the deterministic channel model `q_j≡1` (or `q_j` bounded between fixed positive constants). In Smith's bound `q_j=(1+a_{-j}/C_0)^{κ_6}≥1` is a fixed finite factor on the trajectory and cannot change any power/log threshold.
**Exact theorem.** With `δ:=1-η-κ`, `sup_{a≤a_0, 0≤j<N} R_j(η)<∞` holds iff:
```
δ>0:  R_* = a^{δ}(log(1/a))^{P-K}→0           (always, any fixed P-K);
δ=0:  R_* = (1+log(1/a))^{P-K}                (bounded iff P-K≤0);
δ<0:  R_* ≳ a^{-|δ|}(log)^{P-K}→∞             (diverges).
```
Therefore:
- `κ<1` is **necessary and sufficient** for existence of some `η>0` with `(IB_η)`.
- Exact window for `(IB_η)`:
  * If `P≤K` (in particular `P=K=0`): `η ∈ (0, 1-κ]` (closed endpoint allowed).
  * If `P>K` (in particular worst-case `P>0,K=0`): `η ∈ (0, 1-κ)` (open endpoint; at `η=1-κ`, `R_0=(1/q_0)(1+log(1/a))^{P-K}→∞`).
- `κ=1`: for every `η>0`, `δ=-η<0`, so diverges; `κ>1` diverges. `κ=1` is critical with no positive `η` margin.
- Intersecting with Smith's `(FT1)` quantifier `η∈(0,1)`: for `κ>0`, `1-κ<1`, so `(0,1-κ]` or `(0,1-κ)` lies inside `(0,1)`; for `κ=0` the Smith window is `(0,1)`, with the algebraic endpoint `η=1` valid iff `P=K=0` (it lies outside Smith's stated range and is not needed: any `η<1` works).
- A pure logarithmic floor gain/loss (`κ=0`, `K` any real) leaves `σ=1`; `(IB_η)` holds for every `η∈(0,1)` regardless of fixed `K` (choose e.g. `η=1/2`; `a^{1-η}(log)^{P-K}≤C`). At the boundary `η=1`, log gain `K≥P` is needed; log loss `K<P` fails at `η=1` but is harmless in the interior. Super-polynomial weight loss (`κ=∞`, e.g. `exp(-cM)` atom probabilities) destroys the margin.

**Correction to report §2.3 / report §3.2.** Those reports state the window as `η∈(0,1-κ]` without the log-endpoint qualification. Their ratio formula `a^{1-κ-η}(log(1/a))^P` is bounded at `η=1-κ` iff `P=0` (or a log gain cancels it); with `P>0` the exact window is open `(0,1-κ)`. The conclusions (`κ<1` threshold, `κ=1` critical, `κ>1` fails, existence of an interior window whenever `κ<1`) are unchanged. Additionally report line 40 writes the floor as `w_min≍s_j^{-κ}`; the consistent notation is `w_min≥c s_j^{+κ}(log)^K` (`s_j<1`, so positive `κ` lowers the floor and permits loss `1/w≤C s_j^{-κ}`); all its threshold conclusions are unchanged (report already flagged the sign).

### 4.2 Sharpness and per-step vs summed (`PROVED` deterministic channel model)

- **Sharpness of the window.** In the single-channel deterministic model with a nonvanishing `d_C=6` coefficient, the lower bound has the same ratio (4.3) up to `C` and `q_j`. Thus:
  * if `η+κ>1`, `R_0→∞` as `a→0` (no `(IB_η)` for this channel);
  * if `η+κ=1` and `P>K`, `R_0→∞`; if `P≤K`, `R_0≤1/q_0` bounded;
  * if `η+κ<1`, `R_j≤C_{η,κ,P-K}` uniformly.
  So the criterion is iff in that model. (If the `d_C=6` coefficient were zero, the next channel `d_C=7` has `σ=0+κ`; the window would widen, but this is an extra vanishing hypothesis not available from parity alone.)
- **Per-step vs summed distinction.** Smith's `(IB_η)` is per-step. A merely summed remainder bound (e.g. from `(FT1)`'s `R_a` estimate) is strictly weaker. Exact example (`checks.py` §5): `L=4`, `N=4`, `η=1/2`, `κ=0`, `P=K=0`, and a loss spike `A` present only at the coarsest step `j=N-1=3` (`s_3=L^{-1}=1/4`, `a=4^{-4}=1/256`).
  * Per-step condition at `j=3`: `a s_3^{-1/2}A=(1/256)·2·A=A/128≤1` ⇒ `A≤128`.
  * Summed condition: `B_sum=a^2 s_3^{-1}A=A/16384`; `RHS_sum=aΣ_{l=0}^3 s_l^{-1/2}=a·16(1+1/2+1/4+1/8)=15/128`; so `A≤1920`.
  The summed bound tolerates `1920/128=15` times more loss at the coarsest scale. General same algebra: the RHS sum is dominated by the finest scale `j=0` with geometric weight, so a coarse-scale spike is diluted by a factor. Any proof that only bounds a total OPE remainder without per-scale profile cannot be substituted for `(IB_η)`.

### 4.3 Downstream consumer chain (quantifier-audited; `PROVED-CONDITIONAL`/`OPEN`)

```
(H-I1-ext): extended dictionary containing W_7=a^{-7}R_ν, lower-mixing partners, and (I1)
(H-OPE-ext): R_ν-frame OPE with singularities r^{d_C-11}(log)^P, remainder, uniformity;
             exact coincident subtraction/identification of all d_C≤5 channels (incl. d_C=0 or its vanishing)
floor:       w_j ≥ c s_j^κ (log(1/s_j))^K with κ<1 (endpoint η=1-κ requires P≤K)
   ⇒ (IB_η) with any η ∈ (0, min(1,1-κ)) [Theorem C1; e.g. η=1/2 for κ<1/2]
   ⇒ (FT1), (FT) [Smith s07:prop:FT, (SD),(LF) from averaged UVL]
   ⇒ Ward identity/stress tensor thm:ward [scalar-sector probes only]
   ⇒ F3 (s08:F3) and canonical contact on scalar sector [with E = Hypothesis 10.16]
   ⇒ E1_scalar on D_0 for S_{n,≠} (sec10)
   ⇒ scalar-D_0 Wightman reconstruction Thm 11.5, conditional on E + I2 + E0′/E2/E3.
```
- `(H-I1-ext)` and `(H-OPE-ext)` are **not** proved in Smith (`s07:rem:IB`: dictionary does not contain `R_ν`; `s06:thm:ope` assumes `(I1)`); they are named `OPEN` inputs. The chain is non-circular only when both are kept separate (do not derive `(H-I1-ext)` from the same OPE; do not use Ward/E1/reconstruction/mass gap to prove `(I2)`).
- `(FT1)` is `∃η∈(0,1) ∀` probes; our `σ=1` bound gives `(IB_η)` for every `η∈(0,1)` when `κ=0` (choose any), and for every `η∈(0,1-κ)` when `0<κ<1`. `thm:ward` is scalar-sector only; frame/nonscalar `E1` needs extra `(SD two-frame)`, Ward on frame lists, `(AN)`; sharp-time fields and spatial-coincidence contacts remain `OPEN`.
- Actual Wilson `(I1)`, `(I1')_varpi`, `(I2)`, `E`, mass gap, full-frame Ward/E1, sharp-time fields: all **`OPEN`**. No actual-Wilson estimate is proved or refuted here.

---

## 5. Errata / reconciliation ledger

| # | Source | Finding | Required action |
|---:|---|---|---|
| 1 | report §0 row 5, §2.3 | Calls atom-mass weight `ν(A_i)` “a martingale under refinement.” Correct: `E[p_{j+1}\|F_j]=p_j·CP_{j,j+1}≤p_j`, **strict supermartingale** when splitting; unique tower martingale is `q_{j,N}=E[p_N\|F_j]` (`report/229/232/233/291`). | Patch wording; no conclusion changes. |
| 2 | report line 40, §3.2 | Floor written `w_min≍s_j^{-κ}` with `κ≥0`; since `s_j<1`, a floor decays as `s_j^{+κ}`; loss factor is `s_j^{-κ}`. | Patch notation to `w_j≥c s_j^{κ}(log)^K`, loss `1/w_j≤C s_j^{-κ}(log)^{-K}`; thresholds `κ<1`, `m_min=floor(5+κ)` unchanged. |
| 3 | report §2.3, report §3.2 | Window stated `η∈(0,1-κ]` unqualified. Exact endpoint at `η=1-κ` requires `P≤K`; with worst-case `P>0,K=0` it is open `(0,1-κ)`. Earlier report correctly notes `η=1` is outside Smith's `(0,1)`; our endpoint note: at `P=K=0` the algebra at `η=1` actually gives `R_j=L^{-j}/q_j≤1`, but it is outside Smith's range and not used. | Replace by piecewise endpoint statement (Theorem C1); interior conclusions unchanged. |
| 4 | Public `research/I1_I2_WEIGHTS.md` line 26 | “`σ=1 ⇒ η=1, γ=2` comfortably inside the sufficient range” - `η=1` is outside Smith's `(FT1)` parameter `η∈(0,1)` (it is the boundary); `σ=1` supplies `(IB_η)` for every `η∈(0,1)`, choose e.g. `η=1/2`. | Reword public line to “every `η∈(0,1)`”; no math change. |
| 5 | report task angle wording `eta in (0,1-1kappa]` | Interpreted as `(0,1-κ]` with floor loss `κ`; exact endpoint depends on `P-K` as above (`(0,1-κ]` if `P≤K`, `(0,1-κ)` if `P>K`). | Use `tables/kappa_thresholds.csv`. |

---

## 6. Reproducible checks and tables

Run from `[redacted]/yang-mills`:
```
python3 the working archive > the working archive 2>&1
```
Result: **TOTAL PASS 14839 FAIL 0** (exit 0; pure Python 3 stdlib: `csv, itertools, os, fractions`). Coverage:
1. **Source anchors:** 7 Smith `sec06` locators/phrases, 9 Smith `sec07` locators/phrases, existence/size of report reports and public `I1_I2_WEIGHTS.md`.
2. **Finite-state weights:** exact `C(w,j)` formula vs exhaustive rational grid and spike attainment on 6 partitions; rigidity; canonical `C=1`; coarse `H`-weight exact criterion; Model B average/tower/violation/repair; `m`-fold factors; binary-tree factors; dyadic diffuse model `n≤12`; uniform floor `C≥cM`; fractional-power floor spike `f0=1/64, q=1/1000, f0/q=15.625>10`.
3. **Tower:** explicit 11-leaf 4-level rational tower (`tables/tower_example.csv`): `q≤p` and strictness, martingale tower identities, `p` supermartingale identity, `E[p_N]=κ_N`, `q=ν·CP`, `E[w]≤Cκ_j`, likelihood-ratio constants `n`, binary-tree `κ=2^{-j}`, `C≥2^j`, refinement `N_max`, `m`-way kill.
4. **Channel sums:** 3,600 direct-vs-closed `S(q)` checks; integer and quarter-fractional `κ` scaled constants/exponents for `L∈{16,81}`, `N=1..6`, `w=5..8`, `d=4..9`, `κ∈{0,…,2}`; exact table identities for `w=7,6`, `d=4,5,6,7,8`, `d=0`; first-order `L^{j+1-N}` sum; weighted `w=7,d=6` closed sum `Lpos(Lpos^N-1)/(Lpos-1)`; minimal subtraction threshold `m_min=floor(5+κ)` and leaving-`m_min` failure; unremoved `d=4,5` exact constants.
5. **Log/endpoint:** rational `ln` interval enclosures (`45` atanh terms) for `L∈{2,3,5,7,16}`, width `<1e-4`; exact endpoint bounds for `P-K∈{-2,-1,0,1,2}`, `N∈{4,10,20}`, `L∈{2,3,4,16}`; `δ>0` eventual decay samples; `tables/eta_window_table.csv`; exact per-step vs sum example `A_per=128`, `A_sum=1920`, ratio `15`.
6. **B4 parity:** 384 signed permutation matrices; `p_trace`; exact dims/invariants/central signs; `Hom` table `(0,3,0,12)/(3,0,26,0)` (`tables/b4_hom_table.csv`); parity minima `7,6,7,6,7`.
7. **Tables written:** `tables/channel_table.csv` (`w=6,7`, `d=0,4..10`, `σ`, notes), `tables/kappa_thresholds.csv` (`κ`, `m_min`, `P=0`/`P>0` windows), `tables/eta_window_table.csv`, `tables/b4_hom_table.csv`, `tables/tower_example.csv`.

---

## 7. External adaptation / statement-fidelity notes (from report survey; leads only)

- **arhancanli/yang-mills-mass-gap** (WIP, GitHub, commits through 2026-12-23T02:16Z; **no licence**; internal AI referees only): conditional reduction relative to an external public claim 15 Nov construction, threshold `0.058`, Lean step-a `1/46`, small box `2×4³` SU(2) up to `b≤0.91`, claimed obstructions; states “mass gap NOT proved.” **No bearing** on Smith's `(I1)/(I2)` functional-estimate chain here; cite only, do not copy; compare only after statement-fidelity audit.
- **da Silva Jr** Zenodo `25508176` (MIT, 2026-12-21): Lean reduction to seed `D_ret(L)=2logZ(L×(2L)^3)−logZ((2L)^4)≤0.058` for some even `L≥256`; seed `OPEN`. Different construction/statement from Smith; no input to `(I1)/(I2)`.
- **Shoal** `shoal/yang-mills-mass-gap`, issues **#8 (V-2)** and **#11 (V-5)**: issue #8 closed after isolated Linux rerun + second-party rerun; issue #11 closed after full Alpöge-Sussman build (12,589 modules, ~9h54m, standard axioms `propext/Classical.choice/Quot.sound`), SU(2), one observable, subsequential, **no mass gap**. Shoal map is verification/statement-fidelity protocol, not a proof. Credit URL/issues.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files/9,508 blobs): Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`; explicitly **no unique infinite-volume limit and no mass gap**. Its OPE/Ward/reconstruction live in a different construction/dictionary and do not discharge Smith's `(I1)`, `(I2)`, `E`, `F3`, scalar `E1`, or the residual `R_ν`-frame OPE; audit before cross-citation.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (commit `3932084a`, no licence file; cite only, do not copy): SU(2), subsequential, one renormalized-Lagrangian-density observable, OS axioms, no gap; promises not in commit.
- **KITP** Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026): validation “according to standard problem statements”; initial theorem “a bit too weak”; release “not an endorsement”; no uniqueness/gap.
- **Section 4.3 consumer chain** uses only Smith's printed theorems plus the named open inputs; no external result is promoted to a 4D SU(2) Wilson estimate. This report's abstract/kinematic results are existence-side an audit result; Clay problem `OPEN`.

---

## 8. Status table and dependency edges

| Item | Result | Label |
|---|---|---|
| Finite-state `F_j`-weight characterization | `C(w)=max_A max_A w/ν(A)`; admissible iff `w≤Cν(A)`; unique maximal `w_*=ν(A)` with `C=1` | `PROVED` (finite/atomic) |
| Coarse-history `H`-weight | `C=max_Z w_Z/min_{A⊂Z}ν(A)`; Model B `w_Z/q`; `m`-fold `m`; binary `2^{d-m}` | `PROVED` / `COUNTEREXAMPLE` (finite/abstract) |
| Density floor criterion | `w(A)≤Cν(A)` iff WPD; floor `f_j` feasible iff `min_Aν(A)≥f_j/C`; non-atomic positive admissible weight `=0` a.e. | `PROVED` (abstract); Wilson density floor `OPEN` |
| Atom-mass sequential weight | `p_j=ν(A_j)` strict supermartingale; max tower martingale `q_{j,N}=E[p_N‖F_j]=ν(A)CP_{j,N}≤p_j`, `C=1` | `PROVED` (finite tower); corrects report |
| Unnormalized/normalized martingale weights | `E[w]≤Cκ_j`; `E[w]=1` ⇒ `C≥1/κ_j` (`2^j` binary tree); likelihood ratio `C=n` on `n` atoms | `PROVED` (finite) |
| Channel summation | `S(q)=(1-a^q)/(L^q-1)`; `σ(w,d,κ)=max(7-w,7-d+κ)`; critical log at `d=w+κ` | `PROVED` algebra |
| Minimal subtraction | `σ<2` iff `w≥6`, `m≥floor(5+κ)`; leaving `m` gives `σ≥2`; `κ=0`: unique minimal `{d_C≤5}`; parity removes log only; `d=0,4,5` give `7+κ,3+κ,2+κ` | `PROVED` algebra; subtraction `OPEN` in Smith |
| Partial suppression | Extra `a^θ` on channel `d`: `σ_eff=7-d+κ-θ`; need `θ>5-d+κ` | `PROVED` algebra |
| B4 parity/dims | `dim Λ²=6`, `V4=21`, `V5=120`; invariants `1,0`; central signs `+21,-120`; Hom table `(0,3,0,12)/(3,0,26,0)`; minima `7,6,7,6,7`; `Λ²` even-dim allowed by parity | `PROVED` finite rep theory; OPE occurrence `OPEN` |
| Consumer window | `δ=1-η-κ`: `δ>0` works; `δ=0` iff `P≤K`; `δ<0` fails; `κ<1` iff nonempty; `(0,1-κ]` (`P≤K`), `(0,1-κ)` (`P>K`) | `PROVED-CONDITIONAL` algebra |
| Per-step vs summed | Example `L=4,N=4,η=1/2`: `A_per=128`, `A_sum=1920`, dilution `15` | `PROVED` deterministic channel model |
| Actual Wilson `(I1)`, `(I1')_varpi`, `(H-OPE-ext)`, `(I2)`, `E`, scalar `E1`, Wightman reconstruction, mass gap | Unchanged; reconstruction conditional on `E+I2`; frame/nonscalar E1 extra hypotheses; sharp-time fields open | `OPEN` / `PROVED-CONDITIONAL` |

**Dependency edges (premises labelled):**
```
averaged UVL + tower  ─/→  geometry/history/floor weight (I1')_varpi    [PROVED no-go, abstract]
F_j-measurable universal weight:  w* = ν(A_j), C=1 (tautological)       [PROVED finite/atomic]
tower-controlled universal weight: q_{j,N}=E[p_N|F_j] ≤ p_j, C=1        [PROVED finite/atomic]
floor w_j ≥ c s_j^κ(log)^K  feasible  ⇔  atom/density floor ν(A_j) ≥ (c/C)s_j^κ(log)^K  [PROVED abstract; Wilson OPEN]
(H-I1-ext)+(H-OPE-ext)+exact d_C≤5 subtraction+w≥6 + floor κ<1 (+ endpoint P≤K) ⇒ (IB_η) ⇒ (FT1) ⇒ Ward/F3 ⇒ E1_scalar [with E] ⇒ Wightman scalar D0
actual Wilson (I1),(I2),E,mass gap ⇒ OPEN
```

---

## 9. Credits

- **Shoal**, `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues **#8** (V-2) and **#11** (V-5); verification protocol and statement table; no mass-gap proof.
- **an external public claim**, Yang-Mills Lean construction package archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (submission folder `submissions/openai-20261028/submission`; Apache-2.0); existence only, no uniqueness/gap; different construction from Smith.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment`, commit `3932084a` (cite only; no licence file; no files copied); SU(2), subsequential, one observable, no gap.
- **KITP Yang-Mills Working Group** statements 3 (2026-11-09) and 4 (2026-11-25).
- **arhancanli/yang-mills-mass-gap** (WIP; no licence; cite only; threshold 0.058; mass gap not proved); **da Silva Jr**, Zenodo `25508176` (MIT; seed `D_ret≤0.058` open); **SYLforge**; **Rémondière** Zenodo `24287758`; **Maloney** Zenodo `24628312`; **George** Zenodo `23227070`; **Smith** Zenodo `24094979` (Smith TeX sections audited at `the working archive`).
- **report** global external survey (`the working archive`, `external_research/HANDOFF.md`) for the verified external-snapshot/statement-fidelity context; **report Opening-26 platoon** (`report..235`) and referees `report/294`, meta an earlier working report for prior exact results reconciled here.
- **Smith source locators:** `s06:lem:births-all`, `s06:thm:averaged-UVL`, `s06:rem:UVL`, `s06:eq:joint-size`, `s06:thm:ope`; `s07:lem:parity-ward`, `s07:rem:IB`, `s07:def:FT`, `s07:prop:FT`, `s07:thm:producer`, `s07:thm:ward`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
