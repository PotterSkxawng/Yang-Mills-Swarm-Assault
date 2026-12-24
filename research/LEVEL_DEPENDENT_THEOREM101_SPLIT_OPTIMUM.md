# Level-dependent split constants in the scale-resolved Theorem 101 / Cor. 102 chain

## Integrator card

- **Slot/role:** earlier report, Campaign C07 (SDPI Gram, cross-leakage, optimized margins, and Cor. 102), Exploitation Lead - Theory (L1).
- **Exact claims/labels:** `PROVED` (exact algebra/analysis, conditional on the named split hypotheses): the level-dependent optimization of the scale-resolved Theorem 101 propagation constant over the dyadic tower has the exact scalar recurrence `U_0=2`, `U_j` = larger root of `U_j^2 - [u0 + U_{j-1} a_j(1+c_j)]U_j + U_{j-1} a_j u0 = 0`, with optimal finite-horizon rate `1/U_k`, optimal split constants `C_{A,j}=U_j`, `C_{B,j}=U_j/U_{j-1}`, and optimal uniform rate `1/U`, `U=lim_j U_j`. Benchmark `(K0,K1,n0,a,p)=(0,1,2,0,1)`: `U=8.574477779...`, `1/U=0.11662517832...` with certified rational bracket `0.1166251783 < 1/U < 0.1166251784`; `U_1=(5+sqrt17)/2`. `ERRATUM`/scope sharpening: the seed Cor. 102 value `0.0632457319` is sharp only inside the single-`Gamma` Cor. 102 relaxation at level-uniform `C_A`, and the constant-`C_A` Theorem 101 value `0.1103821305` is not sharp over level-dependent `C_{A,j}`. `NUMERICAL`: table rows and gap arithmetic. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, diagonal-limit/regularity and mass gap.
- **Scope:** Exact conditional propagation algebra under level-uniform `(M1)-(M3)` and the sharp scalar block frontier on a dyadic tower; the theorem is sharp over all sequences of admissible split constants built from those uniform bounds (scalar frontier). It is not a measure-specific lower bound, not a Wilson estimate, and no toy/model result is presented as actual Wilson.
- **Constants:** benchmark exact bracket `0.1166251783 < R < 0.1166251784`; hierarchy `0.0632457319` (seed Cor. 102 constant-`C_A`) < `0.1103821305` (constant-`C_A` Theorem 101; certified `< 0.111` here) < `0.1166251783...` (level-dependent Theorem 101); factors `1.0565585x` over constant-`C_A`, `1.8440008x` over the seed Cor. 102 value; `U_1=(5+sqrt17)/2`, `U=8.574477779...`; `n^{-2}` benchmark `0.2952739208 < R < 0.2952739209`. Gap constants at benchmark, `ell=2, a0=1`: `m_*^{Cor102}=2.020288e-4`, `m_*^{imp}=4.932344e-4` (second conditional on the repaired A'/B2 side conditions).
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log,explore.py,explore2.py,explore3.py,explore4.py}`.
- **One-line public summary:** Exact level-dependent split-constant optimization of the scale-resolved Cor. 102/Theorem 101 chain, with a quadratic recurrence and a strict benchmark improvement over both the Cor. 102 and constant-`C_A` constants.
- **Opening exploited:** earlier report Thm 10 / earlier report §4 optimized the single-`Gamma` Cor. 102 formula at constant `C_A` (`0.0632457319`); earlier report §1.2-1.3 and earlier report Thm 1-2 opened the sharper Theorem 101 formula and optimized it only for constant `C_A` (`0.1103821305`). The unused freedom in Theorem 101 is level-dependent `C_{A,j}`.
- **Ledger item moved:** C07-L4 (`PROVED` level-dependent Theorem 101 sharp constant, exact recurrence, corrected hierarchy, non-circular DAG); C07-L3 (exact level-dependent split thresholds `U_j` and `C_{B,j}=U_j/U_{j-1}`); C07-L1, C07-L5, C07-L6, C07-L8 Wilson roots remain `OPEN`.

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** The C12 chain contains two nested propagation formulas on a dyadic tower of block laws `n_j=2^j n_0`:

1. Cor. 102 collapses all scale information into a single product bound `Gamma` and a single `C_A`:
   `varpi_k^{102}=min(varpi_0,1/C_A)/Gamma_1^{(k)}`.
   earlier report Thm 10 and earlier report §4 optimized this at level-uniform `C_A=u` and obtained the benchmark rate `0.0632457319`. Their phrase "exact sharp conditional rate of this closure" is correct only for this single-`Gamma` relaxation at level-uniform `C_A`.
2. The scale-resolved Theorem 101 keeps every tail product:
   `varpi_k^{101}=min(varpi_0/Gamma_1^{(k)}, min_{1<=j<=k} 1/(C_{A,j}Gamma_{j+1}^{(k)}))`.
   earlier report §1.2-1.3 and earlier report Lemma 1.1/Thm 1-2 showed it strictly dominates Cor. 102 in the interior branch and optimized it for constant `C_A=u`, giving the benchmark optimum at the first-level kink `B_{n_0}(u)=u/2`, rate `0.1103821305`.

Both optimizations froze `C_{A,j}=u` for all levels, although Theorem 101 explicitly uses indexed `C_{A,j}` (only `C_{A,j}<=C_A^0` is required by Cor. 102; the split inequality is a separate inequality at every level). No seed or sibling claim optimizes over level-dependent `(C_{A,j})_{j>=1}`.

**Result (this report).** Under the level-uniform bounds `(M1)-(M3)` and the sharp scalar frontier, the optimal split constants are level-dependent and satisfy the exact quadratic recurrence of Theorem 1. At the benchmark they give

- `U_1=(5+sqrt17)/2=4.5615528128...`, which is exactly the earlier report/199 first-level kink;
- `U_2=6.3654603775..., U_3=7.4165319496..., ..., U=8.5744777791...`;
- optimal finite-horizon rate `1/U_k`, optimal uniform rate `1/U=0.11662517832...` (certified `0.1166251783<1/U<0.1166251784`).

This is strictly larger than the constant-`C_A` Theorem 101 optimum `0.1103821305` by a factor `1.0565585...`, and larger than the seed Cor. 102 constant `0.0632457319` by about `1.844x`.

**Ledger change.** C07-L4 moves from "seeds optimize Cor. 102 at constant `C_A` / constant-`C_A` Theorem 101 at `0.11038213`" to a `PROVED` exact level-dependent Theorem 101 constant with recurrence, optimality proof, certified benchmark bracket, and a corrected non-circular DAG. The seed `"exact sharp conditional rate"` wording is recorded as a scope erratum (not an error in the Cor. 102 algebra itself). C07-L3 gains the exact level-dependent threshold sequence `U_j` and factors `C_{B,j}=U_j/U_{j-1}`. Actual-Wilson items C07-L1, C07-L5, C07-L6, C07-L8 remain `OPEN`.

---

## 1. Exact setting and propagation formulas

Let `n_j=2^j n_0` (`j>=0`), and at step `j>=1` let the coarse side be `n_{j-1}` and the fine side `n_j=2n_{j-1}`. Fix `u0:=1+a` (`a>=0`), `K_0>=0`, `K_1>0`. For `p=1` (the `n^{-1}` leakage branch) assume `n_0>K_1`; for `p=2` (the `n^{-2}` branch) assume `n_0^2>K_1`. Define

```
a_j := 1 + K_0/n_{j-1},      c_j := K_1/(n_{j-1}^p - K_1),
B_j(u) := a_j (1 + [u/(u-u0)] c_j),      u>u0.
```

Under the level-uniform bounds

```
alpha_j <= u0,   beta_{0,j} <= 1+K_0/n_{j-1},   kappa_j <= K_1/n_{j-1}^p
```

(earlier report Thm 2 for `p=1`, Thm 7 for `p=2`; exact scalar frontier and necessity in earlier report Thm 1, earlier report §2, earlier report §2), for every `u>u0` the split inequality `S(n_j,n_{j-1};u,C_B)` holds with `C_B=B_j(u)`, and by the scalar extremizer `B_j(u)` is the smallest constant valid uniformly in the hypothesis class `(alpha<=u0, beta_0<=1+K_0/n, kappa<=K_1/n^p)`. Equivalently `B_j(u)=(1+K_0/n_{j-1})(1+r_j K_1/(n_{j-1}^p-K_1))` with `r_j=u/(u-u0)=1+u0/(u-u0)`.

Properties for `u>u0` (exact, elementary):

- `B_j` is strictly decreasing in `u` (since `r_j` is), with `B_j(u)>a_j>=1` and `B_j(u) -> a_j(1+c_j)` as `u->infinity`;
- `h_j(u):=B_j(u)/u` is strictly decreasing (product with `1/u`), continuous, with `h_j(u)->+infinity` as `u->u0+` and `h_j(u)->0` as `u->infinity`. Hence for every target `t>0`, `h_j(u)=t` has a unique root `u=h_j^{-1}(t)>u0`.

Let `(C_{A,j},C_{B,j})_{j>=1}` be any choice with `u_j:=C_{A,j}>u0` and `C_{B,j}>=B_j(u_j)`; define `P_j:=prod_{i<=j}B_i(u_i)` (`P_0=1`) and `Gamma_{j+1}^{(k)}:=prod_{i=j+1}^k B_i(u_i)`. The scale-resolved Theorem 101 propagation formula (quoted in earlier report §1.2 and proved as Lemma 1.1 of earlier report; v7 Theorem 101) gives, from `BP(n_0,1/2)` and split inequalities at levels `1..k`,

```
BP(n_k, varpi_k),   varpi_k = min(1/(2 P_k), min_{1<=j<=k} 1/(u_j Gamma_{j+1}^{(k)}))
                             = (1/P_k) min(1/2, min_{1<=j<=k} P_j/u_j).
