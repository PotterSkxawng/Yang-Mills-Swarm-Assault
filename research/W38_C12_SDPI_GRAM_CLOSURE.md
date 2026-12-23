# report C12 - SDPI Gram, cross-leakage, sharp optimized margins, and full Cor. 102 propagation

**Campaign C12 final report.** Labels used: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Status summary.** The analytic SDPI-chain algebra is closed into a single sharp theorem chain: (i) the general-Hilbert-block cross/leakage inequality `δ² ≤ αβκ`; (ii) the sharp worst-case Gram closure `C_B*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`; (iii) the exact dyadic-product optimizer for the sharp closure, including the exact boundary threshold `Σ x_l/(1+x_l)=1/2` (`K_1^{**}=0.5941737946…` at `n_0=2,a=0,K_0=0`, larger than the leading-surrogate threshold `1/2`); (iv) the sharp `n^{-2}` leakage branch with exact-product optimizer and boundary threshold `2.0834488640…`; (v) the exact tower-summability criteria (`pq>1` for polynomial towers; log correction at criticality); and (vi) full Cor. 102 propagation with certified constants. **Actual 4D SU(2) Wilson remains `OPEN`**: the measure-side inputs `(M1)-(M4)`, `(H1)`, and the separate diagonal-limit/regularity package are still unproved for Wilson and its intermediate non-Wilson tower laws. No actual-Wilson mass-gap or existence claim is made.

All certified computations are in `checks.py` (pure Python 3 stdlib, deterministic; `Fraction` interval arithmetic for every bracket below). Numerical decimals are labelled `NUMERICAL`; every inequality labelled "certified" is an exact `Fraction` comparison.

---

## 0. Verdict table

| Result | Label | Exact content |
|---|---|---|
| Sharp cross/leakage inequality in arbitrary Hilbert blocks | `PROVED` | `δ² = ||T_A T^{-1}T_B^{1/2}||² ≤ α β κ`, with `α=||(T^{-1})_{vv}||`, `β=||S^{-1/2}B_cS^{-1/2}||`, `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||<1`. Removes the `1/(1-κ)` loss of the older Lemma 2 for arbitrary blocks. |
| Exact scalar-block equality vs general inequality | `PROVED` / `COUNTEREXAMPLE` | For every scalar `2×2` block `β=β_0/(1-κ)` and `δ²=αβκ` are exact identities. For general blocks only inequalities hold: explicit rational `4×4` block with `β=2`, `β_0=2`, `κ=1/4`, `β_0/(1-κ)=8/3`. |
| Sharp Gram closure (improved general-block `C_B*`) | `PROVED` | Under `α≤u-m`, `β_0≤1+K_0/n`, `κ≤K_1/n`, `n>K_1`, `r=u/m>1`: `C_B*(n)=(1+K_0/n)(1+rK_1/(n-K_1))` suffices; sharp for arbitrary blocks (scalar extremizer attains equality). No `β≤2` or `K_0+2K_1≤n` condition is needed. |
| Exact-product optimizer for `C_B*` | `PROVED` | For `n_l=2^l n_0`, `x_l=K_1/n_l`, `s=(1+a)/m`, `Γ_∞(m)=∏_l(1+K_0/n_l)(1+s x_l)/(1-x_l)`. Unique interior stationary point of `log Φ(m)=-log(max(2,u_0+m))-log Γ_∞(m)` solves `Σ_l s x_l/(1+s x_l)=1/(1+s)`; boundary `m=1-a` is optimal iff `Σ_l (u_0/m_b)x_l/(1+(u_0/m_b)x_l)≤m_b/2`, `m_b=1-a`. `K_0` factors out exactly. |
| Certified benchmark and thresholds | `PROVED` + `NUMERICAL` | At `(K_0,K_1,n_0,a)=(0,1,2,0)`: `m*=1.4000636…`, `u*=2.4000636…`, `log Γ_∞=1.885232…`, `Φ_max=0.0632457…`; certified rational lower bound `Φ_max>0.06324` at `m=7/5`, root bracketed `7/5<m*<14001/10000`. Exact boundary threshold at `(n_0=2,a=0,K_0=0)`: `K_1^{**}=0.5941737945…` (`0.5941<K_1^{**}<0.5942`). |
| Sharp `n^{-2}` leakage branch | `PROVED` | Under `κ≤K_1/n²`, `n²>K_1`: `C_B*(n)=(1+K_0/n)(1+rK_1/(n²-K_1))` suffices; same exact-product theorem with `x_l=K_1/n_l²`. At `(K_0,K_1,n_0,a)=(0,1,2,0)`: boundary `m*=1`, `u*=2`, `log Γ_∞=0.677658…`, `Φ_max=0.2539024…` (certified `>0.2538`); boundary threshold `K_1^{**}=2.08344886…` (certified `2.0834<K_1^{**}<2.0835`), versus `0.375` for the lossy old closure. |
| Tower summability frontier | `PROVED` | `Γ_k=∏_{j≤k}(1+x_j)` bounded iff `Σx_j<∞`. Dyadic: `Σ K_j/n_{j-1}^{p_j}<∞`. Polynomial `n_j=n_0(j+1)^q`: bounded iff `pq>1`; critical `pq=1` extremal products grow as `k^{K/n_0^p}/Γ(1+K/n_0^p)`. Polynomial-log: bounded iff `pq>1` or (`pq=1` and `ps>1`). |
| Full Cor. 102 propagation | `PROVED-CONDITIONAL` | Under `(H1)` + level-uniform `(M1)-(M4)` on every dyadic rung: `BP(n_k,ϖ)` with `ϖ=min(1/2,1/u*)/Γ_∞(m*)`, `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`. At benchmark certified `ϖ>0.06324`, so at `ℓ=2`: `m_*^{imp}>2.67×10^{-4}`, `m_*>1.09×10^{-4}` (equivalently `m_*^{imp}ℓ>5.34×10^{-4}`, `m_*ℓ>2.19×10^{-4}`). |
| Actual Wilson `(M1)-(M4)`, `(H1)` all-tori, limit/regularity | `OPEN` | Unchanged; only `O(β_W²/n²)` trial lower bounds and scale-independent top-step `O(β_W)` estimates exist. |

