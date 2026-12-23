# report - R3 all-N closure impossibility and block-factor trade-off

**Slot:** report (Opening 9, B3 Breach-Constructive/Adversarial) · **Wave:** report
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No claim here proves the 4D SU(2) mass gap or actual coarse-action membership `(CB0)`; all results concern the exact blocked single-plaquette marginal / finite-N closure families, formal analytic germs at `β=0`, and exact structural obstructions.

---

## 0. Verdict at a glance

1. **All-N closure impossibility (`PROVED`, structural + exact leading-cumulant recursion).** For every finite `N≥1`, no `N`-coupling single-plaquette character exponential `q_λ ∝ exp(Σ_{k=1}^N λ_k χ_k)` can equal the exact `b=2` blocked SU(2) single-plaquette marginal. Exact leading moments are `m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/((n!)^4(n+1)^3)`, `t=ρ_{1/2}=2I_2/I_1`. The leading Chebyshev coefficients of `log q_exact` are `a_n=[z^n]log F(z)`, `F(z)=Σ_{n≥0} c_n z^n`; infinitely many `a_n` are nonzero because `F` is entire of order `1/4` whereas `exp(polynomial of degree d≥1)` has integer order `d`. Hence no finite `N` makes `log q_exact` a degree-`≤N` polynomial in `cosθ`. For the **first unmatched moment** we additionally prove exact leading-order failure for every `N≤11`; the exact rational ratios `Q_{N+1}/c_{N+1}` are
   `27/8, -30, 43375/36, -215855/2, 5532933343/288, -55132195636/9, 81116497926657/25, -2694264998223042, 80399490339120039307/24, -6008512622100126745739, 14770560711970470608415184191/980`
   (signs alternate `(-1)^{N+1}`; magnitudes grow super-exponentially). The general all-`N` statement `a_{N+1}≠0` at the first unmatched moment is `OPEN` (verified for `N≤12`; the weaker "some `n>N` fails" is `PROVED`).
2. **Exact `m_4/t^16` (`PROVED`).** Boundary triangle rules force all four faces of the flat `2×2` patch adjacent to the coarse loop to carry spin `2`, so the leading `E[χ_4]` is the planar `1/5^3` network: `[t^16] m_4 = 1/(24^4·5^3) = 1/41472000`; equivalently `m_4(t)=t^16/41472000 + O(t^18)`. The 3-coupling exponential matched to `m_1,m_2,m_3` predicts `[t^16]m_4 = 347/11943936`, ratio `43375/36 = 1204.861…` (`COUNTEREXAMPLE` to the 3-coupling closure, `PROVED` exact rational).
3. **Exact `β^10` connected bent-pair coefficient (`PROVED`; report flag refuted).** The connected orthogonal bent two-plaquette term is `6 r_1^{10}+O(β^{12}) = (3/524288)β^{10}+O(β^{12})`, with `r_1=I_2/I_1=β/4-β^3/96+β^5/1536-…`. report's `3/524288` is **correct**. The report §4 item 6 "factor 1024" flag is spurious: it uses `r_1~β/2`, whereas `r_1~β/4`; `6(β/4)^10=3/524288`, while `6(β/2)^10=3/512` is the erroneous value. The separate retracted `χ_1χ_1` two-point covariance `t^8/288=β^8/73728` (report) is **zero through `t^12`** (at `β^10` exactly zero; first connected joint term at cost `≥14`, `OPEN`); it must not be conflated with the bent-loop `6r_1^{10}` term.
4. **All-`b` trade-off settled (`PROVED` leading identity/factorization; `NUMERICAL` benchmark costs).** For block factor `b≥2`, planar all-spin-`j` disk identity `I_planar(b,j)=d_j^{1-b²}` gives exact/Wilson `χ_2` ratio `(2/3)^{b²-1}`; this strictly decreases to `0` in `b²` (mismatch `1-(2/3)^{b²-1}→1`), so `b=2` (`8/27`) is the **least** non-Wilson choice (`b=3: 256/6561≈0.0390`, `b=4: (2/3)^15≈2.28×10^{-3}`, …, `b=8: (2/3)^63≈8.1×10^{-12}`). At a **fixed total scale / terminal box** `S=∏ b_i`, exact multi-step pushforward is factorization-independent (`PROVED` composition identity `T_{b_2}∘T_{b_1}=T_{b_1b_2}` at leading planar order, and exact in general by earlier working reports), and the final mismatch exponent is `S²-1` for every factorization (`b^{2m}-1=S²-1`). Thus reducing step count `m=log_b S` with `b≥3` gives **no benefit** at fixed terminal box; every per-step diagnostic worsens (larger first-step mismatch, larger bump/leading ratio `4b²r_1(2.2)^4`: `0.744, 1.674, 2.975, …` for `b=2,3,4`, and larger required fine coupling `∝b²` in the 2D exact benchmark). No `b≥3` helps.
5. **Hankel/moment obstruction (`PROVED`).** The exact blocked marginal is a strictly positive continuous density on `[-1,1]` for `β>0`; hence all moment-Hankel matrices `H_L=(μ_{i+j})_{0≤i,j≤L}` are positive definite (rank `L+1` for every `L`, infinite Hankel rank). No finite-rank/finitely-supported moment closure can match it; finite moment prefixes admit infinitely many positive extensions (same-prefix counterexample report, checked algebraically); and the exponential-family closure is obstructed by the cumulant/log-order theorem above.
6. **Reconciliations (`PROVED` exact Fractions).** Corrected exact one-step series through `β^16` is `E[χ_1]=β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840−3427667β^16/11415217766400+O(β^18)` (all-half `β^16=−4103867/11415217766400` plus independently verified mixed-spin cost-16 terms `(10/81)ρ_{1/2}^4ρ_1^6+(3/256)ρ_{1/2}^{13}ρ_{3/2}`, contribution `161/2717908992=676200/11415217766400`). report `BL_SERIES` and report `LANDING_RG` high-order coefficients are stale (detailed §5); report's printed `λ_1,λ_2` at `t^{12}` are stale and report's corrected values are independently verified (`λ_1[12]=2093/13824`, `λ_2[12]=-2399/155520`).
7. **Actual 4D SU(2) Wilson coarse-action membership / mass gap:** remains `OPEN`; nothing here is a counterexample to actual Wilson theory or a continuum/Clay proof.

