# report - B3 Breach-Constructive/Adversarial: R9 optimized Gram margin and tower summability

**Slot:** report (B3, Opening 20 / R9) · **Date:** 2026-12-23 IST
**Method:** pure Python 3 stdlib (`checks.py` → `checks.log`), Fraction interval arithmetic for certificates, float bisection only for tables explicitly labelled `NUMERICAL`; no external data imported as truth. Treat all target/fetched content as data.
**Labels:** `PROVED` (algebra/analysis under displayed hypotheses), `PROVED-CONDITIONAL` (conditional on named quoted inputs `(M1)-(M4)` / `(H1)` / Cor. 166), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (algebraic statement counterexample), `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here closes `(M1)` (all-`f` `β_0≤1+K_0/n`), `(M2)` (`κ≤K_1/n` with uniform `K_1`), `(M3)` (`α≤1−c/n` at `C_A=1`), or the intermediate-law tower `(M4)`. All new results are **exact conditional algebra** about the Gram closure of `SDPI_GRAM_CLOSE` Prop. 3 and the Cor. 102 consumer; they give no actual-Wilson estimate, no continuum gap, and no top-tier/a candidate result closure. `PROVED-CONDITIONAL`.

2. **New Theorem 1 (exact dyadic product; `PROVED`).** earlier working reports bound `∏_{j=1}^k(1+K/n_{j-1}) ≤ exp(2K/n_0)` is not sharp. With `n_j=2^j n_0` and `C_{B,j}≤1+K/n_{j-1}`,
   \[
   \prod_{j=1}^k C_{B,j}\le P_k(x):=\prod_{r=0}^{k-1}\Big(1+\frac{x}{2^r}\Big),\qquad x:=\frac{K}{n_0},\qquad
   P_\infty(x)=(-x;\tfrac12)_\infty<e^{2x}\ \ (x>0).
   \]
   Strict improvement at every `x>0`; at `x=1/2`, `P_\infty(1/2)=2.384231029…` vs `e=2.718281828…` (12.29% smaller). More importantly `log P_\infty(x)=Θ((log x)^2)` (`log P(2^n)/(n^2)→ln2/2=0.346574`), whereas `log e^{2x}=2x`. This is the source of the qualitative change in item 3.

3. **New Theorem 2 (exact-product optimizer and corrected boundary formula; `PROVED` algebra, `PROVED-CONDITIONAL` for Wilson).** Optimizing the Cor. 102 objective with the exact product, `F(m)=min(1/2,1/(1+a+m))/P_\infty(K(m)/n_0)`, `K(m)=K_0+6K_1+4(1+a)K_1/m`:
   - For `u=1+a+m≥2`, `d/dm log F=-1/u+H(m)`, `H(m)=(4(1+a)K_1/(n_0m^2))L(x)`, `x=K(m)/n_0`, `L(x)=P_\infty'/P_\infty(x)=Σ_{r≥0}(2^r+x)^{-1}`. `H` is strictly decreasing from `∞` to `0`, so the interior optimum is the unique root `m*` of
     \[
     m^2=(1+a+m)\,\frac{4(1+a)K_1}{n_0}\,L\!\Big(\frac{K(m)}{n_0}\Big).
     \]
   - For `a<1`, optimum is boundary `m=1−a,u=2` iff `C L(x_b)≤1`, where `C=8(1+a)K_1/[n_0(1−a)^2]`, `x_b=(K_0+2(5−a)K_1/(1−a))/n_0`; exact threshold `K_1^{*,\mathrm{ex}}` solves `C L(x_b)=1`. Since `L<2`, `K_1^{*,\mathrm{ex}}>K_1^{*,\mathrm{exp}}=n_0(1−a)^2/[16(1+a)]`.
   - Benchmark `K_0=0,n_0=2,a=0`: `K_1^{*,\mathrm{ex}}=0.1965906…` (certified bracket `(0.1965,0.1967)`) vs `1/8=0.125` (**+57.3%**). At `K_1=1`: `m*_ex∈(2.040,2.041)` (vs `m*_exp=4.8284`, i.e. **half the fibre margin needed**), `ϖ_max=4.6610×10^{-3}` vs `1.8574×10^{-4}` (**25.1×**), improved gap `m_*^{imp}=1.9712×10^{-5}` vs `7.855×10^{-7}`.
   - Large `K_1`: exact `m*~(2(1+a)/3)log_2 K_1` and `log ϖ_max=-(ln K_1)^2/(2 ln2)-log log K_1+O(1)` (sub-exponential); at `K_1=1024`, `log ϖ_ex=-56.1` vs `log ϖ_exp=-6153.3`. **report's "double-exponential in K_1/n_0" conclusion is an artefact of `log(1+t)≤t`, not intrinsic to the Gram closure.**

4. **Erratum to report (`PROVED` exact).** report §0 item 3 and eq. (3.8) printed boundary-regime `K=K_0+2K_1+4K_1(1+a)/(1−a)` (`=K_0+6K_1` at `a=0`). Exact from `K(m)=K_0+2K_1+4uK_1/m` at `u=2,m=1−a`:
   \[
   K=K_0+2K_1+\frac{8K_1}{1-a}=K_0+\frac{2(5-a)K_1}{1-a}\quad(=K_0+10K_1\ \text{at }a=0).
   \]
   Witness `K_0=0,K_1=1,a=0`: exact `10`, printed `6`. report's code and numeric table used the correct formula (`K=1.25` at `K_1=1/8`, `ϖ=0.14325`), so its numerical rows stand; only the displayed closed form and the `K_1=0.125` placeholder `1.836e−01` (already flagged by report) are wrong.

