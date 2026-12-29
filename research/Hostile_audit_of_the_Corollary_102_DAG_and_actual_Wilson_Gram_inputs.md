# Hostile audit of the conditional Corollary 102 chain and actual-Wilson Gram inputs

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | **C07-L4 `PROVED-CONDITIONAL` survives with one repaired graph edge and four errata.** The corrected 19-node Cor. 102 DAG is acyclic with rank, sink, open-leaf-antichain and open-ancestor certificates, but its edge `MARGIN_ENVELOPE -> SHARP_CLOSURE` is semantically unsupported: the inherited margin-envelope theorem is an `n^{-2}` envelope (at margin `delta=m` it gives `C_B**`, not `C_B*`). The concurrent 24-node integrated DAG routes `SHARP_CLOSURE` from `BLOCK_LEMMA, SCHUR_GRAM` and adds general-`p`, Theorem 101, finite-horizon-asymptotic nodes; it independently passes all graph and non-circularity checks. **`PROVED` algebra** arbitrary-coarse-rate optimizer theorem survives all exact attacks (boundary/interior classification, exact `h=1` law, `h=2` cubic, `K1=0`, `p=1,2`, finite/infinite horizon). **`ERRATUM X1-earlier report` (correction of prior erratum X0-E1):** only the infinite-horizon printed upper endpoint `varpi0_* < 0.4166556209` fails; the `h=2` half of X0-E1 is itself refuted - the true `h=2` value `0.4867253744...` lies inside the originally printed bracket `(0.4867245868,0.4867269559)`, and the claimed "true value" `0.486726955912...` is `1/(1+1.05454)`, the reciprocal of the lower optimizer bracket endpoint. **`ERRATUM X1-earlier report` (domain, non-load-bearing):** the `k=1, p=2, a=0` boundary threshold `K_1^{(1,2)}=n_0^2` is the excluded pole `n_0^2>K_1`; there is no admissible `k=1` interior regime at `a=0`; benchmarks `K_1=1` and `1/16` are unaffected. **`ERRATUM X1-earlier report` (scope of the `C_A^0=1` obstruction):** product Haar does not obstruct the canonical `a=0` fixed-hypothesis route `alpha<=1` (exact rational `a=0` block satisfies the closure); it obstructs only a fixed gap `alpha<=1-m` (`m>0` fixed) and the critical branch `alpha<=1-c/n` with `c>=1`. **`ERRATUM X1-earlier report` (fine threshold bracket):** the printed bracket `kappa_inf in (0.520862215998,0.520862215999)` excludes the true root `0.5208622159978...`; corrected `(0.5208622159978,0.5208622159979)`, coarse `K_1** in (2.08344886,2.08344887)` unchanged. **C07-L1 remains `OPEN` for `beta_W>0`:** all actual-Wilson leaves `(M1)-(M4)`, all-tori `(H1)`, `A'` are unproved; the `beta_W=0` product-Haar endpoint is an actual-Wilson endpoint theorem conditional only on the quoted product-Haar `S(1,1)` identity, and no toy/finite-model result is promoted. The exact Schur-quotient reduction makes `(E*)`, not the four scalar bounds, the precise open target. |
| **Scope** | Exact Hilbert-block algebra, exact scalar-frontier optimization, finite/infinite product analysis, exact rational and directed-decimal interval certificates, graph acyclicity/non-circularity, and scope/quantifier audit. No actual 4D SU(2) Wilson proof for `beta_W>0`, no continuum existence, mass-gap, or Clay claim. |
| **Constants** | Benchmark `(K0,K1,n0,a)=(0,1,2,0)`: `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`, `Phi_max in (0.06324573184,0.06324573190)`; boundary rates `R(1/4) in (0.0525,0.0527)`, `R(2/5) in (0.0630,0.0632)`, `R(0.4166)<Phi_max`, `beta=0.41666>varpi0_*` has boundary `q>1`. `h=1`: `m_root=1/sqrt2`, `varpi0_*=2-sqrt2 in (0.585786437,0.585786438)`, `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`, universal `3-2sqrt2 in (0.171572875,0.171572876)`. `h=2`: cubic `8m^3-7m-2=0`, root in `(1.05454667,1.05454668)`, true `varpi0_*=0.4867253744...`; original bracket `(0.4867245868,0.4867269559)` valid. `p=2`: `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)}=2(sqrt73-5)/3 in (2.362669,2.362670)`, `k=3..10` brackets verified, `K_1** in (2.08344886,2.08344887)`, counterexample `q_2(1)=2684/2821`, `Phi_2(1)=621/5642`, `m_inf in (1.033,1.034)`, `Phi_2(129/125)<Phi_2(1)`, `Phi_1=3/10`, `Phi_2=9/34`; `kappa_inf(0) in (0.5208622159978,0.5208622159979)`. `C_A^0=1` witness: `A=1,C=1/10,D=101/100,B_c=1` gives `alpha=1, beta0=1, kappa=1/101, beta=101/100, delta^2=1/100`, `C_B^min=51/50 <= C_B**=101/99` at `u=2,n=10,K_1=1`. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=82 FAIL=0`). |
| **One-line public summary** | Hostile audit confirms the conditional Cor. 102 chain and arbitrary-rate optimizer survive, repairs a semantic DAG edge, refutes half of a prior bracket erratum, adds two scope/domain errata, and keeps all actual-Wilson `beta_W>0` inputs open. |
| **Opening exploited** | Prior-wave 19-node conditional Cor. 102 DAG, arbitrary-coarse-rate optimizer, finite-horizon `n^{-2}` optimizer and threshold table, margin-envelope theorem, and hostile-audit errata; concurrent finite-horizon convergence certificate; sibling proof/breach and synthesis scripts at cut-off. |
| **Result / ledger item moved** | **C07-L4:** moves from "acyclic 19-node DAG with X0-E1 invalidating both printed upper brackets" to `PROVED-CONDITIONAL` with (i) edge-fidelity erratum E-1 and independently recertified 24-node DAG, (ii) X0-E1 corrected (infinite-horizon half valid, `h=2` half refuted), (iii) optimizer theorem and all certified constants survival-checked, (iv) domain erratum for `k=1,p=2`. **C07-L1:** remains `OPEN` at `beta_W>0`; the `C_A^0=1` obstruction is rescoped, the `beta_W=0` endpoint is noted as scope-correct, and the exact failing lemma `(E*)` is recorded. Actual Wilson mass gap/continuum remain `OPEN`. |

---

## 1. Verdict at a glance

1. **C07-L4 survives as a conditional theorem, with a graph-edge correction.** Every algebraic lemma and every certified constant of the literal Corollary 102 chain reproduces. The 19-node graph is acyclic and non-circular, but the edge `MARGIN_ENVELOPE -> SHARP_CLOSURE` is not justified by the cited margin-envelope theorem, which is an `n^{-2}` statement (`C_B**`, not the `p=1` `C_B*`). Replacing this routing by direct `BLOCK_LEMMA, SCHUR_GRAM -> SHARP_CLOSURE` edges inside the concurrent 24-node integrated DAG preserves acyclicity, rank, sink, open-leaf and open-ancestor certificates and adds the general-`p`, Theorem 101 and finite-horizon-asymptotic nodes.
2. **The arbitrary-coarse-rate optimizer theorem is confirmed.** The exact maximizer of `min(beta,1/(u0+m))/Gamma_h^{(p)}(m)` is the boundary `m=1/beta-u0` for `0<beta<=varpi0_*=1/(u0+m_root)` and the unique root `m_root` for `beta>=varpi0_*`; all derivative identities, the `h=1` law, the `h=2` cubic, the `K1=0` branch and both leakage powers check exactly.
3. **A prior erratum is itself erroneous in its `h=2` half.** For `p=1, h=2`, the true saturation threshold is `0.486725374447...`, strictly inside the originally printed bracket `(0.4867245868,0.4867269559)`; the earlier adjudication's `0.486726955912...` is `1/(1+1.05454)`, the reciprocal of the lower root-bracket endpoint. Only the infinite-horizon upper endpoint `0.4166556209` is genuinely invalid.
4. **Three further corrections change wording, not the main chain.** The `k=1,p=2,a=0` threshold `n_0^2` is the excluded pole; the `C_A^0=1` obstruction applies to a fixed gap `alpha<=1-m` or critical `c>=1`, not to the canonical `a=0` hypothesis `alpha<=1`; and the fine infinite-threshold bracket `kappa_inf in (0.520862215998,0.520862215999)` excludes the true root and is corrected to `(0.5208622159978,0.5208622159979)`.
5. **C07-L1 remains genuinely open at `beta_W>0`.** Actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)` and the `A'` package are unproved. The `beta_W=0` product-Haar endpoint is a valid endpoint theorem conditional on the quoted product-Haar `S(1,1)` identity, and the exact Schur-quotient reduction identifies `(E*)` as the shortest honest failing lemma; the four scalar bounds are sufficient but strictly stronger. No actual-Wilson or continuum claim is made.

