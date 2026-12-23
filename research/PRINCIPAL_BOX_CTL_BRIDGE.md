# Principal-box CTL_s bridge

**Slot:** report (E2 Exploit-Bridge) · **Wave:** report · **Date:** 2026-12-23
**Files in this slot:** `REPORT.md` (this note), `checks.py` → `checks.log` (**152 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no third-party code, no file reads).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All finite-matrix/spectral examples below are abstract or toy positive trace-class transfer operators, **not** actual 4D SU(2) Wilson measurements/operators unless stated.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target status unchanged (`OPEN`).** No proof or counterexample of principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)` or Smith `E` for actual 4D SU(2) Wilson is obtained here. No breakthrough claim is made.

2. **Exact dictionary: two "independent" Opening-4 hypotheses are the same on the same box (`PROVED`).** On a fixed physical torus shape `ℓ = (2s,2s,2s)` (or any shape `(ℓ1,ℓ2,ℓ3)`),
   \[
   (FV\text{-}LIM)(\ell)\ \Longleftrightarrow\ (CTL)_{\ell/2}\quad(\text{sector-resolved, all }t>0).
   \]
   Under either, the limits are automatically Laplace transforms of unique locally finite purely atomic measures with finite integer multiplicities and `E_j→∞` (by `CONTINUUM_HAM` Theorem 2.1 / 2.2); no extra "discrete spectrum" assumption is needed. Thus `(FV-LIM)` is not a strictly stronger hypothesis than `(CTL)` at a fixed box; it adds only the other three Smith torus shapes. §2.1.

3. **`(P)` and `(CTL)_s` are logically incomparable; together they mean no finite-atom escape (`PROVED`/`COUNTEREXAMPLE`).**
   - `(CTL)_s ∧ (P)_s ⇔ (CTL)_s ∧` (every centre-sector limit measure has infinitely many atoms) `⇔ (CTL)_s ∧ (∀e,j E_{e,j}^{(\infty,s)}<∞)`.
   - `(CTL)_s ⇏ (P)_s`: total escape (vacuum-only limit, `L→0`) or finite-atom partial escape (`L→e^{-t}`), and deconfined finite-atom limits (`X_cont→log4`/`log8`).
   - `(P)_s ⇏ (CTL)_s`: pointwise convergence of every low level with a thermal/UV multiplicity tail (the `M_N=⌊e^N⌋` example at `E=N`) leaves the trace divergent for `t≤1` and shifted at `t=1`.
   - Under `(CTL)_s`, the only escape left is finite-atom escape; the `(P)`-only obstruction is UV-tail non-tightness. This is the exact tightness/escape classification for `(P)`/`(FV-LIM)`. §2.1-§2.2.

4. **New analytic interpolation lemma (`PROVED`): integer-time partition-function convergence plus one uniform fractional-trace bound `L_K(t0)≤C` imply convergence of real-time traces for all `t>t0`.** The threshold `t>t0` is sharp: at `t=t0` convergence can fail even with `L_K(t0)≤2`, and for `t<t0` the bound gives no control. Proof by Montel + Blaschke uniqueness on the half-plane `Re z>t0`; explicit integer-multiplicity counterexample `L_{2m}(t)=2·10^{m(1-2t)}`, `L_{2m+1}=0`. §2.3.

5. **Consequence for fixed-coarse action convergence (`PROVED-CONDITIONAL` on standard PF/kernel-continuity; no trace-norm input).** If exact coarse actions `A_K→A_∞` uniformly on the fixed coarse torus (continuous positive gauge-invariant local densities), then all integer-time twisted/sector partition functions converge, and the `M=1` trace bound gives `t0=1` automatically. Hence every real-time sector trace `L_{e,K}(t)` converges for **all `t>1`**, without any trace-norm or Schatten control. In particular single-time convergence at `s>1` is available for `(B_tun)`. This replaces the vague/partly unjustified "uniform Schatten-p bound for every `t`" proof sketch in `CTL_RG` Proposition 2.1: for mass-gap route (`(B_tun)`) only `t=s>1` is needed and `t0=1` is automatic; full `(CTL)_s` at `t≤1` still needs a separate uniform fractional-time bound. §2.3-§2.4.

6. **Explicit bridge to mass-gap route/Smith consumers with sharp constants and sharp boundary (`PROVED` algebra + `COUNTEREXAMPLE` positive-spectrum boundary).**
   - `(B_tun) ⇔ ∃s>0 limsup_N X_N(s) ≤ c`, `c=1/8192`, `δ=e^c−1=1.2207776338×10^{-4}` (quoted `CONTINUUM_HAM` Prop. 4.1).
   - One-time trace convergence at one box `s` with **strict** limit `X_cont(s)<c` proves `(B_tun)` (hence, with the quoted pinning/MAC chain and exact Smith-Wilson match, Smith `E` at an enlarged fixed side); no all-`t` `(CTL)_s` and no `(P)` is needed.
   - At equality `X_cont(s)=c` the limit does **not** decide: explicit positive trace-class single-atom families with `X_N(s)=c±1/N` converge to `c`, one passes `(B_tun)` and one fails at that `s`. Similarly at `D_∞=2/137`: single-atom positive spectra on the four Smith shapes realize `D_N=2/137±1/N` with opposite `E` verdicts.
   - Constant budget: moving-box `c=1/8192`; same-box MAC threshold `x_crit*=2.7115718183×10^{-3}=22.21c`; `Φ_*(1/8192)=2.794252×10^{-5}<2/137`; enlargement ratio `R_*=5.17079056` (integer 5 fails, 6 and 20 pass). §2.5-§2.6.

7. **Exact block-spin equivariance carries every trace and constant without loss (re-verified).** Isotropic odd-`L` exact blocking preserves `E_{e,j}`, `L_{e,N}^{(s)}(t)`, `X`, `c`, `δ`, `D` exactly; fixed-coarse trace convergence is exactly equivalent to `(CTL)_s` on cofinal sequences `N_K=L^K N_0`. In the solvable 2D `Z_2` Wilson gauge model sector-resolved identities also hold for even `L=2,4` (all `L=2,3,4` checked), so the odd-`L` restriction in `CTL_RG`'s general proof is sufficient, not necessary in that model; we do not extend it to 4D even `L`. §2.7.

8. **Large-time/zero-atom obstruction (`PROVED`).** At fixed box `s` under `(CTL)_s`, `1+Σ_e L_{e,∞}^{(s)}(t)` is a Laplace transform, hence `log(1+Σ_e L)` is convex in `t`; `lim_{t→∞} L_{e,∞}(t)=m_{e,0}(s)∈Z_{\ge0}` (number of zero-energy atoms in sector `e`). If any zero-energy excited atom survives (topological/degenerate-vacuum ground states, or neutral zero mode), then `X_cont(s,t)≥log 2>c` for all `t`, so that box can never pass the trace threshold. This makes "unique vacuum + positive flux gaps in the continuum finite-box Hamiltonian" a necessary condition for passing at box `s`. §2.4.

9. **External survey integration (report): no external input changes Opening 4; all external 4D claims remain comparators only.** Cohen's Lean one-phase equivalences concern existence/uniqueness phases; OpenAI Oct pin `319ecd5` proves existence (no unique limit, no gap); arhancanli is an unlicensed WIP conditional reduction (threshold `0.058`, no mass gap proved); Shoal #8/#11 are verification-protocol/statement-fidelity results; 3D/2D results (Goldstein-Guevara, Francescato, Misawa/Misumi, Piazza-Shen) are adjacent-dimension only. Licence/credit lines in §4.

---

## 1. Setting, definitions and inherited exact facts

All definitions below are the campaign ones (`QUOTE`; no new conventions):

- Fix `s>0`, `a_N=1/N`, time lattice `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial lattice torus `(2T_N)^3`, tuned `β_N→∞` (principal tuning; finite-`N` identities hold for every `β_N>0`). Let `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖` with eigenvalues `1=r_0≥r_1≥…≥0`, centre projections `Π_e=8^{-1}Σ_{k∈Z_2^3}χ_e(k)C_k`, and physical levels `E_{e,j}^{(N,s)}=-N\log r_{e,j}^{(N,s)}`.
- Excited sector trace: `L_{e,N}^{(s)}(t)=Σ_{j≥j_e} e^{-tE_{e,j}^{(N,s)}}` (`j_0=1`, `j_e=0` for `e≠0`). Single-time total: `θ_N(s)=Σ_e L_{e,N}^{(s)}(s_N)` (or at `t=s` via Lemma 2.3), `X_N(s)=log(1+θ_N(s))`. Thresholds `c=1/8192`, `δ=e^c−1=1.220777633838×10^{-4}`, `L=log(1/δ)=9.010852311502`.
- `(CTL)_s`: for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)<∞`.
- `(FV-LIM)(ℓ)` (`RENORMALIZED_SPECTRUM` Def. 2.1): for every `e` and `t>0`, `Z_{e,N}(ℓ;t)→Z_{e,∞}(ℓ;t)=δ_{e,0}+Σ_{j≥1}e^{-tE_{e,j}^{(∞)}(ℓ)}<∞` with `0<γ≤E_{e,1}≤E_{e,2}≤…`, `E_j→∞`, finite multiplicities.
- `(P)_s` (`PRINCIPAL_BOX_ATTACK` §1.2): for every fixed `e,j`, `E_{e,j}^{(N,s)}→E_{e,j}^{(∞,s)}<∞` (ordered non-escape spectral convergence).
- `(B_tun)` and Smith `E`: as quoted in `PRINCIPAL_COUNTEREXAMPLES` §1.1; equivalent pinned-box form `(B_tun)⇔∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c` (`CONTINUUM_HAM` Prop. 4.1, using v4 Thm 13(a)).
- Inherited from `CONTINUUM_HAM` Thm 2.1/2.2: under `(CTL)_s`, for each sector there is a unique locally finite purely atomic measure `ν_e=Σ_j m_j δ_{E_j^∞}` with finite integer multiplicities, `E_j^∞↑∞`, `L_{e,∞}(t)=Σ_j e^{-tE_j^∞}`, and extended-real ordered convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(∞,s)}∈[0,∞]`. Under `(CTL)_s`, `θ_N(s_N)→θ_∞(s)=Σ_e L_{e,∞}^{(s)}(s)` and `X_N(s)→X_cont(s)=log(1+θ_∞(s))` (Lemma 2.3 shifted-time convergence).
- Inherited from `report` (`CTL_RG`) Theorem 1.1/Corollary 1.2: exact straight-path block-spin pushforward `A'=B_L A` for odd `L≥3` obeys `spec_{≠0}(T_A(LS)^L)=spec_{≠0}(T_{A'}(S))`, `E^{(N/L,s)}(B_L A)=E^{(N,s)}(A)`, `L_{e,N/L}^{(s)}(t;B_L A)=L_{e,N}^{(s)}(t;A)`, and `(CTL)_s` along `N_K=L^K N_0` is equivalent to convergence of `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` for all `e,t>0`.