---

## 1. Conventions and exact blocked-marginal setup

Characters `χ_n(x)=U_n(x)=sin((n+1)θ)/sinθ` (`x=cosθ`, `n≥0`, `χ_0=1`, dim `d_n=n+1`), orthonormal for the SU(2) class measure `(2/π)√(1−x²)dx`: `∫χ_nχ_m dν=δ_nm`. Product `χ_aχ_b=Σ_{k=0}^{min(a,b)}χ_{a+b-2k}`. Bessel character activities:
`c_n(β)=2I_{n+1}(β)/β`, `r_n=c_n/c_0=I_{n+1}/I_1`, `ρ_{n/2}=(n+1)r_n=(n+1)I_{n+1}/I_1`. Set `t:=ρ_{1/2}=2I_2/I_1~β/2` (odd in `β`; coarse marginal series are even in `t`). `r_1~β/4`, **not** `β/2`.

For the exact `b=2` straight-path 4D block action, the single-plaquette character moments `m_n(t):=E[χ_n(W_P)]` have the connected-surface expansion (report eq. (1.1); exact report/024/028/307/339):
`m_n(t)=Σ_{S connected,∂S=∂P}Σ_{spins}A_S∏_{f∈S}ρ_{n_f/2}`.

**Lemma 1 (leading disk constants; `PROVED`).** For every `n≥1`,
`m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/((n!)^4(n+1)^3)`.
*Proof.* Every fine face adjacent to a boundary link must carry spin `j=n/2` by the SU(2) triangle rule at that link. The minimal surface is the flat `2×2` patch (4 faces; all touch the boundary), whose planar spin-`j` network integral is `d_j^{1-4}=d_j^{-3}=1/(n+1)^3` (verified `n=1,2,3,4`: `1/8,1/27,1/64,1/125`; general planar disk formula `d_j^{1-F}`). Since `ρ_{n/2}=(n+1)I_{n+1}/I_1=t^n/n!+O(t^{n+2})`, the leading term is `(t^n/n!)^4/(n+1)^3`. Any other connected support has `>4` faces and hence strictly higher `t`-order. ∎
Values: `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`, `c_5=1/44789760000`, `c_6=1/92177326080000`. Exact planar higher-order series verified by series reversion (`checks.log` §2):
- `m_2(t)=ρ_1^4/27=t^8/432+t^10/1296+31t^12/155520+O(t^14)`.
- `m_3(t)=ρ_{3/2}^4/64=t^12/82944+t^14/103680+61t^16/12441600+O(t^18)`.
- `m_4(t)=ρ_2^4/125=t^16/41472000+t^18/31104000+O(t^20)`; **exact `[t^16]m_4=1/41472000`**.
Here `ρ_1=3I_3/I_1`, `ρ_{3/2}=4I_4/I_1`, `ρ_2=5I_5/I_1`.

