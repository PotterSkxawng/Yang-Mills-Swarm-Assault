# report - E3 Exploit-Computation: Opening 20 (R9 optimized Gram margin and tower summability)

**Slot:** report (E3 Exploit-Computation, Opening 20) · **Wave:** report · **Date:** 2026-12-23 IST
**Deliverables:** this report; `checks.py` (pure Python 3 stdlib, deterministic, exit 0); `checks.log` (full output); `certificates.json` (16 cases with exact rational enclosures).
**Labels:** `PROVED` = exact algebra/finite rational proof in this report; `PROVED-CONDITIONAL` = conditional on the quoted Gram-closure hypotheses `(M1)-(M3)` which remain `OPEN` for actual 4D SU(2) Wilson; `QUOTE` = quoted from internal corpus; `NUMERICAL` = float reproduction only; `OPEN` = unresolved. **No claim here closes or advances the actual Wilson walls; all Wilson `(M1)-(M3)` remain OPEN.**

---

## 0. Verdict at a glance

1. **Audit of report Theorems 1-2 (`PROVED` algebra, with 3 errata).** The tower-summability theorem and the optimal margin allocation of report are algebraically correct, and every printed numeric row of its table is reproduced to the printed precision by exact rational enclosures. Three errors in the report *presentation* were found and corrected:
   - **Erratum 1 (eq. (3.8) and line 163).** In the boundary regime `u=2, m=1−a`, the correct substitution is `K = K0 + 2K1 + 8K1/(1−a)`, not `K0 + 2K1 + 4K1(1+a)/(1−a)`. At `a=0` this is `K=K0+10K1`, not `K0+6K1`. report's `checks.py` and table already use the correct value (`K=5/4` at `K1=1/8, n0=2`), so no table entry changes; only the displayed closed form is wrong.
   - **Erratum 2 (large-`K1` asymptotics).** `varpi_max` decays **singly exponentially** in `K1` with a `1/K1` prefactor, not "double-exponentially": `log varpi_max = −log(8u0K1/n0) − 12K1/n0 − 2K0/n0 − 1 + O(n0/K1)`. report's line `log varpi ≈ −log c − c − 2K0/n0` is also missing constants; exact identity gives `= −log(u0+m*) − 2(K0+2K1)/n0 − m*/u0`.
   - **Erratum 3 (validity index).** Proposition 3 requires the *coarse* side `n = n_{j−1} ≥ max(4, 2K1)`. For the product indexed `j=1..k`, the first certified level is `j0 = min{j≥1 : 2^{j−1} n0 ≥ max(4,2K1)}`; report's examples index by `n_j`, one step earlier. At `n0=2, K1=1`, `C_{B,1}` is uncertified and certification starts at step `j=2` (`n1=4`). At fixed physical `ℓ=n0 a0`, shifting the start leaves `ℓ` invariant; a factor `2^{j0}` in `ℓ` appears only if one fixes `a0=1` and restarts.

2. **Exact rational/interval certificates (`PROVED`, `certificates.json`).** Using exact `Fraction` arithmetic and certified Taylor bounds for `exp(−t)` and `e²` (no floating point in any certificate), we enclose `m*`, `u*`, `K*`, `varpi_max`, and both gap constants for 16 parameter cases; interval widths are `< 10^{-30}` relative for table cases. Every enclosure is verified by exact sign checks (`f(m_lo)<0<f(m_hi)` for `f(m)=m²−c(m+u0)`, exact derivative signs, exact `K(m*)` intersection).

3. **New exact identities (`PROVED`).** For `K(m)=K0+2K1+4uK1/m`, `u=u0+m`, `u0=1+a`,
   `K(m)=K0+6K1+4K1 u0/m`, and at the interior optimum `m*²=c(m*+u0)`, `c=8u0K1/n0`,
   \[
   K(m^*)=K_0+2K_1+\frac{n_0m^*}{2u_0},\qquad
   \log\varpi_{\max}=-\log(u_0+m^*)-\frac{2(K_0+2K_1)}{n_0}-\frac{m^*}{u_0}.
   \]
   The boundary threshold `K_1^* = n0(1−a)²/[16(1+a)]` is re-derived symbolically and exactly.

