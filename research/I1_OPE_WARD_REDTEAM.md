# Weighted (I1)/I2, exact OPE subtraction, Ward/F3, and scalar reconstruction: independent red-team replication

**Role:** adversarial/referee replication (Campaign C19, X2) · **Date:** 2026-12-23
**Labels:** `PROVED` (complete elementary/exact finite argument), `PROVED-CONDITIONAL` (named unproved inputs), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (finite/kinematic model, never actual 4D Wilson unless stated), `OPEN`.
**Scope statement:** every actual 4D SU(2) Wilson input remains `OPEN`; no unconditional actual-Wilson theorem, breakthrough candidate, or Clay claim is made. All exact results below are finite probability, finite channel algebra, or conditional inference; the kinematic channel model is not a construction of a Wilson correlator or OPE coefficient.

**Reproducibility.** A from-scratch pure-stdlib exact-`Fraction` checker verifies **20,249 assertions, 0 failures** (`checks.py` → `checks.log`): exact finite-state weight constants and bounded-source caps; sequential supermartingale/martingale floor criteria for a 4-level 6-atom tower and explicit normalized construction; exact channel sums over all `(L,N,w,d)` and quarter-fractional weight-loss grids; sparse-spectrum worst-channel and minimal-cutoff tables; subtraction-error models and projection identities; per-step vs summed dilution; endpoint log growth; representation dimensions/parity minima; acyclicity of the conditional reconstruction DAG. No files are read by the checker.

---

## 0. Verdict card

| # | Target / claim | Independent replication | Verdict |
|---:|---|---|---|
| 1 | Finite-state admissibility: `C_WPD(w)=max_ω w(ω)/ν(A_j(ω))`; unique maximal weight `w_*=ν(A_j)` (`C=1`); coarse-history `C=max_Z w_Z/min_{A⊂Z}ν(A)`; floor `m≤C p_min`; bounded-source cap leaves homogeneous universal ratio unchanged | Exact proofs re-derived; exhaustive rational spikes and partition checks | `PROVED` finite/abstract |
| 2 | Sequential tower: `p_j=ν(A_j)` strict supermartingale (`E[p_{j+1}|F_j]=p_j CP_{j,j+1}≤p_j`); unique maximal terminal-bounded martingale `q_{j,N}=E[p_N|F_j]=ν(A)CP_{j,N}`; sharp tower floor `m≤C min_A q_{j,N}(A)`; normalized criterion `m≤1`, `Cκ_N≥1`, `m≤C min_{j,A}q_{j,N}` | Exact tower identities, explicit normalized construction, random-tower monotonicity of `C_*(q_{j,N})` | `PROVED` finite tower |
| 3 | Channel sums and power margin: raw `=a^{w-7}Σ_j s_j^{d-w-κ}` gives `σ(w,d;κ)=max(7-w,7-d+κ)`; critical log only at `d=w+κ`; `κ=0`: `σ=7-min(w,d)`; `w=6,d=6` gives `σ=1` with log, not `σ=2` | Re-derived; exact sums on 3,360 unweighted + 7,776 weighted tuples; `Q` ranges corrected (`Q<1` for `d>w`) | `PROVED` algebra; actual OPE use `PROVED-CONDITIONAL` |
| 4 | Minimal coincident subtraction: physical spectrum `D={0}∪{4,5,6,…}` (dimensions `1+21+120=142` at low grade); formal minimal downward-closed set `{0,4,5}`; `{4,5}` only if the `d_C=0` channel vanishes for all probes | Exact enumeration; single-field `d_C=0` covariance vanishing proved; multi-field/contact survival `OPEN` | `PROVED` algebra / `OPEN` multi-field |
| 5 | Exact tolerance: unremoved `d_C=4,5,0` give `σ=3,2,7`; uniform/local `a^η` suppression gives `σ_eff=max(7-w,7-d-η)`, thresholds `η>1,0,5`; UV-enhanced `(a/r)^η` gives no exponent gain; finite-order `g(r)^n` gives only log loss | Exact identities and thresholds on rational grids; analytic log-loss proof | `PROVED` kinematic |
| 6 | Sparse-channel bottleneck correction (new exact statement, §2): for cutoffs `m<4`, exact worst surviving physical channel is `d=4`, not `d=m+1`; exact `σ_worst` and minimal cutoff `m_min(κ)=floor(4+κ)+1` | Brute-force versus closed formula; explicit strict counterexample `m=0` (`3` vs `6`) | `PROVED` algebra / `COUNTEREXAMPLE` to over-generic exactness |
| 7 | Endpoint window (new unified form, §3): with net log power `Q`, `δ=1-κ-η`, per-step ratio behaves as `a^δ(1+N log L)^Q/q_j`; `δ>0` always bounded; `δ=0` bounded iff `Q≤0` (Smith `q_0=1`); `δ<0` diverges; Smith `(FT1)` restricts `η∈(0,1)` | Exact rational log enclosures; endpoint monotonicity/growth; analytic proof | `PROVED` algebra / `PROVED-CONDITIONAL` on Smith inputs |
| 8 | Conditional scalar reconstruction chain `(H-I1-ext)+(H-OPE-ext)` ⇒ `(IB_η)` ⇒ Ward/stress ⇒ F3 ⇒ (with `E`) scalar E1 ⇒ scalar Wightman on `H_0`; acyclic; nonscalar/frame E1 separate | Primary-locator statement fidelity checked; DAG acyclic; no cycle through `E`/`I2` | `PROVED-CONDITIONAL`; all Wilson leaves `OPEN` |
| 9 | Actual 4D SU(2) Wilson density floor, `(I1)`, `(I2)`, exact coincident subtraction, `E`/Hyp. 10.16, scalar/frame Wightman reconstruction, mass gap | No proof or refutation supplied by this report or by any replicated note | `OPEN` |