---

## 2. Dependency DAG audit (C07-L4)

### 2.1 The 19-node graph

Nodes, ranks and edges are exactly those of the corrected prior-wave DAG (19 nodes: 11 conditional/algebra nodes, 6 open leaves, target). Independently recomputed in `checks.py` S0:

- node set = rank set = edge set, 19 nodes, ranks 0..7;
- every edge strictly increases rank; Kahn's algorithm visits all 19 nodes;
- `TARGET_4D_SU2` is a sink; every conditional node and every open leaf reaches it;
- no edge enters any open leaf; open leaves form an antichain;
- every consumer node downstream of a closure has an open-leaf ancestor; the pure algebra sources `BLOCK_LEMMA`, `SCHUR_GRAM`, `MARGIN_ENVELOPE` have no open ancestor;
- `EXACT_PRODUCT_FINITE_P2` has unique producer `NMINUS2_CLOSURE` and feeds `ARBITRARY_VARPI_OPT, COR102_BOOTSTRAP_REPAIRED`;
- the spurious legacy edge witness is exact: `n=21/20`, `K1=11/10`, `n^2-K1=1/400>0`, `n-K1=-1/20<0`, `C_B**=661` with `r=3/2`.

### 2.2 Edge-fidelity erratum E-1

The edge `MARGIN_ENVELOPE -> SHARP_CLOSURE` is semantically unsupported. The margin-envelope theorem is the `n^{-2}` envelope
\[
C_B^{\rm env}(n,\delta)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u}{\delta}\frac{K_1}{n^2-K_1}\Bigr),
\]
whose fixed-margin specialization `delta=m`, `u=u_0+m` is `C_B**(n)`, whereas `SHARP_CLOSURE` is the `p=1` constant `C_B*(n)` with leakage bound `kappa<=K_1/n` and denominator `n-K_1`. At `n=2, K_0=0, K_1=1, u_0=1, m=1` (`u=2, r=2`):
\[
C_B^{\rm env}=C_B^{**}=1+\frac{2}{4-1}=\frac53,\qquad C_B^*=1+\frac{2}{2-1}=3.
\]
The `p=1` closure is proved directly from `BLOCK_LEMMA + SCHUR_GRAM` (and the open `(M1)-(M3)` hypotheses) by the same algebra, without the `n^{-2}` margin-envelope theorem. The concurrent 24-node DAG therefore routes `SHARP_CLOSURE` from `BLOCK_LEMMA, SCHUR_GRAM` (and the open leaves `OPEN_M1..M3`), and keeps `MARGIN_ENVELOPE -> NMINUS2_CLOSURE, CRITICAL_CLOSURE`.

