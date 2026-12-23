# report (C08 Campaign Chief) - Constructive RG, `(CF)_SN`, spin-network positivity, and terminal landing

**Slot:** report (Campaign Chief C08) · **Wave:** report · **Date:** 2026-12-23
**Labels strict:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson theorem is proved; `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, spin-network global sign, and Clay remain `OPEN`.

---

## 0. Verdict at a glance

1. **Main new theorem (`PROVED`, exact analysis + certified arithmetic): sharp terminal-landing trace/purity multiplicity envelope.** For any positive transfer spectrum normalized to top eigenvalue 1 with time-`T` excited weights `a_i=r_i^T∈(0,1]`, putting `s=Σ_{i≥2}a_i`, `q=Σ_{i≥2}a_i^2`, `X=log(1+s)`, `ψ=2log(1+s)−log(1+q)`:
   ```
   g(X) ≤ ψ ≤ h_m(X),   g(x)=2x−log(1+(e^x−1)^2),   h_m(x)=2x−log(1+(e^x−1)^2/m),
   ```
   where `m` is the number of excited eigenvalues (finite; `h_∞(x)=2x`). Both bounds are **sharp**: `g` is attained exactly at rank 2 (`m=1`), `h_m` at `m` equal weights `a_i=(e^x−1)/m`. This settles the rank/multiplicity hypothesis of report item `(CB1)`: `X_T≤1/8192` can **never** imply `ψ_T≤1/4097` for any finite `m` (even `m=1` gives `ψ=g(1/8192)=2.44125722019798×10^{-4}>1/4097=2.44081034903588×10^{-4}`, exact rational margin `201277441/4504149265747968=4.46871×10^{-8}`). Exact corrected thresholds: `X≤1/8192 ⇒ ψ<1/4096` (sharp as `m→∞`); `X≤1/8194 ⇒ ψ≤1/4097` for all `m`; `ψ≤1/4097 ⇒ X≤x_*`, where `x_*=1.2204796621382701×10^{-4}<1/8192` is the unique root of `g(x_*)=1/4097`; and for `x∈(1/8194,x_*]`, a spectrum of effective multiplicity `m` satisfies `ψ≤1/4097` iff `m≤m_*(x):=(e^x−1)^2/(e^{2x−1/4097}−1)` (at `x=x_*`, `m_*=1`; at `x=1/8192`, `m_*=0.25009<1`). See §1. `checks.py` §A: **all exact/80-digit checks PASS**.
2. **C08 constructive-RG bridge standardized (`PROVED-CONDITIONAL` on standard Kotecký-Preiss/Mayer, actual Wilson `OPEN`).** The single target is fixed-reference `(UCA*_RT)`: fixed reference `A_ref` (not terminal density), one compatible translation-invariant polymer family, `θ_*≤a/4`, quantifier order `∃(a,θ_*,m_*,K,ℓ_0,A_ref) → n_0≥n_0^crit → ∀N≥K`, norm `sup_N sup_x Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*`. Exact chain:
   ```
   (REF)_KP(a,θ_0;A_ref) + (CF)_SN(a,θ_W;A_ref),  θ_0+θ_W≤a/4
      ⇒ (UCA*_RT) ⇒ E ⇒ (B_*) ⇒ Smith gap/trace
   ```
   with `(CF)_SN` the absolute-value KP norm of connected spin-network cumulants including signed recoupling amplitudes `W_Λ(m)` (NOT `∏_e N_e`), reference-smallness `(REF)_KP` and the `θ_0+θ_W` budget load-bearing. `(UPT)⇒(R0)⇒E`, `(UPT)⇒(UCA*)`; abstract separations `(CB0)/(CB1)⇏(R0)`, `(UCA*)⇏(UPT)`, `E⇏(UCA*)` (`COUNTEREXAMPLE` tower `Z_{N,n}=(1+N)^{n^4}`), literal `(UCA)` false (`COUNTEREXAMPLE`). **Wrapping-constant theorem (`PROVED`):** for `|ε_n|≤C n^4 e^{−c a n}`, `|16ε_{n_0}−ε_{2n_0}|≤16(1+e^{−c a n_0})C n_0^4 e^{−c a n_0}≤32C n_0^4 e^{−c a n_0}`; the published `17C` is valid iff `e^{−c a n_0}≤1/16`, and `32` is sharp as `c a n_0↓0`.
3. **Spin-network global sign remains `OPEN`; new certified searches shrink the frontier.** Exact ledger: `S_8` all-spin formula `Amp=(min(m_1,m_2)+1)/((m_1+1)^4(m_2+1)^4)>0` (`1/128,1/648,1/2187`) `PROVED`; 6j sign-indefinite (`−1/3,−1/2` etc.) `PROVED`; local link tensor positive in spin-channel basis `P_0⊗P_0+(1/3)P_1⊗P_1` and has `(+1/3,+1/3,−1/6,−1/6)` in `δ/ε` pairing basis; abstract non-lattice 4-plaquette support `Amp=−1/8` (`COUNTEREXAMPLE`, non-embeddable). report scans: all `1824` odd-degree `2^4` supports of weight 9/10 have nonnegative order-`F+1` first mixed-spin coefficient (no negative); one-plaquette extension cohorts give `3840` weight-11 and `4032` weight-12 supports, with **no tetrahedral 4-trivalent-link block graph** (no negative 6j geometry) in either cohort; a partial exact scan of `1200` odd supports in these cohorts found no negative first coefficient (timed out at 1200; not exhaustive). No lattice-embeddable negative activity found; global sign `I(A)≥0` remains `OPEN`. See §3.
4. **Terminal landing `(CB0)/(CB1)` audit (`PROVED` algebra; actual Wilson `OPEN`).** Exact block-spin propagation makes `(CB0)`'s inequality part equivalent to fine one-box `(B°)`; extra content is strong-coupling class membership of the exact non-Wilson coarse action. Bare Wilson reference fails at order `β^8` (`a_2^exact/a_2^Wilson=8/27`, mismatch `19β^8/884736`) and at `β^10` on bent two-plaquette loops (`6r_1^10=3β^10/524288`). Rank-2 counterexample `X=1/8192, ψ=2.4412572202×10^{-4}>1/4097` refutes any `X≡ψ` conversion; corrected `(CB1)` budgets below (§4).
5. **Campaign dossier & thread ledger written** at `campaigns/report/C08/DOSSIER.md`; C08 slots report..136 (P1-P4, E1-E4, X1-X3, B1-B2, F1-F2, S1) had no agent reports landed at this snapshot; claim/errata ledger and consumer bridges are recorded there and in §5.
6. **Exact checks:** `python3 code/checks.py` → **43 PASS / 0 FAIL** (`logs/checks.log`; pure stdlib, deterministic, no file reads). Additional report scan logs: `logs/inspect_w9.log`, `code/super12.py` output, `scan_w1112` (partial, timed out at 1200). Public submission filed via `submit_public.py --wave report --slot report`.

---

## 1. Main theorem: sharp trace/purity multiplicity envelope and `(CB1)` repair (`PROVED`)

### 1.1 Statement

Let a positive trace-class transfer operator have simple top eigenvalue `λ_1>0` and normalized eigenvalues `1=r_1≥r_2≥…≥0`. For integer `T≥1` set `a_i:=r_i^T∈[0,1]`, `s:=Σ_{i≥2}a_i<∞`, `q:=Σ_{i≥2}a_i²`, and define `X:=log(1+s)` and `ψ:=2log(1+s)−log(1+q)` (the exact report/111 spectral representation of `X_T` and `ψ_T`). Let `m:=#{i≥2:a_i>0}` (finite, or `∞`).