---

## 2. Results

### 2.1 Result 1 - Exact dictionary and tightness/escape classification (`PROVED`; counterexamples abstract positive trace-class)

**(a) `(FV-LIM)(ℓ) ⇔ (CTL)` on the same box.** Take the cubic shape `ℓ=(2s,2s,2s)` so the spatial lattice torus is `(2T_N)^3` and `Z_{e,N}((2s)^3;t)=δ_{e,0}+L_{e,N}^{(s)}(t)`. Direction `(CTL)_s⇒(FV-LIM)`: apply `CONTINUUM_HAM` Theorem 2.1 sectorwise; it yields the Laplace representation, purity/atomicity, finite integer multiplicities, no finite accumulation, `E_j→∞`, and `E_j≥0`, i.e. exactly Def. 2.1 with `γ_{e,∞}=E_{e,1}` (set `γ=0` if sector `e=0` includes vacuum subtraction; for `e≠0`, `L_{e,∞}(t)` has all atoms, and `γ_{e,∞}=inf_j E_{e,j}` is an atom by local finiteness and nonnegativity). Direction `(FV-LIM)⇒(CTL)_s` is immediate from Def. 2.1. For a general shape `ℓ=(ℓ_1,ℓ_2,ℓ_3)` the same argument applies with spatial torus sides `ℓ_i N` (general-shape transfer operator); `(FV-LIM)` on Smith's four shapes `T_i(ℓ_0)` is the conjunction of `(CTL)` on those four spatial boxes. **Consequence:** `(FV-LIM)` is not an independent stronger hypothesis; it is `(CTL)` at one or four boxes. `(P)` is not part of `(FV-LIM)`.