---

## 1. Independent exact replication and audit of existing check logs

The strongest opening-32/33 algebraic claims are stable under independent exact recomputation. I also re-executed the current pure-stdlib checkers of the opening-32/33 notes: current logs are **59/0** (B2 weight classification), **20,779/0** (bridge), **157/0** (Opening-33 B1), **140/0** (Opening-33 independent B1), **5,741/0** (Opening-33 B3), **47/0** (Opening-33 bridge), **165/0** (Opening-33 computation), **188/0** (Opening-33 referee), **108/0** (Opening-33 scout). In particular the current Opening-33 B1 log is **157 PASS / 0 FAIL**, and the current B2 log is **59 PASS / 0 FAIL**; a synthesis/audit line reporting "225 PASS / 8 FAIL" or stale failing logs is not reproducible against the current files and should be withdrawn as stale/misattributed (it likely predates the final checker revision). The findings below are independent of those scripts.

---

## 2. Sparse-channel bottleneck theorem (correcting `m<4` exactness)

**Physical channel spectrum.** Smith's low-grade spaces give `fiveV_0=R`, `fiveV_1=fiveV_2=fiveV_3=0`, `dim fiveV_4=21`, `dim fiveV_5=120`; hence the nonzero channel dimensions are
`D = {0} ∪ {4,5,6,…}` (not all integers). This is a `PROVED` finite-dimensional/representation fact.

**Theorem (sparse worst channel).** Let `m∈Z_{≥-1}` be a subtraction cutoff removing all physical channels `d≤m`, and define
```
d_next(m) = 0          if m=-1,
          = max(4,m+1) if m>=0.
```
Then for residual order `w` and weight-floor loss `κ≥0`, the exact worst unremoved exponent is
```
σ_worst(w,κ;m) = max( 7-w, 7 - d_next(m) + κ ).
```
Consequently `σ_worst<2` iff `w≥6` and (for `m≥0`) `d_next(m)>5+κ`, equivalently `m>4+κ`; the minimal integer cutoff is `m_min(κ)=floor(4+κ)+1`. At `κ=0` this is `m=5` (`{0,4,5}`), with `m=4` leaving `d=5` at `σ=2` (no margin). **Proof.** For `d>w+κ` the exponent is `7-w` and is constant; for `d<w+κ` it is `7-d+κ`, strictly decreasing in `d`, so the worst unremoved channel is the smallest `d∈D` with `d>m`, namely `d_next(m)`. Maximizing gives the boxed formula. ∎