```

Cor. 102's single-`Gamma` formula is always `<=` this (earlier report §1.2; earlier report Lemma 1.1/Cor. 1.2).

---

## 2. Theorem 1 (exact level-dependent optimum)

**Theorem 1 (`PROVED`).** Let `K_1>0`, `n_0^p>K_1`, `u0=1+a`, `a_j=1+K_0/n_{j-1}`, `c_j=K_1/(n_{j-1}^p-K_1)` as above, with `n_{j-1}=2^{j-1}n_0`. Define recursively `U_0:=2` and, for `j>=1`, let `U_j` be the larger root of

```
U_j^2 - [u0 + U_{j-1} a_j (1+c_j)] U_j + U_{j-1} a_j u0 = 0.      (2.1)
```

Then:

1. `U_j>u0`, `U_j>U_{j-1}` for every `j>=1`, and `h_j(U_j)=1/U_{j-1}`. Equivalently `U_j` is the unique root `>u0` of `B_j(U_j)=U_j/U_{j-1}`.
2. The sequence `(U_j)` increases to a finite limit `U:=lim_{j->infinity} U_j<infinity`.
3. With the level-dependent split constants `C_{A,j}:=U_j`, `C_{B,j}:=B_j(U_j)=U_j/U_{j-1}`, the Theorem 101 product telescopes: `Gamma_1^{(k)}=U_k/U_0=U_k/2`, and every term in the Theorem 101 minimum equals `1/U_k`. Hence `BP(n_k,1/U_k)` holds for every `k>=1` under `BP(n_0,1/2)` and the level-uniform split inequalities, and therefore `BP(n_k,1/U)` holds uniformly for every `k`.
4. **(Finite-horizon optimality.)** For every choice of `u_1,...,u_k>u0` with `C_{B,j}>=B_j(u_j)`,

```
(1/P_k) min(1/2, min_{1<=j<=k} P_j/u_j) <= 1/U_k,
```

with equality uniquely at `u_j=U_j` (and `C_{B,j}=B_j(U_j)`).
5. **(Uniform optimality.)** Over all infinite sequences `(u_j)`, the supremal uniform rate `inf_k varpi_k` guaranteed by the Theorem 101 formula with level-uniform `(M1)-(M3)` bounds is exactly `1/U`. It is attained by `u_j=U_j`, and `1/U_k downarrow 1/U`.

**Proof.**

*Step 1 (root properties).* Direct algebra gives

```
h_j(u) - 1/v = -[u^2 - (u0+v a_j(1+c_j))u + v a_j u0] / [v u (u-u0)]  (u>u0, v>0).   (2.2)
```

Hence `h_j(u)=1/v` is exactly (2.1) with `v=U_{j-1}`, so `U_j=h_j^{-1}(1/U_{j-1})`. At `u=u0` the quadratic in (2.1) equals `-v a_j c_j u0<0` and it tends to `+infinity` as `u->infinity`; therefore its two roots straddle `u0` and the larger root `U_j` is `>u0`. Since `B_j(U_{j-1})>1` for every finite `U_{j-1}>u0` (as `a_j>=1` and `c_j>0`), `h_j(U_{j-1})=B_j(U_{j-1})/U_{j-1}>1/U_{j-1}=h_j(U_j)`. As `h_j` is strictly decreasing, `U_j>U_{j-1}`.

*Step 2 (finiteness).* For `j>=2`, `U_i>=U_1` gives `U_j/U_{j-1}=B_j(U_j)<=B_j(U_1)`. Also `B_j(U_1)-1 <= C_0 2^{-(j-1)}` for an explicit constant `C_0<infinity` (for large `n_{j-1}>=2K_1^{1/p}`, `c_j=O(n_{j-1}^{-p})` and the dyadic sum is geometric; finitely many early levels are bounded). Therefore `U_j = U_1 prod_{i=2}^j (U_i/U_{i-1}) <= U_1 prod_{i=2}^j B_i(U_1) < infinity`. A bounded increasing sequence converges to `U<infinity`.

*Step 3 (telescoping).* By Step 1, `B_j(U_j)=U_j h_j(U_j)=U_j/U_{j-1}`, so `C_{B,j}=U_j/U_{j-1}` and `Gamma_1^{(k)}=prod_{j=1}^k U_j/U_{j-1}=U_k/U_0=U_k/2` because `U_0=2`. For any `1<=j<=k`, `Gamma_{j+1}^{(k)}=U_k/U_j`, hence `1/(C_{A,j}Gamma_{j+1}^{(k)})=1/(U_j * U_k/U_j)=1/U_k`; the first term is `(1/2)/(U_k/2)=1/U_k`. Thus `varpi_k=1/U_k`. Since `U>=U_k`, `1/U_k>=1/U` and monotonicity of `BP` in the rate gives `BP(n_k,1/U)` for every `k`.

*Step 4 (comparison lemma and finite optimality).* Fix `u_1,...,u_k>u0` and put `m:=min(1/2, min_{1<=i<=k} P_i/u_i)`. If `m=0` the bound is trivial, so let `m>0`. Define `v_0:=2` and `v_j:=h_j^{-1}(m/v_{j-1})` for `j>=2`, while `v_1:=h_1^{-1}(m)`. This is the tight recursion with parameter `m`: setting `P_j^*:=m v_j`, one has `P_0^*=m v_0?` no; better use the direct induction below. We claim `P_j>=m v_j` for all `1<=j<=k`.

Base `j=1`: `h_1(u_1)=B_1(u_1)/u_1>=m=h_1(v_1)`, and `h_1` decreasing gives `u_1<=v_1`. Since `B_1` is decreasing, `P_1=B_1(u_1)>=B_1(v_1)=v_1 h_1(v_1)=m v_1`.

Step `j-1 -> j`: assume `P_{j-1}>=m v_{j-1}`. By definition of `m`, `P_j/u_j>=m`, so `h_j(u_j)=B_j(u_j)/u_j >= m/P_{j-1}=:t`. Let `w:=h_j^{-1}(t)`. As `h_j` is decreasing, `u_j<=w`; as `B_j` is decreasing, `B_j(u_j)>=B_j(w)=w h_j(w)=w t`. Therefore
`P_j = P_{j-1} B_j(u_j) >= P_{j-1} w t = P_{j-1} w (m/P_{j-1}) = m w`.
Now `P_{j-1}>=m v_{j-1}` implies `t=m/P_{j-1}<=1/v_{j-1}=h_j(v_j)`. Since `h_j^{-1}` is decreasing, `w=h_j^{-1}(t)>=v_j`. Thus `P_j>=m v_j`.

Furthermore `m<=1/2=h_1(U_1)` implies `v_1=h_1^{-1}(m)>=U_1`; inductively, if `v_{j-1}>=U_{j-1}`, then `h_j(v_j)=1/v_{j-1}<=1/U_{j-1}=h_j(U_j)` gives `v_j>=U_j`. Hence `P_k>=m v_k>=m U_k`, so

```
(1/P_k) min(1/2, min_{j<=k}P_j/u_j) = m/P_k <= 1/v_k <= 1/U_k.
```

Equality forces `P_k=m v_k=m U_k` and `v_k=U_k`; because each `h_j` is strictly decreasing and each `B_j` strictly decreasing, equality at every step of the induction forces `u_j=U_j` and `C_{B,j}=B_j(U_j)`. This proves (4) and uniqueness.

*Step 5 (uniform optimality).* For any infinite sequence `(u_j)`, its first `k` entries satisfy (4), so its guaranteed rate at horizon `k` is `<=1/U_k`. Hence `inf_k varpi_k <= inf_k (1/U_k)=1/U` (using `U_k uparrow U`). The sequence `u_j=U_j` gives `varpi_k=1/U_k>=1/U` for every `k` and `inf_k=1/U`. Thus the supremal uniform rate is exactly `1/U`. ∎

**Remark 1 (relation to constant-`C_A` results).** Constant `C_A=u` is the special case `u_j=u`. At `k=1`, `U_1` is exactly the earlier report/199 plateau-edge kink `B_{n_0}(u_b)=u_b/2`, so `U_1=u_b=(A+sqrt(A^2-8b_0u0))/2` with `A=u0+2b_0(1+d)`, `b_0=1+K_0/n_0`, `d=c_1`, and the theorem's finite-horizon value `1/U_1` coincides with the constant-`C_A` optimum at `k=1`. For `k>=2`, `U_j>U_1` for all `j>=2` and `B_j` decreasing imply

`U_k = U_1 prod_{i=2}^k B_i(U_i) < U_1 prod_{i=2}^k B_i(U_1) = 2 P_k^{const}(U_1)`, where `P_k^{const}(U_1)=(U_1/2)prod_{i=2}^k B_i(U_1)`,

hence `1/U_k > 1/(2 P_k^{const}(U_1))`: the level-dependent sequence strictly beats every constant-`C_A` sequence at every horizon `k>=2` and in the limit. For `0<=a<=1` earlier report Thm 2 proves the constant-`C_A` optimum is at `U_1`, so `1/U` strictly beats the full constant-`C_A` optimum there; for `a>1` the constant-`C_A` optimum can be an interior point but is still a special case and hence `<=1/U`.

**Remark 2 (K_1=0 and start-level absorption).** If `K_1=0`, then `B_j(u)=a_j` is independent of `u`; the recursion degenerates (the larger root of (2.1) at `j=1` is `max(2a_1,u0)`) and the optimal rate is the direct limit `min(1/2,a_1/u0)/prod_{j>=1}a_j`. If `n_0^p<=K_1`, delete/absorb the finitely many levels with `n_{j-1}^p<=K_1` and start the recurrence at the first admissible level `j_start`; reindexing multiplies `ell` by `2^{j_start}` and leaves the algebra unchanged. All theorem statements above use `K_1>0` and direct start; every benchmark row satisfies `n_0^p>K_1`.

---

## 3. Certified benchmark and hierarchy

All coefficients and rational bracket inequalities are verified in `checks.py` -> `checks.log` using pure-stdlib `Fraction` arithmetic; decimals below are high-precision `Decimal` outputs labelled `NUMERICAL`.

### 3.1 Main benchmark `(K_0,K_1,n_0,a,p)=(0,1,2,0,1)`

Here `u0=1`, `n_{j-1}=2^j` (`j>=1`), `a_j=1`, `c_j=1/(2^j-1)`. The first few recurrence values are

| `j` | `1` | `2` | `3` | `4` | `5` | `6` | `7` | `8` | limit `U` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `U_j` | `4.5615528` | `6.3654604` | `7.4165319` | `7.9817853` | `8.2746560` | `8.4236922` | `8.4988656` | `8.5366168` | `8.5744778` |

- `U_1=(5+sqrt17)/2=4.56155281280883...` (exact; larger root of `u^2-5u+2=0`); this is the earlier report/199 kink.
- `U=8.5744777791...` (NUMERICAL; `U_J` for `J=36` agrees to `>10^{-9}` and is bracketed by exact tail bound).
- Exact rational bracket from `checks.py S4`: `0.1166251783 < 1/U < 0.1166251784`; the raw rational bracket is `[0.1166251783147885, 0.1166251783227112]`, and `U` is bracketed by `[8.57447777900000, 8.57447777958250]` with exact rational tail majorant `t=3.2946...e-11`.
- Exact separation from constant `C_A`: `checks.py S4` verifies `u_hi=456156/100000 > U_1` (since `(2u_hi-5)^2>17`), `prod_{j=1}^8 B_j(u_hi) > 500/111`, hence the constant-`C_A` kink rate `1/(2P(U_1)) < 111/1000 < 1/U`. Together with earlier report Thm 2 (constant-`C_A` optimum at `U_1` for `a=0`), this is an exact proof that `1/U` strictly beats the constant-`C_A` optimum `0.1103821305` (which is `<0.111` by the same bound).

### 3.2 Hierarchy at the benchmark

| Layer | Exact constant / bracket | Label | Source |
|---|---|---|---|
| Cor. 102 single-`Gamma`, level-uniform `C_A` optimized | `0.0632457319`; earlier report rational bracket `[0.063245729235,0.063245734509]` | `PROVED` algebra + certified `NUMERICAL` | earlier report Thm 10, earlier report §4 |
| Theorem 101, constant `C_A` optimum (kink `U_1`) | `0.1103821305...`, certified `<0.111` by `checks.py S4` | `PROVED` for `0<=a<=1` (earlier report Thm 2), `NUMERICAL` value | earlier report §1.3, earlier report §2 |
| Theorem 101, level-dependent `C_{A,j}` optimum (this report) | `0.1166251783 < R < 0.1166251784`; `R=0.11662517832...` | `PROVED` recurrence + exact rational bracket | Theorem 1, `checks.py S4` |

Ratios (NUMERICAL): level-dependent / constant-`C_A` `=1.0565585...`; level-dependent / seed Cor. 102 `=1.8440008...`.

### 3.3 Additional rows (NUMERICAL values; exact brackets in `checks.py S6`)

| `(K_0,K_1,n_0,a,p)` | level-dependent `1/U` | constant-`C_A` Theorem 101 `W(U_1)` | seed Cor. 102 value (earlier report) |
|---|---:|---:|---:|
| `(0,1,2,0,1)` (benchmark) | `0.1166251783...` | `0.1103821305` | `0.0632457319` |
| `(1,1,2,0,1)` | `0.0533070761...` | `0.0508242328` | `0.026526679` |
| `(0,1/2,2,0,1)` | `0.2350474778...` | `0.2271078900` | `0.181686312` |
| `(0,1,4,0,1)` | `0.2350474778...` | `0.2271078900` | `0.181686312` |
| `(0,1/2,2,1/2,1)` | `0.2077722201...` | `0.1929690044` | `0.121577509` |
| `(0,6/5,2,0,1)` | `0.0841735364...` | `0.0796203719` | - |
| `(0,1,2,0,2)` (`n^{-2}`) | `0.2952739208...` | `0.2936779289` | `0.2539024` (earlier report Cor. 8) |
| `(0,5/2,2,0,2)` (`n^{-2}`) | `0.1291301937...` | `0.1279990596` | - |

The pairs `(0,1/2,2,0,1)` and `(0,1,4,0,1)` agree exactly by scale invariance `(K_1,n_0)->(2K_1,2n_0)`; `checks.py S6` verifies their rational brackets overlap exactly (the recurrence is homogeneous in `K_1/n_0` when `K_0=0`). For the `n^{-2}` benchmark, `U_1=3` exactly: `h_1(3)=1/2` and `h_1` is strictly decreasing, so `U_1=3` is the unique admissible root (the quadratic in (2.1) is `3U^2-11U+6=0` with larger root `3`); `checks.py S5` verifies `h_1(3)=1/2` exactly. The exact bracket `0.2952739208 < 1/U < 0.2952739209` is verified.

### 3.4 Consumer gap constants at the benchmark (`ell=2, a0=1`)

Using the certified `R` midpoint and `e` to 80 digits (NUMERICAL):

- official Cor. 102 gap formula `m_* = 16 varpi/(625 e^2 ell)`: at `varpi=R=0.11662517832...`, `m_* = 2.020288 x 10^{-4}` (was `1.0956 x 10^{-4}` at the seed rate `0.0632457319`);
- repaired Theorem A'/B2 formula `m_*^{imp}=varpi/(16 e^2 ell)=(625/256)m_*` (with the separate repaired diagonal-limit/nontriviality/regularity hypotheses, not a literal v7 Cor. 102 consequence): `m_*^{imp} = 4.932344 x 10^{-4}` (was `2.6748 x 10^{-4}`).

All are conditional consumer constants; actual-Wilson `(M1)-(M4)`, `(H1)`, limit/regularity remain `OPEN`. The ceiling comparison of earlier report/195 is unchanged: `0.116625... < 0.311073`, so even the sharpened level-dependent rate does not reach the threshold needed for the repaired constant to match Smith's direct-chain number; literal Cor. 102 remains below Smith for every `Gamma>=1`.

---

## 4. Errata / scope adjudications and non-circular dependency DAG

1. **Scope erratum to singular "sharp rate" claims (`ERRATUM`, no formula invalidated).** earlier report Thm 10 / earlier report §4 optimize `Phi(m)=min(1/2,1/u)/Gamma_1(m)` over `m` at level-uniform `C_A` and call it the "exact sharp conditional rate of this closure." That statement is correct only for the single-`Gamma` Cor. 102 relaxation at level-uniform `C_A`; the full scale-resolved Theorem 101 propagation gives `1/U=0.1166251783...`, strictly larger. Likewise earlier report/199's `0.11038213` is the exact optimum only under constant `C_A`. Both earlier computations remain valid within their stated restricted classes; the ledger now records the level-dependent sharp constant.
2. **Inherited wording errata already adjudicated (carried, not re-opened here).** `beta=beta_0/(1-kappa)` is only an inequality for general blocks (earlier report §1; earlier report E1; earlier report E1); the `/4` vs `/16` threshold (earlier report E2); the sector `1/25 -> 1/81` typo (earlier report); negative-`K_0` tail-product patch, Smith factor-2 comparison, and the Cor. 102 infinite-set `(H1)` quantifier gap (earlier report E2, earlier report §4, earlier report E1-E6). None changes the algebra in Theorem 1; the K1>0, `K_0>=0` theorem keeps `K_0>=0` (so tail products are `>=1` and the `Gamma` collapse is safe), and the Cor. 102 packaging/quantifier caveats remain in force for the final consumer.
3. **Non-circular dependency DAG (C07-L4).** The chain has the following acyclic edge structure:

```
OPEN roots: level-uniform (M1)-(M3) on every tower law/torus/tuning, (M4) uniformity,
            (H1) BP(n0,1/2) [all-tori or diagonal Theorem A' repair], Def.44 limit/regularity
   |
   v
sharp block algebra: delta^2 <= alpha*beta*kappa (earlier report Thm 1) + scalar frontier
   |
   v
per-level closure C_B >= B_j(u_j) at chosen C_A,j=u_j > u0 (earlier report Thm 2/7; earlier report Thm 1)
   |
   v
level-dependent Theorem 101 propagation (this report, Thm 1: recurrence U_j, rate 1/U_k -> 1/U)
   |
   v
BP(n_k, 1/U) for all k  -->  official Cor.102 gap m_*  OR  repaired A'/B2 gap m_*^{imp}
```

No edge points from the output `BP(n_k,1/U)` back into `(M1)-(M4)`, `(H1)`, or the split inequalities. `(H1)` is used only at the root `n_0`; `(M1)-(M4)` are used only to supply the per-level block bounds; Theorem 101 is a forward induction from `BP(n_0)` and the split inequalities. The recurrence `U_j` depends only on `(K_0,K_1,n_0,a,p)` and not on the measure, torus, tuning, or on `BP` output. Scaling/start-level absorption at `n_0^p<=K_1` is a finite prefix step before the same forward chain and never uses a downstream conclusion. Thus the chain is non-circular in the exact scope stated.

---

## 5. What remains OPEN and scope boundaries

- **Actual 4D SU(2) Wilson inputs remain `OPEN`:** all-`f` `(M1)` `beta_0<=1+K_0/n`, `(M2)` `kappa<=K_1/n` (or `K_1/n^2`), `(M3)` uniform margin `alpha<=1+a` (or no-margin `alpha<=1-c/n` with `c<1`), `(M4)` uniformity of `K_0,K_1,a` (and the same split bounds) on every intermediate non-Wilson tower law and along tuning; `(H1)` all-tori coarsest BP; Def. 44 diagonal-limit existence, nontriviality, and AC/Z regularity. The known substitutes are only trial/top-step/non-Wilson statements, not all-`f` level-uniform bounds (SDPI_GRAM_CLOSE §4; earlier report §7; earlier report §4). No actual-Wilson SDPI/Gram estimate, mass-gap theorem, or Clay claim is proved or refuted here.
- **Sharpness class:** the theorem maximizes the Theorem 101 guaranteed rate over all choices of split constants allowed by the level-uniform `(M1)-(M3)` bounds and the sharp scalar block frontier. A measure-specific proof using structure beyond `(alpha,beta_0,kappa)` could of course state a better bound; conversely, scalar blocks show no larger universal constant is possible inside this class at each level. For `K_1=0` the degenerate limit is recorded in Remark 2; for `n_0^p<=K_1`, finite prefix absorption/shift of `n_0` is required.
- **Cor. 102 vs Theorem 101:** Cor. 102's single-`Gamma` constant is `PROVED` sharp only inside its own formula (level-uniform `C_A`), and the scale-resolved constant `1/U` is the sharp constant of the forward propagation chain. The literal Cor. 102 infinite-set `(H1)` packaging and the repaired `m_*^{imp}` side conditions are unchanged and remain as labeled in the seeds.

---

## 6. Files, reproducibility, labels

- `the working archive report/CLAIM.md` - lane claim written before deep work.
- `the working archive report/REPORT.md` - this report.
- `the working archive report/checks.py` -> `checks.py` output captured in `the working archive report/checks.log` (50 PASS / 0 FAIL); pure Python 3 stdlib, deterministic, reads no files. Sections: `S1` exact recurrence polynomial identity; `S2` exact telescoping Theorem 101 identity; `S3` derivative sign/monotonicity samples; `S4` benchmark exact rational bracket + exact constant-`C_A` separation (`prod_8 B_j(u_hi) > 500/111`, constant rate `<111/1000`); `S5` `n^{-2}` benchmark exact bracket and `U_1=3`; `S6` table-row exact brackets + scale invariance; `S7` consumer gap arithmetic; `S8` hierarchy. Run: `python3 the working archive report/checks.py > the working archive report/checks.log 2>&1`.
- `explore.py`, `explore2.py`, `explore3.py`, `explore4.py` - exploratory Decimal scripts retained for reproducibility only; no certified claim relies on them.
- **Labels:** `PROVED` - Theorem 1 (quadratic recurrence, root/telescoping properties, finite-horizon and uniform optimality), all exact `Fraction` identities and rational bracket inequalities in `checks.py`; conditional on quoted v7 Theorem 101 and the named split/BP hypotheses. `NUMERICAL` - uncertified decimal values in tables and gap constants (with certified rational brackets where stated). `ERRATUM` - scope sharpening of the seed singular "exact sharp rate" wording; inherited errata carried by citation. `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, diagonal-limit/regularity, mass gap, and any measure-specific improvement.
- **Public submission:** `python3 the release process/submit_public.py --wave report --slot earlier report --title "Level-dependent split constants and exact Theorem 101 propagation" --summary "Exact recurrence for the level-dependent Theorem 101 optimum, with certified benchmark improvement over Cor. 102 and constant-margin rates" --theme principal --src the working archive report/REPORT.md --dest research/LEVEL_DEPENDENT_THEOREM101_SPLIT_OPTIMUM.md` (integrator owns review/commit/push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
