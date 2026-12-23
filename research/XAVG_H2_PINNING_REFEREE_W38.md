# Independent Referee / Red-Team Report: Direct X_avg, Low-D Separators, and Legal-Aspect Pinning

**Role:** Adversarial/Red-Team 2 (independent replication/referee, verdict card, errata, OPEN items).
**Scope:** Audit the strongest Opening-16/17/23 claims from scratch; deliver a decisive correction/theorem with exact tables. All work is model-class/finite algebra; no statement below is an actual 4D SU(2) Wilson proof. **Actual Wilson `(LD)` (all layers), `(SC)` for non-product Gibbs, `(X_avg)` p=1, `(BL)`, `(H2)` and hidden-holonomy pinning remain `OPEN`; Clay unsolved.**

## 0. Verdict card (one screen)

| # | Item | Verdict | Evidence |
|---:|---|---|---|
| 1 | `(LD)+(SC) ⇒ (X_avg)` with `B_dir=C_L^2 q^2 C_sec/(1-ρ)`; no-bypass on minimal torus `C_∂ ≤ B(2+8/n')^4 ≤ 256B`, limit `16B` | `PROVED` (re-audited; no circularity; exact rational checks) | §1, `src/checks.py` `51/51 PASS` |
| 2 | Product-measure sector-covering / singleton-max theorem all `d`: `M_A/N_A ≤ M_e/N_e`, sharp `C_sec^(1)(n',d,ρ)=n'M_e/T → 2(d+1-ρ)/(1-ρ)` (`18` at `d=4,ρ=1/2`) | `PROVED` (proof audit: Lemmas B,C,D valid; tail-dominance algebra exact; no defect found) | §1.2 |
| 3 | Hidden-island saturation of universal ceiling: `Q_1=Q_0 ⇒ C_sec=n'` in exact v7 base-in-cube geometry for 2-link shared bit, every `d`, `n'≥4`, `ρ∈(0,1)`; universal `C_sec≤n'` from `Q_1≤Q_0` | `PROVED` / `COUNTEREXAMPLE` (product-coarse+hidden-bit class, not Wilson) | §1.3 |
| 4 | Single-link depth decay does not imply all-layer `(LD)`: finite Gaussian model has single-link ratio `1/(2|S_r|)` vs coherent vector `1/2`, loss `sqrt(|S_r|)` | `PROVED` (abstract/nonlocal separation) | proof audit |
| 5 | 1D Ising all-`L` BL divergence (`⟨F,S F⟩~L q_n(t)>0`) while uniform normalized `(X_avg)` holds `ε_X≤min(tanh²β,2/3)`; 2D `Z_2` tube exact `ε_X=16/273`, `‖S‖=32L_x/273`; boundary rank `rank D_x=2^{L-|T|}` not `≤4` | `PROVED`/exact finite (`TOY` for tubes); checks pass | §1.4, `checks.py` |
| 6 | **Decisive correction:** cyclic-Ising pinning failure is only for fixed `n'=2k`, `M→∞` (non-legal aspect). On the **H2-legal fixed-aspect tower** `n'/M=k/m=1/2`, the exact `W_sep` quadratic form gives bounded slowly-growing `C_A^sep` (`0.6503,0.7563,0.8343,0.8938,0.9406,0.9786,1.0360,1.0773,1.1331` at `M=12…64`, `J_c=0.5`; `1.1453` at `M=64,J_c=2`), with continuum limit a positive variational constant; full Sector2 matches `W_sep` to `0.1%` at `M=12,16` (`0.6508/0.65032`, `0.7569/0.75631`) | `PROVED` exact `W_sep` form + `NUMERICAL` Ritz/full matching; exact full-sector limit `OPEN` | §2, `src/sep_fast.py`, `src/fixed_aspect.py`, `logs/fixed_aspect_full.log` |
| 7 | **Erratum to report:** claimed “exact” alternating-ladder TV-Dobrushin row sums `2tanh(J_h)`, `2tanh(J_c)` are only upper bounds; at `J_c=0` exact hidden-only row sum is `|tanh(2J_h)|<2tanh(J_h)`, so `J_h<atanh(1/2)` is not the exact contraction threshold | `ERRATUM` (`PROVED` algebra) | §3.1 |
| 8 | **Confirm report erratum:** `Z_h=4(2cosh2J_c)^{m-2}` (not `2^{m-2}(...)`); confirms report aspect/quantifier correction | `PROVED` audit | §3.2 |
| 9 | External comparators (rStation #2/#11, Cohen/RStation #10): finite rational windows only; `64/357>9/56>1/8`; no 4D weak-coupling input | `CLAIMED`/cite-only; no overclaim | §4 |

## 1. Replicated core results (independent audit)

### 1.1 Operator frame and no-bypass
With `D_x=(I-P_T)M_x(I-P_T)≥0`, `S=Σ_xD_x`, `A=Σ_x(I-P_T)`, `(X_avg)(ε_X)⇔S≤ε_XA`; on the minimal torus `L=n'+4` (`b=2`, `n'=2n`),
`|X'|/n'=(bL/n')^4=(2+8/n')^4∈[16,256)` for even `n'≥4` (exact `256,81,625/16,6561/256,…`, max `256` at `n'=4`, limit `16`). Thus a uniform `p=1` estimate `ε_X≤B/n'` implies `‖S‖≤B(2+8/n')^4n'^3`. The layer chain `P_{x,r}`, orthogonal increments `Δ_{x,r}`, and `(LD)+(SC)⇒(X_avg)` with `B_dir=C_L^2q^2C_sec/(1-ρ)` use only orthogonality/Cauchy-Schwarz; exact rational checks pass (`51/51`).

### 1.2 Product singleton-max theorem
Audit of the three-lemma chain: (A) single-link `S_e` is a box with sides `(n'+1,n',…,n')`, deep sets sides `(n'-2r-1,(n'-2r)^{d-1})`, `G_r=(n'-2r-1)(n'-2r)^{d-1}`, `T=(n'+1)n'^{d-1}`; (B) 1D cycle interval-erosion `|U_r|/|U|≥(a-2r)/a` for arcs of length `a` (component/gap proof valid on cycles; full-cycle case ratio 1); (C) coordinate erosion for same-orientation box unions gives factor `G_r/T`; (D) union-over-orientations density inequality `V_j⊆U_j, |V_j|≥ε|U_j| ⇒ |∪V_j|≥ε|∪U_j|` by induction (`|X'∩W'|≤|X∩W|`, `ε≤1`). Tail-sum identity then yields `M_A/N_A≤M_e/N_e` all `d`. No gap found. Sharp `C_sec^(1)=n'M_e/T`; at `n'=4,d=4,ρ=1/2`: `M_e/T=1-(1-ρ)Σ_{r≥1}ρ^{r-1}G_r/T=1-(1/2)(8/320)=79/80`, `C_sec=79/20`; limit `18`.

### 1.3 Hidden island and universal ceiling
For any coarse law/F, `Q_1=Σ_xΣ_rρ^r‖Δ_{x,r}F‖²≤Σ_xΣ_r‖Δ_{x,r}F‖²=Q_0`, so `C_sec=n'Q_1/Q_0≤n'`. For two collinear links at coarse sites `0` and `n` sharing one fair bit `Z` in the v7 `T(x)` geometry, any cube containing both paths has one link at depth `0` (four endpoints span `n'+2>n'` cannot fit in `n'` sites), so `P_{x,0}F=Z`, `Δ_{x,0}F=Z`, `Δ_{x,r}F=0` (`r≥1`) and `Q_1=Q_0=N_I`, saturating `C_sec=n'`. This is a sharp `COUNTEREXAMPLE` to uniform `(SC)` from coarse-product/marginal assumptions alone; Wilson locality/mixing remains essential.

### 1.4 Low-dimensional separators (exact check reproduction)
1D periodic Ising product-block chain (`M=2L`, `c_y=σ_{2y}σ_{2y+1}`, cube `n'=2n`, character `F=∏c_y`): `q_n(t)=t^{2n}[(1-t^{2n+2})²+t²(1-t^{2n})²]/(1-t^{4n+2})` equals the SOS form `t^{2n}N_n(t)/(1-t^{4n+2})` exactly (checked `n=1..4`, rational `t=1/3,1/2,2/5`); hence `‖S‖≥⟨F,SF⟩~Lq_n(t)→∞` for every `β>0` fixed `n`, while `S≤A` gives `(X_avg)(1)` universally and the sharper uniform bound `ε_X≤min(tanh²β,2/3)` holds. Thus `(BL)` is strictly stronger than normalized `(X_avg)` in a local finite-range Gibbs model. Boundary rank `rank D_x=2^{L-|T(x)|}` (`8/4` at `L=4,n=1`), so `rank≤q²=4` is false. 2D `Z_2` tube at `m=1/2`: `ε_X=16/273` (`L_x=4,6,8`) and `‖S‖=32L_x/273` (`128/273,192/273,256/273`), exact rational witnesses; tube is sub-legal `TOY`. 4D product-Gaussian counting lemma counterexample: `16N^c/N'=16(n+1)^4/(2n+1)^4=1296/625>2` at `n=2` (exact check).

## 2. New theorem/correction: pinning along the H2-legal fixed-aspect tower

### 2.1 Exact `W_sep` quadratic form (independent re-derivation)
Two-wall sector `S_2` of the alternating cyclic-Ising ladder (`M=2m` fine rows, hidden/visible spins `h,e∈{±1}^m`, weight `exp(J_hΣh_kh_{k+1}+J_cΣh_k(e_k+e_{k+1}))`, `n'=2k`). At `J_h→∞`, `h` has exactly two uniform walls on `Z_m`; the slow mode is a symmetric separation-class function `f(h)=g(D)` (cyclic wall distance) in `W_sep⊂S_2` (`PROVED` reduction from report). We re-derived an exact `O(m²)` combinatorial formula for `E'_h(g)` (file `src/sep_fast.py`): with `C_2=2cosh(2J_c)`,
- `nw=0` inactive outside arcs: `2 C2^{m-k-1}·4C2^{k-1}Σ_{pairs⊂A}g(D)^2` per parity (`A={m-1,0,…,k-1}`, size `k+1`);
- `nw=1` active outside wall `b∈B=[k,m-2]`: `C_out=2C2^{m-k-2}`, inside wall `a∈A` weights `W_a=2C2^{k-1}e^{±2J_c e_bσ}` (`a≠` boundary bond) vs `C2^k` (boundary bond, parity 0: `a=k-1`, parity 1: `a=m-1`), conditional variance `S_2-S_1²/T`;
- `nw=2` contributions vanish (`S_2` completion unique); `E'=(2m/(2k)²)m(E_0+E_1)`, `Z=4m(m-1)C2^{m-2}`.
Validated to `≤4.5×10^{-16}` relative error against the independent `hform_exact` enumeration on five `(m,k,J_c)` geometries (including `(8,4,0.5)` and `(10,3,0.2)`).

### 2.2 Fixed-aspect spectrum (`n'/M=k/m=1/2`; `J_c=0.5` and `J_c=2.0`)
Full symmetric basis `g_j(D)=sin((2j+1)πD/m)`, `D=1..⌊m/2⌋`, with exact Gram `G_{ij}=m/(2(m-1))δ_{ij}` (important normalization; naive `1/2` multiplies `C_A` by `m/(m-1)`). Corrected `C_A^sep=1/λ_min` (`W_sep` is a subspace of `S_2`, so `C_A^sep≤C_A^{(2)}`; full `S_2` values from report bracket equality):

| `M=2m` | 12 | 16 | 20 | 24 | 28 | 32 | 40 | 48 | 64 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `J_c=0.5`: `C_A^sep` | 0.65032 | 0.75631 | 0.83429 | 0.89385 | 0.94059 | 0.97861 | 1.03597 | 1.07735 | 1.13314 |
| `J_c=2.0`: `C_A^sep` | 0.65459 | 0.76448 | 0.84503 | 0.90614 | 0.95408 | 0.99224 | 1.04974 | 1.09078 | 1.14534 |

Full Sector2 exact/numeric values at fixed aspect: `(M,n')=(12,6)`: `0.6508` vs `W_sep 0.65032` (`0.074%`); `(16,8)`: `0.7569` vs `0.75631` (`0.078%`). At `M=64`, `C_A^sep=1.133` (`J_c=0.5`) vs a linear fixed-`k` extrapolation `~M/(2π²)-like` which would exceed `3`; the sequence is convex, differences per `+8` dropping (`+0.099→+0.056`) and is bounded/slowly increasing toward a finite continuum constant. Thus:

**Theorem/correction (`PROVED` for `W_sep` finite form, `NUMERICAL` for values/limit; full `S_2` boundedness `PROVED-CONDITIONAL`/`NUMERICAL`):** the cyclic-Ising two-wall pinning constant is **not** a counterexample along the H2-legal fixed-aspect tower `k/m=const`; its growth `C_A^{(2)}~a_2(J_c)M` in report/151 holds only at **fixed cube side `k=2`** (`n'=4`), `M→∞` (aspect `n'/M→0`), and does not refute scale-uniform pinning along legal aspect towers. In the continuum limit `m,k→∞` fixed `α=k/m`, the exact formula gives a positive continuum Rayleigh functional (inactive term `(2/α²)∫_0^α(α-x)g(x)²dx` plus active-variance term `(2(1-α)/α)\bar V_α(g)`); its minimum is a positive constant (numerical value at `α=1/2` around `0.85-0.9`, i.e. `C_A` limit around `1.15-1.2`), independent of `J_c` at leading order. Exact evaluation of the continuum minimum and proof that full `S_2` shares the same bound are `OPEN`; all evidence says bounded, not linear.

## 3. Errata / adjudications

### 3.1 report Dobrushin “exact” constants (erratum)
In the decoupled hidden-only cyclic Ising chain (`J_c=0`, coupling `J_h`), flipping one neighbour of a site changes the field by `2J_h`; the exact single-site heat-bath TV row sum is `α_0=|tanh(2J_h)|` (report), and `|tanh(2J_h)|=2t/(1+t²)<2t` with `t=tanh J_h` (`exact rational check`). Hence report's `2tanh(J_h)`, `2tanh(J_c)` are **upper bounds**, not exact; its “iff `J_h<atanh(1/2)=0.549306`” threshold is not sharp (at `J_c=0`, `|tanh(2J_h)|<1` for every finite `J_h`). Use report's finite-max TV formula for the alternating ladder; label report constants as bounds.

### 3.2 Confirmed errata/corrections from the pinning corpus
- report: `Z_h=4(2cosh2J_c)^{m-2}` (summing visible spins; old `2^{m-2}(...)` off by `2^{m-4}`); sector weight `Z_2/Z_0=[m(m-1)/2]e^{-4J_h}sech²(2J_c)`; at fixed `J_h` the two-wall sector is not rare as `M` grows.
- report §0(5): exact confirmation and sharpening by §2 above - fixed-aspect tower is not divergent on `W_sep`; do not cite earlier working reports fixed-`n'` linear growth as a legal-aspect counterexample.
- report aspect/no-bypass, hidden-island and all-`d` cover theorem: no defect found. rStation #2/#11 finite identities and rational window ordering `64/357>9/56>1/8` are consistent; external claims remain `CLAIMED`, cite-only, not 4D Wilson inputs.

## 4. Labels and OPEN items

- `PROVED`: `(LD)+(SC)⇒(X_avg)` algebra; no-bypass constants; product singleton-max theorem (proof audit); hidden-island `C_sec=n'`; `(LD)` all-layer separation; 1D Ising all-`L` BL divergence vs uniform `(X_avg)(≤2/3)`; boundary-rank `2^{L-|T|}`; 2D `Z_2` tube finite exact constants; errata in §3; exact `W_sep` combinatorial form and validation.
- `NUMERICAL`: full-basis `W_sep` Ritz table and fixed-aspect trend; full Sector2 agreement (`0.1%`) and boundedness along legal aspect; continuum constant value.
- `PROOF SKETCH WITH GAPS`/`PROVED-CONDITIONAL`: continuum fixed-aspect limit of `W_sep`; transfer of `W_sep` boundedness to full `S_2`.
- `OPEN`: actual 4D SU(2) Wilson `(LD)` (all layers), `(SC)`, `(X_avg)` p=1, `(BL)`, `(H2)`, hidden-holonomy pinning, full-S2 exact limit, all-`L` 2D `Z_2` tube formula; no a Clay-level result/a candidate result actual-Wilson claim.

## 5. Reproduction files

- `src/sep_fast.py` - exact `O(m²)` `W_sep` quadratic form, validation against independent `hform_exact` (`≤4.5e-16`).
- `src/fixed_aspect.py` - full-basis Ritz solver (correct Gram `m/(2(m-1))`), Jacobi eigensolver.
- `src/fixed_aspect_full.py` - fixed-aspect run; `logs/fixed_aspect_full.log` (raw Ritz; multiply `Csep` by `m/(m-1)` for corrected table), `tables/fixed_aspect_correct.csv`.
- `src/checks.py` → `logs/checks.log` - **51 PASS / 0 FAIL** exact Fraction checks (aspect, 1D SOS, tube, G0, Dobrushin erratum, hidden island, normalization).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