---

## 1. Exact block algebra and sharp cross-leakage bound

Let `H=H_c⊕H_v` and let `T=[[A,C],[C*,D]]` be a positive bounded operator with `A,D>0`, Schur complements `S=A-CD^{-1}C^*>0` and `D_A=D-C^*A^{-1}C>0`. Let `T_A=diag(0,I_{H_v})`, `T_B=diag(B_c,0)` with `B_c≥0`, and set
\[
\alpha:=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta:=\|T^{-1/2}T_BT^{-1/2}\|,\quad
\beta_0:=\|A^{-1/2}B_cA^{-1/2}\|,
\]
\[
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\qquad
\delta^2:=\|T_AT^{-1}T_B^{1/2}\|^2.
\]

**Lemma 1 (block identities; `PROVED`).** `α=λ_max(D_A^{-1})=||D_A^{-1}||`, `β=||B_c^{1/2}S^{-1}B_c^{1/2}||`, and `δ²=||D^{-1}C^*S^{-1}B_c^{1/2}||²`. Moreover `β_0/(1-\kappa)` is an upper bound for `β`, not generally an equality.

*Proof.* The standard block-inversion formulas give `T^{-1}_{vv}=D_A^{-1}` and the lower-left block `-D^{-1}C^*S^{-1}`; multiplying `T_A T^{-1}` by `T_B^{1/2}` yields the formula for `δ²`. Since `S=A-CD^{-1}C^*≥(1-\kappa)A` in operator order, `S^{-1}≤(1-\kappa)^{-1}A^{-1}`, and sandwiching by `B_c^{1/2}` gives `β≤β_0/(1-\kappa)`. ∎

**Theorem 1 (sharp cross/leakage bound; `PROVED`).** In the above setting, `0≤κ<1` and
\[
\boxed{\ \delta^2\le \alpha\,\beta\,\kappa\ } .
\]

*Proof.* Factor `D^{-1}C^*S^{-1}B_c^{1/2}=(D^{-1}C^*S^{-1/2})(S^{-1/2}B_c^{1/2})`:
\[
\delta^2\le \|D^{-1}C^*S^{-1/2}\|^2\,\|S^{-1/2}B_c^{1/2}\|^2
=\rho_2\,\beta,\qquad
\rho_2:=\lambda_{\max}\!\left(D^{-1}C^*S^{-1}CD^{-1}\right).
\]
Put `K_A:=C^*A^{-1}C=D-D_A`, `M:=D^{-1/2}K_AD^{-1/2}`. Woodbury gives `C^*S^{-1}C=K_A+K_AD_A^{-1}K_A`; hence, with `0≤M≤\kappa I`,
\[
D^{-1}C^*S^{-1}CD^{-1}
=D^{-1/2}\big(M+M(I-M)^{-1}M\big)D^{-1/2}
=D^{-1/2}M(I-M)^{-1}D^{-1/2}.
\]
Since `M` commutes with `(I-M)^{-1}` and `M≤\kappa I`,
\[
D^{-1/2}M(I-M)^{-1}D^{-1/2}
\le \kappa\,D^{-1/2}(I-M)^{-1}D^{-1/2}
=\kappa\,D^{-1/2}\big(D^{1/2}(I-M)D^{1/2}\big)^{-1}D^{-1/2}
=\kappa D_A^{-1}.
\]
Taking norms gives `ρ_2≤κ α`, hence `δ²≤αβκ`. ∎

