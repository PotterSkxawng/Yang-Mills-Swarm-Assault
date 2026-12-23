# report - B3 Breach-Constructive/Adversarial: H2 without uniform BL and low-D separators

**Slot:** report (Opening 23, B3) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **All-`L` exact formulas and analytic proof of 1D Ising BL divergence (`PROVED`).** For the periodic 1D Ising chain on `M=2L` sites (`L>n≥1`, `t=tanhβ∈(0,1)`) with product-block map `c_y=σ_{2y}σ_{2y+1}` and cube side `n'=2n`, the full-support coarse character `F(c)=∏_y c_y` satisfies
   \[
   \langle F,S_LF\rangle=L\,(D_{\rm even}+D_{\rm odd}),
   \]
   with explicit positive rational functions `D_even,D_odd` (§1.3). This proves `||S|| ≥ ⟨F,S_LF⟩ ≥ L c(n,t)>0` for every `β>0` and every `L≥n+2` (and `>0` at `L=n+1`), closing the analytic all-`L` gap left `OPEN` in `research/1D2D_THEOREM.md` §5. It agrees exactly with the an earlier working report/an earlier working report limit `q_n(t)>0` and with our independent exact enumeration on all tested `(L,n,t)`.
2. **Boundary-rank counterexample (`COUNTEREXAMPLE` + `PROVED` correction).** As written, the claim `rank D_x ≤ q^2 =4` of `research/1D2D_THEOREM.md` Theorem 3 / `1D2D_THEOREM`-2(5) is false. Exact rational rank computation gives `rank D_x = 2^{L-|T(x)|}` for `L≥n+2`: `L=4,n=1` gives ranks `8` (aligned) and `4` (offset); `L=5,n=1` gives `16/8`; `L=4,n=2` gives `4/2`; `L=3,n=2` gives `0/1`. The corrected statement is fibre-wise: each fixed coarse exterior `c_{T^c}` contributes a rank-`≤2` block (parity-even boundary functions `{1,z_1z_2}`), but the number of exterior fibres `2^{L-|T|}` grows with `L`. This matches the independent rank-one-fibre derivation of an earlier working report §1.1.
3. **Normalized `X_avg` tests (`PROVED` / `NUMERICAL`).** `(X_avg)(ε_X) ⇔ S≤ε_X A` (`QUOTE`/`PROVED` `1D2D_THEOREM` Thm. 2). For every measure/block map `D_x≤I−P_T` gives `ε_X≤1` trivially (`PROVED` here). For 1D Ising, an earlier working report §1.2 proves the sharper uniform bound `ε_X≤min(tanh²β,2/3)<1` via the closed-form fibre contraction; independently, our exact `L`-formulas give the `F`-mode ratio `<F,SF>/<F,AF>` with limit `q_n(t)/[(1−t^{2n})+(1−t^{2n+2})]` and finite-`L` exact rational values (e.g. `t=1/2,n=1`: `L=4,8,12` ratios `0.105263,0.153428,0.153439`, limit `29/189=0.153439`). Full exact-matrix computations give `ε_X(β=0.1,n=1)=0.005047352` (`L=4`) and `0.005047362` (`L=6`), matching an earlier working report (`L=4,6,8` all `0.00504736`); `||S||` grows linearly (`0.0401153→0.0601731`).
4. **2D Z2 tube exact rational certificates extended (`PROVED` finite exact; `TOY` geometry).** Independent pure-stdlib orbit enumeration (`z2_tube_exact.py`, `z2_tube_general.py`) at `Lx×2`, `n'=2`, `m=tanhβ=1/2` gives exact rational `S,A` matrices and exact rational nullvectors certifying
   \[
   \varepsilon_X=\frac{16}{273}\quad(L_x=4,6,8),\qquad
   ||S||=\frac{32L_x}{273}=\frac{128}{273},\frac{192}{273},\frac{256}{273},
   \]
   with exact `||S||` eigenvectors and generalized `ε_X` eigenvectors, plus numerical spectral-gap confirmation (`z2_verify_spectra.log`). At `m=4/5`, exact enumeration gives `||S||(4)=2.07737913`, `||S||(6)=3.11606869=3/2·||S||(4)`, `ε_X=0.2596723908` at both lengths, matching an earlier working report/an earlier working report. Thus `||S||/L_x` and `ε_X` are exactly `L_x`-independent at all checked lengths (now including `Lx=8`), directly witnessing `(BL)` failure with bounded `ε_X` in a 2D gauge tube (`TOY`, not 4D Wilson).