### 2.3 24-node integrated DAG recertified

The concurrent 24-node DAG (17 conditional + 6 open + target) is independently rebuilt in `checks.py` S0.16-S0.21:

- 24 nodes, rank map total, every edge rank-increasing, Kahn visits all 24 (acyclic);
- `TARGET_4D_SU2` reaches only itself; every conditional and open node reaches it;
- no conditional node produces an open leaf; open leaves are an antichain with no incoming edges;
- every consumer downstream of a closure has an open-leaf ancestor; pure algebra sources have none;
- no conditional node is reachable from the target (no return path);
- non-open producers of `SHARP_CLOSURE` are exactly `BLOCK_LEMMA` and `SCHUR_GRAM`;
- `GENERAL_P_OPTIMIZER` is fed by `GENERAL_P_CLOSURE` and consumed by `COR102_BOOTSTRAP_REPAIRED`; `T101_RECURRENCE -> T101_CONSUMER -> TOWER_GAP -> TARGET`; `FINITE_HORIZON_ASYMPTOTICS` consumes `NMINUS2_CLOSURE` and `EXACT_PRODUCT_FINITE_P2` and feeds `TOWER_GAP`; `T101_CONSUMER` has open ancestors `H1, M1-M4`.

Adversarial note: the edge set is a conservative sufficient dependency over-approximation, not an edge-minimal graph (for example, the critical-closure special case feeds `COR102_BOOTSTRAP_REPAIRED` only, and exact-product nodes feed the optimizer node). The acyclicity and non-circularity conclusions are unaffected; edge-minimality is not claimed.

