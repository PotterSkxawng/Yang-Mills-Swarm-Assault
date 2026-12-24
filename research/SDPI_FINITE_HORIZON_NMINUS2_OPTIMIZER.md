# Finite-horizon exact optimizer and sharpened consumer constants for the `n^{-2}` SDPI branch

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: finite-horizon `n^{-2}` Corollary of the finite-level optimizer theorem: exact objective `Phi_k^{(2)}(m)=min(1/2,1/(u_0+m))/Gamma_k^{(2)}(m)`, strictly decreasing `q_k^{(2)}`, unique root, exact boundary criterion `q_k^{(2)}(m_b)<=1`, finite-level thresholds `K_1^{(k,2)} downarrow K_1^{**}`; exact closed forms `K_1^{(1,2)}=n_0^2`, `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6`, `n_0^2` scaling; exact rational values `Phi_1=3/10`, `Phi_2=9/34` at the `(K_0,K_1,n_0,a)=(0,1,2,0)` benchmark and `Phi_1=63/130`, `Phi_2=3213/6682` at the `K_1=1/16,n_0=2` calibration. `NUMERICAL` with exact rational brackets: thresholds `K_1^{(k,2)}`, `k=1..10`; finite values `Phi_k` and ratios `k=1..10`; refined infinite constants. `PROVED-CONDITIONAL`: finite-scale Corollary 102 consumer rates and gap brackets under `(H1)` with `varpi_0=1/2` and `(M1)-(M3)`. `COUNTEREXAMPLE`: at `K_1=11/5,k=2` the finite-horizon optimizer is the boundary `m_2^*=1` while the infinite-horizon optimizer is interior `m_\infty\in(1.033,1.034)`, so using the infinite optimizer at finite scale is strictly suboptimal (exact rational gap `> 1.15e-4`). `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity/nontriviality. |
| Scope | Exact scalar-frontier finite-horizon product algebra, exact rational/interval certificates, and conditional Cor. 102 consumer constants. The `K_1=1/16` tables are conditional/model calibrations at the single-edge Hermite sector scale, not all-`f` Wilson operator bounds. No toy, scalar-block, or conditional result is presented as an actual-Wilson theorem. |
| Constants | Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `p=2`: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, decreasing to `Phi_inf=0.253902435535...`; finite thresholds `K_1^{(1,2)}=4`, `K_1^{(2,2)}=2.362669...`, `K_1^{(3,2)}\in(2.146730,2.146731)`, ..., `K_1^{(10,2)}\in(2.083452,2.083453)`, limit `K_1^{**}\in(2.08344886,2.08344887)`; ratio `K_1^{**}/K_1^{*,ex}\in(3.506,3.507)`. Calibration `K_1=1/16`: `n_0=2`, `Phi_1=63/130=0.484615...`, `Phi_2=3213/6682=0.480844...`, `Phi_inf=0.479593...`; `n_0=4`, `Phi_1=255/514=0.496109...`, `Phi_2=52173/105370=0.495141...`, `Phi_inf=0.494819...`. Conditional gaps at benchmark `k=1,ell=2`: `m_*^{Cor102}\in(5.19687460e-4,5.19687488e-4)`, `m_*^{imp}\in(1.26876821e-3,1.26876828e-3)`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`SUMMARY PASS=126 FAIL=0`). |
| One-line public summary | Exact finite-horizon optimizer, thresholds, and conditional consumer constants for the `n^{-2}` SDPI Gram branch, with a strict finite-vs-infinite optimizer separation; actual Wilson inputs remain open. |
| Opening exploited | The finite-horizon `p=1` optimizer theorem and certified table from the prior finite-level optimizer report, the sharp `n^{-2}` closure `C_B^{**}(n)=(1+K_0/n)(1+rK_1/(n^2-K_1))` and infinite `K_1^{**}` threshold from the sharp-chain reports, and the repaired Cor. 102 scope (`varpi_0=1/2`). |
| Ledger item moved | C07-L3 (and secondarily C07-L2): finite-horizon `n^{-2}` optimizer, threshold table, and finite-scale consumer constants are `PROVED` algebra / exact rational brackets / `PROVED-CONDITIONAL` consumer; the `K_1=1/16` calibration is sharpened at finite horizon; actual-Wilson instantiation stays `OPEN` at `(M1)-(M4)+(H1)`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** The prior finite-level optimizer report optimized the `p=1` product closure `C_B^*(n_j)=(1+K_0/n_j)(1+rK_1/(n_j-K_1))` at finite horizon `k`, obtaining `Phi_k^{(1)*}`, finite thresholds `K_1^{(k,1)} downarrow K_1^{*,ex}`, and sharp finite-scale consumer constants. The `n^{-2}` branch `C_B^{**}(n_j)=(1+K_0/n_j)(1+rK_1/(n_j^2-K_1))` was analyzed only for the infinite product (`Gamma_inf`, `K_1^{**}\in(2.0834,2.0835)`, `Phi_inf=0.2539024355...` at `K_1=1`, and the single-edge `K_1=1/16` infinite-product calibration `Phi\in(0.4795,0.4797)`). No finite-horizon `p=2` optimizer, threshold table, or finite-scale gap constants existed.

**Result.**
1. The finite-horizon `p=2` optimizer theorem (Section 1): same proof structure as the `p=1` template with `x_j=K_1/(n_0^2 4^j)`; unique interior root or exact boundary maximizer, exact threshold equation, monotone convergence `Phi_k^{(2)*} downarrow Phi_inf^{(2)*}`, `K_1^{(k,2)} downarrow K_1^{**}`.
2. Closed forms `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6` at `a=0`, exact `n_0^2` scaling, and `k=1` interior/boundary rate formulas (Section 2).
3. Certified rational table: thresholds `K_1^{(k,2)}` for `k=1..10`, benchmark `Phi_k` exact/decimals and gains `Phi_k/Phi_inf` for `k=1..10`, and finite `K_1=1/16` calibrations at `n_0=2,4` with gap brackets (Sections 3-4).
4. Counterexample: at `K_1=2.2,n_0=2,k=2` the finite optimizer is the boundary `m=1` (`q_2(1)=2684/2821<1`) whereas the infinite optimizer is interior `m_\infty\in(1.033,1.034)`; exact rational comparison gives `Phi_2(1)=621/5642 > Phi_2(1.032)`, so the infinite-horizon prescription loses at least `1.15e-4` in rate at horizon `2` (Section 5).
5. Finite-scale conditional consumer theorem and gap brackets for the `n^{-2}` branch, with explicit `varpi_0=1/2` scope; actual-Wilson leaves unchanged and `OPEN` (Section 6).

**Ledger change.** C07-L3 moves from "`n^{-2}` branch certified only at infinite horizon plus an infinite-product `K_1=1/16` calibration" to "`n^{-2}` branch closed in exact finite-horizon form with `k=1..10` certified thresholds/rates, exact `k=1` closed forms, sharpened finite-horizon `K_1=1/16` calibration, and a strict finite-vs-infinite optimizer counterexample"; C07-L2 gains the corresponding finite-level product optimizer for the `p=2` closure. Actual 4D SU(2) Wilson `(M1)-(M4)+(H1)` remains `OPEN`.

---

## 1. Finite-horizon `n^{-2}` optimizer theorem (`PROVED`)

Let `n_j=2^j n_0`, `u_0=1+a`, `a\ge 0`, `m>0`, `u=u_0+m`, `r=u/m`, `K_0\ge 0`, `K_1>0`, `n_0^2>K_1`, and put

`x_j := K_1/n_j^2 = K_1/(4^j n_0^2)`.

The `n^{-2}` closure gives `C_B^{**}(n_j;m)=(1+K_0/n_j)(1+rK_1/(n_j^2-K_1))=(1+K_0/n_j)(1+(u_0/m)x_j)/(1-x_j)`. The finite-horizon product and objective are

`Gamma_k^{(2)}(m)=prod_{j=0}^{k-1} C_B^{**}(n_j;m)=P_k(K_0/n_0) H_k^{(2)}(m)`,  `P_k(y)=prod_{j=0}^{k-1}(1+y/2^j)`,  `H_k^{(2)}(m)=prod_{j=0}^{k-1} (m+u_0 x_j)/(m(1-x_j))`,

`Phi_k^{(2)}(m)=min(1/2,1/(u_0+m))/Gamma_k^{(2)}(m)`.

Define

`q_k^{(2)}(m) := ((u_0+m)/m) sum_{j=0}^{k-1} u_0 x_j/(m+u_0 x_j)`.

**Theorem 1 (`PROVED`).** Fix `k\ge1`, `K_0\ge0`, `K_1>0`, `n_0^2>K_1`, `u_0=1+a`. Then:

1. `q_k^{(2)}` is strictly decreasing on `(0,\infty)`, with `q_k^{(2)}(0+)=+\infty` and `q_k^{(2)}(\infty)=0`; it has a unique root `m_k^{root}>0`.
2. For `u>2` (`m>m_b:=1-a` when `a<1`), `d/dm log Phi_k^{(2)}(m)=(q_k^{(2)}(m)-1)/(u_0+m)`. For `a<1` and `m\le m_b`, `Phi_k^{(2)}(m)=1/(2 Gamma_k^{(2)}(m))` is strictly increasing in `m` (every factor of `Gamma_k^{(2)}` strictly decreases in `m`). Hence:
   - if `a<1` and `q_k^{(2)}(m_b)\le1`, the unique maximizer is the boundary `m_k^*=m_b`, `u_k^*=2`;
   - otherwise (`a\ge1`, or `a<1` and `q_k^{(2)}(m_b)>1`), the unique maximizer is `m_k^*=m_k^{root}>m_b`.
3. `m_k^*` and the finite boundary threshold `K_1^{(k,2)}` are independent of `K_0`, and `Phi_k^{(2)}(m;K_0)=Phi_k^{(2)}(m;0)/P_k(K_0/n_0)`.
4. `K_1^{(k,2)}` is the unique `K_1` with `q_k^{(2)}(m_b)=1`. It satisfies `K_1^{(k,2)} downarrow K_1^{**}` as `k\to\infty`.
5. `m_k^{root}<m_\infty^{root}` strictly for finite `k` when `K_1>0`; `m_k^*` increases to `m_\infty^*` in the interior regime. `Phi_k^{(2)*}:=\max_m Phi_k^{(2)}(m)` is strictly decreasing in `k` for `K_1>0` and converges to `Phi_\infty^{(2)*}`; for every `k`, `Phi_k^{(2)*}\ge \Phi_\infty^{(2)*}\cdot tail_k(m_\infty^*)>\Phi_\infty^{(2)*}` with the strict inequality for `K_1>0`.

*Proof.* Each summand `u_0 x_j/(m+u_0 x_j)` and the prefactor `(u_0+m)/m` are strictly decreasing positive in `m`, giving (1). The logarithmic derivative of the `j`-th factor is `1/(m+u_0 x_j)-1/m=-u_0 x_j/[m(m+u_0 x_j)]`, so for `u>2` `d/dm log Phi_k^{(2)}=-1/(u_0+m)+(u_0/m)sum_j x_j/(m+u_0 x_j)=(q_k^{(2)}-1)/(u_0+m)`; the boundary range is immediate from `Gamma_k^{(2)}` decreasing. For (4), `q_k^{(2)}(m_b;K_1)` is strictly increasing continuous in `K_1` from `0` to `k`, and `q_k^{(2)}\le q_{k+1}^{(2)}` termwise gives `K_1^{(k,2)}\ge K_1^{(k+1,2)}`; pointwise convergence gives the limit `K_1^{**}`. Statement (5) follows termwise from `q_k^{(2)}<q_\infty^{(2)}` and `Gamma_{k+1}^{(2)}>\Gamma_k^{(2)}`, with the geometric tail bound giving uniform convergence on compact `m`-intervals. ∎

*Relation to the `p=1` template.* This is the exact substitution `n_j\mapsto n_j^2` (equivalently `x_j=K_1/(n_0^2 4^j)`) in the prior finite-horizon theorem; every inequality above is proved directly from the displayed derivative and monotonicity, so it is self-contained and does not rely on a toy-to-Wilson transfer.

---

## 2. Closed forms, `k=1` rate, and scaling (`PROVED`)

**Boundary threshold at `k=1`.** With `m_b=1-a`, `u_0=1+a`, `u_0+m_b=2`, `q_1^{(2)}(m_b)=1` becomes `2u_0 x_0=m_b^2+u_0 m_b x_0`, i.e. `u_0 x_0(2-m_b)=m_b^2`, and since `2-m_b=u_0`,

`x_0=(1-a)^2/u_0^2`,  hence  `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`  (at `a=0`: `K_1^{(1,2)}=n_0^2`).

**`k=1` rate.** In the boundary regime `K_1\le K_1^{(1,2)}`, `m_1^*=m_b`, `u=2`, and

`Phi_1^{(2)*}=1/\big[2(1+K_0/n_0)(1+2K_1/(n_0^2-K_1))\big]`.

In the interior regime (`K_1>K_1^{(1,2)}` or `a\ge1`), `q_1^{(2)}=1` is `m^2=u_0^2 x_0`, so `m_1^*=u_0\sqrt{x_0}=u_0\sqrt{K_1}/n_0` and

`Phi_1^{(2)*}=(1-\sqrt{x_0})/\big[u_0(1+\sqrt{x_0})(1+K_0/n_0)\big]`.

**`k=2` threshold at `a=0`.** `q_2^{(2)}(1;K_1)=1` is `c/(1+c)+c/(4+c)=1/2` with `c=K_1/n_0^2`, cross-multiplying to `3c^2+5c-4=0`. Hence `c=(\sqrt{73}-5)/6` (verified exactly by the rational identity `S_2(c)-1/2=(3c^2+5c-4)/(2(1+c)(4+c))` and the rational bracket `8.54400374<\sqrt{73}<8.54400375`), and

`K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6`.

At `n_0=2`: `K_1^{(2,2)}=2(\sqrt{73}-5)/3=2.36266916...` in `(2.362669,2.362670)`.

**`n_0^2` scaling at `a=0`.** With `c=K_1/n_0^2`, the threshold equation is `sum_{j=0}^{k-1} c/(4^j+c)=1/2`, independent of `n_0`; hence `K_1^{(k,2)}=n_0^2 c_k`. At `n_0=4`, `K_1^{**}\in(8.3336,8.3340)` (seed bracket rechecked) and all finite thresholds scale by `16`.

---

## 3. Certified table: thresholds and benchmark rates

All entries below are exact rational comparisons in `checks.py` (`S1-S2`); decimal displays are `NUMERICAL` roundings of certified brackets.

**Finite-horizon threshold `K_1^{(k,2)}` at `n_0=2` (a=0).** Each bracket `(lo,hi)` satisfies `S_k(lo)<1/2<S_k(hi)` exactly (for `k=1`, `S_1(1)=1/2` exactly).

| `k` | `K_1^{(k,2)}` bracket | `c_k=K_1^{(k,2)}/n_0^2` |
|---:|---|---:|
| 1 | `4` exact | `1` exact |
| 2 | `(2.362669, 2.362670)` (exact `2(\sqrt{73}-5)/3`) | `0.59066729...` |
| 3 | `(2.146730, 2.146731)` | `0.536682507...` |
| 4 | `(2.098908, 2.098909)` | `0.524727164...` |
| 5 | `(2.087291, 2.087292)` | `0.521822982...` |
| 6 | `(2.084408, 2.084409)` | `0.521102068...` |
| 7 | `(2.083688, 2.083689)` | `0.520922158...` |
| 8 | `(2.083508, 2.083509)` | `0.520877200...` |
| 9 | `(2.083463, 2.083464)` | `0.520865962...` |
| 10 | `(2.083452, 2.083453)` | `0.520863152...` |
| `\infty` | `K_1^{**}\in(2.08344886,2.08344887)` | `c_\infty\in(0.520862215,0.520862216)` |

Exact checks also certify `K_1^{(1,2)}>\cdots>K_1^{(10,2)}>K_1^{**}` and `K_1^{**}/K_1^{*,ex}\in(3.506,3.507)`, with `K_1^{*,ex}\in(0.59417,0.59418)` independently rechecked.

**Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)` (`c=1/4`).** Here `q_k^{(2)}(1)<1` for every `k=1..10` (checked exactly), and `q_\infty^{(2)}(1)<1`, so the boundary `m_k^*=1` is optimal for every finite `k` **and** at infinity. Hence `Phi_k^{(2)*}=1/(2 Gamma_k^{(2)}(1))` with `x_j=1/4^{j+1}`, exactly rational:

