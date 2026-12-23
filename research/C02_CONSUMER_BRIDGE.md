# report - B2 Consumer Bridge: fixed-box C02 trace target to existence / UV / OPE / Lean chains, certified constants, and sharp boundary/separation theorems

**Slot:** report (Campaign C02, Bridge/Consumer 2) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM` are audit flags. **No actual 4D SU(2) Wilson fixed-box trace bound, mass gap, or Clay claim is made.** All `PROVED` items are finite algebra/interval certificates, abstract positive-transfer/PSTS statements, or conditional transfers.

---

## 0. Verdict at a glance

1. **C02 target for actual 4D SU(2) Wilson remains `OPEN`.** No unconditional certified `X_cont(s) <= 1/8192` on a principal box exists. This B2 report delivers the consumer-side interface: exact theorem statements, a non-circular dependency map to existence/UV/OPE/Lean consumers, a certified rational-interval constant ledger, and four sharp boundary/separation results that constrain how C02 output may be consumed.
2. **New statement-fidelity result (`COUNTEREXAMPLE`, abstract pointwise-convergence class): non-strict `X_cont(s) <= 1/8192` is not enough; strict `<` (or an explicit strict convergence margin) is required.** An explicit summable continuum spectrum (geometric weights in all 8 flux sectors) gives `X_cont(s) == 1/8192` for every `s>0`; the finite-cutoff sequence `X_N(s) = 1/8192 + 1/N → X_cont(s)` pointwise has `X_N(s) > 1/8192` for every `N` and every `s`, so `(B_tun)` fails. This supports the Lean report statement `bTun_iff_Xcont_lt` (strict `<`) and warns that the campaign shorthand `X_cont <= 1/8192` must be read with a certified strict inequality or margin. (PSTS realization of this counterexample is not claimed; this is a counterexample to the bare pointwise-convergence implication, not to actual Wilson.)
3. **New sharp same-box separation (`PROVED`): `X_T <= 1/8192` does not imply `(M°)` `ψ_T <= 1/4097`, nor any shorter-time/UV trace bound.**
   - Two equal excited states with `θ_1 = δ` give `X_1 = c` exactly but `ψ_1 = 2log(1+δ) − log(1+δ²/2) ∈ [2.4413317e−4] > 1/4097 = 2.4408103e−4` (and `< 2c = 1/4096`, sharp).
   - Equal-rank-`M` spectra with `r=(δ/M)^{1/T0}` have `X_{T0}=c` exactly but `θ_T = δ^{T/T0} M^{1-T/T0} → ∞` at every fixed `T<T0` (`M=10^12,T0=2` gives `θ_1>11048`); realized by strictly positive symmetric kernels `T_M = ((1-r)/(M+1))J_{M+1}+rI_{M+1}` (simple Perron `1`, reflection-positive). Hence a single-time trace bound cannot feed UV heat-trace/density or OPE `(I1)/(I2)` consumers without an independent shorter-time/gap profile hypothesis.
   - **15× dilation rescues `(M°)`:** v4 Thm 13(a) applied at `T_1=15T_0` gives `X(T_1) < u_0^{15/2}/64 = 9.7138354535e−5 < c` and `ψ(T_1) <= 2X(T_1) < u_0^{15/2}/32 = 1.9427670907e−4 < 1/4097`, `u_0=32/63`. Exact integer certificates show **15 is the minimal integer dilation** (`2^89 < 63^15`, `4097·2^70 < 63^15`, while `2^84 > 63^14`, `4097·2^30 > 63^7`). The Lean pinned-box route uses the stronger integer dilation `16T_0` with `u_0^8/64 < c` (`2^47 < 63^8`).
4. **New certified separation (`PROVED` for formulas + rigorous bounds; `COUNTEREXAMPLE` to a positivity-only consumer arrow): free massive scalar at `r=μs=10`.** Using the exact 4D free-scalar formulas of report, a certified lower bound gives `X_cont(10) > 2.1364e−4 > 1/8192`, while a certified upper bound gives `D_inf(10) < 7.2649e−3 < 2/137 = 1.45985e−2`; the model has positive gap `μ=10/s` and satisfies RP/GD/IRB. Thus `E`-type defect smallness does **not** imply the C02 trace target in the reflection-positive class; only `(B_tun) ⇒ E` is a valid consumer arrow. Not pure SU(2) Wilson.
5. **Certified constant ledger (`43 PASS / 0 FAIL`, outward-rounded rational intervals):** `c=1/8192`, `δ=e^c−1` (`δ>c`, `δ−c≈7.45e−9`), `a_*=log(1/δ)=9.0108523115021573…`, `log(k/δ)` for `k=1..7`, `r_min=(1−δ)/(1+δ)=0.9997558742755549…`, purity thresholds `G(1/450)=6.8001688282…`, `G(1/69)=4.9126008156…`, `G(1/4096)=9.0106691619…`, `G(1/4097)=9.0109133324…`, `M_∞=1−e^{−2c}=2.4411082510e−4` (`<1/4096`, `>1/4097`, `<1/450`), MAC(2) `Φ(c)=2.3014909717e−4` with margin `(2/137)/Φ(c)=63.43079…`, `x_crit=9.5442790266e−4=7.81867…c`, v4 `x*=3.4864464384e−5` (`x*<c`, `2x*<1/4097`), and FVC `t_i, log(1/t_i)` reproduces report digits.
6. **Consumer DAG / no-circularity verdict:** C02's target is only a **mass-gap route** finite-box input (`(B_tun)`/pinned `(B°)`). It feeds existence through MAC(2)→Smith `E`→dyadic gap/thermal/twist/clustering, and only conditionally on the independent Smith/Balaban/OPE construction roots. It does **not** imply mass-gap routeI `(H2)`/`BP_loc`, OPE `(I1)/(I2)`, UV stability, or mass gap; those remain independent `OPEN` roots. `E ⇒ (B_tun)` is not available and is false in the RP free-scalar class.
7. **Errata propagated to consumers:** (i) use strict inequality or margin at `1/8192`; (ii) FVC flux-gap consequence is `ℓ_0 Δ_flux ≥ log(m_f/t_i)`, not the withdrawn factor-7 `log(7/t_i)` (the latter is valid only when `m_f=3` is separately verified, e.g. cubic `1^3` slice); (iii) `δ=e^c−1>c`, not `δ<c`; (iv) `1/4096` vs `1/4097`: `2c=1/4096>1/4097` by `1/16781312`, and same-box `ψ≤2c` does not reach `1/4097` without the 15× dilation.

---

## 1. Consumer-ready theorem statements and exact constants

### 1.1 C02 finite-box trace dictionary (`PROVED`)

Let spatial torus `T_s`, time extent `T>=3`, lattice spacing `a_N=1/N`, normalized positive Wilson transfer operator `R_{N,T}=T_s/||T_s||` with simple Perron eigenvalue `1=r_0>=r_1>=...>=0`, and physical excitation energies `E_j^{(N,T)} := -N log r_j >= 0`. Put
\[
\theta_T:=\sum_{j\ge1} r_j^T,\quad
X_{(2T)^3}(T;\beta_N):=\log \operatorname{Tr}R_{N,T}^T=\log(1+\theta_T),\quad
c:=\frac1{8192},\quad \delta:=e^c-1.
\]
Then (exact finite algebra; report Lemma 1.1, re-certified here):
\[
X\le c \iff \theta_T\le \delta \iff \|R_{N,T}^T-P_{\rm vac}\|_1\le\delta,
\qquad \log(1+\delta)=c.
\]
Numerical constants: `c=1.220703125e−4`, `δ=1.2207776338377108e−4`, `a_*:=log(1/δ)=9.0108523115021573…`, `δ−c=7.4508…e−9`. Note `δ>c`; never replace `δ` by `c` in exact thresholds. `log(k/δ)` (`k=1..7`) is certified in `checks.log` (e.g. `log(3/δ)=10.1094646002`, `log(7/6)=0.154`, `log(7/δ)=10.9567624606`).

### 1.2 Exact equivalence of the three C02 formulations (`PROVED` / `PROVED-CONDITIONAL`)

Define moving-box `(B_tun)` at threshold `c` and pinned-box `PinnedB(s)` along `T_N=⌈Ns⌉` as in earlier working reports/report:
\[
(\mathrm B_{\rm tun})\ \exists t_0>0\,\exists N_0\,\forall N\ge N_0\,\exists T_0\in[3,Nt_0]: X_{(2T_0)^3}(T_0;\beta_N)\le c,
\]
\[
\mathrm{PinnedB}(s)\ \exists N_0\,\forall N\ge N_0: X_{(2\lceil Ns\rceil)^3}(\lceil Ns\rceil;\beta_N)\le c .
\]
Then:
1. **(Pinned equivalence; `PROVED`, quoting v4 Thm 13(a) as formalized in report `PinnedBox.lean`)** `(B_tun) ⇔ ∃s>0 PinnedB(s)`; the forward step actually yields the strict margin `PinnedBound(s', u_0^8/64)` at `s'=16t_0`, `u_0=32/63`, `u_0^8/64 < c` (`2^47<63^8`, exact).
2. **(Continuum strict form; `PROVED-CONDITIONAL` on `(P)`)** Under `(P)` at all `s>0` (existence and ordered/trace convergence of the renormalized finite-volume Hamiltonian, `OPEN` for actual Wilson),
\[
(\mathrm B_{\rm tun})\iff \exists s>0:\ X_{\rm cont}(s)<\frac1{8192}
\iff \exists s>0:\ z(s)+\varphi(s)<\delta,
\]
with `X_cont(s)=log(1+z(s)+φ(s))`, `z` neutral and `φ` seven-flux excited traces. This is the Lean report theorem `bTun_iff_Xcont_lt` / `bTun_iff_sectors_lt` (statement-level `PROVED` in Lean source; Mathlib replay `OPEN` per report D12-D13).
3. **(Sharp borderline counterexample; `COUNTEREXAMPLE`, abstract pointwise-convergence class)** The non-strict form `∃s X_cont(s)<=c` is **not** equivalent to `(B_tun)` under pointwise convergence alone. Take `C` with neutral energies
   `E_{0,j}(s)=(a_*+(j+1)log 3)/s` (`j≥0`, weights `3^{-(j+1)}`, sum `1/2`) and flux energies in each of the 7 sectors
   `E_{e,j}(s)=(a_*+log 28+j log 2)/s` (`j≥0`, weights `1/(28·2^j)`, each sector sum `1/14`). Then all terms are positive and summable for every `s>0`, and
   \[
   z(s)+\varphi(s)=\delta\Big(\frac12+7\cdot\frac1{14}\Big)=\delta
   \quad\Longrightarrow\quad X_{\rm cont}(s)=\log(1+\delta)=c\ \text{for all }s>0.
   \]
   Set `X_N(s):=c+1/N` for all `N,s>0`; then `X_N(s)→X_cont(s)` pointwise for every `s`, yet `X_N(s)>c` for every `N,s`, so `(B_tun)` fails. Thus the consumer must require strict `<` or a certified strict margin; equality at `1/8192` is a genuine boundary case (also noted as undecided in report `PrincipalLimit.lean`). Whether a PSTS sequence (not just arbitrary spectra) realizes this counterexample is left `OPEN`; no claim is made about actual Wilson.

### 1.3 Downstream gap / flux / twist consequences of one-box trace (`PROVED` finite-box algebra; `PROVED-CONDITIONAL` on `E` for FVC)

If `X_N(s)<=c` (`θ<=δ`) on a box with transfer eigenvalues `r_j=e^{-E_j/N}`, then:
- every excitation obeys `E_j>=s^{-1}log(j/δ)`; in particular `E_1>=a_*/s=9.0108523…/s`, every nonzero electric-flux bottom `E_{e,0}>=a_*/s`, and `ν_s(E)<=δ e^{sE}` (`j>=1` counting);
- all centre-twist ratios (SU(2): `r_k=1-2 φ_k/(1+θ)`, `φ_k` the odd-sector trace) satisfy
  \[
  r_k\ \ge\ \frac{1-\delta}{1+\delta}=r_{\min}=0.9997558742755549\ldots
  \]
  (certified), and nontrivial flux is bounded by `φ<=δ`;
- from report/FVC, the sharp per-torus `E`-boundary constants are `t_i=f^{-1}(2/(137w_i))` with `w=(8,4,2,1)`, `f(t)=2log(1+t)−log(1+t²)`; certified brackets:
  `t_0=0.0009132425171…`, `t_1=0.001828157642…`, `t_2=0.003663036489…`, `t_3=0.007353207196…`;
  `log(1/t_i)=6.99850909, 6.30444657, 5.60946283, 4.91261871`.
- **Flux-gap erratum:** the consequence of `φ_i<=t_i` is `ℓ_0 Δ_flux >= log(m_f/t_i)` where `m_f` is the total multiplicity of the lowest nonzero-flux level; the universal symmetry-free bound is `log(1/t_i)`. `log(7/t_i)` requires `m_f=3` (valid on the cubic `1^3` slice only if cubic symmetry plus verified ordering are supplied; report). Consumers must not use the factor-7 form unconditionally.
- **Same-box `(M°)` failure and dilation rescue:** `X_T<=c` gives only `ψ_T=2X_T−X_{2T}<=2c=1/4096`, which is strictly weaker than `1/4097`. Sharp rank-2 equal-state example (`PROVED`): `θ_1=δ` ⇒ `ψ_1=2log(1+δ)−log(1+δ²/2)=2.4413317351e−4 > 1/4097=2.4408103490e−4` and `<1/4096`. After 15× time dilation (`T_1=15T_0`), v4 Thm 13(a) gives `X(T_1)<9.7138354535e−5<c` and `ψ(T_1)<1.9427670907e−4<1/4097`; exact integers certify `k=15` is minimal (`k=14` fails both).

### 1.4 MAC(2) consumer bridge to Smith `E` (`PROVED` for all PSTS; `QUOTE`/`PROVED-CONDITIONAL` for Wilson tuning)

For every PSTS and `S>=3`, with `x=X_{(2S)^3}(S)`,
\[
D(2S):=\sum_{i=0}^3 2^{3-i}b_i(2S)\le \Phi(x):=2\sum_{i=0}^3 2^{3-i}\log\Big(1+\big(e^{2^{3+i}x}-1\big)^2\Big)
\]
(`QUOTE`/report MAC_TRANSFER for the proof; `e`-only arithmetic re-certified here). At `x=c=1/8192`, `Φ(c)=2.3014909716850124e−4 < 2/137=1.4598540146e−2`, margin `63.43079×`; `Φ(x)<=2/137` for all `x<=x_crit=9.54427902658962e−4=7.81867…c`. Therefore:
- along the tuning, `(B_tun)` (or pinned `PinnedB`) at threshold `c` gives `D(2T)<=Φ(c)<2/137` at the same box for all large `N`, hence Smith `E` subject only to the standard admissibility/tuning-match quantifiers (`PROVED-CONDITIONAL` on Wilson PSTS property v4 Prop. 29 as quoted in report); the C02 target is `7.82×` stronger than needed for this arrow;
- the valid direction is `(B_tun) ⇒ E`; the converse is false in the RP scalar class (§3), so no consumer may upgrade it to an equivalence;
- E then yields all-sector gaps, clustering, twist/thermal bounds on dyadic boxes, and (via Smith/Balaban/OPE) contributes to the existence branch; it does not supply the independent OPE `(I1)/(I2)` or UV-stability roots.

### 1.5 Lean consumer statements (audited against `lean/YM/report/PrincipalLimit.lean`, `PinnedBox.lean`)

`report.PrincipalLimit` defines `Xcont C s = log(1+contZ C s+contPhi C s)`, `PrincipalConvergence`, and proves (source-level, no `sorry`) `Xcont_le_8192_iff`, `fixedBox_limit_le`, `fixedBox_eventually_lt`, `fixedBox_pinned_iff_strict`, `bTun_iff_Xcont_lt`, `bTun_iff_sectors_lt`, `neutralE_ge_of_Xcont_le`, `fluxE_ge_of_Xcont_le`. `report.PinnedBox` proves `bTun_iff_pinned` with `s=16t_0`, `u^8/64<c` (`u_pow_eight_div_lt`). Statement fidelity conclusions:
- keep strict `<` in `bTun_iff_Xcont_lt`; do **not** replace by `<=` (Counterexample §1.2(3));
- `fixedBox_pinned_iff_strict` leaves equality undecided, consistent with our result;
- no axiom/sorry claim changed here; Mathlib replay of D8-D13 remains `OPEN` per report.

---

## 2. Exact counterexamples/separation proofs

### 2.1 Single-time trace cannot feed UV/OPE (`COUNTEREXAMPLE`, exact positive-kernel class; `PROVED` algebra)

Fix integer `T_0>=2`. For any `M>=1` define `r:=(δ/M)^{1/T_0}` and the `(M+1)`-dimensional strictly positive symmetric stochastic kernel
\[
T_M=\frac{1-r}{M+1}\mathbf 1\mathbf 1^{\mathsf T}+r I_{M+1}.
\]
It has simple Perron eigenvalue `1`, excited eigenvalue `r` with multiplicity `M`, is positivity improving and reflection-positive. At time `T_0`, `θ_{T_0}=M r^{T_0}=δ`, so `X_{T_0}=c` exactly. For any fixed integer `0<T<T_0`,
\[
\theta_T=M r^T=\delta^{T/T_0}M^{1-T/T_0}\xrightarrow[M\to\infty]{}\infty,
\qquad X_T\to\infty,
\]
while at `T>T_0` `θ_T→0`; and `ψ_{T_0}=2c−log(1+δ²/M)→2c=1/4096`. Certified instance `T_0=2, M=10^{12}`: `θ_1>11048`; table for `M=2,10,100` also in `checks.log`. **Consequence:** any consumer needing shorter-time thermal trace `(Th)`, Weyl density `(I2)`, or OPE weighted floor `(I1)` must add a separate uniform shorter-time/gap hypothesis; a C02 single-time bound cannot supply it. (This is an abstract positive transfer class, not pure 4D Wilson.)

### 2.2 Free massive scalar at `r=10`: certified separation of `E`-type defect and C02 trace (`PROVED` formulas + certified bounds; `COUNTEREXAMPLE` to positivity-only converse)

For the 4D free scalar of physical mass `μ` on the principal box scale `s`, with `r=μs`:
\[
X_{\rm cont}(r)=\sum_{n\in\mathbb Z^3}-\log\!\big(1-e^{-\sqrt{r^2+\pi^2|n|^2}}\big),\qquad
\log Z_{\rm fin}(S,r)=\frac{S^2r^2}{4\pi^2}\sum_{\ell\in\mathbb Z^4\setminus\{0\}}\frac{K_2(Sr|\ell|)}{|\ell|^2},
\]
\[
D_\infty(r)=16\log Z_{\rm fin}(1,r)-\log Z_{\rm fin}(2,r)
\]
(report (2.2),(2.5)). At `r=10`, using only the `n=0` and six `|n|^2=1` modes (positive terms) and `−log(1−q)>=q`,
\[
X_{\rm cont}(10)\ge e^{-10}+6e^{-\sqrt{100+\pi^2}} > 2.1364131332e-4 > c=1.220703125e-4.
\]
For `D_\infty(10)`, the elementary bound `K_2(z)=∫_0^∞ e^{-z cosh t} cosh(2t)dt <= sqrt(π/(2z)) e^{-z+2/z}` (`cosh t−1>=t²/2`, `cosh2t<=e^{2t}`) and exact 4D lattice shell counts for `|ℓ|^2<=30` plus geometric tail (`|ℓ|>=5`) give
\[
\log Z_{\rm fin}(1,10)<4.5405629177e-4,\qquad D_\infty(10)\le16\log Z_{\rm fin}(1,10)<7.2649006684e-3<\frac2{137}=1.4598540146e-2.
\]
Since `Z_{\rm fin}(2,10)>1`, the subtraction only lowers `D`. The free scalar has positive gap `μ=10/s` and satisfies RP/GD/IRB; thus an `E`-type defect snapshot can pass while `X_cont>c` fails. **Consequence:** `(B_tun) ⇒ E` is one-way only; no `E ⇒ (B_tun)` edge may be used. Not pure SU(2) Wilson.

---

## 3. Public dependency DAG / absence of circularity

| Node | Statement | Input from C02 | Status | Missing / guarding lemma |
|---|---|---|---|---|
| `N0` | C02 strict target: `∃s>0 ∀large N: X_N(s)<c` (pinned form) | - (target) | `OPEN` | actual Wilson finite-box crossover; must be strict/margin |
| `N1` | `(P)`/`(CTL)_s`: renormalized finite-volume Hamiltonian + convergence | finite-box traces | `OPEN` | continuum construction (mass-gap route side); only conditional bridge |
| `N2` | `(B_tun) ⇔ PinnedB(s)` | `N0` | `PROVED` (v4 Thm 13(a), report) | uses `s=16t0`, `u^8/64<c` |
| `N3` | `(B_tun) ⇒ D(2T)<=Φ(c)<2/137` (MAC(2)) | `N2` | `PROVED` for all PSTS | Wilson PSTS property `QUOTE` v4 Prop. 29 |
| `N4` | `E`: `D_N(h;ℓ0)<=2/137 ∀N>=K` | `N3` + tuning match | `PROVED-CONDITIONAL` | tuning/admissibility match; `(P)` not needed for this arrow |
| `N5` | `E ⇒` dyadic gaps, thermal/clustering, twist/loop bounds | `N4` | `PROVED-CONDITIONAL` | Smith chain (`QUOTE` inputs); `FVC` constants verified |
| `N6` | Existence/UV: Balaban/Smith RG + `(I1),(I2)` + OS/Wightman | `N5` only through gap/thermal; **not** direct | `OPEN` | independent existence/crossover roots; `E` does not imply `(I1)/(I2)` |
| `N7` | mass-gap routeI: `(H2)_diag`, `BP_loc`, `M2`, `(W)`, fibre margin | none | `OPEN` | independent mass-gap routeI; no C02→mass-gap routeI arrow |
| `N8` | Lean an earlier working report nodes (`Xcont_le_8192_iff`, `bTun_iff_Xcont_lt`, `bTun_iff_pinned`, `fixedBox_pinned_iff_strict`) | `N0` strict | source `PROVED`; Mathlib replay `OPEN` | keep `<`; no `<=` replacement |
| `N9` | Public/dossier claims and threshold table | this report | audit | patch strictness, FVC factor-7, `δ>c`, 1/4096 vs 1/4097 |

**Circularity audit.**
1. The C02 target `N0` is a standalone finite-cutoff statement; it does not assume `E`, confinement, mass gap, Wightman/OS, or `(P)`. `(P)` appears only in the conditional `N0 ↔ ∃s X_cont(s)<c` restatement.
2. The only proof route from `N0` to existence runs `N0 (strict) → N2 → N3 MAC(2) → N4 E → N5`; no reverse edge `E→N0` is used. §2.2 gives an RP counterexample to that reverse edge; report C-01/C-02 already downgraded the old equivalence.
3. OPE `(I1)/(I2)` and UV-stability roots are independent inputs in the existence branch; §2.1 shows a single-time trace bound cannot generate shorter-time/UV-density control. OPE/UV consumer chain must keep them explicit.
4. mass-gap routeI `(H2)`/`BP_loc`/`M2` is logically independent of C02; no arrow is asserted.
5. No toy/adjacent-dimension result (1³ slice, 4D Z2, 2+1D Z2, 2D heat kernel, free scalar, product PSTS) is promoted to an actual 4D SU(2) Wilson theorem. Every actual-Wilson node is `OPEN` except the stated conditional transfers.

---

## 4. Errata / inherited constants checked

- **Strictness:** non-strict `X_cont<=1/8192` is not a valid consumer input without a strict margin; use `<` (Lean `bTun_iff_Xcont_lt`) or `PinnedBound(s, c-ε)`. Equality example in §1.2(3).
- **`δ>c`:** `δ=e^c−1=1.2207776338377108e−4`, `c=1.220703125e−4`, `δ−c=7.4508…e−9`; `a_*=log(1/δ)=9.0108523115021573…` (50-digit value `…1573060907973896759…`).
- **Dilation constants:** `u_0=32/63`; `u_0^{15/2}/64=9.7138354535041669e−5<c`; `u_0^{15/2}/32=1.9427670907008334e−4<1/4097`; `u_0^8/64<c` (`2^47<63^8`); exact minimal integer dilation `15` (`2^89<63^15` and `4097·2^70<63^15`, while `k=14` fails: `2^84>63^14`, `4097·2^30>63^7`).
- **MAC(2):** `Φ(c)=2.3014909716850124e−4`, margin `63.4307947569`; root `x_crit=9.54427902658962e−4=7.8186733786c`.
- **Purity:** `M_∞=1−e^{−2c}=2.4411082510278348e−4<1/4096=2.44140625e−4`, `>1/4097=2.4408103490e−4`, `<1/450`; `G(1/450)=6.8001688282266786`, `G(1/69)=4.9126008156069236`, `G(1/4096)=9.0106691619386758 < a_* < G(1/4097)=9.0109133323781272`. Rank-2 same-box `ψ_1=2.4413317351e−4` (`X_1=c` but `>1/4097`).
- **v4 `x*`:** `x*=3.4864464384070786e−5<c`, `2x*=6.9728928768e−5<1/4097` (exact structural checks `2x−3x²−1/4097=4093/274945015808>0` in report corpus; interval verified here).
- **FVC factor-7:** correct flux consequence is `log(m_f/t_i)`; `log(7/t_i)` only conditional on `m_f=3`; universal `log(1/t_i)`. `FVC_THEOREM` printed `log(7/t_i)` retains the flag from earlier working reports; consumers must use the multiplicity form.
- **Threshold comparison:** `G(1/4097)>a_*` by `6.10208e−5`, so `1/4097` is slightly stronger than `X<=1/8192` at the same time, but the `15×` dilation gives `ψ<1/4097` with margin. `G(1/450)` and `G(1/69)` are much weaker than `a_*` (ratios `0.755` and `0.545`), so external `1/450`/`1/69` purity criteria are automatically satisfied under `X<=c` but carry no stronger gap input.
- **`x_crit` vs campaign target:** `x_crit=7.82c`; `(B_tun)` at `1/8192` is stronger than the MAC(2) sufficient threshold. Proving either is `OPEN`.

---

## 5. Reproducibility

- `python3 checks.py > checks.log` in `the working archive`: pure stdlib (`fractions.Fraction`, `math.isqrt`), no file reads; outward-rounded rational intervals on a fixed `10^-40` grid; **43 PASS / 0 FAIL** (exit 0).
- Sections in `checks.py`: constants (`δ,a_*,r_min,log(k/δ)`); purity thresholds and `M_∞`; MAC(2) `Φ(c)`, margin, bisection bracket `x_crit`; v4 `x*`; same-box rank-2 `ψ` failure; exact integer dilation certificates; free-scalar `r=10` certified lower bound `X_cont(10)>c` and upper bound `D_inf(10)<2/137`; rank-`M` short-time blowup family; FVC `t_i, log(1/t_i)` brackets.
- No shared files or `the public repository` touched; public candidate via `the release process/submit_public.py --wave report --slot report` for integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.

**Credit lines (internal):** report `FVC_THEOREM`, report `MAC_TRANSFER`, report `ONEBOX_TRACE_ATTACK`, report `FIXEDBOX_ASYMPTOTICS`, report/05 `PRINCIPAL_BOX_ATTACK`/`RENORMALIZED_SPECTRUM`, report `BTUN_SPECTRAL`, report `RP_CROSSOVER`, earlier working reports/earlier working reports/earlier working reports/report, report Lean (`PrincipalLimit.lean`, `PinnedBox.lean`), report audit. External comparators only as in report: Smith Zenodo 24094979 (CC-BY-4.0), v4 Preprints `202611.1282.v4`, One Cube Hexagon `2610.00341v7` (CC-BY-4.0), an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Grover arXiv:2611.07400 / an external public claim Haldane lineage, Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0); no external result supplies a 4D weak-coupling trace bound.

**Exact labels:** `PROVED` - constant ledger, dilation integer certificates, rank-2/rank-M counterexample algebra, MAC(2)/purity identities, certified free-scalar bounds at `r=10`; `COUNTEREXAMPLE` - non-strict equality convergence model (abstract class), same-box `X→(M°)` failure, single-time trace short-time blowup, free scalar `D` passes / `X` fails; `PROVED-CONDITIONAL` - `(P)` continuum restatement and `(B_tun)→E→gap` consumer arrows; `OPEN` - actual 4D SU(2) Wilson `(B_tun)`, `(P)`, `E`, OPE/UV roots, mass-gap routeI, Lean Mathlib replay D8-D13.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