---

## 3. Arbitrary-coarse-rate optimizer: survival checks

The theorem states that for `p in {1,2}`, `h in {1,2,...,infinity}`, `K_0>=0`, `K_1>0`, `n_j=2^j n_0` with `n_j^p>K_1`, `u_0=1+a>=1`, `m>0`, `u=u_0+m`, `r=u/m`, with
\[
\Gamma_h^{(p)}(m)=\prod_j C_{B,j}^{(p)}(m),\quad C_{B,j}^{(p)}(m)=\Bigl(1+\frac{K_0}{n_j}\Bigr)\Bigl(1+\frac{r K_1}{n_j^p-K_1}\Bigr),\quad
q_h^{(p)}(m)=\frac{u_0+m}{m}\sum_j\frac{u_0 K_1}{m n_j^p+u_0 K_1},
\]
`q_h^{(p)}` is strictly decreasing from `+infinity` to `0` with unique root `m_root`, and
\[
R_{h,p}(\beta)=\max_{m>0}\frac{\min(\beta,1/(u_0+m))}{\Gamma_h^{(p)}(m)}
=\begin{cases}\beta/\Gamma_h^{(p)}(1/\beta-u_0),&0<\beta\le \varpi_{0*}:=1/(u_0+m_{\rm root}),\\ 1/\bigl((u_0+m_{\rm root})\Gamma_h^{(p)}(m_{\rm root})\bigr),&\beta\ge\varpi_{0*}.\end{cases}
\]
Exact checks in `checks.py` S1-S2:

- the derivative identity `d/dm log C_{B,j}^{(p)} = -u_0 K_1/[m(m n_j^p+u_0 K_1)]` and `q=(u_0+m)D` hold exactly for `p=1,2`, `h=1,2,3`; `q` is strictly decreasing at rational samples;
- infinite-horizon benchmark `p=1`: `q(a)>1>q(b)` for both the coarse root bracket `(1.400063625,1.400063626)` and the refined bracket `(1.400063625031,1.400063625032)`; hence `varpi0_* in (0.41665562094,0.41665562095)` and `Phi_max in (0.06324573184,0.06324573190)` by exact directed-decimal product enclosures converted to Fractions;
- boundary branch: `R(1/4) in (0.0525,0.0527)`, `R(2/5) in (0.0630,0.0632)`, `R(0.4166)<Phi_max`, and for `beta=0.41666>varpi0_*` the boundary candidate has `q>1`, confirming the optimizer remains `m_root`;
- `h=1`: `q_1(m)-1=(1-2m^2)/(m(2m+1))`, `m_root=1/sqrt2`, `2-sqrt2 in (0.585786437,0.585786438)`, exact `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`, universal `3-2sqrt2 in (0.171572875,0.171572876)`, and `q_1(2/3)=15/14>1` at `beta=3/5>2-sqrt2`;
- `h=2`: `q_2(m)-1=-(8m^3-7m-2)/(m(2m+1)(4m+1))`, root in `(1.05454667,1.05454668)`;
- `K_1=0`: `beta=1/4 -> 1/6`, `beta=3/4 -> 1/2`, `beta=1` supremum `2/3` not attained;
- `p=2` infinite benchmark: `q_inf(1)<1` (boundary optimal), `Phi in (0.253902435535564,0.253902435535574)`; finite-horizon table `k=1..10`, exact closed forms `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)}=2(sqrt73-5)/3`, the finite-vs-infinite counterexample `q_2(1)=2684/2821`, `Phi_2(1)=621/5642`, `m_inf in (1.033,1.034)`, `Phi_2(129/125)<Phi_2(1)`, and `Phi_1=3/10`, `Phi_2=9/34`.

