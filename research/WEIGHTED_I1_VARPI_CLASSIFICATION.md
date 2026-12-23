# report - E3 Exploit-Computation: Opening 32 (R10 weighted `(I1')_varpi`)

**Slot:** report (E3 Exploit-Computation, Opening 32 / R10) · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = complete elementary proof or exact finite/rational computation checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or exact identity refuting a proposed implication (not an actual-Wilson counterexample unless stated); `OPEN`; `ERRATUM`/`MINOR` for inherited defects.

---

## 0. Bottom line

1. **Weight admissibility is completely classified in the finite/abstract model (`PROVED`).** For a finite conditioning algebra with atoms `A` of law `ν`, an `F_j`-measurable weight `w≥0` satisfies `w|E[h|F_j]|≤Cν|h|` for all bounded fine `h` (all `ν|h|=ε`, homogeneous ratio) **iff** `w(ω)≤C ν(A_j(ω))` on every receiving atom, with sharp constant
   `C_*(w)=max_{ω} w(ω)/ν(A_{F_j}(ω)) = max_A (max_{ω∈A} w(ω))/ν(A)`.
   The unique maximal weight is the atom-mass weight `w_*=ν(A_j(·))` (`C_*=1`), which is just the tautological averaged bound; every admissible weight is `w=w_*·b` with `0≤b≤C`. A coarse-history (`H⊊F_j`) weight is admissible **iff** `w_Z≤C min_{A⊂Z}ν(A)` for every `H`-atom `Z`; hence no geometry-fixed/coarse-history weight survives refinement, and on a non-atomic `F_j` every bounded admissible weight is `0` a.e. (`PROVED`; checks §1).
2. **A bounded-source cap does *not* weaken universal admissibility (`PROVED`, new sharp clarification).** If `|h|≤B` (`B<∞`) is added, the homogeneous universal norm is unchanged (`C_*` as above), because tests can be scaled down or supported on small subevents. Only the *fixed-unit-budget absolute* supremum changes: `sup_{ν|h|≤1,|h|≤B} w(ω)|E[h|F_j](ω)| = w(ω) min(B,1/ν(A_j(ω)))`, whose sharp condition is `w(A)≤C max(1/B,ν(A))`. In the actual `ε`-quantified `(I1')_varpi` this gives no relief; a density/atom-wise floor is still exactly the missing input. Checks verify both formulas by exact polytope-vertex enumeration (§1).
3. **Sequential martingales are exact and exhibit a sharp monotonicity (`PROVED`, finite towers).** `p_j(ω)=ν(A_j(ω))` is a strict supermartingale with `E[p_{j+1}|F_j](A)=p_j(A) CP_{j,j+1}(A)`, where `CP` is the conditional collision probability. Among nonnegative `ν`-martingales with terminal bound `W_N≤C p_N`, the unique maximal one is
   `q_{j,N}(A)=E[p_N|F_j](A)=ν(A) CP_{j,N}(A) ≤ p_j(A)`, `CP_{j,N}(A)=Σ_{B⊂A}(ν(B)/ν(A))^2`,
   with exact sharp weighted constant `C_*(q_{j,N})=max_A CP_{j,N}(A)`. This constant is **nondecreasing in the refinement index `j`** and equals `1` at `j=N` (`5/32,11/32,5/8,1` in the 8-atom tower); for balanced `m`-way towers `CP(atom with d remaining levels)=m^{-d}`. Sharp normalized mass bound: any receiving-admissible `w` with `E[w]≥c` has `C≥c/κ`, `κ=Σ_A ν(A)^2` (attained at `w(A)=cν(A)/κ`; equal `M` atoms gives `C≥cM`). With the bounded monotone adaptive class the sharp one-step retention is `ρ(C)=C` (`C≤1/2`), `1-1/(4C)` (`C≥1/2`), and `C_req(N,c)~N/(4\log(1/c))`, so no uniform `C` survives depth (`PROVED`/verified, checks §2).
4. **Exact `d_C≤5` subtraction and channel power (`PROVED` algebra/kinematics; conditional for actual `(I2)`).** With `s_j=aL^j=L^{j-N}`, `j=0,…,N-1`, `a=L^{-N}`, raw pairing normalized by `β_N a²/(2D)` is
   `Raw(d_C,w)=a^{w-7}Σ_j s_j^{d_C-w}`, with `σ(d_C,w)=7-min(d_C,w)` and exact closed forms (checks §3, 2000 exact Fraction cases). After subtracting all `d_C≤5` channels (including `d_C=0` or its connectedness vanishing), `w=7` has worst channel `d_C=6`: `Raw=aL(1-a)/(L-1)→Raw~a^{-1}` **const**, lattice `O(β_N a)`, `σ=1<2`. Minimal inclusion-wise subtraction set is `{0,4,5}`; omitting `d_C=5` gives `σ=2` critical, omitting `d_C=4` gives `σ=3`, omitting `d_C=0` gives `σ=7`. Hypothetical consistent `w=6` still gives `σ=1` with an extra log (`Raw(w=6,d=6)=a^{-1}N`), so parity `w≥7` removes only the critical `d_C=6` log, not the power margin (`PROVED` algebra; checks §3; matches report/234/235).
