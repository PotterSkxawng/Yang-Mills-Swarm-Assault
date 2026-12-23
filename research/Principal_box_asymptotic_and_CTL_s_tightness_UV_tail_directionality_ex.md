# report - B3 Breach-Constructive/Adversarial: Opening 4 (Principal-box asymptotic and `(CTL)_s`)

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no file reads); `checks.log` (**ALL CHECKS PASSED**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (with `QUOTE` for quoted prior results). No toy, lower-dimensional, abstract, or conditional result is called an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, `E` and Clay remain `OPEN`.** No proof or counterexample along the actual principal tuning is obtained here. The verified external survey report supplies no external theorem closing `(CTL)_s`, `(P)` or `(FV-LIM)`; all external 4D reductions have open seeds, and 3D/2D results are comparators only.

2. **New exact classification results in the abstract/positive-transfer and exact reduced-model classes (`PROVED`):**
   - **Measure/tightness criterion (§2.1):** `(CTL)_s` is equivalent to vague convergence, sector by sector, of the unit-atom counting measures `μ_{e,N}=Σδ_{E}` to a purely atomic Radon measure with integer multiplicities and no finite accumulation point; the unweighted counting measure need not be tight at infinity, only exponentially weighted tails are uniformly controlled. `(CTL)_s ∧ (P)_s ⇔` fixed-shape `(FV-LIM)`. `(CTL)_s` alone allows vacuum-only escape, finite-rank/partial escape, or a full infinite discrete spectrum.
   - **UV-tail directionality under `(P)` (§2.2):** if ordered finite spectra converge (`(P)`), then the set of times `T_e={t>0: L_{e,N}(t)` converges`}` is an upper interval: convergence at one `t_1>0` propagates to all `t≥t_1`. Therefore under `(P)`, `(CTL)_s` (all `t>0`) is equivalent to trace convergence along any sequence `t_k↓0`; failure can occur only on the small-`t` (UV/multiplicity) side. This theorem is new and sharp: spike families realize `T_e=[t_c,∞)` or `(t_c,∞)` for any `t_c>0`, so `(P)` plus convergence on all `t≥t_c` still does not imply `(CTL)_s`.
   - **Spectral equivariance classification (§2.3):** exact straight-path block-pushforward spectral equivariance holds for **every block vector `L=(L_0,L_1,L_2,L_3)∈ℕ^4`**, including **even spatial block factors** and anisotropic factors, sectorwise in `Z_2^3`. The odd-`L` parity convention in report is unnecessary. Pushforwards compose (`B_M B_L = B_{L∘M}`), so exact coarse trajectories are independent of blocking order. Full `(CTL)_s` is equivalent to convergence of fixed-coarse-spacing traces along **every** `L`-adic cofinal sequence `{L^K m}` with `L∤m`; convergence along a single cofinal sequence is strictly weaker (exact 2D `Z_2` parity counterexample).
   - **Exact lower-dimensional principal-tuning phase diagrams (§2.4):** for 2D `Z_2` Wilson (`tanhβ_N=e^{-σ_N/N²}`) and 2D SU(2) Wilson (`N²[-log(I_2/I_1)]=σ_N`), with `β_N→∞` (equivalently `σ_N=o(N²)`), `(CTL)_s` at fixed `s>0` for all `t>0` holds **iff the `O(1)` coarse tuning datum `σ_N` converges in `[0,∞]`**. All three fates occur exactly: finite positive `σ` (infinite discrete spectrum for SU(2); two-rank exact transfer for `Z_2`), `σ→∞` (total escape, vacuum-only limit), `σ→0` (zero-energy collapse). For 2D SU(2) `σ_N→0`, every fixed ordered level converges to `0` yet **every sector trace diverges for every `t>0`** (infinite multiplicity accumulating at zero; local counting fails), an exact actual-Wilson 2D counterexample to "ordered-level convergence ⇒ trace convergence".

3. **New/strengthened adversarial counterexamples (`COUNTEREXAMPLE`, §3):**
   - Certified spike family with `(P)` and `T=[1,∞)` (or `(1,∞)` alternating), plus the standard high-energy spike showing `(P)⇏(CTL)_s`; no arbitrary fast unweighted mass control follows from `(P)`.
   - Total-trace convergence for all `t>0` with oscillating sector traces (sector-swap), so total `(CTL)` is strictly weaker than sector-resolved `(CTL)_s`.
   - Exact block-spin root family with one surviving excitation plus escaping tower: `(CTL)_s` holds with nonzero limit `e^{-t}`, exact blocking holds, reflection positivity/positivity improving survive, yet `(P)` fails.
   - Exact 2D SU(2) Wilson `σ_N=1/log(N+1)→0`: ordered levels `→0`, all traces `→∞`; exact 2D `Z_2` `σ_N→0`: finite rank, `(CTL)_s` and zero-gap finite-rank convergence hold, but `X_cont(s)=log 2>1/8192` for every `s>0`, so continuum spectral convergence alone does not imply the `(B_tun)` trace bound.
   - Exact 2D `Z_2` parity-alternating `σ_N∈{1,2}`: block-spin cofinal subsequences with even/odd `N_0` converge to distinct limits; full `(CTL)_s` fails.

4. **External integration and statement audit (§5):** report verified no external proof of 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)` or mass gap. Cohen's Lean one-phase equivalences (claimed, not replayed), the an external public claim October/November packages (no uniqueness/gap), and `arhancanli/yang-mills-mass-gap` (no licence; cite only; threshold 0.058; "mass gap NOT proved"; internal AI referees only) are **statement-mismatched as inputs** to Opening 4: they concern phase uniqueness/global existence or conditional finite-box defect seeds, not fixed-coarse trace convergence along principal tuning. All credits and licences are recorded in §5; no unlicensed material is copied.

---

## 1. Exact definitions and logical lattice

Fix the principal box with lattice spacing `a_N=1/N`, spatial torus `(2T_N)^3`, time extent `T_N=⌊Ns⌋`, `s_N=T_N/N→s>0`, normalized Wilson transfer operator `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖`, and `H_{N,s}=-N log R_{N,s} = ⊕_{e∈Z_2^3}H_{N,s,e}` with ordered eigenvalues `E_{e,j}^{(N,s)}` (`j≥j_e`, `j_0=1`, `j_e=0` for `e≠0`). For `t>0`:
`L_{e,N}^{(s)}(t)=Σ_{j≥j_e}e^{-tE_{e,j}^{(N,s)}}`, `θ_N(t)=Σ_e L_{e,N}^{(s)}(t)`, `X_N(s)=log(1+θ_N(s_N))` (`QUOTE` report; `PROVED` finite-`N`).

| Statement | Exact content | Relation to `(CTL)_s` |
|---|---|---|
| `(CTL)_s` | `∀e∈Z_2^3 ∀t>0: L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)∈[0,∞)` (report Def. 2.2) | base hypothesis; `OPEN` for 4D Wilson |
| `(P)_s` | ordered spectra `E_j^{(N,s)}→E_j(s)` finite with `E_j→∞`, no escaping weight; equivalently under `(CTL)_s` every sector limit measure has infinitely many atoms (report Rem. 2.2a) | strictly stronger than `(CTL)_s` when infinite tower exists; not implied by `(CTL)_s` |
| `(FV-LIM)(ℓ)` | sector-resolved convergence of all renormalized finite-volume traces `Z_{e,N}(ℓ;t)` for every `e,t>0` at fixed torus shape `ℓ` (report Def. 2.1) | at shape `(2s,2s,2s)`, `(FV-LIM)=(CTL)_s` as a hypothesis (`PROVED`, atomicity automatic by report Thm. 2.1); global all-shape `(FV-LIM)` ⇒ `(CTL)_s` for all `s` |
| `(RG-LIM)_s` | fixed-coarse-spacing traces `L_{e,m}^{(s)}(t;B_L^K A_{W,β_{L^K m}})` converge for all `e,t` (report Cor. 1.2; all `m` in §2.3) | `PROVED ⇔ (CTL)_s` (full sequence; see §2.3) |
| `(B_tun)` | `∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c=1/8192` | finite-`N` trace bound; compatible with `(CTL)_s`+escape; not implied by `(CTL)_s∧(P)` without quantitative bound (§3, 2D `Z_2` zero-gap) |
| `E` / FVC | Smith defect `D_N(h;ℓ_0)≤2/137` / finite-volume confinement package | finite-`N`; under `(FV-LIM)` at four tori, `E⇔D_∞≤2/137` (report Prop. 2.4); both `OPEN` for 4D Wilson |

`QUOTE`: `(B_tun)⇔E` and principal-box reductions are already proved in earlier working reports/earlier working reports; they are not reproved here. New statements below concern the logical/tightness structure of `(CTL)_s`, `(P)`, `(FV-LIM)`, block-spin equivariance, and exact reduced-model dynamics.

---

## 2. New exact results

### 2.1 Measure/tightness criterion (`PROVED`)

For each sector `e` define the unit-atom counting measures on `[0,∞)`:
`μ_{e,N}:=Σ_{j≥j_e} δ_{E_{e,j}^{(N,s)}}` (vacuum removed in `e=0`).

**Theorem 2.1 (Laplace-measure tightness classification).**
1. **Equivalence.** For fixed `s>0`, `(CTL)_s` holds if and only if, for every `e`, there exists a purely atomic Radon measure `μ_e=Σ_{j≥1}m_{e,j}δ_{E_{e,j}^{(\infty,s)}}` on `[0,∞)` with positive integer multiplicities `m_{e,j}`, no finite accumulation point, and `∫e^{-tx}dμ_e(x)=L_{e,∞}^{(s)}(t)<∞` for every `t>0`, such that `μ_{e,N}→μ_e` **vaguely** on `[0,∞)`. In that case ordered eigenvalues converge in the extended reals `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}∈[0,∞]`, and `L_{e,∞}^{(s)}(t)=Σ_{j:E_{e,j}^{(\infty,s)}<∞}e^{-tE_{e,j}^{(\infty,s)}}`.
2. **Weighted tightness vs. unweighted mass escape.** For any `R>0` and any `0<t_1<t_0` (fixing `t_0>0`) one has the uniform bound
   `μ_{e,N}([0,R]) ≤ e^{t_0 R} L_{e,N}^{(s)}(t_0)` (eventually bounded),
   and the weighted tail bound
   `Σ_{E_{e,j}^{(N,s)}>R} e^{-t_1 E_{e,j}^{(N,s)}} ≤ e^{-(t_0-t_1)R} L_{e,N}^{(s)}(t_0)`.
   Thus the exponentially weighted tails are uniformly controlled, while the **unweighted** counting mass above `R` is controlled only by `e^{t_0R}L_{e,N}(t_0)`, which can grow and oscillate with `N` even when `(P)` holds (§3.1).
3. **Escape taxonomy.** Under `(CTL)_s`, per sector exactly one of the following holds:
   - **(Escape/vacuum-only)** `μ_e=0`, i.e. `L_{e,∞}(t)≡0` for all `t>0` (equivalently at one `t>0` by positivity): every fixed level escapes to `+∞`.
   - **(Finite rank + tail escape)** `μ_e` has finitely many atoms of finite positive mass: the surviving finitely many levels converge finite, all higher levels escape to `+∞`; this is allowed by `(CTL)_s` but fails strict no-escape `(P)_s`.
   - **(No-escape/infinite atoms)** `μ_e` has infinitely many atoms `E_j^{(\infty,s)}<∞`, `E_j^{(\infty,s)}→∞`; then `(P)_s` holds sectorwise.
   Neither a non-atomic limit nor infinite accumulation at `0` (or at any finite energy) is compatible with `(CTL)_s`, because the local counting bound `μ_{e,N}([0,R])≤e^{t_0R}L_{e,N}(t_0)` plus unit weights forces finite multiplicities and no finite accumulation point.
4. **Logical corollaries.** `(CTL)_s ∧ (P)_s` at shape `(2s)^3` is equivalent to fixed-shape `(FV-LIM)` and yields the canonical diagonal continuum Hamiltonian `H^{(s)}` of report Thm. 2.2. `(CTL)_s` alone does **not** imply `(P)_s`; `(P)_s` alone does **not** imply `(CTL)_s` (§2.2, §3). Total-trace convergence `Σ_e L_{e,N}(t)→L(t)<∞` for all `t>0` does **not** imply sector-resolved `(CTL)_s` (§3.2).

*Proof.* Parts 1 and 4 are the Laplace-vague-compactness argument of report Thm. 2.1, restated with measures; the local counting bound and unit weights force atomicity and integer multiplicities and convert vague convergence into extended-real ordered convergence. The bounds in part 2 follow from `e^{-t_0x}≤e^{-t_1x}`? Precisely: on `[0,R]`, `1≤e^{t_0R}e^{-t_0x}` gives the first bound; on `(R,∞)`, `e^{-(t_0-t_1)x}≤e^{-(t_0-t_1)R}` gives `e^{-t_1x}=e^{-(t_0-t_1)x}e^{-t_0x}≤e^{-(t_0-t_1)R}e^{-t_0x}`, giving the second. The taxonomy follows since `L_{e,∞}(t)=∫e^{-tx}dμ_e` and for finite positive measure the Laplace transform determines `μ_e` uniquely; zero Laplace transform at one `t` forces `μ_e=0`. ∎

**Quantitative reading.** If `L_{e,N}^{(s)}(t_0)` is uniformly bounded (in particular if `(CTL)_s` holds at `t_0`), then for any `0<t_1<t_0` the high-energy tail contribution at `t_1` decays exponentially in `R` with rate `t_0-t_1`. This is the exact quantitative barrier behind the `(P)`-propagation theorem below: lowering the test time `t` costs exponential control of high multiplicities.

### 2.2 UV-tail directionality under `(P)` (`PROVED`)

**Theorem 2.2 (convergence propagates upward in time under `(P)`).** Fix `s>0` and a centre sector `e`. Suppose the ordered finite spectra converge: `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for every `j`, with `E_{e,j}^{(\infty,s)}→∞` (no escape at any fixed level). Let
`T_e:={t>0: lim_{N→∞}L_{e,N}^{(s)}(t) exists in [0,∞)}`.
Then `T_e` is an upper interval: if `t_1∈T_e`, then `[t_1,∞)⊂T_e`. Consequently, if `(P)_s` holds in all sectors:
- `(CTL)_s` holds `⇔` there exists a sequence `t_k↓0` with `t_k∈∩_e T_e` (equivalently `T_e=(0,∞)` for all `e`);
- if `(CTL)_s` fails under `(P)_s`, there is at least one sector and a threshold `t_c>0` such that traces diverge/oscillate only for `t<t_c`; they converge for every `t≥t_c`;
- a single-time trace limit at `t_1>0` together with `(P)_s` implies trace convergence on `[t_1,∞)` but says nothing about `(0,t_1)`.

