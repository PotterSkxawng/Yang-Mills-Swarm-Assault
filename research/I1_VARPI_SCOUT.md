# R10 weighted (I1')_varpi: scout state map and exact tolerance-window endpoint

**Slot:** report (S Scout, Opening 32 / R10) · **Wave:** report · **Date:** 2026-12-23
**Files in working slot:** `REPORT.md` (scout note), `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (**3760 PASS / 0 FAIL**).
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED` only for attributed prior/external statements. No actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, or mass-gap proof is claimed.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2)/SU(N) Wilson status is unchanged and `OPEN`.** Smith `(I1)`, weighted pointwise `(I1')_varpi`, the extended residual `R_ν`-frame OPE with exact coincident subtraction of all `d_C ≤ 5` channels, `(I2)`/`(IB)`, `E`, and the mass gap remain `OPEN`. No breakthrough result or actual-Wilson counterexample is present. Clay remains unsolved; the verified report external survey contains no external estimate closing these inputs.
2. **Weight classification (`PROVED` finite/abstract; actual Wilson `OPEN`).** For an `h`-independent universal weight at level `j`, `C_WPD(w)=max_ω w(ω)/ν_j(A_j(ω))`; admissibility with constant `C` is `w(ω)≤C ν_j(A_j(ω))`. The pointwise-maximal weight is the atom mass `p_j(ω)=ν_j(A_j(ω))` (`C=1`), which is a **strict supermartingale** under refinement:
   `E[p_{j+1}|F_j](A)=Σ_{B⊂A}ν(B)^2/ν(A)≤ν(A)`, with mean `κ_j=Σ_A ν_j(A)^2` (collision probability `→0` on refining trees). The maximal nonnegative `ν`-martingale admissible with terminal bound `C p_N` is `q_{j,N}(A)=E_ν[p_N|F_j](A)=ν(A)CP_{j,N}(A)≤p_j(A)`, with `E[q_{j,N}]=κ_N`. No geometry-fixed/coarse-history weight, no uniformly positive weight, no tower-normalized likelihood weight with uniform `C` (`C≥1/κ_j`), and no strictly positive weight on a non-atomic receiving field exist as universal weights; adaptive bounded monotone weights lose `ρ(C)^N` per step (`ρ(C)=C` for `C≤1/2`, `1-1/(4C)` for `C≥1/2`). The conditional repair `w(A)≤C ν_j(A)` is valid **atom-wise/pointwise density**, not on coarse unions (exact counterexample). `(I1')_good` needs the omitted large-field envelope/budget `(H4-lf)`. Actual Wilson requires a new lower density/operator-representative/scalar-cavity input (`OPEN`).
3. **Channel power count and subtraction (`PROVED` algebra/kinematics; actual OPE/subtraction `OPEN`).** With `s_j=aL^j`, `a=L^{-N}`, residual weighted order `w` and channel dimension `d_C`, the raw pairing after the Ward factor `β_N a²/(2D)` is `a^{w-7}Σ_j s_j^{d_C-w}(log)^P`, with `σ(d_C,w)=7-min(d_C,w)` (critical `N=log(1/a)/log L` at `d_C=w`). For `w=7`:
   - after exact subtraction of all `d_C≤5`, `d_C=6` gives raw `a^{-1}L(1-a)/(L-1)` (`σ=1<2`, lattice `β_N a L(1-a)/(L-1)≤2β_N a`); `d_C=7` is `N` (log only); `d_C≥8` is `O(1)`;
   - unremoved `d_C=5` gives raw `a^{-2}·[1,4/3)` (`σ=2` critical, no margin); unremoved `d_C=4` gives `a^{-3}·[1,8/7)` (`σ=3` divergent); unremoved `d_C=0` (`sFiveV_0=R`, `sFiveV_{1,2,3}=0`) gives raw `σ=7` (`a^{-5}` lattice);
   - the minimal downward-closed subtraction cut is `{d_C≤5}` = `{0,4,5}` (or `{4,5}` if `d_C=0` is removed by connectedness/zero-momentum); leaving `d=5` fails and leaving `d=4` diverges for every `w`;
   - parity `w≥7` removes only the critical `d_C=6` logarithm: a consistently counted hypothetical `w=6` residual after exact subtraction gives `β_N a N` (raw `a^{-1}N`, `σ=1` with log), not `O(β_N)` (`σ=2`); the literal `σ=2` reading double-counts the dimension shift.
   - Weight-loss floor `w≥c s_j^{κ}` (`κ≥0`; equivalently unweighted bound degrades by `s_j^{-κ}`; note the floor direction `s_j^{+κ}`, not `s_j^{-κ}`) gives raw `σ=1+κ`; `(IB)` survives iff `κ<1`; the integer subtraction threshold is `d_C>5+κ`, i.e. `m>4+κ` (`d_C≤5` for `κ<1`, `d_C≤6` for `1≤κ<2`).