**Exact `b=2` one-step `E[χ_1]` series (reconciled; `PROVED`):**
`E[χ_1]=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}+…` (`R=r_1`), i.e.
`=β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840+O(β^16)`.
`E[χ_2]=β^8/110592−β^10/442368+77β^12/212336640+O(β^14)`;
`E[χ_3]=β^12/339738624+O(β^14)`.
`β_eff` from `t(β_eff)=E[χ_1]`: `β^4/64−β^6/384+β^8/768+509β^10/552960−330419β^12/849346560+3030721β^14/11890851840+O(β^16)`.

---

## 2. All-N exponential closure impossibility and Hankel/moment obstruction

### 2.1 Leading Chebyshev/cumulant reduction (`PROVED`)

Write `q_exact(x;t)=1+Σ_{n≥1}m_n(t)χ_n(x)`, and `log q_exact=Σ_{n≥0}L_n(t)χ_n(x)`. Since `m_k=O(t^{4k})` and `χ_aχ_b` has indices `≤a+b` with same parity, `L_n(t)` starts at order `t^{4n}`. At order `t^{4n}`, only products of `m_k` with character-index sum exactly `n` contribute, and the top character `χ_n` appears with multiplicity 1 in each such product. Thus
`L_n(t)=a_n t^{4n}+O(t^{4n+2})`, with `a_n=[z^n]log F(z)`, `F(z)=Σ_{n≥0}c_n z^n`, `F(0)=1`.
Equivalently `exp(Σ_{n≥1}a_n z^n)=F(z)`: the `a_n` are the ordinary cumulants of `c_n` (partition formula `a_n=Σ_π(|π|−1)!(-1)^{|π|−1}∏_{B∈π}c_{|B|}`). Independently verified in `checks.log` §3 via `F'/F`.

### 2.2 All-N non-equality theorem (`PROVED`)

**Theorem 2 (`PROVED`).** For every finite `N≥1` there is no choice of functions `λ_1(t),…,λ_N(t)` such that `q_λ(x;t)=exp(Σ_{k=1}^N λ_k(t)χ_k(x))/Z(t)` equals the exact blocked single-plaquette marginal `q_exact(x;t)` (equivalently no `N`-coupling exponential matches all moments `m_n(t)`, `n≥1`, as formal series).
*Proof.* If equal, `log q_exact=Σ_{k=1}^Nλ_kχ_k+const` has Chebyshev coefficients `0` in every channel `n>N`. Hence `a_n=0` for all `n>N`. Then `log F(z)=Σ_{n≤N}a_nz^n` is a polynomial `P(z)` (no constant term), so `F(z)=exp(P(z))`. But `F` is entire of order `1/4` because `c_n=1/((n!)^4(n+1)^3)` gives `log(1/c_n)=4n log n+O(n)`; any nonconstant polynomial `P` of degree `d≥1` has `exp(P)` of order `d`, while `P≡0` contradicts `c_1=1/8≠0`. Contradiction. ∎

**Immediate corollary (`PROVED`).** Infinitely many `a_n` are nonzero. In particular for every `N` there is some `n>N` where the exponential closure fails at leading order `t^{4n}` (not necessarily `n=N+1`).

### 2.3 Exact first-unmatched-moment failure, `N=1..11` (`PROVED` exact rationals)

Matching `m_1,…,m_N` at leading order recursively determines `a_k` (`k≤N`) as the log-density coefficients; setting `a_{N+1}=0` gives predicted `[t^{4(N+1)}]m_{N+1}=Q_{N+1}=c_{N+1}−a_{N+1}`. Exact computation (`closure_lead.py` / `checks.log` §3):