**Correction/erratum.** Generic statements writing the exact worst exponent as `max(7-w,6-m+κ)` for every integer `m` (with "lowest unsubtracted channel `d_0=m+1`") are exact only on an all-integer dimension list; on the physical spectrum `D` they overestimate for `m=0,1,2` (where the actual next channel is `d=4`, giving `3+κ`, not `6+κ,5+κ,4+κ`). Explicit witness: `w=7, κ=0, m=0` gives exact worst `σ=3` (`d=4`), generic formula `σ=6`; `m=1`: `3` vs `5`; `m=2`: `3` vs `4`; `m=3`: both `3`. The threshold `m>4+κ` and minimal cutoff `m_min=floor(4+κ)+1` are unaffected. Also, `m=0,1,2,3` all remove only `{0}` and define the same projection on `D`; the finite-channel projection `S_m` is idempotent with kernel `{d∈D:d≤m}` and leading surviving power at `d_next(m)`. With an extra global channel damping `a^θ`, the exact worst exponent is `max(7-w-θ, 7-d_next(m)+κ-θ)`, not the generic `max(7-w-θ,6-m+κ-θ)` when `m<4`.

---

## 3. Unified endpoint log-window theorem

Let `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, `j=0,…,N-1`, with floor `w_j≥c s_j^κ (log(1/s_j))^K` (so the coefficient bound carries `s_j^{-κ}(log(1/s_j))^{-K}`), channel coefficient log power `P`, and **net** log power `Q:=P-K∈R`. In the worst `d_C=6, w=7` channel, the per-step ratio to Smith's `(IB_η)` RHS is bounded by
```
R_j ≤ a s_j^{-κ-η} (1+log(1/s_j))^Q / q_j,     q_j=(1+a_- j/C_0)^{κ_6}≥1, q_0=1.
```
Put `δ:=1-κ-η`. Since the factor `(1+log(1/s_j))` and `s_j^{-κ-η}` are both maximized at `j=0`, the exact criterion for the crude per-step bound is:
- **`δ>0`:** `R_j ≤ a^δ (1+N log L)^Q/q_j`, bounded uniformly in `N` for every fixed real `Q` (for `Q>0` use `sup_{x≥0}(1+x)^Q e^{-δx}=M(δ/Q)^Q<∞`, with `M(c)=1` for `c≥1` and `e^{c-1}/c` for `0<c<1`; for `Q≤0` bound by `1`). So `(IB_η)` holds for every `η<1-κ`.
- **`δ=0` (`η=1-κ`):** `R_j=(1+\log(1/s_j))^Q/q_j ≤ (1+N log L)^Q`; at `j=0` with `q_0=1`, `R_0=(1+N\log L)^Q`. This is bounded in `N` **iff `Q≤0`** (for `Q>0` it diverges like `(log(1/a))^Q`; for `Q≤0` it is ≤`1`). An extra compensating lower bound `q_0≥c(1+N\log L)^Q` would restore the endpoint, but is not Smith's input (`q_0=1`).
- **`δ<0`:** at `j=0`, `R_0=a^{-|δ|}(1+N\log L)^Q→∞` for every finite `Q`.

**Corollary (exact consumer window).** With Smith's `(FT1)` quantifier `η∈(0,1)`:
- nonempty window iff `κ<1`;
- if `Q≤0`: `η∈(0,min(1,1-κ)]` (endpoint `η=1-κ` valid; when `κ=0`, `η=1` is still outside Smith's `(0,1)`, and any `η<1` works);
- if `Q>0`: `η∈(0,min(1,1-κ))` (endpoint excluded);
- if `κ≥1` with the fixed `{0,4,5}` subtraction, no positive `η` gives a power margin; however subtracting all physical channels up to `m_min(κ)=floor(4+κ)+1` **does** restore `σ_worst<2` for every finite `κ` (likely the sharpest correction to the over-broad statement that `κ≥1` cannot be saved by any finite subtraction). The gain is purchased by strictly stronger subtraction hypotheses beyond Smith's `d_C≤5`.

**Convention bridge.** Notes using floor `(log)^{-K}` with loss `Q=P+K` and notes using floor `(log)^K` with gain `P-K` are the same theorem after `Q=P∓K`; the exact boundary is always `Q≤0`, not "`P=0`" or "`P≤K`" without specifying the sign convention. At `κ=0, Q=0`, the boundary `η=1` has a log-loss in the summed I-norm (`~β_N a N`) and is outside Smith's range; statements placing `η=1`/`γ=2` "inside" or closing `(0,1-κ]` without `Q≤0` require correction (the survival verdict `κ<1` is unchanged).

---

## 4. Error-model and subtraction-algebra audit

1. **Unremoved low channels:** for `w=7,κ=0`, `d_C=4` gives raw `σ=3` (lattice `a^{-1}`), `d_C=5` gives `σ=2` (critical, no `γ>1` margin), `d_C=0` gives `σ=7`; these are independent of `w≥5`. Uniform/local relative error `a^η`/`r^η` shifts `d=4` to `σ_eff=3-η` (need `η>1`), `d=5` to `2-η` (need `η>0`), `d=0` to `7-η` (need `η>5`). With `w=7`, local `r^η` gives exact `σ_eff=max(7-w,7-d-η)=max(0,7-d-η)` after including the `d+η≥w` branch; thresholds unchanged.
2. **UV-enhanced `(a/r)^η=L^{-η j}`:** multiplies the `j`-th term by `L^{-η j}`; for `d<w` the sum stays dominated by `j=0` (where `(a/r)^η=1`), so the raw exponent remains `7-d` for every `η≥0` - no gain. Hence a purely UV-enhanced error model cannot replace subtraction at `d_C=4,5`.
3. **Finite-order `g(r)^n` remainder:** for `d=5`, `g(s_j)^n~(log(1/s_j))^{-n/2}` gives `Raw~a^{-2}N^{-n/2}`: `a^2 Raw→0` but `a^{2-δ}Raw→∞` for every `δ>0`; it is logarithmic, never a power margin.
4. **Per-step versus summed:** exact example `L=4,N=4,η=1/2,κ=0,P=K=0`, spike at coarsest `j=3`: per-step ratio `a s_3^{-1/2}A=A/128` gives `A≤128`; summed bound gives `A≤1920`, dilution factor `15`. A summed remainder bound cannot replace per-step `(IB_η)`.
5. **Post-subtraction constants:** `d=6` raw `a^{-1}L(1-a)/(L-1)≤2a^{-1}`; `d=7` raw `N` (critical log only); `d≥8` raw `≤1/(L^p-1)` with tail `Σ_{p≥1}1/(L^p-1)=C_L≤L/(L-1)^2` (`C_2≈1.60669515`, certified upper `<1.608`). For `w=6,d=6` consistent raw is `a^{-1}N` (`σ=1` plus log), not `O(1)` (`σ=2`); the discrepancy is the double-count of the dimension shift.
6. **`d_C=0` connectedness caveat.** For a single-field connected probe, a deterministic identity-channel coefficient drops out (`Cov(F,c)=0`; equivalently `μ_a(A^χ_0)=0`), so `{4,5}` suffices in that restricted case. For multi-field probes, an identity channel inserted in the `R_ν`-frame OPE can multiply remaining connected fields and contact distributions supported on the coincidence diagonal can survive; hence the general downward-closed minimal set is `{0,4,5}`, and the multi-field vanishing/subtraction is part of the `OPEN` `(H-OPE-ext)` input. Reports claiming connected covariance automatically makes `{4,5}` minimal in all cases overstate the proved scope; reports claiming `{4,5}` fails even for single-field probes must state the multi-field/contact qualification.

---

## 5. Ward/F3 and scalar reconstruction: conditional chain with constants

The conditional inference graph verified acyclic (all actual-Wilson premises `OPEN`):
```
(H-I1-ext): Smith pointwise joining-scale (I1) for extended dictionary containing W_7=a^{-7}R_ν,
            renormalized representative, lower-mixing partners, frame fields.        [OPEN]