**Sharpness and a correction (`PROVED` / `COUNTEREXAMPLE`).** For scalar `2×2` blocks `(A,C,D,B_c)` all four quantities are scalars and direct algebra gives `β=β_0/(1-\kappa)` and `δ²=αβκ`. For general blocks equality in `β=β_0/(1-\kappa)` fails: take `A=D=I_2`, `C=\mathrm{diag}(1/2,0)`, `B_c=\mathrm{diag}(1,2)`. Then `α=4/3`, `β_0=2`, `κ=1/4`, `S=\mathrm{diag}(3/4,1)`, `β=max(4/3,2)=2`, while `β_0/(1-\kappa)=8/3>β`. Thus the prior wording "`β=β_0/(1-\kappa)` exact Schur identity" must be read as the inequality `β≤β_0/(1-\kappa)`; the closure proof is unaffected. The scalar rational extremizer `(A,C^2,D,B_c)=(9/100,1/100,10/9,99/1000)` gives `α=1`, `β_0=11/10`, `κ=1/10`, `β=11/9`, `δ²=11/90`, `S=1`; at `u=3,m=2` the sharp Gram bound is `β+δ²/(u-α)=77/60`, attained exactly.

---

## 2. Sharp general-block Gram closure

Let `α≤u_0:=1+a` (`a≥0`), choose `u=C_A^0=u_0+m` with `m>0`, `r:=u/m>1`, and assume at a dyadic step with coarse side `n`:
\[
\beta_0\le 1+\frac{K_0}{n},\qquad \kappa\le \frac{K_1}{n},\qquad n>K_1.
\tag{2.1}
\]

**Theorem 2 (sharp worst-case Gram closure; `PROVED`).** Under (2.1), the Gram/SDPI split inequality `S(2n,n;u,C_B)` holds with
\[
\boxed{\ C_B=C_B^*(n):=\Big(1+\frac{K_0}{n}\Big)\Big(1+\frac{rK_1}{n-K_1}\Big).\ }
\tag{2.2}
\]
No auxiliary `β≤2`, `n≥4`, or `n≥K_0+2K_1` condition is required.

*Proof.* The Gram criterion is `C_B≥β+δ²/(u-α)`. From Theorem 1 and `α≤u-m`,
\[
\beta+\frac{\delta^2}{u-\alpha}
\le \beta\Big(1+\frac{\alpha\kappa}{u-\alpha}\Big)
\le \beta\big(1+(r-1)\kappa\big)
\le \beta_0\frac{1+(r-1)\kappa}{1-\kappa}
\le \Big(1+\frac{K_0}{n}\Big)\Big(1+\frac{r\kappa}{1-\kappa}\Big)
\le C_B^*(n).
\]
Every step uses `θ/(1-θ)` increasing in `θ` and `κ≤K_1/n<1`; note `(1+(r-1)\kappa)/(1-\kappa)=1+r\kappa/(1-\kappa)`. ∎

**Theorem 3 (universal sharpness for the triple `(u_0,K_0/n,K_1/n)`; `PROVED`).** Fix admissible `0≤u_0=u-m`, `0≤K_0/n`, `0≤K_1/n<1`, and set `β_0=1+K_0/n`, `κ=K_1/n`, `α=u_0`. Then there exists a scalar `2×2` block with these exact invariants, for which the Gram frontier equals `C_B^*(n)` exactly; hence no universal closure using only the hypotheses `α≤u_0`, `β_0≤1+K_0/n`, `κ≤K_1/n` can improve (2.2). In particular the report extremizer realizes equality at `(u_0,\beta_0,\kappa)=(1,11/10,1/10)` with `C_B^*=77/60`.