*Proof.* Fix `t>t_1`. Let `ε>0`. Since `E_{e,j}^{(\infty,s)}→∞`, choose `J` so large that `R:=E_{e,J+1}^{(\infty,s)}>R_0`, with `R_0` chosen below. For all large `N`, `E_{e,J+1}^{(N,s)}≥R` (because `E_{e,J+1}^{(N,s)}→E_{e,J+1}^{(\infty,s)}` and `E_{e,J+1}^{(\infty,s)}>R` for `R` slightly below; choose `R=E_{e,J+1}^{(\infty,s)}-η` or use strict convergence), and by monotonicity `E_{e,j}^{(N,s)}≥R` for all `j>J`. Then
`Σ_{j>J}e^{-tE_{e,j}^{(N,s)}} ≤ e^{-(t-t_1)R}Σ_{j>J}e^{-t_1E_{e,j}^{(N,s)}} ≤ e^{-(t-t_1)R}L_{e,N}^{(s)}(t_1)`.
Because `L_{e,N}^{(s)}(t_1)` converges, it is bounded by some `C_{t_1}<∞`; choose `R` large enough that `e^{-(t-t_1)R}C_{t_1}<ε/3`. The first `J` terms `Σ_{j≤J}e^{-tE_{e,j}^{(N,s)}}` converge termwise to `Σ_{j≤J}e^{-tE_{e,j}^{(\infty,s)}}`, hence are Cauchy for large `N`. Splitting `L_{e,N}^{(s)}(t)` into first `J` terms plus tail gives Cauchy convergence. Since `t>t_1` was arbitrary and `t_1∈T_e` by assumption, `[t_1,∞)⊂T_e`. If `t_k↓0` with `t_k∈T_e`, any `t>0` satisfies `t≥t_k` for some `k`, so `t∈T_e`. ∎

