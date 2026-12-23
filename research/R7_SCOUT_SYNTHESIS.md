# R7 scout synthesis: V_nz, Ritz K=10-28, beta>=0.21 decision

**Slot:** report (S Scout, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]` only.
**Own deliverables:** this report; `ritz.py` (exact QR/Wishart trace-basis Ritz engine, exact `Fraction` moments); `certify.py` (exact rational LDL^T inertia + rational alternating-Taylor `exp` certificates); `optimize_a.py`; `scaling_check.py`; `vnz_scan.py`; `verify_fullg.py` (independent full-`G` degree-1 K=7 check); `checks.py` → `checks.log` (**72 PASS / 0 FAIL**, pure stdlib, ~15 s); logs `optimize_a.log`, `scaling_check.log`, `certify.log`, `vnz_scan.log`; cache `c2e_cache.json`, `thresholds.json`.
**Labels:** `PROVED` (exact algebra / exact rational certificate / reduced-model theorem), `PROVED-CONDITIONAL` (transfer under stated reduction), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (reduced model only), `ERRATUM`, `OPEN`. **Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, FVC, mass gap remain `OPEN`; no breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **R7 decided in the reduced constant-mode / one-loop model; actual 4D SU(2) Wilson unchanged (`OPEN`).**
   - `V_nz(d)=U_1l(d)-2π\,dist(d,Z³)` on the period-π adjoint/Voronoi cell `d∈[-1/2,1/2]^3` has (NUMERICAL Ewald range) `max 0` at centre points and `min 2.066494151-√3π=-3.374903942` at the corner, so oscillation `Ω_nz=3.374903942`. The doubled-chart `2√3π=10.882796` is an inadmissible chart artifact (`ERRATUM` to report; report/036/321 upheld).
   - Explicit SO(3)-invariant extension `U_ext(V)=V_nz(d(V))`, `d_i=min(|v_i|,π-|v_i|)/π`, agrees with `V_nz` on commuting triples and has the same oscillation (`PROVED` structure; `NUMERICAL` range). `3.374903942` is the exact minimal oscillation among SO(3)-invariant extensions agreeing on the commuting torus (`PROVED` given the range; report's claimed analytic cell-extremality proof has a gap - see §2.3).
   - At `β=1`, `Ω_nz=3.3749` lies below **every** allowance: our trace-basis certified K=4/7/11/16/23 allowances `3.836/3.978/4.167/4.211/4.272`, and the full-row-tensor (`G=VVᵀ` degree ≤2) breakthrough K=7/20/28 allowances `5.595/5.915/6.075`. Failure margin `e^{-Ω_nz}B_K/δ`: `1.42` (report K4 a=1.2), `1.59` (our K4 opt), `1.81` (report K7), `2.21` (our certified K11), `2.45` (our K23); full-`G` K7 `≥9.2`, K28 `≥14.9`.
2. **Ritz K=10-20 and `a` optimization (`PROVED` rational certificates at chosen rational `a`; `NUMERICAL` optima).** Our independent exact QR/chi-square moment engine reproduces report K=4/K=7 to all printed digits and extends the trace basis to K=11,16,23 with optimized `a*=0.939993/1.103262/0.981990/1.036573/0.970100` (K=4,7,11,16,23) at `β=1`, giving `Ω_allow=3.83593/3.97819/4.16705/4.21109/4.27220`. **Platoon breakthrough integrated:** earlier working reports's full `G`-entry degree-2 basis (row tensors `G_ij`, not just traces `e1,e2,e3`) raises certified `B_K/δ` to `266.5` (K=7), `~370.5` (K=20), `~430-435` (K=28), allowance `~5.60-6.075`; our own independent code confirms report/007 K=7 exactly (`[3.375, 5.125×5, 5.875]` at `a=1`, `B/δ=266.5504`; `a=1.1`, `B/δ=268.9474`). report's pseudoscalar `det V` odd block is a valid additional SO(3) sector (`+8.3δ` on its row-scalar basis); combining full-`G` with the odd block is `OPEN`.
3. **Constant-mode Hamiltonian fails `(B°)` for every `β≥0.21`: YES (`PROVED` on the flat local chart).** Exact scaling `H_cl(β)=β^{-1/3}H_cl(1)` under `V=β^{-1/3}U` maps the polynomial trial space to `a(β)=a_0β^{2/3}` and makes `B_K(β)` increasing in `β`. Our optimized trace thresholds: `β_c=0.203091` (K4), `0.194398` (K7), `0.178653` (K11), `0.176630` (K16), `0.173095` (K23) - proving failure for all `β≥0.21` already at K=4 optimized (and to `0.1731` at K=23). report further gives exact rational local-chart all-β certificates down to `β≥0.102` (full-`G` K=28, `a=1`, margin `1.027`) and `β≥0.21` with margin `8.26` (K=10, `a=1.1`). Compact-domain cutoff for `β∈[0.21,0.25)` remains `PROOF SKETCH WITH GAPS`; report inherits report's cutoff budget at `β≥0.21`.
4. **With `U_ext` added, the crude oscillation bound certifies failure for `β≥β_*(K)`: `0.788/0.737/0.670/0.657/0.638` (our K=4/7/11/16/23 at `β=1`-optimal `a`); full-`G` report gives `~0.614` for K=34/K=28-type bases; at `β=1` it is decisive. On `0.21≤β<β_*` the oscillation bound is inconclusive for the `+V_nz` model (`OPEN`), although `H_cl` alone already fails (`PROVED`).**
5. **Audits of platoon reports:** (i) report's line “`K=23, a=1, β=0.21` gives `B/δ=1.7990`” is wrong (`COUNTEREXAMPLE`): at `a=1` the scaled value is `0.6635<1`; `1.799` needs optimized `a≈0.3597`. (ii) report's `V_nz` “`PROVED` Lipschitz `2π` ⇒ range” proof is incomplete: local cusp slope `2π` does not imply global Lipschitz `2π`; downgrade to `PROOF SKETCH WITH GAPS`/`NUMERICAL` (our grad scan max <2π but no analytic proof). (iii) K-count collisions: report `K=7` (trace degree 3), report/007 `K=7` (full-`G` degree 1) and report `K=34` (row-scalar+pseudoscalar) are different trial spaces; all are valid lower bounds, not comparable by K alone. (iv) report's “SO(3) invariants generated by G and detV” corrects earlier working reports's omission of the parity-odd `det V` block.
6. **Exact extremal problem `inf_{osc V≤Ω} θ(H_0+V)` (report L2) remains `OPEN`** in 1D/3D; min-max bound is sufficient but not sharp (report 1D excess log `2.13/2.86` at `Ω=6/8`). No effect on the R7 decision.

---

## 1. Scout survey and consolidated status after report platoon landing

Before the platoon landed, R7's open points were: (a) chart oscillation vs K=4/K=7 allowances, (b) rigorous Ritz K=10-20 and optimal `a`, (c) whether `V_nz` has a bounded SO(3)-invariant extension and whether failure survives it at β=1, (d) uniform-in-β exclusion for `β≥0.21`, (e) reconciliation of report errata. All five are now resolved in the reduced model by the combined report..011 reports plus this slot's independent checks; only the compact cutoff at `β∈[0.21,0.25)`, the `+V_nz` window `0.21≤β<β_*`, combining full-`G`+odd sectors, rigorous `V_nz` range proof, and actual Wilson transfer remain open.

The opening's reduced model history: report (constant-mode `H_cl`, K=2/4/7 Ritz obstruction, `β≥0.21` table claim), earlier working reports (exact one-loop `U_1l`, residual targets), report/006/008/009/010 (verification, cell erratum, `V_nz` `3.3749` vs allowances, `Ω_crit` corrections), report/036/321 (cell/twist/glueball/consumer adjudications). report/005/006/007/008/010/011 extend/refute parts; report is still an empty skeleton.

---

## 2. `V_nz`, chart dependence, SO(3)-invariant extension

### 2.1 One-loop core (`PROVED` formula; `NUMERICAL` values, independently reproduced)
`U_1l(d)=π^{-2}Σ_{m≠0}(1-cos 2πm·d)/|m|⁴`, `d=α/π`, period 1 in each `d_j` (period π in `α_j`), even. Ewald evaluations (`vnz_scan.py`, cutoff-stable to `1e-12`):
`U_1l(0)=0`; `U(0.25,0,0)=1.195340003`; `U(0.5,0,0)=1.605240974`; `U(0.5,0.5,0.5)=2.066494151=Ω_1l`; `π√3=5.441398093`; `2√3π=10.882796185`.
Free-rotor thresholds: `Ω_crit(1)=12.091537`, `Ω_crit^0(1)=9.837231`, window `9.84-12.09` (not `12.12`); `δ=e^{1/8192}-1=1.2207776338e-4`, `L=log(1/δ)=9.0108523115`; `β_all*=0.0247291026`, `β_0*=0.0989164105` (old `0.02472895/0.09891581` solve `θ=c`, `ERRATUM`); first-shell cusp ratio `0.999905`.

### 2.2 Chart oscillation (`NUMERICAL` range; corner/centre values exact)
On the physical period-π adjoint/Voronoi cell `d∈[-1/2,1/2]^3` (`α_j∈[-π/2,π/2]`), the periodic `n=0` subtraction is `2π\,dist(d,Z³)`, equal to `2π|d|` on the cell and extending as `2 dist(α,πZ³)` on `α∈R³/πZ³`. `V_nz(d)=U_1l(d)-2π\,dist(d,Z³)`. Symmetry-reduced grids up to `N=22` (our `vnz_scan.log`), `N=16` (report), `N=12` (report), `N=9` (report) all find `max 0` at `d=0` and `min -3.374903942` at `d=(1/2,1/2,1/2)`; no positive sample; random interior points `≤-0.0337`. Thus `Ω_nz=3.374903942=π√3-Ω_1l`. The doubled-chart `d∈[-1,1]^3` value `V_nz(1,1,1)=-2√3π=-10.882796` (report) is the same factor-2 chart artifact as report's `2√3π`: `2π|d|` is not single-valued on the adjoint torus (`d` and `d+e_i` are identical holonomies while `2π|d|` differs); it is inadmissible as a physical holonomy potential.

### 2.3 SO(3)-invariant extension (`PROVED` structure; `NUMERICAL` range)
On the compact constant-mode chart `|v_i|≤π`, define `d_i(V)=min(|v_i|,π-|v_i|)/π∈[0,1/2]`, `U_ext(V)=V_nz(d(V))` (our formula; identical to report eq.(0.4), report (3.1), report). It depends only on `(|v_1|,|v_2|,|v_3|)=√diag(G)`, hence is SO(3)-invariant and even; continuous with Lipschitz kinks at `|v_i|=0,π`; on commuting triples `v_i=α_i e`, `d_i=dist(α_i,πZ)/π` and `U_ext=U_1l(α/π)-2dist(α,πZ³)`. The map `V↦d(V)` is onto `[0,1/2]^3` (take `|v_i|=πd_i` with orthogonal directions), so its range equals the Weyl-cell range `[-3.374903942,0]` and oscillation `Ω_nz`, given §2.2. Any bounded SO(3)-invariant extension agreeing on commuting triples has oscillation `≥Ω_nz` (`PROVED`; report observation, valid once range is accepted). report's clip formula is an equivalent reparameterization up to its `d=α/(2π)` typo; use the `π`-cell formula above.
**Gap flagged:** report §2.1 labels `U_1l(d)≤2π\,dist` as `PROVED` from the cusp slope `2π`; a local slope at the centre does not prove a global Lipschitz/gradient bound `|∇U_1l|≤2π`. Our scan finds max gradient `<2π` (`5.99` on coarse grid, `→2π` near origin), consistent, but no analytic proof is supplied in any report; label the global range `NUMERICAL` (with rigorous corner/centre values) and the Lipschitz claim `PROOF SKETCH WITH GAPS`. Also `2|α|` and `Ω_1l` must not both be added to `H_cl` (double counting; report F3/report audit): only `V_nz` is the nonzero-spatial-momentum piece; `U_1l=2|α|+V_nz` splits `n=0` from `n≠0`.

### 2.4 Near-threshold decision (`PROVED` min-max implication; `NUMERICAL` allowances)
For bounded SO(3)-invariant `U` with oscillation `Ω`, on any K-dimensional trial space `θ(H_cl+U)≥e^{-Ω}B_K` (report eq.(0.13); re-derived report (TR)). With `Ω=Ω_nz=3.374904`, failure is forced whenever `Ω_nz<log(B_K/δ)`.
- At `β=1`: report K=4 (`a=1.2`) `3.7281`, K=7 `3.9682`; optimized trace basis `3.8359` (K4), `3.9782` (K7), `4.1670` (K11), `4.2111` (K16), `4.2722` (K23); full-`G` report certified/integrated `5.6743` (K10), `5.9147` (K20), `5.6030` (report K7 opt), `6.0751` (K28). Margins `B_Ke^{-Ω_nz}/δ`: `1.4237` (K4 a=1.2), `1.5857` (K4 opt), `1.8100` (K7 a=1.2), `1.8281` (K7 opt), `2.2074` (K11), `2.3068` (K16), `2.4522` (K23); full-`G` K7 `9.2`, K28 `14.9`. **Verdict: `V_nz` cannot lift `(B°)` at β=1.** The old “near-threshold” framing (`3.3749` vs `3.728/3.968`, margins 0.35/0.59) is superseded by full-`G` allowances `5.6-6.08`, and was already safe at K=4.
- Uniform in β: with K tuned at `β=1`, `log(B_K(β)/δ)=Ω_nz` at `β_*=0.7878/0.7372/0.6696/0.6568/0.6382` (our K=4/7/11/16/23); report's full-`G`-type K gives `~0.614` (report `0.6138`). Above `β_*` the `+U_ext` model fails; below it the crude bound is inconclusive (`OPEN`; `H_cl` alone already fails at `β≥0.21`, §3). report's red-team warning against citing a uniform-in-β `V_nz` bound is confirmed.

---

## 3. Ritz engines, K=10-20, optimization of `a`, and all-`β≥0.21` exclusion

### 3.1 Our exact QR/chi-square trace-basis engine (`PROVED` algebra; `NUMERICAL` eigen; `PROVED` rational certificates)
`G=VVᵀ` with `V_{ij}~N(0,σ²)`, `s2=1/(4a)`. QR of `Vᵀ=QR` gives `G=RᵀR` with `R=[[r1,x,y],[0,r2,z],[0,0,r3]]`, `r1²~s2χ²_3`, `r2²~s2χ²_2`, `r3²~s2χ²_1`, `x,y,z~N(0,s2)` independent. For `e1=TrG,e2=TrG²,e3=TrG³`, moments `E[e1^a e2^b e3^c]=R_{abc}s2^{a+2b+3c}` are exact integers times powers, computed from `E[e2^b e3^c]` by sparse `R`-monomial factorisation + Gaussian IBP `E[e1 P]=(9+deg_V P)s2 E[P]`. Kinetic `K_{ij}=4E[Tr(M_iM_jG)]`, `M_i=∂P_i/∂G-aP_iI`, `W=1/2(e1²-e2)`. Tables/logs: `optimize_a.py` -> `optimize_a.log`, `certify.py all` -> `certify.log`.

| basis | K | `a_opt` (β=1) | `B_K/δ` (float opt) | `Ω_allow` | rational cert `a` | certified `B_lo/δ_hi` | certified lower log |
|---|---:|---:|---:|---:|---:|---:|---:|
| traces wt≤2 (report) | 4 | 0.939993 | 46.3365 | 3.83593 | 47/50 | 46.3340 | 3.83573 |
| traces wt≤3 (report) | 7 | 1.103262 | 53.4203 | 3.97819 | 11/10 | 53.4182 | 3.97808 |
| traces wt≤4 | 11 | 0.981990 | 64.5247 | 4.16705 | 49/50 | 64.4897 | 4.16654 |
| traces wt≤5 | 16 | 1.036573 | 67.4300 | 4.21109 | 26/25 | 67.0322 | 4.20508 |
| traces wt≤6 | 23 | 0.970100 | 71.6788 | 4.27220 | 97/100 | 68.8088 | 4.23107 |

`certify.py` uses exact rational `S,H` (`Fraction`), exact symmetric `LDLᵀ` inertia to bracket every generalized eigenvalue `[a_j,b_j]`, and rational even alternating Taylor lower bounds for `exp(-b_j)`; all five cases print `CERTIFIED B_K>δ`. report K=4 `a=6/5` gives `B/δ=41.6018`, K=7 `52.8903` (matched). `K=11` corresponds to weighted degree 4, `K=16` degree 5 (not 15 as in report's row-scalar+odd count), `K=23` degree 6; `K=20/28/34` in platoon reports are different subspaces.

### 3.2 Platoon full-`G` breakthrough and our independent verification
report and report observed that the physical SO(3)-invariant polynomial space is functions of the six entries of `G=VVᵀ`, not only symmetric traces `e1,e2,e3`; the degree-1 traceless row-tensor multiplet `G_ij-(e1/3)δ_ij` is a five-dimensional irreducible multiplet with low kinetic energy. Their exact rational full-`G` results (β=1):
- report certified (Wishart recursion + inertia): K=7 `B/δ≥266.548` (`a=1`; opt `a=529/500`: `≥271.238`, allowance `≥5.6030`), K=10 `≥301.799` (`5.7098`), K=20 `≥375.569` (`5.9284`), K=28 `≥429.977` (`6.0637`).
- report certified independently (integer Wishart moments + rational Sylvester inertia + rational Taylor): K=10 `≥291.29` (`a=1.1`, `5.6743`), K=20 `≥370.43` (`5.9147`), K=28 `≥434.90` (`a=1.1`, `6.0751`); exact rational all-β: K=10 `a=1.1` all `β≥0.21` margin `8.2555`; K=20 `a=1.05` all `β≥0.105`; K=28 `a=1` all `β≥0.102` (margin `1.0270`).
- **Our independent check (`verify_fullg.py`)**: full-`G` degree-1 K=7 at `a=1`: `(λ)=(3.375,5.125×5,5.875)`, `B/δ=266.5504`; at `a=1.1`: `λ=(3.369307,5.124587×5,5.779866)`, `B/δ=268.9474`, `log=5.59452` - matches report's K7 row to 5 decimals. This independently confirms the row-tensor breakthrough (and shows the 5-fold SO(3)-conjugation multiplet).
- report's pseudoscalar odd block `det V·P(E)` (SO(3)-invariant, parity-odd; `detV²=detG`) adds 11 states above its row-scalar even K=23 basis: `B/δ` `71.66→79.96` (`a=1`), certified `79.6329` (`4.37743`), `+8.3δ`. This is a valid additional sector; it does **not** include the full-`G` row-tensor even states, so report's K=34 is a weaker subspace than report/007 K=28 despite higher K. *Combining full-`G` even degree ≤2 with the odd `detV` sector is `OPEN` and should give `B/δ>442` (allowance `>6.08`) but was not computed.*

### 3.3 Exact β-scaling and all `β≥0.21` (`PROVED`, flat local chart)
`W(cV)=c⁴W(V)`, `Δ_{cV}=c^{-2}Δ_V`; with `V=β^{-1/3}U`, `H_cl(β)=β^{-1/3}H_cl(1)`. For trace monomials of weighted degree ≤D the space is scaling-invariant (each monomial scales diagonally), and Gaussian `a` maps to `aβ^{-2/3}`; hence `λ_j(β;a)=β^{-1/3}λ_j(1;aβ^{-2/3})` (verified in `scaling_check.py`: max diff `1.15e-8` due to rational rounding) and with `a(β)=a_optβ^{2/3}`, `B_K(β)=Σ_{j≥1}exp(-β^{-1/3}λ_j(1;a_opt))` is strictly increasing in `β`. Optimized thresholds `β_c` (`B_K(β_c)=δ`): `0.203091` (K4), `0.194398` (K7), `0.178653` (K11), `0.176630` (K16), `0.173095` (K23). Thus `H_cl` alone fails `(B°)` for all `β≥0.21` (`PROVED` local chart; indeed down to `β≥0.1731` trace K23 and `β≥0.102` full-`G` K28 per report). report's independent dilation-monotonicity lemma reaches the same conclusion; report's red-team audit of report is confirmed in `checks.log` (§S5): at `β=0.21`, `K=23, a=1` gives `B/δ=0.6635<1`; the quoted `1.799` is for optimized `a≈0.3597`. Compact-domain cutoff `β∈[0.21,0.25)` remains `PROOF SKETCH WITH GAPS`; margin at `0.21` is now `>8x` (full-`G` K20) vs `1.1x` (report K4), relaxing but not proving the cutoff.

---

## 4. Adjudications and errata ledger (report/036/321, report/10, report platoon)

| Item | Adjudication / value | Status |
|---|---|---|
| report harmonic cell `2√3π=10.882796`, crossings `0.462289/1.849156` | Chart artifact of non-periodic `2|α|` on doubled cell; period-π Voronoi cell radius `√3π/2`, local harmonic oscillation `√3π=5.441398`, crossings `0.053345` (all) / `0.213381` (zero-flux). report/036/321 upheld; report rejected. | `PROVED`/`NUMERICAL`; `ERRATUM` |
| Full one-loop `U_1l` | `Ω_1l=2.066494151`; `U_1l` π-periodic in `α`, commutes with centre twists, flux grading preserved (report §1.3 caveat false). Not additive with `2|α|`. | `PROVED` formula/`NUMERICAL`; `ERRATUM` |
| report free-rotor roots | Correct `0.0247291026/0.0989164105`; old `0.0247289533/0.0989158134` solve `θ=c`, not `θ=δ`; shift `1.49e-7`. | `ERRATUM` |
| earlier working reports glueball ratio | `3.8/0.55=6.9091`, not `2.09`; corrected `Ω_glue(1)=2.352` vs old `4.520`; corrected budget sum `4.4187` vs `6.5864`; all `≪Ω_crit`. | `ERRATUM`, non-load-bearing |
| Thresholds/window | `Ω_crit(1)=12.091537`, `Ω_crit^0(1)=9.837231`; use `9.84-12.09`, not `12.12`. | `NUMERICAL` |
| report variational obstruction | K=2/4/7 eigenvalues and threshold `β≥0.21` stand; independent of cell erratum; now proved all-β via scaling and pushed to `β≥0.1731` (trace K23)/`≥0.102` (full-`G` K28). | `PROVED` model |
| report F5 / report R8 `V_nz` comparison | `3.374904` below K=4/K=7 allowances and all higher; extension explicit; minimal oscillation `3.374904`; at β=1 failure with margin `1.42-14.9`; low-β window `0.21≤β<β_*` inconclusive by oscillation bound. | resolved at β=1; window `OPEN` |
| report `β=0.21,K=23,a=1` quote | `B/δ=0.6635<1`, not `1.799`; `1.799` at optimized `a≈0.3597`. | `COUNTEREXAMPLE` to quote (report; confirmed here) |
| report `V_nz` Lipschitz proof | Cusp slope `2π` does not prove global `|∇U_1l|≤2π`; range is `NUMERICAL` (corner exact). | downgrade to `PROOF SKETCH WITH GAPS` |
| report invariant ring | SO(3) invariants of three vectors generated by six `G` entries and `det V` (`detV²=detG`); functions of `G` are the parity-even O(3)-right subspace. Odd block valid, raises `B/δ` by 8.3 on that subspace; combine with full-`G` `OPEN`. | `PROVED` invariant theory |
| report F1/F3/F4/F6 (consumer chain) | FVC branch gives `E` at `p` not `X≤c` at `p`; `log(7/t_i)` withdrawn; `δ10^max>c>δ11^max`; `(UCA*)` needed; factor-7/report erratum stands; not used in R7 arithmetic. | as adjudicated |

---

## 5. Extremal-potential problem (report L2)

`inf_{osc V≤Ω} θ(H_0+V)` remains `OPEN` in 1D and 3D. The min-max bound `θ≥e^{-Ω}θ_free` (or `e^{-Ω}B_K`) is not sharp: report's 1D free-rotor numerical extremal gives ratios `≈8.4` (`Ω=6`) and `17.4` (`Ω=8`), i.e. excess log `2.13/2.86`; a sharp extremal would raise `Ω_crit` upward (weaker obstruction) by at most that order in the 1D analogy, not enough to change R7 (`Ω_crit≈12.09`, one-loop envelope `≪9.84`, full-`G` allowance `6.08` still `≪` thresholds). No exact solution; retain as `OPEN`.

---

## 6. External survey integration (report) and credits

Adopted from `[internal archive]` (snapshot 2026-12-23 04:20Z, checks 97 PASS/0 FAIL) and `external_research/HANDOFF.md`: Clay Yang-Mills status **Unsolved**; no external 4D pure SU(2) Wilson mass-gap proof or estimate for `E/H1/H2/P`. Nothing external is a mathematical input to R7; finite-box/constant-mode/adjacent-dimension results are not conflated with 4D Wilson. Credits/constraints:
- **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 rerun protocol) and #11 (V-5 Alpöge-Sussman build, standard axioms, subsequential, one observable, no gap).
- **OpenAI October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0: Wightman QFT from 4D Wilson lattice, every simple compact G; explicitly no unique infinite-volume limit and no mass gap. KITP 3rd/4th statements validate statement fidelity, not uniqueness/gap.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy): SU(2), subsequential, one observable, existence only.
- **Lower-dimensional / method analogues** (not 4D inputs): Goldstein-Guevara 3D abelian Higgs/scalar QED3 `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`,`2611.00369v2`, CC-BY-4.0); Francescato 3D SU(2) Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0, unrefereed); OpenAI Haldane gap (Sept 24, 2026) and T. Grover arXiv:2611.07400 purity bootstrap (finite-box/purity analogies only); rStation AI preprints (no explicit licence; cite only; unrefereed; #2/#4/#10/#11/#20 strong-coupling/LSI/purity claims); arhancanli/yang-mills-mass-gap (WIP, no licence; cite only); Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; v4 six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Agience/entroptics-mass-gap; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Yi Yu Zenodo 25530047 (no licence; cite only); Cohen "One phase or many?"; Meurice arXiv:2612.06189; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), all as recorded in report §7-§8.
- **Bearing:** none; no external result supplies the actual-Wilson `V_eff^(s)` at `β_eff=O(1)` or closes `(B°)/(B_tun)/E/H1/H2/P`.

---

## 7. Reproduction, files, and OPEN blockers

```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log          # 72 PASS / 0 FAIL, ~15 s, pure stdlib
python3 certify.py all > certify.log    # exact rational inertia certificates K=4,7,11,16,23 (~2-3 min)
python3 optimize_a.py > optimize_a.log  # golden-section optimal a at beta=1 (~1-2 min)
python3 scaling_check.py > scaling_check.log
python3 vnz_scan.py > vnz_scan.log      # sym-reduced N=22 Ewald grid
python3 verify_fullg.py                 # independent full-G K=7 check
```
`ritz.py` uses `c2e_cache.json` (exact integer moments `E[e2^b e3^c]`, regenerated automatically if absent; ~50 s). `checks.py` runs fast certification for K=4/7/11 and validates K=16/23 from `certify.log`/`thresholds.json`; full exact certificates are in `certify.log`.

**OPEN / blockers (reduced model):** compact-quotient cutoff at `β∈[0.21,0.25)` (`PROOF SKETCH WITH GAPS`, though margins now `>8x`); `+V_nz` failure window `0.21≤β<β_*` by oscillation bound (numerical thresholds `β_*≈0.638` trace K23 / `~0.614` full-`G`); combining full-`G` even basis with `detV` odd sector; rigorous global range/minimum proof of `V_nz` (`|∇U_1l|≤2π` unproved); exact extremal-potential threshold `inf_{osc V≤Ω}θ`; non-commuting 9D extension and derivative/mixing terms of the nonzero-mode determinant; K=28 full-`G` independently replayed only at K=7 here (report/007 exact certificates relied on as consensus).
**OPEN / blockers (actual 4D SU(2) Wilson):** `(B°)`, `(B_tun)`, `E`, FVC, `S1_5`, `(H1)`, `(H2)`, `P`, continuum mass gap, uniqueness - unchanged; nothing here is a 4D Wilson theorem, counterexample, or breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