5. **Weight loss and exact `(IB_η)` window, with a log endpoint correction (`PROVED` algebra; sharpens report/235).** A weight floor `w≥c s_j^κ (log(1/s_j))^{-K}` costs `s_j^{-κ} log^K` in the unweighted coefficient bound. General per-channel raw power is piecewise:
   `σ_κ(w,d_C)=7+κ-d_C` if `d_C<w+κ`; `=7-w` with critical log if `d_C=w+κ`; `=7-w` if `d_C>w+κ`.
   After subtracting `d_C≤5`, `w=7` gives `σ_max=1+κ` (all `κ≥0`, dominated by `d_C=6`), so `σ<2` iff `κ<1`; the per-channel threshold is `d_C>5+κ` for `w=6,7`. For the `d_C=6` per-step ratio against Smith's `(IB_η)` RHS, with `s_0=a`, `q_0=1`, and log power `P≥0`,
   `R_j(a)= (a^{1-κ-η}/q_j) L^{-j(κ+η)}(1+\log(1/s_j))^P`.
   Hence `(IB_η)` holds for every `η∈(0,1-κ)` when `κ<1`; at the endpoint `η=1-κ`, `R_0=(1+N\log L)^P`, which is bounded iff `P=0` (closed endpoint allowed only with no positive log power) and **unbounded/diverges when `P>0`**; for `η>1-κ` the ratio grows like `a^{-(\eta-(1-\kappa))}(\log)^P`. Thus the exact window is `η∈(0,1-κ]` if `P=0`, and `η∈(0,1-κ)` if `P>0`; the supremum endpoint is `1-κ` in both cases. Log losses are harmless *inside* the open window and for the power exponent `σ=1+κ`, but a positive log power moves the endpoint out of the closed window (critical boundary `κ=1-η` fails when `P>0`). `PROVED` conditional algebra; checks §3-§4.
6. **Inherited-report errata found by exact audit (`PROVED` finite checks).** (i) report `sigma_eff=7+κ-min(d,w)` is false for `d>w+κ` (e.g. `w=7,d=8,κ=1/4`: actual `σ=0`, raw saturates at `8/7`, not `σ=1/4`); its `checks.py` §2 loop never sets `ok_sig=False` and passes a case with `v8/v4=0.0625`; headline threshold `κ<1/d_C>5+κ` is unaffected. (ii) report's closed endpoint `η∈(0,1-κ]` needs the `P=0` qualifier above. (iii) report line 40's floor sign `w_min≍s_j^{-κ}` should be `w_min≍s_j^{+κ}` (already noted by report). (iv) report Q6's spike `q=a^{2κ}/(2C)` is special to `c=1`; for general floor coefficient `c`, use `q=c a^κ/(2C)` (at `κ=0,c=1/3`, the printed `q` gives ratio `20/3<C=10`). (v) report quick-table wording "arhancanli threshold 0.058" needs attribution correction: the local arhancanli snapshots credit `0.058` to SYLforge and use it; arhancanli's own Lean one-box test is `1/46` and small-box threshold `0.0445`, with `0.058` not proved in their Lean so far.
7. **Actual Wilson status unchanged (`OPEN`).** All results above are finite/abstract exact algebra or explicit conditional reductions. They do **not** prove or refute the actual 4D SU(2)/SU(N) Wilson `(I1)`, `(I1')_varpi`, extended `R_ν`-frame OPE with coincident subtraction, `(I2)`, `E`/Hyp. 10.16, F3/E1, or mass gap. The density/operator-representative input of Smith `s06:rem:UVL` and the `R_ν`-OPE of `s07:rem:IB` remain the load-bearing `OPEN` inputs.

---

## 1. Finite weight classification, density floor, and bounded-source cap

### 1.1 Setup and source anchors (`QUOTE`)

Let `(Ω,F_j⊂F_{k+1},ν)` be finite with atoms; `h` is `F_{k+1}`-measurable and `E[h|F_j]` the scale-`j` conditional expectation. Smith `s06:rem:UVL` (`sec06.tex:2867-2873`) says the averaged estimate and tower property do not imply the history-weighted joining-scale norm: "the history-weighted norm has to be produced by the density/operator representative and its scalar cavities". Smith `s06:thm:averaged-UVL` proves only averaged bounds, no joining-scale conditional insertion norm. We therefore classify **all** `h`-independent weights at the level of that averaged data.

### 1.2 Theorem 1 - sharp finite admissibility and atom-wise floor (`PROVED`)

Let `F⊂G` be finite σ-algebras with `ν>0` on every `G`-atom. For `w≥0` `F`-measurable and independent of `h`:

```
C_*(w) := sup_{h: G-meas, ν|h|≤1} sup_ω w(ω)|E[h|F](ω)|
        = max_{A∈Atoms(F)} (max_{ω∈A} w(ω))/ν(A).
```

Thus `w|E[h|F]|≤Cν|h|` for all bounded `G`-measurable `h` **iff** `w(ω)≤Cν(A_F(ω))` for ν-a.e. `ω`. The atom-mass weight `w_*(ω)=ν(A_F(ω))` has `C_*=1` and is the unique maximal admissible weight (`w≤C w_*` iff admissible). *(Proof.)* (⇐) `w(ω)|E[h|F](ω)|≤Cν(A) |ν(h1_A)|/ν(A)≤Cν|h|`. (⇒) On an `F`-atom `A` choose a `G`-atom `B⊂A` (or `B=A` if `G=F`) and `h=(1/ν(B))1_B`: `ν|h|=1` and `E[h|F]=1/ν(A)` on `A`; admissibility gives `max_{ω∈A}w(ω)/ν(A)≤C`. ∎ Exact polytope-vertex enumeration in `checks.py` §1 matches this formula for three non-constant rational partitions and the spike `h=1_B/ν(B)` (`E[h|F]=6` at group mass `1/6`, checks PASS).