| `N` | first failure order | predicted leading coeff `Q_{N+1}` | exact `c_{N+1}` | ratio `Q/c` |
|---:|---:|---:|---:|---:|
| 1 | `t^8` (`m_2`) | `1/128` | `1/432` | `27/8` (`=3.375`; exact/Wilson `8/27`) |
| 2 | `t^12` (`m_3`) | `-5/13824` | `1/82944` | `-30` |
| 3 | `t^16` (`m_4`) | `347/11943936` | `1/41472000` | `43375/36` (`=1204.861…`) |
| 4 | `t^20` (`m_5`) | `-43171/17915904000` | `1/44789760000` | `-215855/2` |
| 5 | `t^24` (`m_6`) | `16131001/77396705280000` | `1/92177326080000` | `5532933343/288` |
| 6 | `t^28` (`m_7`) | `-1969006987/106188279644160000` | `1/330363536670720000` | `-55132195636/9` |
| 7 | `t^32` (`m_8`) | `9012944214073/5351889294065664000000` | `1/1926680145863639040000` | `81116497926657/25` |
| 8 | `t^36` (`m_9`) | `-149681388790169/963340072931819520000000` | `1/17340121312772751360000000` | `-2694264998223042` |
| 9 | `t^40` (`m_10`) | `60405327076724297/4161629115065460326400000000` | `1/230797014673005320601600000000` | `80399490339120039307/24` |
| 10 | `t^44` | (exact rational, nonzero) | - | `-6008512622100126745739` |
| 11 | `t^48` | (exact rational, nonzero) | - | `14770560711970470608415184191/980` |

Also verified exact for `n=1..12`: `a_n` alternates sign `(-1)^{n+1}` and `|a_n|>c_n` for `n≥2` (so predicted sign is opposite to exact `c>0`). General `a_{N+1}≠0` for all `N` is `OPEN`; the all-N non-equality Theorem 2 does not need it.

**3-coupling prediction for `m_4`:** using only leading `λ_1=1/8 t^4`, `λ_2=-19/3456 t^8`, `λ_3=31/82944 t^12`, the `χ_4` coefficient at `t^16` in `exp(L)` is `λ_1λ_3+λ_2²/2+λ_1²λ_2/2+λ_1⁴/24 = 347/11943936`; exact `1/41472000`; ratio `43375/36` (`PROVED`). The pattern "`N` couplings fail at the next character" now extends through `N=11` at leading order.

### 2.4 Two-coupling `λ` reconciliation (`PROVED` exact solve)

Solving `exp(λ_1χ_1+λ_2χ_2)/Z` against corrected `m_1(t)` and `m_2(t)` through `t^12` gives (`checks.log` §4)
`λ_1=1/8 t^4+1/8 t^8+21/32 t^10+2093/13824 t^12+O(t^14)`,
`λ_2=-19/3456 t^8+1/1296 t^10-2399/155520 t^12+O(t^14)`,
predicting `m_3[t^12]=-5/13824` vs exact `+1/82944` (ratio `-30`). This confirms report's corrected `λ`s and shows report's printed `λ_1 t^8=15/128`, `λ_1 t^12=943/6912`, `λ_2 t^12=-4483/311040` are stale (they resulted from old `m_1` coefficients). The `C_W2` kill itself is unchanged.

### 2.5 Moment/Hankel rank obstruction (`PROVED`)

Let `μ_k(t)=E[x^k]=∫_{−1}^1 x^k q_exact(x;t)(2/π)√(1−x²)dx` and `H_L=(μ_{i+j})_{0≤i,j≤L}`.