> **Theorem 1 (sharp envelope, `PROVED`).**
> (a) `0≤q≤s²` (equality iff at most one excited eigenvalue), and by Cauchy-Schwarz `q≥s²/m` for finite `m`. Hence
> ```
> g(X) ≤ ψ ≤ h_m(X),
> g(x):=2x−log(1+(e^x−1)²),  h_m(x):=2x−log(1+(e^x−1)²/m),
> ```
> with the convention `h_∞(x)=2x`.
> (b) Both bounds are attained at every `x∈(0,log 2)` (small-`x` regime): rank 2 (`m=1`, single excited `a_1=e^x−1`) attains `g(x)`; `m` excited eigenvalues each `a_i=(e^x−1)/m≤1` attain `h_m(x)`; sending `m→∞` approaches `2x`.
> (c) `g` has derivative `g'(x)=2(2−e^x)/(1+(e^x−1)²)>0` for `x<log 2`; `g(x)<x*` etc. Let `x_*∈(1/8194,1/8192)` be the unique root of `g(x_*)=1/4097` (numerically `x_*=1.2204796621382701×10^{-4}`). Then:
> - `ψ≤1/4097 ⇒ X≤x_*` (all `m`);
> - `X≤1/8194 ⇒ ψ≤1/4097` (all `m`, since `ψ≤2X≤1/4097`);
> - for `X=x∈(1/8194,x_*]` and finite multiplicity `m`, `ψ≤1/4097` holds iff `m≤m_*(x):=(e^x−1)²/(e^{2x−1/4097}−1)`; `m_*(x_*)=1`, and `m_*(x)↓1` as `x↑x_*`;
> - at `X=1/8192`: `ψ≥g(1/8192)=2.44125722019798×10^{-4}>1/4097=2.44081034903588×10^{-4}` for **every** spectrum including rank 2, so `X≤1/8192` never implies `ψ≤1/4097`; the sharp universal implication is `X≤1/8192 ⇒ ψ<1/4096=2.44140625×10^{-4}` (sharp only in the infinite-multiplicity limit `h_m→2x`).
> - exact rational certificates: `2x−x²/(1−x/2)²−1/4097 = 201277441/4504149265747968 = 4.468711606×10^{-8}>0` at `x=1/8192` (using `e^x−1≤x/(1−x/2)`), `2(1/8194)=1/4097`, `1/8192−1/8194=1/33562624`, `2/8192−1/4097=1/16781312`.