Conclusion: the optimizer theorem and all cited benchmark constants are confirmed (`PROVED` algebra; decimals are displays of certified brackets).

---

## 4. Errata register

### 4.1 X1-earlier report: correction of the prior erratum X0-E1

The prior adjudication recorded two defective upper endpoints in the corrected-DAG report: the infinite-horizon `varpi0_*<0.4166556209` and the finite `h=2` `varpi0_*<0.4867269559`, and reported "true values" `0.416655620947...` and `0.486726955912...`.

- **Infinite-horizon half is valid.** With `m_root in (1.400063625031,1.400063625032)`, `varpi0_*=1/(1+m_root) in (0.41665562094,0.41665562095)`, strictly above the printed upper endpoint `0.4166556209`. The repaired bracket is correct.
- **The `h=2` half is refuted.** The cubic `8m^3-7m-2=0` has its root in `(1.05454667,1.05454668)`, so
\[
\varpi_{0*}(h=2)=\frac{1}{1+m_{\rm root}}\in(0.4867253734,0.4867253758),
\]
strictly below the printed upper endpoint `0.4867269559` and above the printed lower endpoint `0.4867245868`. The original `h=2` interval `(0.4867245868,0.4867269559)` was valid. The claimed "true value" `0.486726955912...` equals `1/(1+1.05454)=0.48672695591227...` to `<3e-13`: it is the reciprocal of the lower optimizer bracket endpoint, not the reciprocal of the true root. The prior adjudication's own certificate already passes the containment check `0.4867245868 < 1/(1+m_hi) < 1/(1+m_lo) < 0.4867269559`, contradicting its prose.
- **Correction.** Retain X0-E1 only for the infinite-horizon upper endpoint `0.4166556209`. Retract the statement that "both printed upper bounds fail"; state that the `h=2` original interval stands (a sharper bracket is `(0.486725374,0.486725375)`), and that the number `0.486726955912...` is the loose reciprocal of `m=1.05454`, not a true threshold value.

### 4.2 X1-earlier report: `k=1, p=2` domain at `a=0`

The finite-horizon `n^{-2}` theorem assumes `n_0^2>K_1`. At `a=0`, the `k=1` boundary threshold is `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2=n_0^2`, the boundary of the excluded pole: at `K_1=n_0^2`, `x_0=K_1/n_0^2=1` and every factor `(1-x_0)` vanishes. Exact checks: `q_1(1)=1` at `K_1=n_0^2`; for `K_1=1<n_0^2=4`, `q_1(1)=2/5<1` (boundary optimal); at `a=1/2`, `K_1^{(1,2)}=4/9<n_0^2=4`, and `K_1=1/2` gives `q_1(m_b)>1` with interior root `m=u_0 sqrt(K_1)/n_0 in (0.53033,0.53034)>m_b=1/2`.

Correction: state the boundary regime as `0<K_1<K_1^{(1,2)}` when `a=0` (equality is the pole/supremum, not an admissible parameter), and require `a>0` (or `a>=1`) for the `k=1` interior branch when writing `K_1>K_1^{(1,2)}`. The reported benchmark values `K_1=1` and `K_1=1/16` (and all `k>=2` thresholds in `(0,n_0^2)`) are unaffected.

### 4.3 X1-earlier report: scope of the `C_A^0=1` obstruction