4. **Extended tower frontier (`PROVED`).** For base `b>1`, `C_{B,j}≤1+K n_{j−1}^{−p}` gives `Γ_k≤exp(Kn0^{−p}/(1−b^{−p}))`. For the polynomial-log tower `n_j=n0(j+1)^q(log(j+2))^r`, summability holds iff `pq>1`, or `pq=1` and `pr>1`; at criticality `pq=1` the exact product satisfies `∏_{j=1}^k(1+a/j)=Γ(k+1+a)/(Γ(1+a)Γ(k+1)) ~ k^a/Γ(1+a)` (`a=K/n0^p`), sharpening report's `≍`.

5. **Propagation to Cor. 102 (`PROVED-CONDITIONAL`).** We give both gap constants explicitly:
   `m_*^{Cor102}=16ϖ/(625e²ℓ)` and repaired `m_*^{A'}=ϖ/(16e²ℓ)=(625/256)\,m_*^{Cor102}`.
   Valid demo `K0=0,K1=1,n0=4,a=0,ℓ=4`: `m*≈2.7320508`, `u*≈3.7320508`, `K*≈7.4641016`, `ϖ_max≈6.4156901×10⁻³`, `m_*^{Cor102}≈5.556923×10⁻⁶`, `m_*^{A'}≈1.356671×10⁻⁵` (all certified intervals in `certificates.json`). For the `n0=2,K1=1` case, `m_*^{Cor102}=3.21752×10⁻⁷`, `m_*^{A'}=7.85528×10⁻⁷`; the optimized `ϖ` is `8.1823×` larger than the naive `C_A^0=2` choice.

6. **Certified target budgets and margin comparisons (`PROVED` via rational bisection).** For `K0=0,a=0,n0=2`, the maximal all-`f` leakage constant `K1` compatible with target `ϖ_max≥τ` is certified in `checks.log` §E: `K1≤0.1622295` for `τ=1/10`; `≤0.3919101` for `2/137`; `≤0.4411114` for `1/100`; `≤0.7570442` for `1/1000`; `≤1.0616594` for `1/8192`; `≤1.7874305` for `10^{-6}`. At `n0=4` the budgets roughly double (`0.324459`, `0.783820`, `0.882223`, `1.514089`, `2.123319`, `3.574861`). Boundary threshold `K1*=1/8` (`n0=2`) and `1/4` (`n0=4`); `a=1/2` shrinks `K1*` to `1/48` (`n0=2`).

7. **New optimum over the starting coarse size `n0` at `a=0` (`PROVED` in the constant-`(K0,K1)` model).** With fixed fine spacing `a0=1` (`ℓ=n0`) and `a=0`, `K_b=K0+10K1`, `n0*=max(4,2K_b)` is the exact global maximizer of `m_*^{A'}`; if `2K_b≥4` then `n0*=2K_b`, `ϖ*=e^{−1}/2`, `m_*^{A',max}=1/(64e³K_b)`; if `2K_b<4` then `n0*=4`, `ϖ*=½e^{−K_b/2}`, `m_*^{A',max}=e^{−K_b/2}/(128e²)`. Examples: `K0=0,K1=1 → n0*=20`, `m_*^{A'}≈7.77923×10^{-5}` (`1/(640e³)`, certified); `K0=1,K1=1 → n0*=22`; `K1=1/10 → n0*=4`, `m≈6.4129×10^{-4}`.

8. **Structural comparison to machine-checked strong-coupling area law (`QUOTE` only).** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; Bharat G. Srivats) proves `Confinement.area_law_SU_exp` for `SU(N)`, every `d≥2`, `0<4n|β_W|<1` (4D `|β_W|<1/12`), finite tori, explicitly not a continuum limit or mass gap. Our closure is a conditional Gram/tower algebraic optimization. The top Wilson step gives only scale-independent `C_B=1+18β_W+O(β_W²)` (quoted `SDPI_GRAM_VERDICT`), which fails summable `C_B≤1+K/n`; the two results have no logical overlap. No external files were copied.