*Proof.* Given any `α>0`, `β_0≥0`, `0<κ<1`, take `A=1`, `B_c=\beta_0`, `D=1/[\alpha(1-\kappa)]`, `C^2=\kappa/[\alpha(1-\kappa)]` (positive). Then `A D-C^2=1/\alpha?` check: `AD-C² = 1/[\alpha(1-\kappa)] - \kappa/[\alpha(1-\kappa)] =1/\alpha`, so `D_A=D-C²/A=(1-\kappa)/[\alpha(1-\kappa)]=1/\alpha`, `α=1/D_A`, `κ=C²/(AD)`, `β_0=B_c/A`. Scalar exact identities give `β=β_0/(1-\kappa)`, `δ²=αβκ`; the minimal `C_B` is `β+δ²/(u-\alpha)=β_0/(1-\kappa)(1+\alpha\kappa/(u-\alpha))`, which at `α=u_0`, `β_0=1+K_0/n`, `κ=K_1/n` equals `(1+K_0/n)(1+(r-1)\kappa)/(1-\kappa)=C_B^*(n)`. ∎

---

## 3. Exact dyadic product and exact margin optimizer

Along a dyadic tower let `n_l=2^l n_0` (`l=0,1,...`) be the coarse sides at successive splits, `x_l=K_1/n_l`, and `u_0=1+a`, `u=u_0+m`, `s=u_0/m=r-1`. The closure (2.2) gives
\[
C_B^*(n_l)=\Big(1+\frac{K_0}{n_l}\Big)\frac{1+s x_l}{1-x_l},
\tag{3.1}
\]
provided `n_0>K_1` (otherwise start at the first `l` with `n_l>K_1` and absorb finitely many prefix levels). Hence the exact infinite product is
\[
\Gamma_\infty(m)=\prod_{l\ge0}C_B^*(n_l)
=G_0(K_0,n_0)\prod_{l\ge0}\frac{1+s x_l}{1-x_l},
\qquad
G_0(K_0,n_0):=\prod_{l\ge0}\Big(1+\frac{K_0}{n_l}\Big).
\tag{3.2}
\]
**Proposition 4 (`PROVED`, exact `K_0` factorization).** `G_0` is independent of `a` and `m`; at fixed `(K_0,K_1,n_0,a)`, the optimizer in `m` is independent of `K_0`, and `Φ_max(K_0)=Φ_max(0)/G_0(K_0,n_0)`. This sharpens the exponential surrogate factor `e^{-2K_0/n_0}` (at `K_0=1,n_0=2`, `G_0=2.3842310… < e=2.7182818…`).

For `u≤2` (only possible when `a<1`, `m≤1-a`), `Φ(m)=½e^{-\log\Gamma_\infty(m)}` is strictly increasing in `m` for `K_1>0`. For `u≥2`, differentiating `log Φ(m)=-\log(u_0+m)-\log\Gamma_\infty(m)` using `s=u_0/m`, `ds/dm=-u_0/m^2=-s/m` gives
\[
\frac{d}{dm}\log\Phi(m)
=-\frac{1}{u_0+m}+\frac{1}{m}\sum_{l\ge0}\frac{s x_l}{1+s x_l}
=\frac{1}{m}\Big(T_s(m)-\frac{m}{u_0+m}\Big),
\tag{3.3}
\]
where `T_s(m):=Σ_l s x_l/(1+s x_l)`. Since `s` strictly decreases in `m`, each term `s x_l/(1+s x_l)` strictly decreases in `m` (strictly for infinitely many `l`), while `m/(u_0+m)` strictly increases; hence the bracket is strictly decreasing, tending to `+∞` as `m↓0` and `-1` as `m→∞`.

**Theorem 5 (exact-product optimizer; `PROVED` algebra).**
1. *(Interior)* If `a≥1`, or `a<1` and `T_s(m_b)>m_b/2` with `m_b:=1-a`, the unique maximizer is the unique root `m^*` of
   \[
   \boxed{\ \sum_{l\ge0}\frac{s x_l}{1+s x_l}=\frac{1}{1+s},\qquad s=\frac{1+a}{m},\quad x_l=\frac{K_1}{2^l n_0}.\ }
   \tag{3.4}
   \]
   In terms of `s`, (3.4) reads `Σ_l s x_l/(1+s x_l)=1/(1+s)`, so `s^*` depends only on `(K_1/n_0)` (for `p=1`) and not on `a` or `K_0`; then `m^*=u_0/s^*`, `u^*=u_0(1+1/s^*)`, and `Φ_max=u_0^{-1}(1+1/s^*)^{-1}\exp(-\log\Gamma_\infty(m^*))`.