| `k` | `Phi_k` (exact / decimal) | `Phi_k/Phi_\infty` |
|---:|---|---:|
| 1 | `3/10 = 0.300000000000` | `1.181556212...` |
| 2 | `9/34 = 0.264705882353` | `1.042549599...` |
| 3 | `567/2210 = 0.256561085973` | `1.010471150...` |
| 4 | `1701/6682 = 0.254564501646` | `1.002607561...` |
| 5 | `0.254067790423` | `1.000651254...` |
| 6 | `0.253943764165` | `1.000162774...` |
| 7 | `0.253912767062` | `1.000040691...` |
| 8 | `0.253905018378` | `1.000010173...` |
| 9 | `0.253903081244` | `1.000002543...` |
| 10 | `0.253902596962` | `1.000000636...` |
| `\infty` | `0.253902435535564...` in `(0.253902435535564,0.253902435535574)` | `1` |

Every finite `Phi_k` is strictly decreasing in `k` and strictly exceeds `Phi_inf`; the ratios are bracketed by exact rational comparisons (`S2.3-S2.8`). At finite horizon the exact best constant is `Phi_k`, not `Phi_inf`; the correction is largest at the first split (`+18.16%`) and decays geometrically.

---

## 4. Finite-horizon `K_1=1/16` calibration and gap constants