Several summary statements call the `C_A^0=1` fixed-margin route "impossible" or "blocked by the product-Haar lower bound". With the canonical closure hypothesis `alpha<=u_0=1+a` (`u=u_0+m`, `m>0`), `a=0` means `alpha<=1`; product Haar has `alpha=n/(n+1)<1=u_0` for every `n`, so it does not obstruct `a=0` (and the benchmark itself uses `a=0`). Exact rational witness: `A=1, C=1/10, D=101/100, B_c=1` gives `alpha=1`, `beta0=1`, `kappa=1/101`, `beta=101/100`, `delta^2=1/100`; at `u=2`, `n=10`, `K_0=0`, `K_1=1`, the canonical closure holds: `C_B^{min}=beta+delta^2/(2-alpha)=51/50 <= 101/99=C_B**`.

What product Haar genuinely obstructs is (i) a fixed positive gap `alpha<=1-m` with `m>0` fixed, since `n/(n+1)>1-m` for sufficiently large `n`; and (ii) the critical no-margin branch `alpha<=1-c/n` with `c>=1`, since `n/(n+1)>1-1/n`. Correction: replace "fixed margin `a>0` all-f" by `a>=0` fixed uniformly, `alpha_j<=1+a`; keep the `c>=1` obstruction only for the critical branch. The actual-Wilson `a=0` hypothesis `alpha_j<=1` remains open for `beta_W>0`.

### 4.4 X1-earlier report: fine infinite-threshold bracket

For `a=0`, `kappa_inf` solves `sum_{j>=0} kappa/(4^j+kappa)=1/2`. Exact directed-decimal bound: `S_inf(0.5208622159978)<1/2<S_inf(0.5208622159979)`, so `kappa_inf in (0.5208622159978,0.5208622159979)`. The printed bracket `(0.520862215998,0.520862215999)` excludes the root because `S_inf(0.520862215998)>1/2`. The coarse physical-threshold bracket `K_1**=4 kappa_inf in (2.08344886,2.08344887)` and all derived constants are unaffected.

### 4.5 Inherited wording item confirmed

The corrected-DAG report's consumer-theorem line printing `alpha_j <= u_0 - m` is a misprint (at benchmark `a=0`, `m_root>1`, `u_0-m<0`); the canonical closure consumes `alpha<=u_0` with `m` the optimizer slack. The prior verdict card already records the canonical wording; no report ledger or DAG relies on the misprint. Combined with X1-earlier report, the canonical `(M3)` wording is `a>=0` uniform, `alpha_j<=1+a`, `m>0` slack.

---

## 5. C07-L1 actual-Wilson scope audit

**Verdict: `OPEN` for `beta_W>0`; no actual-Wilson proof or counterexample is claimed.** Exact scope-locked register:

| Open leaf | Required statement | Status and exact obstruction/evidence |
|---|---|---|
| `(M1)` | All coarse gauge-invariant `g`, all intermediate laws: `beta_0<=1+K_0/n` uniformly | `OPEN` for `beta_W>0`. Exact Schur reduction replaces `(M1)-(M3)` by the weaker `(E*)`; scalar-block saturations show `(M1)-(M3)` suffice. `beta_W=0` holds with `K_0=0`. |
| `(M2)` | All vertical `h,g`: `kappa<=K_1/n` or `K_1/n^2` uniformly | `OPEN` for `beta_W>0`. Single-edge trial `1/(4n+1)^2<=1/(16n^2)` (checked `n=2..20`) is a top-step/trial bound, not an all-`f` operator bound. |
| `(M3)` | Fixed margin `alpha_j<=1+a` with `a>=0` uniform (or critical `alpha<=1-c/n`, `c<1`) | `OPEN` for `beta_W>0`. The `c>=1` branch and fixed gap `alpha<=1-m` are obstructed by product Haar; `a=0`/`alpha<=1` is not. `beta_W=0` holds with `a=0`. |
| `(M4)` | Uniformity of `(M1)-(M3)` on every intermediate non-Wilson law along tuning | `OPEN` on Wilson. Intermediate laws are non-Wilson already at low order; finite conditional-expectation towers violate every power-law `(M1)/(M2)` while remaining summable, and a divergent tower with termwise decay has no uniform positive Cor. 102 rate, showing power-law uniformity is strictly stronger than summability (scrutinized separately in C07-L6). |
| `(H1)` | Coarse `BP(n_0,varpi_0)` on all tori | `OPEN` for all tori. Restricted straight-path window gives `varpi_0=1/2` on diagonal even tori; `beta_W=0` belongs to the quoted window `0<=beta<=k+2`. |
| `A'` | Diagonal-limit existence, nontriviality, uniform `Z`/AC regularity | `OPEN`; required for the continuum gap and the improved `m_*^{imp}` constant. |

