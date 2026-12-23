# report - Optimized Gram margin, target frontier, and tower summability

**Slot:** report (Opening 20: R9 optimized Gram margin and tower summability; E1 Exploit-Recent) · **Date:** 2026-12-23 IST
**Status:** exact algebra in the quoted conditional Gram closure; **no actual 4D SU(2) Wilson mass-gap proof** (all analytic inputs remain `OPEN`). Reproducible pure-stdlib checks: `the working archive` → `checks.log`, **187 PASS / 0 FAIL**.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `CORRECTION`, `NUMERICAL`, `OPEN`.

---

## 1. Scope and conditional setup

We use the quoted Gram closure of `research/SDPI_GRAM_CLOSE.md` (report Prop. 3): on a dyadic split `n'=2n`, with
`α=‖T^{-1/2}T_AT^{-1/2}‖`, `β_0=‖A^{-1/2}B_cA^{-1/2}‖`, `κ=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖` (`T=L'=[[A,C],[C*,D]]`), the sufficient packet
\[
\alpha\le C_A^0-m,\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},\qquad n\ge\max(4,2K_1),
\]
with `m>0` and `K_0,K_1` independent of `n,L`, implies `S(n',n;C_A^0,C_B)` with
\[
C_B=1+\frac{K}{n},\qquad K=K_0+2K_1+\frac{4C_A^0K_1}{m}.
\tag{1}
\]
Put `u_0=1+a` (`a≥0`), `m=C_A^0-α>0`, `u:=C_A^0=u_0+m`; then `K(m)=K_0+2K_1+4uK_1/m`. Along the dyadic tower `n_j=2^j n_0`, the product is `∏_{j=1}^k C_{B,j}≤exp(2K/n_0)`.

**Corollary 102** (quoted `lean/YM/report/Tower.lean`, `TowerData.bpTower_uniform`; abstract `TowerData`, no `sorry`/axioms in that file): if `C_{A,j}≤C_A` and every suffix product `≤Γ`, then `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`. The gap rates are `m_*=16ϖ/(625e^2ℓ)` and `m_*^{imp}=ϖ/(16e^2ℓ)=(625/256)m_*` with `ℓ=n_0a_0` (`a_0=1 ⇒ ℓ=n_0`) (`QUOTE` `WALLS_EQUIVALENCE`, `THEOREM_A_TO_SMITH`).

All statements below about `ϖ_max, m_*, m_*^{imp}` are `PROVED` algebra inside this conditional closure and `PROVED-CONDITIONAL` for Wilson, conditional on the level-uniform hypotheses `(M1)` `β_0≤1+K_0/n`, `(M2)` `κ≤K_1/n`, `(M3)` the `α` bound (or the weaker direct `(W)+(L)` pair) holding on every rung, including the non-Wilson intermediate tower laws. Those remain `OPEN` at tuned weak coupling (`SDPI_GRAM_CLOSE` §4; `WALLS_EQUIVALENCE`; v7 Remark 123). **No top-tier/a candidate result/Clay claim.**

---

## 2. Exact optimizer (`PROVED`)

`m^*` below is the optimal α-margin, not the gap rate `m_*`.

**Unimodality.** For `u_0+m<2` (`a<1`), `logϖ=log(1/2)-2K(m)/n_0` is strictly increasing in `m` since `K'(m)=-4uK_1/m^2<0`. For `u_0+m≥2`,
\[
\frac{d}{dm}\log\varpi(m)=-\frac{1}{u_0+m}+\frac{8u_0K_1}{n_0m^2},
\]
whose sign equals the sign of `c-h(m)`, where `c=8u_0K_1/n_0` and `h(m)=m^2/(u_0+m)` is strictly increasing (`h(m_2)-h(m_1)=(m_2-m_1)[m_1m_2+u_0(m_1+m_2)]/[(u_0+m_1)(u_0+m_2)]>0`). Hence there is a unique critical point
\[
m^*=\frac{c+\sqrt{c^2+4cu_0}}{2}
\tag{2}
\]
and `logϖ` increases up to `m^*`, then decreases.

**Theorem 2.1 (exact optimizer).** Define for `0≤a<1`
\[
\boxed{\ K_1^*=\frac{n_0(1-a)^2}{16(1+a)}\ }
\tag{3}
\]
and `K_1^*=+∞` for `a≥1`.

