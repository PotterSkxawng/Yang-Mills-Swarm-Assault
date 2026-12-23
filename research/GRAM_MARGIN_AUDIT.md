# report - R1 Red-Team Audit of Opening 20: optimized Gram margin and tower summability

**Slot:** report (Opening 20, R1 Red-Team) · **Wave:** report · **Date:** 2026-12-23 IST
**Scope:** hostile audit, exact re-derivation, corrected statements, target-margin tables, and Cor. 102 propagation for the conditional Gram closure of report / report (`SDPI_GRAM_CLOSE`), plus integration of the report external survey.
**Labels:** `PROVED` (algebra/arithmetic under displayed hypotheses), `PROVED-CONDITIONAL` (conditional on named open estimates), `QUOTE` (source statement), `ERROR` (found defect), `OPEN` (actual-Wilson analytic input).

---

## 0. Verdict at a glance

1. **The two algebraic theorems of report (tower summability, margin optimization) survive the audit**, and the central threshold
   \[
   K_1^*=\frac{n_0(1-a)^2}{16(1+a)}\quad(0\le a<1)
   \]
   is correct (`PROVED`). The key row `n_0=2,a=0,K_1=1` is exactly `m^*=2+2\sqrt2`, `u^*=3+2\sqrt2`, `K^*=4+2\sqrt2`, with certified bracket `1.857378478e-4 < ϖ_max < 1.857378478e-4` and optimized/naive ratio `8.1822967` (`PROVED` exact in `Q(√2)` plus rational Taylor certificates in `checks.py`).
2. **One material display error is confirmed in report** (`ERROR`): §0 item 3 and eq. (3.8) print the boundary-regime constant as
   `K=K_0+2K_1+4K_1(1+a)/(1-a)` and at `a=0` as `K_0+6K_1`. From `K(m)=K_0+2K_1+4uK_1/m` at `u=2,m=1-a`, the exact value is
   \[
   K_{\rm bdy}=K_0+2K_1+\frac{8K_1}{1-a},\qquad K_{\rm bdy}(a=0)=K_0+10K_1.
   \]
   report's numerical log/table used the correct formula; its displayed formula and the sentence “At `a=0`: `K=K_0+6K_1`” are wrong. The error is material for readers: at `K_1=0.1,n_0=2,a=0` the wrong formula gives `K=0.6`, `ϖ≈0.2744` instead of the exact `K=1`, `ϖ=½e^{-1}=0.18394` (49% inflation); already at `a=1/2,K_1=1` it prints `K=14` instead of `18`. **report correctly flagged this**; we confirm and fix it (our check A10-A14).
3. **report's additional “placeholder `1.836e-01`” complaint is stale for the current report `REPORT.md`** (`PROVED` by inspection and `checks.py` table): the current row `K_1=0.125,n_0=2` already prints `1.433e-01` with `K=1.25`, which is exact. Only the displayed formula/`K_0+6K_1` sentence remains to patch.
4. **Quantifier red-team on Theorem 1(c) (`ERROR` in wording, repair below).** The claim “`sup_k Γ_k<∞ iff pq>1`” and “at `pq=1`, `Γ_k≳k^{K/n_0^p}`” is **not true for every admissible sequence** `C_{B,j}≤1+K n_{j-1}^{-p}`: the constant sequence `C_{B,j}=1` is admissible and has `Γ_k=1`. What is true (`PROVED`) is the **worst-case/uniform** statement over all admissible sequences; the extremal sequence with equality `C_{B,j}=1+K/n_{j-1}^p` diverges at `pq≤1` (and for `a:=K/n_0^p=1`, `pq=1,q=1`, `∏(1+1/j)=k+1` exactly). Correct wording is in §2.2.
5. **Validity-threshold bookkeeping (`ERROR`/clarification).** The quoted Gram criterion requires the **coarse** side `n=n_{j-1}≥max(4,2K_1)`. If `j_s` is the least index with `n_j≥max(4,2K_1)`, the first certified step is `j=j_s+1` (not `j_s`): e.g. `K_1=1,n_0=2` has `n_1=4`, first certified step `j=2` (coarse side `n_1`); `K_1=4,n_0=2` has `n_2=8`, first step `j=3`; `K_1=1,n_0=4` has `n_0=4`, first step `j=1`. Also report's sentence “costing a factor `2^{j_s}` in `ℓ`” conflicts with absorbing early finite levels into `C_A,Γ` (no `ℓ` cost) and is only true if one resets `a_0'=1` when restarting at `n_{j_s}`; keeping `a_0'=2^{-j_s}a_0` keeps `ℓ=n_0a_0` unchanged, but requires a fresh base `(H1)` at `n_{j_s}`, which Cor. 166 does not supply (§4.3).
6. **No actual 4D SU(2) Wilson theorem is proved or refuted.** `(M1)` `β_0≤1+K_0/n`, `(M2)` `κ≤K_1/n`, and uniform tower control of the intermediate non-Wilson laws remain `OPEN`. Theorems 1-2 are `PROVED` algebra optimizing the conditional Gram criterion, and the resulting `BP`/gap statements are `PROVED-CONDITIONAL` (`OPEN` actual Wilson). The report external survey changes none of these input statuses (§5).