Additional checks: product-Haar `alpha=n/(n+1)<1` and `>1-1/n`; vanishing-margin family at `u=2`, `alpha=2-1/n^2`, `kappa=1/n^2` gives `C_B^{min}=(3n^2-1)/(n^2-1)=299/99>3` at `n=10`, limit `3`, so a fixed gap/margin cannot be dropped. The `beta_W=0` endpoint (product Haar, quoted `S(1,1)` identity `T_A+T_B<=T`, `K_0=K_1=a=0`, `C_B=Gamma=1`, ceiling rate `1/2`, gap constants `8/(625e^2 ell)` and `1/(32e^2 ell)`) is an actual-Wilson endpoint conditional only on the quoted identity and `(H1)` for the chosen torus family; it is not a `beta_W>0` estimate. No toy, finite-model, scalar-block, Gaussian, character or conditional-chain result is promoted to actual 4D SU(2) Wilson.

---

## 6. Reproducibility

`checks.py` is pure Python 3 standard library (`fractions`, `decimal`, `math`), deterministic, reads no files, and writes only stdout. Run `python3 checks.py`; `checks.log` records **SUMMARY PASS=82 FAIL=0**. Finite identities are exact `Fraction` equalities/inequalities. Infinite series and products are evaluated in 60-digit `Decimal` arithmetic with directed rounding (`ROUND_FLOOR`/`ROUND_CEILING`), explicit geometric tail bounds and a `1e-40` guard, then converted to exact `Fraction`s for comparison; no floating-point comparison is used.

Sections: **S0** 19-node DAG certificate, legacy edge witness, 24-node integrated DAG certificate, E-1 edge-fidelity witness; **S1** optimizer derivative/monotonicity identities, root/threshold/rate brackets, `h=1` and `h=2` exact laws, `K_1=0`, `p=2` benchmarks; **S2** X0-E1 split and `h=2` refutation, `k=1,p=2` domain checks; **S3** product-Haar, `a=0` rational block witness, vanishing-margin family, single-edge bound; **S4** finite `k=1..10` thresholds, infinite threshold and corrected `kappa_inf` bracket, finite-vs-infinite counterexample, `p=2` benchmark rates.

---

## 7. Credit, labels, scope

Internal inputs (quoted read-only through the campaign ledger): sharp SDPI block algebra (cross-leakage, Schur inequality, scalar extremizer), exact-product and finite-horizon optimizers, margin-envelope and critical-margin theory, corrected DAG and arbitrary-coarse-rate optimizer, hostile audit, finite-horizon gap laws, and concurrent synthesis/proof-breach certificates. No external paper, code or unlicensed material was copied; all proofs and checks are original pure-stdlib work.

Labels: **`PROVED`** for exact algebra, optimizer analysis, graph certificates and exact rational/directed-decimal enclosures; **`PROVED-CONDITIONAL`** for the Cor. 102 consumer chain on `(H1)+(M1)-(M4)+A'`; **`ERRATUM`/`COUNTEREXAMPLE`** for X1-earlier report (refutation of the `h=2` half of X0-E1), X1-earlier report (domain pole), X1-earlier report (mis-scoped `C_A^0=1` obstruction), X1-earlier report (excluded fine bracket), and the E-1 edge-fidelity correction; **`OPEN`** for all actual 4D SU(2) Wilson `beta_W>0` inputs `(M1)-(M4)`, all-tori `(H1)`, `A'`, mass gap and continuum existence. The `beta_W=0` endpoint is labeled conditional only on the quoted product-Haar identity and `(H1)`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
