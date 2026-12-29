# Cross-thread closure of C13-L4: sharp threshold-criterion lattice, actual-Wilson instantiation corollary, and errata

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | **C13-L4** - critical exponent `nu > 2`, sharp `n0` criteria, trajectory thresholds, actual-Wilson instantiation. Status change: `OPEN →` **closed at the band/trajectory algebra level** (`PROVED` for the exact criterion lattice, `COUNTEREXAMPLE` for every strict edge and every threshold-sharpness witness, `ERRATUM` for two superseded statements in the prior three-class phase-diagram report), **actual-Wilson instantiation upgraded to `PROVED-CONDITIONAL` on the same qualified Smith/Balaban analytic frontier as C13-L1**, with **no additional C13-L4-specific missing lemma**; the T2-only upgrade `n0 = 1` remains `OPEN` because `STEP_INV` is unsupported. |
| **Exact claims / labels** | `PROVED`: Theorem A (exact threshold-criterion lattice `r_old ⇒ r_uni ⇒ r_traj ⇒ r_T1 ⇒ r_T2` with fixed-`h` sharpness iff `D'/(h-rho) <= R1`, uniform-envelope sharpness iff `D'G <= R1`, and the `T1`/`T2` class thresholds); Lemma 1 (automatic sharp floor `u_k >= h-rho`, refined to `u_k >= h+A(N-k)/2-2E`); Theorem B (exact-shooting trajectory satisfies the sharp criterion for every depth `N` and every `h >= h1` whenever the printed conditions include `D'gamma^2 <= R1(beta_B)`, hence all comparisons, the `nu>2` bound and the sharp `n0=ceil(8E/A)` window bound); Theorem C (new explicit `h=13` T0^UV witness with `D'/(h-rho)=7/23 <= 15/49` that saturates `n0=8` and gives exact `nu=2` logarithmic slope `2/A`). `COUNTEREXAMPLE`: strict-separation witnesses for all four edges and within-class sharpness witnesses for the unrestricted, `T1` and `T2` thresholds. `ERRATUM`: E1 (the `D'gamma^2 <= R1` row is sharp only in the unrestricted-terminal class, not on `h >= h1`); E2 (the "terminal floor `(F)` is the minimal missing lemma" claim is superseded). `OPEN`: `STEP_INV` / `T2` membership and `n0=1`; numerical values of `E, C_1, gamma, beta_B, theta_B, kappa_*`; actual 4D SU(2) Wilson existence, continuum, mass gap, Clay. |
| **Scope** | Exact rational band/trajectory algebra; explicit sharpness and separation witnesses; read-only line anchors in the deposited Smith `sec03.tex` snapshot (SHA-256 `513bc045...5142`); conditional instantiation to the exact-shooting trajectory. **No unconditional 4D SU(2) Wilson existence, continuum, or mass-gap theorem is claimed; all actual-Wilson targets outside the named conditional frontier remain `OPEN`.** |
| **Constants** | `A = A_L = c_G log L > 0`, `c_G = 11 N_rho C_A/(24 pi^2 T_rho) = 11/(3 pi^2)` for SU(2) fundamental; `E >= 0` (Smith one-loop transient, distinct from clustering `E_HYP`/`E_SEED`); `D' = 3A/2 + 2E`; `rho = max(0, 2E - A/2)`; `delta = min(A/2, 2E)`; `R1(beta)=beta(2+beta)`, `R2(beta)=R1/(1+beta)^2`; at `beta=1/7`: `R1=15/49`, `R2=15/64`; at `beta=1/10`: `R1=21/100`, `R2=21/121`; `h1 = gamma^{-2}+2E`; `U0 = h1-rho = gamma^{-2}+delta`; `G = 1/U0 = gamma^2/(1+delta gamma^2)`; `C_nu = 2^{nu/2+1}/(A(nu-2))`, `C_6=4/A`, `C_8=16/(3A)`; `n0 = ceil(8E/A)`; witness constants `(A,E,beta,gamma^2,h)=(1,2,1/10,100/2601,3001/100)`, `(99,25,1/7,1/620,670)`, `(1,2,1/10,1/25,29)`, `(1,2,1/10,1/16,26)`, `(1,1,1/7,1/4,13)`, `(3e9,0,1/7,1e-10,1e10)`. |
| **Files** | `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`; `python3 checks.py` → **119 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic; source-anchor block skips cleanly when the snapshot is absent. |
| **One-line public summary** | Combining the trajectory-sharp, uniform-envelope and three-class UV-transfer threads yields one exact sharp threshold lattice for Smith-admissible histories: the actual exact-shooting trajectory satisfies the sharpest `D'/(h-rho) <= R1` criterion automatically for every `h >= h1` under the printed hypotheses, with `nu=2` critical, `n0 = ceil(8E/A)` sharp, and no extra C13-L4 lemma left beyond the Smith/Balaban frontier. |
| **Opening exploited** | Cross-thread combination of: trajectory-sharp floor and criterion `D' <= R1(beta)(h-rho)` with failing lemma `R47`; repaired fixed-`h` sharpness `D'/(h-rho) <= R1` and exact `report=(31,51/2,29)` counterexample; uniform Smith-admissible envelope `D'G <= R1`, `G=gamma^2/(1+delta gamma^2)`, rational-`gamma` witness and finite-state enumeration; three-class phase diagram `T2 subset T1 subset T0`, `nu=2` and `n0=ceil(8E/A)`; sharp discrete power-sum ceiling and `kappa=6` least integer classification; line-locked `STEP_INV` source obstruction / model-class counterexample; independent referee replication; qualified analytic frontier `BAL_print + {B5,B6}_reading + SMITH_§4.5 + SMITH_§5-11 + R47`. |
| **Repro** | `python3 checks.py > checks.log`. Read-only Smith TeX anchors verified only when the snapshot is present; all arithmetic is exact `Fraction` except two explicitly labelled numerical log sanity ratios. |