5. **Rigorous separation of `(BL)` from normalized `(X_avg)` (`PROVED`).** 1D Ising has `||S||≥L c(n,t)→∞` (`||S||` grows linearly in `L`), while `(X_avg)` holds with `ε_X≤min(tanh²β,2/3)<1` uniformly in `L,n` (an earlier working report Thm. 1.3; our independent exact formulas confirm the same `F`-mode and `L`-linear divergence). Therefore `(BL)` is strictly stronger than `(X_avg)`; failure of the BL sufficient route does not refute `(X_avg)`. **Uniform-in-`L` full H2 constants `C_A,C_B` for 1D Ising are not proved here (`OPEN`)**; finite exact `M=8` constants are moderate (`C_A^{min}=1.122956, C_B^{sep}=1.005699` at `β=0.1`, `C_A^{min}=1.580029, C_B^{sep}=1.050984` at `β=0.3`, quoted an earlier working report/an earlier working report; an earlier working report agrees this stays open). Our new exact rational magnetization lower bounds `C_A^min≥Var(M)/E'_{2n}(M)` are `3` (`t=1/2,n=1`), `11/6` (`t=1/2,n=2`), `7/4` (`t=1/3,n=1`), `61/46` (`t=1/3,n=2`), independent of `L` at `L=3,4` (`NUMERICAL`/exact finite rational).
6. **No actual 4D Wilson claim (`OPEN`).** Actual diagonal `(H2)`, `(BL)`, `p=1 (X_avg)`, weak-coupling `(F),(BP_f),(D)`, and weak-to-strong crossover remain `OPEN`. All separations here are in 1D Ising / 2D Z2 toy / abstract operator classes; no external result closes them (an earlier working report).

---

## 1. Exact all-`L` 1D Ising BL theorem (`PROVED`)

### 1.1 Model and pinned operators

Let `M=2L` fine sites on a cycle, `μ(σ)∝∏_{i=0}^{M-1}e^{βσ_iσ_{i+1}}`, `t=tanhβ∈(0,1)`. Blocks `B_y={2y,2y+1}`, `c_y=σ_{2y}σ_{2y+1}`, `y∈Z_L`. Cube `V_x={x,…,x+n'-1}` with `n'=2n`, `1≤n<L`. `T(x)` is the set of blocks meeting `V_x`; for `x` even (aligned) `|T|=n`, for `x` odd (offset) `|T|=n+1`. Operators on coarse functions `F`:
\[
P_T=E_{\mu^c}[\cdot\mid c_{T^c}],\quad M_x=U^*P'_xU,\quad
D_x=(I-P_T)M_x(I-P_T),\quad S=\sum_{x=0}^{2L-1}D_x,\quad A=\sum_x(I-P_T).
\]
Here `P'_x` is the fine conditional expectation given spins outside `V_x`, `UF=F∘c`, and `E'_{n'}(F∘c)=n'^{-1}\langle F,(A-S)F\rangle_{\mu^c}` (`QUOTE`/`PROVED` `1D2D_THEOREM` Thm. 2(2)). `(X_avg)(ε_X) ⇔ S≤ε_XA` (`1D2D_THEOREM` Thm. 2(3)); literal `(BL)` is `||S||≤C_∂n'^{d-1}` (`C_∂` uniform in torus size).

### 1.2 Transfer-matrix pieces