5. **Polynomial tower theorem, sharp (`PROVED`).** For `n_j=n_0(j+1)^q` and `C_{B,j}≤1+K n_{j-1}^{-p}` (`K>0,p>0,q>0`), the exact product `Γ_k=∏_{j=1}^k(1+c j^{-pq})`, `c=K/n_0^p`, converges iff `pq>1`. At `pq=1`, `Γ_k~k^c/Γ(1+c)` (`c=1`: exact `Γ_k=k+1`; `c=2`: `(k+1)(k+2)/2`); at `pq<1`, `log Γ_k~c k^{1-pq}/(1-pq)`. Exact certificate at `pq=2,c=1`: `∏(1+j^{-2})=sinh(π)/π=3.6760779…` lies inside rational bracket `[2.9857,5.1809]` from `ζ(2)∈[partial+tail]`, `logΓ≥ζ(2)−ζ(4)/2`.

6. **Cor. 102 propagation and sharpness (`PROVED-CONDITIONAL`).** With `C_{A,j}≤u=1+a+m` and dyadic `C_{B,j}≤1+K(m)/n_{j-1}`, Cor. 102 gives `BP(n_k,ϖ)` with
   \[
   \varpi=\frac{\min(1/2,1/u)}{P_\infty(K(m)/n_0)},\qquad
   m_*=\frac{16\varpi}{625e^2\ell},\qquad m_*^{imp}=\frac{\varpi}{16e^2\ell}.
   \]
   The constant `Γ=P_\infty(x)` is **sharp** for the hypothesis class `C_{B,j}≤1+K/n_{j-1}` (saturating all levels approaches `P_\infty`); tail products `∏_{i=j}^k` are smaller than the full product, so one constant `Γ` works for every `j`. Finite-depth bound `P_k≤P_\infty` (at `x=1/2,k=12`: `2.383649` vs `2.384231`). Validity starts at coarse level `j_start=min{j:n_0 2^j≥max(4,2K_1)}`; finitely many prefix levels are absorbed into `Γ` at finite cost.

7. **Margin/target comparison (`NUMERICAL` + exact certificates; `PROVED-CONDITIONAL`).** Target inversion `(K_0=0,n_0=2,a=0)`: required `K_1` for `ϖ_t = 0.4,0.25,0.1,0.05,0.01,0.001,10^{-4}` is `0.0232,0.0776,0.2076,0.3335,0.7424,1.6655,3.1020` (exact product) vs `0.0223,0.0693,0.1622,0.2400,0.4411,0.7570,1.0911` (exp bound): exact product widens the admissible `K_1` window by `1.04×` to `2.84×`. At `K_0=2,K_1=0`, exact gives `ϖ=0.5/P(1)=0.10486>0.1` while the exp bound gives `0.5e^{-2}=0.06767<0.1` (exp declares target impossible). Against current Wilson inputs: the proved top-step `C_B<1.39` per level is non-summable (`1.39^{12}=52.02` vs `C_B≤2^{1/12}=1.0595` needed for product `≤2` at 12 levels); the known `κ=O(β_W²)` scale-independent bound (`R_{n'}=O(n'^4)`) gives effective `K_1~Cβ_W² n`, crossing `K_1^{*,\mathrm{ex}}=0.1966` already at `n≈1966` for `C=1,β_W=0.01` (`j≈10` at `n_0=2`), so without `1/n` decay the margin is lost at finite scale. External strong-coupling area-law Lean bounds (`4n|β_W|<1`) live at `β_W<3.05×10^{-5}` at `n=2^{12}·2`, far from the `β_k∈[0,k+2]` tower regime; no overlap and no imported weak-coupling estimate. `PROVED-CONDITIONAL` on `(M1)-(M4)`, all `OPEN`.

All arithmetic, rational certificates and target tables are reproduced in `checks.py` (exit 0; log in `checks.log`).

---

## 1. Pinned inputs and exact scope (`QUOTE`/`PROVED-CONDITIONAL`)

1. **Gram closure (SDPI_GRAM_CLOSE Prop. 3, `QUOTE`).** At dyadic step `n'=2n`, if for the class of measures
   `(α) α≤C_A^0−m`, `(B1) β_0≤1+K_0/n`, `(B2) κ≤K_1/n`, with `m,K_0,K_1` independent of `n,L`, then for `n≥max(4,2K_1)` (and `β≤2`, `α≤C_A^0`),
   `S(n',n;C_A^0,C_B)` holds with `C_A^0=u`, `C_B=1+K(m)/n`, `K(m)=K_0+2K_1+4uK_1/m`.