---

## 0. Opening -> result -> ledger change

Prior threads left four compatible but separately stated sharp criteria for the same Smith-admissible histories: the unrestricted band threshold `D'gamma^2 <= R1`, the uniform admissible-envelope threshold `D'G <= R1`, the fixed-terminal trajectory criterion `D'/(h-rho) <= R1`, and the `T1`/`T2` class thresholds `D'/h <= R1` and `(3A/2)/h <= R1`. They were accompanied by a claim that `D'gamma^2 <= R1` is the sharp `T0` threshold, by a claim that the terminal floor `(F): u_k >= h` is the minimal missing lemma for the all-pairs terminal-`h` form, and by an open conditional `T2` membership resting on the attacked `STEP_INV`.

**Result.** The four thresholds form an exact strict implication chain on the UV-admissible class `h >= h1`, with the same sharp edge at three quantifier levels; the floor `h-rho` is automatic from the band; the `D'gamma^2 <= R1` row is sharp only for the larger unrestricted-terminal class; floor `(F)` is sufficient but not necessary and is not the minimal missing lemma; under the printed Smith conditions `D'gamma^2 <= R1(beta_B)` the exact-shooting trajectory satisfies the sharpest criterion `D'/(h-rho) <= R1(beta_B)` for every `h >= h1`, so no additional C13-L4-specific analytic input is needed beyond the qualified Smith/Balaban frontier. `STEP_INV` is unnecessary for the transfer, `nu>2` and `n0=ceil(8E/A)` conclusions; it affects only the `T2`-exclusive `n0=1` upgrade, which stays `OPEN`.

**Ledger change.** C13-L4: algebra `PROVED` / sharpness `COUNTEREXAMPLE` / two `ERRATUM`s; actual-Wilson instantiation `PROVED-CONDITIONAL` on the same frontier as C13-L1; `STEP_INV` T2 upgrade and all actual 4D Wilson existence/continuum/mass-gap/Clay claims remain `OPEN`.

---

## 1. Setting, classes, and automatic floor

Let `A := A_L > 0`, `E >= 0` the Smith one-loop transient (`|B_n - nA| <= E`, with `B_{j+1} = b_j + epsilon_j`, `|epsilon_j| <= A/2`), `D' := 3A/2 + 2E`, `R1(beta) := beta(2+beta)`, `R2(beta) := R1/(1+beta)^2`, `u_k := g_k^{-2} > 0`, terminal `h := u_N`, `g := h^{-1/2}`, and

\[
  \rho := \max(0,\,2E-A/2),\qquad \delta := \min(A/2,\,2E),\qquad h_1 := \gamma^{-2}+2E . \tag{1}
\]

By Lemma 4.3 of the Smith snapshot (band; proof from DS1+DS2, no sign of an individual increment), every history admitted through `N` satisfies, for all `0 <= k < n <= N`,

\[
  \tfrac12 A(n-k)-2E \;\le\; u_k-u_n \;\le\; \tfrac32 A(n-k)+2E,\qquad |u_{k+1}-u_k|\le D', \tag{B}
\]
\[
  u_k \ge \tfrac12\bigl(u_n+A(n-k)\bigr). \tag{E}
\]

Call a history **UV-admissible** if it satisfies the band `(B)`, is admitted (`u_j >= gamma^{-2}` for all `j`), and has terminal `h = u_N >= h1`. Define three nested classes:

- **`T0^UV`**: UV-admissible histories;
- **`T1`**: UV-admissible histories with terminal floor `(F)`: `u_k >= h` for all `k <= N` (equivalently `G_couple := max_k g_k = g`);
- **`T2`**: UV-admissible histories with `u_k - u_{k+1} in [A/2, 3A/2]` for all `k < N` (so `T2 subset T1 subset T0^UV`).

Define the four sharp ratios and the old (unrestricted) ratio:

\[
  r_{\rm old}:=D'\gamma^2,\quad
  r_{\rm uni}:=D'G,\quad
  r_{\rm traj}:=\frac{D'}{h-\rho},\quad
  r_{T1}:=\frac{D'}{h},\quad
  r_{T2}:=\frac{3A/2}{h}, \tag{2}
\]
\[
  U_0:=h_1-\rho=\gamma^{-2}+\delta,\qquad G:=U_0^{-1}=\frac{\gamma^2}{1+\delta\gamma^2}. \tag{3}
\]

**Lemma 1 (automatic sharp floor; `PROVED`).** Every `T0^UV` history satisfies, for all `k <= N`,

\[
  u_k \ge h+\tfrac12 A(N-k)-2E \;\ge\; h-\rho \;\ge\; U_0=\gamma^{-2}+\delta \;\ge\; \gamma^{-2}, \tag{4}
\]
with the last inequality strict iff `E>0` and the middle one strict for `k<N` when `rho>0`. Also `u_N=h>=h1>=U0`, strictly `>U0` when `rho>0`. Hence the exact automatic floor is `h-rho`, not the stronger `T1` floor `h`.

*Proof.* Apply the lower half of `(B)` to `(k,N)` with `N-k >= 1`: `u_k-h >= A(N-k)/2-2E >= A/2-2E = -rho` when `rho>0`, and when `rho=0` the bound is `>=0`. For `k=N` the first inequality is `h >= h+A*0-2E`, trivial; the second is `h >= h-rho`. Also `U0 = h1-rho = gamma^{-2}+2E-max(0,2E-A/2) = gamma^{-2}+min(2E,A/2) = gamma^{-2}+delta`. ∎

The identities in `(3)` are exact: `1/(gamma^{-2}+delta) = gamma^2/(1+delta gamma^2)`; note that the phase-diagram report's coupling envelope `G_couple = max_k g_k` satisfies `G_couple^2 <= 1/U0 = G`, so its envelope criterion `D' G_couple^2 <= R1` at the sharp admissible bound is exactly `r_uni <= R1`.

---

## 2. Theorem A - the exact threshold-criterion lattice (`PROVED`)

**Theorem A.** Fix `beta > 0` and a `T0^UV` history with terminal `h >= h1`.

1. **(Fixed-`h` sharp criterion.)** For fixed `(A,E,beta,gamma,h)` with `h>=h1`, both comparisons
   \[
     g_n \le \Bigl(1+\frac{D'(n-m)}{h-\rho}\Bigr)^{1/2} g_m \le (1+\beta)(n-m)^{1/2} g_m,
     \qquad g_m \le (1+\beta) g_n \tag{5}
   \]
   hold for all `0 <= m < n <= N` on **every** `T0^UV` history with terminal `h` **if and only if `r_traj = D'/(h-rho) <= R1(beta)`**. In particular, `(5)` holds on each individual history satisfying `r_traj <= R1(beta)`.
2. **(Uniform-envelope sharp criterion.)** Both comparisons hold for **every** `T0^UV` history (all `N >= 1`, all `h >= h1`) **if and only if `r_uni = D'G <= R1(beta)`**, equivalently `D' <= R1(beta)(h1-rho)`.
3. **(`T1` and `T2` class thresholds.)** Both comparisons hold for **every** history in `T1` whenever `r_T1 = D'/h <= R1(beta)` holds, and `r_T1 <= R1` is sharp for the class `T1`: if `r_T1 > R1(beta)`, the `T1` witness below fails at `(0,1)`. Likewise both comparisons hold for **every** history in `T2` whenever `r_T2 = (3A/2)/h <= R1(beta)` holds, and this is sharp for the class `T2` by the `T2` witness below.
4. **(Strict implication lattice.)** For every `T0^UV` history,
   \[
     r_{T2} \;\le\; r_{T1} \;\le\; r_{\rm traj} \;\le\; r_{\rm uni} \;\le\; r_{\rm old}, \tag{6}
   \]
   hence
   \[
     r_{\rm old}\le R1 \;\Longrightarrow\; r_{\rm uni}\le R1 \;\Longrightarrow\;
     r_{\rm traj}\le R1 \;\Longrightarrow\; r_{T1}\le R1 \;\Longrightarrow\; r_{T2}\le R1. \tag{7}
   \]
   Every implication in `(7)` is strict in the strict regime (`E>0`, `rho>0`, `h>h1`, `delta>0` as applicable); every reverse implication fails in general with an explicit rational witness (Section 3). The old condition `r_old <= R1` is sharp only in the larger unrestricted-terminal class `h >= gamma^{-2}` (no `h >= h1`), where the `h1` constraint is absent.

*Proof of (6).* `3A/2 <= D'`, `rho >= 0`, and by Lemma 1 `h-rho >= h1-rho = U0 = 1/G >= gamma^{-2}`; so each ratio is at most the preceding one. Strictness: `r_T2 < r_T1` when `E>0`; `r_T1 < r_traj` when `rho>0`; `r_traj < r_uni` when `h>h1`; `r_uni < r_old` when `delta>0`. The flat edge cases `E=0` (`rho=delta=0`) collapse the chain as stated, with implications still valid.

*Proof of 1 (sufficiency).* For `t=n-m >= 1`, the upper band in `(B)` gives `u_m-u_n <= (3A/2)t+2E <= D't`. Lemma 1 gives `u_n >= h-rho`. Hence
\[
  \frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=1+\frac{u_m-u_n}{u_n}\le 1+\frac{D't}{h-\rho}\le 1+R1(\beta)t\le (1+\beta)^2t,
\]
using `1+R1 t <= (1+R1)t = (1+beta)^2 t` for `t>=1`. The lower band gives `u_m-u_n >= A t/2-2E >= A/2-2E >= -rho`, so `u_n-u_m <= rho`, and
\[
  \frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=1+\frac{u_n-u_m}{u_m}\le 1+\frac{\rho}{h-\rho}\le 1+\frac{D'}{h-\rho}\le 1+R1(\beta)=(1+\beta)^2,
\]
because `rho <= D'`. Both inequalities of `(5)` follow. ∎

*Proof of 1 (necessity/sharpness).* Assume `r_traj > R1(beta)`. If `rho > 0`, set `N=2`, `u_2=h`, `u_1=h-rho=h+A/2-2E`, `u_0=u_1+D'`. Then `u_1 >= h1-rho = U0 >= gamma^{-2}`, all three values are admitted, and all band inequalities hold: pair `(0,1)` difference `D'` (upper equality), pair `(1,2)` difference `-rho=A/2-2E` (lower equality), pair `(0,2)` difference `D'-rho=2A`, inside `[A-2E, 3A+2E]`. But at `(m,n)=(0,1)`,
\[
  \frac{g_1^2}{g_0^2}=\frac{u_0}{u_1}=1+\frac{D'}{h-\rho}>1+R1(\beta)=(1+\beta)^2,
\]
so the first comparison in `(5)` fails. If `rho=0`, use `N=1`, `u_1=h`, `u_0=h+D'`; `(B)` holds at upper equality and `u_0/u_1=1+D'/h>(1+beta)^2`. ∎

*Proof of 2.* Sufficiency: `r_uni<=R1` implies `r_traj<=r_uni<=R1` for every `h>=h1` by `(6)`, then apply 1. Necessity: take `h=h1`; then `r_traj = D'/(h1-rho) = D'G = r_uni`, and the necessity construction of 1 at `h=h1` is a `T0^UV` history (its `u_1 = h1-rho=U0>=gamma^{-2}`; its `u_0 >= U0`). Thus if `r_uni>R1` that history fails comparisons. ∎

*Proof of 3.* On `T1`, every `u_k >= h`; the first comparison gives `u_m/u_n = 1+(u_m-u_n)/u_n <= 1+D't/h <= 1+R1 t <= (1+beta)^2 t`, and the second is automatic because `u_n <= u_m` (`g_m <= g_n <= (1+beta)g_n`). Sharpness: `N=1`, `u_1=h`, `u_0=h+D'` lies in `T1` and fails at `(0,1)` when `D'/h>R1`. On `T2`, increments lie in `[A/2,3A/2]`, so `u_m-u_n <= (3A/2)t` and `u_m >= u_n`; the same computation with `u_n >= h` gives the first comparison under `(3A/2)/h <= R1`, and the second is automatic. Sharpness: `N=1`, `u_1=h`, `u_0=h+3A/2` lies in `T2` and fails `u_0/u_1=1+(3A/2)/h > 1+R1=(1+beta)^2` when the threshold fails. ∎

**Remark (three quantifier levels of the same sharp edge).** The prior threads' criteria are the same edge of `(6)` read at different quantifiers: `D'<=R1(beta)(h-rho)` (fixed-`h` trajectory-sharp), `D'/(h-rho)<=R1(beta)` (repaired fixed-`h` sharpness), and `D'G<=R1(beta)` with `G=1/(gamma^{-2}+delta)` (uniform admissible envelope). Indeed `sup_{h>=h1} r_traj(h) = r_traj(h1) = r_uni`, so "uniform iff" and "fixed-`h` iff for every `h>=h1`" are identical. This resolves the apparent conflict between the uniform-envelope "iff `D'G<=R1`" and the fixed-`h` "iff `D'/(h-rho)<=R1`": both are correct, at `h=h1` and at general `h` respectively.

---

## 3. Sharpness and strict-separation witnesses (`COUNTEREXAMPLE`, exact rational)

All listed parameters are exact rationals and were checked in `checks.py` (band, admissibility, envelope, comparisons, ratios). Each row exhibits the indicated strict edge or within-class sharpness threshold.

| Edge / witness | Parameters | What holds / is exhibited | What fails |
|---|---|---|---|
| `r_uni` holds, `r_old` fails | `A=1,E=2,beta=1/10,gamma^2=100/2601,h=h1=3001/100` | `D'G=50/241 <= 21/100` | `D'gamma^2=550/2601 > 21/100` |
| same, printed `gamma <= e^{-10}` scaled by `2e7` | `A=2e7,E=4e7,gamma^2=1/520200000,h1=600200000` | `4E gamma^2=800/2601<=1`, `D'G=50/241 <= 21/100` | `D'gamma^2=550/2601 > 21/100` |
| `r_uni` holds, `r_old` fails (arithmetic witness) | `A=99,E=25,beta=1/7,gamma^2=1/620,h=670=h1` | `D'/(h-rho)=397/1339 <= 15/49` | `D'gamma^2=397/1240 > 15/49` |
| `r_traj` holds at `h>h1`, `r_uni` fails at `h1` | `A=1,E=2,beta=1/10,gamma^2=1/25,h1=29,h=30` | `D'/(30-7/2)=11/53 <= 21/100`; history `(31,61/2,30)` is `T2` and passes | `D'G=11/51 > 21/100` |
| same, printed scaled by `2e7` | `A=2e7,E=4e7,gamma^2=1/500000000,h1=5.8e8,h=6e8` | `D'/(h-rho)=11/53 <= 21/100` | `D'/(h1-rho)=11/51 > 21/100` |
| `r_T1` holds, `r_traj` fails (exact an earlier working report) | `A=1,E=2,beta=1/10,gamma^2=1/25,h=29`, `u=(31,51/2,29)` | `D'/h=11/58 <= 21/100`; band+admitted hold | `D'/(h-rho)=11/51 > 21/100`; at `(0,1)`, `u_0/u_1=62/51 > 121/100` |
| `r_T2` holds, `r_T1` fails | `A=1,E=2,beta=1/10,gamma^2=1/16,h=21` | `(3A/2)/h=1/14 <= 21/100`; `u=(45/2,21)` is `T2` and passes | `D'/h=11/42 > 21/100`; also `D'/(h-rho)=11/35>21/100` |
| same, printed scaled by `4e7` | `A=4e7,E=8e7,gamma^2=1/640000000 <= e^{-20},h=8.4e8` | `(3A/2)/h=1/14 <= 21/100` | `D'/h=11/42>21/100`, `D'/(h-rho)=11/35>21/100` |
| `T1` threshold sharp inside `T1` | `A=1,E=2,beta=1/10,gamma^2=1/16,h=26`, `u=(63/2,26)` | `u` is `T1`, band+admitted; `D'/h=11/52 > 21/100` | comparison fails: `63/52 > 121/100` |
| `T2` threshold sharp inside `T2` | `A=3e9,E=0,beta=1/7,gamma^2=1e-10<=e^{-20},h=h1=1e10`, `u=(29e9/2,1e10)` | `u` is `T2`, band+admitted; `(3A/2)/h=9/20 > 15/49` | comparison fails: `29/20=1.45 > 64/49` |
| old `T0` threshold sharp only unrestricted (`h<h1`) | `A=1,E=2,beta=1/10,gamma^2=1/9,h=9<h1=13`, `u=(29/2,9)` | band+admitted in unrestricted class; `D'gamma^2=11/18 > 21/100` | comparison fails: `29/18 > 121/100` |

Exact printed-admissible checks use `e^{20} in (4.85e8, 5.202e8)` certified by exact partial sums plus a geometric tail; hence `1/5.202e8 < e^{-20} < 1/4.85e8`, so the scaled witnesses satisfy `gamma^2 < e^{-20}` and `gamma < e^{-10}`, and `4E gamma^2 <= 1` holds in each. `checks.py` also verifies the exact implication on a rational parameter grid (including the `E=0` flat edge where `delta=0`).

---

## 4. Theorem B - actual-Wilson exact-shooting instantiation (`PROVED-CONDITIONAL`)

**Smith printed setup.** The exact-shooting trajectory `beta_N(h)` (Smith Theorem 4.8(i)-(ii)): for every depth `N >= 1` and every `h >= h1 = gamma^{-2}+2E`, there is a selected admitted history `u_0,...,u_N` with `u_N=h`, all couplings in `(0,gamma]`, and the band `(B)` (Lemma 4.3) holds. The constants `E`, `C_1`, `gamma`, `h1`, `D'` depend only on the fixed Smith/Balaban data and not on `N` or `h`; `gamma` is chosen to satisfy the printed smallness conditions

\[
  0<\gamma\le\min(\gamma_{\rm B},e^{-10}),\qquad 4E\gamma^2\le1,\qquad
  C_1\gamma^2\bigl(1+\log(1/\gamma)\bigr)^{20}\le\tfrac12 A, \tag{8}
\]
and the UV-stability conditions of Smith Proposition 4.30,
\[
  D'\gamma^2\le R1(\beta_{\rm B}),\qquad
  2E\gamma^2\le R2(\beta_{\rm B}),\qquad
  (\gamma^2+C_{\kappa_*})\gamma^4\le\theta_{\rm B}, \tag{9}
\]
with `beta_B in (0,1/7]`, `kappa_* > 6`, `theta_B > 0` printed allowances. Such `gamma` exists because every left-hand side in `(8)`-`(9)` tends to `0` as `gamma -> 0` (and `g -> g^2(1+\log(1/g))^{20}` is increasing on `(0,e^{-10}]`), so shrinking `gamma` preserves all conditions.

**Theorem B (`PROVED-CONDITIONAL` on the Smith/Balaban package).** In the Smith printed setup above, for every depth `N >= 1`, every `h >= h1`, and every `beta` with `R1(beta) >= R1(beta_B)` (in particular `beta=1/7`), the exact-shooting trajectory `beta_N(h)` satisfies

\[
  r_{\rm traj}=\frac{D'}{h-\rho}\;\le\; r_{\rm uni}=D'G\;\le\;D'\gamma^2\;\le\;R1(\beta_{\rm B})\;\le\;R1(1/7)=\frac{15}{49}. \tag{10}
\]

Consequently:
1. **Sharp all-pairs comparisons.** With `rho=max(0,2E-A/2)`, for all `0 <= m < n <= N`,
   \[
     g_n \le \Bigl(1+\frac{D'(n-m)}{h-\rho}\Bigr)^{1/2} g_m \le (1+\beta_B)(n-m)^{1/2}g_m,
     \qquad g_m \le (1+\beta_B) g_n. \tag{11}
   \]
   (`PROVED-CONDITIONAL` via Theorem A(1); no terminal floor `(F)` and no `STEP_INV` is assumed.)
2. **All three class inequalities pass automatically.** `D'/h <= R1(beta_B)` and `(3A/2)/h <= R1(beta_B)` also hold for every `h >= h1`. This does **not** assert membership of the trajectory in `T1` or `T2` (see Section 6).
3. **Power sums.** For every `nu > 2` and every `0 <= n <= N`,
   \[
     \sum_{j=0}^{n} g_j^\nu \le g_n^\nu + C_\nu g_n^{\nu-2},\qquad C_\nu=\frac{2^{\nu/2+1}}{A(\nu-2)}; \tag{12}
   \]
   the sharper exact discrete ceiling `g_n^nu + sum_{i=1}^n (h-2E+Ai/2)^{-nu/2} < g_n^nu + C_nu g_n^{nu-2}` also holds (Section 5). `nu=2` is the exact critical exponent: it diverges logarithmically with exact slope `2/A` (Theorem C(2)); `nu<2` diverges power-like. For the rewritten form `sum g^nu <= theta_B g_n^{nu-6}`, the right side is uniformly bounded in `h` iff `nu >= 6`; `kappa=6` is the least integer sufficient, and printed `kappa_* > 6` / `kappa_* >= 7` are convenient sufficient choices, not sharp.
4. **Sharp `n0`.** With `n0 = ceil(8E/A)`, for all `m=N-k >= n0`,
   \[
     u_k \ge h+\tfrac14 A m \quad\Longleftrightarrow\quad g_k^2 \le \frac{1}{h+\tfrac14 A(N-k)}; \tag{13}
   \]
   `(13)` fails for `m<n0` on an explicit `T0^UV` history and `n0=ceil(8E/A)` cannot be lowered from the band (Theorem C(1)). The `T2` upgrade `n0=1`/all-window bound requires `T2` membership (`STEP_INV`), which is `OPEN` (Section 6).

*Proof of (10).* By Lemma 1, `h-rho >= h1-rho = U0 = 1/G`, so `D'/(h-rho) <= D'G`; by `(3)`, `G <= gamma^2` (strict unless `delta=0`), so `D'G <= D'gamma^2`; then `(9)` and monotonicity of `R1` on `beta>0` give `D'gamma^2 <= R1(beta_B) <= R1(1/7)=15/49`. Theorem A(1) with `beta=beta_B` (or `1/7`) now yields `(11)`; Theorem A(4) gives `r_T1<=r_traj<=R1` and `r_T2<=r_T1<=R1`; `(12)` is Smith Proposition 4.38 (power sums) applied to any admitted history; `(13)` follows from `(B)` on `[k,N]` and `m>=n0`: `u_k >= h+Am/2-2E >= h+Am/4` iff `Am/4 >= 2E`. ∎

**Minimal missing lemma.** Under the qualified frontier of the conditional existence chain, i.e. `BAL_print + {B5,B6}_reading + SMITH_§4.5 + SMITH_§5-11 + R47` (the first four not fully line-audited; `R47` being the reading that the large-field theorem uses the Proposition 4.30 package, in particular the lower half of `(0.31)` only on windows `m >= n0`, in place of the literal two-sided bound at every step), Theorem B gives the actual-Wilson instantiation of C13-L4 with **no additional C13-L4-specific lemma**. The single failing source lemma on the path remains `R47` (a reading explicitly not a printed theorem; its last-`n0-1` window deficit is `2E-Am/4>0`, so DS1/DS2 alone cannot supply the missing lower window bound). In particular the previously suggested extra inputs are not needed: the terminal floor `(F)` is not needed for the all-pairs comparison (automatic floor `h-rho` suffices); `STEP_INV` is not needed except for `n0=1`; and no numerical bound on `E` is needed for the existence/uniform-in-`h` statements or for the inequalities `(10)`-`(13)`. A certified numerical upper bound on `E` (and the other unprinted fixed constants) would only be needed to name explicit numerical values of `n0=ceil(8E/A)` and an explicit admissible `gamma`; this is an evaluation gap, not a logical gap. Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and Clay remain `OPEN`.

---

## 5. Theorem C - sharp `n0=8` and `nu=2` witnesses inside the sharpened `T0^UV` class (`PROVED`)

The earlier sharp `n0` witness at `A=E=1,h=6` has `D'/(h-rho)=7/9 > 15/49`, so it is not a witness inside the sharpened criterion class. The following new witness is.

Take `A=1`, `E=1`, `beta=1/7`, `gamma=1/2` (`gamma^{-2}=4`), `h=13`. Then `h1=6 <= h`, `4E gamma^2=1 <= 1`, `rho=3/2`, `D'=7/2`, `h-rho=23/2`, `U0=9/2`, `G=2/9`, and

\[
  r_{\rm traj}=\frac{7/2}{23/2}=\frac{7}{23}\le\frac{15}{49}=R1(1/7),
  \qquad
  r_{\rm uni}=\frac{7/2}{9/2}=\frac79>\frac{15}{49}. \tag{14}
\]

Thus a `T0^UV` history at `h=13` satisfies the sharp fixed-`h` criterion while the uniform worst-case `h1` criterion fails; this also shows directly that `(10)`'s `r_traj <= r_uni` can be strict.

**Clamped extremal.** For integer `m >= 1` put

\[
  w_j := h+\max\bigl(0,\tfrac12 j-2E\bigr) = 13+\max(0,\tfrac12 j-2),\qquad
  u_k := w_{m-k}\quad (0\le k\le m). \tag{15}
\]

Then `u` is in `T1 subset T0^UV`: `u_k >= h=13`, `u_N=h`, `u_j >= 13 >= gamma^{-2}=4`, increments are `0` or `A/2`, and the band `(B)` holds (for `j_2>j_1` the difference `w_{j_2}-w_{j_1}` is `0` in the clamped region `j<=4E/A=4`, or at least `A(j_2-j_1)/2-2E`; the upper band follows from `<=A(j_2-j_1)/2 <= 3A(j_2-j_1)/2+2E`; envelope `(E)` holds since `h=13 >= 4E=4`). Since `T1 subset T0^UV`, Theorem A(1) and `(14)` give all comparisons for every `m`.

1. **Sharp `n0 = ceil(8E/A) = 8` inside the sharpened class.** The terminal window gap is `w_m - h = max(0, m/2 - 2)`. For `m=1,...,7` this equals `0,0,0,0,1/2,1,3/2`, strictly below `m/4 = 1/4,1/2,3/4,1,5/4,3/2,7/4`; at `m=8` it equals `2 = 8/4`; for `m>=8`, `m/2-2 >= m/4`. Hence the bound `u_{N-m} >= h + (A/4)m` fails for all `m < n0=8` and holds for all `m>=8` on a single `T1 subset T0^UV` history satisfying `D'/(h-rho)=7/23 <= 15/49`. Thus `n0=ceil(8E/A)` is sharp even after restricting to the sharpened criterion class. (`checks.py` verifies `(15)` for `N=1..12`, including band, floor, admissibility, comparisons and the strict shortfalls for `m=1..7`.)

2. **Exact `nu=2` logarithmic divergence with slope `2/A=2` inside the sharpened class.** For `(15)` at `h=13`, explicitly `w_j=13` for `0<=j<=4` and `w_j=11+j/2=(22+j)/2` for `j>=5`. Therefore, for `m>=5`,
   \[
     L_m:=\sum_{j=0}^{m-1} g_{N-j}^2=\sum_{j=0}^{m-1}\frac{1}{w_j}
     =\frac{5}{13}+\sum_{j=5}^{m-1}\frac{2}{22+j}
     =\frac{5}{13}+2\bigl(H_{m+21}-H_{26}\bigr), \tag{16}
   \]
   with `H_n=sum_{r=1}^n 1/r`. Since `H_{m+21}=ln(m+21)+gamma_E+O(1/m)`, `L_m=2 ln m + O(1)`: the divergence is logarithmic with exact slope `2/A=2`. The matching upper bound from Smith Proposition 4.38 (`sum_{j=k}^{n-1} g_j^2 <= (2/A) ln(1+A(n-k)g_n^2)`) gives the same slope. `checks.py` certifies `(16)` exactly as rationals for `m=5,10,50,100,300` and `m=100,1000` (`L_1000-L_100 = 4.258221...` versus `2 ln(1021/121)=4.265495...`, difference `0.007`; `L_m-2ln(m+21)` is stable at `-6.16` to `0.007` over the decade). Thus `nu=2` is the exact critical exponent in `T0^UV` (and `T1`), and `nu<2` diverges power-like; `nu>2` is controlled by `(12)`.

3. **Exact discrete power-sum ceiling inside the sharpened class.** The lower-edge history `u_N=h=13`, `u_{N-i}=h-2E+(A/2)i=11+i/2` (`i>=1`, `N=8`) is `T0^UV` (with negative first increment `-rho=-3/2`, so not `T1`), satisfies the sharp criterion `D'/(h-rho)=7/23 <= 15/49`, and attains the discrete ceiling
   \[
     \sum_{j=0}^{N}g_j^\nu=h^{-\nu/2}+\sum_{i=1}^{N}\Bigl(h-2E+\tfrac{A}{2}i\Bigr)^{-\nu/2}
     < h^{-\nu/2}+C_\nu h^{1-\nu/2} \tag{17}
   \]
   exactly for `nu=4,6,8` (`checks.py`). This connects the sharp discrete power-sum ceiling thread to the sharpened criterion class: the ceiling is attained by a history that passes the sharp fixed-`h` criterion, so the strict improvement over Smith's `C_nu` bound is not lost by restricting to `T0^UV`.

---

## 6. Errata, adjudications, and remaining OPEN items

**E1 (scope erratum to the three-class phase-diagram report's `T0` row and §7 threshold).** The claim that `D'gamma^2 <= R1(beta)` is the sharp `T0` threshold (and "necessary and sufficient on admitted band histories") is valid only for the larger unrestricted-terminal band class without `h >= h1` (witness `(29/2,9)` at `h=9<h1=13`). On the UV-admissible class `h >= h1` used for actual Wilson, `D'gamma^2 <= R1` is sufficient but **not necessary**; the sharp fixed-`h` criterion is `D'/(h-rho) <= R1` and the sharp uniform criterion is `D'G <= R1` (Theorem A). Exact witness: `A=99,E=25,beta=1/7,gamma^2=1/620,h=670=h1` has `D'gamma^2=397/1240 > 15/49` but `D'/(h-rho)=397/1339 <= 15/49`. The prior report's own §7 note that the `T0` threshold depends on the unprinted `E` remains true for the explicit value of `gamma`, but its logical role is superseded: the sharp criterion is strictly weaker and, by Theorem B, automatically satisfied for the exact-shooting trajectory under printed `(9)` for every `h >= h1`.

**E2 (supersession of the "minimal missing lemma `(F)`" claim).** The claim that the terminal floor `(F): u_k >= h` for all `k` is the exact datum making the terminal-`h` form valid for all pairs is superseded by the repaired fixed-`h` criterion: `(B)` alone gives the automatic sharp floor `u_k >= h-rho` (indeed `h+A(N-k)/2-2E`), and under `D'/(h-rho) <= R1` all-pairs comparisons hold with no floor premise. `(F)` is strictly stronger (it defines `T1`; witness `u=(18,18)` at `A=E=1,gamma=1/4` is `T1` but not `T2`), sufficient but not necessary. Accordingly `(F)` is not the minimal missing lemma for actual-Wilson instantiation; the minimal remaining source input is the `R47` reading / qualified Smith-Balaban frontier (Section 4).

**E3 (T2 membership / `STEP_INV` remains OPEN; `n0=1` conditional only).** The line-locked source obstruction and model-class counterexample to step invariance (`b_j` not equal across steps in the audited definitions; 1D quartic block-spin `b_0=0.236110922647` vs `b_1=1.112350097476`) leave the `T2` premise `STEP_INV` unsupported. Consequently actual-Wilson `T2` membership is `OPEN`, and the `T2`-exclusive conclusions (`n0=1`, all-window bound, `E`-cancellation in the comparison threshold as a class statement) are `PROVED-CONDITIONAL` on `STEP_INV` only and are not used in Theorem B. The `T2` algebraic threshold `(3A/2)/h <= R1` itself holds automatically along the exact-shooting trajectory by Theorem B(2), but membership in `T2` is not claimed.

**E4 (notation and constant locks).** The transient `E` in `|B_n-nA| <= E` (Smith Theorem 4.24 / DS2) is a different constant from the consumer-ledger clustering seed `E` (Hypothesis 10.16, `E_HYP`/`E_SEED`); they must not be identified in `n0=ceil(8E/A)`, `D'=3A/2+2E`, or `rho/h`. `beta_B in (0,1/7]`, `kappa_* > 6` (printed CRE `kappa_0 >= 7`), `theta_B > 0`, `gamma_B`, `C_1`, `E` are existential printed constants not numerically evaluated; nothing here promotes a band/conditional statement to an unconditional actual-Wilson theorem.

**E5 (not errata: reconciling the three "iff" forms).** The uniform-envelope report's "both comparisons for every such history iff `D'G <= R1`, `G=gamma^2/(1+delta gamma^2)`" and the repaired-sharpness audit's "for fixed history with terminal `h`, iff `D'/(h-rho) <= R1`" are compatible: `G^{-1}=U0=h1-rho`, so the uniform statement is the fixed-`h` statement at the worst-case `h=h1` (equivalently for all `h>=h1`). Likewise the trajectory-sharp theorem's `D' <= R1(beta)(h-rho)` is the same inequality as `D'/(h-rho) <= R1(beta)`; its sharp floor `u_n >= h-rho` is Lemma 1, and the pair-dependent refinement `u_k >= h+A(N-k)/2-2E` is a stronger form of the same band consequence, not an erratum.

**Remaining OPEN items and verdict.**
- C13-L4 algebra: **closed and sharpened** - criterion lattice, strictness, sharp `n0`, exact `nu=2`, sharp power-sum ceiling inside `T0^UV` (`PROVED` / `COUNTEREXAMPLE`, 119/0 exact checks).
- Actual-Wilson instantiation of C13-L4 algebra: **`PROVED-CONDITIONAL`** on the qualified Smith/Balaban frontier `{BAL_print, {B5,B6}_reading, SMITH_§4.5, SMITH_§5-11, R47}`; minimal failing source lemma `R47`; no new C13-L4-specific lemma.
- `OPEN`: `STEP_INV`/`T2` membership and the conditional `n0=1`; numerical values of `E`, `C_1`, `gamma`, `beta_B`, `theta_B`, `kappa_*` (explicit `n0` and explicit admissible `gamma` require a bound on `E`); actual 4D SU(2) Wilson existence, UV-OS continuum measure, mass gap, uniqueness, and Clay.

---

## 7. Reproducibility and credits

`python3 checks.py > checks.log` → **119 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic (a few explicitly labelled floating-point log sanity checks only, around `(16)`), deterministic. Sections: (1) base constants and exact identities (`R1,R2,h1-rho=gamma^{-2}+delta,G=gamma^2/(1+delta gamma^2)`, `e^20` rational bounds); (2) strict-implication witnesses `W_a`-`W_f` including printed-admissible scaled copies (`gamma <= e^{-10}`, `4E gamma^2 <= 1`); (3) within-class sharpness witnesses (T1, T2, unrestricted `T0`); (4) exact grid verification of `D'gamma^2 <= R1 => r_traj <= r_uni <= r_old <= R1`, strictness and printed-class concrete instances; (5) new `h=13` sharp `n0=8` witness for `N=1..12`, clamped extremal, power-sum bounds `nu=4,6,8`, and the lower-edge discrete ceiling `(17)` inside `T0^UV`; (6) exact rational `nu=2` partial-sum identity `(16)` and numerical log-slope sanity; (7) read-only Smith TeX anchors (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`; 11 exact substrings) that skip cleanly if the snapshot is absent.

**Credits.** A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0, including the deposited `sec03.tex` snapshot and Lean companion; T. Bałaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher-OCR/extracts cited only). Prior campaign reports (trajectory-sharp theorem, repaired sharpness audit, uniform envelope/finite-state certification, three-class phase-diagram report, sharp discrete power-sum ceiling/`kappa` report, step-invariance obstruction, independent referee replication, consumer frontier reports) are used as openings and cited by statement/constants; no external or internal code was copied. No page-image claim is made here; all source references are the read-only TeX snapshot anchors above.

**Final labels.** `PROVED`: Lemma 1, Theorem A(1)-(4), Theorem B under the Smith printed package, Theorem C(1)-(3) exact rational/analytic certificates. `COUNTEREXAMPLE`: all strict-edge witnesses, `report=(31,51/2,29)`, T1/T2/unrestricted sharpness histories, and the `STEP_INV` model-class counterexample (cited). `ERRATUM`: E1, E2 (scope/supersession), E3 status clarification, E4 notation lock. `PROVED-CONDITIONAL`: actual-Wilson instantiation on the qualified Smith/Balaban frontier; `T2` `n0=1` on `STEP_INV`. `OPEN`: `STEP_INV`/`T2` membership, numerical `E`-dependent values, actual 4D SU(2) Wilson existence, continuum, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