**Theorem 3 (`PROVED`).** For every finite lattice with `β>0`, `q_exact(·;t)` is continuous and strictly positive on `[-1,1]`; hence for every `L≥0`, `H_L` is positive definite and has rank `L+1`. Therefore no finite-rank/finitely-supported moment closure can equal the exact blocked marginal; every finite moment prefix `(μ_0,…,μ_N)` has infinitely many positive extensions and cannot determine the trace/RG output.
*Proof.* Positivity: the fine Wilson weight is strictly positive and continuous; pushing forward a positive measure under the continuous coarse-link map preserves full support and gives a positive continuous density. If `0=v^T H_L v=∫p(x)^2 dν_t(x)` with `p=Σ_{i≤L}v_i x^i`, then `p=0` on `[-1,1]`, so `v=0`. ∎
The same conclusion follows perturbatively for small `t` from `q_exact=1+O(t^4)>0`. Exact small-order check (`checks.log` §7): `x^k` Chebyshev expansions are correct, `H_1` determinant `=μ_0μ_2−μ_1²=1/4−23/6912\,t^8+O(t^12)>0` for small `t`. The same-prefix non-uniqueness example of report (`q_0=1+χ_1/20+χ_2/20`, `q_1=q_0+χ_3/10`, positive with same `m_1,m_2`, different 2D ring traces) is algebraically verified (`min q_0≥3/4`, `min q_1≥7/20`).

---

## 3. Exact `m_4/t^16` and `β^10` pair/connected terms

### 3.1 `m_4/t^16` (`PROVED`)
`[t^16]m_4=1/41472000` (Lemma 1, `n=4`; independently verified by series reversion of `β(t)` in `checks.log` §2). The 3-coupling exponential prediction is `347/11943936`; ratio `43375/36` (Table in §2.3).

### 3.2 `β^10` connected bent two-plaquette term (`PROVED`; flag refuted)
For two adjacent orthogonal coarse plaquettes `P_1,P_2` sharing a coarse link, with `W_B` the holonomy around the bent union boundary `B=∂P_1+∂P_2`, exact 4D spin-network enumeration (report, replayed read-only here: `w36_020_checks_readonly.log`, `ALL CHECKS PASSED`) gives one area-8 surface (amplitude `1/128`) and three area-10 surfaces (amplitude `1/512` each):
`E[χ_{1/2}(W_B)] = 2r_1^8+6r_1^{10}+O(r_1^{12}) = β^8/32768−7β^10/1572864+O(β^12)`.
A single-plaquette (ultra-local) action predicts `(1/2)a_1^2=2r_1^8+O(r_1^{12})` (`=β^8/32768−β^10/98304+…`). Difference:
`E[χ_{1/2}(W_B)]−(1/2)a_1^2 = 6r_1^{10}+O(β^12) = (3/524288)β^{10}+O(β^12) ≠ 0`.
Exact arithmetic check (`checks.log` §1): `6·(1/4)^{10}=3/524288`; `2r_1^8+6r_1^{10}` has `β^8:1/32768`, `β^{10}:-7/1572864`; `(1/2)a_1^2` has `β^{10}:-1/98304`; difference `β^{10}:3/524288`. **report §4 item 6 is wrong**: `r_1=I_2/I_1~β/4`, not `β/2`; its factor-1024 discrepancy comes only from `6(β/2)^{10}=3/512`. report's coefficient stands.

### 3.3 Two-point `χ_1χ_1` covariance (retraction confirmed; `QUOTE`/`PROVED` finite enumeration)
The report adjacent-pair cumulant `Cov(χ_1(V_P),χ_1(V_Q))=(11/576−1/64)t^8=t^8/288=β^8/73728` is **retracted**: `11/576` came from a faulty joint evaluator/coordinate mod; full cube-toggle enumeration (report; report `check_pair.py`, `check_pair.log`) gives joint `χ_1χ_1` sums `{area 8:1/64, area 12:1/32}` equal to the product of marginals, so `Cov=0` at `t^8,t^{10},t^{12}` (hence at `β^8,β^10,β^12`). First connected `χ_1χ_1` term has cost `≥14` (`OPEN`, not computed). This is distinct from the bent-loop connected term `6r_1^{10}` above.

---

## 4. All-`b` block-factor trade-off

### 4.1 General-`b` leading coefficients (`PROVED` for leading planar identity; standard disk formula)
For block factor `b≥2`, the planar `b×b` all-spin-`j` network integral is `d_j^{1-b²}` (`d_j=2j+1`; exact checks `b=1..4` for `j=1/2` in report; `j=1,b=2` gives `1/27`; general `b` by planar disk evaluation-`PROVED-CONDITIONAL` on that standard identity, with leading terms verified). Hence with `t=ρ_{1/2}`, `ρ_1=t²/2+O(t^4)`:
- `a_1(t;b)=2^{1-b²}t^{b²}+8b²(t/2)^{b²+4}+O(t^{b²+8})` (equivalently `2r_1^{b²}+8b²r_1^{b²+4}+…`);
- `a_2(t;b)=3^{1-b²}ρ_1^{b²}+O(t^{2b²+2})=3^{1-b²}2^{-b²}t^{2b²}+O(t^{2b²+2})`.
Wilson matching `t_W=a_1` gives `m_2^W=t_W²/2+…=2^{1-2b²}t^{2b²}+…`, so
`a_2^{exact}/a_2^{Wilson}=(2/3)^{b²-1}(1+O(t²))` (`PROVED` analytic germ), and
`a_2^{Wilson}−a_2^{exact}=2^{1-4b²}(1−(2/3)^{b²-1})β^{2b²}+…`.