**(b) Exact relation of `(CTL)_s` and `(P)_s`.** `(CTL)_s∧(P)_s ⇔ (CTL)_s ∧ [each ν_e has infinitely many atoms] ⇔ (CTL)_s ∧ [∀e,j: E_{e,j}^{(∞,s)}<∞]`.
Proof: under `(CTL)_s`, Theorem 2.1 gives extended-real ordered convergence and the limit atoms are exactly the finite limits of the ordered sequence (expand atoms with multiplicities). Thus `(P)_s` (all ordered limits finite) holds iff no sector's limit has a last finite atom, i.e. all have infinitely many atoms; conversely, if `(P)_s` holds and `(CTL)_s` holds, the limit measure contains every `E_{e,j}^{(∞,s)}` and cannot contain additional atoms (otherwise portmanteau plus ordered convergence would force extra levels at finite energy that have no finite limit). Note `(P)_s` alone is not known/does not imply `(CTL)_s` and `(CTL)_s` alone does not imply `(P)_s`; exact examples below.

**(c) Four strictly separated spectrum/trace regimes.** All realized by positive trace-class operators `R_N` with simple top eigenvalue `1` and eigenvalues `r_{N,j}=e^{-E_{N,j}}∈[0,1]` (strict positivity of kernels follows by the standard rank-one smoothing of `CONTINUUM_HAM` §3.5):

| Regime | spectrum | `(CTL)_s`? | `(P)_s`? | limit trace | role |
|---|---|---|---|---|---|
| I. vacuum-only total escape | `E_{N,j}=log N+(j−1)` | yes, `L→0` | no, all `E_j→∞` | `X_cont→0` | `(B_tun)`-type passes vacuously; no excitation survives |
| II. finite atoms + escape | `E_{N,1}=1`, `E_{N,j}=log N+(j−2)` (`j≥2`) | yes, `L→e^{-t}` | no | `X=log(1+e^{-s})` | finite-rank continuum Hamiltonian; `(P)` fails |
| III. infinite atoms | `E_{N,j}=j` (`E_j→∞`) | yes | yes | `L(t)=1/(e^t−1)` | genuine `(CTL)_s+(P)_s` |
| IV. low-level convergence, trace diverges | `E_{N,j}=j (j≤N)`, `j=N` (mult. `M_N=⌊e^N⌋`), tail | **no** (for `t<1`; shifted at `t=1`) | **yes** pointwise | no finite limit | shows `(P)_s⇏(CTL)_s` and `(CTL)` needs UV-tail control |
| V. oscillating limit | e.g. first level `E_{N,1}∈{1,2}` alternating, others escaping | **no** at generic `t` | no | no limit | `(RG-LIM)` excludes `O(1)` coarse oscillations |

Additional obstruction (8-sector escape, quoted `CONTINUUM_HAM` §3.4): taking the seven flux-sector ground states and one neutral excitation all at `E=log N` gives `θ_N(s)=8N^{-s}`, `X_N(s)→0≤c` for all `s>0` (thresholds `N≥65533` at `s=1`, `N≥256` at `s=2`; `checks.log` §6), while all flux gaps vanish and all excitations escape. Thus finite-time `X≤c` implies neither `(P)` nor a nonzero flux gap. `COUNTEREXAMPLE` in the abstract positive trace-class class; not actual 4D SU(2) Wilson.

### 2.2 Result 2 - Exact `(P)` vs `(CTL)` separation proof details

For regime IV (`CONTINUUM_HAM` §3.3): `E_{N,j}=j` for `j≤N` and fixed `N≥j`, so `(P)_s` holds (limit `E_j=j` for all `j`), but
\[
L_N(t)=\sum_{j=1}^{N}e^{-tj}+e^{-tN}M_N+\frac{e^{-t(N+1)}}{1-e^{-t}}.
\]
For `0<t<1`, `e^{-tN}M_N∼e^{(1−t)N}→∞`; at `t=1` it tends to `1+Σ_{j≥1}e^{-j}`; for `t>1` it tends to `Σ_{j≥1}e^{-j}`. `checks.log` §6 verifies `log10 L_N(0.5)=2.17,4.34,8.69` at `N=10,20,40`. Hence `(P)_s` alone fails `(CTL)_s` at every `t≤1` (and gives a wrong `t=1` limit). Conversely regime I/II shows `(CTL)_s` holds with `(P)_s` false. This is the sharp logical content of the phrase "trace convergence is an independent UV-tail input beyond low-level convergence".

### 2.3 Result 3 - Analytic interpolation lemma (`PROVED`; sharp boundary)

**Lemma (`analytic interpolation of transfer traces`).** Let `(R_K)_{K≥1}` be positive trace-class operators with normalized eigenvalues `1≥r_{K,1}≥r_{K,2}≥…≥0` and excited traces `L_K(t)=Σ_{j≥1} r_{K,j}^t` for `t>0`. Fix `t_0>0`. Assume:
- (H1) for every integer `M>t_0`, `L_K(M)` converges in `ℝ` as `K→∞`;
- (H2) `sup_K L_K(t_0)≤C<∞`.
Then for every real `t>t_0`, `L_K(t)` converges in `[0,∞)`. More precisely `F_K(z)=Σ_{j≥1} r_{K,j}^z` (using `r^z=e^{z\log r}` for `0<r≤1`; `r=0` contributes zero for `Re z>0`) converges locally uniformly on `{Re z>t_0}` to a bounded holomorphic `F`, and `F(t)=lim_K L_K(t)` for `t>t_0`.

*Proof.* On `Re z≥t_0`, `|F_K(z)|≤Σ_j r_{K,j}^{Re z}≤Σ_j r_{K,j}^{t_0}=L_K(t_0)≤C` (since `0≤r≤1` and `Re z≥t_0`). Hence `{F_K}` is a uniformly bounded holomorphic family on `H_{t_0}={Re z>t_0}`, so Montel gives locally uniform subsequential limits. If `F,G` are two such limits, `F−G` is bounded holomorphic on `H_{t_0}` and vanishes at every integer `M>t_0` (by H1, since `M∈H_{t_0}`). Shift `w=z−t_0`; zeros are at positive `w_M=M−t_0` with `Σ_M (Re w_M)/(1+|w_M|²)=Σ 1/M=∞`. The Blaschke condition for a nonzero bounded holomorphic function on the right half-plane fails (`checks.log` §1 computes partial sums `4.267→6.561` over `M≤1001`), so `F≡G`. Therefore every subsequence has a further subsequence converging locally uniformly to the same `F`, which implies `F_K→F` locally uniformly on `H_{t_0}`; evaluating at real `t>t_0` proves the claim. ∎

**Sharper statement**: only integer `M>t_0` (not all `M≥1`) are used, and `t_0` itself is excluded from the conclusion.