**Coarse-history (`H⊊F`) specialization (`PROVED`).** If `w` is `H`-measurable and constant `w_Z` on each `H`-atom `Z` (a union of `F`-atoms), then
`C_*(w)=max_Z w_Z / min_{A⊂Z} ν(A)`.
Consequently a geometry/`varpi`-history weight is admissible with uniform `C` **iff** `w_Z≤C min_{A⊂Z}ν(A)` for every coarse `Z`. For `Z={B,R}` with `ν(B)=q<ν(R)`, `w_Z=1/2`, the exact constant is `C_*=1/(2q)`, exceeding `C=10` iff `q<1/20`; checks verify `q=10^{-3},10^{-4},10^{-5}`. An equal `m`-way split gives factor `m` (`m=2,5,10,100` checked).

**Non-atomic and refinement no-go (`PROVED` abstract).** On equal `m` atoms with constant weight `c`, `C_*(c)=cm→∞` (`m=2..128` checked), so no positive uniform floor with fixed `C` survives arbitrary refinement. On a non-atomic `F`, for any bounded `w` and any `H`-atom-like positive set `E` partition into `n` equal `F`-pieces and test `h_n` constant `1/ν(piece)` on each: `w≤Cν(E)/n` for all `n`, hence `w=0` a.e. *(Proof in report; finite cascade is the checked core.)*

### 1.3 Theorem 1T - bounded-source cap (`PROVED`, new sharp clarification)

Suppose additionally `|h|≤B` a.e. (`B∈(0,∞)`).

- **(a) Homogeneous universal ratio unchanged.** For every nonzero allowed `h`, scaling `h→th` (`0<t≤1`) preserves `w|E[h|F]|/ν|h|`, and shrinking the support of a spike keeps its ratio `w(ω)/ν(A)`; hence the universal norm is still `C_*(w)=max_ω w(ω)/ν(A_j(ω))`. A pointwise cap `|h|≤B` gives **no relaxation** of the atom-wise density floor.
- **(b) Fixed-unit-budget absolute supremum.** If one asks for the absolute value `sup_{ν|h|≤1,|h|≤B} sup_ω w(ω)|E[h|F](ω)|` (no division by realized `ν|h|`), then on atom `A` the optimizer fills `|h|≤B` over mass `min(ν(A),1/B)`, giving
  `max_ω w(ω) min(B,1/ν(A_F(ω)))`.
  This equals `C max(...)` iff `w(A)≤C max(1/B,ν(A))` pointwise. Checks verify by exact vertex enumeration for three rational `(B,w,ν)` cases and the distinguishing example `w=1,B=1,ν(B)=1/4`: fixed-budget absolute `=1`, universal ratio `=4`.

**Interpretation.** Only the fixed-budget absolute quantity is capped by `B`; the `ε`-quantified universal `(I1')_varpi` inequality is homogeneous, so knowing an a-priori bound `|h|≤B` does not replace a density/atom floor. This closes a plausible but invalid shortcut.

### 1.4 Density/floor criteria (`PROVED` abstract / `OPEN` for Wilson)

- **Exact finite repair:** for a prescribed geometry weight `w_geo` (e.g. `∏varpi(g_k)` per large-field cell), weighted `(I1')_varpi` holds **iff** `w_geo(A)≤Cν_j(A)` atom-wise, equivalently the atom-mass floor `ν_j(A_j(v))≥c w_geo(v)` on bad histories. *(check §1; matches report/233/234/235.)*
- **Polynomial floors are defeated by spikes (`PROVED`/`COUNTEREXAMPLE`):** if `w≥c a^κ` (`κ≥0`) on an atom of mass `p`, choose `h=1_A/p` (`ν|h|=1`, `E[h|F]=1/p` on `A`); weighted ratio `w/p≥c a^κ/p`. Taking `p=c a^κ/(2C)` gives ratio `2C>C` for every `κ≥0` and every `c>0`; checks verify `κ=0,1/4,1/2,3/4,1` at `L=16`. Thus averaged UVL+tower cannot supply even a polynomial floor; any floor proof must establish atom probabilities directly.
- **Bounded-source nuance:** a fixed `B` only bounds the absolute full-budget value, not the homogeneous universal ratio (§1.3; checks).

---

## 2. Sequential martingales and sharp weighted constants

### 2.1 Exact tower algebra (`PROVED`)

Let `F_0⊂…⊂F_N` finite, `p_j(ω)=ν(A_j(ω))`. Then:

1. **Supermartingale:** `E[p_{j+1}|F_j](A)=p_j(A)CP_{j,j+1}(A)` with `CP_{j,j+1}(A)=Σ_{B⊂A}(ν(B)/ν(A))²≤1`, strict iff `A` splits into ≥2 positive children. `(p_j)` has exact collision-probability defect, not a martingale.
2. **Maximal martingale projection:** `q_{j,N}:=E[p_N|F_j]=ν(A)CP_{j,N}(A)≤p_j(A)`, `CP_{j,N}(A)=Σ_{B∈F_N,B⊂A}(ν(B)/ν(A))²`. It is a nonnegative `ν`-martingale and admissible with `C=1`; any nonnegative `ν`-martingale `W` with `W_N≤C p_N` obeys `W_j≤C q_{j,N}`. *(Proof: tower property + terminal bound.)*
3. **Exact weighted constant:** `C_*(q_{j,N})=max_{A∈F_j} CP_{j,N}(A)∈(0,1]`. In the explicit 8-atom rational tower `p=(1/16,1/16,1/8,1/4,1/8,1/8,1/16,3/16)` and levels `F_1={0..3}|{4..7}`, `F_2=pairs`, `F_3=singletons`: `C_*(q_{j,3})=5/32, 11/32, 5/8, 1` for `j=0,1,2,3` (`tables/martingale_tower.csv`); all martingale identities and exact ratios verified.
4. **Monotonicity (`PROVED`, sharpens qualitative language):** for any refinement, if `A` splits into children `B`, then
   `CP_{j,N}(A)=Σ_B (ν(B)/ν(A))² CP_{j+1,N}(B) ≤ max_B CP_{j+1,N}(B)`.
   Hence `max_A CP_{j,N}(A) ≤ max_{A'} CP_{j+1,N}(A')`: `C_*(q_{j,N})` is **nondecreasing in `j`** (reaches `1` at terminal `j=N` where `q_{N,N}=p_N`). By contrast, for a balanced `m`-way tower of depth `d`, `CP(atom with remaining depth e)=m^{-e}` (`m=2,3,4`, `depth=1,2,3`, `e=0..depth`, all exact) and absolute `q_{j,N}=ν(A)m^{-e}` shrinks with remaining depth. 60 random rational 8-atom towers reproduce the monotonicity inequality.
5. **Sharp normalized mass bound (`PROVED`):** if `w` is receiving-admissible with `E[w]≥c` on `F`-atoms, `E[w]=Σ_A ν(A)w_A≤CΣ_Aν(A)²=Cκ`, so `C≥c/κ`; equality at `w(A)=cν(A)/κ` gives `C_*=c/κ` (checks for unequal partitions; equal `M` atoms gives `C_min=cM`, `tables/normalized_weight_lower_bound.csv`). This is the quantitative no-floor statement: `M` equal atoms require `C≥cM`.
6. **Adaptive bounded monotone weights (verified theorem from report):** for `0≤w_{k+1}≤w_k≤1`, `w_{k+1}|h_k|≤CM_k` with `M_k=E[|h_k||F_k]`, the sharp one-step retention is `ρ(C)=C` (`0<C≤1/2`) and `1-1/(4C)` (`C≥1/2`); exact supporting inequalities and extremizers checked on rational grids, rational bisection brackets `C_req(N,1/2)` for `N=1,2,4,8,12,20` satisfy `ρ(C_lo)^N<1/2≤ρ(C_hi)^N`, values `0.5,0.853553,1.571303,3.012195,4.454288,7.339197` (`tables/C_req_brackets.csv`). Thus `C_req(N,c)~N/(4\log(1/c))`, no uniform `C` survives depth.

### 2.2 Continuum normalization caution (`PROOF SKETCH WITH GAPS` inherited; clarified `OPEN` point)

report's continuum sketch says a density weight `ρ_j` is the analogue of atom mass. In a genuinely refining tower with cell reference measure `μ(A_j)→0`, `ν(A_j)≈ρ_j μ(A_j)`, so the atom-mass weight is `ρ_j μ(A_j)` and a fixed unnormalised density weight `w≈ρ_j` has `C_*(w)≈1/μ(A_j)→∞`. Thus a "density floor `ρ_j≥c`" is **not by itself** sufficient for a uniform constant unless either the weight is normalized by `μ(A_j)` (so `w_j=ρ_j μ(A_j)` is the actual atom-mass object) or `μ(A_j)` has a positive floor/a fixed reference cell convention is specified. This is a real modelling gap between the finite theorem and the actual block-field space, not a counterexample to actual Wilson; label `OPEN`/`PROOF SKETCH WITH GAPS`. The finite theorem and all checks only concern the finite/atomic tower.

---

## 3. Exact OPE channel sums, `d_C≤5` subtraction, weight loss, log loss, and the `η` window

### 3.1 Channel power theorem (`PROVED` algebra/kinematics)

Let `s_j=aL^j=L^{j-N}`, `j=0,…,N-1`, `a=L^{-N}`. With raw pairing normalized by the Ward prefactor `β_N a²/(2D)` (earlier working reports conventions; Smith `s07:rem:IB` line 2452-2465 gives per-step `β_N a² s_j^{d_C-7}` up to logs, `d_C=6` dominant `β_N a² s_j^{-1}`, and requires `C_π a^{-σ}(1+\log(1/a))^Q` with some `σ<2` after `d_C≤5` low-part removal):

```
Raw(d_C,w) = a^{w-7} Σ_{j=0}^{N-1} s_j^{d_C-w} (1+log(1/s_j))^P  (log factor optional; power piece below)
```

Ignoring logs for the power count:
- `d_C<w`: `Raw=a^{d_C-7}(1-a^{w-d_C})L^{w-d_C}/(L^{w-d_C}-1)`.
- `d_C=w`: `Raw=a^{w-7}N` (critical log).
- `d_C>w`: `Raw=a^{w-7}(1-a^{d_C-w})/(L^{d_C-w}-1)`.

Hence `σ(d_C,w)=7-min(d_C,w)`; exact Fractions match direct sums for `L∈{2,3,4,5,7}`, `N=1..8`, `w∈{5..9}`, `d_C∈{0,4..12}` (2000 cases, checks PASS); `tables/w7_channel_sigma.csv` lists the summary.