(H-OPE-ext): R_ν-frame OPE: |C^C_{W_7,B}(r)| ≤ C r^{d_C-11}(1+|log μr|)^P,
            remainder ≤ C g(r)^n r^{-11}; exact identification/subtraction of physical
            d_C≤5 channels {0,4,5} with low parts K_j, no leftover contact; multi-field
            d_C=0 control.                                                           [OPEN]
   ⇒ channel sum raw O(a^{-(1+κ)}(log)^Q), lattice O(β_N a^{1-κ}(log)^Q), σ=1+κ<2 [PROVED-CONDITIONAL]
   ⇒ (IB_η) for any η∈(0,min(1,1-κ)) (endpoint η=1-κ iff Q≤0)                     [PROVED-CONDITIONAL]
   ⇒ (FT1)+(FT) via Prop. s07:prop:FT (using (SD),(LF) from averaged UVL)
   ⇒ thm:ward: stress tensor T=xA+yδD+zδS, Ward identity on scalar-sector probes only
   ⇒ s08:F3: scalar-sector Ward identity on S_{n,≠}, contact K B_4-equivariant
   + E = Hypothesis 10.16 (terminal clustering/gap seed, rate m>0)                [OPEN]
   ⇒ thm:euclidean(ii): scalar E1 on D_0, tests S_{n,≠}
   + E0′,E2,E3, translations, existence base
   ⇒ s10:reconstruction-thm: scalar-sector Wightman theory on H_0 for D_0 only.