- **Boundary regime (`0≤a<1`, `0≤K_1≤K_1^*`):** `m_{\rm opt}=1-a`, `u_{\rm opt}=2`,
  \[
  \boxed{\ K=K_0+2K_1+\frac{8K_1}{1-a}=K_0+\frac{2K_1(5-a)}{1-a}\quad(a=0:\ K_0+10K_1),\qquad
  \varpi_{\max}=\frac12\exp\!\Big(-\frac{2}{n_0}\Big[K_0+\frac{2K_1(5-a)}{1-a}\Big]\Big).\ }
  \tag{4}
  \]
- **Interior regime (`K_1>K_1^*`, or `a≥1` with `K_1>0`):** `m_{\rm opt}=m^*` of (2), `u_{\rm opt}=1+a+m^*`,
  \[
  \boxed{\ \varpi_{\max}=\frac{1}{u_{\rm opt}}\exp\!\Big(-\frac{2}{n_0}\Big[K_0+2K_1+\frac{4u_{\rm opt}K_1}{m^*}\Big]\Big),\ }
  \tag{5}
  \]
  with envelope forms (using `K_1/n_0=(m^*)^2/[8u_0(m^*+u_0)]`)
  \[
  K_{\rm opt}=K_0+2K_1+\frac{n_0m^*}{2u_0},\qquad
  \log\varpi_{\max}=-\log(u_0+m^*)-\frac{2K_0}{n_0}-\frac{4K_1}{n_0}-\frac{m^*}{u_0}.
  \tag{6}
  \]
- **Threshold identity:** `m^*=1-a ⇔ h(1-a)=(1-a)^2/2=c=8(1+a)K_1/n_0 ⇔ K_1=K_1^*`; `K_1^*` is strictly decreasing in `a∈[0,1)` (`d/da[(1-a)^2/(1+a)]=-(1-a)(3+a)/(1+a)^2<0`), from `n_0/16` at `a=0` to `0`. For `a≥1`, `u_0≥2`, there is no boundary regime and the optimum is interior for every `K_1>0`.
- **Sensitivities:** `∂logϖ_max/∂K_0=-2/n_0`. In the boundary regime `∂logϖ_max/∂K_1=-(4/n_0)(5-a)/(1-a)` (`=-20/n_0` at `a=0`); in the interior `∂logϖ_max/∂K_1=-(4/n_0)(1+2u_{\rm opt}/m^*)` (same value at the threshold, so the first derivative is continuous).
- **Edge cases:** `K_1=0`: `K=K_0`, `ϖ_max=min(1/2,1/(1+a))e^{-2K_0/n_0}`.

**Threshold example.** `n_0=2,a=0,K_1=K_1^*=1/8,K_0=0`: `K=5/4`, `u=2`, `ϖ_max=½e^{-5/4}=0.143252398430…`; `m_*^{imp}ℓ=ϖ_max/(16e^2)=1.212×10^{-3}` (with `ℓ=n_0=2`, `m_*^{imp}=6.058×10^{-4}`).

**Corrections to report (`PROVED`).**