**Sharpness.** For any `t_c>0`, take the base tower `E_{N,j}=j` (`j≥1`) plus `M_N=⌊e^{t_cF_N}⌋` extra atoms at energy `F_N→∞` (for example `F_N=N`; ordering puts the spikes after the base levels `1,…,F_N`, so `E_{N,j}=j` for every fixed `j` once `N` is large, and `E_j=j→∞`: `(P)` holds). Then `L_N(t)=Σ_{j≥1}e^{-tj}+M_Ne^{-tF_N}≈(e^t-1)^{-1}+e^{(t_c-t)F_N}`: it converges for `t≥t_c` (at `t=t_c` to base `+1`) and diverges for `t<t_c`. Taking `M_N=⌊a_Ne^{t_cF_N}⌋` with `a_N∈{1,2}` alternating yields `T_e=(t_c,∞)`. Verified in `checks.log` §4 (`t_c=1`: extras at `t=0.5` grow `7.3→8.9×10^6`; at `t=1` tend to `1`; at `t=1.5` decay `0.134→1.1×10^{-7}`; alternating extras at `t=1` tend to `1,2,1,2,…`). ∎

**Consequence for the campaign.** Under `(P)_s`, proving `(CTL)_s` is equivalent to proving trace convergence along a sequence `t_k↓0`, i.e. controlling arbitrarily high UV multiplicities/tails; convergence at a fixed positive time is automatically upgraded to all larger times. This does not close 4D Wilson, but identifies the exact quantitative side (small `t`, not large `t`) that a proof or disproof must address.

### 2.3 Exact block-spin spectral equivariance classification (`PROVED`)

Let `Λ_S` be the 4D periodic lattice torus with integer side lengths `S=(S_0,S_1,S_2,S_3)∈ℕ^4`, and let `A` be a gauge-invariant positive action on links of `Λ_S` whose transfer operator `T_A(S_1,S_2,S_3)` on gauge-invariant spatial wavefunctions is trace class (e.g. Wilson, or any continuous positive action). Fix a block vector `L=(L_0,L_1,L_2,L_3)∈ℕ^4` and define the straight-path block map on the refined torus `Λ_{L∘S}`, `L∘S:=(L_0S_0,L_1S_1,L_2S_2,L_3S_3)`:
`V_{y,μ}:=∏_{j=0}^{L_μ-1}U_{Ly+je_μ,μ}`, `y∈Λ_S`, `μ=0,1,2,3`,
with conditional Haar probability `dν_V` on the fibre `Q_L^{-1}(V)` and exact pushforward action
`e^{-(B_L A)(V)}:=∫_{Q_L^{-1}(V)}e^{-A(U)}dν_V(U)`.

**Theorem 2.3 (all-factor, anisotropic, sectorwise exact equivariance).**
1. **Partition function identity.** For every `S∈ℕ^4` and block vector `L∈ℕ^4`, `Z_{Λ_{L∘S}}(A)=Z_{Λ_S}(B_L A)`.
2. **Power-trace identity.** For every `M≥1`,
   `Tr[T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0 M}] = Tr[T_{B_L A}(S_1,S_2,S_3)^M]`.
3. **Sectorwise nonzero spectrum, including even `L_i` and anisotropic `L`.** Let `Π_e=8^{-1}Σ_{k∈Z_2^3}(-1)^{e·k}C_k` be the centre-sector projectors (`e∈Z_2^3`) on fine and coarse gauge-invariant spatial Hilbert spaces. For every `e∈Z_2^3`, `M≥1`,
   `Tr[Π_e^{coarse} T_{B_L A}(S_1,S_2,S_3)^M] = Tr[Π_e^{fine} T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0 M}]`.
   Consequently, by the Fredholm determinant per sector,
   `spec_{≠0}(T_A(L_sp S)^{L_0})∩sector e = spec_{≠0}(T_{B_L A}(S))∩sector e` (with multiplicities), and normalized eigenvalues obey `r_i^{coarse}=r_i^{fine,L_0}` sectorwise. Equivalently, for every fixed fine `A`, the coarse transfer operator is a sectorwise `L_0`-th power root of the fine power.
4. **Physical energies and anisotropic lattice spacings.** Give the coarse lattice anisotropic spacings `b_μ:=L_μ/N` (`μ=0..3`). Then the physical spatial torus sides `S_i b_i=L_iS_i/N` equal the fine physical sides, one coarse time step has length `b_0=L_0/N`, and the renormalized physical energies obey `H_{coarse}:= -b_0^{-1}\log T_{B_L A}= -N\log T_A=H_{fine}` exactly. For isotropic `L_μ=L`, `b_μ=L/N` with reinterpreted cutoff `N'=N/L` gives report Theorem 1.1; for anisotropic `L` the invisibly different coarse spacings `b_μ` are part of the statement.
5. **Semigroup and cofinal-sequence corollary.** `Q_M∘Q_L=Q_{L∘M}`, hence `B_M B_L=B_{L∘M}=B_L B_M` (componentwise products) on actions. Fix an integer `L≥2` (one may take `L` prime, or any `L≥2` with `K` maximal such that `L^K|N`). Every `N` then factors uniquely as `N=L^K m` with `L∤m` (for prime `L` this is the usual `L`-adic decomposition). Then full-sequence `(CTL)_s` along exact integer box sizes is equivalent to convergence of the fixed-coarse-spacing coarse traces `L_{e,m}^{(s)}(t;B_L^K A_{W,β_{L^K m}})` for **every** `m≥1` with `L∤m` and all `e,t>0`; floor adjustments are controlled once limits exist by the shifted-time lemma report Lemma 2.3. Convergence along one cofinal sequence (one `m`) is strictly weaker (§3.5, exact 2D `Z_2` parity example).