At the single-edge Hermite sector scale `K_1=1/16`, `K_0=0`, `a=0`, one has `K_1<K_1^{(k,2)}` for every `k` and `n_0\in\{2,4\}` (since `K_1^{**}>2.08`), so `m_k^*=1`, `u_k^*=2` is optimal at every finite horizon and at infinity. The exact product is `Gamma_k=\prod_{j=0}^{k-1}(1+x_j)/(1-x_j)` with `x_j=1/(16\,n_0^2 4^j)`.

| `n_0` | `k` | `Phi_k` exact / decimal | `m_*^{Cor102}` bracket (`\ell=n_0`) | `m_*^{imp}` bracket (`\ell=n_0`) |
|---:|---:|---|---|---|
| 2 | 1 | `63/130 = 0.484615384615` | `(8.39495128e-4, 8.39495172e-4)` | `(2.049548652e-3, 2.049548760e-3)` |
| 2 | 2 | `3213/6682 = 0.480844058665` | `(8.32962092e-4, 8.32962135e-4)` | `(2.033598857e-3, 2.033598964e-3)` |
| 2 | `\infty` | `0.479593489345` | `(8.30795741e-4, 8.30795785e-4)` | `(2.028309915e-3, 2.028310022e-3)` |
| 4 | 1 | `255/514 = 0.496108949416` | `(4.29702666e-4, 4.29702689e-4)` | `(1.049078775e-3, 1.049078831e-3)` |
| 4 | 2 | `52173/105370 = 0.495140931954` | `(4.28864222e-4, 4.28864244e-4)` | `(1.047031792e-3, 1.047031847e-3)` |
| 4 | `\infty` | `0.494818679483` | `(4.28585104e-4, 4.28585127e-4)` | `(1.046350353e-3, 1.046350408e-3)` |