| `b` | `b²−1` | exact/Wilson ratio `(2/3)^{b²−1}` | mismatch `1−ratio` | bump/leading `4b²r_1(2.2)^4` (`NUMERICAL`) |
|---:|---:|---:|---:|---:|
| 2 | 3 | `8/27 = 0.296296` | `0.703704` | `0.744` |
| 3 | 8 | `256/6561 = 0.039018` | `0.960982` | `1.674` |
| 4 | 15 | `2.28366×10^{-3}` | `0.997716` | `2.975` |
| 5 | 24 | `5.94032×10^{-5}` | `0.999941` | `4.649` |
| 6 | 35 | `6.86762×10^{-7}` | `0.9999993` | `6.696` |
| 7 | 48 | `3.52874×10^{-9}` | `~1` | - |
| 8 | 63 | `8.05843×10^{-12}` | `~1` | `11.91` |

Strict decrease of `(2/3)^{b²−1}` in `b` (hence mismatch strictly increases) is `PROVED`; bump ratios are `NUMERICAL` from report with `r_1(2.2)=0.464479025`.

### 4.2 Factorization invariance and settlement (`PROVED`)
Exact isotropic blocking is compositional: for `S=∏_{i=1}^m b_i`, the exact `S`-fold pushforward action equals the composition of the `b_i`-step pushforwards, and `X`/trace identities depend only on `S` (report Thm 1; report §5). At leading planar order, `T_b(t):=2^{1-b²}t^{b²}+…` satisfies
`T_{b_2}∘T_{b_1}(t)=2^{1-b_2²}(2^{1-b_1²}t^{b_1²})^{b_2²}+…=2^{1-b_1²b_2²}t^{b_1²b_2²}+…=T_{b_1b_2}(t)+…`
(exact rational check for all factorizations of `S=6,8,12,16,18,24,36,48,64` in `checks.log` §6). Matching a single Wilson action at the total scale `S` gives ratio `(2/3)^{S²-1}`, with exponent `S²−1` **independent of factorization**. A uniform tower of `m` steps of factor `b` at total `S=b^m` has local diagnostics `(2/3)^{b²−1}` at each rung and final rung exponent `b^{2m}−1=S²−1` (checks for `S=4,8,16,32,64`). Step count `m=log_b S` falls with `b` (e.g. `S=2^{16}`: `m=16,10.09,8,6.89,6.19,5.70,5.33` for `b=2..8`), but:
- the exact terminal action and final mismatch exponent are unchanged at fixed `S`;
- first-step non-Wilson mismatch `1−(2/3)^{b²−1}` is strictly worse for `b≥3`;
- bump/leading ratio exceeds `1` already at `b=3` at `β=2.2`, so the surface expansion is not even ordered for larger `b`;
- in the exact 2D benchmark (`PROVED` formula, `NUMERICAL` table report), the fine coupling needed for target `β_eff` grows like `b²` (`β_eff=2.2`: `b=2:8.30`, `b=4:31.79`, `b=8:125.69`).
**Conclusion:** larger block factor `b≥3` does not help at a fixed terminal box; `b=2` is optimal. The step-count gain is exactly offset by factorization invariance, while every per-step closure measure worsens.

---

## 5. Reconciliation: report vs earlier working reports corrections