2. *(Boundary)* If `a<1` and `T_s(1-a)≤(1-a)/2`, equivalently
   \[
   \boxed{\ \sum_{l\ge0}\frac{(1+a)x_l}{(1-a)+(1+a)x_l}\le\frac{1-a}{2}\quad\Longleftrightarrow\quad
   \sum_{l\ge0}\frac{b_l}{(1-a)+b_l}\le\frac{1-a}{2},\ b_l:=\frac{(1+a)K_1}{2^l n_0},\ }
   \tag{3.5}
   \]
   then `m^*=1-a`, `u^*=2`, `Φ_max=½/G_0 · exp(-Σ_l log[(1+b_l/(1-a))/(1-x_l)])`. The boundary threshold `K_1^{**}(a,n_0)` is the unique solution of equality in (3.5) (LHS strictly increasing in `K_1`).
3. *(Edge `K_1=0`)* `Γ_\infty=G_0(K_0,n_0)`, `Φ=min(½,1/u)/G_0`; for `a<1` the boundary `m=1-a` attains it, for `a≥1` it is the supremum as `m↓0` (not attained at `m>0`).

*Proof.* Combine the monotonicity of the bracket in (3.3), the endpoint limits `+∞,-1`, and the fact that `Φ` increases on `(0,1-a]` for `a<1`; continuity at `m=1-a` makes the boundary/interior criterion exact. ∎

**Corollary 6 (exact closed form at `a=0` boundary; `PROVED`).** At `a=0`, `s=1/m`, so (3.5) becomes `Σ_l x_l/(1+x_l)≤1/2`; the exact boundary threshold is the unique `K_1` solving
\[
\sum_{l\ge0}\frac{K_1}{n_0 2^l+K_1}=\frac12.
\tag{3.6}
\]
At `n_0=2` this gives `K_1^{**}=0.5941737945…` (certified bracket `0.5941<K_1^{**}<0.5942`), strictly above the leading-surrogate threshold `K_1^*=n_0/4=0.5`. At `n_0=4`, exact linear scaling gives `2K_1^{**}=1.1883475891…`. For `a>0` the boundary threshold is smaller; certified computations give `0.2558078…` at `(n_0=2,a=0.25)` and `0.0907097…` at `(n_0=2,a=0.5)`.

### 3.1 Certified/numerical optimizer table (`K_0=0` unless noted; `p=1`)

The algebra in Theorem 5 is `PROVED`; table decimals are `NUMERICAL` outputs of the exact equations. The bracket/inequality assertions are exact rational checks in `checks.py`.

| `K_0` | `K_1` | `n_0` | `a` | `m^*` | `u^*` | `log Γ_∞` | `Φ_max` | regime |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0 | 0.125 | 2 | 0 | 1.000000 | 2.000000 | 0.250186 | 0.389328 | boundary; certified `0.3893<Φ<0.3894` |
| 0 | 0.25 | 2 | 0 | 1.000000 | 2.000000 | 0.501501 | 0.302811 | boundary |
| 0 | 0.5 | 2 | 0 | 1.000000 | 2.000000 | 1.012326 | 0.181686 | boundary |
| 0 | `0.5941737946` | 2 | 0 | 1.000000 | 2.000000 | 1.208978 | 0.149251 | exact boundary threshold (certified bracket) |
| 0 | 1 | 2 | 0 | 1.400064 | 2.400064 | 1.885232 | **0.0632457** | interior; certified `Φ(7/5)>0.06324` |
| 1 | 1 | 2 | 0 | 1.400064 | 2.400064 | 2.754109 | 0.0265267 | interior; exact factorization `Φ(1)=Φ(0)/G_0(1,2)` |
| 0 | 1 | 2 | 0.5 | 2.100095 | 3.600095 | 1.885232 | 0.0421638 | interior; `s^*` independent of `a` |
| 0 | 1 | 2 | 1 | 2.800127 | 4.800127 | 1.885232 | 0.0316229 | interior |
| 0 | 1 | 4 | 0 | 1.000000 | 2.000000 | 1.012326 | 0.181686 | boundary (`n_0` scales threshold to `1.1883`) |
| 0 | 2 | 4 | 0 | 1.400064 | 2.400064 | 1.885232 | 0.0632457 | interior; scales with `K_1/n_0` |
| 0 | 1.8 | 2 | 0 | 2.098095 | 3.098095 | 4.147855 | 0.00509935 | interior |