```
- The reconstruction is scalar-sector `D_0` only: no individual sharp-time operator fields, no restriction across spatial coincidences, no full-frame/nonscalar E1. Nonscalar/frame E1 additionally needs `(SD)` on two-frame lists, Ward identity on one-frame-plus-scalar lists, and `(AN)`, all `OPEN`.
- No circularity: `E` enters only through F4/gap, `(I2)`/Ward/F3 do not imply `E`; `thm:ward` does not imply `(I2)`. The fixed-box `Θ`-bootstrap sample (`L=2,α=2,ρ=1/2,γ=1/20`: `ε1=9/200`, `ε=17/40≤1/2`, `A′=1080/23`; `γ=1/2` fails contraction) is exact algebra on the existence-side F3c/fixed-box branch and is not a Ward/OPE input.
- Two distinct "F3" items in Smith must not be conflated: §3 coupling-response/F3c (current inverse coupling, inherited activities fixed; not complex older couplings; feeds fixed-box/CH1) and §8 stress-tensor Ward/F3 (derived from `thm:ward` under `(I2)`, scalar-sector only).
- Weighted route impact: a deterministic weight floor `w_j≥c s_j^κ(log(1/s_j))^K` with `κ<1` preserves the chain (shrinking the admissible `η` window to `1-κ`); `κ≥1` with standard `{0,4,5}` subtraction destroys the margin, and saving it requires subtracting `d_C≤m_min(κ)`. Smith's literal `varpi` history weight is ruled out as a density floor asymptotically (`c_eff≥7A_0/4` needed below primary suppression; `varpi` has exponent `<7A_0/4`), but the resulting loss is only sub-polynomial in `log(1/a)` (`κ=0`), so it does not alter the power margin; the actual Wilson lower density/operator-representative bound remains `OPEN`.
- External existence packages/strong-coupling/LSI/purity/3D/2D results cited in prior surveys supply none of `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, or `E`; they are statement-fidelity comparators only, with credits as in the external survey ledger (Shoal issues #8/#11; October 2026 Yang-Mills Lean package pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only/no licence; KITP statements 3-4; Goldstein-Guevara Apache-2.0/Hexagon CC-BY-4.0; Francescato CC-BY-4.0; Smith Zenodo 24094979 CC-BY-4.0; other leads cite-only where unlicensed).

---

## 6. Errata / adjudication register

| ID | Target | Finding | Required correction |
|---:|---|---|---|
| R1 | Opening-32 bridge note | Floor sign printed as `w_min≥c s_j^{-κ}` (`1/w_min≤C s_j^{κ}`) while using `s_j^{d-w-κ}` and concluding `σ=1+κ`; consistent floor is `w_min≥c s_j^{+κ}` (`1/w_min≤C s_j^{-κ}`). The printed sign would give the better exponent `σ=1-κ`, e.g. `L=16,N=2,w=7,d=6,κ=1/2`: `σ=1/2` vs claimed `3/2`. Also `κ=1,d=6` printed "critical (log)" is false: `a²Raw=Σ_{j<N}L^{-2j}` is geometric, no `N`. | Fix floor sign; delete spurious `κ=1,d=6` log (critical log at `κ=1` is `d=8`). Conclusions under corrected sign unchanged. |
| R2 | Opening-32 bridge, Opening-33 bridge global formula | Exact worst channel written `6-m+κ` for `m<4`; physical spectrum has no `d=1,2,3`, so `d_next=max(4,m+1)`, exact `σ=3+κ` for `0≤m≤3`. Witness `m=0,w=7,κ=0`: `3` not `6`. | Use sparse-channel formula; threshold `m>4+κ` unchanged. |
| R3 | Opening-33 B1, referee, bridge notes | "Endpoints `γ∈(1,2-κ]`/`η∈(0,1-κ]`" and "`(IB)` with `γ=2` (`η=1`)" stated without net-log qualifier or Smith's `η∈(0,1)`; exact boundary is `Q≤0` (net logs), and `η=1` is outside Smith's range even at `Q=0` (summed I-norm loses `log`). | State unified `Q`-qualified window; choose e.g. `η=1/2` for `κ=0`. Survival `κ<1` unchanged. |
| R4 | Opening-33 independent B1 note | Claim "no finite subtraction saves `σ<2` at `κ≥1`" is false: subtracting all physical channels `d≤floor(4+κ)+1` gives `σ_worst=max(7-w,7-d_next+κ)<2` for every finite `κ` (e.g. `κ=1,m=6` leaves `d=7` at `σ=1`; `κ=2,m=7` leaves `d=8` at `σ=1`). | Restrict "fails" to standard `{0,4,5}` subtraction; finite higher subtraction restores margin at the cost of stronger `OPEN` subtraction hypotheses. |
| R5 | Opening-32 B1/B2 and Opening-33 notes on `{4,5}` | "Connected covariance makes `{4,5}` minimal" is proved only for single-field probes; multi-field/contact `d_C=0` may survive. Conversely "`{4,5}` claim false" needs the same probe/contact qualification. | General minimal physical set `{0,4,5}`; `{4,5}` conditional on all-probe `d_C=0` vanishing/subtraction (part of `(H-OPE-ext)`). |
| R6 | Synthesis/audit log line | Reported "Opening-33 B1 checks log 225 PASS / 8 FAIL" and "Opening-32 B2 stale/failing log" are not reproducible against current files: independent reruns give opening-33 B1 **157 PASS / 0 FAIL** and opening-32 B2 **59 PASS / 0 FAIL**; all other opening-32/33 re-executed checkers pass (20,779; 140; 5,741; 47; 165; 188; 108). | Withdraw stale/misattributed log entries; keep the mathematical errata R1-R5. |
| R7 | Symbol collision in Opening-32 R1 note | `κ` is used there for a consumer-window parameter `(0,1-1/κ]` with `κ>1`, whereas opening-32/33 weight-loss notes use `κ≥0` with window `1-κ`. Both derivations are internally conditional on their own definitions; no cross-substitution. | Rename consumer-window parameter (e.g. `M>1`) in public text to avoid false `κ<1` vs `κ>1` contradiction. |

---

## 7. Final status

| Item | Label |
|---|---|
| Finite-state admissibility, bounded-source cap, coarse-history criterion, tower floor criteria | `PROVED` finite/abstract |
| Unified channel sums, sparse-channel bottleneck, projection algebra, tolerance taxonomy, per-step vs summed, exact endpoint window | `PROVED` algebra/kinematic (checks 20,249/0) |
| Conditional scalar reconstruction chain with all named constants and acyclic DAG | `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)+(H-SUB)+E` |
| Smith/actual 4D SU(2) Wilson `(I1)`, density/operator-representative floor, `(H-I1-ext)`, `R_ν`-frame OPE with exact `{0,4,5}` coincident subtraction and multi-field/contact control, `(I2)`/`(IB)`, Ward/F3, `E`/Hyp. 10.16, scalar E1, scalar Wightman reconstruction, nonscalar/frame E1, mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