### 5.1 Authoritative corrected one-step series (`PROVED`; independently re-derived exact Fractions)
`E[χ_1]` amplitude sums by fine area: `4:1/8` (1 support), `8:1/8` (16), `10:21/32` (96: `80×1/128 + 16×1/512`), `12:77/512` (308×`1/2048`), `14:89/64` (`800×1/8192+2600×1/2048+24×1/1024`), `16` all-half `15007/4096` (`7160×1/32768+3136×1/8192+6272×1/2048`; new in report/339).
- β^4 `1/128`; β^6 `-1/768`; β^8 `1/1536`; β^10 `509/1105920`; β^12 `-165277/849346560`; β^14 `1515833/11890851840`.
- β^16: all-half `-4103867/11415217766400`; plus independently verified mixed-spin cost-16 terms `(10/81)ρ_{1/2}^4ρ_1^6+(3/256)ρ_{1/2}^{13}ρ_{3/2}` (`t^16` coeff `161/41472`; `β^16` coeff `161/2717908992 = 676200/11415217766400`) gives **`-3427667/11415217766400`** (report value; verified exact here §5 of `checks.log`). report's `+5126635471/24965081255116800` used the old **wrong** report spin_eval2 amplitudes (`612010/531441`, `263/2304`); report independently validated the corrected mixed terms via quaternion `S³`-moment contraction (`69/69` orbit checks) and Monte Carlo (z-scores reject wrong values by 16-56σ), so `-3427667/11415217766400` is the best-verified full β^16 coefficient; a direct Gram re-eval of mixed terms is `PROVED-CONDITIONAL` on report's independent evidence (not re-enumerated in this slot).
- `E[χ_2]=β^8/110592−β^10/442368+77β^12/212336640+O(β^14)`, `E[χ_3]=β^12/339738624+O(β^14)`, corrected `β_eff` as in §1 (`checks.log` §5, `PASS` all).

### 5.2 Errata ledger (do not reuse stale coefficients)
| Source | stale claim | verified correct value | evidence |
|---|---|---|---|
| report `BL_SERIES` / report | area 12 `300×1/2048+8×5/6144=235/1536`; β^12 `-164737/849346560`; β^14 `1542923/11890851840`; β^16 `-10111943129/24965081255116800`; trial `Q2 23/48`, `Q4lead 19/432` | area 12 `308×1/2048=77/512`; β^12 `-165277/849346560`; β^14 `1515833/11890851840`; full β^16 `-3427667/11415217766400` (all-half `-4103867/…`); `Q2=5/16 n'^2+1/2n'`, `Q4lead=1/64 n'^3` | evaluator returned `∫χ^4=86/27` instead of `2`; 52/433 orbit mismatches; report correct through area14; report/339; report/028; exact check here |
| report `LANDING_RG` | area10 supports 36, `t^10=3/16`, β^10 `11/4423680`, β^12 `-3277/849346560`, β_eff β^10 `11/2211840`, β^12 `-6419/849346560` | area10 supports 96, `t^10=21/32`, β^10 `509/1105920`, β^12 `-165277/849346560`, β_eff β^10 `509/552960`, β^12 `-330419/849346560` | boundary-only DFS missed 60 cube-attached supports; its t^12 `77/512`, Eχ2/Eχ3, `8/27`/`1/27` and pair-covariance refutation are correct |
| report / report | `λ_1 t^8=15/128`, `λ_1 t^10=3/16`, `λ_1 t^12=943/6912`, `λ_2 t^12=-4483/311040` | `λ_1=1/8 t^4+1/8 t^8+21/32 t^10+2093/13824 t^12`; `λ_2=-19/3456 t^8+1/1296 t^10-2399/155520 t^12`; predicted `m_3=-5/13824` vs exact `+1/82944` (ratio `-30`) unchanged | report; independently re-solved here `checks.log` §4 |
| report §4 item 6 | calls report `6r_1^{10}=3β^10/524288` factor-1024 wrong using `r_1~β/2` | `r_1~β/4`; `3/524288` correct; `3/512` arises only from wrong `r_1~β/2` | exact series check here §1; report replay |
| report §4.3 | adjacent-pair cumulant `t^8/288=β^8/73728` | `χ_1χ_1` covariance zero through `t^12`; first connected ≥cost14 `OPEN` | report; report `check_pair.log`; arithmetic check here |
| report vs report β^16 | report says full β^16 `OPEN` using old wrong higher-spin terms | report's `-3427667/11415217766400` verified by exact composition here from report verified mixed terms; old spin_eval2 numbers rejected by MC | `checks.log` §5; report §1.3 |