| residual `w` | `d_C=0` | `d_C=4` | `d_C=5` | `d_C=6` | `d_C=7` | `d_C≥8` |
|---|---|---|---|---|---|---|
| `w=7` (lattice `β_N a²` prefactor; raw `a^0` factor) | raw `a^{-7}` (`σ=7`), lattice `β_N a^{-5}` | raw `a^{-3}` (`σ=3`), `L³(1-a³)/(L³-1)` | raw `a^{-2}` (`σ=2`), `(1-a²)L²/(L²-1)` | raw `a^{-1}L(1-a)/(L-1)` (`σ=1`); lattice `β_N a L(1-a)/(L-1)≤β_N a L/(L-1)` | raw `N` (`σ=0`+log); lattice `β_N a²N` | raw `≤1/(L^{d-7}-1)` (`σ=0`) |
| `w=6` hypothetical (lattice `β_N a` prefactor) | raw `a^{-7}` (`σ=7`) | raw `a^{-3}` (`σ=3`) | raw `a^{-2}` (`σ=2`) | raw `a^{-1}N` (`σ=1` with log); lattice `β_N aN` | raw `a^{-1}(1-a)/(L-1)` | raw `≤a^{-1}/(L^{d-6}-1)` |

Post-subtraction `w=7` lattice total is `O(β_N a(\log 1/a)^Q)`; raw `O(a^{-1}(\log)^Q)`, `σ=1<2`. Exact `d_C=6` samples (`tables/post_subtraction_d6.csv`): `L=2,N=2: Raw=6`, `L=2,N=4: 30`, `a Raw=15/8` etc., matching `aL(1-a)/(L-1)` exactly.

**Subtraction sets (`PROVED`).** Among downward-closed subsets of `{0,4,5,6}` (with `d_C≥7` harmless as `σ=0` or log), the subtraction sets with `w=7` post-subtraction `σ_max<2` are exactly `{0,4,5}` and `{0,4,5,6}`; the inclusion-minimal set is `{0,4,5}`. Omitting `d_C=5`: `σ=2` (critical, no `γ>1`); omitting `d_C=4`: `σ=3`; omitting `d_C=0`: `σ=7`. Partial coefficient suppression `a^θ` on an unremoved channel (with weight loss `κ` below): `σ_eff=σ_κ(d_C,w)-θ`; `σ_eff<2` iff
- `θ>5+κ-d_C` for `d_C≤w+κ`,
- `θ>5-w` for `d_C>w+κ`.
Checked for `w=7`, `κ∈{0,1/4,1/2,3/4}`, `d_C∈{4,5,6,8}`, `θ` quarter-grid (480 exact closed-form cases plus predicate check).

**Hypothetical `w=6` (`PROVED` algebra; erratum to old `OPE.md` reading).** Exact ratio `Raw(w=6,d=6)/Raw(w=7,d=6)=N(L-1)/(L(1-a))≥1`; `w=6` has the same power margin `σ=1<2` with one extra log; `w=5` leaves `d_C=5` critical `σ=2`; parity `w≥7` removes only the critical `d_C=6` log, not the load-bearing power margin (consistent with report/234/235).

### 3.2 Weight-loss `κ` and exact closed form (`PROVED`)