Let `F(c)=∏_y c_y`; `||F||=1`. Set
\[
h_+=\frac{t^n(1+t)}{1+t^{2n+1}},\qquad
h_-=\frac{t^n(1-t)}{1-t^{2n+1}},\qquad
\rho_L=\frac{t^{2n+1}+t^{2L-2n-1}}{1+t^{2L}}.
\]
Using the fine transfer matrix `T_β=[[e^β,e^{-β}],[e^{-β},e^β]]` and `(T_βP)^2=(\sinh 2β)^2 I` for spin insertion `P=diag(1,-1)`, the boundary conditional expectations are exact:
\[
\|P'_xF\|^2=E_{h_+h_-}:= \frac{1+\rho_L}{2}h_+^2+\frac{1-\rho_L}{2}h_-^2
\quad(\text{all }x,\ \text{proper cube}).
\]
The coarse conditional expectation of `F` given `c_T` is evaluated by the block transfer matrices `B_+=e^βT_β=[[u,1],[1,u]]`, `B_-=e^{-β}T_{-β}=[[u^{-1},1],[1,u^{-1}]]` (`u=e^{2β}`), which commute. For contiguous `T` of `m=|T|` blocks,
\[
P_TF=c_{T^c}E[c_T\mid c_{T^c}],\qquad
E[c_T\mid c_{T^c}]=t^m\frac{1+\sigma}{1+\sigma t^{2m}},\quad
\sigma=(-1)^{\#\{y\notin T:c_y=-1\}}t^{L-m}.
\]
Summing over exterior configurations and using binomial identities gives the closed form
\[
\|P_TF\|^2
=t^{2m}\frac{1+3t^{2L-2m}-3t^{2L}-t^{4L-2m}}{(1+t^{2L})(1-t^{2L+2m})}
=:P_m(L,t).
\]
Consequently `⟨F,D_xF⟩ = E_{h_+h_-} − P_{|T(x)|}(L,t)` exactly.

### 1.3 Exact positive formulas for `D_even`, `D_odd` and BL divergence (`PROVED`)

Define `B=t^{2L}`. Substituting the two values `m=n` (`x` even) and `m=n+1` (`x` odd) and simplifying (verified by exact `Fraction` identities, §1.5) yields:
\[
D_{\rm even}(L,n,t)=\frac{(1-t^{2n})^2\bigl(t^{2n+2}-B\bigr)(1-B)}
{(1+B)(1-t^{4n+2})(1-t^{2n}B)},\qquad (L\ge n+1),
\]
\[
D_{\rm odd}(L,n,t)=\frac{(1-t^{2n+2})^2(1-B)\bigl(t^{2n+2}-Bt^2\bigr)}
{(1+B)(1-t^{2n+2}B)(t^2-t^{4n+4})},\qquad (L\ge n+1).
\]
All factors are positive except `D_even` at `L=n+1` where `B=t^{2n+2}` gives `D_even=0` (the single exterior block determines the aligned cube exactly; verified at `L=2,n=1`, `L=3,n=2`). Hence for every `L≥n+1`, `⟨F,S_LF⟩=L(D_even+D_odd)>0` with `D_odd>0`; for `L≥n+2` both are strictly positive, with elementary bound
\[
D_{\rm even}\ge \frac{(1-t^{2n})^2\,t^{2n+2}(1-t^2)^2}{2}>0
\]
(using `B≤t^{2n+4}`, `1+B<2`, other denominator factors `<1`). Therefore:

> **Theorem (`PROVED`, all-`L` BL divergence).** For every `β>0` and `n≥1`, uniformly in torus length `L` in the 1D periodic Ising product-block model,
> \[
> \|S_L\|\ge \langle F,S_LF\rangle=L(D_{\rm even}+D_{\rm odd})\ge
> L\,\frac{(1-t^{2n})^2t^{2n+2}(1-t^2)^2}{2}\quad(L\ge n+2),
> \]
> and `⟨F,S_LF⟩>0` for all `L≥n+1`. Thus `||S_L||` grows at least linearly in `L`; no `L`-uniform `(BL)` constant `C_∂` exists for any `β>0`, `n≥1`.

The `L→∞` limit is
\[
q_n(t):=\lim_{L\to\infty}\frac{\langle F,S_LF\rangle}{L}
=\frac{t^{2n}\bigl[(1+t^2)(1+t^{4n+2})-4t^{2n+2}\bigr]}{1-t^{4n+2}}
=\frac{t^{2n}\bigl[(t-t^{2n+1})^2+(1-t^{2n+2})^2\bigr]}{1-t^{4n+2}}>0,
\]
matching an earlier working report as quoted in an earlier working report §2.1; elementary lower bound `q_n(t)≥t^{2n}(1-t^2)^2(1+3t^2+t^4)/(1-t^{4n+2})`. The `F`-mode normalized ratio is
\[
R_F(L):=\frac{\langle F,S_LF\rangle}{\langle F,AF\rangle}
=\frac{D_{\rm even}+D_{\rm odd}}{2-P_n(L,t)-P_{n+1}(L,t)},\qquad
R_F(\infty)=\frac{q_n(t)}{(1-t^{2n})+(1-t^{2n+2})},
\]
bounded in `L` (`A_L/L=2−P_n−P_{n+1}>0`); exact rational values are in `certificates_1d.log` (e.g. `t=1/3,n=1`: `⟨F,SF⟩/L` at `L=4,6,8` is `0.1179963719,0.1182976842,0.1183014051` - matching an earlier working report - and `R_F(∞)=0.06304222`, matching our exact `L=4,6,8` table).

### 1.4 Relation to previous literature and claims

- `research/1D2D_THEOREM.md` §2.2(c) established the numerical `L=4,6,8` linear growth and left the analytic all-`L` proof `OPEN` (§5). Theorem §1.3 closes that open item with exact rational formulas.
- an earlier working report (parallel independent B2 slot, read-only) proves the closed-form single-cube contraction `D_x≤R_x(I−P_T)` and `ε_X≤min(tanh²β,2/3)`, plus all-`L` rank `2^{L-|T|}`; our `R_F` and rank table agree (an earlier working report §2.1/§2.2). Our exact finite-`L` `D_even,D_odd` formulas add the separate aligned/offset closed forms and elementary positivity certificate; no priority is claimed over `report/169/report`.
- an earlier working report exact H2 operator/Schur theorem and `H2_ISING_THEOREM` are unchanged; our formulas use only exact finite sums and `Fraction` verification.

### 1.5 Exact checks and rational certificates

All code is in this slot; logs are reproducible (`python3 verify_formulas.py`, `python3 certificates_1d.py`).
- `verify_formulas.log`: `formula identity tests ok = True`; exact per-`x` formulas match independent fine-state enumeration at `L=2,3,4`, `n=1,2`, `t=1/2,1/3` (`D_x`, `Q_L`, `A_L` all exact rational equalities, e.g. `L=4,n=1,t=1/2`: `Q=8017200/7974967`, `A=53233800/7974967`).
- `certificates_1d.log`: exact rational values and lower bounds. Selected:
  - `t=1/2,n=1,L=4`: `D_even=20400/613459≥81/8192`, `D_odd=5100/23387`, `Q=8017200/7974967` (`1.00530`), `q_∞=29/112`.
  - `t=1/2,n=1,L=6`: `Q=151582368600/97750769573=1.55070`.
  - `t=1/3,n=1,L=4`: `D_even=21254400/2203752551≥2048/531441`, `Q=75930163200/160873936223=0.471985`, `q_∞=872/7371`.
  - `t=3/4,n=1`: `q_∞=48447/123136>0`; `t=1/2,n=2`: `q_∞=1623/21824`; `t=1/2,n=3`: `q_∞=26967/1398016`.
- Exact operator matrices on `L=4` (`M=8`) with `t=1/2,1/3` also give rank tables (`boundary_rank_table.log`); full operator eigenvalues/metrics from `ising_ops_metrics.log` reproduce an earlier working report numerics.
- `h2_1d_cert.log`: exact magnetization lower bounds `Var(M)/E'_{2n}(M)` at `t=1/2`: `3` (`n=1`) and `11/6` (`n=2`), identical for `L=3,4`; at `t=1/3`: `7/4` (`L=4,n=1`), `61/46` (`L=4,n=2`), exact Fractions.

---

## 2. Boundary-rank counterexample (`COUNTEREXAMPLE` to `rank≤q²`, corrected fibre-wise rank `PROVED`)

`research/1D2D_THEOREM.md` Theorem 2(5)/Theorem 3 claims the map
`B_x^*F=P'_x((I−P_T)F∘c)` has rank `≤q²` (`q=2`, so rank `≤4`) and `D_x=Σ_{j≤q²}|h_{x,j}><h_{x,j}|` for 1D finite-state nearest-neighbour Markov chains. **As stated this is false**: `(I−P_T)F` is not measurable with respect to `c_T` (it depends on exterior `c_{T^c}` through `E[F|c_{T^c}]`), so `P'_x((I−P_T)F∘c)` depends on the full exterior coarse configuration, not just on the two boundary fine spins.

Exact rational rank computations (`boundary_rank_table.py`, `rank_check.log`, `boundary_rank_table.log`; t=1/2 and 1/3 agree) on the 1D Ising product-block coarse space `L²(μ^c)` (`dim=2^L`) give:
\[
\begin{array}{c|cc|cc}
 & \multicolumn{2}{c|}{n=1} & \multicolumn{2}{c}{n=2}\\
L & \text{even }(\lvert T\rvert=1)&\text{odd }(\lvert T\rvert=2)&\text{even }(\lvert T\rvert=2)&\text{odd }(\lvert T\rvert=3)\\
\hline
3 & 4 & 2 & 0 & 1\\
4 & 8 & 4 & 4 & 2\\
5 & 16 & 8 & 8 & 4
\end{array}
\]
i.e. `rank_Q(D_x)=2^{L-|T(x)|}` for `L>n+1`, and `rank D_x=0` for aligned cubes when `L=n+1` (since `D_even=0`), while offset rank is `1=2^{L-(n+1)}`. Already `L=4,n=1` gives `rank D_x=8>q²=4`; the rank grows exponentially in `L`.

Corrected statement (`PROVED`): on each fixed coarse exterior fibre `c_{T^c}=const`, `P'_x(g_x∘c)` lives in the two-dimensional parity-even boundary space `span{1,z_1z_2}` (for Ising; or is zero if the exterior fixes the cube boundary); hence `D_x` is block diagonal with one rank-`≤1` (or `≤2` before mean-zero projection) block per exterior fibre, and total rank `2^{L-|T|}` for `β>0` (positivity checked exactly at all `L≤5`; general proof via the rank-one-fibre gauge lemma in an earlier working report §1.1). Interpretation: the finite-boundary-rank intuition is misleading; `||S||` can diverge linearly in `L` while every exterior fibre has uniformly bounded rank `1`. This is the exact adversarial boundary-rank counterexample to the claimed `q²` reduction.

---

## 3. Normalized `X_avg` tests

- **Universal trivial bound (`PROVED`).** For any probability measure, block map and cube, `0≤D_x=(I−P_T)M_x(I−P_T)≤(I−P_T)^2=I−P_T`, since `M_x≤I`. Hence `S≤A` and `ε_X:=inf{ε:S≤εA}≤1` always (`X_avg)(1)` holds; nontrivial content is smallness `ε_X<1` or `p=1` scaling.
- **Uniform `ε_X≤min(tanh²β,2/3)` for 1D Ising (`QUOTE`/`PROVED`, an earlier working report Thm. 1.3).** The rank-one fibre contraction gives `D_x≤R_x(I−P_T)` with `R_x≤t²` and `R_x≤2/3`, sharp supremum `2/3` as `n=1,L→∞,β→∞`. Our exact `F`-mode ratio and full-operator numerics are consistent; our independent exact derivation confirms `R_F(L)` bounded and exact finite-`L` values.
- **Full-operator normalized tests (`NUMERICAL`, exact enumeration + float eig).** `ising_ops_metrics.py` / `.log` on 1D Ising (`L=4,6`, exact weight sums):
  - `β=0.1,n=1`: `||S||=0.04011531` (`L=4`), `0.06017308` (`L=6`); `ε_X=0.00504735` (`L=4`), `0.00504736` (`L=6`); an earlier working report reports `0.00504736` also at `L=8`.
  - `β=0.1,n=2`: `ε_X=4.98223e-5` (`L=4`), `4.98320e-5` (`L=6`).
  - `β=0.3,n=1`: `||S||=0.35995648` (`L=4`), `0.54046864` (`L=6`); `ε_X=0.04738737` (`L=4`), `0.04743324` (`L=6`).
  - `β=0.3,n=2`: `ε_X=0.00386304` (`L=4`), `0.00391410` (`L=6`).
  All values are small (`<<1`) and nearly `L`-independent at fixed `(n,β)`, while `||S||` grows linearly in `L`: direct normalized `(X_avg)` test.
- **`p=1` vs `p=2`.** an earlier working report (`XAVG_TOYS`) observes exact 2D Z2 tube weak-coupling `n'ε_X=2m^4` (`p=1` there), and `BL_SCALING`/`XAVG_RP` show `p=2` fails for RP Gaussian models; `1D2D_THEOREM` §3 records that 4D Wilson lacks proof of `p=1`. Our exact formulas show no contradiction: `ε_X` is bounded uniformly and decays at fixed `n,β` as `L→∞`? Careful: `R_F(L)` tends to nonzero `R_F(∞)`; `ε_X` bounded `<1`, not proved decaying in `L` at fixed `n`.

---

## 4. 2D Z2 gauge tube exact rational certificates (`TOY`, exact finite enumeration)

Geometry: fine `Lx×2` torus, coarse `Lx/2×1`; `n'=2` base-link cubes; `m=tanhβ∈(0,1)` with exact integer plaquette weights `den+num·p` (`m=1/2`: 3 or 1; `m=4/5`: 9 or 1). `S=Σ_xD_x`, `A=Σ_x(I−P_T)`. Code: `z2_tube_exact.py` (full config enumeration `Lx=4`, independent cross-check), `z2_tube_general.py` (gauge-fixed fine-orbit enumeration; `Lx=4,6,8`), `z2_tube_general4.log`, `z2_tube_general6.log`, `z2_tube_general8.log`, `z2_tube_general4.log`, `z2_verify_spectra.py`, `z2_verify_spectra.log`, JSON certificates `z2_tube_{4,6,8}_exact.json`, `z2_spectral_certificates.json`.

Exact rational `S,A` matrices on the gauge-invariant coarse orbit basis (dimension `8,16,32` for `Lx=4,6,8`) give:

| `Lx` | `m=1/2`: `||S||` | `m=1/2`: `ε_X` | exact rational `||S||` | `m=4/5`: `||S||` / `ε_X` |
|---:|---:|---:|---|---|
| 4 | 0.468864468864 | 0.058608058608 | `128/273` | `2.07737913` / `0.25967239` |
| 6 | 0.703296703297 | 0.058608058608 | `192/273=64/91` | `3.11606869=3/2·2.07737913` / `0.25967239` |
| 8 | 0.937728937729 | 0.058608058608 | `256/273` | (not run; an earlier working report float matches `2·4×2` at `m=.8`) |

`z2_verify_spectra.py` reconstructs exact rational symmetric ON matrices `S_on,A_on`, verifies exact rational nullvectors (saved in `z2_spectral_certificates.json`) for `S_on v=(32Lx/273)v` and `S_on w=(16/273)A_on w`, and confirms with Jacobi diagonalization that these are respectively `λ_max(S_on)` and `λ_max(A_on^{+1/2}S_onA_on^{+1/2})` (gaps: `maxS` diff `<5e-15`, `maxX` diff `<2e-16`). `Lx=4` also has full-config independent verification (`z2_tube_exact.py`: ranks, symmetry, invariance checks all exact; charpoly rational spectra in `z2_certify.log`: `S` eigenvalues `{0^4,4800/23387,18496/70161,128/273}`, `A` eigenvalues `{0,900/257,1156/257,8^5}`, `det(S−(16/273)A)=0`).

Thus in this toy gauge family: `ε_X=16/273` is exactly independent of `Lx=4,6,8`; `||S||=32Lx/273` is exactly linear in `Lx`; `C_∂=||S||/n'=16Lx/273→∞` (`||S||` grows linearly in tube length at fixed cube size); directly matches an earlier working report/an earlier working report (an earlier working report certifies `Lx=4,6`; we add `Lx=8`, exact eigenvectors, independent full-config `Lx=4`, and `m=4/5`). This is sub-legal degenerate tube geometry (`Ly=2`, coarse `Ly_c=1`), not 4D Wilson. Weak-coupling leading behavior we see at `Lx=4,m=0.1`: `ε_X=9.999e-5≈m^4`, `||S||=8.0e-4≈2Lx m^4`, consistent with an earlier working report's `n'ε_X=2m^4` (`n'=2`).

---

## 5. Rigorous separation of `(BL)` from `(X_avg)` and exact H2 status

### 5.1 Exact logic (all `PROVED`, quoting `1D2D_THEOREM`/an earlier working report)

1. `(BL)` is `||S||≤C_∂n'^{d-1}` (`C_∂` independent of `L`), stronger than needed for 4D only at bounded aspect.
2. `(X_avg)(ε_X) ⇔ S≤ε_X A`; `(BL)+(BP_f)` with constant `ϖ` implies `(X_avg)` with `ε_X≤C_∂/(ϖ n')` (`1D2D_THEOREM` Thm. 2(4)). This implication is **not necessary**: 1D Ising has `||S||→∞` (`§1.3`) while `ε_X≤min(tanh²β,2/3)<1` uniformly in `L,n` (an earlier working report Thm. 1.3; our exact formulas independently confirm `F`-mode ratio bounded and `L`-linear `||S||`). Thus `(BL)` failure does **not** imply `(X_avg)` failure; any proof that abandons literal unnormalized `(BL)` may still target `(X_avg)`.
3. `(F)+(X_avg)+(D)` with small `ρ_avg²+η` gives H2 split constants (`H2_ISING_THEOREM` Thm. 3.1; `EXTRA_ASSUMPTIONS_IMPLY_H2` Thm. C). H2 is also equivalent to the exact Schur inequality (`1D2D_THEOREM` Thm. 1: `C_A^{-1}Π_V+C_B^{-1}T_c≼L'`).
4. **H2 itself remains separate and open uniformly:** an earlier working report/`SEPARATION_THEOREMS` Thm. 2 gives an extended superselection-label toy where `(H2)` holds with `C_A=C_B=1`, `BP_loc`/`D`/twist bounds hold, while `BP`, `(H1)`, `(M°)`/`(B°)`, and `E`-type defect fail (`D^toy=15logM>2/137`); scope is extended class, not pure links. `EXTRA_ASSUMPTIONS_IMPLY_H2` §3.3 gives exact separations: `(H2)` holds with `(1,1)` for flat coarse law while `(H1)` fails; `(H1)`/coarse BP does not imply uniform `(H2)` (v7 Prop. 132(iii)-(iv)).
5. **Uniform 1D Ising H2:** finite exact `M=8` constants (an earlier working report/an earlier working report) are moderate and nearly `L`-stable (`β=0.1`: `C_A^{min}=1.12295617`, `C_B^{sep}=1.00569938`; `β=0.3`: `1.58002923`, `1.05098383`); our exact magnetization ratio lower bounds (`3` at `t=1/2,n=1`; `11/6` at `n=2`; `7/4`, `61/46` at `t=1/3`) confirm nontrivial `C_A>1` with no observed `L` growth. A proof of uniform-in-`L` `(F)`, small `(X_avg)` with summable loss, and `(D)` for all `L` remains `PROOF SKETCH WITH GAPS`/`OPEN`; an earlier working report §2.2 and an earlier working report agree this is the honest border. Do not claim full uniform H2 separation; the rigorous separation proved here is **`||S||→∞` vs uniform `(X_avg) ≤2/3`**, plus finite exact/NUMERICAL H2 evidence.

### 5.2 Status table

| Statement | Label | Evidence |
|---|---|---|
| 1D Ising `||S|| ≥ L c(n,t)` all `β>0`, all `L≥n+2` | **`PROVED`** | §1.3 exact formulas + `verify_formulas.log` |
| Exact `D_even,D_odd` rational formulas and `q_n(t)>0` limit | **`PROVED`** | §1.2-1.3; exact Fraction checks |
| `rank D_x = 2^{L-|T|}`; `rank≤q²` false (`L=4` rank `8`) | **`PROVED` finite exact / `COUNTEREXAMPLE`** | §2; `boundary_rank_table.log`; agrees an earlier working report |
| Universal `ε_X≤1`; 1D Ising `ε_X≤min(tanh²β,2/3)` | **`PROVED`**; uniform bound `QUOTE`/`PROVED` an earlier working report | §3; an earlier working report Thm. 1.3 |
| `F`-mode `R_F(L)` exact formula/limit, bounded in `L` | **`PROVED`** | §1.3; `certificates_1d.log` |
| 2D Z2 tube `Lx=4,6,8`, `m=1/2`: `ε_X=16/273`, `||S||=32Lx/273` | **`PROVED` finite exact (`TOY`)** | §4; exact eigenvectors + Jacobi gap |
| 2D Z2 tube `Lx=4,6`, `m=4/5` exact `||S||/Lx`, `ε_X` | **`PROVED` finite exact (`NUMERICAL` float eig)** | §4; `z2_m_scan.py`, `z2_l6_m80.log` |
| Uniform `(BL)` fails but `(X_avg)` holds uniformly in 1D Ising | **`PROVED`** | §1.3 + an earlier working report Thm. 1.3 |
| Uniform-in-`L` H2 constants for 1D Ising | **`OPEN`** (`PROOF SKETCH WITH GAPS`) | finite exact constants/magnetization bounds only; an earlier working report agrees |
| Actual 4D Wilson `(BL)/(X_avg)/(H2)` at `β_W>0` | **`OPEN`** | no actual-Wilson proof/counterexample |

---

## 6. External credit and adaptation (cite-only; independently verified arithmetic)

- **report global external survey** (`the working archive`, snapshot 2026-12-23 04:20Z): Clay still unsolved; no external result closes `E`, `(H1)`, `(H2)`, or `P`. Its verification-package comparison: **Yi Yu, Zenodo 25530047** (created 2026-12-22; certified 4D SU(3) plaquette bounds at `β=6`, exact rational certificates and independent checkers; no licence listed → cite only, no files copied; unrefereed AI-assisted) and **rStation** AI-generated preprints (<https://rstation.ai/problems/yang_mills/papers>; no explicit licence → cite URLs only) are used only as format models for exact rational certificate + independent checker packaging. All arithmetic here was independently recomputed from scratch with pure-stdlib `Fraction`/int (no external number used as a 4D Wilson estimate).
- Baseline external context (not used as proof input, per README): an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no unique limit/mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed, do not copy); Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11; KITP statements 3-4; Clay Mathematics Institute. None supplies a 4D weak-coupling `(BL)`/`(X_avg)`/`(H2)` estimate.
- Internal cross-slot credits: `research/1D2D_THEOREM.md` (report) exact operator/Schur identities and finite `L` numerics; `research/XAVG_TOYS.md` (report) 2D Z2 tube setup; `research/H2_ISING_THEOREM.md` (report) H2 operator/split results and finite constants; `research/EXTRA_ASSUMPTIONS_IMPLY_H2.md` (report), `research/SEPARATION_THEOREMS.md` (report); parallel an earlier working report independent rank-one fibre / uniform `X_avg` / tube certs; `report/169/172` as quoted in an earlier working report; `research/LOWDIM_SCALING.md` (report).

---

## 7. Files and reproducibility (all in `[redacted]/yang-mills/the working archive`)

- `REPORT.md` - this report.
- `bl_1d.py`, `formulas.py` - exact 1D Ising enumeration and closed formulas (`D_even`, `D_odd`, `P_m`, `q_inf`, `lower_bound`).
- `verify_formulas.py` → `verify_formulas.log` - exact Fraction formula identities + independent fine-state enumeration (`all True`); `certificates_1d.py` → `certificates_1d.log`/`certificates_1d.out` - exact rational tables/certificates.
- `boundary_rank_table.py` → `boundary_rank_table.log`, `rank_check.py` → `rank_check.log` - exact rational rank counterexample table.
- `ising_ops_metrics.py` → `ising_ops_metrics.log` - full 1D operator `||S||`, `ε_X` comparisons (`L=4,6`).
- `h2_1d_cert.py` → `h2_1d_cert.log` - exact magnetization/H2 lower-bound rational certificates.
- `z2_tube_exact.py` → `z2_tube4.log`, `z2_certify.py` → `z2_certify.log` - independent full-config 2D Z2 `Lx=4` exact checks + charpoly/eigenvalues.
- `z2_tube_general.py` → `z2_tube_general{4,6,8}.log` and `z2_tube_{4,6,8}_exact.json`; `z2_verify_spectra.py` → `z2_verify_spectra.log`, `z2_spectral_certificates.json` - exact rational `Lx=4,6,8` tube certificates and eigenvectors.
- `z2_m_scan.py` → `z2_m_scan.log`, `z2_l6_m80.log` - additional `m=4/5` exact checks.
- Run all: `cd the working archive && python3 verify_formulas.py && python3 certificates_1d.py && python3 boundary_rank_table.py && python3 ising_ops_metrics.py && python3 h2_1d_cert.py && python3 z2_certify.py && python3 z2_verify_spectra.py` (the `Lx=8` C/Python enumeration takes ~2m45s; `Lx=4,6` seconds).

## 8. Open items / blockers

1. **Uniform-in-`L` H2 constants (`C_A,C_B`) for 1D Ising** at fixed `n,β`: `OPEN`; finite `M=8` exact/NUMERICAL values and exact magnetization lower bounds are stable/moderate, but a proof of the required uniform `(F)`, small-loss `(X_avg)`, and `(D)` (or direct Schur bound) for all `L` is only a `PROOF SKETCH WITH GAPS` (block-resampling Poincaré for 1D Ising fibre, `H2_ISING_THEOREM` §5 / `EXTRA_ASSUMPTIONS_IMPLY_H2` Thm. C).
2. **All-`Lx` analytic tube formula** (`||S||=32Lx/273` and `ε_X=16/273` at `m=1/2`; linearity/constancy at general `m`): exact finite certificates now at `Lx=4,6,8`; analytic all-`Lx` proof `OPEN`.
3. **Actual 4D SU(2) Wilson** `(BL)`, `p=1 (X_avg)`, weak-coupling `(F),(BP_f),(D)`, and `(H2)_diag`: `OPEN`; no actual-Wilson theorem or counterexample claimed.
4. **External submissions:** public submission via `the release process/submit_public.py` to private inbox for permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; no edits to `the public repository` or other slots.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
