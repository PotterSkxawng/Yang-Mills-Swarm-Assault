# report - E1 Exploit-Recent: Opening 33 (I1/I2 OPE, Ward/F3 and scalar reconstruction)

**Slot:** report · **Role:** E1 Exploit-Recent · **Wave:** report
**Date:** 2026-12-23
**Labels:** `PROVED` = exact algebra / finite exact check or direct combination of quoted source estimates; `PROVED-CONDITIONAL` = proved from explicitly named open inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/table only; `COUNTEREXAMPLE` = explicit kinematic/finite mismatch or model refuting a proposed implication (not actual Wilson theory unless stated); `OPEN`.

---

## 0. Bottom line

1. **Consistent channel power margin (independently re-derived; agrees report/299 and report).** For residual `R_nu=a^w W_w+...`, Ward prefactor `beta_N a^{w-5}`, frame-field OPE coefficient singularity `r^{d-w-4}` and a scale-`s_j` cell/shell volume `s_j^4` (`s_j=aL^j`, `a=L^{-N}`, `j=0..N-1`), the per-step lattice term is `B_j(d;w)=beta_N a^{w-5} s_j^{d-w}` (times logs), with exact total `T_{w,d}=beta_N a^{min(w,d)-5}×Q_{w,d}` (`Q>0`, critical `N` at `d=w`) and, after dividing by the fixed reference Ward prefactor `beta_N a^2`, raw pairing `Raw=a^{-sigma} Q` with
   \[
   \boxed{\ \sigma(w,d)=\max(7-w,\;7-d)=7-\min(w,d)\ }
   \]
   (`PROVED` algebra; `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)` for the actual residual). `sigma<2 ⇔ w>5 and d>5`; unremoved `d=4,5,0` give `sigma=3,2,7`; hypothetical `w=6,d=6` gives `sigma=1` with a critical `N~log(1/a)` log; parity `w≥7` removes only that worst-case log, not a power of `a`.
2. **New: dimension-mismatch bookkeeping theorem.** If the Ward-prefactor weight `w_pref` and the OPE-singularity weight `w_ope` are allowed to differ (and with a weight-floor loss `s_j^{-kappa}`), the exact exponent is
   \[
   \sigma(w_{\rm pref},w_{\rm ope},\kappa;d)=7-w_{\rm pref}+\max(w_{\rm ope}+\kappa-d,\,0)
   \]
   (critical log at `w_ope+κ=d`). The consistent case `w_pref=w_ope=w, κ=0` recovers `max(7-w,7-d)`. The literal Smith Remark `s07:rem:IB` weight-6 sentence `O(beta_N)` (`sigma=2`) is exactly the mismatched tuple `(w_pref,w_ope,d)=(6,7,6)`; the consistent tuple `(6,6,6)` gives `sigma=1` with log `beta_N a N`; the opposite mismatch `(7,6,6)` gives `sigma=0` with log. This is a `PROVED` kinematic diagnostic / `COUNTEREXAMPLE` to the power-sharpness reading, not a change to Smith's actual `w=7` theorem.
3. **New: three-regime imperfect-subtraction taxonomy.** For a low channel `d<w` (UV-dominated `j=0` term) with relative subtraction error:
   - uniform `a^eta` or local-relative `r^eta` (`=s_j^eta`) gives raw `sigma_eff=7-d-eta` (`d=5`: `eta>0`; `d=4`: `eta>1`; `d=0`: `eta>5` needed for `sigma<2`);
   - UV-weighted `(a/r)^eta=L^{-eta j}` gives **no** exponent gain at `d<w` (the bare scale `j=0` has factor `1`), so a purely UV-enhanced error model cannot restore the margin;
   - finite-order OPE accuracy `g(r)^n~log(1/r)^{-n/2}` after leaving a `d=5` channel gives only `Raw~a^{-2}(log(1/a))^{-n/2}`: `sigma=2` with log decay, never a power `a^{-2+δ}`. Thus exact removal (or a uniform/local `a^eta` power cancellation at `d=5`) is not replaceable by finite-order `g(r)^n` accuracy. `PROVED` algebra + `NUMERICAL`.