A weight floor `w≥c s_j^κ` gives unweighted coefficient bound multiplied by `s_j^{-κ}` (fixing report line 40's sign convention: since `s_j<1`, a lower floor is `c s_j^{+κ}` and the extraction factor is `s_j^{-κ}`). Raw pairing with weight loss is

```
Raw_κ(d_C,w)=a^{w-7} Σ_j s_j^{d_C-w-κ} = a^{w-7} Σ_j (aL^j)^{d_C-w-κ}.
```

Exact piecewise closed forms (with `p=w+κ-d_C`):
- `d_C<w+κ` (`p>0`): `Raw_κ=a^{d_C-7-κ}(1-a^p)L^p/(L^p-1)`, exponent gives `σ_κ=7+κ-d_C`.
- `d_C=w+κ`: `Raw_κ=a^{w-7}N`, critical log, `σ_κ=7-w=7+κ-d_C`.
- `d_C>w+κ`: `Raw_κ=a^{w-7}(1-a^{d_C-w-κ})/(L^{d_C-w-κ}-1)`, `σ_κ=7-w`.

Checks verify 1536 exact Fraction cases (`L=16`, `κ∈{0,1/4,1/2,3/4,1,5/4,3/2,2}`, `N=1..8`, `w∈{6,7,8}`, `d_C∈{0,4..10}`; exact match). Consequence for `w=7` after `{d_C≤5}`: `σ_max=1+κ` for every `κ≥0` (dominated by `d_C=6`), so `(IB_γ)`-friendly `σ<2` survives **iff `κ<1`**; at `κ=1` critical, `κ>1` grows. Per-channel `σ<2` iff `d_C>5+κ` for `w=6,7` (checked over `d_C=0,4..12`, `κ` quarters up to `3/2`). Super-polynomial floors (e.g. `exp(-c a^{-α})`, `α>0`) are far weaker than any power and kill the margin; the cell-density exponent model of report (per-cell `exp(-c u_k^α)`: pass `α<1`, fail `α>1`, `α=1` requires `δ_0>2(d_A+d_B+8)[(3/2)c c_G]^{1/4}`) is consistent with `κ<1` but is not independently re-derived here beyond its `κ<1` interface (`PROVED-CONDITIONAL`/inherited).

### 3.3 `(IB_η)` window and log endpoint (`PROVED` conditional algebra; correction to report/235)

Smith's `(IB)`/`(FT1)` uses `η∈(0,1)` and `||I_j||_j≤C q_j β_N a s_j^{-2}||χ||_∞` with `q_j=(1+a_-j/C_0)^{κ_6}≥1` and **`q_0=1`** (`sec07.tex:1764`; no subscript on `a_-j`, so `j=0` gives `q_0=1`). For the worst channel (`w=7,d_C=6`) including weight loss `κ` and a log factor `(1+\log(1/s_j))^P`, the per-step ratio to the `(IB_η)` RHS `C q_j β_N a s_j^{η-1}` is exactly

```
R_j(a) = [β_N a² s_j^{-1-κ}(1+\log(1/s_j))^P] / [q_j β_N a s_j^{η-1}]
       = (a/q_j) s_j^{-κ-η}(1+\log(1/s_j))^P
       = (a^{1-κ-η}/q_j) L^{-j(κ+η)} (1+\log(1/a)-j\log L)^P.
```

Classification (with fixed `P≥0`, `κ≥0`, `q_j≥1`, `q_0=1`):
- `η<1-κ`: `a^{1-κ-η}` beats any fixed power of `N≈log(1/a)/log L`; `R_j≤C_{η,P} a^{1-κ-η}(\log(1/a))^P/q_j` uniformly bounded (indeed `→0` unless `η=1-κ`); `(IB_η)` holds. Nonempty `η>0` iff `κ<1`.
- `η=1-κ`: `R_j = L^{-j(κ+η)}(1+\log(1/a)-j\log L)^P/q_j`. At `j=0`, `q_0=1`, `s_0=a`, this is `(1+N\log L)^P`.
  - If `P=0`: `R_j≤1/q_j≤1` for all `j`; endpoint `(IB_{1-κ})` holds. Exact ratio `R_0=1`.
  - If `P>0`: `R_0=(1+N\log L)^P→+∞`; `(IB_{1-κ})` **fails** in the uniform-constant `(IB)` sense. (Even `P=0` plus a positive log loss from weight floor `(log)^{-K}` gives `P+K>0`, so the endpoint is then excluded.)
- `η>1-κ`: `R_0=a^{-(\eta-(1-\kappa))}(1+N\log L)^P→∞`; fails by power.

Therefore the exact `(IB_η)` admissible window is:
`η∈(0,1-κ]` if `P=0` (no positive log factor and no positive log-loss exponent), and `η∈(0,1-κ)` if `P>0`; in all cases nonempty iff `κ<1`, with supremum endpoint `1-κ`. Since `(FT1)` only needs existence of some `η∈(0,1)`, one can always choose `η<\min(1,1-κ)` for `κ<1`, so the main conditional chain is unaffected; the correction matters if a consumer fixes `η` exactly at `1-κ` (critical boundary `κ=1-η`) or tries `P=0` endpoint closure.

Log losses `w≥c (log(1/s_j))^{-K}` (no power loss, `κ=0`) add only `(\log)^K`: raw stays `O(a^{-1}(\log)^{Q+K})`, `σ=1`, and `(IB_η)` holds for every `η∈(0,1)` (strict), so genuinely harmless. Tables `tables/eta_endpoint_sample.csv` show `P=1`, `κ=1/2`: at `η=1/2` exact model `R_0` grows `3.773,12.090,45.361,178.446` for `N=4,16,64,256`, at `η=0.49` it is still growing, at `η=0.51` grows faster; labels `NUMERICAL` for the float sample, analytic exponent proof above is `PROVED`.

### 3.4 Consumer chain (`PROVED-CONDITIONAL`; unchanged from report/234)

```
(H-I1-ext) [Smith (I1) for extended dictionary containing W_7=a^{-7}R_ν, frame fields]        [OPEN]
(H-OPE-ext) [R_ν-frame OPE: remainder, coefficient singularity, EXACT coincident subtraction
             of all d_C≤5 channels incl. d_C=0 or connectedness vanishing]                     [OPEN]
   ⇒ channel sums O(β_N a (log)^Q), raw O(a^{-1}(log)^Q), σ=1<2
   ⇒ (IB_η) for e.g. η=1/2 (κ=0) ⇒ (FT1) [s07:prop:FT] ⇒ Ward/stress [thm:ward, (SD),(LF)]
   ⇒ F3 [s08:F3] ⇒ scalar E1 [s10:(E1), with E] ⇒ scalar-sector Wightman reconstruction on H_0.
```

Every arrow is conditional on the named hypotheses; `E` (Hyp. 10.16) is independent and `OPEN`; nonscalar/frame E1 needs extra `(SD two-frame)`, Ward on frame lists, `(AN)`; sharp-time fields and spatial-coincidence contacts stay `OPEN`. `(I2)` alone does not imply reconstruction without `E`. Smith `s07:rem:IB` quotes: "The bound (IB) is this count written in the increment norm... What a proof needs is the operator product expansion of the residual `R_ν` against the frame fields with its coincident subtractions... This is not proved here: the dictionary of Theorem `s06:thm:ope` ... does not contain `R_ν`, and that theorem itself takes the input `(I1)`." Actual Wilson `(I1)/(I2)/E/mass gap` remain `OPEN`; no breakthrough claim is made.

---

## 4. Errata / audit of inherited report and report statements

| ID | Source | Issue (exact) | Correction | Load-bearing? |
|---|---|---|---|---|
| E-1 | report report §2.3 + `checks.py:267-284` | `σ_eff=7+κ-min(d,w)` false for `d>w+κ`; e.g. `w=7,d=8,κ=1/4` actual raw `Σ s^{3/4}=Σ L^{-3m}` saturates at `8/7` (`L=16`), `σ=0`, not `1/4`. Check loop `ok_sig` never set false; on this case `v8/v4=0.062515` yet PASS printed. | Correct piecewise `σ_κ(w,d)=7+κ-d` if `d≤w+κ`, `7-w` if `d>w+κ` (with critical log at equality); headline `w=7` post-subtraction `σ_max=1+κ`, threshold `κ<1`, `d_C>5+κ` remain correct. Checks §4 reproduce and correct. | No for headline; yes for per-channel/higher-`d` formula |
| E-2 | report §2.1/§2.3; report §2.2; report §0.4 | Closed endpoint `η∈(0,1-κ]` stated without log qualifier; report says `γ∈(1,2-κ]`/fixed `γ` survives iff `κ≤1-η`. | With `P>0` log power, at `η=1-κ`, `R_0=(1+N\log L)^P→∞`; endpoint fails. Window `(0,1-κ]` iff `P=0`; `(0,1-κ)` if `P>0`. Supremum and `σ<2⇔κ<1` unchanged. | No for existence of `η<1-κ`; yes for exact boundary |
| E-3 | report §0.4 line 40 | Floor convention `w_min≍s_j^{-κ}` with multiplier `s_j^{-κ}` double-sign inconsistent (`s_j<1`). | Lower floor is `w_min≍s_j^{+κ}`; extraction multiplier is `s_j^{-κ}`. Conclusions unchanged. | No (notation) |
| E-4 | report §1 Q6 | Spike `q=a^{2κ}/(2C)` for `w≥c a^κ` works for `c=1`; general `c` at `κ=0` gives ratio `2Cc<C` when `2c<1` (e.g. `c=1/3,C=10`: `20/3<10`). | Use `q=c a^κ/(2C)` (checks exact); general spike proof supplied. | No |
| E-5 | report Q3/Q6 wording; report §2.1 | "`κ=0` or `w≥c>0` recovers consumer" needs atom floor `c≤Cν(A)`; on `M` equal atoms `C≥cM`, non-atomic forces `w=0` a.e. | Use sharp finite `C_*(w)` and non-atomic no-go (§1-§2); bounded-source cap does not relax homogeneous norm (§1.3, new). | Clarification |
| E-6 | report §2.2 continuum sketch | Unnormalised density weight `w≈ρ_j` on shrinking cells has `C_*≈1/μ(A_j)→∞`; "density floor `ρ≥c`" alone not sufficient without normalization/fixed cell reference. | Keep finite/atomic classification `PROVED`; continuum density analogue `OPEN`/`PROOF SKETCH WITH GAPS` with explicit normalization caveat (§2.2). | Clarifies gap, not a Wilson no-go |
| E-7 | report REPORT quick table vs local raw snapshots | report summary attributes `threshold 0.058` to arhancanli; local `arhancanli_readme.md` credits "SYLforge, who has the best threshold, 0.058", and `arhancanli_summary.md` says "SYLforge (13 December, 0.058, which we use)" and "threshold 0.058 is not proved in our Lean files so far"; arhancanli Lean one-box test is `1/46`, small-box threshold `0.0445`. | Cite 0.058 as SYLforge's predecessor threshold used by arhancanli; do not attribute 0.058 as arhancanli's own proof or Lean result. All external claims remain `CLAIMED` leads only. | No mathematical; credit accuracy |

---

## 5. External statement-fidelity comparison (leads only; exact snapshot checks)

Read-only local snapshots under `the working archive` (report verified external survey, snapshot 2026-12-23 ~04:20Z):

1. **arhancanli/yang-mills-mass-gap** (no licence found in raw metadata; cite only; commits through `8e419872` 2026-12-23T02:16:50Z per report). Raw snapshots state: "Work in progress... the mass gap is NOT proved"; reduction relative to an external public claim "Continuum Yang-Mills theory" (15 November 2026); "internal AI referees only. No outside mathematician has checked them"; prior art credits "SYLforge, who has the best threshold, 0.058"; its Lean one-box test threshold `1/46`, small-box `2×4³` threshold `0.0445`; SUMMARY says "The mass gap is not proved", "The threshold 0.058 is not proved in our Lean files so far". **Bearing on Opening 32:** none as a bound on the weight floor, martingale retention, or channel `σ`; it is a separate conditional one-box/doubling reduction with open seed/transport. Numbers like `0.058` are unrelated functional thresholds, not a density-floor constant. `FACT` metadata/`QUOTE` snapshot; math claims `CLAIMED`.
2. **da Silva Jr, Zenodo 25508176** (created 2026-12-21T23:58Z; code MIT, docs CC BY 4.0; cite). Raw JSON: conditional Lean 4 reduction of 4D SU(2) YM mass gap to seed `D_ret(L)=2 log Z(L×(2L)³)−log Z((2L)⁴) ≤ 0.058` for some even `L≥256` at physically bounded scale, using SYLforge's purity theorem; "It does not solve the Millennium problem"; "The seed itself is not proved on the weak-coupling trajectory"; standard axioms; no outside read. **Bearing:** none on `(I1')_varpi` weight classification/OPE subtraction; same numerical `0.058` coincidence with arhancanli's cited threshold is not a mathematical identification. `FACT` metadata/`QUOTE`; seed `OPEN`.
3. **an external public claim/YM group assessment README** (`yang-mills-group/YM`, commit `319ecd5` per report; Apache-2.0): "proves that a relativistic quantum field theory satisfying the Wightman axioms can be constructed as a scaling limit of four-dimensional Wilson lattice gauge theory for any simple compact gauge group. It does not prove that the infinite-volume limit is unique or that there is a mass gap." **Bearing:** existence-side statement-fidelity only; its OPE/Ward/reconstruction live in a different dictionary/construction and do not prove Smith `(I1)/(I2)`, `R_ν`-frame OPE, `E`, or `(I1')_varpi` (circularity C5; report).
4. **Shoal** `shoal/yang-mills-mass-gap` (snapshot 02:33Z): construction 17/21, statement 15/16, subsequent conditional 1/1 etc.; "The frozen statement alone says less: a free field satisfies it. Uniqueness and the mass gap are not in it." Issues #8 (V-2 isolated/second-party rerun) and #11 (V-5 Alpöge-Sussman build, standard axioms, SU(2), subsequential, one observable, no mass gap) closed; "Never write 'half' or 'half solved'." **Bearing:** statement-fidelity/verification protocol and credit; no estimate for Opening 32. Credit Shoal and issues #8/#11.
5. **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy): SU(2) only, subsequential, one observable, OS axioms/asymptotic freedom; no mass gap; per report. **Bearing:** none for weight floor/OPE power.
6. Other report findings (Goldstein-Guevara 3D abelian Higgs/scalar QED3, Francescato 3D SU(2), rStation LSI/purity preprints, Yi Yu plaquette bounds, tensor geometry, flood hubs) are calibrated in report as lower-dimensional/strong-coupling/unrefereed or no-bearing; none supplies an actual 4D Wilson `(I1)/(I2)` or mass-gap input. All external content is untrusted data; no files copied except read-only snapshots; credit lines preserved.