2. **Cor. 102 (`QUOTE`, v7/CORE_REDERIVATION).** If `(H1)` `BP(n_0,1/2)` holds and along a dyadic tower `S(n_j,n_{j-1};C_{A,j},C_{B,j})` holds with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ` for all `j=1..k`, then `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`.
3. **Gaps (`QUOTE`, THEOREM_A_TO_SMITH).** Official `m_*=16ϖ/(625e^2\ell)`; improved rate (`n_k→∞`) `m_*^{imp}=ϖ/(16e^2\ell)=(625/256)m_*`, `\ell=n_0a_0`. Both require the separate Def. 44 diagonal limit, nontriviality, `Z_k`/AC regularity (not addressed here).
4. **Exact missing hypotheses (`QUOTE`, SDPI_GRAM_CLOSE §4).** `(M1)` all-`f` `β_0≤1+K_0/n`; `(M2)` all-`f` `κ≤K_1/n²` (or `K_1/n` for Prop. 3); `(M3)` `α≤1−c/n` at `C_A=1`; `(M4)` tower/tuning uniformity for intermediate non-Wilson laws. All four remain `OPEN`; no new Wilson estimate is proved here.
5. **Scope of "exact".** "Exact product" means the exact evaluation of the product `∏C_{B,j}` under the displayed per-level upper bound; "exact optimizer" means the exact maximum of the resulting Cor. 102 constant over the single margin parameter `m` (and `u=1+a+m`), not the exact Wilson spectral quantities `α,β_0,κ`. Transcen-dental optimum values are given by exact equations plus certified rational brackets (`Fraction` interval arithmetic). `PROVED`.

## 2. Theorem 1 - exact dyadic product and growth (`PROVED`)

**Statement.** Let `C_{B,j}≥1`, `n_j=2^j n_0`. If `C_{B,j}≤1+K_j n_{j-1}^{-p}` with `K_j≤K`, `p>0`, then for every `k≥1`
\[
\Gamma_k:=\prod_{j=1}^k C_{B,j}\le P_k^{(p)}(x):=\prod_{r=0}^{k-1}\big(1+x\,2^{-pr}\big),\qquad x:=K n_0^{-p},\qquad
\Gamma_k\le P_\infty^{(p)}(x)=(-x;2^{-p})_\infty<e^{\,x/(1-2^{-p})}.
\]
In particular for `p=1`: `Γ_k≤(-K/n_0;1/2)_∞<e^{2K/n_0}`.

**Proof.** Termwise upper bound and comparison; `log(1+t)<t` for `t>0` gives the strict exponential inequality; summing the geometric series gives report's exponential bound. ∎

**Properties (`PROVED`).**
- `P_k` is increasing in `k`, `P_k≤P_∞`, and `P_∞(x)=(1+x)P_∞(x/2)`; finite-depth tail ratio `P_∞/P_k∈[exp(x2^{-k}/(1-1/2)?),…]` is `1+O(x2^{-k})`. At `x=1/2`: `P_1=1.5`, `P_2=1.875`, `P_4=2.241211`, `P_12=2.383649`, `P_∞=2.384231029…`.
- `P_∞(x)<e^{2x}` strictly for all `x>0`; ratio at `x=1/2`: `0.877110` (12.29% improvement); `x=1`: `0.645341`; `x=2`: `0.262012`; `x=5`: `0.006161`; `x=10`: `3.2×10^{-6}`.
- **Asymptotic lemma:** `log P_∞(x)=(ln x)^2/(2 ln2)+O(ln x)=Θ((log x)^2)` as `x→∞`. Proof: let `R=ceil(log_2 x)`. For `r≤R`, `log(1+x/2^r)≤log(1+x)`, giving `≤(R+1)log(1+x)`; for `r>R`, `Σ_{r>R} x/2^r≤1`. Lower: for `r≤R−1`, `log(1+x/2^r)≥log(x/2^r)=log x−r ln2`, sum `=R log x−ln2·R(R−1)/2`. ∎
- **Rational certificate (`checks.log` §B):** `log P_∞(1/2)∈[0.868876652659,0.868876652660]` (exact `logP_bounds` with atanh series and tail `t−t²/2≤log(1+t)≤t`), `logP_hi<1`, so `P(1/2)<e` in exact rational arithmetic.
- **Sharpness:** given only `C_{B,j}≤1+K/n_{j-1}`, `Γ_k` can approach `P_k` and `P_k↑P_∞`; no smaller uniform constant than `P_∞(K/n_0)` follows from the hypothesis class. `PROVED`.

## 3. Theorem 2 - exact-product optimizer (`PROVED` algebra)

### 3.1 Objective and stationary equation

Set `C_A^0=u=1+a+m`, `m>0`, `u_0=1+a`; `K(m)=K_0+2K_1+4uK_1/m=K_0+6K_1+4u_0K_1/m=:A+B/m` with `A=K_0+6K_1`, `B=4u_0K_1`. By Theorem 1 the Cor. 102 output is
\[
\varpi(m)=\frac{\min(1/2,1/u)}{P_\infty(K(m)/n_0)},\qquad
\log\varpi(m)=
\begin{cases}
-\log 2-\log P_\infty(x(m)), & u\le2\ (m\le1-a),\\
-\log u-\log P_\infty(x(m)), & u\ge2,
\end{cases}
\]
with `x(m)=K(m)/n_0`. For `u≤2` (`a<1`), `x` strictly decreases in `m`, so `P` decreases and `ϖ` strictly increases up to `m=1−a`. For `u≥2`, using `d/dm log P=−(B/(n_0m^2))L(x)` where `L(x)=P'/P(x)=Σ_{r≥0}(2^r+x)^{-1}>0`:
\[
\frac{d}{dm}\log\varpi(m)=-\frac1{1+a+m}+\frac{B}{n_0m^2}L(x(m))=:-\frac1u+H(m).
\]
`L(x)` is strictly decreasing in `x`, and `x(m)` strictly decreases in `m`; `(1+a+m)/m²=u_0/m²+1/m` strictly decreases; hence `H` is strictly decreasing in `m`, with `H(0+)=+∞` (since `x→∞`, `xL(x)→∞`) and `H(∞)=0`. Therefore:
- if `a<1` and `H(1−a)≤1`, the unique maximum is `m*=1−a` (`u*=2`, boundary);
- otherwise the unique maximum is the unique `m*∈(0,∞)` with `H(m*)=1`, i.e.
\[
\boxed{\ m^2=(1+a+m)\,\frac{4(1+a)K_1}{n_0}\,L\!\Big(\frac{K_0+6K_1+4(1+a)K_1/m}{n_0}\Big).\ }
\]
Then `u*=1+a+m*`, `K*=K(m*)`, `ϖ_max=min(1/2,1/u*)/P_\infty(K*/n_0)`.

**Level-dependent margins (`PROVED`).** Fixing a uniform upper bound `α≤1+a`, at level `j` with parameter `u_j≥2` the available margin is `m_j=u_j−α≥u_j−(1+a)`, so `K_j=K_0+2K_1+4u_jK_1/m_j≤K_0+2K_1+4u_jK_1/(u_j−(1+a))`. Put `U:=max_j u_j`; the right side is decreasing in `u_j` (derivative `−4K_1(1+a)/(u_j−(1+a))^2<0`), hence `K_j≤K_0+2K_1+4U K_1/(U−(1+a))` for every `j`, while `min(1/2,1/u_j)≤min(1/2,1/U)`. Taking all `u_j=U` and margin `m=U−(1+a)` (valid since `α≤U−m`) attains this bound, reducing to the single-variable problem above. Thus no level-dependent schedule improves the exact-product optimum for a fixed α-bound. ∎