4. **New: exponential-vs-polynomial weight-loss hierarchy for Smith's history weight.** Smith's large-field weight is `varpi(g)=exp(-c_varpi p(g))`, `p(g)=(log g^{-2})^{p0}`, `p0>1`, `c_varpi<2A0/(1+β0)=8A0/7` (`β0=1/7`; `sec06.tex:150-170`). Along the admissible asymptotic-freedom tuning `g_j^{-2} asymp log(1/s_j)=(N-j)log L` (`sec06:eq:varpi`, `g_k^{-2}` trajectory scale), `-log varpi(g_j)=c(log(N+O(1)))^{p0}+o(1)`, so the weight-loss factor `w_loss(n):=varpi(g)^{-1}=exp(c(log n)^{p0}+O(1))` satisfies the strict three-scale separation (any `C,eps,δ>0`, `L>1`, `p0>1`):
   \[
   n^C \ll w_{\rm loss}(n)=e^{\Theta((\log n)^{p0})} \ll e^{\epsilon n}\ll e^{\delta L^n}
   \]
   and `L^{Qn} w_loss(n)\ll e^{\delta L^n}` for every fixed `Q`. Thus: (i) the weight loss dominates every polynomial in depth `n`; (ii) it cannot absorb an exponential-in-depth spike `p_N=e^{-cN}` (Model B refinement with `q=e^{-cN}`); (iii) it also cannot absorb the root/aspect factor `L^{Qn}` (which is polynomial in `L^n` but exponential in `n`); only the separation exponential `e^{-δ L^n}` beats the combined root factor and `varpi` loss in the joining sum. `PROVED` elementary asymptotics + `NUMERICAL` tables. This makes precise the "exponential vs polynomial weight losses" angle and corrects any reading of `L^{nQ}` as a mere polynomial in `n`.
5. **New: Ward/F3 disambiguation and §3 F3 audit.** Smith has **two distinct F3 items** and report/299 only audited the second:
   - **§3 property (F3) "Coupling response"** and Lemma `s03:lem:F3c` ("Coupling response on a complex disc", `sec03.tex:2928-2934, 3311-3338`): holomorphy/response of step activities and increments in the **current** inverse coupling `w u_k` with inherited activities fixed (`|B(wu_k)-B(u_k)|≤C_pol|w-1|`, `u`-response `C_w|δu|/u`). It feeds the fixed-box matched-construction comparison (Prop. `s03:prop:fixedbox`, `s03:eq:disc`) and complex-history Lemma `s04:lem:CH1`. It is **not** a Ward/OPE input and gives no shortcut to `(I1)`, `(I2)`, or `E`. `s03:lem:F3c` explicitly **does not** cover complex **older** couplings (`sec03.tex:3479-3484`); `CH1` asks for that stronger statement (`sec04.tex:914-916`), proved via `s04:lem:CH1` using `(B5')`/`s04:lem:B5prime` plus complex older-coupling inputs. Lean ledger: `s03:lem:F3c` **partial**, `s03:prop:fixedbox` bridge, `s04:lem:B5prime` bridge, `s04:lem:CH1` bridge; missing formal pieces include `(B5)` second-stage output for the added family, Bal88a Lemma 1 localization, and torus kernels at complex coupling.
   - **§8 item (F3)** (`sec08.tex:958-966`): the stress tensor `T=xA+yδD+zδS` of `thm:ward` in the frame span satisfying the Ward identity `(W_{K,Q})` on **scalar-sector** lists only; derived from `thm:ward` under `(I2)=(IB)`.
   The fixed-box Θ-bootstrap algebra (`sec03.tex:3204-3224`) is exactly checked on a rational sample (`L=2,α=2,ρ=1/2,γ=1/20`: `ε1=9/200`, `ε=17/40≤1/2`, `A'=1080/23`); larger `γ=1/2` gives `ε>1/2`, so the small-coupling contraction is genuine. `PROVED` algebra.
6. **Conditional scalar reconstruction chain (re-verified; no circularity).**
   ```
   (H-I1-ext) + (H-OPE-ext: R_nu-frame OPE + exact coincident subtraction of all d_C<=5 channels) [both OPEN]
      => sigma=1<2 channel count [§1; PROVED-CONDITIONAL]
      => (I2)/(IB_eta) for every eta in (0,1) [PROVED-CONDITIONAL]
      => Prop. s07:prop:FT (SD,LF) => (FT1)/(FT) => Thm s07:thm:ward => F3_Ward (s08:F3)
      => s08:annulus twisted identity + canonical contact on scalar sector => s08:spin-form SO(4) covariance
      => scalar E1 (Thm s08:thm:euclidean(ii)/(E1), using E=Hypothesis 10.16 only through F4/gap m>0)
      => scalar-sector Wightman reconstruction on H_0 (s10:reconstruction-thm).
   ```
   Nonscalar/frame E1 additionally needs `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)`, all `OPEN`; sharp-time fields and restriction across spatial coincidences are absent. `EXIST_BASE`/printed-Balaban/§3-F3 branch is separate from `I2`/`E`; no cycle. `PROVED-CONDITIONAL`; all actual Wilson inputs and mass gap `OPEN`.