4. **New scout sharpening: exact `(IB_η)` tolerance window and endpoint (`PROVED` algebra, conditional on the same open inputs).** Let `Q=P+K` be the total log exponent (OPE log power `P` plus log-loss `K`). Under a floor `w≥c s_j^{κ}(log(1/s_j))^{-K}`, after `d_C≤5` subtraction the per-step channel bound divided by the `(IB_η)` right side (using Smith's `(LF)` producer bound `||I_j||≤C q_j β_N a s_j^{-2}` with `q_j=(1+a_-j/C_0)^{κ6}≥1`, `q_0=1`) is
   ```
   B_j / [C_η β_N a s_j^{η-1}] = a s_j^{-(κ+η)} (log(1/s_j))^Q / q_j
        = a^{1-κ-η} L^{-j(κ+η)} (log(1/s_j))^Q / q_j.
   ```
   Hence:
   - `0<η<1-κ` (`κ<1`): ratio `≤C_{η,Q} a^{1-κ-η}(log(1/a))^Q→0`; `(IB_η)` holds for every `Q≥0`.
   - `η=1-κ` (**endpoint**): ratio is `L^{-j}≤1`; it holds iff `Q=0` (ratio `≤1`), and **fails whenever `Q>0`** because the `j=0` term equals `(log(1/a))^Q/q_0=(N log L)^Q→∞` since `q_0=1`.
   - `η>1-κ`: the `j=0` term grows like `a^{-(η+κ-1)}(log(1/a))^Q/q_0→∞`.
   - `κ=1` is critical (`O((log)^Q)` lattice total, no decay); `κ>1` grows. Smith's `(IB)`/`(FT1)` needs only some `η∈(0,1)`, so any `κ<1` still yields the conditional chain by choosing an interior `η<1-κ`; the endpoint is not needed and is generally false with logs (`(IB)` itself has no log factor). This qualifies the closed endpoint notation `η∈(0,1-κ]`: closed only in the log-free idealization `Q=0`.
5. **Public-summary corrections recommended (read-only audit; public summaries not edited by this slot).**
   - `OPEN_PROBLEMS.md` item 13 still lists "parity weight at least 7" and omits exact `d_C≤5` coincident subtraction: replace parity wording by exact subtraction of all `d_C≤5` channels (load-bearing for `σ<2`), note parity `w≥7` removes only the critical `d_C=6` logarithm, and record the atom-wise density-floor replacement for `(I1')_varpi` (averaged UV localization + tower alone give only the tautological atom-mass weight).
   - `I1_I2_WEIGHTS.md` tables/status omit the `d_C=0` channel (raw `σ=7` if unsubtracted) and the weight-loss `κ<1` / `(IB_η)` window including the endpoint qualification above.
   - Working `OPE.md` still carries the stale weight-6 `σ=2` / "one power" sentence; `I1_I2_FIX.md` still carries the event-wise repair wording (both already corrected in report/235 and the report reports).
   - Weighted `(I1')_varpi` obstruction timing: the literal `varpi` geometry weight is far larger than weak-coupling atom masses `exp(-c u^α)` (`log varpi=-(log u)^{p_0}` vs `-u`), so `ν_j(A_j(v))≥c varpi(v)` fails by a super-polynomial factor in the Gaussian model; a useful instance-specific target is a floor `w≥c s_j^{κ}` with `κ<1` (or log loss), not literal `varpi`.
6. **External scope (verified via report; `CLAIMED`/leads only, no input to actual-Wilson proof).** arhancanli/yang-mills-mass-gap (created 2026-12-22, pushed through 2026-12-23T02:16Z; no licence → cite only, do not copy) is an unrefereed WIP conditional one-box reduction relative to OpenAI informal 15 Nov with open threshold `0.058`, Lean step-a threshold `1/46`, small box `2×4^3` up to `b≤0.91`; its functional `D(n)` is not Smith `(I1')_varpi`/`R_ν` OPE and it explicitly says "mass gap NOT proved". da Silva Jr (Zenodo 25508176, MIT) gives a Lean reduction to the open seed `D_ret(L)=2logZ(L×(2L)^3)-logZ((2L)^4)≤0.058` for some even `L≥256`; unrelated one-box defect, no Opening-32 input. Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) and OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence-only, no unique infinite-volume limit, no mass gap) have a different construction/dictionary and do not discharge Smith's `(I1)`/residual OPE. No external estimate closes `(I1)`, `(I1')_varpi`, `(I2)`, or `E`.

---

## 1. State map (proved / claimed / open)

| Item | Content | Label |
|---|---|---|
| Universal state-dependent WPD constant | `C_WPD(w)=max_ω w(ω)/ν_j(A_j(ω))`; maximal atom mass `p_j=ν_j(A_j)` with `C=1`; every admissible `w≤C p_j` | `PROVED` finite/abstract |
| Atom-mass supermartingale / sequential martingale | `E[p_{j+1}|F_j]=p_j CP_{j,j+1}≤p_j`, mean `κ_j=Σν_j(A)^2`; maximal tower-controlled `q_{j,N}=E[p_N|F_j]=ν(A)CP_{j,N}≤p_j`, mean `κ_N` | `PROVED` finite/abstract |
| No non-degenerate universal weight | geometry-fixed Model B fails (`w_Z ε/q→∞` for `q<w_Z/C`); `M` equal atoms require `C≥c_0M`; non-atomic `w=0` a.e.; normalized likelihood `C≥1/κ_j`; adaptive `ρ(C)^N`, `C_req~N/(4log(1/c))` | `PROVED`/`COUNTEREXAMPLE` abstract |
| Conditional repair / `(H4-lf)` | event-wise `w(A)≤Cν_j(A)` false on coarse unions; true only atom-wise/pointwise; `(I1')_good` needs large-field envelope/budget `(H4-lf)` | `PROVED`/`COUNTEREXAMPLE` abstract |
| Channel sums `T(w,d_C)` | `d<w`: `β_N a^{d-5}(1-a^{w-d})L^{w-d}/(L^{w-d}-1)` (independent of `w`); `d=w`: `β_N a^{w-5}N`; `d>w`: `β_N a^{w-5}(1-a^{d-w})/(L^{d-w}-1)`; raw `σ=7-min(d,w)` | `PROVED` algebra |
| `w=7` after `d_C≤5` subtraction | `d=6`: raw `a^{-1}L(1-a)/(L-1)`, `σ=1`; `d=7`: raw `N`; `d≥8`: raw `O(1)`; lattice `O(β_N a(log)^Q)` | `PROVED` algebra; actual OPE `OPEN` |
| Low channels / minimal cut | `d=0` raw `σ=7`; `d=4` raw `σ=3`; `d=5` raw `σ=2`; minimal cut `{0,4,5}` (or `{4,5}` if `d=0` connectedness-killed); `d=1,2,3` absent | `PROVED` algebra; subtraction `OPEN` |
| Weight-6 correction | consistent `w=6` after subtraction: `d=6` gives `β_N a N` (raw `σ=1` with log), not `σ=2`; parity `w≥7` removes only the log | `PROVED` algebra / `COUNTEREXAMPLE` to sharpness reading |
| Weight-loss floor | `w≥c s_j^{κ}`: raw `σ=1+κ`, `κ<1` required, subtract `d_C>5+κ` (`m>4+κ`); `κ=1` critical; log loss harmless at power level; floor direction `s_j^{+κ}` | `PROVED` algebra; chain `PROVED-CONDITIONAL` |
| Exact `(IB_η)` endpoint | interior `0<η<1-κ` all `Q`; endpoint `η=1-κ` iff `Q=0` (else `j=0` term `(NlogL)^Q→∞`); `η>1-κ` fails | `PROVED` algebra (this note) |
| Per-cell density-floor model | `M_eff=[2(d_A+d_B+8)/δ_0]^4`; per-cell floor `exp(-c u_k^α)`: `α<1` passes, `α>1` fails, `α=1` iff `δ_0>2(d_A+d_B+8)[(3/2)c c_G]^{1/4}`; fixed power floor iff `M<1/α_0` | `PROVED` in explicit model; actual Wilson `OPEN` |
| Consumer chain | `(H-I1-ext)+(H-OPE-ext)` ⇒ `(IB_η)` ⇒ `(FT1)` ⇒ Ward/stress (`SD`,`LF`) ⇒ scalar `E1` with `E` ⇒ scalar-sector Wightman; nonscalar needs extra `(SD two-frame)`, Ward on frame lists, `(AN)` | `PROVED-CONDITIONAL` / `OPEN` |
| Actual Wilson `(I1')_varpi`, `(I1)`, `(I2)`, `E`, mass gap | unchanged | `OPEN` |

---

## 2. Exact endpoint/tolerance-window lemma (proof algebra)

Let `s_j=aL^j`, `a=L^{-N}`, `0≤j<N`. Assume the extended dictionary/residual OPE inputs `(H-I1-ext)+(H-OPE-ext)` with exact removal of all `d_C≤5` channels, and a floor `w≥c s_j^{κ}(\log(1/s_j))^{-K}` (so `|G_j|≤Cε s_j^{-κ}(\log)^K` on bad states). Then the worst remaining `d_C=6` step is
`B_j ≤ C β_N a² s_j^{-1-κ}(\log(1/s_j))^Q`, `Q=P+K`.
Using `||I_j||_j≤C_♯ q_j β_N a s_j^{-2}||χ||_∞` (Smith `(LF)`), the `(IB_η)` RHS is `C_η β_N a s_j^{η-1}`, so
```
ratio_j = a s_j^{-(κ+η)} (log(1/s_j))^Q / q_j
        = a^{1-κ-η} L^{-j(κ+η)} (log(1/s_j))^Q / q_j.
```
- `η<1-κ`: `a^{1-κ-η}` dominates the fixed log power; bounded uniformly, with `q_j≥1`.
- `η=1-κ`: exponent `0`; `L^{-j}≤1`; the `j=0` term is `(N log L)^Q/q_0=(N log L)^Q` (`q_0=1`), bounded iff `Q=0`. Thus the endpoint is included only in the log-free case.
- `η>1-κ`: the `j=0` term is `a^{-(η+κ-1)}(N log L)^Q→∞`.
All identities are exact rational powers (`L=256`, `κ=k/4`, `N=1..4`; `ln 3>1` via rational atanh series; checks §4).

**Consequence.** `(IB)`/`(FT1)` only requires `∃η∈(0,1)`; any `κ<1` works by choosing `η<1-κ` (e.g. `η≤1/2` if `κ≤1/2`). The closed endpoint `η=1-κ` is not load-bearing and is false whenever any OPE or floor log factor is present (`Q>0`). report's per-step `(IB_η)` statement should be read with this `Q=0` qualification at the endpoint; its `(FT1)` open window is correct.

---

## 3. Top three concrete attacks

### A1 - Instance-specific minimal-floor density estimate (`(I1')_varpi`; `OPEN`)
Prove or refute a **pointwise/atom-wise local density lower bound** on bad receiving states: `ν_j(A_j(v))≥c s_j^{κ}` with `κ<1` (or chart density `ρ_j(v)≥c`), sufficient by §2 for the consumer chain with interior `η<1-κ`. Do **not** target the literal `varpi` weight: `varpi(g)=exp(-c_ϖ(\log u)^{p_0})` is vastly larger than weak-coupling atom masses `exp(-c u^α)` (`\log varpi=-(\log u)^{p_0}` vs `-u`), so `ν_j(A)≥c varpi` fails by a super-polynomial factor in the Gaussian model; geometry-fixed weights also fail Model B. In the per-cell model `M_eff=[2(d_A+d_B+8)/δ_0]^4` gives `κ=(3/2)c c_G M_eff` at `α=1`: with `δ_0=1`, `d_A+d_B=4` needs `(3/2)c c_G<1/331776≈3.0e-6`, and `d_A+d_B=8` needs `<1/1048576≈9.5e-7`; a product over all `M_eff` cells is hopeless for natural constants, so the attack must use local conditional density/operator/cavity bounds or prove cancellation reducing the cell count. Toy calibration: uniform binary depth `N` has floor `a=2^{-N}` (`κ=1` critical); balanced `q=1/2` split at `a=4^{-N}` has floor `a^{1/2}` (`κ=1/2<1`). Universal-over-all-`h` no-go theorems do not apply to the actual born `G_j`, so this instance-specific target is non-circular provided the weight is independent of `h`.

### A2 - Exact `d_C≤5` coincident subtraction and extended dictionary (`(I2)`; `OPEN`)
1. Handle `d_C=0` (`sFiveV_0=R`; raw `a^{-5}`, `σ=7`) by connectedness/zero-momentum or include it in subtraction.
2. Identify `d_C=4` (`V_4≅Sym²Λ²R⁴`, dim 21; raw `σ=3`) and `d_C=5` (`V_5` dim 120, `DF` dim 84; raw `σ=2`) with low parts `K_j` in Smith's low-telescope construction; alternatives: partial coefficient gain `a^θ` with `θ>1` for `d=4` or `θ>0` for `d=5`.
3. Use exact `B_4` character data: `Hom_{B_4}(R^4,V_5)=3=Hom_{B_4}(R^4,DF)`, `Hom_{B_4}(R^4,V_5/DF)=0`, central traces `+21,-120,-84`; every `B_4`-equivariant `R^4→V_5` lands in `DF`. Extend to `Hom_{B_4}(Sym^m R^4⊗R^4,V_5/DF)` for the derivative orders of `W_7`; vanishing at low `m` would restrict weight-5 residuals to gradient/Bianchi terms absorbable into low-telescope pieces.
4. Keep parity in its correct role: `w≥7` removes only the critical `d_C=6` log; exact subtraction of `d_C≤5` supplies the `σ<2` margin.

### A3 - Consumer-window/log audit, statement fidelity, Lean pack (`PROVED` algebra + `OPEN` inputs)
1. Pin the actual OPE log power `P` and any log-loss `K`; use `0<η<1-κ` when `Q=P+K>0`, and only use the endpoint `η=1-κ` if a log-free `Q=0` bound is proved.
2. Verify per-step `(IB_η)` requires per-step absolute channel bounds (not only the summed total) plus the `(LF)` producer bound; confirm `q_0=1`; retain scalar-sector probe scope of `thm:ward` and `E`-dependence of scalar `E1` (no `(I2)`-alone reconstruction).
3. Formalize finite exact shells in Lean: finite-tower `C_WPD`/`q_{j,N}` supermartingale identities; `σ=7-min(d_C,w)` geometric sums and minimal cut `{0,4,5}`; `d_C=0` divergence; endpoint lemma `η=1-κ` iff `Q=0`. Audit statement fidelity of external conditional reductions (different one-box functionals) and Shoal/OpenAI existence scope.

---

## 4. External credits and scope (leads only; no copied files)

- report global external survey (2026-12-23): Clay unsolved; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence-only, explicitly no unique infinite-volume limit and no mass gap); KITP statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy; SU(2), subsequential, one observable, no gap); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0), not 4D; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), not 4D; rStation #2/#4/#10/#11/#20 (AI-generated, no explicit licence, cite only) and OpenAI Haldane (Sept 24, 2026)/Grover `arXiv:2611.07400` one-box/purity templates only; Misumi `arXiv:2612.00849`; Shen `arXiv:2611.39042`; Piazza-Shen `arXiv:2610.35286`; Nissim `arXiv:2510.22788`; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0; PR #339 free-field control); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); Yi Yu Zenodo 25530047 (no licence; cite only); Cohen "One phase or many?" (Nov 27, 2026; no gap theorem).
- arhancanli/yang-mills-mass-gap (created 2026-12-22, pushed 2026-12-23T02:16Z; no licence → cite only): WIP unrefereed conditional one-box reduction vs OpenAI informal 15 Nov, open threshold `0.058`, Lean step-a `1/46`, small box `2×4^3` `b≤0.91`, "mass gap NOT proved"; different functional, no density floor/OPE substitution.
- da Silva Jr, Zenodo 25508176 (MIT): Lean reduction to open seed `D_ret(L)≤0.058` for some even `L≥256`; unrelated functional.