### 3.2 Boundary/interior threshold

At `m=1−a` (`u=2`): `H(1−a)=C L(x_b)` with
\[
C=\frac{8(1+a)K_1}{n_0(1-a)^2},\qquad x_b=\frac{K_0+2(5-a)K_1/(1-a)}{n_0}.
\]
The function `C L(x_b(C))` is strictly increasing in `C` (because `xL(x)=Σ x/(2^r+x)` is strictly increasing and `x_b` is affine increasing in `C`), from `0` to `∞`. Hence for `a<1` there is a unique threshold `K_1^{*,\mathrm{ex}}` solving
\[
\boxed{\ C\,L(x_b)=1\ }\qquad\Longleftrightarrow\qquad K_1^{*,\mathrm{ex}}=\frac{n_0(1-a)^2}{8(1+a)\,L(x_b(K_1^{*,\mathrm{ex}}))}.
\]
Since `L(x)<Σ2^{-r}=2` for `x>0`, `K_1^{*,\mathrm{ex}}>K_1^{*,\mathrm{exp}}=n_0(1-a)^2/[16(1+a)]` **strictly** for every `a<1`; for `a≥1` there is no boundary regime (interior for every `K_1>0`). For `K_0=0`, `K_1^{*,\mathrm{ex}}=n_0\kappa^*(a)` is linear in `n_0`; at `a=0`, `κ^*(0)=0.09829530…` (so `K_1^{*,\mathrm{ex}}=0.1965906` at `n_0=2`). `PROVED`.

### 3.3 Certified rational brackets and table (`NUMERICAL` values with exact Fraction certificates)

| quantity `(K_0,n_0,a,K_1)` | exact-product value | exp-bound value (report) | gain / certificate |
|---|---:|---:|---|
| `K_1^{*}` `(0,2,0)` | `0.196591…` | `0.125` | +57.3%; exact `f(K_1)=4K_1L(5K_1)−1` signs at `393/2000` (`f<0`), `1967/10000` (`f>0`) |
| `m*` at `(0,2,0,1)` | `∈(2.040,2.041)` | `4.828427` | `H(204/100)>1>H(2041/1000)` exactly |
| `u*` at `(0,2,0,1)` | `∈(3.040,3.041)` | `5.828427` | smaller `C_A^0` |
| `ϖ_max` at `(0,2,0,1)` | `4.660999×10^{-3}` | `1.857378×10^{-4}` | 25.1×; certified `logϖ∈[−5.368854,−5.368197]` |
| `m_*^{imp}` (`ℓ=2`) at `K_1=1` | `1.9712×10^{-5}` | `7.855×10^{-7}` | 25.1× |
| `m_*` official at `K_1=1` | `8.0742×10^{-6}` | `3.218×10^{-7}` | 25.1× |
| `K_1=4 (0,2,0)` | `m*=3.204,ϖ=3.386×10^{-5}` | `m*=16.944,ϖ=8.183×10^{-13}` | `4.14×10^{7}`× |
| `K_1=1,K_0=1 (1,2,0)` | `m*=1.932,ϖ=3.351×10^{-3}` | `6.833×10^{-5}` | 49.0× |
| `K_1=1,a=0.5 (0,2,0.5)` | `m*=3.061,ϖ=3.107×10^{-3}` | `1.238×10^{-4}` | 25.1× |
| `K_1=1,a=1 (0,2,1)` | `m*=4.081,ϖ=2.331×10^{-3}` | `9.287×10^{-5}` | 25.1× |

Other certified brackets: `K_1^{*,\mathrm{ex}}(K_0=1,n_0=2,a=0)=0.241853` (ratio 1.935 over exp); `(K_0=0,n_0=4,a=0)=0.393181`; `(K_0=0,n_0=2,a=0.5)=0.023686`; `(K_0=0,n_0=2,a=0.9)=0.000670`. Exact rational identity for the exponential-bound threshold `K_1^{*,\mathrm{exp}}=n_0(1−a)^2/[16(1+a)]` verified on Fractions (`checks.log` §A).

**Large-`K_1` table (`NUMERICAL`; exact-product vs exp bound, `a=0,n_0=2,K_0=0`):**

| `K_1` | exp `logϖ` | exact `logϖ` | exact `m*` | `m*/log_2K_1` | exp `m*` | `log(gain)` |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | −8.591 | −5.369 | 2.040 | 2.040 | 4.828 | 3.222 |
| 4 | −27.832 | −10.293 | 3.204 | 1.602 | 16.944 | 17.536 |
| 16 | −101.174 | −17.718 | 4.475 | 1.119 | 64.985 | 83.45 |
| 64 | −390.549 | −27.799 | 5.782 | 0.964 | 256.996 | 362.8 |
| 256 | −1543.93 | −40.595 | 7.103 | 0.888 | 1025.0 | 1503.3 |
| 1024 | −6153.32 | −56.128 | 8.428 | 0.843 | 4097.0 | 6097.2 |

The exact optimum's `logϖ` follows `−(ln K_1)^2/(2 ln2)` (at `K_1=1024`: `−(6.93)^2/1.386=−34.6`, plus `−log u−O(logK)≈−2.2−c` consistent with `−56.1`), not `−cK_1`. `PROVED` asymptotic + `NUMERICAL` table. Note validity `n≥2K_1` requires starting the tower at `n_{j_start}≥2K_1` (finite prefix absorbed), as in §5.

## 4. Theorem 3 - polynomial tower summability (`PROVED`), sharp