**Sharpness at `t=t_0` and `t<t_0` (`COUNTEREXAMPLE`, exact integer multiplicities).** For `m≥1` let `K=2m` have `2·10^m` excited atoms at `E=2m\log 10` (i.e. eigenvalues `r=10^{-2m}`), and let `K=2m+1` have no excited atoms (vacuum only; top eigenvalue `1` in all cases). Then
\[
L_{2m}(t)=2\cdot10^{m(1-2t)},\qquad L_{2m+1}(t)=0.
\]
At `t_0=1/2`: `L_{2m}(1/2)=2`, `L_{2m+1}(1/2)=0`, so `L_K(1/2)` alternates `2,0,2,0,…`, while `L_K(t_0)≤2` for all `K` (H2 holds at `t_0=1/2` with `C=2`), and for every integer `M≥1`, `M−1/2≥1/2` and `L_{2m}(M)=2·10^{-m(2M−1)}→0` (H1 holds, limit `0`). Thus the conclusion genuinely fails at `t=t_0`. For fixed `t_0=1` the same family has `L_K(1)=2·10^{-m}` or `0` (H2 holds, `→0`) and all integer moments converge to `0`, yet at `t=1/2<t_0` it alternates `2,0`; so a bound at `t_0` does not control smaller `t`. `checks.log` §1-§2 verifies exact values and the Blaschke partial sums; the top eigenvalue `1` stays simple and all multiplicities are integers. Not a 4D Wilson counterexample.

**Corollary 3.1 (fixed-coarse action convergence ⇒ real-time convergence for `t>1`; `PROVED-CONDITIONAL`).** Work on the fixed coarse lattice torus (spatial side `2sN_0`, coarse spacing `1/N_0`) with exact coarse actions `A_K=A_K^{(N_0)}` constructed from principal-tuned Wilson by `K` blockings (or any positive gauge-invariant actions). Assume:
1. `A_K→A_∞` uniformly on the fixed coarse 4D torus in `C^0` (local gauge-invariant densities; `A_∞` continuous positive), and the transfer kernels `T_K(x,y)=K_{A_K}(x,y)` converge uniformly (automatic from uniform action convergence for continuous actions on the compact link group).
2. Standard Perron-Frobenius holds for `T_∞`: its top eigenvalue `λ_0(T_∞)>0` is simple and isolated (true for a strictly positive continuous kernel / positivity-improving Wilson-type transfer operator).

Then for every centre sector `e` and every real `t>1`, `L_{e,K}(t)` converges to `L_{e,∞}(t)=Tr_{e,exc}(T_∞/λ_0)^t`. In particular the single-time trace `L_{e,K}(s)` (hence `X_K(s)`) converges for every box `s>1`.

*Proof.* For every integer `M≥1` and twist `k∈Z_2^3`, the twisted partition function `Z_k^{(K)}(M)=Tr(C_k T_K^M)` is a continuous integral over the compact finite link group of `exp(-A_{K,M})` for a finite action `A_{K,M}` (unwrap the torus in time into `M` layers); uniform convergence `A_K→A_∞` and dominated convergence give `Z_k^{(K)}(M)→Z_k^{(∞)}(M)∈(0,∞)`. Inverse Walsh transform gives convergence of sector traces `Z_{e,K}(M)=8^{-1}Σ_k χ_e(k)Z_k^{(K)}(M)`. Kernel convergence in operator norm gives `λ_0(T_K)→λ_0(T_∞)>0`, so `L_{e,K}(M)=Z_{e,K}(M)/λ_0(T_K)^M−δ_{e,0}` converges for every integer `M≥1`. At `M=1`, `L_{e,K}(1)=Z_{e,K}(1)/λ_0(T_K)−δ_{e,0}` is nonnegative and its sum over `e` equals `Tr T_K/λ_0(T_K)−1`, which converges to a finite limit (both numerator and denominator converge, denominator positive); hence `sup_K L_{e,K}(1)<∞` for every sector. Apply Lemma with `t_0=1`: H1 (all integers `M>1`) and H2 hold, so `L_{e,K}(t)` converges for all real `t>1`. ∎

*Remarks.* (i) No trace-norm convergence, no Schatten-p bound with `p<t`, and no uniformity in `t→0` is used. (ii) To obtain full `(CTL)_s` one also needs convergence at `t∈(0,1]`; by Lemma applied with `t_0<t` this is equivalent to having uniform small-time bounds `sup_K L_{e,K}(t_0)≤C` for one (equivalently every) `t_0∈(0,t]` per `t≤1` - a concrete "uniform fractional-time trace bound" `(FT_{≤1})` hypothesis. This isolates exactly the residual analytic input in `CTL_RG` Prop. 2.1, replacing its informal "uniform analytic/Schatten bounds" and trace-norm proof sketch. (iii) For the mass-gap route consumer `(B_tun)` at any box `s>1`, only the `t>1` conclusion of Corollary 3.1 is needed.

### 2.4 Result 4 - Large-time/zero-atom obstruction and convexity at fixed box (`PROVED`)