> **Proof.** `q≤(Σa_i)²=s²` since `a_i≥0`; `m q≥(Σa_i)²=s²` by Cauchy-Schwarz. Taking `−log(1+q)` reverses inequalities and adding `2log(1+s)=2x` yields (a). Sharpness: with `s=e^x−1` and `a_i=s/m`, `q=s²/m`; for `x<log 2`, `s<1`, so `a_i≤1` for all `m≥1` and eigenvalues `r_i=a_i^{1/T}∈(0,1]` exist. The derivative identity is `g'(x)=2−2e^x(e^x−1)/(1+(e^x−1)²)=2(2−e^x)/(1+(e^x−1)²)`, positive for `e^x<2`. Monotonicity and evaluation give the unique root bracket; `g(1/8194)=2.44066139198012×10^{-4}<1/4097` and `g(1/8192)>1/4097` (`A7,A3`). For `x∈(1/8194,x_*)`, `h_m(x)≤1/4097 ⇔ 1+s²/m≥e^{2x−1/4097} ⇔ m≤s²/(e^{2x−1/4097}−1)=m_*(x)`. The rational lower bound at `x=1/8192` uses `s²≤x²/(1−x/2)²` from `e^x−1=x+x²/2+…≤x/(1−x/2)`. ∎

### 1.2 Consequence for `(CB1)` terminal-landing budgets (`PROVED-CONDITIONAL` consumer restatement)

A `(CB1)` telescope propagates a terminal coarse box datum to the fine pinned box through free-energy comparison errors `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*`. There are two inequivalent targets `(B°)` (`X≤1/8192`) and `(M°)` (`ψ≤1/4097`). By Theorem 1:

- **X-route:** if one controls `|X_fine−X_coarse|≤ε_X` and `X_coarse≤1/8192−ε_X` (so `X_fine≤1/8192`), one gets only `ψ_fine<1/4096`, NOT `1/4097`. To guarantee `(M°)` via the universal `ψ≤2X`, the terminal/error budget must be tightened to `X_fine≤1/8194` (exact slack from `1/8192`: `1/33562624=2.9795×10^{-8}`), or use the sharp rank bound `X_fine≤x_*` plus `m≤m_*(X_fine)`.
- **ψ-route:** if the telescope propagates `ψ` directly (`|ψ_fine−ψ_coarse|≤ε_ψ`), sufficient conditions are either `ψ_coarse≤1/4097−ε_ψ` (no X-to-ψ conversion needed), or `X_coarse≤x` with finite effective multiplicity `m` and `h_m(x+ε_X)+ε_ψ≤1/4097`. In particular at `x=x_*` only rank 2 (`m=1`) is admissible; at `x=1/8194` any finite/infinite multiplicity is admissible.
- **Rank-2 counterexample (`COUNTEREXAMPLE`, exact):** transfer spectrum `(1,r)` with `r=e^{1/8192}−1` gives `X=1/8192`, `ψ=g(1/8192)=2.4412572201979827×10^{-4}>1/4097`; this refutes any unqualified `(B°)⇒(M°)` statement (`report-L`/report item). Conversely `ψ≤1/4097⇒X≤x_*` remains valid (report/106).
- **Datum separation:** `(B°)` and `(M°)` are independent one-box data; `(M°)` is strictly stronger. Under exact block-spin propagation (`X_fine=X_coarse`, `ψ_fine=ψ_coarse`) this theorem gives the exact conversion/rank hypothesis to be added to `(CB1)`; actual 4D Wilson `(CB0)/(CB1)` values remain `OPEN`.