---

## 5. Reproducibility

`python3 checks.py` (pure Python 3 stdlib, deterministic; writes only `checks.log`; read-only elsewhere) gives **TOTAL PASS 3760 FAIL 0**: Smith locators; 10-atom rational tower WPD/spikes/supermartingale/collision probabilities `κ_j`, `CP_A=1/5`, `q_{1,N}(A)=1/12`, maximal sequential martingale identities, random rational trees, Model B/coarse-union counterexamples, uniform-floor and adaptive-`ρ(C)` checks; dyadic tower exponents (`κ=1` critical vs `κ=1/2`), atom-wise criterion, `M_eff`/`α_param` boundary `1/331776`/`1/1048576`; 1440 geometric-sum identities (`L=2,3,5,7`, `N=1..6`, `w=5..9`, `d=0..12`), unremoved `d=0,4,5`, weight-6 critical ratio `N(L-1)/(L(1-a))`, minimal cuts `{0,4,5}` / `{4,5}`, exact weighted sums for `κ=k/4` (`L=16`) and thresholds; exact endpoint/window ratios `a^{1-κ-η}L^{-j(κ+η)}` (`L=256`), endpoint log growth `(N ln 3)^Q>N^Q`, `(IB_η)` ratios, critical `η=1`. All checks are finite exact arithmetic or text locators; analytic assertions are limited to the labelled algebra/conditional reductions above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