7. **Actual 4D SU(2) Wilson status unchanged.** No actual-Wilson `(I1)`, `(I2)`, Ward/stress/F3, `E`, scalar Wightman reconstruction, mass gap, or all-field E1 is proved or refuted; no actual-Wilson counterexample is claimed.

---

## 1. Exact channel power-margin theorem (`PROVED` algebra)

### 1.1 Conventions and exact sums

Let `a=L^{-N}`, `s_j=aL^j` (`j=0,...,N-1`), `R_nu=a^w W_w+...`. From `s07:lem:parity-ward` (`sec07.tex:2241-2261`),
```
(beta_N/(2aD)) sum_x chi(ax) R_nu(x) = (beta_N a^{w-5}/(2D)) a^4 sum_x chi(ax) W_w(x).
```
The `W_w`--frame OPE coefficient into channel dimension `d` has singularity `r^{d-w-4}`; multiplying by 4D cell/shell volume `s_j^4` gives per-step lattice term
```
B_j(d;w) = beta_N a^{w-5} s_j^{d-w} (1 + log(1/s_j))^P.
```
Exact geometric sum (`T_{w,d}/beta_N := a^{w-5} sum_j s_j^{d-w}`):
```
d < w (p=w-d):   a^{d-5} * L^p(1-a^p)/(L^p-1)
d = w:           a^{w-5} * N
d > w (r=d-w):   a^{w-5} * (1-a^r)/(L^r-1)
```
Hence
```
T_{w,d} = beta_N a^{min(w,d)-5} * Q_{w,d},     Q_{w,d}>0 bounded (Q=N at d=w, else in [1, L/(L-1)] or (0,1/(L-1)]),
Raw := T_{w,d}/(beta_N a^2) = a^{-sigma(w,d)} Q_{w,d},
sigma(w,d) = 7 - min(w,d) = max(7-w, 7-d).
```
Critical logarithm: iff `d=w` (e.g. `(7,7)` or hypothetical `(6,6)`), raw has extra `N = log(1/a)/log L` (or `(log)^ {P+1}` with log factors). `d=6,w=7` has `p=1`, `Raw=a^{-1}L(1-a)/(L-1)` with **no** `N`.
Checks: exact `Fraction` identities and the boxed formula verified for `L∈{2,3,5,7,8,16}`, `N=1..7`, `w=4..9`, `d=0..10` (**2,772 tuples**), plus coefficient bounds and 400 critical-log evaluations.

### 1.2 Thresholds, critical log, parity

| `w \\ d` | `d=0` | `d=4` | `d=5` | `d=6` | `d=7` | `d≥8` |
|---|---:|---:|---:|---:|---:|---:|
| `w=7` actual order zero | `7` (`a^{-7}`) | `3` | `2` | `1` | `0` + log | `0` |
| `w=6` hypothetical | `7` | `3` | `2` | `1` + log | `1` | `1` |
| `w=5` hypothetical | `7` | `3` | `2` + log | `2` | `2` | `2` |

- `sigma<2 ⇔ w≥6 and d≥6` (integers).
- Unremoved `d=5` gives `sigma=2` (no `gamma>1` margin); `d=4` gives `sigma=3` (divergent); `d=0` (constant word `sFiveV_0=R`, killed in a connected covariance) would give `sigma=7`.
- Parity `s07:lem:parity-ward`: `w≡m+1 (mod 2)`; at `m=0`, min `w>5` is `7`; at `m=1`, min is `6` with first-order factor `L^{j+1-N}∈(0,1]` (max `1` at `j=N-1`). Parity constrains the residual jet, not the OPE channel dimension `d`; `d=6` is not parity-forbidden. A hypothetical order-zero `w=6` after exact `d≤5` removal would give `sigma=1` with a critical `N` log; `w≥7` removes only that log (factor `1/log(1/a)`), not a power of `a`.

---

## 2. Dimension-mismatch theorem (`PROVED` algebra; new diagnostic)

Allow the Ward-prefactor weight `w_pref` to differ from the dimension weight `w_ope` used in the OPE singularity, and include a decaying weight-floor loss `s_j^{-kappa}` (earlier working reports): per-step
```
B_j = beta_N a^{w_pref-5} s_j^{d-w_ope-kappa} (1+log(1/s_j))^P.
```
Put `r=d-w_ope-kappa`. Exact sum:
```
r<0: T = beta_N a^{d-5-kappa-(w_ope-w_pref)} * L^{-r}(1-a^{-r})/(L^{-r}-1)
r=0: T = beta_N a^{w_pref-5} N
r>0: T = beta_N a^{w_pref-5} * (1-a^r)/(L^r-1)
```
Raw `Raw=T/(beta_N a^2)=a^{-sigma} Q` gives the **mismatch formula**
```
sigma(w_pref,w_ope,kappa;d) = 7 - w_pref + max(w_ope + kappa - d, 0),
```
with critical `N` log iff `d=w_ope+kappa`. Consistency check: `w_pref=w_ope=w, kappa=0` gives `7-w+max(w-d,0)=max(7-w,7-d)`.