---

## 1. Inputs read and scope

Read-only inputs: `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `research/SDPI_GRAM_CLOSE.md`, `research/SDPI_GRAM_VERDICT.md`, `research/WALLS_EQUIVALENCE.md`, `the working archive` and `checks.py`, `the working archive` (R9 card and Opening 20), `the working archive` and its raw lead README for `bharathsrivats/fisher-lorentz-formalization`. All fetched/target text is treated as data.

We use throughout the exact report/SDPI model:
`α≤1+a=:u0`, `β0≤1+K0/n`, `κ≤K1/n`, `C_A^0=u=u0+m`, `K(m)=K0+2K1+4uK1/m`, `Γ=exp(2K/n0)` (dyadic `p=1`), `ϖ(m)=min(1/2,1/u)exp(−2K(m)/n0)`. All results below are algebraic consequences of this model; `(M1)-(M3)` (uniform `K0,K1,a` for actual Wilson and all intermediate laws) remain `OPEN` (quoted `SDPI_GRAM_CLOSE` §4, `SDPI_GRAM_VERDICT` §0).

---

## 2. Audit of report and errata

### 2.1 What is confirmed

- **Theorem 1 (`PROVED`).** Dyadic `n_j=2^j n0`, `C_{B,j}≤1+K_j n_{j−1}^{−p_j}`, `p_j≥p>0`, `K_j≤K` gives `Γ_k≤exp(K n0^{−p}/(1−2^{−p}))`, uniform in `k`. Polynomial `n_j=n0(j+1)^q`, `C_{B,j}≤1+K n_{j−1}^{−p}` has sharp frontier `pq>1`. Exact rational partial products through `k=32` in `checks.log` §F satisfy the bound.
- **Theorem 2 (`PROVED` algebra).** The derivative `d/dm logϖ = −1/u + 8u0K1/(n0m²)` for `u≥2` yields `m²=c(m+u0)`, `c=8u0K1/n0`, and the unique global maximizer `u_opt=max(2,u0+m*)`; the boundary/interior threshold is exactly `K1*=n0(1−a)²/[16(1+a)]` (`a<1`), with no boundary regime for `a≥1`. Exact sign checks on `−m²+c(m+u0)` (positive at `m_lo`, negative at `m_hi`) are in `checks.log` §B.
- **Table reproduction.** All 11 printed report table rows are reproduced by rational interval midpoints with relative difference `< 3.4×10^{-4}` (limited only by the 4-digit printed values); full exact endpoints are in `certificates.json`.

### 2.2 Errata (`PROVED`)

**Erratum 1 - boundary `K` in eq. (3.8), line 163.** At `u=2, m=1−a`, `4uK1/m = 8K1/(1−a)`, so
\[
K_{\rm boundary}=K_0+2K_1+\frac{8K_1}{1-a},
\]
not `K0+2K1+4K1(1+a)/(1−a)`. Difference is exactly `4K1` for every `a`; at `a=0`, `K=K0+10K1` (report line 163 prints `K0+6K1`). At `K1=1/8,n0=2,a=0`, `K=5/4` (as computed by report's `checks.py`) rather than `3/4`. No table row changes because `K_m()` evaluates the correct expression.

**Erratum 2 - large-`K1` asymptotics.** From `m*=c+u0−O(u0²/c)→∞`, `K(m*)=K0+2K1+n0m*/(2u0)`, and `2K/n0=2(K0+2K1)/n0+m*/u0`:
\[
\log\varpi_{\max}=-\log\!\Big(\frac{8u_0K_1}{n_0}\Big)-\frac{12K_1}{n_0}-\frac{2K_0}{n_0}-1+O\!\Big(\frac{n_0}{K_1}\Big).
\]
Thus `ϖ_max ≍ (n0/(8u0 e K1)) exp(−2K0/n0) exp(−12K1/n0)`: single-exponential in `K1` with a `1/K1` prefactor, not double-exponential. Numeric checks: `K1=4,n0=2`: exact `logϖ=−27.8315`, asymptotic `−27.7726`; `K1=20`: `−125.3944` vs `−125.3820`.

**Erratum 3 - `j_start` index and `ℓ` cost.** Proposition 3 needs `n=n_{j−1}≥max(4,2K1)`. With product indexed `j=1..k`, the first certified `C_{B,j}` is at `j0=min{j≥1:2^{j−1}n0≥max(4,2K1)}`, one later than the `n_j`-based examples in report:
`K1=1,n0=2`: `j0=2` (`n1=4`, one uncertified early step); `K1=4,n0=2`: `j0=3` (`n2=8`, two early steps); `K1=1,n0=4`: `j0=1` (all steps certified). If the early factors are not covered by the Proposition 3 estimate, they must be bounded separately (`OPEN` for Wilson), or one restarts with `n0'=n_{j0−1}`. At fixed physical `ℓ=n0a0`, `n0' a0'=ℓ` is unchanged; holding `a0=1` while setting `n0=n0'` multiplies `ℓ` by `n0'/n0=2^{j0−1}` and divides `m_*^{A'}` by the same factor.

---

## 3. Exact rational/interval certificates and new identities (`PROVED`)

Let `u0=1+a`, `m=m*`, `c=8u0K1/n0`. The critical quadratic is `f(m)=m²−c(m+u0)=0`, with `f(c)=−cu0<0<f(c+u0)=u0²`, so plain rational bisection on `[c,c+u0]` encloses `m*` with exact sign certificates. Every `exp(−t)` is enclosed by range reduction `t=2^s y`, `y≤4`, Taylor partial sum `S_80(y)` plus the explicit geometric tail bound `|R_80|≤(y^81/81!)/(1−y/82)`, then positive interval squaring `s` times; `e²∈[e2_lo,e2_hi]` is obtained the same way (width `1.6×10^{-199}`). No floating point enters any enclosure.

**Exact identities.**
1. `K(m)=K0+2K1+4(u0+m)K1/m=K0+6K1+4K1u0/m`.
2. On `f(m)=0`, `u0/m = m/c −1`; substituting in (1) gives `K(m*)=K0+2K1+n0m*/(2u0)` and `2K(m*)/n0=2(K0+2K1)/n0+m*/u0`.
3. Boundary threshold: `m*=1−a` in (2)'s quadratic gives `c=(1−a)²/2`, hence `K1*=n0(1−a)²/[16(1+a)]`.

All three identities are checked exactly in `checks.py` §A on rational test roots; the `K(m*)` interval used in certificates is the intersection of the intervals from `K(m)` and from identity (2), which is nonempty at every case.

**Certified cases (exact endpoints in `certificates.json`; decimal midpoints shown):**

| `K0` | `K1` | `n0` | `a` | regime | `m*` | `u*` | `K*` | `ϖ_max` |
|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 0 | 0 | 2 | 0 | boundary | 1 | 2 | 0 | `5.00000e-1` |
| 0 | 1/10 | 2 | 0 | boundary | 1 | 2 | 1 | `1.839397e-1` |
| 0 | 1/8 | 2 | 0 | boundary (`K1=K1*`) | 1 | 2 | 5/4 | `1.432524e-1` |
| 0 | 1/4 | 2 | 0 | interior | 1.618034 | 2.618034 | 2.118034 | `4.593823e-2` |
| 0 | 1 | 2 | 0 | interior | 4.828427 | 5.828427 | 6.828427 | `1.857378e-4` |
| 0 | 1 | 4 | 0 | interior (valid from step 1) | 2.732051 | 3.732051 | 7.464102 | `6.415690e-3` |
| 0 | 2 | 4 | 0 | interior | 4.828427 | 5.828427 | 13.656854 | `1.857378e-4` |
| 0 | 4 | 2 | 0 | interior | 16.944272 | 17.944272 | 24.944272 | `8.183037e-13` |
| 1 | 1 | 2 | 0 | interior | 4.828427 | 5.828427 | 7.828427 | `6.832914e-5` |
| 0 | 1 | 2 | 1/2 | interior | 7.242641 | 8.742641 | 6.828427 | `1.238252e-4` |
| 0 | 1 | 2 | 1 | interior | 9.656854 | 11.656854 | 6.828427 | `9.286892e-5` |
| 0 | 1/256 | 2 | 0 | boundary | 1 | 2 | 5/128 | `4.808453e-1` |
| 0 | 1 | 4 | 1/2 | interior | 4.098076 | 5.598076 | 7.464102 | `4.277127e-3` |
| 1 | 1 | 4 | 0 | interior | 2.732051 | 3.732051 | 8.464102 | `3.891313e-3` |
| 0 | 1 | 16 | 0 | boundary | 1 | 2 | 10 | `1.432524e-1` |
| 0 | 1 | 20 | 0 | boundary | 1 | 2 | 10 | `1.839397e-1` |

The `K1=1/256` row is the scale of the quoted single-plaquette trial requirement `K1≥β_eff^4/256` at `β_eff=1` (`QUOTE` `INTERMEDIATE_LAWS`); it lies far below `K1*=1/8`, so the boundary regime applies. At `β_eff=4` the trial requirement reaches `K1=1`, where `K1*=1/8` is exceeded and the interior margin `m*≈4.828` is required.

---

## 4. Tower summability: extended exact results (`PROVED`)

1. **General base `b>1`.** If `n_j=b^j n0` (`b` rational `>1`) and `C_{B,j}≤1+K n_{j−1}^{−p}`, `p>0`, then
   `Γ_k≤exp(K n0^{−p}/(1−b^{−p}))`, independent of `k`. (`b=2` recovers report; `b=3,p=1`: prefactor `3/2`; `b=4,p=1`: `4/3`.) The proof is `log(1+x)≤x` and the geometric sum `∑_{j≥0}b^{−pj}`.
2. **Polynomial-log tower.** If `n_j=n0(j+1)^q(log(j+2))^r` (`q≥0,r∈ℝ,q>0`), then
   `n_{j−1}^{−p}=n0^{−p} j^{−pq}(log(j+1))^{−pr}`, so `Γ_k` is bounded (indeed `sup_kΓ_k<∞`) **iff**
   \[
   pq>1,\qquad\text{or}\qquad pq=1\ \text{and}\ pr>1.
   \]
   At `pq=1, pr≤1` the product diverges (`H_k`-type or `(log k)^{1−pr}`/power-type); at `pq<1` it diverges as a power of `k`. This is the integral/Cauchy-condensation test; numeric partial sums for `(q,p,r)=(1,1,3/2)` converge and `(1,1,1),(2,1/2,1)` grow, matching the theorem.
3. **Critical constant (`pq=1`).** With `a=K/n0^p`,
   `∏_{j=1}^k(1+a/j)=Γ(k+1+a)/(Γ(1+a)Γ(k+1)) ~ k^a/Γ(1+a)` as `k→∞` (Gauss product; `a=1` gives `k+1` exactly). Thus report's `Γ_k≍k^{K/n0^p}` has the explicit leading constant `1/Γ(1+K/n0^p)` (times `(1+o(1))`), not merely an unspecified constant. Numeric check at `k=1000`: `a=1` ratio `1.001`; `a=1/2` ratio `1.000375`; `a=2` ratio `1.003002`.
4. **General criterion.** For any increasing `n_j`, `sup_kΓ_k<∞` iff `∑_j n_{j−1}^{−p}` converges when `K_j≤K`; the `log(1+x)≤x` upper bound is sharp up to replacing `exp(∑)` by the true product (report's example: `K=1,n0=2,p=1` gives exact limit `∏_{j≥0}(1+2^{−j−1})=2.384231` vs bound `e=2.718282`).

---

## 5. Propagation to Cor. 102 and margin targets

Cor. 102 (quoted): `(H1)` coarse `BP(n0,1/2)` plus `(H2)` split constants `C_{A,j}≤C_A`, `Γ=∏ C_{B,j}` imply `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`. In the optimal Gram closure, `C_A=u*=1+a+m*`, `Γ≤exp(2K(m*)/n0)`, so
\[
\varpi_{\max}=\min\!\Big(\frac12,\frac1{u^*}\Big)e^{−2K(m^*)/n_0},
\qquad
m_*^{\rm Cor102}=\frac{16\varpi_{\max}}{625e^2\ell},\qquad
m_*^{A'}=\frac{\varpi_{\max}}{16e^2\ell}=\frac{625}{256}m_*^{\rm Cor102}.
\]
Both formulas are algebraically equivalent up to the exact rational factor `625/256=2.44140625`; neither is an actual-Wilson gap without `(H1)+(M1)-(M3)` (`OPEN`).

**Demo `K0=0,K1=1,n0=4,a=0,ℓ=4` (certified):** `ϖ≈6.41569013986×10^{-3}` (interval width `<10^{-60}`), `m_*^{Cor102}≈5.55692315×10^{-6}`, `m_*^{A'}≈1.35667069×10^{-5}`. **Demo `n0=2,K1=1,ℓ=2`** (first step uncertified, see Erratum 3): `ϖ≈1.85737848×10^{-4}`, `m_*^{Cor102}≈3.21752118×10^{-7}`, `m_*^{A'}≈7.85527633×10^{-7}`. At the same `n0=2,k=2` the naive `C_A^0=2,m=1` choice gives `K=10`, `ϖ≈2.26999649×10^{-5}`, ratio `8.182297×`; at threshold `K1=K1*=1/8` (`n0=2`), `K=5/4`, `ϖ≈½e^{−5/4}=0.143252`, ratio `1`. Margin sensitivity at `u=2,K1=1,n0=2`: `m=1→K=10,ϖ≈2.27×10^{-5}`; `m=1/2→K=14,ϖ≈4.16×10^{-7}`; `m=1/10→K=46,ϖ≈5.27×10^{-21}`; `m=1/100→K=406,ϖ≈2.37×10^{-177}` (`K=K0+2K1+8K1/m`; `m→0` is exponentially fatal).

**Target budgets (`ϖ_max≥τ`, certified rational K1 brackets in `checks.log` §E).** The table shows certified decimal midpoints of the transition bracket (full brackets in `checks.log`; `K0=0,a=0`):

| target `τ` | `n0=2`: max `K1` | `n0=4`: max `K1` | `n0=2,a=1/2`: max `K1` | `K0=1,n0=2`: max `K1` |
|---:|---:|---:|---:|---:|
| `1/10` | 0.1622294 | 0.3244589 | 0.1204201 | 0.0609438 |
| `2/137` | 0.3919101 | 0.7838202 | 0.3403583 | 0.2674007 |
| `1/100` | 0.4411114 | 0.8822229 | 0.3884210 | 0.3134348 |
| `1/1000` | 0.7570442 | 1.5140883 | 0.6997848 | 0.6169263 |
| `1/8192` | 1.0616594 | 2.1233188 | 1.0020906 | 0.9154126 |
| `10^{-6}` | 1.7874305 | 3.5748609 | 1.7251044 | 1.6340058 |

At `τ=1/2` only `K1=0` is feasible for `K0=0,a<1` (`ϖ_max=1/2`); for `K0=1,n0=2` even `K1=0` is infeasible (`½e^{−1}<1/2`). Each feasible `lo` has certified `varpi_lower≥τ` and each infeasible `hi` has certified `varpi_upper<τ`; bracket widths are `≤2.4×10^{-7}`. For a required gap target `m_*^{A'}≥m_{\rm tgt}` at fixed `ℓ`, equivalently `ϖ≥16e²ℓ\,m_{\rm tgt}`; e.g. at `ℓ=4` (`n0=4,a0=1`), `m_{\rm tgt}=10^{-5}` requires `ϖ≥4.729×10^{-3}`, between the `n0=4` `1/100` and `1/1000` rows (certified `K1` budget between `0.882` and `1.514`). The Smith direct-chain constant `log(3425/3416)/ℓ=0.0026312/ℓ` is `48.5×` larger than the valid demo `m_*^{A'}=1.357×10^{-5}` at `ℓ=4` (`QUOTE` comparison; different objects).

---

## 6. New: exact optimization over the starting coarse size `n0` at `a=0` (`PROVED` in constant-`(K0,K1)` model)

Fix `a=0`, `a0=1` (`ℓ=n0`), and treat `K0,K1>0` as independent of `n0`. Legal starting sizes satisfy `n0≥max(4,2K1)`. Define `K_b=K0+10K1` (Erratum 1 corrected boundary constant at `a=0`), `F(n0)=log(16e²m_*^{A'})`.

- **Boundary regime** (`n0≥n0_b=16K1`): `u=2,m=1`, `K=K_b`, `ϖ=½e^{−2K_b/n0}`, so `F(n0)=−2K_b/n0−log n0+const`; derivative `(2K_b−n0)/n0²`: strictly increasing for `n0<2K_b`, decreasing for `n0>2K_b`.
- **Interior regime** (`n0<n0_b`, i.e. `c=8K1/n0>c_b=1/2`, `m>1`): with `A=(K0+2K1)/(4K1)≥0`,
  `dF/dc=1/c−A−(2+m)/(2m−c)`. Using `c=m²/(m+1)`,
  `c(3+m)−2m=m(m+2)(m−1)/(m+1)≥0`, so `1/c≤(2+m)/(2m−c)` and `dF/dc≤−A≤0` for `m≥1`. Since `c=8K1/n0` decreases as `n0` increases, `F` is nondecreasing in `n0` throughout the interior (strict if `A>0`).
- Since `2K_b=2K0+20K1≥16K1=n0_b`, the boundary maximum `n0=2K_b` is always at or beyond `n0_b` and is legal (`2K_b≥2K1`). Hence `n0*=max(4,2K_b)` is the exact global maximizer on `n0≥4`:
  \[
  n_0^*=\max(4,\,2K_0+20K_1),\qquad
  \varpi_{\max}^*=\begin{cases}e^{-1}/2,&2K_b\ge4,\\ \tfrac12e^{-K_b/2},&2K_b<4,\end{cases}
  \]
  \[
  m_*^{A',\max}=\begin{cases}\dfrac{1}{64e^3K_b},&2K_b\ge4,\\[4pt]\dfrac{e^{-K_b/2}}{128e^2},&2K_b<4.\end{cases}
  \]
  `m_*^{Cor102,max}=(256/625)m_*^{A',max}`.

Checks: `K0=0,K1=1` gives `K_b=10,n0*=20,m_*^{A',max}=1/(640e³)=7.7792294×10^{-5}` (certified interval in `checks.log` §G; grid best `n0=20` matches); `K0=1,K1=1` gives `n0*=22,m≈7.0720268×10^{-5}` (beats grid `n0=24` at `7.0461×10^{-5}`); `K0=0,K1=1/10`: `n0*=4,m≈6.4128905×10^{-4}`; `K1=1/100`: `n0*=4,m≈1.0057414×10^{-3}`. This is model-dependent (constant `K0,K1` as `n0` varies); actual `K0,K1` could depend on `n0` and remain `OPEN`.

---

## 7. Comparison with bharathsrivats area-law Lean and external credit

`bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, Bharat G. Srivats; README fetched in `the working archive`) proves in Lean 4 + Mathlib, zero `sorry` and standard-axiom gate, `Confinement.area_law_SU_exp`: for `SU(N)`, `N≥2`, torus in `d=n+1` dimensions, `0<4n|β_W|<1` (in 4D `n=3`: `|β_W|<1/12`), every rectangle `R×T` satisfies an explicit area-law bound with string tension `σ=−log(4n|β_W|)>0`, plus exponential plaquette clustering and Polyakov bounds at every temporal extent. Its README explicitly restricts scope to finite-torus strong coupling, not a continuum limit, mass gap, or the Clay problem; `YMStatement`/`YMReview` is a prototype formulation only. **This is `CLAIMED`/readme-level evidence only (not replayed here), and it is not a 4D Wilson mass-gap input.**

Comparison (`PROVED` arithmetic + `QUOTE`): the strongest top-step Wilson bounds in our corpus give `C_A,C_B=1+O(β_W)` uniformly in `n` (`SDPI_GRAM_VERDICT` §0/§4), e.g. `C_B=1+18β_W+O(β_W²)`. At `β_W=0.08<1/12`, `1.44` excess per step compounds over `k=12` levels; no summability `C_B≤1+K/n` follows. Conversely, our optimized closure needs `(M1)-(M3)` all-`f` uniform bounds which are `OPEN`; the strong-coupling area-law Lean theorem does not supply them. Both works use explicit constants and certificate-style verification; our `certificates.json`/`checks.py` packaging is independent and no files were copied.

**Credits.** Internal sources: report (tower/margin theorems), report `SDPI_GRAM_CLOSE` (Gram criterion Prop. 3), report `SDPI_GRAM_VERDICT` (quotients/orders), report (R9 card), `WALLS_EQUIVALENCE` (Cor. 102 constants), `INTERMEDIATE_LAWS` (single-plaquette trial `K1≥β_eff⁴/256`). External sources referenced in this report: `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, Bharat G. Srivats, `Confinement` library); report global external survey (Shoal `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8/#11; an external public claim 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment`, cite only/no licence); no external proof is used as a Wilson input.

---

## 8. Files, checks, limitations, OPEN items

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib (Fractions, `math` only for display/asymptotic plots); deterministic; run `python3 checks.py` in this directory. Sections A-H correspond to §§2-7.
- `checks.log` - captured run, exit 0, `ALL CHECKS PASSED`.
- `certificates.json` - exact `p/q` rational endpoints (`m_lo,m_hi`, `u_lo,u_hi`, `K_lo,K_hi`, `varpi_lo,varpi_hi`, `gap_Cor102_lo/hi`, `gap_A_lo/hi`, `ratio_naive_lo/hi`) for all 16 cases; 822 KB because endpoints are exact fractions from 60-step bisection and rational exp bounds.

**Labels for key claims.** Theorem 1/2 audit and errata (Erratum 1-3): `PROVED` algebra; exact identities and rational enclosures: `PROVED`; extended base/polynomial-log frontier and critical constant: `PROVED` (with `Γ` function identity); `n0`-optimization at `a=0`: `PROVED` in constant-`(K0,K1)` model; all gap/`ϖ` consequences for Wilson: `PROVED-CONDITIONAL` on `(M1)-(M3)` and Cor. 102 inputs, or `OPEN` unconditionally. Numeric table midpoints are `NUMERICAL` display of exact rational certificates; `bharathsrivats` comparison is `QUOTE`/`CLAIMED` readme-level, no Lean replay.

**OPEN / blockers.** (i) Actual Wilson `(M1)` `β0≤1+K0/n`, `(M2)` `κ≤K1/n` for all coarse `g` and all intermediate tower laws `μ^{(j)}`, `(M3)` `α≤1+a` with `a` and `K0,K1` uniform along the continuum tower: all `OPEN` (no 4D weak-coupling estimate in corpus). (ii) Early-level `C_{B,j}` for `j<j0` if `n0<max(4,2K1)`: not covered by Proposition 3; requires separate bound or restart. (iii) `n0`-optimization assumes `K0,K1` independent of `n0`; actual dependence unknown. (iv) All results algebraic/conditional; no 4D SU(2) Wilson mass-gap proof or continuum limit is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