1. **Boundary `K` display.** report §0(3)/(3.8) printed `K=K_0+2K_1+4K_1(1+a)/(1-a)` (`K_0+6K_1` at `a=0`). The exact value from its own `K(m)=K_0+2K_1+4uK_1/m` at `u=2,m=1-a` is `K_0+2K_1+8K_1/(1-a)` (`K_0+10K_1` at `a=0`), difference `4K_1` (confirming report's erratum). Its code and numerical table already used the correct `K(m)`; all 8 table values reproduced.
2. **Large-`K_1` asymptotic.** report's `logϖ≈-log c-c-2K_0/n_0` is wrong. With `c=8u_0K_1/n_0` and `K_1→∞`, `m^*=c+u_0+O(c^{-1})`, so
   \[
   \log\varpi_{\max}=-\log c-\frac{12K_1}{n_0}-\frac{2K_0}{n_0}-1+o(1).
   \tag{7}
   \]
   At `a=0`: `-log c-(3/2)c-1+o(1)`; `-logϖ∼12K_1/n_0` (rate 12, not 8). The decay is a single exponential `exp(-12K_1/n_0)`, not double-exponential in `K_1/n_0`. Numerical check at `K_1=100,n_0=2`: actual `logϖ=-606.994`, (7) `-606.992`, report claim `-405.992`.
3. **Subcritical polynomial tower.** At `pq<1` the *sum* `Σj^{-pq}` grows as a power `k^{1-pq}/(1-pq)`, but the *product* `Γ_k` grows stretched-exponentially: `logΓ_k=(K/n_0^p)k^{1-pq}/(1-pq)+O(1)` (not "as a power").
4. **Validity start.** report's table rows with `n_0=2` have first split `n=n_0=2<max(4,2K_1)`, outside Prop. 3's quoted range; they require a separate finite-step split hypothesis or restarting at the first certified coarse size `N≥max(4,2K_1)` (see §4). The optimizer algebra is unaffected.

---

## 3. Exact rational certificates (`PROVED` rational arithmetic)

Pure `Fraction` Taylor bounds for `exp` and `isqrt` bounds for `sqrt` certify:
- boundary threshold: `0.1432<½e^{-5/4}<0.1433`;
- interior `K_1=1,a=0,n_0=2`: `m^*=2+2√2`, `u=3+2√2`, `K=4+2√2`, and `0.0018573<ϖ_max<0.0018575`;
- dyadic infinite product `Γ∞=∏_{j≥0}(1+K/(n_0 2^j))` for `K=1,n_0=2`: `2.384<Γ∞<2.385` (exact `2.384231029031…`, `e=2.718281828`, ratio `0.877110`); `K=1,n_0=4`: `≈1.589487352688<e^{1/2}`; `K=4,n_0=2`: `≈14.305386174188<e^4`;
- `p=2` dyadic product `∏(1+1/(4·4^j))≈1.3559096739<e^{1/3}=1.3956124251`.

These are local certificate analogues of the exact-rational-certificate style noted in the report external survey (Yi Yu, Zenodo 25530047, cite only; no data copied).

---

## 4. Target frontier and comparison to scales (`PROVED` arithmetic; `NUMERICAL` table)

**Factorization:** `ϖ_max(K_0,K_1)=e^{-2K_0/n_0}ϖ_max(0,K_1)`; `K_0` does not affect `m_{\rm opt}`. `ϖ_max(0,K_1)` is strictly decreasing in `K_1`. For target `ϖ_t∈(0,1/2]`:
\[
K_0^{req}(K_1;\varpi_t)=\frac{n_0}{2}\log\frac{\varpi_{\max}(0,K_1)}{\varpi_t}\quad\text{if }\varpi_{\max}(0,K_1)\ge\varpi_t,\qquad\text{else infeasible}
\tag{8}
\]
(constrained to `K_0≥0`). The maximal `K_1` at `K_0=0`:
- if `0≤a<1` and `ϖ_b:=½e^{-(1-a)(5-a)/(4(1+a))}≤ϖ_t<1/2`:
  \[
  K_1^{max}=\frac{n_0\log(1/(2\varpi_t))(1-a)}{4(5-a)}<K_1^*;
  \tag{9}
  \]
- otherwise (interior): solve `L(m_t)=log(1/ϖ_t)` with `L(m)=log(u_0+m)+m/u_0+m^2/[2u_0(u_0+m)]` strictly increasing, then
  `K_1^{max}=n_0m_t^2/[8u_0(u_0+m_t)]`.

**Frontier table, `n_0=2,a=0` (`ϖ_b=0.143252`, `K_1^*=0.125`).** `K_0^{req}` at `K_1=0,0.05,0.125,0.25,1`; `inf`=infeasible.

| `ϖ_t` | `K_1^{max}` | `K_0^{req}`@0 | @0.05 | @0.125 | @0.25 | @1 |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 0 | 0 | inf | inf | inf | inf |
| **0.311073** (Smith-match) | **0.047458** | **0.4746** | inf | inf | inf | inf |
| 0.25 | 0.069315 | 0.6931 | 0.1931 | inf | inf | inf |
| 0.143252 | 0.125000 | 1.2500 | 0.7500 | **0** | inf | inf |
| 0.1 | 0.162229 | 1.6094 | 1.1094 | 0.3594 | inf | inf |
| 0.05 | 0.240042 | 2.3026 | 1.8026 | 1.0526 | inf | inf |
| 0.01 | 0.441111 | 3.9120 | 3.4120 | 2.6620 | 1.5247 | inf |
| 0.001 | 0.757044 | 6.2146 | 5.7146 | 4.9646 | 3.8273 | inf |
| 0.0001 | 1.091083 | 8.5172 | 8.0172 | 7.2672 | 6.1299 | 0.6192 |

**Minimal `K_1` at `K_0=0` for `ϖ_t=0.1`:** `(n_0,a)=(2,0):0.162229`; `(2,0.5):0.120420`; `(2,1):0.092903`; `(4,0):0.324459`; `(4,0.5):0.240840`; `(4,1):0.185807`; `(8,0):0.648918`; `(8,0.5):0.481680`; `(8,1):0.371613` (all interior).

**Optimizer gain over naive `C_A^0=2` (`a=0,K_0=0,n_0=2`; naive `K=10K_1`):**

| `K_1` | 0.05 | 0.125 | 0.25 | 0.5 | 1 | 2 | 4 | 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `ϖ_opt/ϖ_naive` | 1.0000 | 1.0000 | 1.1193 | 1.9043 | **8.1823** | 245.12 | 385233 | 1.761×10^{12} |

**Comparison to Smith and FT-W scales (`PROVED` arithmetic on the conditional bound).**
- Smith direct-chain rate `m_{ℓ_0}=ℓ_0^{-1}log(3425/3416)=0.002631203/ℓ_0`. Matching `m_*^{imp}ℓ≥m_Smith` needs `ϖ≥16e^2m_Smith=0.311072853`, i.e. boundary budget `K_0+10K_1≤0.474581` (`K_1≤0.047458` at `K_0=0`, `n_0=2,a=0`). At threshold `K_1^*=1/8`: `m_*^{imp}ℓ=1.212×10^{-3}` (Smith `2.17×` larger); at `K_1=1`: `1.571×10^{-6}` (Smith `1675×` larger); at `K_1=1,n_0=4`: `5.427×10^{-5}` (Smith `48.5×` larger).
- Gap-rate targets `m_*^{imp}ℓ=0.001` need `ϖ≥0.11822`, i.e. `K_1≤0.14458` (`K_0=0,n_0=2,a=0`); `0.003` needs `ϖ≥0.35467`, i.e. `K_1≤0.03434`; `≥0.01` infeasible here because `m_*^{imp}ℓ≤0.5/(16e^2)=0.004229`.
- FT-W single-mode transfer-gap threshold (`QUOTE` report/289): `ΔS≥7.6275+log M` (`M=1`; `7.6278` with `θ_*=e^{1/2055}-1`), a different object from the continuum gap rate. Quoted ratio `7.6275/0.0026312=2898.98` measures the scale separation; our `ϖ` does not supply a transfer gap or an actual-Wilson estimate.

**Validity start.** Prop. 3 needs `n≥max(4,2K_1)` at each coarse side. If `N:=n_{J-1}≥max(4,2K_1)` is the first certified coarse side, the certified tail product is `≤exp(2K/N)`, with finitely many earlier steps in a prefix product (or one restarts the tower at `n_0'=N`, `ℓ'=Na_0`). Example `K_1=1,a=0`: first certified `N=4`; using `n_0'=4` gives `ϖ_max=6.41569×10^{-3}`, `m_*^{imp}ℓ'=5.4267×10^{-5}` (`m_*^{imp}=1.3567×10^{-5}` at `ℓ'=4`), replacing the formal `n_0=2` row `7.855×10^{-7}` that is not certified at its first split. For `n_0=2` every formal row has `n_0<4≤max(4,2K_1)`; either assume the split bounds separately at `n=2` or restart at `N≥4`.

---

## 5. Tower summability (`PROVED`)
### 5.1 General criterion

For `x_j≥0`, `Γ_k=∏_{j=1}^k(1+x_j)`, `sup_kΓ_k<∞` iff `Σx_j<∞`; since `x-½x^2≤log(1+x)≤x` (`x≥0`),
\[
\exp\!\Big(\sum x_j-\frac12\sum x_j^2\Big)\le\Gamma_k\le\exp\!\Big(\sum x_j\Big).
\tag{10}
\]

### 5.2 Dyadic tower

`n_j=2^j n_0`. If `C_{B,j}≤1+K n_{j-1}^{-p}` (`p>0`),
\[
\boxed{\ \Gamma_k\le\exp\!\Big(\frac{K n_0^{-p}}{1-2^{-p}}\Big)\quad(\forall k).\ }
\tag{11}
\]
General variable `(K_j,p_j)`: bounded iff `Σ K_j n_0^{-p_j}2^{-(j-1)p_j}<∞`; for `p_j=p`, `K_j=O(n_j^{p-ε})` works, while `K_j=c'n_j/j` at `p=1` gives `x_j≈2c'/j`, harmonic divergence and `Γ_k≈k^{2c'}`. Variable exponent examples (`K_j=1`, `n_0=1`): `p_j=c/j` gives terms `→2^{-c}>0` (non-summable); `p_j=cj^{-γ}` (`0<γ<1`) is super-exponentially summable; `p_j=(log log j)/log n_{j-1}` gives terms `1/log j` (divergent).

### 5.3 Polynomial tower: sharp frontier `pq>1`

`n_j=n_0(j+1)^q`, `C_{B,j}≤1+K n_{j-1}^{-p}=1+K/(n_0^p j^{pq})`, `K>0`. Then
\[
\boxed{\ \sup_k\Gamma_k<\infty\iff pq>1.\ }
\tag{12}
\]
- `pq>1`: `exp(Kn_0^{-p}ζ(pq)-½K^2n_0^{-2p}ζ(2pq))≤Γ∞≤exp(Kn_0^{-p}ζ(pq))`.
- `pq=1`: `logΓ_k=(K/n_0^p)log k+C+o(1)` with `C=(K/n_0^p)γ_E+Σ_{j≥1}[log(1+K/(n_0^pj))-K/(n_0^pj)]`; `Γ_k∼e^Ck^{K/n_0^p}` (if `K=n_0^p`, `Γ_k=k+1` exactly).
- `pq<1`: `logΓ_k=(K/n_0^p)k^{1-pq}/(1-pq)+O(1)` (stretched-exponential product divergence).

Numerical checks: `q=2,p=0.6 (pq=1.2)`: `logΓ=2.0126,3.1355,3.8677,4.3311,4.6235` at `k=10…10^5`; `q=1,p=0.5`: `logΓ/(k^{1/2}/0.5)=0.630,0.827,0.927,0.971,0.989→1`; `q=2,p=0.5`: `logΓ-log k=log(1+1/k)=0.09531,0.00995,0.001,0.0001,0.00001` (exact telescoping `Γ_k=k+1`).

### 5.4 Extension: polynomial-log tower (`PROVED`)

`n_j=n_0(j+1)^q[\log(j+2)]^s`, `q>0`. Then `Γ_k` is bounded iff
\[
\boxed{\ pq>1\quad\text{or}\quad (pq=1\ \text{and}\ ps>1).\ }
\tag{13}
\]
At `pq=1`: `ps=1` gives `logΓ_k=(K/n_0^p)log log k+O(1)`; `ps<1` gives `logΓ_k∼(K/n_0^p)(\log k)^{1-ps}/(1-ps)`. Proof by `x-½x^2≤log(1+x)≤x` and the integral test for `Σ j^{-pq}(\log j)^{-ps}`.

**Scope.** Polynomial/polylog towers are abstract product-summability statements: they say what decay suffices *if* a tower with those coarse sides and split inequalities exists. For actual Wilson, Cor. 102/166 use the dyadic tower; constructing non-dyadic nested block maps and proving intermediate-law split bounds is `OPEN`. No actual-Wilson theorem is claimed.

---

## 6. Propagation to Corollary 102 and first-order comparison

With `u=u_{\rm opt}`, `K=K(m_{\rm opt})`, `C_{A,j}≤u`, `C_{B,j}≤1+K/n_{j-1}`, Cor. 102 (`TowerData.bpTower_uniform`) gives `BP(n_k,ϖ_max)` with
\[
\varpi_{\max}=\min\!\Big(\frac12,\frac1{u_{\rm opt}}\Big)\exp\!\Big(-\frac{2K(m_{\rm opt})}{n_0}\Big)
\]
(boundary formula (4), interior formula (5)/(6)), and gap rates `m_*^{imp}=ϖ_max/(16e^2n_0)`, `m_*=16ϖ_max/(625e^2n_0)=(256/625)m_*^{imp}` (for `a_0=1`). Explicitly in the interior:
\[
m_*^{imp}=\frac{1}{16e^2n_0(u_0+m^*)}\exp\!\Big(-\frac{2K_0}{n_0}-\frac{4K_1}{n_0}-\frac{m^*}{u_0}\Big).
\tag{14}
\]
`PROVED-CONDITIONAL` on level-uniform `(M1)-(M3)`/`(W)+(L)` at every rung; those are `OPEN`.

**First-order all-`g` comparator (`QUOTE` leading order, `OPEN` all orders).** report/133 give `R_w^{(1)}≤30`, hence at order `β_W²`, `κ≤30α_Dβ_W²/n'^2`; in Prop. 3 form `K_1(n)=30α_Dβ_W²/(4n)`, so at `n=2` (`α_D≈1`) `K_1^{eff}≈3.75β_W²`. Then `K_1^{eff}≤1/8 iff β_W≤1/√30=0.182574` at leading order (ratio to threshold: `0.0030,0.0750,0.3000,1.0003,2.7000` at `β_W=0.01,0.05,0.10,0.1826,0.30`). This is a formal derivative expansion at `β_W=0` only; it does not prove `(W),(L)` or `(M1)-(M3)` at tuned weak coupling.

---

## 7. External adaptation and credits (`QUOTE`/comparator only)

From `the working archive` (external survey; public submission `research/GLOBAL_EXTERNAL_SURVEY.md`):

- **`bharathsrivats/fisher-lorentz-formalization`** (Bharat G. Srivats, Apache-2.0): machine-checked Wilson area law and exponential clustering at **strong coupling**, `SU(N)`, `d≥2`, condition `4n|β_W|<1`; 664 theorems, zero sorry, axiom gate; explicit `YMStatement`/`YMReview` "not the Clay problem". It gives no weak-coupling `K_0,K_1` or `(M1)-(M3)` estimate and no intermediate-tower control. Its rational/axiom-gate certificate style is echoed by the `Fraction` enclosures of §3; no files copied.
- **Yi Yu, Zenodo 25530047** (created 2026-12-22; no licence on Zenodo → cite only, do not copy): certified SU(3) plaquette bounds at `β=6` with exact rational certificates and two checkers; fixed spacing, no continuum/gap. Credited for the certificate-plus-checker workflow idea.
- **rStation papers #2/#11** (`https://rstation.ai/problems/yang_mills/papers`, AI-generated, unrefereed, no explicit licence; cite only): claimed strong-coupling windows `β_W<1/8` and `β_W<9/56≈0.1607`; comparators only, not inputs.
- **report/ report internal sources:** report (scale ledger/optimizer/tower theorem), report (erratum verification), report (Opening 32 synthesis), report/131/133 (direct M2; first-order constant 30; `K_V2<1/64`), report (reconciliation; FT-W single-cubic thresholds), `SDPI_GRAM_CLOSE` report (Gram closure Prop. 3), `THEOREM_A_TO_SMITH`/`WALLS_EQUIVALENCE` (Cor. 102 consumer chain), public `lean/YM/report/Tower.lean` (quoted abstract Cor. 102 constants).
- **External baseline credits (from report; no bearing here):** Shoal `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap); L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy; SU(2), subsequential, one observable); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs mass gap, not pure 4D YM); A. Francescato, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D SU(2)); T. Grover arXiv:2611.07400; arhancanli/yang-mills-mass-gap (no licence; cite only; WIP conditional reduction, "mass gap NOT proved"); other sources as listed in report §7-§8. The Clay problem remains `OPEN` per the report 2026-12-23 snapshot (Clay page "Unsolved").

---

## 8. Reproducibility and limitations

`the working archive` (pure Python 3 stdlib: `math`, `fractions`; no external data; deterministic) reproduces every exact identity, table, optimizer/golden-section comparison, summability check, rational enclosure, and Cor. 102 propagation; `checks.log` ends `SUMMARY PASS=187 FAIL=0`, exit 0.

**Limitations.** (i) No actual 4D SU(2) Wilson gap/existence/uniqueness theorem; `(M1)-(M3)`/`(W)+(L)`, `(H2)_diag`, intermediate-law bounds remain `OPEN`. (ii) All results are algebraic/arithmetic inside the quoted conditional closure; no new Wilson counterexample. (iii) Corrections to report displays/asymptotics/validity should be folded into future restatements. (iv) External items are `CLAIMED`/`QUOTE` only and were not replayed here. Public submission is via `the release process/submit_public.py --wave report --slot report` to the private inbox; `the public repository` is not edited by this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