Diagnostic table (exact finite check for `L∈{2,3}`, `N=1..3`, `w_pref∈{5,6,7,8}`, `w_ope∈{4..8}`, `kappa∈{0,1,2}`, `d∈{0,4,5,6,7,8}`, **2,160 tuples**):
| tuple `(w_pref,w_ope,kappa;d)` | lattice `T/beta_N` | `sigma` | interpretation |
|---|---|---:|---|
| `(7,7,0;6)` actual | `a L(1-a)/(L-1)` (`O(a)`) | `1` | Smith actual first channel |
| `(6,6,0;6)` consistent hypo. | `a N` (`O(a log)`) | `1` + log | correct weight-6 count |
| `(6,7,0;6)` mismatched | `L(1-a)/(L-1)=Θ(1)` (`O(beta_N)`) | `2` | **literal** `s07:rem:IB` `O(beta_N)` reading: keeps `w=7` OPE singularity but lowers prefactor `a^2→a`; double-counts dimension shift |
| `(7,6,0;6)` opposite mismatch | `a^2 N` (`Raw=N`) | `0` + log | even smaller; no consistent scaling gives `O(beta_N)` |
| `(7,7,1;6)` floor `κ=1` | `Σ L^{-2j}=O(1)` | `2` geometric, no log | agrees report erratum E3 |

`COUNTEREXAMPLE` to reading the weight-6 remark as a power-sharpness statement; `PROVED` for the algebra. Smith's actual `w=7` theorem is unaffected.

---

## 3. Imperfect coincident subtraction: three error models (`PROVED` algebra; `NUMERICAL`)

Smith `s07:rem:IB` requires the `R_nu`-frame OPE with **coincident subtractions** of all `d_C≤5` channels identified with low parts `K_j`; the dictionary of `s06:thm:ope` is closed under lower mixing and does not contain `R_nu`, and `s06:thm:ope` itself assumes `(I1)` (`sec07.tex:2458-2468`). The subtraction is distributional/contact (coeff. `r^{-7}` for `d=4`, `r^{-6}` for `d=5`), not ordinary smooth Taylor subtraction.

Fix `w=7` and a low channel `d∈{0,4,5}<w`; base raw `Raw_{7,d}=a^{d-7} c_{7,d}` (`c>0` bounded; UV-dominated by `j=0`). Let the residual coefficient error multiply the channel by:

| error model | multiplier at scale `s_j=a L^j` | exact effect on raw exponent | threshold for `sigma<2` at `w=7` |
|---|---|---|---|
| uniform in cutoff | `a^eta` | `sigma_eff=7-d-eta` | `d=5: eta>0`; `d=4: eta>1`; `d=0: eta>5` |
| local relative to scale | `r^eta = s_j^eta` | `sigma_eff=7-d-eta` (for `d+eta<w`; critical/greater cases `7-w=0`) | same at `d=0,4,5` |
| UV-enhanced | `(a/r)^eta = L^{-eta j}` | **no exponent gain**: `Raw = a^{d-7} (1-a^{w-d+eta})/(1-L^{-(w-d+eta)})`, `sigma_eff=7-d` | never works (`d=5` stays `sigma=2`) |
| finite-order OPE `g(r)^n` only | `g(s_j)^n ≈ (log(1/s_j))^{-n/2}` | `Raw ≈ a^{-2} N^{-n/2}` for `d=5` | only logarithmic; no `δ>0` with `Raw=O(a^{-2+δ})` |

Exact `Fraction` checks for `L∈{2,3}`, `N∈{2,3,4}`, `(w,d)∈{(7,0),(7,5),(6,5)}`, `eta∈{0,1,2,6}` (plus closed-form UVW identities for `d∈{0,5}`, `eta∈{1,2}`); numerical `N=4..20` for the log-only remainder (`a^2 Raw` decreases, while `a^{1/2} Raw→∞`) and `N=4..24` monotone decay for `g(r)^2,g(r)^4`. Consequence: prior statements "partial suppression `a^eta`" are valid if the error is uniform `a^eta` or local `r^eta`; they **fail** for a UV-enhanced `(a/r)^eta` error, and finite-order `g(r)^n` accuracy cannot replace exact/sub-power subtraction at `d=5`. Actual Smith subtraction error is not estimated; exact identification/subtraction remains `OPEN`.

