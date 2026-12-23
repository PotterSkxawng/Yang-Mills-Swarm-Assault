# report - R2 Referee / Replication: R9 optimized Gram margin and tower summability

**Slot:** report (R2 Referee/Replication) · **Date:** 2026-12-23 IST
**Inputs audited (read-only):** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `research/HOW_THEY_SOLVED_IT.md`, `the working archive`, `external_research/HANDOFF.md`, `the working archive` + `checks.py`/`checks.log`, `research/SDPI_GRAM_CLOSE.md`, `research/CUBE_AUDIT.md` §2.8, `research/THEOREM_A_TO_SMITH.md`, `research/R4_TO_BPLOC.md`, `the working archive` + `src/sharp_closure.py`, `the working archive` (via processed copy), `the working archive` and sibling skeletons.
**Files in this slot:** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (**191 PASS / 0 FAIL**, exit 0).
**Labels:** `PROVED` = exact algebra/arithmetic with complete proof here (and exact `Fraction`/golden-section check where numeric); `PROVED-CONDITIONAL` = implication from named, still-open measure inputs; `NUMERICAL` = high-precision numerical computation (not an interval proof); `ERRATUM` / `CLARIFICATION` = correction to the audited source text; `OPEN` = unresolved input outside this report.

---

## 0. Verdict card

**Replication verdict:** **report's algebra is substantially correct and its numerical table reproduces; five printed/scope errata must be corrected; no actual 4D SU(2) Wilson theorem is established by this line.** The R9 target is answered on the conditional/algebraic plane:
- exact `K_1^*`, `m^*`, `varpi_max` formulas are **replicated (`PROVED` algebra)** for the quoted report/SDPI_GRAM_CLOSE Proposition 3 closure and the exponential dyadic-product bound;
- polynomial tower summability `pq>1` is **`PROVED` as a worst-case estimate**, with a quantifier correction;
- propagation to Cor. 102 is **`PROVED-CONDITIONAL`** with explicit missing hypotheses `(H1)`, `(M1)-(M4)`, and repaired-Theorem-A′ limit/regularity inputs;
- a **new operator-level sharpening** `CB_op(m,n)` is proved (`PROVED` abstractly), gives an exact **4× larger** margin threshold `K_1^*_sharp=n_0(1-a)^2/[4(1+a)]` in the exponential surrogate, and a **~260× larger** `varpi` at `(K_0,K_1,n_0,a)=(0,1,2,0)` under the exact dyadic product optimization (`NUMERICAL` optimum, valid bound), conditional on the same open Wilson inputs.

| Item | report statement | R2 verdict | Label |
|---|---|---|---|
| `K_1^*=n_0(1-a)^2/[16(1+a)]` (`a<1`) | eq. (3.7) | **replicated exactly**; threshold `m=1-a` root verified | `PROVED` |
| `m^*=(c+sqrt(c^2+4cu_0))/2`, `c=8K_1u_0/n_0` | (3.4)-(3.5) | **replicated exactly**; unique positive root of `n_0m^2=8K_1u_0(m+u_0)` | `PROVED` |
| `varpi_max` | (3.6), (3.8) | interior formula correct; **boundary (3.8) coefficient wrong** (Erratum E1); `varpi_max` is exact only for the exponential surrogate (C1) | `ERRATUM` + `CLARIFICATION` |
| Numerical table (`checks.log` §E) | 11 rows | **all 11 rows reproduced** to displayed precision (golden-section rel. err. `<=1.2e-15`) | `NUMERICAL` = replicated |
| Start index `n≥max(4,2K_1)` | line 115, §3.2 | **missing `K_0+2K_1` for `β≤2`** (Erratum E2) | `ERRATUM` |
| Dyadic `Γ∞≤exp(2K/n_0)` | Thm 1(a) | `PROVED`; exact product `2.384231…<e` at `K=1,n_0=2` | `PROVED` |
| General `ΣK_j/n_{j-1}<∞` | Thm 1(b) | `PROVED` | `PROVED` |
| Polynomial `pq>1` | Thm 1(c) | finite worst-case upper bound iff `pq>1`; **"iff" needs quantifier correction** (Erratum E3); not a Cor. 102 dyadic tower (E4) | `PROVED` + `ERRATUM` |
| Propagate to Cor. 102 | (2.3)-(2.4) | algebra **verified**; hypothesis list omits `(H1)`, `(M4)`, limit/nontriviality/AC regularity (E4) | `PROVED-CONDITIONAL` |
| `CB_op` sharpening | new here | **proved operator-level**, no scalar `δ²=αβκ` identity; gives 4× threshold, 260× `varpi` in test row | `PROVED` abstract; optimum `NUMERICAL` |
| Actual Wilson `(M1)-(M4)`, `(H1)` all tori, Def.-44 limit | - | unchanged; **none proved** | **`OPEN`** |