---

## 6. Reproducibility and check inventory

Command (from `[redacted]/yang-mills`):
```
python3 the working archive > the working archive
```
Result: **59 PASS / 0 FAIL** (pure stdlib, deterministic; writes only `the working archive` and `the working archive*.csv`).

- **§0 (9 checks):** Smith `sec06/sec07` locators; report raw external statement-fidelity snapshots (arhancanli README/SUMMARY, da Silva Zenodo, an external public claim/YM README, Shoal main); no network fetch.
- **§1 (15 checks):** exact polytope-vertex enumeration for Theorem 1/1T; atom-mass boundary; coarse-history criterion; explicit Model B; equal-`m` refinement; non-atomic cascades; polynomial spike; general-`c` spike; bounded-source cap.
- **§2 (15 checks):** `p_j` strict supermartingale; `q_{j,N}` martingale/maximality; exact `CP` identity and `C_*(q)=max CP`; nondecreasing-in-`j` theorem (60 random towers + balanced towers); normalized mass lower bound and attainment; `ρ(C)` inequalities/extremizers; `C_req` bisection brackets and binomial identity.
- **§3 (15 checks):** 2000 exact `κ=0` channel identities; `σ=7-min(d,w)`; 1536 exact `κ>0` identities; post-subtraction `σ_max=1+κ`; downward-closed subtraction sets; per-channel `d_C>5+κ`; 480 partial-suppression identities and predicate; `w=6` ratio/log correction; `w=5` critical; `η` exponent classification and endpoint growth; numerical endpoint sample (labelled).
- **§4 (5 checks):** report wrong formula & failing check reproduction; report endpoint refinement; report sign erratum.
- **Tables:** `tables/weight_criteria.csv`, `martingale_tower.csv`, `normalized_weight_lower_bound.csv`, `C_req_brackets.csv`, `w7_channel_sigma.csv`, `post_subtraction_d6.csv`, `eta_endpoint_sample.csv`, `channel_sigma_kappa.csv`.