---

## 4. Exponential vs polynomial weight losses: three-scale hierarchy (`PROVED` asymptotics; `NUMERICAL`)

### 4.1 Smith's weight and AF scaling

`sec06.tex:150-170` (`s06:eq:varpi`): `p(g)=(log g^{-2})^{p0}`, `p0>1` fixed; `varpi(g)=exp(-c_varpi p(g))`, `c_varpi>0` with `c_varpi<2A0/(1+β0)`, `β0=1/7` so `2/(1+β0)=7/4`; `varpi` increases and tends to zero faster than every power of `g`. Also `C exp[-2P_k/(1+β0)] ≤ varpi(g_k)` for `P_k=A0 p(g_k)` and fixed constants `C` (`sec06.tex:158-165`). Along the tuning `g_j^{-2} asymp (N-j) log L + O(log N)` (`log(1/s_j)`), put `n=N-j` (steps from terminal/bare scale):
```
-log varpi(g_j) = c_varpi (log g_j^{-2})^{p0} = c_varpi (log n + O(1))^{p0},
w_loss(n) := varpi(g_j)^{-1} = exp(c_varpi (log n)^{p0} + O(1)).
```
(For the other direction, at `j=0`, `n=N~log(1/a)/log L`; constants absorbed.)

### 4.2 Three-scale separation

For every fixed `C>0`, `eps>0`, `δ>0`, `Q>0`, `L>1`, `p0>1`:
1. **Poly(n) vs w_loss:** `C log n - c(log n)^{p0} → -∞`, so `n^C / w_loss(n)→0`. `w_loss` dominates every polynomial in depth.
2. **w_loss vs e^{eps n}:** `c(log n)^{p0} - eps n → -∞`, so `w_loss(n)/e^{eps n}→0`. `w_loss` is sub-exponential in depth.
3. **Root/aspect factor × w_loss vs separation exponential:** `Q n log L + c(log n)^{p0} - δ L^n → -∞`, so `L^{Qn} w_loss(n) / e^{δ L^n}→0`. In particular the `n`-th term in the joining-scale geometric sum with root factor `(r/s_k)^{d_A+d_B+8}=L^{nQ}` and history weight loss is summable; `e^{-δ L^n}` absorbs `L^{Qn} w_loss(n)`.

Checks (`NUMERICAL` + elementary limits): for `p0=2`, `C∈{1,2,5,10,20}` verify `(log n)^2>C log n` at `n=10^k`; for `eps∈{0.01,0.1,1}` find `n0` with `(log n)^2<eps n` and gap growing; for `L∈{2,3}`, `Q∈{8,12,16,20}`, `δ∈{0.5,1}`, find `n0` (`2≤n0≤5`) from which `Q n log L+(log n)^2-δ L^n<0` and strictly decreasing (e.g. `L=3,Q=20,δ=0.5`: negative from `n=5`).

### 4.3 Model B spikes: what varpi can and cannot absorb

- **Exponential spike:** if a rare bad receiving atom has probability `p_N=e^{-cN}` (depth `N`), the averaged bound pays `p_N` while the unweighted spike is `p_N^{-1}=e^{cN}`; the history weight loss is only `w_loss(N)=exp(c_varpi (log N)^{p0})=e^{o(N)}`, so `p_N^{-1}/w_loss(N)=exp(cN-o(N))→∞`. **varpi cannot absorb an exponential-in-depth spike.** `PROVED` asymptotics; finite checks `c∈{1,2}`, `N=1..1000`.
- **Polynomial spike:** if `p_N=N^{-C}`, then `p_N^{-1}/w_loss(N)=exp(C log N-c(log N)^{p0})→0`; varpi absorbs any polynomial spike. `PROVED`; check at `N=10^6`, `C=1,5,10`.
- **Root factor:** `L^{Qn}` is polynomial in `L^n` but exponential in `n`; `w_loss(n)` is sub-exponential in `n`, so `L^{Qn} w_loss(n)→∞`. Only the separation exponential `e^{-δ L^n}` (double-exponential in `n`) beats it. This corrects the loose phrase "polynomial root factor `L^{nQ}`": it is exponential in depth `n`.

This sharpens the weight-loss picture: polynomial in depth `≪` `varpi` loss `= exp(Θ((log n)^{p0}))` `≪` true exponential in depth `≪` stretched-exponential separation `e^{δ L^n}`. It is consistent with report/234's finite-state density criterion (`w≤Cν` atom-wise) and Model B refinement no-go: a fixed history weight fails under exponential-in-depth refinement spikes, and only bounded-density/operator-representative input (or weight `w=ν`) works.