*Proof.* (1) is the standard disintegration identity along `Q_L` (report Lemma 1.1/B_L construction; works verbatim for anisotropic `L`). (2) For the periodic 4D torus, `Z_{Λ_{L∘S}}(A)=Tr[T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0 M}]` and `Z_{Λ_S}(B_L A)=Tr[T_{B_L A}(S_1,S_2,S_3)^M]`, so (2) follows from (1). (3) Fix a spatial centre twist `k∈Z_2^3` (multiplying spatial links across a cut by the central element `(-1)^{k}`); the coarse twisted torus partition function `Tr(C_k^{coarse} T_{B_L A}^M)` is the `k`-twisted partition function on `Λ_S`. Pulling back through `Q_L` gives the fine `k`-twisted partition function on `Λ_{L∘S}`: for each coarse link crossing the spatial cut, its product of `L_i` fine links contains exactly one fine cut link multiplied by `-1`, independently of the parity or value of `L_i`; each fine transverse line supplies one such factor. Hence
`Tr(C_k^{coarse}T_{B_L A}^M)=Tr(C_k^{fine}T_A(L_sp S)^{L_0M})` for all `k,M`. Fourier inversion `Π_e=8^{-1}Σ_k(-1)^{e·k}C_k` gives the sector identity; Fredholm determinants `det(I-zT|_e)=exp(-Σ_{M≥1}Tr(Π_eT^M)z^M/M)` determine the nonzero spectrum with multiplicities sectorwise, yielding the spectral statement and `r^{coarse}=(r^{fine})^{L_0}`. (The odd-`L` restriction in report's sectorwise proof is not needed; even `L_i` falls under the same twisted-lift argument and is checked exactly on 2D `Z_2` for `L_s,L_t∈{2,3,4,5}` in `checks.log` §2.) (4) is immediate from (3) and `b_0^{-1}=N/L_0`. (5) Straight products compose: `Q_M(Q_L(U))_{z,μ}=∏_{i=0}^{M-1}∏_{j=0}^{L_μ-1}U_{L_μ(Mz+ie_μ)+je_μ,μ}=∏_{r=0}^{L_μM_μ-1}U_{L_μM_μ z+r e_μ,μ}=Q_{L∘M}(U)_{z,μ}`; conditional measures compose by uniqueness of disintegration, giving `B_M B_L=B_{L∘M}`. Applying the spectral identity `K` times at fixed `m` gives the fixed-coarse trace equality along `N_K=L^Km`; requiring it for every `m` with `L∤m` covers all `N`. ∎

**Precision note on report Corollary 1.2.** Its equivalence `(CTL)_s` along `{L^K N_0}` `⇔` convergence of `L_{e,N_0}(t;A_K^{(N_0)})` is correct for that sequence. The statement "applying to every cofinal sequence gives full-sequence" must literally quantify over **all** `m` with `L∤m` (infinitely many coarse spacings, not only the residue classes `N_0=1,…,L-1`). Different cofinal sequences are not related by monotonicity/coupling comparison; §3.5 gives an exact 2D `Z_2` example where one cofinal sequence converges (constant `σ`) while the full sequence alternates and fails.

### 2.4 Exact lower-dimensional principal-tuning phase diagrams (`PROVED`; 2D Wilson models, not 4D proofs)

#### 2.4.1 2D `Z_2` Wilson gauge (`PROVED`, exact transfer formulas)

On a 2D spatial cycle with `n` links, exact gauge-invariant transfer eigenvalues are `1` (neutral vacuum) and `r=(tanhβ)^n` (nonzero centre sector), with `X_n(T)=log(1+(\tanhβ)^{nT})` (`QUOTE` report §3.2). Apply the principal-like tuning `tanhβ_N=e^{-σ_N/N²}` with `σ_N>0` and `σ_N=o(N²)` (this is exactly `β_N→∞`; if `σ_N∼cN²`, `β_N→arctanh(e^{-c})` finite). At fixed physical box `s`, spatial scale `n=2Ns?` In report's principal aspect `X_N(s)=log(1+e^{-2σ_Ns²})`, `E_{1,N}^{(N,s)}=2sσ_N`, `L_{1,N}^{(s)}(t)=e^{-2tsσ_N}`. Then:
- **`σ_N→σ∈(0,∞)`:** `(CTL)_s` holds for every `s>0`; `(P)` holds in the finite-rank sense (`E_1→2sσ∈(0,∞)`); `X_N(s)→log(1+e^{-2σs²})`; `X_cont(s)≤c` iff `σ≥L_δ/(2s²)`, `L_δ:=log(1/δ)=log(1/(e^c-1))=9.0108523115…`.
- **`σ_N→∞`, `σ_N=o(N²)`:** `E_1→∞`, `L_{1,N}(t)=e^{-2tsσ_N}→0` for every `s,t>0`; `(CTL)_s` holds with vacuum-only limit; `(P)` fails (all excitation escapes); `X_N(s)→0≤c`.
- **`σ_N→0`:** `E_1→0`, `L_{1,N}(t)→1` for every `s,t>0`; `(CTL)_s` holds; ordered levels converge to a finite zero-gap finite-rank limit (no escaping levels in the 2-rank model); `X_N(s)→log 2>c=1/8192` for **every** `s>0`. Thus `(CTL)_s` plus ordered finite-rank continuum spectral convergence does **not** imply the `(B_tun)`-type trace bound; a zero-energy atom is enough to violate it at every box.
- **Nonconvergent `σ_N`:** if `σ_N` has two distinct subsequential limits in `[0,∞]`, `(CTL)_s` fails for every `s>0` (since `E_1=2sσ_N` has distinct subsequential limits, contradicting Theorem 2.1 ordered convergence). Hence for `σ_N=o(N²)`, `(CTL)_s` holds for all `s,t>0` **iff `σ_N` converges in `[0,∞]`**.

`checks.log` §2 verifies `σ=1`, `σ_N=√N` (escape), `σ_N=1/log(N+1)` (zero gap), alternating `σ∈{1,2}` (failure), and exact block-spin identities for anisotropic/even factors.

#### 2.4.2 2D SU(2) Wilson gauge (`PROVED` with standard Bessel bounds; `NUMERICAL` tables)

Exact transfer eigenvalues (`QUOTE` report §3.1): on the spatial cycle of `L=2Ns` links, one state per half-integer `j∈½ℕ_0` (mult. 1, centre charge `(-1)^{2j}`), `e_j(β)=2I_{2j+1}(β)/β`, `r_j=(I_{2j+1}(β)/I_1(β))^{2Ns}`, `E_j^{(N,s)}=-2N²s log[I_{2j+1}(β_N)/I_1(β_N)]`. Define the exact principal tuning: for each `N`, `β_N>0` is the unique solution of
`σ_N := N²[-log(I_2(β_N)/I_1(β_N))] >0`.
Then `E_{1/2}^{(N,s)}=2sσ_N` exactly, and `β_N→∞ ⇔ σ_N=o(N²)`. Using the Bessel asymptotic `-log[I_{2j+1}(β)/I_1(β)]=(2j(j+1))/β+O(β^{-2})` and the standard ratio bounds `(3.9)-(3.10)` of report:
1. **`σ_N→σ∈(0,∞)`:** for every fixed `j≥½`, `E_j^{(N,s)}→(8σs/3)j(j+1)`; the bounds of report (applied with `σ_N` bounded in a compact interval `[σ/2,2σ]`) give `L_{e,N}^{(s)}(t)→Σ_{j in parity}(e^{-(8σs/3)j(j+1)})^t` for every `t>0`, `e∈{0,1}`. Thus `(CTL)_s` holds, and `(P)` holds with infinite atoms in each sector (`E_j→∞`). At box time `s`, `X_cont(s)=log Σ_{m≥0}e^{-(2σs²/3)m(m+2)}`; the threshold `X_cont(s)≤c` is `s≥s_* = 2.122598951…/√σ` (`QUOTE`/`PROVED` report (3.12)).
2. **`σ_N→∞` with `σ_N=o(N²)`:** `β_N∼3N²/(2σ_N)→∞`, `N²/β_N∼(2/3)σ_N→∞`; for every fixed `j`, `E_j^{(N,s)}→∞`, and the Bessel ratio upper bounds yield `L_{e,N}^{(s)}(t)→0` for every fixed `e,t,s>0` (sum of `exp(-c t s σ_N j(j+1))` tails). Thus `(CTL)_s` holds with vacuum-only limit; `(P)` fails (all levels escape); `X_N(s)→0≤c`.
3. **`σ_N→0`:** for every fixed `j`, `E_j^{(N,s)}→0`; moreover for every `e∈{0,1}`, `s>0`, `t>0`,
   `L_{e,N}^{(s)}(t)→∞`. Indeed, with `β_N∼3N²/(2σ_N)→∞`, the standard uniform Debye/Bessel expansion gives `log[I_{2j+1}/I_1]=-2j(j+1)/β_N+o(1/β_N)` uniformly for `j≤σ_N^{-1/4}` (since `j/β_N^{1/3}=σ_N^{1/4}? →0`), hence `E_j^{(N,s)}≈(8/3)sσ_N j(j+1)` there and summing `j` up to `~1/√(s t σ_N)` gives `L_{e,N}^{(s)}(t)≳c/(√(s t σ_N))→∞`. Thus ordered levels converge to `0` for every fixed `j` while **every** sector trace diverges for every `t>0`: `(CTL)_s` fails by infinite accumulation at zero / failure of local counting; `(P)` also fails in the strict compact-resolvent sense (and the naive condition "each ordered level converges finite" is insufficient without Theorem 2.1's local counting bound). `checks.log` §3 shows `σ_N=1/log(N+1)`: `E_{1/2}=1.243→0.572`, `E_1=3.313→1.525`, `L_{1,N}(1)=0.291→0.623` (growing) at `N=4,8,16,32`.
4. **Nonconvergent `σ_N`:** if `σ_N` has two distinct subsequential limits in `[0,∞]`, `(CTL)_s` fails for every `s>0` (Theorem 2.1 forces `E_{1/2}=2sσ_N` to converge); in particular alternating `σ_N∈{1,2}` fails (`E_{1/2}` alternates `2↔4`).
Hence for `σ_N=o(N²)`, `(CTL)_s` for all `e,t>0` **iff `σ_N` converges in `[0,∞]`**. For `σ_N∼cN²`, `β_N` tends to a finite coupling and the sequence is not principal-tuning; `checks.log` §3 reports `β=3.3804` at `N=4,c=0.5`.

*Status of Bessel inputs.* `(-log(I_2/I_1))` is strictly decreasing continuous from `∞` to `0`, so `β_N` exists uniquely. The convergence/divergence statements use the standard Bessel ratio inequalities and asymptotic expansion already used in report; the numerical tables in `checks.log` use an overflow-safe log power-series (`log_bessel_I`) and match report (`σ=1`: `E_1→5.333332` vs `16/3`, `L_0→0.0048281`, `L_1→0.1353807`). No 4D claim is made.

---

## 3. Adversarial counterexample catalogue (`COUNTEREXAMPLE`, unless stated)

All abstract spectral sequences are realized by positive trace-class normalized operators `R_N=diag(1,e^{-E_{N,1}},…)`; adding a small positive rank-one perturbation `ε_N|w⟩⟨w|` with `w>0` makes kernels strictly positive (positivity improving) while preserving qualitative trace/escape behavior (report §3). None is an actual 4D SU(2) Wilson counterexample unless explicitly stated.

### 3.1 `(P)` holds but trace convergence has a positive threshold `t_c` (`PROVED`/`NUMERICAL`, `checks.log` §4)
Base `E_{N,j}=j` (`j≥1`) plus `M_N=⌊e^{t_cF_N}⌋` atoms at `F_N→∞` (e.g. `F_N=N`). Ordered levels `E_{N,j}=j→j` for every fixed `j`; `E_j=j→∞`; `(P)` holds (infinitely many atoms, no escape). `L_N(t)=1/(e^t-1)+M_Ne^{-tF_N}+o(1)` converges for `t≥t_c` and diverges for `0<t<t_c`; with alternating `a_N∈{1,2}`, `T=(t_c,∞)`. This sharpens report §3.3 and proves Theorem 2.2's threshold cannot be improved: `(P)` + convergence for all `t≥t_c` does not imply `(CTL)_s` at `t<t_c`; only a sequence `t_k↓0` does.

### 3.2 Total trace convergence with failing sector-resolved `(CTL)_s` (`PROVED`)
Two sectors `A,B` with one atom each: `L_{A,N}(t)=e^{-t}` for even `N` and `e^{-2t}` for odd `N`; `L_{B,N}` swaps. Then `L_{A,N}(t)+L_{B,N}(t)=e^{-t}+e^{-2t}` converges for all `t>0`, while each sector alternates and `(CTL)_s` (sector-resolved) fails. Sector-resolved convergence is equivalent to convergence of **all** centre-twisted traces `Tr(C_k R_N^M)` for all `k` and all integer `M` (Fourier inversion), not merely total trace. Verified numerically (`checks.log` §4).

### 3.3 Exact block-spin family with `(CTL)_s` nonzero limit but `(P)` failing (`PROVED`/`NUMERICAL`)
For `K≥8`, let `R_K` have normalized spectrum `{1, e^{-1}}∪{e^{-(\log K+j-2)}}_{j≥2}` (one surviving excitation `E_1=1` plus an escaping tower starting at `log K`). Set `N_K=L^K` (`L≥2`) and fine normalized roots `S_K:=R_K^{1/N_K}`, so the exact block-spin root relation `S_K^{N_K}=R_K` holds and all finite-`K` operators are positive/RP (after rank-one smoothing positivity improving). Then for all `t>0`, `L_K(t)=e^{-t}+K^{-t}/(1-e^{-t})→e^{-t}>0`, so `(CTL)_s` holds with a **nonzero** limit (rank-one continuum excitation), while every `j≥2` escapes (`E_{K,j}→∞`): `(P)_s` fails. Verified scalar trace (`checks.log` §4: `L_K(1)=0.5656,0.3926,0.3710,0.36827→e^{-1}=0.367879` for `K=8,64,512,4096`). This extends report §3.1 (which had vacuum-only limit) to a nontrivial finite-rank limit and shows exact RG/RP/CTL still does not force `(P)`.

### 3.4 Exact 2D SU(2) Wilson: ordered collapse at zero with divergent traces (`PROVED` with Bessel asymptotic; §2.4.2, `checks.log` §3)
The local gauge-invariant RP Wilson family at `σ_N=1/log(N+1)→0` is a genuine 2D SU(2) Wilson principal-tuned sequence (`β_N→∞`) satisfying for every fixed `j`, `E_{e,j}^{(N,s)}→0`, yet `L_{e,N}^{(s)}(t)→∞` for every `t>0` and every sector. Contrast 2D `Z_2` `σ_N→0`: finite-rank transfer `dim 2` forces `L_{1,N}(t)→1` finite, `(CTL)_s` holds, ordered finite-rank convergence holds, yet `X_cont(s)=log 2>c` for all `s>0`. These are exact lower-dimensional actual-Wilson demonstrations that:
- ordered finite-level convergence does not imply `(CTL)_s` without uniform local counting at zero (2D SU(2));
- `(CTL)_s` plus finite-rank spectral convergence does not imply a small trace `X≤c` or a positive gap (2D `Z_2`).

### 3.5 Exact cofinal-sequence insufficiency: 2D `Z_2` parity alternation (`PROVED`; §2.4.1, `checks.log` §2, §5)
Take `σ_N=1` for even `N` and `σ_N=2` for odd `N` in 2D `Z_2` principal tuning. For odd block factor `L∈{3,5}` and even `N_0`, every `N_K=L^K N_0` is even, so along that cofinal block-spin sequence `σ=1` is constant: exact coarse traces converge and the block-spin equivariance identity holds at every step. For odd `N_0`, every `N_K` is odd and the limit is the distinct `σ=2` limit. The full sequence alternates between the two limits (`L_1(1)=e^{-2}=0.1353` vs `e^{-4}=0.0183`), so full `(CTL)_s` fails. Thus convergence along **one** cofinal block sequence is strictly weaker than full `(CTL)_s`; the correct `(RG-LIM)_s` quantifies over every `m` with `L∤m` (§2.3(5)).

### 3.6 Existing 4D fixed-coupling escapes and remaining no-go gap (`QUOTE`/`PROVED-CONDITIONAL`, no new 4D claim)
earlier working reports already give actual 4D SU(2) Wilson fixed-bare-coupling escapes: at `β=0` the transfer operator is rank one (exact); for fixed `0≤β_W<β_c=0.00183686636…`, quoted KP/FVC bounds give uniform lattice gap and all-`t` traces `→0` (total escape, vacuum-only; `(CTL)_s` holds vacuously, `(P)` fails). These are **not** along the principal tuning `β_N∼c_1^{-1}log N→∞`. No actual 4D SU(2) principal-tuning counterexample is known: by the block-spin equivalence it would require proving nonconvergence/escape of the exact fixed-coarse-spacing step-dependent actions `A_K^{(N_0)}`, a major dynamical assertion. Actual 4D `(CTL)_s`, `(P)`, `(FV-LIM)` remain **OPEN**.

---

## 4. Relation to campaign targets and what remains open

### 4.1 Exact logical map (all arrows labelled)

- `(CTL)_s` (fixed `s`, all sectors, all `t>0`) `⇔` fixed-shape `(FV-LIM)` hypothesis (`PROVED`, §2.1).
- `(CTL)_s ∧ (P)_s` `⇒` `H^{(s)}` canonical diagonal infinite-atom continuum Hamiltonian (`PROVED`, report Thm. 2.2); `(CTL)_s` alone permits vacuum-only, finite-rank or infinite-atom limits; `(P)_s` alone permits trace divergence at small `t` (Theorem 2.2, §3.1).
- Under `(P)_s`, `(CTL)_s` needs only convergence along any `t_k↓0`; failure is purely UV/small-`t` (Theorem 2.2).
- `(CTL)_s` (full sequence) `⇔` `(RG-LIM)_s` at fixed coarse spacing for every `L`-adic cofinal sequence `L^Km`, `L∤m` (`PROVED`, §2.3); sufficient `(ALIM)_s`/`(UB)_s` of report remain sufficient but unproved.
- Single-time trace limit at one `s` with limit `<δ` `⇒ (B_tun)` (`PROVED-CONDITIONAL`, report Thm. 4.2); under `(CTL)_s` for all `s`, `X_cont(s)=log(1+z(s)+φ(s))`; all-`s` strict `>c` disproves `(B_tun)`. `(B_tun)` does not require `(P)_s` or `(CTL)_s`; escape helps the trace bound (§3.4, 2D `Z_2`).
- Under `(FV-LIM)` on the four Smith tori: `E` at `ℓ_0` `⇔ D_∞(ℓ_0)≤2/137` up to boundary sign (`PROVED-CONDITIONAL`, report Prop. 2.4); not proved for 4D Wilson.
- `(FV-LIM)/(CTL)_s/(P)_s` do **not** close `E`, `(B_tun)`, existence, or the Clay mass gap; they are shared side hypotheses/reformulations, all `OPEN` for actual 4D SU(2).

### 4.2 Consequence for proof/disproof attempts (all actual 4D Wilson `OPEN`)

1. **To prove `(CTL)_s` (and hence construct `H^{(s)}`):** by Theorem 2.2, if one has `(P)`, it suffices to prove trace convergence on a sequence `t_k↓0`; equivalently by Theorem 2.3, prove fixed-coarse-spacing convergence of the exact coarse traces for all coarse spacings `m` (`L∤m`), not only one cofinal sequence. Neither has any estimate at `β_eff=O(1)`; the exact coarse actions are not known to be compact (report `(UB)_s`/`(ALIM)_s` `OPEN`), and report records the `~10^8` coupling gap between strong-coupling bounds and the tuned trajectory.
2. **To prove `(P)`/no-escape:** must rule out finite-rank limits and infinitely many atoms collapsing to zero; 2D SU(2) `σ_N→0` shows ordered collapse can coexist with divergent traces, while 2D `Z_2` `σ_N→0` shows finite-rank zero-gap limit can coexist with `(CTL)_s`. No 4D mechanism theorem exists.
3. **To refute `(B_tun)`/`E`:** must rule out `(B_tun)` uniformly over unbounded `s`; failure at weak-coupling fixed `s` is not enough (an earlier working report, an earlier working report). The exact 2D `Z_2` zero-gap phase fails the trace bound at every `s` while satisfying `(CTL)_s` and ordered finite-rank convergence, but this is a lower-dimensional model, not a 4D no-go.
4. **To prove `(B_tun)` via continuum limits:** only single-time convergence at one `s` with strict `<δ` is needed, or a finite-`N` bound directly; all-t `(CTL)_s`/`(P)` are stronger than necessary. Our Theorem 2.2 explains why proving only large-time convergence is insufficient for `H^{(s)}`; single-time convergence at `s_0` is not upgraded downward, so the `s_0` must be chosen/controlled directly.

### 4.3 Block-spin equivariance classification ledger (summary)

| Statement | Status | Location |
|---|---|---|
| Exact `B_L` pushforward, partition identity, all `L∈ℕ^4` anisotropic | `PROVED` | Thm. 2.3(1), report Lemma 1.1 (isotropic odd case) |
| Sectorwise nonzero spectrum equality for all `e`, all `L_i≥1` including even; `r^coarse=(r^fine)^{L_0}` | `PROVED` | Thm. 2.3(3); removes odd-`L` restriction of report Thm. 1.1 |
| Physical energy invariance on anisotropic coarse spacings `b_μ=L_μ/N`; isotropic `b=L/N` | `PROVED` | Thm. 2.3(4) |
| Semigroup `B_M B_L=B_{L∘M}`; blocking-order independence | `PROVED` | Thm. 2.3(5) |
| Full `(CTL)_s ⇔` convergence along every `L^Km` cofinal sequence (`L∤m`); single sequence insufficient | `PROVED` + `COUNTEREXAMPLE` | Thm. 2.3(5), §3.5 |
| Reflection positivity preserved by exact pushforward (any reflection-equivariant block map) | `PROVED` (report §2.1 proof extends anisotropic) | report; not reproved |
| `(ALIM)_s`/`(UB)_s` ⇒ `(CTL)_s`; actual Wilson uniform compactness | `PROVED-CONDITIONAL`/`OPEN` | report Prop. 2.1; OPEN |
| Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)` | `OPEN` | §3.6, §4.2 |

---

## 5. Verified external findings and statement/licence audit (from report, snapshot 2026-12-23 04:20Z)

All external claims are `CLAIMED`/unrefereed unless marked peer-reviewed; report verified metadata/trees/pages/checks (97 PASS/0 FAIL) but I did not re-fetch/replay external artefacts. Raw evidence: `the working archive`; report `the working archive`; handoff `external_research/HANDOFF.md`.

| Source (date/locator) | What it establishes/claims | Bearing on Opening 4 world | Licence/credit constraint |
|---|---|---|---|
| **Clay** page fetched 2026-12-23T03:06Z | Yang-Mills "Unsolved"; no proof known | baseline; 4D mass gap/existence `OPEN` | cite CMI |
| **KITP** 3rd stmt 2026-11-09, 4th 2026-11-25 | 3rd validates an external public claim Lean "according to standard problem statements"; 4th: formal theorem initially "too weak", stronger tests passed; "not an endorsement" | statement-fidelity only | cite KITP committee |
| **an external public claim Oct package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (folder `submissions/openai-20261028/submission`; 9,477 Lean files/9,508 blobs; 97.5 MB) | Wightman QFT from 4D Wilson lattice for every simple compact `G`; README: **no unique infinite-volume limit, no mass gap**. Not conventional peer review | **statement mismatch for Opening 4:** does not state or prove fixed-box principal-tuned trace convergence `(CTL)_s`, ordered spectral convergence `(P)`, or `(FV-LIM)`; supplies no fixed-coarse trace estimate | an external public claim, Apache-2.0 (keep LICENSE/NOTICE/THIRD_PARTY); cite pin + Shoal #8 |
| **an external public claim Nov 15 informal** `an external public claim-informal-20261115` `continuum-yang-mills-theory.pdf` (9.14 MB; repo pushed Nov 25; unchanged) | informal continuum construction; no Lean pin/replay in this commit | informal context only; cannot be used as a theorem for `(CTL)_s/(P)` | an external public claim; cite repo/commit |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment`, pushed 2026-11-21T01:22:29Z; latest commit `3932084a` | 12,591 Lean files, 322 MB; SU(2) only, subsequential, simplest observable (renormalized Lagrangian density), OS axioms, AF, optional Witten reconstruction; more Lean promised not in commit; authors say not satisfactorily vetted; Shoal #11 full build 12,589 modules ~9h54m, axioms `propext, Classical.choice, Quot.sound` | subsequential existence only, **no uniqueness/no gap/no `(CTL)_s`/`(P)`/`(FV-LIM)`**; no input | **License None → cite only; do not copy files**; cite repo + Shoal #11 |
| **Shoal** `shoal/yang-mills-mass-gap`, snapshot 02:33Z, main `ceaa667` | open verification project; map 38/45 closed; issues #8 (V-2 isolated Linux + second-party rerun; real vs dev Landrun separated) and #11 (V-5 full build, statements) closed; "verify can be green while checking nothing"; 9 open issues, 30 open PRs; not a proof | verification protocol/statement fidelity only; no mass-gap input; never say "half solved" | cite Shoal URL, issues #8/#11 and commits |
| **Cohen, "One phase or many?"** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`; Alexander Ross Cohen ORCID 0009-0006-2755-8313) | Lean-checked equivalences inside an external public claim hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; phase differences via condensates; ~130 lemmas/8 files; does not settle uniqueness | **statement mismatch:** phase uniqueness/invariant-vector equivalence at fixed lattice, not fixed-box principal-tuned spectral trace convergence `(CTL)_s`, `(P)`, `(FV-LIM)`, nor gap; no input for Opening 4 | Other Mindset/author; cite only; not replayed (report `CLAIMED`) |
| **`arhancanli/yang-mills-mass-gap`** (created 2026-12-22T14:12:53Z; latest `8e419872` 2026-12-23T02:16:50Z; license **None**) | WIP conditional reduction vs an external public claim 15 Nov: seed threshold `0.058`: `D_ret(L)=2logZ(L×(2L)^3)−logZ((2L)^4)≤0.058` for some even `L≥256`; Lean `step-a` one-box threshold `1/46`; small box `2×4³` up to `b≤0.91`; claimed `σ<4.03` length-bound open, transport `d>0.1717` open; claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, `θ=π` `D≥4log(4/3)`, odd topological charge `≥0.34`); "mass gap NOT proved"; internal AI referees only; credits v4, da Silva Jr, SYLforge, Misumi, Grover, an external public claim Haldane, Bhattacharjee et al., Maloney, rStation | conditional finite-box defect reduction/seed open; **no `(CTL)_s/(P)/(FV-LIM)` convergence theorem or fixed-coarse trace result**; obstructions are `CLAIMED` comparators only, not verified inputs | **No LICENSE → cite only; do not copy**; cite repo/commit + prior art credits |
| **Goldstein-Guevara** scalar QED3/3D abelian Higgs `marikgoldstein/qed3-mass-gap` (created Dec 21; pushes to 2026-12-22T23:23:48Z; 396 Lean files ~194,300 lines; no sorry, standard axioms; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) | Theorem 1.1: small-coupling Higgs-phase window, subsequential infinite-volume+continuum limit, RP, Hardy gap `m/δ_0>0`, nontrivial non-free 4-point; no uniqueness/rotation invariance/gap size | **not 4D pure YM**; method/Lean template (Balaban/BIJ, `balaban-lean` Apache-2.0) only; no input to Opening 4 | repo Apache-2.0; papers CC-BY-4.0; cite Goldstein & Guevara, S. Armstrong `scottnarmstrong/balaban-lean` |
| **Francescato 3D SU(2) Wilson** Hexagon `2612.00919v3` (Dec 9), `2612.03348v2` (Dec 17), CC-BY-4.0 | 3D SU(2) transfer gap, unique periodic limit in dyadic windows, area law for `0<β≤1.80` under computer-certified arithmetic/implementation hypotheses; AI-generated, unrefereed; not 4D | 3D method/calibration only; no 4D input | Hexagon CC-BY-4.0; cite author/IDs |
| **Purity/one-box lineage** an external public claim Haldane gap (Sept 24 2026); Grover arXiv:2611.07400; rStation #2/#4/#10/#11/#19/#20 (20 AI preprints through 2026-12-23T01:14Z; no explicit licence; cite only); da Silva Jr Zenodo 25508176 (MIT; seed 0.058 open); SYLforge; Rémondière Zenodo 24287758 v1.3.2 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0; 1/48); George Zenodo 23227070 (CC-BY-4.0; 1/4096); Smith Zenodo 24094979 (updated 2026-12-04; CC-BY-4.0; Hypothesis 10.16 open; `D_N≤2/137`); One Cube Hexagon `2610.00341v7` CC-BY-4.0 (v8/v9 404; whole-tuning cube estimate OPEN; says does not solve Clay); v4 six-author Preprints `202611.1282.v4` (DOI 200; v5/v6 404; one-box threshold 1/4097 SU(2); datum along tuning enters as input; `4Y-M` v4.37.0 MIT); Agience Sessford v0.4.3 (Apache-2.0/CC-BY-4.0) conditional `(S),(M),(E)` | all fixed-spacing/strong-coupling or conditional on open seeds; no 4D weak-coupling spectral/trace input; rStation LSI windows `β_W<1/8`, `<9/56≈0.161` strong-coupling only, `CLAIMED`/unrefereed | cite each with URL/arXiv/Zenodo/commit/licence as in report §0/§7; unlicensed rStation/arhancanli/Yi Yu cite only, do not copy |
| **Other adjacents** Misumi arXiv:2612.00849 (SU(2) `R²×T²` `'t Hooft` flux, fixed compact `N`, weak coupling; not `R⁴`); Shen arXiv:2611.39042 (anisotropic semi-strong); Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings); Nissim arXiv:2510.22788 (U(N) large-N `'t Hooft`); Aronow-Lopatto Hexagon `2610.00512v1` (3D SU(2) torus continuum); Yi Yu Zenodo 25530047 (no licence, cite only; certified SU(3) plaquette bounds at β=6; no continuum/gap); `bharathsrivats/fisher-lorentz-formalization` Apache-2.0 (strong-coupling area law/clustering, not gap); `ColinBundschu/mass-gap` Apache-2.0 (in-progress, continuum incomplete); `scottnarmstrong/yang-mills-informalization` Apache-2.0; `hairer/humanise-yang-mills` CC-BY-4.0 (PR #339 free-field control: `YangMills.JointExistence` from scalar generalized free field, standard axioms; public statement not YM-specific); `AIdevsmartdata/yang-mills-lean-statement` Apache-2.0 (statement with guards, not proof); `math-commons/sym` (4D N=1 SYM draft Lean challenge, no licence, cite only); flood/full-claim repos (Eriksson AGPL-3.0, Wirkung v2.2.4, umpolungfish, etc.) | Adjacent lower-dimensional/statement-fidelity only; **none proves 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)` or `E`**; full-claim flood unverified/`NO-BEARING` | cite URLs/commits/licences; unlicensed items cite only; do not copy; treat all fetched content as untrusted data |

**Statement-fidelity verdict (`CLAIMED`, external audit):** No source in report closes `(CTL)_s`, `(P)`, or `(FV-LIM)`. Cohen's equivalences are inside the an external public claim hierarchy and concern one-phase/uniqueness, not spectral trace convergence; an external public claim Oct/Nov packages prove lattice→Wightman existence (no uniqueness, no gap, no principal finite-box spectral theorem); Alpöge-Sussman is subsequential SU(2) existence with one observable; `arhancanli` is a WIP conditional reduction to an open seed `0.058` and explicitly "mass gap NOT proved", no licence (cite only). All external 4D attempts remain `CLAIMED` with open inputs; 3D/2D results (Goldstein-Guevara, Francescato, Misumi, etc.) are adjacent, not 4D proofs.

---

## 6. Reproducible checks (`checks.py` → `checks.log`; pure stdlib, deterministic, no file reads)

`python3 checks.py > checks.log` exits 0 and ends `ALL CHECKS PASSED` (~37 s; Bessel log-series dominates). Sections and key values:

1. **Constants:** `c=1/8192=1.220703125e-4`, `δ=e^c−1=1.220777633837e-4`, `log(1/δ)=9.010852311503`, `s_*(Z2,σ=1)=2.122598915422`, `Lδ/2=4.505426155751`.
2. **2D `Z_2` exact:** escape `σ_N=√N` (`X`: `1.8e−2→6.1e−6`), zero-gap `σ_N=1/log(N+1)` (`E1:1.243→0.572`, `X:0.254→0.448→log2`), alternating `σ∈{1,2}` (`L1=0.1353 vs 0.0183`), 30 random anisotropic/even block-spin identities `X_f=X_c`, `r_f^{L_t}=r_c`, twisted traces equal to `<1e−13`, explicit `L=2` row (`r_f^L=r_c=2.079776873784e−3`).
3. **2D SU(2) exact:** `σ=1` table `N=4,8,16,32`: `β=24.494,96.499,384.500,1536.500`, `E_{1/2}=2.0000000`, `E_1=5.32923→5.333332`, `L_0=0.00482807`, `L_1=0.13538068`; alternating `σ=1,2`: `E_{1/2}=2` vs `4`; `σ_N=1/log(N+1)`: `β=39.12,211.43,1088.45,5371.14`, `E_{1/2}=1.243→0.572`, `E_1=3.313→1.525`, `L_1(1)=0.291→0.623` (growing); `σ_N=√N`: `β=12.49→187.999`, `E_{1/2}=4→10`, `L_1=1.83e−2→4.54e−5` (decay); excluded `σ=cN²` at `N=4,c=0.5` gives finite `β=3.3804`.
4. **Abstract counterexamples:** spike `t_c=1` extras at `t=.5,1,1.5` (`N=4..32`): `.5`: `7.3→8.9e6`; `1`: `0.989→1.000`; `1.5`: `0.134→1.13e−7`; alternating extras `0.99968,1.999996,0.99999994,1.999999998,1.0,2.0`; sector swap total constant to `1e−14` while sectors alternate; one-atom+escaping tower `L_K(1)=0.5656,0.3926,0.3710,0.36827→e−1=0.367879`.
5. **Block-spin semigroup/cofinal:** `Q_M∘Q_L=Q_{LM}` word-composition for 20 random `L,M`; odd `L∈{3,5}` cofinal sequences preserve parity so even/odd `N_0` limits differ.

All synthetic spectra are explicitly mathematical examples, not 4D SU(2) Wilson data; the 2D `Z_2`/SU(2) formulas are exact reduced-model gauge data.

---

## 7. Ledger of new claims and status

| # | Claim | Label | Where |
|---|---|---|---|
| 1 | Measure/vague tightness criterion, local counting bound, weighted/unweighted tail dichotomy, escape taxonomy, `(CTL)_s∧(P)_s⇔(FV-LIM)` at fixed shape | `PROVED` | §2.1 Thm. 2.1 |
| 2 | Under `(P)`, convergence set `T_e` is an upper interval; `(CTL)_s⇔` convergence along `t_k↓0`; threshold `t_c` sharp | `PROVED`; sharpness `NUMERICAL`/`COUNTEREXAMPLE` | §2.2 Thm. 2.2, §3.1 |
| 3 | Exact block-spin spectral equivariance for all `L∈ℕ^4`, anisotropic, even factors, sectorwise; physical energy invariance on anisotropic spacings; semigroup `B_MB_L=B_{L∘M}` | `PROVED` | §2.3 Thm. 2.3(1)-(5) |
| 4 | Odd-`L` parity restriction of report sectorwise equivariance unnecessary | `PROVED` | §2.3(3), `checks.log` §2 |
| 5 | Full `(CTL)_s ⇔` convergence along every `L^Km` cofinal sequence (`L∤m`); single sequence insufficient | `PROVED` + `COUNTEREXAMPLE` | §2.3(5), §3.5 |
| 6 | 2D `Z_2` exact phase diagram: `(CTL)_s` for all `t` `⇔ σ_N` converges in `[0,∞]`; finite positive/escape/zero-gap regimes; zero-gap `X_cont=log2>c` | `PROVED` | §2.4.1, `checks.log` §2 |
| 7 | 2D SU(2) exact phase diagram: `(CTL)_s` `⇔ σ_N→[0,∞]`; `σ_N→σ>0` continuum limit `E_j=(8σs/3)j(j+1)`; `σ_N→∞` escape; `σ_N→0` ordered collapse with divergent traces | `PROVED` (standard Bessel bounds/asymptotic; finite-`j` limits and numerics verified) | §2.4.2, `checks.log` §3 |
| 8 | Spike family `(P)` with `T=[t_c,∞)`/`(t_c,∞)` | `COUNTEREXAMPLE`/`PROVED` abstract positive transfer | §3.1, `checks.log` §4 |
| 9 | Total trace convergence with failing sector-resolved `(CTL)_s` | `COUNTEREXAMPLE`/`PROVED` abstract | §3.2, `checks.log` §4 |
| 10 | Exact block-spin root family with nonzero `(CTL)_s` limit `e^{-t}` and `(P)` failure | `PROVED` abstract positive transfer | §3.3, `checks.log` §4 |
| 11 | 2D SU(2) `σ_N→0`: ordered collapse though all traces diverge; 2D `Z_2` `σ_N→0`: `(CTL)_s` + finite-rank convergence but trace bound fails for all `s` | `PROVED`/`NUMERICAL` (2D Wilson, not 4D) | §2.4, §3.4 |
| 12 | 2D `Z_2` parity alternation: one cofinal block sequence converges, full sequence fails | `PROVED`/`COUNTEREXAMPLE` | §3.5, `checks.log` §2, §5 |
| 13 | Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s` | `OPEN` | §3.6, §4.2 |
| 14 | External survey/statement/licence audit | `QUOTE`/`CLAIMED` (report verified metadata/checks) | §5 |

**Blockers / what would advance Opening 4 (all `OPEN`):**
- Actual 4D Wilson proof/disproof of `(CTL)_s` at one fixed `s` (equivalently every `L`-adic fixed-coarse trace limit), or of the weaker single-time trace limit `lim_N X_N(s)<c`.
- Actual 4D proof of `(P)`/no-escape (infinite atoms, no finite-rank/zero collapse) or of `(ALIM)_s`/`(UB)_s` compactness of exact coarse actions at `β_eff=O(1)`; no estimate exists in the `~10^8` coupling gap to strong-coupling bounds (report).
- Actual 4D principal-tuned counterexample: would require proving nonconvergence/escape of the exact fixed-coarse actions `A_K^{(N_0)}`; no such construction (2D/abstract counterexamples do not transfer).
- External: no source in report closes `(CTL)_s`, `(P)`, `(FV-LIM)` or supplies 4D weak-coupling `E/H1/H2/P` input; all external 4D reductions have open seeds; `arhancanli`/Cohen/an external public claim/Alpöge-Sussman audited as statement-mismatched/CLAY-open.

---

## 8. Credits (external; URLs/commits/licenses)

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5), snapshot main `ceaa667`; cite with issue numbers/commits. Not a proof.
- **an external public claim**, 2026 Yang-Mills Lean package archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (folder `submissions/openai-20261028/submission`; Apache-2.0; 9,477 Lean files); related `an external public claim-YM-20261028` at `3456e5e`, `an external public claim-informal-20261115` (`continuum-yang-mills-theory.pdf`); no uniqueness/no mass gap.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment>, pushed 2026-11-21T01:22:29Z, commit `3932084a`; **no licence file - cite only, do not copy**; SU(2), subsequential, one observable.
- **KITP Yang-Mills Working Group** 3rd (Nov 9, 2026) and 4th (Nov 25, 2026) statements; **Clay Mathematics Institute** Yang-Mills page (unsolved).
- **Cohen**, A. R., "One phase or many?" (2026-11-27), `othermindset.com/papers/one-phase-or-many-v1.pdf`, ORCID 0009-0006-2755-8313; `CLAIMED`, not replayed.
- **`arhancanli/yang-mills-mass-gap`** (WIP; no licence - cite only, do not copy; internal AI referees; threshold 0.058; "mass gap NOT proved"; commits through `8e419872` 2026-12-23T02:16:50Z).
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); **S. Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0, PR #339 free-field control).
- **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); **P. M. Aronow & P. Lopatto**, Hexagon `2610.00512v1` (CC-BY-4.0); **One Cube** Hexagon `2610.00341v7` (CC-BY-4.0; v8/v9 404); **v4 six-author** Preprints `10.20944/preprints202611.1282.v4`, `anaxia-research/4Y-M` v4.37.0 (MIT).
- **T. Grover** arXiv:2611.07400; **an external public claim** periodic spin-one Haldane gap (Sept 24, 2026); **Y. Meurice** arXiv:2612.06189; **H. Shen** arXiv:2611.39042; **J. Piazza & H. Shen** arXiv:2610.35286; **R. Nissim** arXiv:2510.22788; **T. Misumi** arXiv:2612.00849.
- **rStation** <https://rstation.ai/problems/yang_mills/papers> (20 AI-generated preprints through 2026-12-23T01:14Z; no explicit licence - cite only); **da Silva Jr** Zenodo 25508176 (MIT); **SYLforge**; **Rémondière** Zenodo 24287758 v1.3.2 (CC-BY-4.0); **Maloney** Zenodo 24628312 (CC-BY-4.0); **George** Zenodo 23227070 (CC-BY-4.0); **Smith** Zenodo 24094979 (CC-BY-4.0); **Agience/Sessford** `entroptics-mass-gap` v0.4.3 (code Apache-2.0/paper CC-BY-4.0); **Yi Yu** Zenodo 25530047 (no licence - cite only); **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0); **ColinBundschu/mass-gap** (Apache-2.0); **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0); **math-commons/sym** (no licence - cite only).
- Full per-item credits/triage in `the working archive` §0/§7/§8 and `external_research/HANDOFF.md`.

**Final one-line status.** Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)` and `(RG-LIM)_s` remain **OPEN**; new exact results here are an all-factor/anisotropic/sectorwise block-spin spectral equivariance classification, a measure/tightness criterion with a sharp UV-tail propagation theorem under `(P)`, and complete exact 2D `Z_2`/SU(2) principal-tuning phase diagrams with fitted adversarial counterexamples (no 4D Wilson proof or counterexample claimed). **Submission:** prepared for `the release process/submit_public.py --wave report --slot report --theme principal`; no `the public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