At the benchmark `(0,1,2,0)`, `m^*` is certified in `(7/5,14001/10000)` by exact sign evaluation of (3.3), and evaluating the elementary product bounds at rational `m=7/5` certifies `0.06324<Φ(7/5)<0.06325` (the true optimum is `0.0632457319…`). The hierarchy at this benchmark is:
leading exponential surrogate `0.0757393` (not a finite-product bound) → exact sharp product `0.0632457` (this report; certified lower `0.06324`) → robust-`B` exact product `0.048255` → lean exact product `0.0046610` → old surrogate `1.8574×10^{-4}`. The sharp product improves the old bound by `340.5×` and the robust closure by `1.31×`.

---

## 4. Sharp `n^{-2}` leakage branch

If the leakage bound is strengthened to `κ≤K_1/n²`, the same proof gives a sharp closure adapted to the direct `M2` target scale `n'^{-2}=1/(4n²)`.

**Theorem 7 (`PROVED`).** Assume `α≤u_0=1+a`, `β_0≤1+K_0/n`, `κ≤K_1/n²<1`, `r=u/m=1+u_0/m`. Then `S(2n,n;u,C_B)` holds with
\[
\boxed{\ C_B^{**}(n):=\Big(1+\frac{K_0}{n}\Big)\Big(1+\frac{rK_1}{n^2-K_1}\Big),\qquad n^2>K_1.\ }
\tag{4.1}
\]
The proof is identical to Theorem 2 using `(1+(r-1)κ)/(1-κ)=1+rκ/(1-κ)` and `κ≤K_1/n²`. The exact dyadic product and optimizer are Theorem 5 with `x_l=K_1/(2^l n_0)^2=K_1/4^l n_0^2` (so `r=1/4` in the tail sums).

**Corollary 8 (threshold and benchmark; `PROVED` + certified computation).**
- Leading-exponent surrogate boundary threshold: `K_1^*=3n_0^2(1-a)^2/[8(1+a)]` (at `a=0,n_0=2`: `3/2`), `4×` the lossy old closure threshold `3/8`.
- Exact boundary threshold solves `Σ_l (u_0/(1-a))x_l/(1+(u_0/(1-a))x_l)=(1-a)/2`; at `(a=0,n_0=2)`: `K_1^{**}=2.0834488640…` (certified `2.0834<K_1^{**}<2.0835`), and scales as `n_0²` (`n_0=4`: `8.3337954…`).
- At `(K_0,K_1,n_0,a)=(0,1,2,0)`: `K_1<K_1^{**}`, so boundary `m^*=1`, `u^*=2`; `log Γ_∞=0.67765802…`, `Φ_max=0.2539024…` (certified `0.2538<Φ<0.2540`), a `10.96×` improvement over the old `n^{-2}` closure value `0.02316`. At `K_1=2.5` (interior) `m*=1.115642…`, `u*=2.115642…`, `Φ=0.0761577…` (root certified in `(1.115,1.116)`).

---

## 5. Tower summability and sharpness

Let `C_{B,j}≥1`, `x_j=C_{B,j}-1`, `Γ_k=∏_{j=1}^k(1+x_j)`.

**Theorem 9 (`PROVED`).**
1. *Exact criterion:* `sup_k Γ_k<∞ ⇔ Σ_j x_j<∞`, with `exp(Σx_j-½Σx_j²)≤Γ_k≤exp(Σx_j)`.
2. *Dyadic tower* `n_j=2^j n_0`: if `C_{B,j}≤1+K_j n_{j-1}^{-p_j}` with `p_j≥p>0`, `K_j≤K`, then `Γ_k≤∏_{m=0}^{k-1}(1+K n_0^{-p}2^{-pm})≤exp(K n_0^{-p}/(1-2^{-p}))`; for `p=1` this is `exp(2K/n_0)`. More generally bounded iff `Σ_j K_j n_{j-1}^{-p_j}<∞`.
3. *Polynomial tower* `n_j=n_0(j+1)^q`, `C_{B,j}≤1+K n_{j-1}^{-p}=1+(K/n_0^p)j^{-pq}`: `Γ_k` is uniformly bounded **iff `pq>1`**; at `pq=1`, with saturation `C_{B,j}=1+c/j`, `Γ_k=∏_{j≤k}(j+c)/j∼k^c/Γ(1+c)` (exact `c=1: Γ_k=k+1`, `c=2: Γ_k=(k+1)(k+2)/2`); at `pq<1`, `log Γ_k∼(c k^{1-pq})/(1-pq)` (stretched exponential, not power of `k`).
4. *Polynomial-log tower* `n_j=n_0(j+1)^q(\log(j+2))^s`: bounded iff `pq>1` or (`pq=1` and `ps>1`); at `pq=ps=1` growth is `log log k`.
5. *Sharpness:* the divergence statements at `pq≤1` are attained by the explicit extremal sequences `C_{B,j}=1+K/n_{j-1}^p`; for a general sequence satisfying only the upper bound, `Γ_k` may remain bounded (e.g. `C_{B,j}=1`), so "iff" is a worst-case upper-bound statement. The polynomial/polylog towers are abstract summability statements; literal Cor. 102 is dyadic side-2.