The infinite `Phi` values refine the seed brackets `(0.4795,0.4797)` and `(0.4948,0.4949)` to the displayed 12-digit brackets. Gap brackets use the certified rational `e` bracket `E_LO=sum_{j=0}^{30}1/j!</e<E_HI=27182819/10^7` and the exact formulas `m_*^{Cor102}=16\Phi/(625 e^2\ell)`, `m_*^{imp}=\Phi/(16 e^2\ell)`; the ratio is exactly `625/256` in every row. This is a conditional calibration of what an all-`f` bound `\kappa\le1/(16n^2)` would yield, **not** an actual-Wilson bound.

At benchmark `K_1=1,n_0=2,\ell=2`: `m_*^{Cor102}` is bracketed in `(5.19687460e-4,5.19687488e-4)` and `m_*^{imp}` in `(1.26876821e-3,1.26876828e-3)` at `k=1` (`\Phi_1=3/10`), and in `(4.58547759e-4,4.58547783e-4)`, `(1.11950136e-3,1.11950142e-3)` at `k=2` (`\Phi_2=9/34`).

---

## 5. Counterexample: infinite optimizer is strictly suboptimal at finite horizon (`COUNTEREXAMPLE`)

Take `p=2`, `n_0=2`, `K_0=0`, `a=0`, `k=2`, and `K_1=11/5=2.2`. Then `c=11/20`, `x_0=11/20`, `x_1=11/80`. Exact arithmetic gives:

- `q_2^{(2)}(1)=2[11/31+11/91]=2684/2821<1`: by Theorem 1(2), the finite-horizon optimizer is the boundary `m_2^*=1`, with exact rate `Phi_2(1)=1/(2\cdot(31/9)\cdot(91/69))=621/5642=0.110067352...`.
- Exact partial-sum plus geometric-tail bounds give `q_\infty^{(2)}(1)>1`, `q_\infty^{(2)}(1.033)>1`, `q_\infty^{(2)}(1.034)<1`; hence the infinite-horizon optimizer is interior with `m_\infty\in(1.033,1.034)>1`.
- Since `K_1^{**}\in(2.08344886,2.08344887)<11/5<K_1^{(2,2)}\in(2.362669,2.362670)`, this parameter lies strictly between the infinite and finite `k=2` boundary thresholds.
- For all `m>1`, `q_2^{(2)}(m)<q_2^{(2)}(1)<1`, so `Phi_2'(m)<0` on `(1,\infty)`. Exact rational evaluation at `m=129/125=1.032` gives `Phi_2(1.032)=0.109951359...<621/5642=Phi_2(1)`, with exact rational difference `0.0001159926...` (decimal display; the inequality `Phi_2(1.032)<Phi_2(1)` is exact). Therefore `Phi_2(m_\infty)<Phi_2(1.032)<Phi_2(1)`: evaluating the finite-horizon rate at the infinite-horizon optimizer loses at least `1.1599e-4` (about `0.105%`) relative to the finite-horizon optimum.