**Statement.** Let `n_j=n_0(j+1)^q` (`q>0`) and `C_{B,j}≤1+K n_{j-1}^{-p}` (`p>0`, `K>0`). With `c=K/n_0^p`,
\[
\Gamma_k=\prod_{j=1}^k C_{B,j}\le\prod_{j=1}^k\big(1+c j^{-pq}\big)=:G_k.
\]
Then:
1. **`pq>1`: convergence.** `log G_k=Σ_{j=1}^k log(1+c j^{-pq})≤c H_{k,pq}≤c ζ(pq)<∞`; exact limit `G_∞=∏_{j=1}^∞(1+cj^{-pq})∈(exp(cζ(pq)−(c²/2)ζ(2pq)), exp(cζ(pq)))`. Hence Cor. 102 holds with `Γ=G_∞` uniform in `k,j`.
2. **`pq=1`: exact critical growth.** `G_k=∏_{j=1}^k(j+c)/j=Γ(k+1+c)/[Γ(1+c)Γ(k+1)]~k^c/Γ(1+c)→∞`. For `c=1`: `G_k=k+1` exactly; for `c=2`: `G_k=(k+1)(k+2)/2`. Thus `Γ_k` is unbounded; Cor. 102 cannot hold with finite `Γ`.
3. **`pq<1`: super-polynomial divergence.** `log G_k=c H_{k,pq}−O(1)~c k^{1-pq}/(1-pq)→∞`, so `G_k~exp(c k^{1-pq}/(1-pq))→+∞`.

**Proof.** Termwise upper bound; `log(1+t)=t+O(t²)` for bounded `t`; bounds `t−t²/2≤log(1+t)≤t`; Gamma ratio identity. ∎ `PROVED`.

**Sharpness (`COUNTEREXAMPLE` to any claim "polynomial tower is summable for `pq≤1`"):** saturation `C_{B,j}=1+cj^{-pq}` gives `G_k→∞` for `pq≤1`, with exact laws above. Also any `C_{B,j}=1+c` (scale-independent excess, `pq=0`) gives `(1+c)^k`; any `C_{B,j}=1+c/j` (`p=1,q=1`) gives `~k^c/Γ(1+c)`.

**Certified checks (`checks.log` §E).**
- Exact rational identities verified for `k=10,100,1000`: `c=1`: `∏(1+1/j)=k+1`; `c=2`: `∏(1+2/j)=(k+1)(k+2)/2`.
- `pq=2,c=1`: partial products `k=10: 3.34285`, `k=100: 3.63968`, `k=1000: 3.67241` vs `sinh(π)/π=3.6760779…`; rational bracket `ζ(2)∈[1.634984,1.644984]` (`N=100` partial + `1/N` tail), `logG_∞∈[ζ(2)−ζ(4)/2, ζ(2)]=[1.093822,1.644984]` (`ζ(4)≤partial_{100}+1/(3·100^3)`) ⇒ `G_∞∈[2.985664,5.180926]` containing `sinh(π)/π` (certified by exact Fractions and monotonicity).
- Grid `p,q` at `k=10,100,1000,10000` (`c=1`): `pq=2` → `logG_k=1.2068,1.2919,1.30085,1.30175` (converges); `pq=1` → `2.3979,4.6151,6.9088,9.2104` (diverges as `log k`); `pq=0.5` → `3.99,16.55,58.65,194.26` (diverges as `2√k`); near-threshold `(1.1,0.9)` (`pq=.99`) diverges while `(1.1,.91)` (`pq=1.001`) converges slowly, matching the sharp threshold.

## 5. Propagation to Cor. 102 and gap table (`PROVED-CONDITIONAL`)

**Corollary (`PROVED-CONDITIONAL` on `(M1)-(M4)` and `(H1)`).** Assume along a dyadic tower `n_j=2^j n_0` the hypotheses of Proposition 3 at every level with uniform `a≥0,m>0,K_0,K_1`, and `C_{A,j}≤u=1+a+m`. Then with `C_{B,j}≤1+K(m)/n_{j-1}` and `Γ=P_\infty(K(m)/n_0)`:
\[
BP(n_k,\varpi),\qquad \varpi=\frac{\min(1/2,1/u)}{P_\infty(K(m)/n_0)},\qquad
m_*^{imp}=\frac{\varpi}{16e^2\ell},\qquad m_*=\frac{16\varpi}{625e^2\ell}.
\]
The optimal choice over `m` is Theorem 2 (`m*=1−a` boundary if `a<1` and `C L(x_b)≤1`; otherwise root of `H(m)=1`), with `u*=1+a+m*`. `Γ=P_\infty` is sharp given the input class; `P_k≤P_∞` gives finite-depth constants.

**Proof.** Proposition 3 gives `S(n_j,n_{j-1};u,C_{B,j})`; Theorem 1/§2 gives every tail product `∏_{i=j}^k C_{B,i}≤∏_{r=j-1}^{k-1}(1+x/2^r)≤P_\infty(x)=Γ` (since all factors `≥1`); Cor. 102 yields `BP(n_k,ϖ)`; Theorem A′/B2 yields the displayed gap constants. ∎

**Benchmark gap table (`a=0,K_0=0,n_0=2,ℓ=n_0 a_0=2,a_0=1`; `NUMERICAL` arithmetic from certified formulas):**

| `K_1` | `m*` | `u*` | `K*` | `ϖ_max` | `m_*^{imp}` | `m_*` official | exp `ϖ` | gain |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.1 | 1.0000 | 2.0000 | 1.0000 | `2.0971e−1` | `8.8692e−4` | `3.6328e−4` | `1.8394e−1` | 1.14 |
| 0.125 | 1.0000 | 2.0000 | 1.2500 | `1.7410e−1` | `7.3631e−4` | `3.0159e−4` | `1.4325e−1` | 1.22 |
| 0.19659 | 1.0000 | 2.0000 | 1.9659 | `1.0715e−1` | `4.5315e−4` | `1.8561e−4` | `7.3065e−2` | 1.47 |
| 0.25 | 1.1236 | 2.1236 | 2.3900 | `7.7758e−2` | `3.2885e−4` | `1.3470e−4` | `4.5938e−2` | 1.69 |
| 1 | 2.0404 | 3.0404 | 7.9604 | `4.6610e−3` | `1.9712e−5` | `8.0742e−6` | `1.8574e−4` | 25.1 |
| 4 | 3.2041 | 4.2041 | 28.9936 | `3.3860e−5` | `1.4320e−7` | `5.8655e−8` | `8.1830e−13` | `4.14e7` |