---

## 1. Pinned audited formulas and exact replication

### 1.1 The quoted closure (`QUOTE`/`PROVED-CONDITIONAL`)

From `SDPI_GRAM_CLOSE.md` Lemma 2 and Proposition 3 (matching `lean/YM/report/SDPIGram.lean` `conditional_gram_closure`): at a split step `n'=2n`, with `α=||T^{-1/2}T_A T^{-1/2}||`, `β_0=||A^{-1/2}B_cA^{-1/2}||`, `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, assume
\[
\alpha\le C_A^0-m,\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},
\tag{1.1}
\]
with `m>0`, `K_0,K_1≥0` independent of `n`. Put `u:=C_A^0=u_0+m`, `u_0:=1+a` (`a≥0`). Then Lemma 2 gives `β≤β_0/(1-κ)`, `δ^2≤αβκ/(1-κ)`, and Proposition 3 closes Gram/SDPI with
\[
C_B\le1+\frac{K(m)}{n},\qquad K(m)=K_0+2K_1+\frac{4uK_1}{m},
\tag{1.2}
\]
for all `n` satisfying `n≥max(4,2K_1)`, `β≤2` (which follows from `n≥K_0+2K_1`) and `α≤C_A^0` (which follows from (1.1)). Along the dyadic tower `n_j=2^jn_0`,
\[
\Gamma_k:=\prod_{j=1}^k C_{B,j}\le\exp\!\Big(\frac{2K(m)}{n_0}\Big).
\tag{1.3}
\]
Cor. 102 then gives `BP(n_k,\varpi)` with `\varpi=\min(1/2,1/u)/\Gamma_k`, and repaired Theorem A′/B2 gives
\[
m_*=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*\quad(625/256=2.44140625).
\tag{1.4}
\]

### 1.2 Exact optimization with the exponential surrogate

For fixed `a≥0`, `u_0=1+a`, `u=u_0+m`, maximize
\[
\log\Psi(m)=-\log\max(2,u_0+m)-\frac{2K(m)}{n_0}.
\tag{1.5}
\]
Derivative for `u≥2`: `d/dm log Ψ = -1/u + 8K_1u_0/(n_0m^2)`; for `u<2` it is `+8K_1u_0/(n_0m^2)>0`. Hence the unique stationary point solves
\[
n_0m^2=8K_1u_0(m+u_0)\iff m^2=c(m+u_0),\quad c:=\frac{8K_1u_0}{n_0},
\tag{1.6}
\]
i.e. `m*=(c+\sqrt{c^2+4cu_0})/2` (**`PROVED`**, exact root; second derivative at the root is `-(2u_0+m)/(mu^2)<0`). The boundary `m=1-a` (`u=2`) beats/equals the interior iff the derivative at `m=1-a` is `≤0`:
\[
-\frac12+\frac{8K_1u_0}{n_0(1-a)^2}\le0
\iff K_1\le K_1^*:=\frac{n_0(1-a)^2}{16(1+a)}\quad(0\le a<1),
\tag{1.7}
\]
verified exactly in `checks.py` §A (at `K_1=K_1^*`, `c=(1-a)^2/2` and `m=1-a` is the root). Thus
\[
m_{\rm opt}=\begin{cases}\max(1-a,m^*),&0\le a<1,\\ m^*,&a\ge1,\end{cases}
\qquad
\varpi_{\max}=\min\!\Big(\frac12,\frac1{u_{\rm opt}}\Big)e^{-2K(m_{\rm opt})/n_0}.
\tag{1.8}
\]
Useful exact simplifications (checked in `checks.py` §A; not printed in report):
- on the boundary branch (`u=2`, `m=1-a`):
  \[
  K_{\rm bdy}=K_0+2K_1+\frac{8K_1}{1-a};
  \tag{1.9}
  \]
- on the interior branch, using `c=m^{*2}/(m^*+u_0)`:
  \[
  K(m^*)=K_0+6K_1+\frac{n_0}{2}\frac{m^*}{m^*+u_0},\qquad
  \varpi_{\max}=\frac{1}{u_0+m^*}\exp\!\Big[-\frac{2(K_0+6K_1)}{n_0}-\frac{m^*}{u_0+m^*}\Big].
  \tag{1.10}
  \]
  (`m^*/(u_0+m^*)` term gives `0.828427…` in the `K_1=1,n_0=2` row, reproducing `ϖ=e^{-6.828427}/5.828427=1.857378e-4`.)

### 1.3 Errata in report (all confirmed by exact checks)

**E1 (`ERRATUM`, material formula typo).** report eq. (3.8) and line 163 print
`K=K_0+2K_1+4K_1(1+a)/(1-a)` and at `a=0` `K=K_0+6K_1`. The correct substitution `u=2,m=1-a` in (1.2) gives (1.9): `8K_1/(1-a)`, i.e. `K=K_0+10K_1` at `a=0`. The printed formula is off by exactly `4K_1`, and fails the algebra `4uK_1/m=8K_1/(1-a)`; it appears to use `u_0=1+a` in place of `u=2`. At `n_0=2,a=0,K_1=1/8` the true `K=1.25`, `ϖ=0.143252`; the printed formula would give `K=0.75`, `ϖ=0.236183` (**1.649× overstatement**). **All report numerics and table rows are unaffected**, because `checks.py` evaluated `K(m)` directly; only the displayed formula/text is wrong. Fix in any public text before reuse.

**E2 (`ERRATUM`, validity start).** report line 115 and §3.2 say the criterion is certified for `n≥max(4,2K_1)`, and §3.2 uses `j_start=min{j:2^jn_0≥max(4,2K_1)}`. Proposition 3 also requires `β≤2`, and its proof gives `β≤1+(K_0+2K_1)/n≤2` only when `n≥K_0+2K_1` (equivalently `κ≤K_1/n≤1/2` plus `(1+K_0/n)/(1-K_1/n)≤1+(K_0+2K_1)/n`, whose difference is `(K_1/n)(1-(K_0+2K_1)/n)`). Correct start:
\[
n_{\rm start}=\max(4,\,2K_1,\,K_0+2K_1)
\tag{1.11}
\]
(or verify `β≤2` independently). Finite early levels can be absorbed into `C_A,\Gamma` at finite cost; all table examples happen to have `K_0≤2K_1` and are unaffected, but the general formula must show `K_0`.

**E3 (`ERRATUM`/quantifier refinement, Theorem 1(c)).** For `n_j=n_0(j+1)^q` and `C_{B,j}≤1+K n_{j-1}^{-p}`,
\[
\Gamma_k\le\prod_{j=1}^k(1+a\,j^{-pq})\le\exp\!\Big(a\sum_{j=1}^k j^{-pq}\Big),\qquad a:=\frac{K}{n_0^p}.
\tag{1.12}
\]
The displayed upper bound is finite uniformly in `k` iff `pq>1`. But the claim "`\sup_k\Gamma_k<\infty` **iff** `pq>1`" is false for arbitrary sequences satisfying an upper bound: `C_{B,j}\equiv1` gives `\Gamma_k=1` even when `pq≤1`. Correct quantifiers:
- **PROVED:** if `pq>1`, every sequence with the stated upper bound has `\Gamma_k≤\exp(a\zeta(pq))` (tail integral bound `\sum_{j>m}j^{-r}≤m^{1-r}/(r-1)`).
- At `pq=1`, the product of bounds is `\prod_{j=1}^k(1+a/j)=\Gamma(k+1+a)/(\Gamma(1+a)\Gamma(k+1))\sim k^a/\Gamma(1+a)`; a sequence with matching lower excess `C_{B,j}≥1+c/j` (`c>0`) is unbounded like `k^c`, while `C_{B,j}=1` stays bounded.
- For `pq<1`, `\sum_{j=1}^k j^{-pq}\sim k^{1-pq}/(1-pq)`; worst-case product grows `\asymp\exp(a k^{1-pq}/(1-pq)+O(1))`; same lower-excess caveat.
- At `pq=1`, report line 89 writes `\Gamma_k\gtrsim k^{K/n_0^p}`; for a general upper-bounded sequence only `\lesssim` follows. With saturation of the bound, `\Gamma_k\asymp k^{a}/\Gamma(1+a)`.

**E4 (`ERRATUM` scope + missing hypotheses, Cor. 102 propagation).**
1. Cor. 102 (`CUBE_AUDIT.md` §2.8) is stated for **dyadic side-two block-spin towers** `n_j=2^j n_0`, `L_k=2^kL_{0,k}`. The polynomial tower `n_j=n_0(j+1)^q` has block side `(1+1/j)^q→1`, not side two; `pq>1` is a separate abstract summability lemma, not literally an instance of Cor. 102 as quoted. Only the dyadic part (1.3) feeds (1.4).
2. The propagation (1.3)→(1.4) uses Cor. 102 and repaired Theorem A′/B2, which additionally require: **(H1)** `BP(n_0,\varpi_0)` for the coarsest block-variable law; for SU(2) diagonal tori this is supplied by Cor. 166 only for `k≥12`, `0≤β_k≤k+2`, `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}` (not all sizes); **(M4)** `(M1)-(M3)` uniformly for every intermediate non-Wilson law `μ^{(j)}`, `0<j<k` (not just the top Wilson step); and the **Def.-44 diagonal limit existence, nontriviality `H≠\mathbb C\Omega`, and uniform `Z`/AC regularity** for repaired Theorem A′/B2. report line 105 calls the gap conditional only on `(M1)-(M3)`, omitting `(M4)`, `(H1)`, and the limit/regularity package. Correct label: `PROVED-CONDITIONAL` on all of `(H1)+(M1)-(M4)+` Theorem A′ side conditions.

**C1 (`CLARIFICATION`, meaning of "exact `varpi_max`").** report optimizes the **exponential surrogate** `\Gamma_k≤\exp(2K/n_0)` in (1.3), not the exact dyadic product
\[
\Gamma_\infty(K)=\prod_{j=0}^{\infty}\Big(1+\frac{K}{2^jn_0}\Big)<\exp\!\Big(\frac{2K}{n_0}\Big)\quad(K>0).
\tag{1.13}
\]
For `K=1,n_0=2`: `\Gamma_\infty=2.384231029…` versus `e=2.718281828…`; at `K=6.828` (the `K_1=1` optimum) the relative loss in `\Gamma` is much larger. Replacing the surrogate by the exact product (same `K(m)`):
- at the report row `K_0=0,K_1=1,n_0=2,a=0,m=4.828427`: `\varpi` rises from `1.8574e-4` to `3.6405e-3` (`19.60×`);
- optimizing the exact product gives `m≈2.04041`, `u≈3.04041`, `\varpi≈4.6610e-3` (`25.09×` report), `m_*^{imp}≈1.9712e-5`;
- the boundary/interior threshold moves from `K_1^*=0.125` to `K_1^*≈0.196591` (bisection derivative at boundary; `NUMERICAL`).
Thus "exact `varpi_max`" should be read as "exact maximum of the displayed exponential upper bound"; call the exact-product values and the new `CB_op` values below the sharper conditional bounds.

---

## 2. Replication table and margin comparisons

`checks.py` §A independently recomputes the closed-form optimizer and runs an independent 200-step golden-section maximization of (1.5); relative agreement is `≤1.2e-15` on all rows. Selected rows (`a=0`; full 11-row log in `checks.log`):

| `K_0` | `K_1` | `n_0` | `K_1^*` | `m_opt` | `u_opt` | `ϖ_max` (exp. surrogate) | `m_*^{imp}` (`\ell=n_0`) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.125 | 2 | 0.125 | 1.0000 | 2.0000 | `1.432524e-1` | `6.0585e-4` |
| 0 | 0.25 | 2 | 0.125 | 1.6180 | 2.6180 | `4.593823e-2` | `1.9428e-4` |
| 0 | 1 | 2 | 0.125 | 4.8284 | 5.8284 | `1.857378e-4` | `7.8553e-7` |
| 0 | 1 | 4 | 0.250 | 2.7321 | 3.7321 | `6.415690e-3` | `1.3567e-5` |
| 0 | 2 | 4 | 0.250 | 4.8284 | 5.8284 | `1.857378e-4` | `3.9276e-7` |
| 0 | 4 | 2 | 0.125 | 16.9443 | 17.9443 | `8.183037e-13` | `3.4608e-15` |
| 1 | 1 | 2 | 0.125 | 4.8284 | 5.8284 | `6.832914e-5` | `2.8898e-7` |
| 0 | 1 | 2 (`a=1/2`) | `1/48=0.02083` | 7.2426 | 8.7426 | `1.238252e-4` | `5.2369e-7` |
| 0 | 1 | 2 (`a=1`) | - | 9.6569 | 11.6569 | `9.286892e-5` | `3.9276e-7` |

**Margin vs fixed target `C_A^0=2` (`m=1`).** At `K_0=0,K_1=1,n_0=2,a=0`: fixed target gives `K=10`, `ϖ=½e^{-10}=2.2700e-5`; optimized margin gives `m^*=4.828427`, `u^*=5.828427`, `K=6.828427`, `ϖ=1.8574e-4`, gain **`8.1823×`** (report says `8.18×`). `K_1=1` exceeds the loose threshold `1/8` by `8×`; with the sharpened closure below it exceeds the threshold `1/2` by only `2×`. Other comparisons: `m_*^{imp}/m_*=625/256=2.44140625`; Cor. 102 tail product `\prod_{i=j}^k C_{B,i}≤\exp(2K/(2^{j-1}n_0))≤\Gamma_\infty` (verified exactly for `j=1,2,3,5` in `checks.py` §C); `K_1^*` scales linearly in `n_0`.

---

## 3. Tower summability (`PROVED` unless noted)

**Theorem A (dyadic, restated and verified).** For `n_j=2^jn_0`, `C_{B,j}≤1+K_j n_{j-1}^{-p_j}`, `p_j≥p>0`, `K_j≤K`:
\[
\Gamma_k\le\prod_{j=0}^{k-1}(1+K n_0^{-p}2^{-pj})
\le\exp\!\Big(\frac{K n_0^{-p}}{1-2^{-p}}\Big)\quad(\forall k).
\tag{3.1}
\]
`p=1` gives `\exp(2K/n_0)`. Exact `Fraction` partial products at `K=1,n_0=2,p=1` satisfy `≤e` for `k≤12`; exact infinite product `2.384231029…`, `k=12` product `2.383649…` (`checks.py` §B). No issue found.

**Theorem B (general sequences).** If `S_*:=\sum_{j\ge1}K_j/n_{j-1}<\infty`, then `\Gamma_k≤e^{S_*}`. Along a geometric tower, `K_j=O(n_j^{1-\varepsilon})` (`\varepsilon>0`) is summable; `K_j/n_{j-1}\asymp1/j` diverges as `k^c`; `1/(j(\log j)^p)` converges iff `p>1` (`PROVED`).

**Theorem C (polynomial tower; corrected quantifiers).** For `n_j=n_0(j+1)^q`, `C_{B,j}≤1+K n_{j-1}^{-p}`:
\[
\Gamma_k\le\exp\!\Big(\frac{K}{n_0^p}S_{pq}(k)\Big),\quad S_r(k)=\sum_{j=1}^k j^{-r}.
\tag{3.2}
\]
- `pq>1`: `S_{pq}(k)≤\zeta(pq)`, uniform `\Gamma_k≤\exp((K/n_0^p)\zeta(pq))` - **`PROVED`** (tail integral bound checked for `r=1.1,1.5,2,3,5`).
- `pq=1`: `S_1(k)=H_k\sim\log k`; bound is `\exp((K/n_0^p)H_k)≍k^{K/n_0^p}` for the product `\prod(1+a/j)`; general sequence only `\Gamma_k≲k^a` unless lower excess holds (E3) - **`PROVED`** with corrected quantifiers.
- `pq<1`: `S_{pq}(k)\sim k^{1-pq}/(1-pq)` - **`PROVED`**.
- Worst-case uniform boundedness is sharp at `pq=1` (`C_{B,j}=1+c/j` gives `\Gamma_k\sim Ck^c`; `C_{B,j}=1` stays bounded); the `iff` in report must be read as worst-case upper-bound summability (E3).
- Polynomial towers are **not** dyadic side-two Cor. 102 towers (E4); if a varying-side block-spin theorem with `b_j=((j+1)/j)^q` were available, `pq>1` would be the corresponding worst-case summability criterion, but that consumer theorem is `OPEN`/not stated.

---

## 4. New operator-level sharpening of the Gram closure (`PROVED` abstract algebra)

report (eq. (0.1)) gives a sharp scalar `CB*` using the exact 2×2 identity `δ^2=αβκ`. That identity is special to 2×2/rank-one blocks; in the Hilbert-space H2 setting only `δ^2≤αβκ/(1-κ)` (`SDPI_GRAM_CLOSE` Lemma 2) is available. Using **only** the quoted Lemma 2 inequalities, we obtain an operator-valid sharpening:

**Proposition S (`PROVED`).** Under (1.1) with `x:=K_1/n<1`, `r:=C_A^0/m>1`, `k:=K_0/n`, and `n'=2n`, the split inequality `S(n',n;C_A^0,C_B)` holds with
\[
C_B\le C_{B,\mathrm{op}}(n;a,m):=\frac{(1+K_0/n)\big(1+(r-2)K_1/n\big)}{(1-K_1/n)^2}
=1+\frac{k+rx+k(r-2)x-x^2}{(1-x)^2}.
\tag{4.1}
\]
*Proof.* Lemma 2: `β≤β_0/(1-κ)`, `δ^2≤αβκ/(1-κ)`. Since `α≤C_A^0-m`, `α/(C_A^0-α)≤r-1`, so the Gram margin is implied by
`C_B≥β+δ^2/(C_A^0-α)≤β[1+(r-1)x/(1-x)]=β(1+(r-2)x)/(1-x)≤(1+K_0/n)(1+(r-2)x)/(1-x)^2`. All factors positive because `r>1⇒1+(r-2)x≥1-x>0`. ∎

**Comparison.** First-order expansion at large `n`:
\[
C_{B,\mathrm{op}}=1+\frac{K_0+rK_1}{n}+O(n^{-2}),\qquad
C_{B,\mathrm{lean}}=1+\frac{K_0+(2+4r)K_1}{n}.
\tag{4.2}
\]
The `κ`-coefficient improves from `(2+4r)K_1` to `rK_1`, ratio `4+2/r∈(4,6)`; this matches the first-order sharp constant `K_0+(C_A^0/m)K_1` of report without assuming a scalar identity. `C_{B,\mathrm{op}}≤C_{B,\mathrm{lean}}` for all sufficiently large `n` (e.g. for `K_0=0` all tested `n≥2`; at `K_0=1,K_1=1,r=1.207` all `n≥2`), but not uniformly at tiny `n` when `K_0` is large (tested example `K_0=2,K_1=1,a=0.5,m=2,n=2`: `C_B^{op}=7.0>C_B^{lean}=6.5`). Hence the valid hybrid bound `C_B^{hyb}:=min(C_B^{op},C_B^{lean})` is always at least as good as either; all numerical optimizations below use the valid individual bounds or the hybrid.

### 4.1 Exponential-surrogate optimization of `CB_op` (exact closed form)

Keep `\Gamma_k≤exp(2K_{\rm lin}(m)/n_0)` with the **first-order** `K_{\rm lin}(m):=K_0+rK_1=K_0+K_1+K_1u_0/m` (a leading-order surrogate, not by itself a uniform bound at finite `n`; the exact-product `CB_op` optimization below is the rigorous finite-`n` version). Derivative for `u≥2`: `-1/u+2K_1u_0/(n_0m^2)`, so
\[
m^2=c'(m+u_0),\quad c':=\frac{2K_1u_0}{n_0},\quad
m^*=\frac{c'+\sqrt{c'^2+4c'u_0}}2,
\tag{4.3}
\]
and the boundary `m=1-a` beats/equals iff
\[
K_1\le K_1^{*,\mathrm{sharp}}:=\frac{n_0(1-a)^2}{4(1+a)}\quad(0\le a<1).
\tag{4.4}
\]
This is **4×** the report threshold `K_1^*=n_0(1-a)^2/[16(1+a)]`; at `a=0,n_0=2`: `K_1^{*,\rm sharp}=1/2` (vs `1/8`). Closed forms:
\[
K_{\rm lin,bdy}=K_0+\frac{2K_1}{1-a},\qquad
K_{\rm lin}(m^*)=K_0+K_1+\frac{n_0}{2}\frac{m^*}{m^*+u_0},
\tag{4.5}
\]
\[
\varpi_{\max}^{\rm sharp}=\frac{1}{u_0+m^*}\exp\!\Big[-\frac{2(K_0+K_1)}{n_0}-\frac{m^*}{u_0+m^*}\Big].
\tag{4.6}
\]
At `K_0=0,K_1=1,n_0=2,a=0`: `K_1^{*,\rm sharp}=1/2`, `m^*=(1+\sqrt5)/2=1.618034`, `u^*=2.618034`, `ϖ=7.5739e-2`, `m_*^{imp}=3.2032e-4` - versus report `1.8574e-4`/`7.8553e-7`. All formulas verified against independent golden-section search to `<1e-12` (`checks.py` §D).

### 4.2 Exact dyadic product with `CB_op` (`NUMERICAL` optima; valid bound `PROVED`)

Define `\log\Psi_{\rm exact}(m)=-\log\max(2,u)-\sum_{j\ge0}\log C_B(n_j;a,m)`, with `n_j=2^jn_0` (`C_B=1+K(m)/n_j` for the "lean" bound, `C_B=C_{B,\rm op}` for the sharp bound). Sums converge geometrically (`C_B-1=O(2^{-j})`). Results (`K_0=0,a=0,n_0=2` unless stated):

| bound | `K_1` | `m_opt` | `u_opt` | `ϖ` exact-product | `m_*^{imp}` |
|---|---:|---:|---:|---:|---:|
| report exp surrogate (`lean`) | 1 | 4.82843 | 5.82843 | `1.8574e-4` | `7.8553e-7` |
| exact product, `C_B^{lean}` | 1 | 2.04041 | 3.04041 | `4.6610e-3` | `1.9712e-5` |
| exact product, `C_B^{op}` | 1 | 1.83721 | 2.83721 | `4.8255e-2` | `2.0408e-4` |
| exact product, hybrid | 1 | 1.83721 | 2.83721 | `4.8255e-2` | `2.0408e-4` |
| exact product, `C_B^{op}` | 0.125 | 1.00000 | 2.00000 | `3.8730e-1` | `1.6380e-3` |
| exact product, `C_B^{lean}` | 0.125 | 1.00000 | 2.00000 | `1.7410e-1` | `7.3631e-4` |
| exact product, `C_B^{op}` | 0.25 | 1.00000 | 2.00000 | `2.9653e-1` | `1.2541e-3` |
| exact product, `C_B^{op}` | 1 (`K_0=1`) | 1.83721 | 2.83721 | `2.0239e-2` | `8.5596e-5` |

At `(K_0,K_1,n_0,a)=(0,1,2,0)`, `C_B^{op}` exact-product `ϖ` is **`259.80×`** the report value (`10.35×` the exact-product lean value). Boundary/interior transitions at `K_0=0,n_0=2,a=0`: `C_B^{lean}` exact-product `K_1^*≈0.196591`; `C_B^{op}` exact-product `K_1^*=0.500000` exactly. For the exact product `C_B^{op}` at `a=0`, the one-sided derivative at the boundary `m=1` (`u=2,r=2`, `x_j=K_1/n_j`) is
\[
\partial_m^+\log\Psi_{\rm exact}(m=1)
=-\frac12-\sum_{j\ge0}\frac{\partial_m C_B^{op}(n_j;2,m=1)}{C_B^{op}(n_j;2,m=1)}
=-\frac12+\sum_{j\ge0}\frac{K_1}{2^jn_0}
=-\frac12+\frac{2K_1}{n_0},
\tag{4.7}
\]
because `\partial_m\log C_B^{op}=-x_j/(1+(r-2)x_j)` and `r=2` at `m=1`, while `\partial_m r=-1`; the `K_0` factor cancels. This changes sign at `K_1=n_0/4` independently of `K_0`; for `m<1` the objective is increasing in `m`, so `K_1≤n_0/4` gives the boundary optimum `m=1` (interior branch and global unimodality checked numerically). This gives a **rigorous 4× larger threshold** `K_1^*=1/2` at `n_0=2` for the exact-product `C_B^{op}` bound, and a **~260× larger** `ϖ` at the benchmark row, conditional only on the same open Wilson hypotheses `(M1)-(M4)` as before.

*Scope caveat:* `C_B^{op}` uses `δ^2≤αβκ/(1-κ)` (valid all-rank), unlike report's scalar `CB*`; `C_B^{op}` is therefore larger than the scalar `CB*` at second order but shares its first-order constant and applies to the Hilbert-space SDPI setup. All these are algebraic bounds on the Gram closure; no Wilson estimate is improved.

---

## 5. External comparison and credit (accurate scope)

Per `the working archive` (verified external survey; no new external 4D weak-coupling `K_0,K_1` estimate exists) and `external_research/HANDOFF.md`:
- **Bharat G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0):** Lean 4 machine-checked Wilson area law and exponential clustering at strong coupling, `SU(N)`, every `d≥2`, `4n|\beta_W|<1`, zero `sorry`, 664 theorems with axiom gate; `YMStatement`/`YMReview` explicitly "not the Clay problem". **No bearing on R9's weak-coupling `K_0,K_1` or tower constants**; it supplies reusable strong-coupling statement/axiom hygiene and exact-certificate style only. Credit Bharat G. Srivats; no files copied.
- **Exact rational certificate comparator:** Yi Yu, Zenodo `25530047` (no licence listed → cite only; certified SU(3) plaquette bounds at `\beta=6`, exact rational certificates + two checkers) and internal report exact `Fraction` extremizers set the format replicated here (exact rational algebra + independent numerical optimizer + explicit extremal blocks). Our checks are self-contained stdlib; no external file/data reused.
- **No external input closes any R9 hypothesis:** an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no gap), Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; no files copied), Shoal `shoal/yang-mills-mass-gap` issues #8/#11, and all rStation/Hexagon/conditional-reduction items remain `CLAIMED`/not usable as `K_0,K_1` bounds. No 4D SU(2) Wilson proof is claimed here.

---

## 6. OPEN items / blockers

1. **Actual Wilson `(M1)-(M4)`:** uniform all-`f` `β_0≤1+K_0/n`, `κ≤K_1/n`, fixed margin `α≤1+a`, and intermediate non-Wilson tower laws remain `OPEN` (`SDPI_GRAM_CLOSE` §4; `H2_CROSS`/report flat-face kills raw `n'^2` coherence; all-order `R_coh≤C n'^3` remains `OPEN`, report §3.6). **Consequence: no actual 4D SU(2) Wilson gap follows.**
2. **`(H1)`:** `BP(n_0,\varpi_0)` all-tori is `OPEN`; Cor. 166 supplies only the restricted diagonal SU(2) family `k≥12,0≤β_k≤k+2,L_{0,k}≤e^{2^k/(17k)}`.
3. **Repaired Theorem A′ side inputs:** Def.-44 diagonal-limit existence, nontriviality `H≠\mathbb C\Omega`, uniform `Z`/AC regularity are `OPEN` (THEOREM_A_TO_SMITH §1, §3).
4. **General polynomial tower consumer:** a block-spin bootstrap with varying block side `b_j=((j+1)/j)^q` is not stated in Cor. 102; `pq>1` is proved for the abstract product only.
5. **Exact-product optimization for `CB_op`/hybrid:** global closed-form optimizer/threshold for general `a>0` and `K_0`-dependent comparisons is `NUMERICAL`/`OPEN`; only `a=0` boundary threshold `n_0/4` and the exponential-surrogate closed forms are proved.
6. **Lean formalization:** new `CB_op`, corrected (3.8)/(1.9), threshold (4.4), and polynomial-tower quantifier corrections are not yet formalized in `YM/report/SDPIGram.lean`/extensions; candidate for report+ or report. No the public repository edit made here.
7. **No public claim of a breakthrough:** the only new theorem is the abstract operator-level `CB_op` (Proposition S) plus exact corrections/optimizations; all top-tier/a candidate result actual-Wilson and external-verification questions remain as in report.

---

## 7. Reproducibility

All files under `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this referee/replication verdict.
- `checks.py` - pure Python 3 stdlib (`fractions`, `math`), deterministic, 191 assertions.
- `checks.log` - captured stdout of `python3 checks.py` (`exit 0`, `All 191 checks passed`).

Coverage of `checks.py`: **§A** exact Fraction derivative/threshold identities, erratum E1 difference `4K_1`, interior closed form, 11-row table replication + golden-section cross-check, target gain `8.1823×`; **§B** exact dyadic products, tail integral bounds, harmonic/critical product asymptotics, quantifier counterexample `C_B=1` vs saturation; **§C** Cor. 102 gap ratio `625/256`, tail-product dominance, Cor. 166 arithmetic, missing-hypothesis notes; **§D** exact `CB_op` expansion, worst-case dominance checks on admissible parameters, sharp surrogate closed forms + golden cross-check, exact dyadic product optimization for lean/op/hybrid bounds, threshold derivative bisections, small-`n` comparison table. The 11-row table expected values were taken from report `checks.log` §E and matched within printed precision; all arithmetic is independent.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