---

## 2. Constructive-RG bridge: standardized specifications and theorem chain

### 2.1 Final common specification (reconciles report/104/105/106/107/109/111)

- **Data (quoted Smith/report):** `G=SU(2)`, fundamental rep, odd `L≥13`, `h≥h_F`, `a_N=L^{-N}`, exact-shooting `β_N(h)`, admissible `ℓ_0∈2M_Bℕ`, `a_*=L^{m_*}`, `n_0=ℓ_0/a_*∈2M_Bℕ`, `K≥m_*`, exact block pushforward `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0):=16logZ_{n_0}−logZ_{2n_0}`; seed `E`: `∃ℓ_0∈2M_Bℕ ∃K ∀N≥K: D_N(h;ℓ_0)≤2/137`.
- **`(UCA*_RT)` (single target):** there exist `a>0`, `θ_*∈(0,a/4]`, `m_*≥0`, `K≥m_*`, admissible `ℓ_0` with `n_0≥n_0^crit(a,θ_*)`, a fixed translation-invariant reference `A_ref` independent of `N` (never `ρ_*^{(N)}`), a torus polymer convention, and one compatible translation-invariant polymer activity family `w_*^{(N)}(P)` on finite connected `P⊂Z^4` such that for all `N≥K`: (i) the finite-volume expansion on both `n_0` and `2n_0` tori equals `ρ_*^{(N)}/ρ_ref`; (ii) `sup_{N≥K} sup_x Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*`. Quantifier order has `n_0≥n_0^crit` inside the existential.
- **`(CF)_SN` + `(REF)_KP`:** `e^{-V_0}` reference activity with `e^a||e^{-V_0}−1||_∞≤θ_0`; connected Ursell/Mayer spin-network activities `w^{c,(N)}(P)` of `e^{-W^{(N)}}` relative to `ν_0^{⊗}` with norm `||w^{c,(N)}||_{KP,a}:=sup_x Σ_{P∋x}(Σ_{basis α}|w^{c,(N)}_α(P)|)e^{a|P|}≤θ_W`; budget `θ_0+θ_W≤θ_*≤a/4`. Total activity `w_0+w^{c,(N)}` has KP norm `≤θ_0+θ_W` by the triangle inequality.
- **Chain (`PROVED-CONDITIONAL` on standard KP/Mayer):** `(REF)_KP+(CF)_SN ⇒ (UCA*_RT) ⇒ E`. Proof of second arrow: fixed translation-invariant specification gives one bulk free energy `f`; KP wrapping gives `|logZ_n−n^4f|≤C n^4 e^{−c a n}`; `16n_0^4−(2n_0)^4=0` cancels bulk; exact wrapping lemma gives `|D|≤16(1+e^{−can_0})C n_0^4 e^{−can_0}≤32C n_0^4 e^{−can_0}≤2/137`; defect invariance yields `E`. `(UPT)⇒(R0)⇒E`, `(UPT)⇒(UCA*_RT)` (restriction to two tori and transfer of KP smallness).
- **Errata/conflicts resolved:** (i) wrapping factor `17` needs `e^{−can_0}≤1/16`, else `32` is the sharp universal factor; (ii) `θ_*≤a/4` standardized (report's `a/2` tightened); (iii) drop reference-free report `(CF)` (vacuous by choosing `V_0=−logρ_*`); (iv) `(CF)_SN` requires `(REF)_KP` and `θ_0+θ_W` budget; (v) `n_0≥n_0^crit` inside existential; (vi) O4/L10 are not in Smith's existence DAG and do not close `E` alone (they feed `E` only conditionally via pinning with uniform `c_2≤B_L` + v4 `(P)`); (vii) `463` product-rule monomials (not `437`; `≤575≤1024` is only a bound); (viii) 2D SU(2) torus formula `Z_n=Σ_m(a_m/(m+1))^{n²}=(2/β)^{n²}Σ_m I_{m+1}(β)^{n²}` (report `a_m^{n²}` and thresholds withdrawn; report/064/109/110/432 H4 agree).

### 2.2 Exact counterexamples and boundary values (`PROVED`/`COUNTEREXAMPLE`)

- **Literal `(UCA)` false:** `a=1, θ_*=0.1, n_0=2, u=0.01`, activity `u` on `n_0` torus and `0` on `2n_0` satisfies KP separately (`u e^a=0.02718≤0.1`) but `D=16·2^4log(1.01)=2.5472847>2/137=0.01459854`; exact rational bound `256(1/100−1/20000)=1592/625>2/137`. Same activity on both tori gives `D=0`.
- **`E⇏(UCA*)` (`COUNTEREXAMPLE`, abstract positive-partition class):** `Z_{N,n}=(1+N)^{n^4}` has `D_N(S)=16n^4log(1+N)−(2n)^4log(1+N)=0` for all `N,S` (so `E` holds with constant 0), while any fixed reference has `f_ref(n_0)` finite and the KP pressure ceiling `logZ_n≤Σ_P|w(P)|≤n^4θe^{-a}≤n^4/(4e)` forces `log(1+N)≤f_ref(n_0)+1/(4e)` for all `N`, contradiction as `N→∞`. Constant variant `Z_n=(3/2)^{n^4}` violates `log(3/2)=0.405465>1/(4e)=0.0919699`.
- **Bare reference failure at crossover:** at `β_eff=2.2`, `e^β−1=8.025>sup_{a>0}(a/4)e^{-a}=1/(4e)=0.09197`, `u=2I_1/β−1=0.740086`, `20eu=40.235≫1`, `Σ_{m≥1}a_m/a_0=1.610927`; `(REF)_KP` impossible for bare Wilson; reference must be RG-evolved (open).
- **Strong-coupling separation:** proved 4D certificates `β≤0.3626` / conditional `109/300=0.36333` / `β_*=(3−√5)/18=0.0424407` vs crossover `β_eff≈1-2.2`; ratios `2.2/0.3626=11000/1813=6.067`, `2.2/β_*=51.84`. `2.2/0.3626` exact rational check passes.

---

## 3. Spin-network sign/positivity: exact ledger, recursive search, and obstruction

### 3.1 Proved finite facts

- **Exact seam `S_8`:** two torus blocks glued along two seam links: `T_j(V)=d_j^{-4}χ_j(V)^2` (all channel coefficients `+d_j^{-4}`); gluing gives `Amp_{S_8}(j,k)=min(d_j,d_k)/(d_j^4d_k^4)>0` for all spins; values `(1/2,1/2)→1/128`, `(1,1/2)→1/648`, `(1,1)→1/2187`, `(3/2,1/2)→1/2048`, `(2,1/2)→1/5000`. The report `98/6561` erratum is an orientation-bug artifact and is withdrawn (report/220; direct two-vertex proof in report §3.1).
- **Signed recoupling is unavoidable:** exact Racah `{1/2 1/2 1;1 1 1/2}={1/2 1/2 1;1/2 3/2 1}=−1/3`, `{1/2 1/2 0;1/2 1/2 0}=−1/2`, positive control `{1/2 1/2 1;1/2 1/2 1}=1/6`; scan doubled spins `1..4`: `180/363` negative; `0..4`: `272/566`. Loop closure `tr J^q=2,0,−2,0,2,0,−2`. Local link tensor `T=P_0⊗P_0+(1/3)P_1⊗P_1` is positive in spin-channel basis and has pairing-basis coefficients `(+1/3,+1/3,−1/6,−1/6)`: no nonnegative local `δ/ε` pairing/positive-loop gas; positivity is basis-qualified.
- **Abstract non-embeddable counterexample:** report 4-plaquette complex (all plaquette pairs share ≥3 links) has `Amp_{1/2}=−1/8`, `I(A;β)=−β^4/128+O(β^5)<0` (exact + MC); not embeddable in `Z^4` (two distinct lattice plaquettes share ≤1 link for L≥3, ≤2 on `2^4`). Refutes universal positive connected-support gas, NOT lattice-embeddable positivity.
- **Exact embedded-degree-2 theorem:** for oriented embedded degree-2 fundamental surfaces `Amp=2^{V−E}>0` (cube `1/16`, flat block `1/8`, 16 bumped surfaces `1/128`, 4D L=2 sheet `1/16`), and all-degree-2 supports with uniform spin `Amp(k)=(k+1)^{loops−|E|}>0` for all spins.

### 3.2 report certified finite searches (new)

Using the orientation-aware exact evaluator `sn_v3` (report; copied/credited):

1. **Weight 9/10 odd readers on `2^4`:** all `576+1248=1824` odd-degree connected supports in `supports_2_4_k10.json` have zero all-fundamental amplitude (`χ_{1/2}^3` parity at degree-3 links) and **nonnegative** first mixed-spin coefficient `Σ_p Amp(p→spin1)` at order `|A|+1` (exact `Fraction`, no negative; log `scan_odd.py`, 30 s). This makes the report leading-order positivity check exhaustive over the stored weight-9/10 odd cohort.
2. **Weight-11/12 one-plaquette extension cohorts:** from the stored 4888 weight≤10 supports, all supports whose 4 links are already touched yield `3840` weight-11 and `4032` weight-12 supports (one-plaquette extension closure; `super12.py`, exact enumeration). Among them, no support has profile `4×degree-3 + rest degree-2` with a **tetrahedral 4-vertex/6-block block graph** (the minimal spin-network geometry capable of a signed 6j on a lattice support); all `n_3=4` weight-11 profiles have only 2 or 3 blocks (`(1,10),(1,3,7),(1,5,5)`), and no `n_3=4` weight-12 extension occurs.
3. **Partial negative scan:** exact first mixed coefficient scan over these weight-11/12 odd cohorts found `0` negative among the first `1200` odd supports processed before the 600 s process timeout (`scan_w1112.py`; partial, NOT exhaustive). No lattice-embeddable negative activity was found; `I(A;β)≥0` for all lattice-embeddable connected supports remains `OPEN` (missing lemma: all-spin/all-support positivity or a negative lattice support; any negative must involve multi-seam/higher-spin tetrahedral geometry, weight ≥16 heuristic).

### 3.3 Consumer bridge for C07/C16/C17

- C07 (non-KP polymers): positive connected-support gas is nonlocal, lacks FK/FKG/local factorization; even global sign positivity would not yield uniform-in-`L` `(BL)` or transfer flux gap (earlier working reports ceilings); C07 strong-coupling threshold work is complementary, not discharged by C08.
- C16/C17 (existence-side): `(CF)_SN`/`(UCA*)`/`(CB0)/(CB1)` are Wall-I seed-`E` bridges, NOT Smith existence inputs; O4/L10 complex-B/23-pairing chain remains independent and conditional, `c_2^∞=B_L`/history independence open; `(SI+)`/Theorem T+ needed for literal L10; our chain does not assert `(SI+)⇒E`.
- C08 main route remains: prove actual-Wilson `(UCA*_RT)` (or `(CB0)`/`(CB1)` with the corrected rank/X budget of §1/§4) or construct a terminal-class counterexample; neither is supplied by current Balaban/Smith/Lean external inputs.

---

## 4. Terminal landing `(CB0)/(CB1)` audit

- **`(CB0)`:** fixed `L,T_0`, exact coarse box `(2T_0)^3×T_0,(2T_0)^4` in controlled strong-coupling class with `X≤1/8192` (or gap `≥b`); exact block-spin propagation gives fine pinned `(B_tun)`/`E`; `(CB0)_X` inequality part is equivalent to fine one-box `(B°)`; added content is non-Wilson class membership. Actual 4D `OPEN`.
- **`(CB1)`:** reference actions, residuals `W_r`, terminal one-box bound, summed free-energy comparison `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*<1/4097`; by Theorem 1 the terminal datum and error conversion must be expressed in `X` (with `≤1/8194` for universal `ψ≤1/4097` via `ψ≤2X`, or explicit rank `m` and `h_m≤1/4097`), or directly in `ψ`; the naive `X≤1/8192 ⇒ ψ≤1/4097` is false even at rank 2. Actual `OPEN`.
- **Exact one-step non-Wilson terms:** `a_1=2r_1^4+32r_1^8+O(r_1^10)=β^4/128−β^6/768+β^8/1536+O(β^10)`, `a_2=β^8/110592+O(β^10)`; matching `β_eff` gives `β_eff=β^4/64−β^6/384+β^8/768+…`, `a_2^Wilson=β^8/32768`, ratio `8/27`, mismatch `19β^8/884736`; bent two-coarse-plaquette connected residual `6r_1^10+O(r_1^12)=3β^10/524288+O(β^12)`. Any `(CB1)` single-plaquette reference fails already at order `β^10`; genuine multi-plaquette terms are required.
- **Abstract separations (`COUNTEREXAMPLE`, class-level):** `(CB0)/(CB1)⇏(R0)` (disjoint side-`3^K` defect profile); `(R0)⇏E` (`Z=2^{?}` log factor); `(UCA*)⇏(UPT)`; `(UPT)` strictly stronger.

---

## 5. Campaign dossier, thread ledger, downstream consumers

- **C08 slash map (17 roles, report..136):** C00 report (this report + `campaigns/report/C08/DOSSIER.md`); P1-P4 report..124 (proof/breach: cumulant spec, recoupling positivity, RG map, terminal landing); E1-E4 report..128 (exact arithmetic, interval/PSD/spectral, series/symbolic, combinatorial engines); X1-X3 report..131 (counterexample search, quantifier/constant audit, replication); B1-B2 report..133 (C07/C16/C17 bridges); F1-F2 report..135 (Lean/rational core + reproducibility); S1 report (scout/literature). At snapshot no C08 thread reports beyond report were present in `the working archive`; dossier records claims/errata queue and next-wave instructions.
- **Live claim/errata ledger:** A1 sharp envelope/rank theorem (PROVED); wrapping factor 32/17 condition (PROVED errata to earlier working reports/105/106/107); `θ_*≤a/4` standardization; `(CF)_SN` budget `θ_0+θ_W`; `E⇏(UCA*)` abstract tower (COUNTEREXAMPLE); literal `(UCA)` false; bare reference `β=2.2` failure; `X≤1/8192 ⇒ ψ≤1/4097` false rank-2 (COUNTEREXAMPLE), corrected `1/8194` universal; `S8=1/648` confirmed, `98/6561` withdrawn; `6j` negative; local projector positivity vs pairing negativity; abstract `−1/8` non-embeddable; 463 monomials; 2D torus q-formula; O4 scope qualification.
- **OPEN:** actual 4D Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign on lattice-embeddable multi-seam supports, O4c print-only/c_2=B_L, Clay.
- **Next-wave target:** (i) prove or refute lattice-embeddable tetrahedral/multi-seam `I(A)≥0` with certified all-spin/tail bounds; (ii) find/refute terminal-scale `(CF)_SN` reference class at `β_eff≈O(1)`; (iii) extend spectral rank theorem to anisotropic/twisted sectors and `(CB1)` error propagation with exact constants.

---

## 6. Reproduction & files

```
the working archive        # 43 PASS / 0 FAIL, pure stdlib, no file reads
the working archive
the working archive         # copy credited report orientation-aware evaluator
the working archive       # copy credited report torus builder
the working archive      # 1824 odd weight9/10 first-coefficient scan
the working archive    # block-graph diagnostic
the working archive       # 2^3 torus partial enumeration (not used as proof)
the working archive,super12.py  # weight11/12 one-plaquette extension cohorts
the working archive    # partial 1200/odd scan (timeout at 600s)
the working archive, enum_t3.log
campaigns/report/C08/DOSSIER.md         # campaign dossier (only C08 chief writes)
```
Run: `python3 the working archive > the working archive`. Scan code imports copied report modules; external credits unchanged: earlier working reports/report internal; external survey report (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0 no gap/uniqueness; Alpöge-Sussman cite-only no licence; Goldstein-Guevara `qed3-mass-gap` Apache-2.0 + Hexagon CC-BY-4.0; `balaban-lean` Apache-2.0; `bharathsrivats` Apache-2.0; etc.) - no external input closes any 4D Wilson target.

**Final label table.** Sharp terminal-landing spectral multiplicity envelope/rank theorem: `PROVED`. Constructive-RG chain `(CF)_SN+(REF)_KP⇒(UCA*)⇒E`: `PROVED-CONDITIONAL` on standard KP/Mayer; actual 4D Wilson instances `OPEN`. Wrapping 32/17 lemma: `PROVED`. Literal `(UCA)` counterexample / `E⇏(UCA*)` / rank-2 `X⇒ψ` counterexample / abstract `−1/8` support: `COUNTEREXAMPLE` (labelled classes). Spin-network global sign on lattice-embeddable supports: `OPEN`; finite searches `PROVED` finite (weight9/10, extension cohorts) and partial `NUMERICAL` scan. `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `(UPT)`, `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