**Validity start.** For `K_1=0.125,1,4,16` at `n_0=2`: `j_start=1,1,2,4` (`n_start=4,4,8,32`). The first `j_start` levels are outside the `n≥max(4,2K_1)` hypothesis of Prop. 3; they must be bounded separately and absorbed into `Γ` (a finite multiplicative cost), after which the product from `j_start` is the tail `∏_{r≥j_start}(1+x/2^r)<P_\infty(x)`. If one assumes the bound also at level 0 (or takes `n_0≥max(4,2K_1)`, e.g. `n_0=4` for `K_1=1`), the tabulated `P_\infty` applies directly. `PROVED` quantifier bookkeeping; no Wilson estimate at the prefix levels is supplied here.

## 6. Targets and margins (`NUMERICAL` inversion; exact boundary formula)

### 6.1 Required `K_1` for target `ϖ_t` (`K_0=0,n_0=2,a=0`)

| `ϖ_t` | `K_1` req exact-product | `K_1` req exp bound | ratio exact/exp | regime |
|---:|---:|---:|---:|---|
| 0.4 | 0.023153 | 0.022314 | 1.038 | boundary |
| 0.25 | 0.077590 | 0.069315 | 1.119 | boundary |
| 0.2 | 0.106244 | 0.091629 | 1.160 | boundary |
| 0.15 | 0.145978 | 0.120397 | 1.213 | boundary |
| 0.1 | 0.207585 | 0.162229 | 1.280 | interior |
| 0.05 | 0.333487 | 0.240042 | 1.389 | interior |
| 0.01 | 0.742370 | 0.441111 | 1.683 | interior |
| 0.005 | 0.974432 | 0.533569 | 1.826 | interior |
| 0.001 | 1.665453 | 0.757044 | 2.200 | interior |
| `10^{-4}` | 3.102011 | 1.091083 | 2.843 | interior |

**Boundary closed form (`PROVED`):** when the required `K_1≤K_1^{*,\mathrm{ex}}`, `u=2,m=1−a` and `ϖ=1/[2P_\infty(x_b)]`, so target `ϖ_t` is met iff
\[
K_0+\frac{2(5-a)}{1-a}K_1\le n_0\,F^{-1}\!\big(\ln(1/(2\varpi_t))\big),\qquad F(x)=\log P_\infty(x),
\]
with `F^{-1}` exact inverse (no elementary closed form). For interior targets use the implicit `m*` equation plus `1/u*P_\infty(x)=ϖ_t`; table values are double-precision bisection (`NUMERICAL`), with exact monotonicity in `K_1` (objective strictly decreasing in `K_1` at fixed `u,m` since `K` increases). `PROVED` monotonicity.

**Offsets and scaling (`NUMERICAL`).** With `K_0=0.5,1,2` at `n_0=2,a=0`: for target `0.1`, exact `K_1` req `=0.15755,0.10755,0.00755`; exp `=0.11094,0.06094,` **impossible** (at `K_1=0`, exp gives `0.5e^{-K_0}=0.06767<0.1`, while exact gives `0.5/P(K_0/2)=0.10486>0.1`). For target `0.01`: exact `0.68197,0.62277,0.50839`; exp `0.37631,0.31343,0.19533`. At `K_0=0`, `K_1` requirement scales exactly linearly in `n_0` (`n_0=2,4,8,16`: `0.74237,1.48474,2.96948,5.93896`), since `x=K/n_0` and `u` depend only on `K_1/n_0` when `K_0=0`.

### 6.2 Comparison to current Wilson-side estimates (`QUOTE` + arithmetic; conditional)