---

## 1. Pinned source statements audited (`QUOTE`)

From `SDPI_GRAM_CLOSE` (report) and report:
- At a dyadic step with coarse side `n` and `n'=2n`, assume
  \[
  \alpha\le C_A^0-m\ (m>0),\qquad
  \beta_0\le1+\frac{K_0}{n},\qquad
  \kappa\le\frac{K_1}{n},
  \]
  with `m,K_0,K_1` independent of `n,L`. Then for all `n≥max(4,2K_1)` (and `β≤2`, `α≤C_A^0`),
  \[
  S(n',n;C_A^0,C_B)\quad\text{holds with}\quad
  C_B=1+\frac{K(m)}{n},\qquad
  K(m)=K_0+2K_1+\frac{4C_A^0K_1}{m}.
  \tag{1.1}
  \]
  Along `n_j=2^j n_0`, `∏_{j=1}^k C_{B,j}≤exp(2K/n_0)` (`PROVED-CONDITIONAL` in report).
- report's **Theorem 1** (tower summability): for `n_j=2^j n_0` and `C_{B,j}≤1+K_j n_{j-1}^{-p_j}` with `p_j≥p>0,K_j≤K`,
  \[
  \Gamma_k:=\prod_{j=1}^k C_{B,j}
  \le\exp\!\Big(\frac{K n_0^{-p}}{1-2^{-p}}\Big)
  \qquad(\forall k).
  \tag{1.2}
  \]
  For a polynomial tower `n_j=n_0(j+1)^q`, the sharp worst-case summability threshold is `pq>1`.
- report's **Theorem 2** (margin optimization): put `u=1+a+m`, `a≥0`, optimize `m>0`; threshold `K_1^*=n_0(1-a)^2/[16(1+a)]` for `0≤a<1`; boundary case `K_1≤K_1^*` uses `u=2,m=1-a`; interior case uses `c=8(1+a)K_1/n_0`, `m^*=(c+\sqrt{c^2+4c(1+a)})/2`, `u^*=1+a+m^*`, and `ϖ_max=min(1/2,1/u^*)exp(-2K(m^*)/n_0)`.
- **Cor. 102 (`QUOTE`, One Cube/v7):** if `(H1)` holds at the base `BP(n_0,1/2)` and the dyadic tower satisfies `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for `1≤j≤k` with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ`, then
  \[
  BP(n_k,\varpi),\qquad \varpi=\frac{\min(1/2,1/C_A)}{\Gamma}.
  \tag{1.3}
  \]
  Repaired Theorem A′/B2 gives official gap `m_*=16ϖ/(625e^2ℓ)` and improved `m_*^{imp}=ϖ/(16e^2ℓ)=(625/256)m_*` (`625/256=2.44140625`), conditional on `(H2)_diag`, diagonal limit and renormalization/AC regularity (`OPEN`).

---

## 2. Exact re-derivation and audit of the two theorems

### 2.1 Theorem 2 (`PROVED` with corrected boundary display)

Write `u_0=1+a`, `u=u_0+m≥u_0`. For `u≥2`,
\[
\frac{d}{dm}\log\varpi(m)=-\frac1u+\frac{8u_0K_1}{n_0m^2},
\]
so the stationarity equation is `m^2=c(m+u_0)`, `c=8u_0K_1/n_0`, with unique positive root
\[
m^*=\frac{c+\sqrt{c^2+4cu_0}}2.
\tag{2.1}
\]
The derivative is positive below `m^*` and negative above (`PROVED`). For `u<2`, `min(1/2,1/u)=1/2` and `K(m)` is strictly decreasing in `m`, so the objective increases up to `u=2`. For `0≤a<1` the boundary-vs-interior equality `m^*=1-a` is equivalent to `c=(1-a)^2/2`, i.e.
\[
K_1^*=\frac{n_0(1-a)^2}{16(1+a)}\quad(0\le a<1).
\tag{2.2}
\]
For `a≥1` (`u_0≥2`), there is no boundary regime and the optimum is interior for every `K_1>0` (at `K_1=0`, `u=u_0` in the limit). These claims were checked exactly with rational derivative numerators for grids of `(n_0,a)` and with an independent golden-section search on all 11 report table rows (`checks.py` A1-A15; max relative discrepancy `<2×10^{-10}`).

**Corrected boundary regime** (`K_1≤K_1^*`, `0≤a<1`): `u=2`, `m=1-a`, and
\[
K_{\rm bdy}=K_0+2K_1+\frac{4\cdot2\cdot K_1}{1-a}
=K_0+2K_1+\frac{8K_1}{1-a},
\qquad
\varpi_{\max}=\frac12\exp\!\Big(-\frac{2K_{\rm bdy}}{n_0}\Big).
\tag{2.3}
\]
At `a=0`: `K_1^*=n_0/16`, **`K_bdy=K_0+10K_1`** (not `K_0+6K_1`). The printed report formula `K_0+2K_1+4K_1(1+a)/(1-a)` equals `K_0+6K_1` at `a=0` and `K_0+14K_1` at `a=1/2`, versus the correct `K_0+10K_1` and `K_0+18K_1` (`checks.py` A10-A14). This is a pure display/algebra erratum: report's `checks.py`, log and numerical table use `K(m)` directly and are correct.

**Certified exact key row** (`K_0=0,K_1=1,n_0=2,a=0`): in `Q(√2)`,
`m^*=2+2√2`, `u^*=3+2√2`, `K^*=4+2√2`, `u^*/m^*=(1+√2)/2`; exact checks A7-A9. Certified rational intervals from Taylor bounds (`checks.py` B1-B6):
\[
4.82842712474618<m^*<4.82842712474620,\quad
5.82842712474618<u^*<5.82842712474620,
\]
\[
6.82842712474618<K^*<6.82842712474620,\quad
1.8573784781172\times10^{-4}<\varpi_{\max}<1.8573784781173\times10^{-4}.
\]
Naive fixed target `u=2` gives `K=10`, `ϖ=½e^{-10}=2.269996488×10^{-5}`, and the optimized ratio is
\[
\frac{\varpi_{\max}}{\varpi_{\rm naive}}=8.18229670325\ldots
\]
(consistent with report's rounded `8.18×`). At the threshold `K_1=1/8,n_0=2,a=0`, `K=5/4` exactly and `ϖ=½e^{-5/4}=0.1432524...`.

**Reproduced table** (`checks.py` A15; `m_imp=ϖ/(16e²n_0)` with `ℓ=n_0`, `a_0=1`; all comparisons independent golden search PASS):

| `K_0` | `K_1` | `n_0` | `a` | `K_1*` | `m_opt` | `u_opt` | `K_opt` | `ϖ_max` | `m_*^imp` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.00 | 2 | 0 | 0.125 | 1.000 | 2.000 | 0.000 | `5.000000e-01` | `2.1146e-03` |
| 0 | 0.10 | 2 | 0 | 0.125 | 1.000 | 2.000 | 1.000 | `1.839397e-01` | `7.7792e-04` |
| 0 | 0.125 | 2 | 0 | 0.125 | 1.000 | 2.000 | 1.250 | `1.432524e-01` | `6.0585e-04` |
| 0 | 0.25 | 2 | 0 | 0.125 | 1.618 | 2.618 | 2.118 | `4.593823e-02` | `1.9428e-04` |
| 0 | 1.00 | 2 | 0 | 0.125 | 4.828 | 5.828 | 6.828 | `1.857378e-04` | `7.8553e-07` |
| 0 | 1.00 | 4 | 0 | 0.250 | 2.732 | 3.732 | 7.464 | `6.415690e-03` | `1.3567e-05` |
| 0 | 2.00 | 4 | 0 | 0.250 | 4.828 | 5.828 | 13.657 | `1.857378e-04` | `3.9276e-07` |
| 0 | 4.00 | 2 | 0 | 0.125 | 16.944 | 17.944 | 24.944 | `8.183037e-13` | `3.4608e-15` |
| 1 | 1.00 | 2 | 0 | 0.125 | 4.828 | 5.828 | 7.828 | `6.832914e-05` | `2.8898e-07` |
| 0 | 1.00 | 2 | 0.5 | 0.020833 | 7.243 | 8.743 | 6.828 | `1.238252e-04` | `5.2369e-07` |
| 0 | 1.00 | 2 | 1.0 | - | 9.657 | 11.657 | 6.828 | `9.286892e-05` | `3.9276e-07` |

### 2.2 Theorem 1 and quantifier repair (`PROVED` after restatement)

**(a) Dyadic bound.** With `C_{B,j}≥1`, `p_j≥p>0`, `K_j≤K`, `0≤k≤∞`,
\[
\Gamma_k\le\prod_{j=1}^k\exp(K n_{j-1}^{-p})
=\exp\!\Big(K n_0^{-p}\sum_{j=0}^{k-1}2^{-pj}\Big)
\le\exp\!\Big(\frac{K n_0^{-p}}{1-2^{-p}}\Big).
\tag{2.4}
\]
For `p=1` this is `exp(2K/n_0)` (`PROVED`). At `K=1,n_0=2,p=1`, the exact 40-term rational partial product is `2.3842310290... < e=2.718281828... <` upper bound (`checks.py` C1-C3).

**(b) General summability.** If `S_*:=Σ_j K_j/n_{j-1}<∞`, then `Γ_k≤exp(S_*)` (`PROVED`).

**(c) Polynomial tower - corrected quantifier statement (`PROVED`).** Let `n_j=n_0(j+1)^q`, `p,q>0`, and let
\[
\mathcal C_{p,q}:=\Big\{ (C_{B,j})_{j\ge1}: 1\le C_{B,j}\le1+\frac{K}{n_0^p j^{pq}}\ \forall j\Big\}.
\]
Then
\[
\sup_{(C_{B,j})\in\mathcal C_{p,q}}\ \sup_{k\ge1}\Gamma_k<\infty
\quad\Longleftrightarrow\quad pq>1.
\tag{2.5}
\]
For `pq=1`, the **extremal** sequence `C_{B,j}=1+K/(n_0^p j)` has `Γ_k` growing like `k^{K/n_0^p}` (exactly `k+1` for `K/n_0^p=1`; `checks.py` C4, C8); for `pq<1` it grows at least as a positive power of `k`. At `pq=1` the sum is `H_k~log k`; at `pq<1`, `Σj^{-pq}~k^{1-pq}/(1-pq)`. The original report phrase “`sup_k Γ_k<∞` iff `pq>1`” is false without the `sup` over admissible sequences: `C_{B,j}=1` always gives `Γ_k=1` (`COUNTEREXAMPLE` to the literal wording; `checks.py` C5). No application changes, since the intended use is the uniform worst-case bound.

**(d) Scope vs Cor. 102.** Cor. 102 as quoted is a **dyadic** (`b=2`) tower theorem. The polynomial-tower frontier (2.5) is an auxiliary generalization for towers with `n_j∝j^q` (non-dyadic block factors); it does **not** replace or alter the dyadic Cor. 102 constants. Plugging `p=1,q=∞` (dyadic) into (2.4) recovers `exp(2K/n_0)`.

---

## 3. Findings ledger (red-team)

| # | Finding | Status / effect | Repair / location |
|---:|---|---|---|
| 1 | report §0(3), eq. (3.8): boundary `K` printed `K_0+2K_1+4K_1(1+a)/(1-a)`, at `a=0` `K_0+6K_1` | `ERROR` (material display algebra; logs/table used correct `K(m)`) | Use `K_bdy=K_0+2K_1+8K_1/(1-a)`, `K_bdy(a=0)=K_0+10K_1`; §2.1; checks A10-A14 |
| 2 | report Theorem 1(c): “`sup_k Γ_k<∞ iff pq>1`” / “`Γ_k≳k^{K/n_0^p}`” for every sequence | `ERROR` in quantifier wording; constant sequence `C_B=1` is counterexample | Replace with worst-case `sup` over admissible sequences; §2.2; checks C4-C8 |
| 3 | report validity threshold `j_start=min{j:n_j≥n_start}` used as if first certified step; printed “`K_1=1,n_0=2→j_start=4?`” | `ERROR`/typo: first certified step uses coarse `n_{j-1}`, so it is `j_s+1`; `n_start=4,j_s=1,j_first=2` | §4.3; checks D1-D4 |
| 4 | report “costing a factor `2^{j_s}` in `ℓ`” for large `K_1` | `ERROR`/scope: absorption of early finite levels adds only finite `C_A,Γ` factors, no `ℓ` cost; keeping `a_0'=2^{-j_s}a_0` keeps `ℓ`; only resetting `a_0'=1` gives `2^{j_s}` factor | §4.3; checks D6 |
| 5 | report says report §3.2 has placeholder `1.836e-01` at `K_1=0.125` | Not present in current report `REPORT.md` (row is `1.433e-01`, `K=1.25`, correct); stale audit item | No action on current file; note for errata |
| 6 | Threshold `K_1*`, optimizer `m*`, key row exact values, `8.18×`, `625/256` ratio | `PROVED`/verified; no error | §2.1; checks A1-A15, B1-B6, F1-F7 |
| 7 | Actual-Wilson `(M1),(M2),(M3)` or intermediate tower bounds | `OPEN`; no counterexample or proof found here | §6 |
| 8 | External report claims (3D Lean, strong-coupling area law, rational certificates, purity), no 4D weak-coupling `H2` input | `QUOTE`/`CLAIMED` as per report; no effect on the open inputs | §5; credit lines §7 |

---

## 4. Propagation to Cor. 102, validity start, and target margins

### 4.1 Corrected conditional propagation (`PROVED-CONDITIONAL`)

Assume at every certified dyadic step `n_j=2^j n_0` the earlier working reports Gram hypotheses `(M1)` `β_0≤1+K_0/n_{j-1}`, `(M2)` `κ≤K_1/n_{j-1}`, `(M3)` `α≤1+a` (with `a≥0`, `K_0,K_1,a` uniform, `n_{j-1}≥max(4,2K_1)`). Set `(m_opt,u_opt,K_opt)` by §2.1 (with the corrected `K_bdy` in the boundary case), and
\[
C_{A,j}=u_{\rm opt},\qquad
C_{B,j}=1+\frac{K_{\rm opt}}{n_{j-1}}\quad\text{for certified }j.
\]
Then each certified split inequality `S(n_j,n_{j-1};u_opt,1+K_opt/n_{j-1})` holds, and along the full dyadic tower (`j=1..k`)
\[
\Gamma_k=\prod_{j=1}^k C_{B,j}
\le\exp\!\Big(\frac{2K_{\rm opt}}{n_0}\Big)=:\Gamma_\infty,
\tag{4.1}
\]
so Cor. 102 gives
\[
BP(n_k,\varpi_{\max}),\qquad
\varpi_{\max}=\min\!\Big(\frac12,\frac1{u_{\rm opt}}\Big)
\exp\!\Big(-\frac{2K_{\rm opt}}{n_0}\Big),
\tag{4.2}
\]
and the conditional gap rates
\[
m_*^{\rm imp}=\frac{\varpi_{\max}}{16e^2\ell},\qquad
m_*=\frac{16\varpi_{\max}}{625e^2\ell}=\frac{256}{625}m_*^{\rm imp}.
\tag{4.3}
\]
For the key row `K_0=0,K_1=1,n_0=2,a=0`, certified Cor. 102 values (`checks.py` D5, B3, B6): `Γ∞=exp(4+2√2)=923.7367466...`, `ϖ_max=1.857378478e-4`, `m_imp(ℓ=2)=7.8553e-7` (official `m_*=3.2175e-7`), matching the direct optimum. `PROVED-CONDITIONAL` on `(M1)-(M3)`; actual Wilson remains `OPEN`.

### 4.2 Required `(K_0,K_1)` thresholds for target `ϖ` (`PROVED` arithmetic)

At `n_0=2,a=0,K_0=0`, target `ϖ_target` gives a maximum admissible `K_1`. In the boundary regime (`K_1≤K_1*=1/8`), the exact closed form is
\[
K_1^{\rm bdy}(\varpi)= \frac{(n_0/2)\log(1/(2\varpi))-K_0}{2+8/(1-a)}
\xrightarrow[n_0=2,a=0,K_0=0]{}\frac{\log(1/(2\varpi))}{10},
\]
valid iff `K_1^bdy≤K_1^*`; the crossover target is `ϖ_c=½e^{-5/4}=0.1432524...`. Below `ϖ_c`, the interior optimizer gives a **larger** allowable `K_1` than the boundary closed form (e.g. target `0.1`: `0.162229` exact interior vs boundary-formula `0.160944`; target `1e-3`: `0.757044` vs `0.62146`; target `1e-6`: `1.787430` vs `1.31218`). Table from `checks.py` E1:

| target `ϖ` | `K_1` max (`n_0=2,a=0,K_0=0`) | regime |
|---:|---:|---|
| 0.25 | 0.069315 | boundary |
| 0.20 | 0.091629 (`=ln(5/2)/10`) | boundary |
| 0.1432524 (`ϖ_c`) | 0.125000 (`=K_1*`) | crossover |
| 0.10 | 0.162229 | interior |
| 0.05 | 0.240042 | interior |
| 0.01 | 0.441111 | interior |
| `1e-3` | 0.757044 | interior |
| `1e-4` | 1.091083 | interior |
| `1e-6` | 1.787430 | interior |

Equivalently, at `K_1=1,n_0=2,a=0` (`checks.py` E2/E4/E5): `K_0^max(1.8574e-4)≈0`; `K_0^max(1e-4)=0.619166` (so `K_0=0` feasible, `K_0=1` not); `K_0^max(1e-5)=2.921751`. The elementary `K_0=0.619`-level target is still far from any proved weak-coupling bound: `(M1)/(M2)` are `OPEN`.

### 4.3 Validity start and early-level accounting (`PROVED` / correction)

Gram closure (1.1) is certified for step `j` only when the coarse side `n_{j-1}≥n_start:=max(4,2K_1)`. Let `j_s:=min{j≥0:n_j≥n_start}`; then the first certified step is `j_first=j_s+1`:

| `K_1` | `n_0` | `n_start` | `j_s` | first certified step `j_first` |
|---:|---:|---:|---:|---:|
| 1 | 2 | 4 | 1 (`n_1=4`) | 2 (coarse `n_1=4`) |
| 4 | 2 | 8 | 2 (`n_2=8`) | 3 (coarse `n_2=8`) |
| 1 | 4 | 4 | 0 (`n_0=4`) | 1 (coarse `n_0=4`) |
| 1/8 | 2 | 4 | 1 (`n_1=4`) | 2 |

For the earlier steps `j≤j_s`, one must separately supply finite split constants `(C_{A,j},C_{B,j})` (they are finitely many levels). If available, Cor. 102 absorbs them into
\[
C_A=\max(u_{\rm opt},\max_{j\le j_s}C_{A,j}),\qquad
\Gamma=\Big(\prod_{j\le j_s}C_{B,j}\Big)\exp\!\Big(\frac{2K_{\rm opt}}{n_0}\Big),
\tag{4.4}
\]
with `ℓ=n_0a_0` **unchanged**; there is no inevitable `2^{j_s}` loss in the rate. If instead one restarts a fresh dyadic tower at `n_0'=n_{j_s}`:
- keeping `a_0'=2^{-j_s}a_0` keeps `ℓ'=n_0'a_0'=ℓ` and improves the Gram threshold `K_1^*∝n_0'`, but needs a fresh base `(H1)` `BP(n_{j_s},1/2)` not supplied by Cor. 166;
- resetting `a_0'=1` makes `ℓ'=2^{j_s}ℓ`, which is the only sense in which a `2^{j_s}` penalty in `m_imp` occurs; this is a normalization choice, not forced by Cor. 102.

For `K_1=1,n_0=2` (`j_s=1`), skipping step 1 halves the dyadic exponent from `2K^*/n_0` to `K^*/n_0`; absorbing an early `C_{B,1}` multiplies `Γ` by that finite factor (`checks.py` D6). The report text “for large `K_1`, the usable tower must start later, costing a factor `2^{j_s}` in `ℓ`” should be replaced by this precise statement.

### 4.4 Margins vs naive targets (`PROVED` arithmetic)

Optimized vs naive fixed `u=2` (`C_A^0=2`, `m=1-a`) at `ϖ` level:

| `K_0` | `K_1` | `n_0` | `a` | `K_opt` | `m_opt` | `K_naive(u=2)` | `ϖ_opt/ϖ_naive` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.10 | 2 | 0 | 1.000 | 1.000 | 1.000 | 1.0000 |
| 0 | 0.125 | 2 | 0 | 1.250 | 1.000 | 1.250 | 1.0000 |
| 0 | 0.25 | 2 | 0 | 2.118 | 1.618 | 2.500 | 1.1193 |
| 0 | 1.00 | 2 | 0 | 6.828 | 4.828 | 10.000 | **8.1823** |
| 0 | 1.00 | 4 | 0 | 7.464 | 2.732 | 10.000 | 1.9043 |
| 0 | 2.00 | 4 | 0 | 13.657 | 4.828 | 20.000 | **8.1823** |
| 1 | 1.00 | 2 | 0 | 7.828 | 4.828 | 11.000 | **8.1823** |
| 0 | 1.00 | 2 | 0.5 | 6.828 | 7.243 | 18.000 | **16260.72** |

(`checks.py` F1-F7.) The optimization is inactive below `K_1*` (ratio 1), gives `8.18×` at the key `a=0` row, and is dramatic for `a>0` because the naive margin `m=1-a` shrinks (`K_naive=K_0+2K_1+8K_1/(1-a)` diverges as `a→1`), while the optimized interior margin grows. At `K_1=1,n_0=2,a=0`, naive `ϖ=½e^{-10}=2.2700e-5` gives `m_imp=9.60e-8`, optimized `m_imp=7.855e-7`. For comparison only (different objects): Smith's direct-chain gap constant is `log(3425/3416)=0.002631196` (`QUOTE`), which is `3349.6×` the key-row `m_imp(ℓ=2)` and `2898.98×` the report FT-W transfer-gap threshold `7.6275`; these ratios do not imply any logical relation.

---

## 5. Integration of report external survey and scope comparison

All external items below are `QUOTE`/`CLAIMED` exactly as triaged in report (`the working archive`, snapshot 2026-12-23 04:20Z); none was replayed here and none supplies a 4D weak-coupling input to `(M1)-(M3)`:
- **Official state:** Clay page still “Unsolved” (`QUOTE`); KITP 3rd/4th statements validate the formal existence statement but record no uniqueness/mass gap; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed (isolated/second-party rerun; Alpöge-Sussman build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential, no mass gap). Credit Shoal, issue numbers, and `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files/9,508 blobs; Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap). Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (license none: cite only, do not copy; 12,591 Lean files).
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; Bharat G. Srivats): README-claimed Lean 4 machine-checked Wilson area law and exponential clustering at **strong coupling**, `SU(N)`, every `d≥2`, `4n|β_W|<1`, 664 theorems, zero `sorry`, axiom gate; its `YMStatement`/`YMReview` explicitly says it is not the Clay problem. **Scope comparison (`PROVED` arithmetic, `checks.py` G1-G2):** the theorem's regime is `|β_W|<1/(4n)`, i.e. `<1/8` at `n=2` and `<1/64` at `n=16`, while the weak-coupling Cor. 166/Smith tuning reaches `β_k` up to `k+2` and `h≥e^{20}≈4.85×10^8`; the regimes are disjoint. It is a reusable strong-coupling Lean/CI template only, not a proof of `(M1)/(M2)` and not a bound on `α,β_0,κ`.
- **Yi Yu, Zenodo 25530047** (no licence listed: cite only; unrefereed, AI agents): certified SU(3) plaquette bounds at `β=6` via exact rational certificates and two independent checkers, fixed spacing, no continuum/gap. This motivates our exact rational certificates (`Q(√2)` identities and Taylor-enclosed rational intervals in `checks.py` §A-B); it is not a 4D SU(2) Wilson or Gram-closure input.
- **Adjacent 3D/other works:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs full Lean, not pure 4D YM), Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, AI-generated unverified), rStation #2/#4/#10/#11 (AI-generated, unrefereed, strong-coupling/LSI/purity claims only), Grover arXiv:2611.07400 / an external public claim Haldane purity bootstrap, arhancanli/yang-mills-mass-gap (no licence; WIP conditional reduction, threshold 0.058, no mass gap), Misumi arXiv:2612.00849 (`R²×T²` `'t Hooft flux`, not `R⁴`), Piazza-Shen arXiv:2610.35286 (2D LSI all couplings), Shen arXiv:2611.39042 (anisotropic semi-strong), Nissim arXiv:2510.22788 (U(N) large-N). None alters `OPEN` status of `(M1)-(M3)` or provides a certified weak-coupling `β_0,κ` bound.
- **Survey conclusion adopted:** “No new external estimate closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`; all remain OPEN.” Our audit adds no actual-Wilson claim; the only public-safe deliverables are the corrected conditional algebra, the target tables, and the red-team errata.

---

## 6. Limitations and non-claims

1. **No 4D SU(2) Wilson proof or refutation.** Theorems 1-2 are elementary algebraic optimizations of a conditional Gram criterion. `(M1)` (`β_0≤1+K_0/n` for all coarse `g`), `(M2)` (`κ≤K_1/n` as an operator norm), and `(M3)` (`α≤1+a` with uniform margin) remain `OPEN` for actual Wilson and intermediate laws; the tower/tuning uniformity `(M4)` is `OPEN`. Nothing here proves `(H2)_diag`, `BP`, or a continuum mass gap, and no numerical extrapolation to Wilson constants is made.
2. **The boundary `K` formula correction is an erratum, not a new theorem.** It does not change the optimized threshold `K_1*`, the table values of report (which used `K(m)` correctly), or any verdict. The quantifier correction for Theorem 1(c) likewise changes only the wording: applications need worst-case uniform bounds, which hold iff `pq>1`.
3. **Validity-threshold discussion is conditional on existence of finite early-level split constants.** Absorbing early levels into `C_A,Γ` assumes `S` holds at those fixed early scales; the report does not prove it. Restarting at `n_{j_s}` requires a fresh base `(H1)`, not supplied by Cor. 166.
4. **Certified intervals are for algebra/transcendental arithmetic only.** `checks.py` uses exact `Fraction`/`Q(√2)` identities and rational Taylor enclosures; it is not a proof assistant and does not verify Wilson measures, transfer matrices, or external Lean repositories. External items are credited but not replayed (report limitation).
5. **Cor. 102 / gap constants are `QUOTE`/`PROVED-CONDITIONAL` inputs.** The `m_*`, `m_*^{imp}`, `(H2)_diag`, diagonal-limit, and renormalization/AC hypotheses are taken from the corpus; no new analytic input is established here.

---

## 7. Reproducibility and credits

**Reproduce:**
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log 2>&1   # SUMMARY PASS=73 FAIL=0, exit 0
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic (~10 s), writes nothing except stdout; `checks.log` is the captured output. Public copy of the script: `research/report.py` (submitted with this report); run `python3 report.py` from any directory. Sections: A exact `K_1*`, `m*`, corrected boundary `K`, `Q(√2)` identities, 11-row table and golden-section validation; B certified rational Taylor/√2 brackets; C dyadic product, polynomial threshold, `pq=1` exact `k+1`, quantifier counterexample; D validity indices and Cor. 102 propagation; E required `(K_0,K_1)` target tables; F naive-vs-optimized margins and Smith comparison; G external strong-coupling scope arithmetic.

**Credits and licences:**
- Internal sources audited: report scale-threshold report (`K_1*`, Theorem 1-2), report referee audit (first flag of boundary formula), report synthesis (Opening 20/R9 target), report `SDPI_GRAM_CLOSE`, `WALLS_EQUIVALENCE`, `THEOREM_A_TO_SMITH`; report triage conventions; `HOW_THEY_SOLVED_IT` verification/statement-fidelity playbook.
- External survey credit via report: Clay Mathematics Institute Yang-Mills page; KITP Yang-Mills Working Group 3rd/4th statements; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and related `an external public claim-YM-20261028`; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence, no files copied); Bharat G. Srivats `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Yi Yu Zenodo 25530047 (cite only; no licence); M. Goldstein and A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); A. Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); rStation papers (AI-generated, no explicit licence; cite only); T. Grover arXiv:2611.07400; an external public claim Haldane gap Sept 24 2026; Y. Meurice arXiv:2612.06189; H. Shen arXiv:2611.39042; J. Piazza and H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849; arhancanli/yang-mills-mass-gap (no licence; cite only); and report's full triage/credit ledger for supplementary leads. No unlicensed material was copied.
- Public submission prepared only via `the release process/submit_public.py --wave report --slot report` to the private integrator inbox; `the public repository` was never edited. Integrator session: `ses_d61cdc912ffefxY4f4L6SYnedJ`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