Fix `s>0` and assume `(CTL)_s`. For each `e`, `L_{e,∞}(t)=Σ_j e^{-tE_{e,j}^{∞}}` is a Laplace transform of the positive atomic measure `ν_e` (excluding the neutral vacuum for `e=0`). Therefore:
- `t↦L_{e,∞}(t)` and `t↦1+Σ_e L_{e,∞}(t)` are completely monotone and log-convex; the sum `L_∞(t)=1+Σ_e L_{e,∞}(t)` is a Laplace transform of `ν=δ_0+Σ_e ν_e`, and `t↦X(s,t):=log L_∞(t)` is convex on `(0,∞)` (Hölder's inequality; `checks.log` §4 checks `log L` and `X` convexity on sample spectra).
- By monotone convergence, `lim_{t→∞}L_{e,∞}(t)=m_{e,0}(s):=ν_e({0})∈Z_{\ge0}` (finite by local finiteness), the number of zero-energy atoms in sector `e` in the limiting continuum finite-box Hamiltonian `H^{(s)}`. Hence `lim_{t→∞}X(s,t)=log(1+Σ_e m_{e,0}(s))`.
- **Zero-atom necessary condition:** if `Σ_e m_{e,0}(s)≥1` then `X(s,t)≥log 2=0.6931…>c=1/8192` for every `t>0`; such a box `s` can never satisfy `X(s,t)≤c` at any time (in particular not at the principal time `t=s`). So at any passing box, the limiting `H^{(s)}` must have unique vacuum (`m_{0,0}=0`, neutral sector has no excited zero mode) and strictly positive flux gaps (`m_{e,0}=0` for `e≠0`, no degenerate topological ground states). This recovers/extends the necessary spectral bound `E_{e,0}^{(∞,s)}≥log(1/δ)/s` of `CONTINUUM_HAM` Cor. 4.3: a zero atom is an immediate obstruction, not a borderline issue.
- **Two-time/completely monotone budget:** for `0<t_1<t<t_2`, `L_∞(t)≤L_∞(t_1)^{θ}L_∞(t_2)^{1−θ}`, `θ=(t_2−t)/(t_2−t_1)` (log-convexity). This is the exact interpolation behind moment budgets; `checks.log` §4 verifies it on test spectra.
- Note the target `X_N(s)` uses `t=s_N` tied to the box; convexity in `t` at fixed box `s` does not by itself give monotonicity in the box parameter `s`. No zero-atom criterion for actual Wilson is proved; it is a necessary structural condition (`OPEN` dynamically).

### 2.5 Result 5 - One-time trace convergence ⇒ `(B_tun)` and Smith `E`: exact thresholds, strictness and borderline (`PROVED` algebra / quoted implications; `COUNTEREXAMPLE` at equality)

**(a) Exact equivalence without any convergence hypothesis.** By `CONTINUUM_HAM` Prop. 4.1 (using v4 Thm 13(a)),
\[
(B_{\rm tun})\ \Longleftrightarrow\ \exists s>0\ \exists N_0\ \forall N\ge N_0:\ X_N(s)\le c
\ \Longleftrightarrow\ \exists s>0:\ \limsup_{N\to\infty}X_N(s)\le c.
\]
**(b) Sufficient analytic route.** If for some `s>0` the single-time limit `X_N(s)→X_cont(s)` exists (which follows from `(CTL)_s` by Lemma 2.3, but needs only `t=s` convergence) and `X_cont(s)<c`, then `(B_tun)` holds with parameter `s` (and the pinned-box replacement). No `(P)`, no all-`t` `(CTL)_s`, and no action convergence is needed beyond the one scalar trace. Combining with Corollary 3.1: uniform coarse-action convergence `A_K→A_∞` plus `X_∞(s)<c` for any `s>1` proves `(B_tun)`.

**(c) Converse under pointwise convergence at all `s`.** If `(CTL)_s` (or at least the single-time limit) holds for every `s>0`, then `(B_tun)⇒∃s>0: X_cont(s)≤c`, and `∃s>0: X_cont(s)<c⇒(B_tun)`. The weak inequality `≤` is sharp: equality `X_cont(s)=c` is undecided by limits. The same holds for `D_∞=2/137` in the `(FV-LIM)`/Smith `D` bridge below.

**(d) Explicit equality counterexamples (`COUNTEREXAMPLE`, abstract positive trace-class; exact in `checks.log` §3).** Fix `s=1`, take a single excited level `r_N=e^{-E_N}` with simple top `1`. Set `X_N^{(±)}(1)=c±1/N` (well-defined for `N>1/c=8192`), i.e. `e^{-E_N}=\exp(X_N^{(±)})−1=\exp(c±1/N)−1>0`, `E_N=−\log(...)`. Both families are positive trace-class, converge to the same limit `X_cont(1)=c`, yet `X_N^{(+)}(1)>c` for all `N` (fails at `s=1`; can still pass at another `s` if `X_cont` decreases, but at this box it fails for every large `N`) while `X_N^{(−)}(1)<c` for all `N` (passes at `s=1`). Verified at `N=10^4,10^5,10^6`. For `D`: take the same single excited eigenvalue `r_N∈(0,1)` on each of the four Smith tori `T_i`, defined by `2\log(1+r_N)−\log(1+r_N^2)=(2/137±1/N)/15`; then `b_i` are equal, weights `w_i=2^{3−i}` sum to `15`, so `D_N=2/137±1/N` exactly; both sequences satisfy `(FV-LIM)` with `D_∞=2/137`, `D_N^{(+)}>2/137` fails `E` at that side for all large `N`, `D_N^{(−)}<2/137` satisfies `E` (`checks.log` §3). Thus any public claim "limit `≤` threshold suffices" is false; strict `<` is required for the limit-level implication.

**(e) Constant budget / consumer thresholds.** From `PRINCIPAL_COUNTEREXAMPLES` §1.3 and `checks.log` §3:
| datum | threshold | implication |
|---|---:|---|
| moving box `(B_tun)` (`∃T_0≤Nt_0`) | `X≤c=1/8192=1.220703×10^{-4}` | pins enlarged box, `D≤Φ_*(c)=2.794252×10^{-5}<2/137` |
| pinned box at exact side, uniform in `N` | `X≤x_*=2.7115718×10^{-3}=22.21c` | `D(2Ns_0)≤2/137` at same side (MAC) |
| enlarged fixed side `t_1/t_0>R_*=5.17079056` | `u^{t_1/(2t_0)}/64<x_*`, `u=32/63` | pinning + MAC ⇒ `E`; integer ratios 5 fail, 6 (`2.0476×10^{-3}`) and 20 (`1.786×10^{-5}`) pass |
| `(FV-LIM)`/`(CTL)` on four Smith tori | `D_∞<2/137=1.459854×10^{-2}` | Smith `E` at `ℓ_0` (strict; equality borderline) |
| single-time at one box `s` | `X_cont(s)<c` | `(B_tun)` at `t_0=s` (no `(P)`/`(CTL)` all-`t`) |

All quoted constants are re-derived in `checks.py` (`x_crit*`, `Φ_*`, `R_*`, `u`, integer ratios, `D` weights). The pinning/MAC chain is quoted from v4/MAC (`QUOTE` in `report`), not re-proved here; the contribution of this slot is the exact placement of `(CTL)_s` and single-time convergence in that chain and the sharp boundary examples.

### 2.6 Result 6 - Bridge to `E`: `(FV-LIM)` + strict `D_∞` threshold (`PROVED-CONDITIONAL`, quoted)

Under `(FV-LIM)` at the four Smith spatial tori `T_i(ℓ_0)` (equivalently `(CTL)` at those four boxes by Result 1), `D_N(h;ℓ_0)→D_∞(ℓ_0)=Σ_i w_i[2log Z_{i,∞}(ℓ_0)−log Z_{i,∞}(2ℓ_0)]` (`RENORMALIZED_SPECTRUM` Prop. 2.4). If `D_∞<2/137` then Smith `E` holds at `ℓ_0` for all large `N`; if `D_∞>2/137` then `E` fails at `ℓ_0`; at `D_∞=2/137` finite-`N` corrections decide (`COUNTEREXAMPLE` in Result 5(d)). Thus Opening 4's `(CTL)/(FV-LIM)` hypotheses feed the Smith-`E` consumer only through: (i) convergence at the four shapes (equivalent to `(CTL)` there), (ii) the value `D_∞`, and (iii) strict margin. No all-`t` trace at boxes other than the four shapes is needed for this consumer; but the four shapes include non-cubic aspect ratios `(2S,2S,S)` etc., so a cubic-only `(CTL)_s` is insufficient for literal Smith `E`-one needs the general-shape `(FV-LIM)` (or the dyadic box formulation directly). This is an explicit quantifier bridge: cubic `(CTL)_s` ⇒ `(B_tun)`-type threshold at one aspect; literal Smith `E` needs the four-shape `(FV-LIM)`.

### 2.7 Result 7 - Spectral equivariance, constant preservation and fixed-coarse trace convergence (`PROVED`; re-checked)

- **Exact block-spin equivariance (quoted `report` Theorem 1.1, re-checked).** For any positive gauge-invariant action `A` on a 4D torus, odd `L≥3`, straight-path block pushforward `B_L A`, `spec_{≠0}(T_A(LS)^L)=spec_{≠0}(T_{B_L A}(S))`; normalized eigenvalues `r^{coarse}=(r^{fine})^L`; physical levels `E`, sector traces `L_{e,N}^{(s)}(t)`, `X`, twist traces and gap data are exactly invariant. Matrix checks: positive 5×5 kernels with exact roots `S^L=R` for `L=2,3,5`, `Tr S^M=Σλ_i^{M/L}` for `M=1..4` (`checks.log` §5); exact 2D `Z_2` Wilson gauge `X_n(T)=log(1+(\tanhβ)^{nT})`, isotropic block identity `\tanhβ_c=(\tanhβ_f)^{L^2}`, `r_c=r_f^L`, and sector identity `Z_1^{coarse}(T_c)=r_c^{T_c}=r_f^{T_f}=Z_1^{fine}(T_f)` for `L=2,3,4`, `β_f∈{0.4,0.8}` (`checks.log` §5). In this solvable 2D model the sector identity holds for even `L` too; the odd-`L` restriction in `CTL_RG`'s general proof is sufficient, not sharp in 2D `Z_2`, and we do not claim it for 4D even `L`.
- **Constant budget through blocking:** because every physical energy/trace is exactly invariant, all thresholds (`c`, `δ`, `L=9.0108523`, `2/137`, `x_*`, `Φ_*`) transfer without factor loss along `A_K=B_L^K A_{W,β_{N_K}}`; `(B_tun)`/`E` truth values at matching boxes are unchanged. The only question is convergence of the exact coarse RG trajectory/spectral data `(RG-LIM)_s`.
- **Fixed-coarse trace convergence `(RG-LIM)_s`:** along `N_K=L^K N_0`, `(CTL)_s ⇔ ∀e,t>0: L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` converges finitely (`report` Corollary 1.2). Result 2 (Corollary 3.1) gives a clean sufficient analytic input on `A_K`: uniform `C^0` action convergence + `M=1` trace bound ⇒ convergence for all `t>1` without trace-norm hypotheses; for `t≤1` add uniform fractional-time bound `(FT_{≤1})`. Conversely, exact 2D `Z_2`/abstract RP families show uniform action convergence can fail while traces escape or oscillate; no positivity-only implication exists (`report` §3, cited).
- **Sector lifting caveat / open audit point:** `report`'s proof of exact sector label matching for odd `L` uses the statement that lifting a coarse centre twist around a spatial cycle multiplies the holonomy by `L`, hence identity on `Z_2` for odd `L`. Our exact 2D `Z_2` calculation confirms sector matching for all `L` in that model, so do not infer a counterexample to the 4D odd-`L` claim; a direct 4D twisted-block map check for even `L` is not performed here (leave `OPEN`, non-load-bearing because odd `L` is available).

---

## 3. Implication/bridge diagram (Opening 4 → consumers)

```
   exact block-spin A_K = B_L^K A_{W,beta_{N_K}}  (odd L, N_K=L^K N_0)
                 |
                 v
   uniform action convergence A_K -> A_infty   +   (optional) (FT_{<=1})
                 |                                         |
                 | Cor. 3.1 (no trace norm)                v
                 v                                  full (CTL)_s  [ = (FV-LIM) on same box ]
   real-time traces/sector traces converge for all t>1
                 |
                 | single-time at s>1 with strict X_inf(s)<c
                 v
   (CTL)_s at box s (all t) -----------------------> (B_tun)  [mass-gap route]  ---(pinning/MAC + Smith-Wilson (A4))---> Smith E
                 |                                         ^
                 | (P)_s + (CTL)_s  <=>  no finite atoms   |
                 v                                         |  strict boundary required:
   continuum finite-box H^(s), pure point, E_j -> infty   |  X_cont=c, D_inf=2/137 undecided
   zero-atom obstruction: m_{e,0}>=1 => X>=log2>c         |
                 |                                         |
                 +--> (FV-LIM) on four Smith shapes with D_inf < 2/137 ---> Smith E at ell_0 (same-side)
```

**Transferable lemma for downstream openings:** *Corollary 3.1 (analytic interpolation + `M=1` trace bound)*. It moves `(B_tun)`/`E` (mass-gap route) by showing that fixed-coarse action convergence - a target of constructive RG/blocking (Openings 12, 30, 34, 38) - is already enough for the mass-gap route single-time threshold at any box `s>1`, with no trace-norm or small-time Schatten estimate; the only remaining mass-gap route input is evaluating the limiting coarse action's one-time trace below `c` (strict margin). It does not move `(H2)/BP_loc/SDPI` (mass-gap routeI) or the actual weak-coupling construction; those remain `OPEN`.

---

## 4. External survey integration and credit/licence audit (from report, verified survey)

All external items are `CLAIMED` comparators only; none supplies a proved `(CTL)_s`, `(P)`, `(FV-LIM)` or `(B_tun)` input for 4D SU(2) Wilson. Statement mismatches/licenses:

| Source (report verified locator) | What it actually establishes | Bearing on Opening 4 / licence |
|---|---|---|
| **Cohen, "One phase or many?"** (Nov 27, 2026; `othermindset.com/papers/one-phase-or-many-v1.pdf`) | Lean-checked equivalences inside OpenAI hierarchy: one phase ↔ clustering ↔ unique heat-invariant vector ↔ character space ≤1 point; does not settle uniqueness | Uniqueness/phase vocabulary only; no `(CTL)`/`(P)`/gap input. Cite author; claimed, not replayed here. |
| **OpenAI Oct package**, `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) | Wightman QFT from 4D Wilson lattice for every simple compact `G`; README explicitly **no unique infinite-volume limit, no mass gap**; KITP 3rd/4th statements: "a bit too weak" initially, stronger tests passed, not an endorsement | Existence/consumer architecture only; cannot replace principal-box spectral convergence or gap; no `(CTL)/(P)`. Credit OpenAI, Apache-2.0, pin + Shoal #8. |
| **OpenAI Nov 15 informal** (`OpenAI-informal-20261115/continuum-yang-mills-theory.pdf`) | November constructions informal; no uniqueness/gap | Context for "principal box" phrasing; not a lemma. Credit OpenAI repo. |
| **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (2026-11-21; **license None**) | SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms, no gap; 12,591 Lean files; Shoal #11 full build ~9h54m, standard axioms | Statement-fidelity comparator; **cite only, do not copy files** (no licence). No `(CTL)/(P)`. |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed | Mode-separated isolated rerun; second-party build 12,589 modules, ~9h54m; standard axioms; no mass gap; "verify can be green while checking nothing" | Verification protocol/frozen-file/axiom gates; no math input. Cite Shoal issues #8, #11, URLs. |
| **humanise-yang-mills PR #339** (`hairer/humanise-yang-mills`, CC-BY-4.0) | Proves `YangMills.JointExistence` from a scalar generalized free field under public statement | Free-field control showing existence statement alone is not YM-specific; reinforces need for independent gap/`(CTL)` input; no gap. Credit Hairer et al. |
| **arhancanli/yang-mills-mass-gap** (WIP commits to 2026-12-23T02:16Z `8e419872`; **license None**) | Conditional reduction vs OpenAI Nov 15; threshold `0.058`; Lean step-a `1/46`; small box `2×4^3` up to `b≤0.91`; obstructions (coupling non-uniformity, Higgs phase, θ=π, odd topological charge); README "mass gap NOT proved"; internal AI referees only | Candidate cross-check/constraints only; **cite only, do not copy** (no licence); no `(CTL)/(FV-LIM)/(P)` estimate. |
| **Goldstein-Guevara 3D abelian Higgs / scalar QED3**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) + `balaban-lean` (Apache-2.0) | 3D gauge-Higgs continuum+gap, no hypotheses, full Lean; not pure 4D YM; no uniqueness/rotation/gap size | Method/Lean template only (block averages, OS→gap, non-free 4-point); not 4D; credit authors/licenses. |
| **Francescato 3D SU(2) Wilson**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0) | 3D SU(2) gap/area law `0<β≤1.80` via certified seeds + purity bootstrap, under arithmetic/implementation hypotheses; AI-generated, unrefereed | 3D transfer/purity comparator only; no 4D `(CTL)/(P)`. |
| **Misumi** arXiv:2612.00849 | SU(2) Wilson on `R²×T²` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0→0`: vacuum, clustering, area-law upper bound, gap→ω0 | Twisted-tube/flux context only; not `R⁴`, not principal-box fixed torus/aspect. |
| **Piazza-Shen** arXiv:2610.35286; **Shen** arXiv:2611.39042; **Nissim** arXiv:2510.22788 | 2D SU(N) LSI all couplings via two-scale disintegration; anisotropic semi-strong couplings; U(N) 't Hooft large-N gap/unique limit | Adjacent-dimension/regime comparators; no 4D weak-coupling input. |
| **Yi Yu** Zenodo 25530047 (no licence → cite only) | Certified exact rational SU(3) plaquette bounds at β=6; two checkers; fixed spacing, no continuum/gap | Certificate-format model; no Opening-4 input. |
| **rStation** papers #2/#4/#10/#11 etc. (AI-generated, unrefereed, no explicit licence → cite only) | Strong-coupling LSI/forced-Hessian/Dobrushin β_W<9/56 etc.; total-purity recursion | Fixed-spacing strong coupling, no weak-coupling continuum; comparator constants only. |
| **Smith** Zenodo 24094979, **da Silva Jr** Zenodo 25508176, **One Cube** Hexagon `2610.00341v7`, **v4** Preprints `202611.1282.v4`, **Rémondière**, **Maloney**, **George**, **Agience** | Conditional reductions with open seed/one-box hypotheses; thresholds `2/137`, `0.058`, `1/4097`, `1/48`, etc.; none proved along 4D Wilson weak coupling | Consumer-threshold context only; all quoted as claimed/open, not inputs. |

**Summary of external bearing:** no external source in report's verified survey proves or refutes principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)` or Smith `E` for 4D SU(2) Wilson; all such claims remain `OPEN`. Statements are often mismatched in public summaries (e.g. "existence package" ≠ gap/uniqueness; "conditional reduction threshold 0.058" ≠ estimate for `(CTL)`; 3D/2D theorems ≠ 4D). Licence constraints: do not copy unlicensed Alpöge-Sussman, arhancanli, rStation, Yi Yu, Alpoge/no-licence repos; keep LICENSE/NOTICE for Apache-2.0 OpenAI/Goldstein/Bharat/Armstrong; attribute CC-BY-4.0 Humanise/Francescato/Hexagon.

---

## 5. Reproducible checks (`checks.py` → `checks.log`)

`python3 checks.py` → **152 PASS / 0 FAIL** (`ALL CHECKS PASSED`), pure stdlib, deterministic, no file reads. Sections:
1. Constants `c=1/8192`, `δ=e^c−1`, `L=9.010852311502`; 2D Z2 threshold `s*=2.12259895`; exact principal-tuning limit `X=log(1+e^{-2σs²})`.
2. Boundary family `L_{2m}(t)=2·10^{m(1−2t)}`, `L_{2m+1}=0`: exact `L(1/2)=2/0` oscillation, H1 integer limits `→0` to `m=50`, H2 bound `≤2`, Blaschke partial-sum divergence `4.267→6.561`.
3. One-time `s=1` convergence to `0` while `t=1/2` alternates `0,2`; exact seq check.
4. `X` threshold boundary single-atom families `c±1/N` (`N=10^4..10^6`); `D` boundary single-atom families `2/137±1/N` (`N=10^3..10^5`) with bisection; `Φ_*`/`x_crit*`/`R_*`/ratios 5,6,20.
5. Log-convexity/convexity checks; `E_j=log j` divergence at `t=1`, convergence at `t=2`.
6. Block-spin positive-matrix roots `L=2,3,5`, traces `M=1..4`; 2D Z2 exact sector/total identities `L=2,3,4`, `β_f=0.4,0.8`, `n_c=2,3`.
7. Escape examples: total escape, one-atom-plus-escape, low-level divergence at `t=0.5` (`log10 L=2.17,4.34,8.69` for `N=10,20,40`), `sum e^{-j}=1/(e−1)`, 8-sector thresholds `N=65533` (`s=1`), `N=256` (`s=2`).

All finite-matrix/toy entries are explicitly `NUMERICAL`/`COUNTEREXAMPLE` in the abstract positive trace-class or solvable 2D gauge class, not 4D SU(2) Wilson data.

---

## 6. OPEN items / blockers / errata queue

1. **Actual 4D SU(2) Wilson:** `(CTL)_s` at any fixed `s`, `(P)_s`, `(FV-LIM)` on any box, fixed-`s` single-time limit `X_cont(s)`, and `(B_tun)`/Smith `E` all remain **OPEN**. No actual-Wilson proof or counterexample is claimed; fixed-`β<β_c` escape and 2D Z2 exact limits are not principal-tuned 4D.
2. **Full `(CTL)_s` via coarse actions:** our Corollary 3.1 reaches `t>1` only. For `t∈(0,1]` one needs the explicit uniform fractional-time bound `(FT_{≤1})` or equivalent small-time heat-kernel/Schatten control; not proved here. A clean statement of `(FT_{≤1})` to add to the route map: `sup_K L_{e,K}(t_0)<∞` for all `e` and all `t_0∈(0,1]` on the fixed coarse torus.
3. **Uniform action compactness `(ALIM)/(UB)`:** not known for principal-tuned Wilson; `(UB)` implies subsequential `(CTL)` (`CTL_RG` §2.3), but our Lemma makes the analytic passage from action convergence to real-time traces rigorous for `t>1` without trace-norm assumptions. Trace-norm / Schatten `p<t` formulation in `CTL_RG` Prop. 2.1 should be replaced by the scalar `(FT)` condition (erratum/clarification for integrator/referee).
4. **Cubic vs four-shape quantifier:** cubic `(CTL)_s` suffices for `(B_tun)` at a cubic box, but literal Smith `E` needs `(FV-LIM)` on the four Smith aspect-ratio tori; do not conflate `(CTL)_s` with the four-shape `(FV-LIM)` in consumer statements. Conversely `(FV-LIM)` on the cubic shape is exactly `(CTL)_s`, not a stronger hypothesis (erratum/clarification to any text listing them as independent).
5. **Even-`L` sector lifting in 4D:** open audit; odd `L` suffices for the equivalence, and 2D Z2 sector matching holds for even `L` too. Not load-bearing.
6. **Boundary equality:** strict `<` is required for limit-level implications `(B_tun)` at `c` and `E` at `2/137`; public texts should state equality undecided and include the finite-`N` correction caveat (we supply explicit positive-spectrum boundary families).

---

## 7. Public submission

Prepared via `the release process/submit_public.py --wave report --slot report --theme principal` (private inbox only; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` never edited here). Destination: `research/PRINCIPAL_BOX_CTL_BRIDGE.md`. Submission status: see `submission.txt` in this slot (written after script run).

**Required credits for public text (all verified by report):** Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); OpenAI `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and `OpenAI-informal-20261115`; Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); KITP statements 3/4; Humanise (`hairer/humanise-yang-mills`, CC-BY-4.0) PR #339; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0) + `scottnarmstrong/balaban-lean` (Apache-2.0); Francescato `hexagon:2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Misumi arXiv:2612.00849; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Cohen "One phase or many?"; rStation (cite only, AI-generated, no explicit licence); arhancanli/yang-mills-mass-gap (cite only, no licence); Yi Yu Zenodo 25530047 (cite only); Smith Zenodo 24094979; da Silva Jr Zenodo 25508176 (MIT); One Cube/Hexagon `2610.00341v7` (CC-BY-4.0); v4 Preprints `202611.1282.v4`; Rémondière, Maloney, George, Agience.

---

## 8. Label ledger (for integrator)

| Claim | Label | Location |
|---|---|---|
| `(FV-LIM)(ℓ) ⇔ (CTL)` on same box; `(CTL)_s∧(P)_s ⇔ no finite-atom escape`; four-regime classification | `PROVED` (using quoted `CONTINUUM_HAM` Thm 2.1) | §2.1-§2.2 |
| `(P)_s⇏(CTL)_s` (level convergence with UV tail blowup); `(CTL)_s⇏(P)_s` (escape/finite atoms) | `COUNTEREXAMPLE` (abstract positive trace-class, exact formulas) | §2.1-§2.2 |
| Analytic interpolation lemma (integer moments + bound at `t0` ⇒ real `t>t0` convergence) | `PROVED` (Montel + Blaschke) | §2.3 |
| Sharpness at `t=t0` and `t<t0` with integer multiplicities | `COUNTEREXAMPLE` (abstract positive trace-class) | §2.3 |
| Uniform coarse-action convergence ⇒ real-time trace convergence for all `t>1` (no trace-norm input); `t0=1` automatic | `PROVED-CONDITIONAL` on standard kernel/PF hypotheses | §2.3 Cor. 3.1 |
| Convexity/log-convexity of traces; zero-atom obstruction `m_{e,0}≥1⇒X≥log2>c` at fixed box | `PROVED` under `(CTL)_s` | §2.4 |
| `(B_tun)⇔∃s limsup X_N(s)≤c`; strict `X_cont(s)<c⇒(B_tun)`; equality undecided; explicit boundary sequences at `c` and `2/137` | `PROVED` algebra/quoted Prop. 4.1; boundary `COUNTEREXAMPLE` (abstract positive trace-class) | §2.5 |
| Constant budget `Φ_*`, `x_crit*=2.71157e−3`, `R_*=5.17079`, ratio 22.21; pinning/MAC chain | `PROVED`/`NUMERICAL` arithmetic; quoted v4/MAC | §2.5-§2.6 |
| Exact block-spin spectral equivariance and constant preservation; 2D Z2 sector identities `L=2,3,4` | `PROVED` (quoted `CTL_RG` Thm 1.1, re-checked) + `NUMERICAL` exact-formula checks | §2.7 |
| External survey comparators and licence audit | `QUOTE`/`CLAIMED` external, no input | §4 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, `E`, mass gap | **`OPEN`** | §0, §6 |

**Bottom line.** Opening 4's hypotheses collapse to one fixed-box trace statement `(CTL)_s ≡ (FV-LIM)` with a sharp escape/tightness classification against `(P)`; a new analytic interpolation lemma makes fixed-coarse action convergence sufficient for real-time traces at all `t>1` without trace-norm input, and one-time convergence with strict margin feeds `(B_tun)`/Smith `E` with exact constants; actual 4D SU(2) Wilson `(CTL)_s` remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