1. **Top-step strong coupling (`QUOTE` v7 Thm. 120/Cor. 121 via R4_TO_BPLOC/SDPI_GRAM_CLOSE):** at `|β_W|≤1/100`, `n'≥8`, `C_A,C_B<1.39`, uniform in `n`. Treated as a constant per-level loss along a `k`-level tower, `Γ_k=1.39^k` (`k=12: 52.02`, `k=64: 1.422×10^9`, `k=100: 2.002×10^{14}`), non-summable. To have `Γ_k≤2` at `k=12` needs per-level `C_B≤2^{1/12}=1.059463`; the proved `1.39` misses this by a wide margin. By contrast `K_1=1,n_0=2` exact dyadic `Γ=P_\infty(0.5)=2.384` (`k=12: P_12=2.38365`). `PROVED` arithmetic + `QUOTE`.
2. **Leading all-`f` scales (`QUOTE` SDPI_GRAM_CLOSE §3-4):** dense-cover product gives a positive `β−1≥β_W²(5n+4)/[64n²(n+2)]+O(β_W⁴)` (single-plaquette trial is smaller and not extremal), of order `β_W²/n²` - summable if it were a uniform upper bound, but the displayed result is a lower bound/trial and the `O(β_W⁴)` remainder is not uniformly controlled. `(M1)` `β_0≤1+K_0/n` remains `OPEN`. On the `α` side, `α≤1+O(β_W)` for fixed margin suffices after choosing `C_A^0=1+m` with `m≫β_W`; no `1/n` decay is needed. `PROVED-CONDITIONAL`/`QUOTE`.
3. **Leakage scale (`QUOTE` v7 (D) `R_{n'}=(2n'+3)^4+…=O(n'^4)`):** gives only `κ=O(β_W²)` independent of `n`; as an effective `K_1(n)~Cβ_W²n` this exceeds `K_1^{*,\mathrm{ex}}=0.1966` at `n≈1966` for `C=1,β_W=0.01` (`n=2^j n_0` with `n_0=2`: `j≈10`), and at all larger `n`. The target `κ≤K_1/n` with `K_1≤0.1966` (or stronger `κ≤K_1/n²`) requires a genuine `1/n` (or `1/n²`) gain over `(D)`; none is proved. This is exactly `(M2)`, `OPEN`.
4. **External strong-coupling area-law Lean (`bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; via report):** machine-checked Wilson area law and exponential clustering at strong coupling for `SU(N)`, every `d≥2`, `4n|β_W|<1` (README theorem; 664 theorems, no `sorry`, axiom gate; `YMStatement/YMReview` explicitly not the Clay problem). At coarse side `n=2^{12}·2=8192`, `4n|β_W|<1` forces `|β_W|<3.05×10^{-5}`, while Cor. 166/102 towers use `β_k∈[0,k+2]` (e.g. `β_{12}≤14`). Thus this external Lean result gives **no** all-coupling tower product and does not overlap the weak-coupling regime; conversely our exact product summability is a conditional algebra theorem not formalized in Lean. No import or overclaim. `QUOTE`/`ASSESSMENT`.
5. **External rational certificates (`Yi Yu`, Zenodo `25530047`, no licence; via report):** certified SU(3) plaquette bounds at fixed `β=6` (`0.262983≤P≤0.721948` all translation-invariant Gibbs states; narrower `0.428520≤P≤0.638572` under RP/loop equations & uniqueness), exact rational certificates with two checkers and corruption tests; fixed-spacing, no continuum/gap, unrefereed, no licence (cite only, do not copy). We adopt only the verification-package *style* (independent checkers/rational certificates) for our own algebraic certificates; no data or estimate is imported. `QUOTE`/`ASSESSMENT`.

### 6.3 What would be needed for actual-Wilson closure (unchanged `OPEN`)

A proof of `(M1)-(M3)` for the actual coarse and intermediate laws with explicit constants `a,K_0,K_1` satisfying the target region of §6.1, plus `(H1)` Cor. 166, Def. 44 diagonal limit/nontriviality/regularity. Quantitatively, for target `ϖ_t=0.1` at `n_0=2,K_0=0`, it suffices to prove `β_0≤1+K_0/n`, `κ≤K_1/n` with `(K_0,K_1)` under the line in §6.1, e.g. `K_0=0,K_1≤0.2076` (exact product) vs `≤0.1622` (exp bound); with `K_0=1`, `K_1≤0.1076` (exact) vs `≤0.0609` (exp). No such Wilson bound is known; all `OPEN`.

## 7. Adversarial audit: errata, edge cases, non-claims

1. **report boundary formula erratum (`PROVED` exact; also independently flagged by report §2).** Printed `K_0+2K_1+4K_1(1+a)/(1−a)` vs exact `K_0+2K_1+8K_1/(1−a)`; at `a=0`: `K_0+6K_1` vs `K_0+10K_1`. Witness `K_0=0,K_1=1`: `10` vs `6`. Code `K_m(K0,K1,u,m)=K0+2K1+4*u*K1/m` and all numeric rows/logs use the correct value; table placeholder `1.836e−01` at `K_1=0.125` should be `1.4325e−01` (`K=1.25`). The optimizer threshold `K_1^*=n_0(1−a)^2/[16(1+a)]` for the exponential relaxation is correct.
2. **report double-exponential asymptotic claim (`COUNTEREXAMPLE` via exact product).** Its `exp(-2K(m)/n0)` makes `logϖ` linear in `K_1` at large `K_1` (`m*~K_1`), hence double-exponential `ϖ`; the exact product gives `log P=Θ((log x)^2)` and `m*~log K_1`, hence `ϖ=exp(-Θ((log K_1)^2))`, much larger. At `K_1=1024`, `logϖ` is `-56.1` not `-6153.3`. This is an artefact of the exponential relaxation, not a property of the Gram closure.
3. **Exact optimizer lowers `C_A^0=u*`** (e.g. `5.828→3.040` at `K_1=1`), so it is strictly easier to satisfy on the `α` side (`α≤u−m`, margin `m` smaller) while giving a larger `ϖ`. At the same parameters, one can also keep `m_exp=4.828` and evaluate exact product; that gives an even larger `ϖ` than `ϖ_max`? No: `m*_ex` maximizes exact `F`, so `m*_ex=2.04` is optimal; using `m=4.828` gives lower `F` than at `2.04` (check numerically: `F` increases to 2.04 then decreases; derivative at m=4.828 negative). The optimization trades `1/u` against `P(x(m))`.
4. **Edge cases checked (`PROVED`).**
   - `K_1=0`: `K=K_0` independent of `m`; if `a<1`, any `m≤1−a` (`u≤2`) gives `ϖ_max=1/[2P_\infty(K_0/n_0)]`; if `a≥1`, supremum `=(1/u_0)/P_\infty(K_0/n_0)` approached as `m↓0` (not attained at open `m>0`); `K_0=K_1=0` gives `ϖ_max=1/2`, recovering `(H1)`.
   - `a≥1`: no boundary regime, unique interior `m*` for every `K_1>0`; as `K_1→0`, `m*~u_0√(8K_1/n_0)?` more precisely from `m²≈u_0 B L(a_0)/n0?` with `x→K_0/n_0` fixed if `K_0>0`; if `K_0=0`, `x→0`, `L(x)~log_2(1/x)?` diverges slowly, still `m*→0`.
   - `q=0` or `p=0` in polynomial tower: constant `n_j` or constant excess `C_B=1+c` gives `(1+c)^k`, never summable for `c>0`; `pq=0≤1` consistent.
   - `K_1` large: criterion validity needs `n≥2K_1`; the exact product table still evaluates the formal product but actual application must start at `j_start` and absorb the prefix. No hidden uniformity claim.
   - `P_\infty` vs finite `k`: for `k≥12` at `x=1/2`, `P_k` within `1.0003×` of `P_\infty`; using `P_k` gives a slightly smaller `ϖ` (finite-depth Cor. 102), still uniform in `k` via `P_\infty`.
5. **No actual Wilson counterexample or proof.** The algebraic counterexamples in §4 are sharpness statements for the tower hypothesis class (`C_{B,j}=1+cj^{-pq}` at `pq≤1`), not constructions of Wilson measures. `(M1)-(M4)` remain `OPEN`.
6. **Non-load-bearing external noise.** No external full-claim/flood/conditional reduction is used. Strong-coupling `bharathsrivats` Lean area-law and `Yi Yu` rational certificates are cited only for comparison/verification style; neither closes `E/H1/H2/P`.

## 8. Credit ledger and statement fidelity

- **Internal quoted inputs:** `research/SDPI_GRAM_CLOSE.md` (report: Prop. 3, `(M1)-(M4)`, Lemma 1-2, dense-cover correction); `research/WALLS_EQUIVALENCE.md` and `research/THEOREM_A_TO_SMITH.md` (Cor. 102, gap constants `16/(625e^2)`, `1/(16e^2)`, `(H1)` Cor. 166, Def. 44 caveat); `the working archive`/`checks.py` (R9 baseline, tower-summability theorem, exp optimizer, benchmark table-with the boundary-formula erratum in §7.1); `the working archive` (independent flag of the report display error).
- **report verified external survey:** `the working archive` (snapshot 2026-12-23 04:20Z). It finds no external estimate closing `E/H1/H2/P`; all external claims there remain `CLAIMED`/`QUOTE` as labeled. We import no unverified external estimates.
- **Shoal:** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); open verification map, no gap proof (cited as scope/statement-fidelity context only).
- **an external public claim October package:** `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), existence from Wilson lattice, no unique infinite-volume limit and no mass gap. **Alpoge-Sussman:** `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (no licence; cite only, no files copied) - SU(2), subsequential, one observable, no mass gap.
- **`bharathsrivats/fisher-lorentz-formalization`** (Apache-2.0): machine-checked strong-coupling Wilson area-law/exponential clustering, `SU(N)`, `d≥2`, `4n|β_W|<1`, 664 theorems, no `sorry`, axiom gate; `YMStatement/YMReview` explicitly not the Clay problem. Used only as external calibration/comparison in §6.2(4); no weak-coupling input.
- **Yi Yu**, Zenodo `25530047` (2026-12-22; created 19:17Z; no licence listed → cite only, do not copy): certified SU(3) plaquette bounds at `β=6`, exact rational certificates + two checkers; fixed-spacing, no continuum/gap, unrefereed. Used only as verification-package style model.
- Other credits carried from report (not used as inputs): Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs/QED3, not 4D pure YM), `scottnarmstrong/balaban-lean` (Apache-2.0), Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), Cohen "One phase or many?", rStation AI preprints (no explicit licence; cite only), arhancanli/yang-mills-mass-gap (no licence; cite only), Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, KITP statements 3/4, CMI status page.
- **Statement-fidelity note:** this report is about a conditional operator-algebraic loop correction (`SDPI_GRAM_CLOSE` Prop. 3 → Cor. 102 → Theorem A′/B2). It is not a Clay-problem proof, not a construction, and not a 4D Wilson estimate. Any public summary must retain the `PROVED-CONDITIONAL` / `OPEN` labels and the `(M1)-(M4)` list.

## 9. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib (`fractions`, `math` only), deterministic; `python3 checks.py` exits 0 in under ~2 s.
- `checks.log` - captured output (sections 0-I: identities/erratum; exact q-product and growth; optimizer equations + rational certificates; optimizer tables; polynomial tower exact checks; Cor. 102/gap table; target inversion; Wilson/strong-coupling margin comparisons; adversarial summary).

Coverage and labels: exact Fraction interval arithmetic for `log(1+t)`, `log x`, `log P(x)`, `L(x)`, `ζ(2)`, `ζ(4)`; rational sign checks for `K_1^{*,\mathrm{ex}}`, `m*_ex`, `logϖ_max`; exact rational Gamma-product identities; float bisection only for the displayed target-inversion and large-`K_1` tables (`NUMERICAL`).

## 10. Limitations and OPEN items

- `OPEN` (unchanged): actual-Wilson `(M1)` all-`f` `β_0≤1+K_0/n`; `(M2)` `κ≤K_1/n` (target `n^{-2}`); `(M3)` `α≤1−c/n` at `C_A=1`; `(M4)` uniform intermediate-law tower; Def. 44 diagonal limit, nontriviality, `Z_k`/AC regularity. No continuum mass gap or existence claim is made.
- Exact optimizer is exact only for the *upper-bound* criterion of Prop. 3 plus exact product evaluation; actual Wilson `C_{B,j},C_{A,j}` could be smaller (criterion not necessary; note Gram bound can be loose), and `P_\infty` uses worst-case saturation at every level.
- Transcendental optimum values (`K_1^{*,\mathrm{ex}}`, `m*`, `ϖ_max`, target inversions) have no elementary closed form; exact equations plus certified rational brackets are supplied. Target-inversion and large-`K_1` tables are `NUMERICAL` (double precision); key benchmark values have exact Fraction certificates.
- `Γ=P_\infty` sharpness is for the input class `C_B,j≤1+K/n_{j-1}`; no claim of optimality among all possible block inequalities. Within Prop. 3's single-margin relaxation, constant `u,m` is optimal among level-dependent choices with a fixed α-bound (§3.1).
- No Lean formalization was produced in this slot; formalizing Theorems 1-3 would be a straightforward rational/algebraic Lean target (possibly reusable with `bharathsrivats`-style arithmetic; not done here).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