### 4.4 Why exponential separation cannot replace missing coincident subtraction

`e^{-δ d/s}` controls separated births/spectators (`s06:lem:spectator`, `s06:thm:averaged-UVL`). The missing `R_nu`-frame OPE channels are coincident; at `r→0` the separation factor is `1`, so `d≤5` channels have power singularities and give `sigma=2,3,7`. No separation weight or `g(r)^n` precision can replace exact coincident subtraction or the extended `(I1)`/OPE.

---

## 5. Ward/F3 hypotheses, §3 F3 audit, fixed-box bootstrap

### 5.1 The two distinct F3 items in Smith (both have locators checked in `checks.py` §0)

**(A) §3 property (F3) Coupling response and Lemma `s03:lem:F3c`** (`sec03.tex:2928-2934`, `3311-3338`, `3479-3484`):
- **Statement:** a change `δu` of the current inverse coupling at a step changes generated activities by `≤C_w|δu|/u`; with inherited data change `δ`, increment changes by `≤C_pol(δ+|δu|/u)`. Lemma `s03:lem:F3c`: for fixed inherited activities, with `u=w u_k`, `Re w>0`, `|w-1|<ρ_F`, the fluctuation integral factors as `I(w;U)=e^{(n/2)σ(w)}J(w;U)` with `J(·;U)` entire and `|J(w;U)|≤J(Re w;U)`; generated activities have a localized holomorphic representation with the same `(B3)(a)` bounds; the increment `B_{k+1}(w u_k)` is holomorphic with `|B(wu_k)-B(u_k)|≤C_pol|w-1|`.
- **Hypotheses/dependencies:** printed Balaban `(B3)(a)-(d)`, `(B5)` second-stage output for the added family, Lemma `s03:lem:added`, Bal88a Lemma 1 localization, torus kernels at complex coupling, Vitali convergence. Constants: `C_w=2E_0/ρ_F`; `C_pol` at least Schwarz constant `2D'_0/ρ_F`; `ρ_F∈(0,1/4]` chosen before `γ`.
- **Use:** fixed-box matched-construction discrepancy recursion (`s03:prop:fixedbox` Step 2; `s03:eq:disc`), and complex-history construction `s04:lem:CH1` (via `(B5')`).
- **Scope limitation (`QUOTE`+`PROVED`):** F3c concerns the **current** inverse coupling with inherited activities **fixed**; it "does not concern complex changes of the earlier couplings" (`sec03.tex:3479-3484`). `CH1` asks in addition for complex older couplings (`sec04.tex:914-916`); it is proved by `s04:lem:CH1` from `(B5')` (`s04:lem:B5prime`) and complex shift inputs, **not** supplied by F3c alone.
- **Lean status (`leanstatus.tex`):** `s03:lem:F3c` **partial**; `s03:prop:fixedbox` **bridge**; `s04:lem:B5prime` **bridge**; `s04:lem:CH1` **bridge**. Companion ledger lists remaining pieces: `(B5)` second-stage output for an added family as one statement, Bal88a Lemma 1 localization, torus kernels at complex coupling; `s04:lem:CH1` also needs `StepC` and `KernelHist`.
- **Role in Opening 33:** belongs to the existence/trajectory/fixed-box (UV-stability) branch, **not** to `(I2)`/Ward/OPE; it does not prove `(I1)`, `(I2)`, `E`, or coincident subtraction. It cannot be cited as an alternative to those inputs.