*Proof.* `x-½x²≤log(1+x)≤x` reduces products to sums; comparison with the integral test/Cauchy condensation gives `Σj^{-pq}` convergence iff `pq>1`; Euler-Maclaurin gives the critical/subcritical asymptotics; the log factor is handled by the integral test. ∎

**General-`σ` tower remark (`PROVED` algebra).** For an increasing tower with `σ:=n_0Σ_{j≥1}1/n_{j-1}<∞`, the closed-form leading-surrogate optimizer (with `C_{B,j}≤1+K(m)/n_{j-1}` using the sharp `K(m)=K_0+rK_1`) has `c_σ=2σ(1+a)K_1/n_0`, `K_1^*=n_0(1-a)^2/[4(1+a)σ]`, `m^*=(c_σ+√(c_σ²+4c_σ(1+a)))/2`, and `Φ_max=min(½,1/u^*)exp[-σ(K_0+rK_1)/n_0]`. The exact-product version uses the same one-variable equation (3.4) with `Σ_l` over the tower and `x_l=K_1/n_{l-1}`. For polynomial `q>1`, `σ=ζ(q)<2` gives a larger margin than dyadic (e.g. `q=2` `σ=ζ(2)`); applying it as a consumer still requires a generalized variable-side block-spin bootstrap (`OPEN`).

---

## 6. Full Cor. 102 propagation with exact constants

**Theorem 10 (`PROVED-CONDITIONAL`).** Assume along a dyadic tower `n_j=2^j n_0` (`j=0,...,k`):
- *(H1)* `BP(n_0,1/2)` on the coarsest block-variable law (supplied for legal diagonal SU(2) tori by the quoted Cor. 166 restricted range);
- *(M1)-(M3)* level-uniform Gram inputs at every split `j=1,...,k`: `α_j≤u_0=1+a`, `β_{0,j}≤1+K_0/n_{j-1}`, `κ_j≤K_1/n_{j-1}`, with `n_0>K_1`, and `a,K_0,K_1` independent of level, torus and tuning; for the `n^{-2}` branch replace `κ_j≤K_1/n_{j-1}` by `κ_j≤K_1/n_{j-1}²`;
- *(M4)* the same bounds uniformly on all intermediate non-Wilson laws `μ^{(j)}`, and the separate repaired-Theorem A′/B2 side conditions (diagonal-limit existence, nontriviality, uniform `Z`/AC regularity).

Choose `u=u^*`, `m=m^*` from Theorem 5 (or Theorem 7/Cor. 8 for the `n^{-2}` branch), and `C_{A,j}=u^*`, `C_{B,j}=C_B^*(n_{j-1})`. Then `S(n_j,n_{j-1};u^*,C_B^*(n_{j-1}))` holds at every step, `∏_{i=j}^k C_{B,i}≤Γ_∞(m^*)` for every suffix, and Cor. 102 gives
\[
BP(n_k,\varpi),\qquad
\varpi=\frac{\min(1/2,1/u^*)}{\Gamma_\infty(m^*)}=\Phi_{\max},
\tag{6.1}
\]
with continuum gap constants
\[
m_*=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}\,m_*,\qquad
\ell=n_0a_0.
\tag{6.2}
\]
The constant `Γ_∞` is sharp for the per-step bound class `C_{B,j}≤C_B^*(n_{j-1})`; suffix products are smaller than the full product since all factors are `≥1`.

**Certified benchmark (`a_0=1`, `ℓ=n_0=2`).** At `(K_0,K_1,n_0,a)=(0,1,2,0)`, `ϖ>0.06324` is certified, so
\[
m_*^{imp}>2.67\times10^{-4},\qquad m_*>1.09\times10^{-4},
\]
equivalently `m_*^{imp}ℓ>5.34×10^{-4}` and `m_*ℓ>2.19×10^{-4}`, with `m_*^{imp}/m_*=625/256=2.44140625`. The literal official Cor. 102 constant cannot exceed `8/(625e²)=1.73229×10^{-3}` per `ℓ` even at ideal `ϖ=½,Γ=1`, which lies `1.519×` below the Smith direct-chain reference `log(3425/3416)=2.6312×10^{-3}` (different object; scale comparison only). The repaired constant `1/(16e²)=4.22923×10^{-3}` can exceed it in principle only for `ϖ≥0.31107`, which the `K_1=1` benchmark does not reach. For `K_1` small the exact product crosses this threshold: at `K_1=0` `ϖ=½`; at `K_1=1/8` `ϖ=0.3893`.