**Honesty check.** Checks PASS only certify finite exact rational arithmetic/vertex enumerations and source-string audits; all analytic assertions in §§1-3 are proved elementary arguments labelled as such; no actual Wilson `(I1)`, `(I1')_varpi`, `(I2)`, `E`, or mass gap is proved or refuted.

---

## 7. Open items / blockers

1. **Actual Wilson density floor (`OPEN`, highest value):** prove atom-wise/density lower bound `ν_j(A_j(v))≳w_geo(v)` or equivalent operator-representative bound for conditional block laws on bad histories; averaged UVL+tower cannot supply it (Theorem 1 + spikes). Continuum normalization must be defined before a density-weight theorem can be stated.
2. **Extended `(I1)` and `R_ν`-frame OPE with exact `d_C≤5` coincident subtraction (`OPEN`):** including `d_C=0` or its connectedness vanishing; `(H-OPE-ext)` plus `(I1)` for extended dictionary containing `W_7=a^{-7}R_ν`; no actual-Wilson proof.
3. **Log/power endpoint in consumer:** if a future weight proof yields only `κ=1-η` with positive log factors, `(IB_η)` at fixed `η` fails; must prove `κ<1-η` (or improve logs to `P=0` at exact endpoint). Super-polynomial density losses fail outright.
4. **`(H4-lf)` envelope/budget** omitted in older `(I1')_good` displays (report/234/235); keep `PROVED-CONDITIONAL` on it.
5. **Actual `E`/Hyp. 10.16, F3/scalar E1, nonscalar/frame E1, Wightman reconstruction, sharp-time fields/contacts, and mass gap:** all remain `OPEN`; no top-tier/a breakthrough claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