**(B) §8 item (F3) stress-tensor Ward identity** (`sec08.tex:958-966`, `1096-1105`):
- **Statement:** `T=xA+yδD+zδS` of `thm:ward` is a symmetric tensor in the span of the frame and satisfies `(W_{K,Q})` on every **scalar-sector** list with `K` B4-equivariant, vanishing on `sFiveV_0`, mapping `V_19` into itself.
- **Dependencies:** `thm:ward` (`sec07.tex:2690-2737`) under hypotheses of `thm:local-fields(ii)` and input `(I2)=(IB)` of `s07:prop:FT` (`SD`,`CAL`,`LF`,`FT` hold by Smith's propositions); `(IB)` needs `(H-I1-ext)+(H-OPE-ext)` (including exact `d_C≤5` coincident subtraction) by `s07:rem:IB` and our §1 channel count. Lean status: both `thm:ward` and `thm:euclidean` are **bridge** (depend on named inputs); `s07:prop:FT` bridge. No proof of `(I1)/(I2)` in Lean.
- **Scope:** scalar-sector probes only; fixed by `sec07.tex:540-544` and `sec08.tex:883-902`. Nonscalar/frame covariance needs extra hypotheses in `thm:euclidean(iii)`.

**(C) Other "F3" names not relevant:** `challenge/v0.1-schema/DESIGN.md` F3 = operator normalization/hermiticity (statement-schema item); report "F3" = internal finding label. Neither is Smith's F3.

### 5.2 Fixed-box Θ-bootstrap algebra (`PROVED` sample check)

From `sec03.tex:3194-3224`: with `x_t` inherited-activity discrepancy, `λ_t` coupling discrepancy, `F1`-`F3`, `F4`, `h^{-1}≤γ²`, `ϱ∈(max(L^{-α}, e^{-c0}),1)`, `Θ=sup_tϱ^{-t}(x_t+λ_t)`:
```
x_t ≤ C_ir X0 ϱ^t + C_ir(C_old+C_w)γ² (1-L^{-α}/ϱ)^{-1} Θ ϱ^t =: C_ir X0 ϱ^t + ε1 Θ ϱ^t
λ_t ≤ C_pol(1-ϱ)^{-1} ϱ^t (C_ir X0 + ε1 Θ + γ² Θ)
Θ ≤ C_ir X0(1+C_pol/(1-ϱ)) + ε(γ)Θ,   ε(γ)=ε1+C_pol(1-ϱ)^{-1}(ε1+γ²)
ε(γ)≤1/2 ⇒ x_t+λ_t ≤ A'ϱ^t,   A'=C_ir X0(1+C_pol/(1-ϱ))/(1-ε).
```
Exact rational sample check: `L=2, α=2, L^{-α}=1/4, ρ=1/2` (`>e^{-1}`), `C_ir=3,C_old=2,C_w=1,C_pol=4,γ=1/20,h=400` gives `ε1=9/200`, `ε=17/40≤1/2`, `A'=1080/23`; the geometric-series bounds `Σ_{r≥1}(L^{-α}/ρ)^r≤(1-L^{-α}/ρ)^{-1}=2`, `Σ_{s≥0}ρ^s≤2` hold; `γ=1/2` gives `ε>1/2` (no contraction). Thus the small-`γ` contraction is real and uses F3 exactly as stated. This verifies the algebra of Step 2; it does not prove the printed Balaban inputs or F3c itself (open source/formalization items above).

---

## 6. Conditional scalar reconstruction chain and missing inputs

### 6.1 DAG (`PROVED-CONDITIONAL`; acyclicity checked in `checks.py` §6)

```
H-I1-ext: Smith pointwise (I1) for extended dictionary D_ext containing W_7=a^{-7}R_nu,
          its renormalized representative, lower-mixing partners, frame fields. [OPEN]
H-OPE-ext: analogue of s06:thm:ope for W_7 vs dim-4 frame field: coefficient singularity
          |C^C_{W_7,B}(r)|<=C r^{d-7-4}(1+|log mu r|)^P, remainder <= C_{n,Psi} g(r)^n r^{-11},
          AND exact identification/subtraction of all d_C<=5 channels with low parts K_j. [OPEN]
   --(§1: sigma=1<2; unremoved d_C<=5 ruins margin)--> (IB_eta) for every eta in (0,1) [PROVED-CONDITIONAL]
   --s07:prop:FT (SD,LF)--> (FT) --s07:thm:ward--> stress tensor/Ward --s08:F3--> F3_Ward [scalar lists]
   --s08:annulus + scalar canonical contact--> twisted identity --s08:spin-form--> SO(4) cov on S_{n,neq}
   E = Hypothesis 10.16 (gap rate m>0) --F4--> scalar gap
   SO(4) + B4 + E --> thm:euclidean(ii) / sec10 (E1) --> scalar E1
   existence base (E0',E2,E3, translations; separate §3-F3/fixed-box branch) + scalar E1 + E
      --> s10:reconstruction-thm: scalar-sector Wightman theory on H_0.
```
No cycle: `H-I1/H-OPE` → `IB` → `FT` → `Ward` → `F3_Ward` → `annulus` → `spin_form` → `E1` → `Wightman`; `E` enters only at E1/Wightman. The §3 F3c/fixed-box/CH1 branch is an ancestor of existence base only, not of `IB` or `E1/E`. Checked over 16-node DAG.

### 6.2 Missing inputs (Opening 33)

1. **`(I1)`** pointwise joining-scale history-weighted local-norm conditional expectation (`s06:rem:UVL`); averaged UVL + tower gives only `(I1')_good` / `(I1')_av`, not `(I1)` (earlier working reports/report/234 finite density criterion & Model B obstruction).
2. **`(H-I1-ext)`** for extended dictionary containing `W_7=a^{-7}R_nu` and lower-mixing partners.
3. **`(H-OPE-ext)`** `R_nu`-frame OPE with exact coincident subtraction of all `d_C≤5` channels (`d=0` constant/connectedness, `d=1,2,3` zero, `d=4` 21-dim curvature-bilinear, `d=5` borderline), no leftover contact; not supplied by `s06:thm:ope` (dictionary excludes `R_nu`; theorem assumes `(I1)`; lower mixing diverges as `s_k^{d_B-d_A}`).
4. **`(I2)`/`(IB)`** unless derived from 2+3 as above.
5. **`E`/Hypothesis 10.16** terminal clustering/gap seed with rate `m>0` (`s10` `E1` needs it via F4; `sec09.tex:4362` "This paper does not prove it"); gives coordinate E4 only with E.
6. **Nonscalar/frame E1 extras:** `(SD)` on two-frame lists, Ward identity on one-frame+scalar lists, `(AN)`, frame-list support; sharp-time fields/spatial coincidences absent.
7. **§3 F3/CH1 formalization pieces:** `(B5)` second-stage output as one statement, Bal88a Lemma 1 localization, torus kernels at complex coupling, complex older coupling shift input (for CH1); printed Balaban `(B1)`-`(B6)` and `β_B>0`/Remark 4.7 readings remain existence-side.
8. **No actual Wilson object** `(I1)`, `(I2)`, `E`, Ward/F3, full OS/Wightman, or mass gap is proved; Clay problem `OPEN`.

---

## 7. External statement fidelity and credits

All external items are statement-fidelity/credit context only; none closes `(I1)`, `(I2)`, exact coincident subtraction, `E`, or the mass gap. Verified raw phrases in `the working archive` (`checks.py` §7):
- **an external public claim October package** `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): `ym_readme.md` - "It does not prove that the infinite-volume limit is unique or that there is a mass gap." report verified tree 9,477 Lean files/9,508 blobs; KITP statements 3-4 standard-statement validation/limits; Shoal issues #8/#11. No bridge to Smith's dictionary/`R_nu`/`(I1)`/`(I2)`/F3.
- **Cohen, "One phase or many?"** (`othermindset.com/papers/one-phase-or-many-v1.pdf`, 2026-11-27; Zenodo 24614275, CC BY 4.0): Lean-checked equivalences one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; "We do not settle it"; no OPE/Ward/residual-subtraction input and no mass gap.
- **humanise PR #339** (`hairer/humanise-yang-mills`, CC-BY-4.0, merged 2026-11-13): proves `YangMills.jointExistence_of_freeField` from a scalar generalized free field; free-field control for statement fidelity; no defect in upstream Lean proof; no OPE/Ward input.
- **Armstrong informalization** (`scottnarmstrong/yang-mills-informalization`, Apache-2.0; pin `3456e5e`): 8 parts/32 units, 989 statements, 278-pp 3rd draft/306-pp Gunaratnam revision; "Not claimed: uniqueness..., clustering..., a mass gap..."; no input to `(I1)/(I2)`.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no license; cite only, do not copy): SU(2), subsequential, one observable, OS axioms, AF; no gap; not a bridge to Smith `(I1)/(I2)`.
- Other report survey items (Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0 / Hexagon `2611.00321v2`,`2611.00369v2` CC-BY-4.0; Francescato 3D SU(2) Hexagon `2612.00919v3`,`2612.03348v2` CC-BY-4.0; rStation #2/#4/#10/#11/#20; arhancanli WIP no-license cite-only; da Silva Jr MIT; One Cube v7; Smith Zenodo 24094979) are adjacent/conditional/unrefereed; no mathematical input to Opening 33. Crediting and licence rules follow report README and report `REPORT.md`.

---

## 8. Files, reproduction, submission status

| File | Content |
|---|---|
| `the working archive` | this report |
| `the working archive` | pure stdlib deterministic checks: hashes/locators/Lean statuses, parity, 2,772 consistent channel identities + sigma, 2,160 mismatch identities, subtraction-error models, weight hierarchy, F3c/fixed-box DAG, external raw phrases |
| `the working archive` | run output: **157 PASS / 0 FAIL** |

Run from `[redacted]/yang-mills`: `python3 the working archive` (read-only outside this slot; no third-party imports; outputs stdout only).

**Public submission:** via `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/report.md` (private inbox only; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` never edited).

**OPEN blockers:** actual 4D SU(2) Wilson `(I1)`, `(I2)`, exact `d_C≤5` coincident subtraction/`R_nu`-frame OPE, extended dictionary closure, `E`/Hypothesis 10.16, nonscalar/frame E1 extras, sharp-time fields/spatial-coincidence restriction, §3 F3/CH1 formalization pieces, mass gap. No top-tier/a candidate result actual-Wilson breakthrough is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