This is a genuine class-scope counterexample to using the infinite-product optimizer at finite scale; it does not contradict the infinite-horizon optimizer theorems.

---

## 6. Finite-scale conditional consumer theorem and open Wilson leaves

**Theorem 2 (`PROVED-CONDITIONAL`).** Fix `k\ge1`, `n_j=2^j n_0`, `\ell=n_0 a_0`, `K_0\ge0`, `K_1>0`, `n_0^2>K_1`, `u_0=1+a`, and assume along a torus/tuning family:

- `(H1)` `BP(n_0,\varpi_0)` with `\varpi_0=1/2` (e.g. the restricted Corollary 166 straight-path window), or more generally `\varpi_0\ge1/2`;
- `(M1)-(M3)` at every split level `j=0,\ldots,k-1`: `\alpha_j\le1+a` (`a\ge0`), `\beta_{0,j}\le1+K_0/n_j`, and the `n^{-2}` leakage bound `\kappa_j\le K_1/n_j^2`;
- for a level-uniform consumer statement, `(M4)` the same constants on all intermediate non-Wilson tower laws; for the finite-scale statement only levels `0..k-1` are needed;
- the separate diagonal-limit/nontriviality/regularity package for the continuum target.

Let `m_k^*` be the finite-horizon optimizer of Theorem 1 and `u_k^*=u_0+m_k^*`. Then the `n^{-2}` split inequalities hold at every level `j<k` with `C_{A,j}=u_k^*` and `C_{B,j}=C_B^{**}(n_j;m_k^*)`, and Corollary 102 gives