report `4D_SERIES_HIGHER` is correct through area 14 and on mixed cost-16 terms (confirmed report/339 and exact composition here); report/026/028/307/339 all agree on the reconciled series.

---

## 6. External survey integration (report, snapshot 2026-12-23 04:20Z)

report's verified external survey (`the working archive`, 97/97 checks) finds **no external result on blocked coarse-action exponential/moment closure** and no external 4D weak-coupling input; Clay remains unsolved; an external public claim October package (`yang-mills-group/YM` commit `319ecd5274…`, Apache-2.0) proves existence but no unique infinite-volume limit/mass gap; Alpöge-Sussman (cite only, unlicensed) subsequential SU(2) existence only; Shoal issues #8/#11 confirm verification/statement scope with no gap; Goldstein-Guevara 3D abelian Higgs and Francescato 3D SU(2) (Hexagon, CC-BY-4.0) are lower-dimensional; rStation/arhancanli/Hexagon strong-coupling and one-box claims remain `CLAIMED`/unrefereed and do not close `(CB0)`, `H2`, or `E`. External strong-coupling windows (SZZ/rStation `β_W<9/56` etc.) are far below crossover and unrelated to the formal blocked-marginal closure obstruction here. Nothing in report changes the `OPEN` status of actual 4D SU(2) Wilson membership/mass gap.

---

## 7. What is killed / what remains OPEN

**Killed (families, not actual Wilson theory):**
- every finite character-degree nonnegative density truncation `C_N^dens` (orthogonality `m_{N+1}=0` vs exact `c_{N+1}t^{4(N+1)}≠0`; `PROVED`, report + sharpened constants here);
- every finite-`N` single-plaquette character-exponential closure `C_N^exp` (all-`N` non-equality `PROVED`; first-unmatched leading failure exact for `N≤11`, ratio table §2.3);
- every single-Wilson matched class (`8/27` at `β^8`, `PROVED`), every two-coupling single-plaquette exponential (`-30` at `t^12`, `PROVED`, corrected `λ`s verified), every single-plaquette/ultra-local class via bent-pair connected term `3β^10/524288` (`PROVED`, flag corrected);
- any finite-rank/finite-support Hankel moment closure (`PROVED`, rank∞); finite moment-prefix determination of the trace (`COUNTEREXAMPLE`, report);
- any hope that larger block factor `b≥3` helps at fixed terminal box (`PROVED` factorization invariance + `NUMERICAL` diagnostics; `b=2` optimal).

**OPEN:** `a_{N+1}≠0` for every `N` at first unmatched order (verified `N≤12`; general non-equality already `PROVED`); first connected `χ_1χ_1` covariance at cost `≥14`; full Gram audit of mixed-spin cost-16 orbit amplitudes (report evidence accepted here, not re-enumerated); exact convergence radius of 4D coarse series at physical `β≈2.2`; actual `N`-fold pushforward membership in a uniform intrinsic coarse-action class `(M)`/`(U)` (`(CB0)/(CB1)`), `H2`, `E`, and the 4D SU(2) mass gap.

---

## 8. Reproducibility

```sh
cd the working archive
python3 checks_w37078.py > checks.log     # 116 PASS / 0 FAIL; pure stdlib Fractions
python3 closure_lead.py                    # standalone leading-cumulant table
python3 the working archive > w36_020_checks_readonly.log  # read-only replay
```

- `checks_w37078.py` (pure stdlib `fractions`, `math`, `sys`; deterministic; no file reads): validates `r_1,β^10` terms, `(1/2)a_1²` difference, `m_4/t^16`, all closure ratios/tables, `a_n=[z^n]logF`, 2-coupling `λ`s, full through-`β^16` reconciliation and `β_eff`, all-`b` tables/composition invariance, Chebyshev `x^k` expansions and `H_1` determinant. Log ends `ALL CHECKS PASSED`.
- `closure_lead.py`: standalone exact recursive leading-order closure computation (`M=9` default; `checks_w37078.py` runs `M=12`).
- `explore_closure.py`, `print_closure.py`: early exploratory versions (float/symbolic check only; superseded by exact `checks_w37078.py`/`closure_lead.py`).

**Public submission status:** submitted via `submit_public.py --wave report --slot report` to private inbox for integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; the public repository untouched by this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