**Start-level bookkeeping.** Theorem 2 requires only `n_{j-1}>K_1`; at `(K_1,n_0)=(1,2)` the very first split `n=2>1` is valid, so no prefix absorption is needed (unlike the older Prop. 3 threshold `n≥max(4,K_0+2K_1)`). If `n_0≤K_1`, start at `j_start=min{j:2^j n_0>K_1}` and absorb earlier finite levels into `Γ_pre` or restart at `n_0'=2^{j_start}n_0` (cost `2^{j_start}` in `ℓ`). For `n_0=4,K_1=2` the same scaled optimum applies directly.

---

## 7. Consumer bridge: exact missing inputs and implications

The chain proved here is
`δ²≤αβκ` + `β≤β_0/(1-κ)` ⇒ `C_B*` ⇒ exact product `Γ_∞` ⇒ Cor. 102 `BP(n_k,ϖ)` ⇒ gap `m_*`/`m_*^{imp}`.
For actual 4D SU(2) Wilson the missing analytic inputs remain:
- **(M1) all-`f` `β_0≤1+K_0/n`** uniformly in level/torus/strong-coupling window; known only at `β_W=0` (`β_0=1`), trial `O(β_W²/n²)` single-loop/dense-cover lower bounds, and scale-independent top-step `O(β_W)` estimates.
- **(M2) all-`f` `κ≤K_1/n`** (or stronger `K_1/n²` for Theorem 7); known first-order/trial-vector scales `δ_trial²=7β_W²/(256n⁴)+β_W⁴/(256n²)+…` (lower bounds only), no operator-norm uniform upper bound; the v7 shell constant `R_{n'}=O(n'^4)` yields only `κ=O(β_W²)` independent of `n`.
- **(M3) fixed margin `α≤1+a`** (available in strong-coupling top-step scale-independent form `α≤1+O(β_W)`; needs `C_A^0=1+a` with `a` fixed) and all-`f` control; no-margin `C_A^0=1` needs unproved `α≤1-c/n`.
- **(M4) uniformity on intermediate non-Wilson tower laws** and along tuning `β_k→∞`; not implied by top-step Wilson estimates.
- **(H1)** all-tori coarsest `BP(n_0,1/2)`; Cor. 166 supplies only a restricted diagonal family. Repaired Theorem A′/B2 additionally needs diagonal-limit existence, nontriviality and uniform regularity.

These are exactly the Wall-II/consumer holes; none is closed by the algebra above. The sharp constants quantify what actual Wilson would have to satisfy: at `n_0=2,a=0,K_0=0`, the exact boundary threshold is `K_1^{**}=0.59417…` (with `ϖ≈0.1493` there), target `ϖ≥0.1` requires `K_1` below the threshold, and benchmark `K_1=1` yields `ϖ=0.0632457…`; a target `K_1` budget is only meaningful after `(M1)-(M4)` are proved. The next-wave target is `(M1)/(M2)` all-`f` operator bounds on every rung, or an explicit Wilson/Gibbs counterexample; `(H1)` all-tori and the A′ side conditions are independent blockers.

---

## 8. Files, reproducibility, credit

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - pure Python 3 stdlib; `Fraction` exact block algebra, rational log/exp interval enclosures, certified brackets, tower product identities and Cor. 102 arithmetic. Run `python3 checks.py`; expected `PASS>0 FAIL=0`.
- External context/credit (not mathematical inputs): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit/mass gap); Alpöge-Sussman (cite only; no licence; no files copied); KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law, no weak-coupling `K_0,K_1` input); Yi Yu Zenodo 25530047 (no licence; cite only; rational-certificate style only). Internal prior-wave algebra: SDPI Gram closure/Lemma 2 and R9 sharp `δ²≤αβκ`, `C_B*`, leading optimizer, robust/lean exact products (credited through the campaign ledger; no files copied). No unlicensed material is reproduced.
- Labels: all block/Gram/product/optimizer/tower/summability theorems above are `PROVED` algebra/analysis under displayed hypotheses; all Cor. 102/Wilson propagation is `PROVED-CONDITIONAL` on named inputs; table decimals are `NUMERICAL` from exact equations with certified rational brackets; `(M1)-(M4)`, `(H1)`, actual Wilson and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