`BP(n_k,\Phi_k^{(2)*})`,  `\Phi_k^{(2)*}=\min(1/2,1/u_k^*)/\Gamma_k^{(2)}(m_k^*)`,

with conditional gap constants

`m_*^{Cor102}=16\Phi_k^{(2)*}/(625 e^2\ell)`,  `m_*^{imp}=\Phi_k^{(2)*}/(16 e^2\ell)=(625/256)m_*^{Cor102}`.

Here the `\varpi_0=1/2` hypothesis is needed so that `\min(\varpi_0,1/C_A)=\min(1/2,1/u_k^*)`; without it the repaired statement uses `\min(\varpi_0,1/2,1/u)/\Gamma`. The best rate in this single-`\Gamma` finite-horizon class is exactly `\Phi_k^{(2)*}` (strictly larger than `\Phi_\infty^{(2)*}`); at the `K_1=1` benchmark it is `3/10` for `k=1`, `9/34` for `k=2`, etc.

**Actual Wilson leaves (`OPEN`).** No all-`f` level-uniform upper bound is proved for `\beta_0` (`(M1)`), `\kappa` (`(M2)` with `K_1/n^2`), the fixed-margin `\alpha` condition (`(M3)`), or intermediate non-Wilson law uniformity (`(M4)`); all-tori `(H1)` and the diagonal-limit/nontriviality/regularity package are separate open leaves. The `K_1=1/16` sector scale is a single-edge Hermite trial value, not an all-`f` operator-norm bound on `\kappa`. Consequently actual 4D SU(2) Wilson instantiation of the finite-horizon optimizer remains `OPEN`; Theorem 2 is `PROVED-CONDITIONAL`, and the scalar-block optimizer and thresholds are not actual-Wilson estimates.

---

## 7. Reproducibility, credit, and labels

- `checks.py` - pure Python 3 standard library (`fractions`, `decimal`, `math`), deterministic, reads no files; `checks.log` records **126 PASS / 0 FAIL**. Sections: `S0` independent exact recheck of inherited `p=2/p=1` infinite constants (`K_1^{**}`, `K_1^{*,ex}`, ratio, `n_0=4` scaling, `\Phi_\infty` brackets, `K_1=1/16` calibrations); `S1` exact boundary threshold formulas and certified brackets `K_1^{(k,2)}` for `k=1..10`, monotonicity; `S2` benchmark boundary conditions, exact `\Phi_k`, strict monotonicity, gains and gap brackets; `S3` finite-horizon `K_1=1/16` calibration and gap brackets for `n_0=2,4`; `S4` exact finite-vs-infinite optimizer counterexample at `K_1=11/5,k=2`; `S5` `p=1` vs `p=2` finite-horizon contrast (`k=1,2` thresholds and boundary/interior regimes).
- Credit: finite-horizon `p=1` optimizer theorem and certified-table template from the prior finite-level optimizer report; sharp `n^{-2}` closure, infinite threshold `K_1^{**}`, `K_1=1/16` calibration, and Corollary 102 consumer formulas from the sharp-chain and hostile-audit reports; repaired `\varpi_0=1/2` scope from the adversarial audit. All code here is original pure-stdlib work; no external or unlicensed material was copied.
- Labels: `PROVED` - Theorem 1, closed forms, exact rational identities and certified brackets; `PROVED-CONDITIONAL` - Theorem 2 finite-scale consumer propagation; `NUMERICAL` - decimal displays of bracketed values and ratios; `COUNTEREXAMPLE` - strict finite-vs-infinite optimizer separation; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity/nontriviality, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
