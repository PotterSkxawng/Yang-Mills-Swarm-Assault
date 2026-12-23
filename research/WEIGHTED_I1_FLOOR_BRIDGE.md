# report - E2 Exploit-Bridge: Opening 32 (R10 weighted `(I1')_varpi`)

**Slot:** report (E2 Exploit-Bridge, Opening 32) · **Date:** 2026-12-23
**Role:** bridge Opening 32 (weights, atom-mass density floor, sequential martingales, exact `d_C<=5` subtraction, channel power `sigma`) to adjacent openings and consumer chains; extract transferable lemmas, exact implications, and a constant budget; state what downstream target moves.

**Labels (strict):** `PROVED` = complete elementary argument or exact finite rational computation checked here; `PROVED-CONDITIONAL` = proved from explicitly named open/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/kinematic model (not the actual Wilson theory unless stated); `OPEN`. `FACT`/`QUOTE`/`CLAIMED` are used only in the external-credit section as in report.
**Checks:** `python3 checks.py` → `checks.log`: **20,779 PASS / 0 FAIL** (pure Python 3 stdlib, deterministic; 12,960 exact closed-form channel identities plus exact finite-tower and threshold arithmetic). All writes confined to this slot.

---

## 0. Bottom line

1. **Opening 32 actual-Wilson status is unchanged: `OPEN`.** No actual 4D SU(2) Wilson weighted `(I1')_varpi`, no density floor, no exact `d_C<=5` subtraction, and no `(I1)`/`(I2)`/`E`/mass gap proof is produced here. All new content is exact finite-state/flow algebra and conditional consumer-chain bookkeeping.
2. **New transferable floor-constant frontier (`PROVED`, §3.1).** For an `F_j`-measurable positive weight `w` on a finite state partition with atom masses `p_i`, the sharp weighted-pointwise-domination (WPD) constant is `C_WPD(w)=max_i w_i/p_i`. The pair `(floor m=min_i w_i, constant C)` is achievable iff `m <= C p_min`; if `w` is also tower-normalized (`E w=1`), iff `m<=1`, `m<=C p_min`, and `C kappa_j >= 1` (`kappa_j=sum p_i^2`). Explicit constructions are verified.
3. **New sharp sequential-martingale floor criterion (`PROVED`, §3.2).** With `q_{j,N}(A)=E[p_N|F_j](A)=p_j(A)·CP_{j,N}(A)` (atom mass times conditional collision probability/purity), a tower-controlled martingale weight with terminal bound `W_N<=C p_N` and floor `m` at level `j` exists iff
   `m <= C · min_A q_{j,N}(A)`.
   For normalized martingales with floor `m` at every level: iff `m<=1`, `C kappa_N>=1`, and `m <= C · min_{j,A} q_{j,N}(A)`. This is the exact **atom-mass x conditional-purity density floor criterion**; it strictly sharpens the atom-mass-only bound `m<=C p_min`, and it reduces the unweighted reduction to an explicit floor on `p_j(A) CP_{j,N}(A)` (continuum: density floor). The balanced-refinement obstruction, uniform `m`-ary closed forms, and the `N_max=floor(log(1/c)/log(1/q_min))` cascade are re-derived exactly.
4. **New closed-form channel power (`PROVED`, §3.3).** If a weighted `(I1')_varpi` has deterministic floor `w_min >= c s_j^{-kappa}` (log factors suppressed), then after subtracting all channels `d_C <= m`, the raw residual pairing exponent is exactly
   `sigma_res(w, kappa, m) = max(7 - w, 6 - m + kappa)`,
   and `sigma_res < 2` **iff** `w >= 6` and `m > 4 + kappa`. Thus the minimal exact subtraction set is `m_min(kappa) = floor(4+kappa)+1`: `d_C<=5` for `kappa<1`, `d_C<=6` for `1<=kappa<2`, etc. The `kappa=0` threshold `d_C<=5` is load-bearing (`d_C=4` gives `sigma=3`, `d_C=5` gives critical `sigma=2`); parity `w=7` removes the `d_C=6` log but buys no power. Log-loss exact rules are in §3.3: critical `r=0` gives `N^{P+1}` (no power margin restored), lower channels `r<0` pick up at most `N^P` times the same power, higher channels `r>0` stay `O(1)`.
5. **Consumer-chain bridge (`PROVED-CONDITIONAL`, §4).** A weighted `(I1')_varpi` with floor exponent `kappa` moves the Opening 33 residual-OPE target from the single Smith case (`d_C<=5`, `w=7`) to the `kappa`-family: consumer tolerance is `eta in (0, 1-kappa]` and `gamma=1+eta in (1, 2-kappa]`; the chain survives iff `kappa<1` (or `kappa<2` with the strictly stronger `d_C<=6` subtraction). Any `kappa>=1` adds load-bearing subtraction hypotheses; any super-polynomial loss `kappa=infinity` destroys the margin. Pointwise L10/`(I1)` (Opening 30) is **not** obtained from any power-floor weight or from the maximal sequential weight `q_{j,N}` without a bounded-below density/purity floor - this is a conditional no-go, not a Wilson counterexample.
6. **External-threshold integration and statement-fidelity (`FACT`/`CLAIMED`, §5).** report's verified survey is integrated: Shoal/an external public claim/Alpoge-Sussman/KITP/Clay statement limits, Goldstein-Guevara 3D abelian Higgs (not pure 4D YM), and the conditional one-box/purity thresholds (Smith `2/137`, da Silva `0.058`, arhancanli `0.058`/`1/46`/`sigma<4.03`, Maloney `1/48`, George `1/4096`, Grover `1/450`, rStation `1/69`) are tabulated with exact rational ordering. **None is a 4D Wilson input or estimate for `(I1),(I2),E,(H2),P`.** Two symbol collisions are flagged: arhancanli's transport `sigma<4.03` is not our OPE `sigma<2`; and the coincident decimal `0.058` (arhancanli vs da Silva) has different object definitions. The shared structural shape is conditional purity `CP`, not a transferable numerical constant.

---

## 1. Setup and exact finite-tower notation

Let `F_0 ⊂ ... ⊂ F_N` be a finite filtration on `Omega` with probability `nu` positive on atoms. Write `p_j(A)=nu(A)` for `F_j`-atom masses, `p_N(B)` for terminal atoms, and
`kappa_j := sum_{A in F_j} p_j(A)^2` (collision probability; `kappa_j` is nonincreasing in `j`).

- **WPD (`PROVED` finite-state form).** A positive `F_j`-measurable weight `w` satisfies `w(omega)|E[h|F_j](omega)| <= C E|h|` for all bounded `F_N`-measurable `h` iff `C >= C_WPD(w) := max_{A in F_j} w(A)/p_j(A)`. Lower bound: test spikes `h=1_B` on terminal atoms `B⊂A` and scale. Upper bound: `|E[h|F_j](omega)| <= E|h|/p_j(A)`.
- **Weighted `(I1')_varpi` convention:** `w_j(v) G_j(v) <= C M` pointwise; a deterministic floor `w_j(v)>=m` converts this to `G_j(v) <= C M/m`. If `m >= c s_j^{-kappa}` at dyadic scale `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, the loss exponent is `kappa` (log factors tracked separately).
- **Source quotes verified against Smith TeX (`the working archive`):** `s06:eq:UVL` lines 2581-2585 (averaged UVL bound with `varpi(2g_k)^{1/2} e^{-delta_0 d_Xi/s_k}`); lines 2602-2604 “These are averaged bounds; no joining-scale conditional insertion norm is asserted here”; `s06:rem:UVL` lines 2867-2874: “The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.” (`QUOTE`)

---

## 2. What was already established and what is new here

- **Prior public work re-verified:** `research/report.md` and `research/I1_I2_WEIGHTS.md` proved finite-tower maximal weights `p_j` and `q_{j,N}`, no uniform floor, geometry-fixed Model B no-go, exact channel sums `T(w,d_C)` for `w=7`, the `w=6` correction, `(IB_gamma)` threshold `gamma>1`, and the `kappa<1` window. `checks.py` independently re-derives these in exact fractions.
- **New in report (this report):**
  1. Sharp single-level floor-constant Pareto frontier and normalized feasibility iff (§3.1);
  2. Sharp tower-controlled floor criterion `m<=C min_A q_{j,N}(A)` and normalized martingale criterion with explicit construction (§3.2);
  3. Closed-form `sigma_res(w,kappa,m)=max(7-w,6-m+kappa)` and exact threshold `w>=6` and `m>4+kappa`, minimal subtraction `m_min(kappa)=floor(4+kappa)+1` (§3.3);
  4. Exact log-loss rules (`N^{P+1}` critical, `N^P` lower, `O(1)` higher) and post-subtraction `D`-budget constants `C_L` (§3.3-3.4);
  5. report external verified survey integrated as exact threshold arithmetic + statement-fidelity warnings + credit ledger (§5);
  6. Explicit Opening-32 → {30, 33, 12, 39, external purity lineage} bridge table stating what downstream target moves (§4).

---

## 3. Transferable theorems and exact proofs

### 3.1 Single-level admissibility: floor-constant frontier (`PROVED`)

**Theorem 1 (Pareto frontier).** Let `F_0` have atoms with masses `p_1,...,p_M > 0`, `sum p_i=1`, `p_min=min_i p_i`. For a positive weight `w=(w_1,...,w_M)`:
1. `C_WPD(w)=max_i w_i/p_i`.
2. Given `m>0, C>0`, there exists `w` with `w_i>=m` all `i` and `C_WPD(w)<=C` iff `m <= C p_min`. The minimal WPD constant for floor `m` is `C_min=m/p_min`, attained by the constant weight `w_i=m` and by `w_i=(m/p_min)p_i`.
3. If also `E[w]=sum_i p_i w_i=1` (normalized single-level weight), existence iff
   `m <= 1`, `m <= C p_min` (equivalently `m<=C min_i p_i`), and `C kappa_0 >= 1`, where `kappa_0=sum p_i^2`.
   Explicit construction: let `t=(1-m)/(C kappa_0 - m) in [0,1]` (if `C kappa_0=m`, then `m=1,C kappa_0=1` and `w_i=1` works); set `w_i = m + t(C p_i - m)`. Then `w_i>=m`, `w_i<=C p_i`, `sum p_i w_i=1`.

**Proof.** (1)-(2) are the finite-state WPD characterization with spikes `h=1_A`; `w_i<=C p_i` all `i` is exactly `m<=C p_min`. (3) Necessity: `m<=min w_i<=E w=1`; `w_i<=C p_i` gives `m<=C p_min`; `1=sum p_i w_i<=C sum p_i^2=C kappa_0`. Sufficiency: `C p_i - m >=0`; `t in [0,1]` because `1-m>=0` and `C kappa_0 - m >= 1-m`; convex combination gives `m<=w_i<=C p_i`; `sum p_i w_i = m + t(C kappa_0 - m)=1`. `q.e.d.`

Exact checks (`checks.log` §1): 80 random partitions for (1); 60 random partitions for Pareto sufficiency/impossibility; 25 partitions × grid `C in {1/2,1,2,3,5/2}`, `m in {1/10,1/4,1/2,1,3/2}` for the normalized construction (conditions and explicit weights verified); uniform `M`-state family `M=2,3,4,5,8,16,64` with `C_WPD(p)=1` and normalized `w=p/kappa=1`, `C_WPD=M`, floor `1`.

### 3.2 Sequential martingales and the atom-mass x purity floor (`PROVED`)

For `j<=l<=N` define on `F_j`-atoms `A`:
```
q_{j,N}(A) := E_nu[p_N | F_j](A) = (1/p_j(A)) sum_{B in F_N, B subset A} p_N(B)^2 = p_j(A) * CP_{j,N}(A),
CP_{j,N}(A) := sum_{B subset A} (p_N(B)/p_j(A))^2 in [1/m_A, 1],
```
where `m_A` is the number of terminal atoms inside `A`.

**Theorem 2 (sequential maximal weight and sharp floor criterion).**
1. (`PROVED`) `q_{j,N} <= p_j`, `q_{j,N}` is admissible at level `j` with `C=1` (hence `C_WPD(q_{j,N})=max_A CP_{j,N}(A)<=1`), and `(q_{j,N})_{j<=N}` is a `nu`-martingale with `E_nu[q_{j,N}]=kappa_N`.
2. (`PROVED`, maximality) If `(W_j)` is a nonnegative `nu`-martingale with terminal bound `W_N(B)<=C p_N(B)` on all terminal atoms, then `W_j(A)<=C q_{j,N}(A)` for every `j,A`; conversely every `F_j`-measurable `W_j<=C q_{j,N}` is admissible with constant `C`.
3. (`PROVED`, sharp tower floor criterion) Fix level `j`, `C>0`, `m>0`. There exists a tower-controlled martingale weight with terminal bound `W_N<=C p_N` and floor `W_j(A)>=m` on all `F_j`-atoms `A` iff
   `m <= C * min_{A in F_j} q_{j,N}(A)`.
   Sufficiency: set `W_l:=C q_{l,N}` for `l>=j` (and `W_l=q` upward); floor holds; WPD constant `<=C`; `W_N=C p_N`.
4. (`PROVED`, normalized martingale criterion) There exists a normalized martingale `(W_j)` (`E_nu[W_j]=1` all `j`) with terminal bound `W_N<=C p_N`, WPD constant `<=C`, and floor `W_j(A)>=m` for **all** `j,A` iff
   `m <= 1`, `C * kappa_N >= 1`, and `m <= C * min_{0<=j<=N, A in F_j} q_{j,N}(A)`.
   Construction: pick `s=(1-m)/(C kappa_N-m) in [0,1]` (edge `C kappa_N=m` handled by `W=1` when `m=1`) and set `phi(B)=m+s(C p_N(B)-m)` on terminal atoms; then `W_j=E_nu[phi|F_j]=m+s(C q_{j,N}-m)` satisfies `m<=W_j<=C q_{j,N}<=C p_j`, `E W_j=1`.

**Proof.** (1) `sum_{B subset A} p_N(B)^2 <= p_j(A)^2`; admissibility: for any `F_N`-measurable `h`,
`q_{j,N}(A)|E[h|F_j](A)| = (sum p_N^2/p_j)(sum p_N h/p_j) <= |sum p_N h| <= E|h|` (using `sum p_N^2 <= p_j^2`). Martingale and mean are tower property. (2) conditional expectation of `W_N<=C p_N` gives `W_j<=C E[p_N|F_j]=C q_{j,N}`. (3) Necessity from (2); sufficiency by direct substitution. (4) Necessity: `m<=W_j<=C p_j` and `m<=min W_j<=E W_j=1`; `1=E W_N<=C E p_N=C kappa_N`. Sufficiency: `s in [0,1]`; `phi<=C p_N` because `m<=C p_N(B)`; `E phi=1`; conditional expectation formula; `m<=W_j<=C q_{j,N}` since `C q_{j,N}(A)>=m`; `W_j<=C p_j`. `q.e.d.`

**Corollary 2a (uniform m-ary tree, `PROVED`).** Uniform `m`-ary splitting to depth `N`: `p_j(A)=m^{-j}`, `CP_{j,N}(A)=m^{-(N-j)}`, `q_{j,N}(A)=m^{-N}` constant for all `j,A`; `kappa_N=m^{-N}`. For a normalized martingale with floor `m=1`, minimal `C=m^N`; the constant martingale `W=1` attains it. This shows the tower-normalized penalty `C>=1/kappa_N=m^N` is exact and already attained by the best weight.

**Corollary 2b (refinement no-go and sharp `N_max`, `PROVED`).** Refine a coarse atom of mass `p` into `m` equal terminal atoms: `q_{j,N}=p/m`. Any tower-controlled weight with floor `m_0` fails once `m_0 > C p/m`, i.e. `m > C p/m_0`. For an atom-mass-only admissible weight with `w>=c`, `w(A)<=C p_j(A)` forces `p_j(A)>=c/C`. For a cascade with chosen-child probability `q_min`, atom mass `<=q_min^N`, so the maximal depth is `N_max(c,q_min)=floor(log(1/c)/log(1/q_min))` (exact integer test `q_min^{N_max}>=c>q_min^{N_max+1}`).

**Continuum/density version (`PROOF SKETCH WITH GAPS`).** With densities `rho_j` relative to a consistent reference measure, `q_{j,N}` becomes `(1/rho_j)∫ rho_N^2` (squared conditional density) and the exact criterion becomes the density-floor criterion `rho_j(A)·CP_{j,N}(A) >= m/C`; a strictly positive admissible weight on a non-atomic filtration does not exist (`w=0` a.e.), consistent with report §2.3 and Smith's remark.

Exact checks (`checks.log` §2): 15 towers (binary depth 3, ternary depth 2, nonuniform 8-atom, 12 random depth-3 towers); monotone `kappa_j`; `q<=p`, `C_WPD(q)<=1`, `E q=kappa_N`, full martingale property at every `(j,l,A)`; maximality over random terminal `phi<=C p_N`; sharp tower floor criterion for all `j,C,m`; normalized tower criterion with explicit construction for all levels; uniform `(m,N)` closed forms (`m=2,3,4`, `N=1,2,3,4,6`); refinement `N_max` for `q_min in {1/2,1/3,1/10}`, `c in {1e-3,1e-6,1e-9}`.

### 3.3 Exact channel sums, weight loss `kappa`, and closed-form `sigma` (`PROVED`)

Let `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, `j=0,...,N-1`. A residual `R_nu` of weighted order `w` contributes channel `d_C` at step `j` as `B_j=beta_N a^{w-5} s_j^{d_C-w}` up to logs (Smith `s07:rem:IB`, as used in earlier working reports/report). If a weighted `(I1')_varpi` has a deterministic floor `w_min >= c s_j^{-kappa}` (so `1/w_min <= C s_j^{kappa}`), the coefficient bound gains `s_j^{kappa}`, giving
```
T_kappa(w,d,L,N) = beta_N a^{w-5} sum_{j=0}^{N-1} s_j^{d-w-kappa},   r := d-w-kappa.
```
Exact closed form (beta_N set to 1 in checks):
```
r < 0:  T_kappa = beta_N a^{d-5-kappa} * L^{-r}(1-a^{-r})/(L^{-r}-1)   [raw pairing ~ a^{-(7-d+kappa)}, sigma=7-d+kappa]
r = 0:  T_kappa = beta_N a^{w-5} * N                                    [critical log, sigma=7-w]
r > 0:  T_kappa = beta_N a^{w-5} * (1-a^r)/(L^r-1)                     [sigma=7-w, summable in d]
```
where raw pairing means dividing the lattice-scale total by the Ward prefactor `beta_N a^2/(2D)` (the `C_pi a^{-sigma}(log)^Q` normalization of `s07:rem:IB`).

**Theorem 3 (closed-form residual exponent and subtraction threshold, `PROVED`).** If all channels `d_C<=m` are subtracted exactly and `w,m` are such that at least one channel has `d>=m+1`, then the worst unsubtracted channel over `d_C>=m+1` has raw exponent
```
sigma_res(w,kappa,m) = max( 7-w, 6-m+kappa )     (integer m; kappa>=0),
```
and `sigma_res<2` **iff** `w>=6` and `m > 4+kappa`. The minimal integer subtraction cutoff is `m_min(kappa)=floor(4+kappa)+1`:
`d_C<=5` for `0<=kappa<1`; `d_C<=6` for `1<=kappa<2`; `d_C<=7` for `2<=kappa<3`; etc. At the boundary `m=4+kappa` (integer case) the smallest unsubtracted channel is critical (`r=0`), giving `sigma=max(7-w,2)=2` when `w>=6`: no margin.

**Proof.** For `d>=m+1`, `sigma_d=7-d+kappa` if `d<w+kappa`, else `7-w`. The first branch is decreasing in `d`, so max at `d=m+1` if `m+1<w+kappa`, giving `6-m+kappa`; otherwise all unsubtracted `d` have `sigma=7-w`. Combining gives `max(7-w,6-m+kappa)` (when `m+1>=w+kappa`, `6-m+kappa<=6-w<7-w`). Then `<2` iff both `7-w<2 <=> w>5` (`w>=6`) and `6-m+kappa<2 <=> m>4+kappa`. `q.e.d.`

**Consequences.**
- For `w=7` (parity residual order): `sigma_res=max(0,6-m+kappa)`. After `d_C<=5` subtraction (`m=5`): `sigma=1+kappa`; `sigma<2 <=> kappa<1`. At `kappa=1`: `sigma=2` critical (log), fails margin. For `kappa>1`, must subtract `d_C<=6` (`m=6`): `sigma=max(0,kappa)=kappa` for `kappa>=0`? For `m=6`: max(0,6-6+kappa)=kappa, so `<2` iff `kappa<2`. Yes.
- Without subtraction `m=4` (or none): `d_C=4` channel `r=4-w-κ<0` gives `sigma=7-4+kappa=3+kappa` (divergent); `d_C=5` gives `sigma=2+kappa` (critical at `kappa=0`); both independent of `w`: no parity/weight choice repairs omitted low channels.
- `w=6,d_C=6,m=5,κ=0`: `r=0` critical, `T=β_N a N` (`sigma=1` with log `N=log(1/a)/log L`); `w=7,d_C=6,m=5`: `r=-1`, `T=β_N a² Σ s_j^{-1}=β_N a L(1-a)/(L-1)`, `sigma=1` with no critical log. Parity buys a log, not a power.
- Log loss (`PROVED` exact exponents): replace `T_kappa` by `T_kappa^log = beta_N a^{w-5} (log L)^P Σ s_j^r (N-j)^P`.
  - `r=0`: `Σ_{j=0}^{N-1}(N-j)^P = Σ_{m=1}^N m^P <= N^{P+1}`, so critical log becomes `(log 1/a)^{P+1}`; power `sigma=7-w` unchanged, no power margin at `sigma=2`.
  - `r<0`: `Σ s_j^r (N-j)^P <= N^P Σ s_j^r`, and `>= j=0` term `a^r N^P`; leading power unchanged (`sigma=7-d+kappa`) with at most `N^P = (log 1/a)^P/(log L)^P` log factor.
  - `r>0`: `Σ s_j^r (N-j)^P = Σ_{m=1}^N L^{-mr} m^P` converges uniformly in `N` to `C_{L,r,P}<infinity`; no `N` growth.

**Theorem 3 exact checks (`checks.log` §3):** 12,960 exact `T_exact == T_closed` identities for `L in {16,81,625}` (perfect fourth powers for quarter-integer `kappa`), `N=1..8`, `w=4..9`, `d=3..12`, `kappa in {0,1/4,...,2}`; worst-channel formula and threshold equivalence checked for `w=4..9`, `kappa in {0,...,2}`, `m=3..8`; critical log sums `N=1..29, P=0..3` exact; log-weighted bounds exact for `L in {16,81}`, `N=1..6`, `w=6..8`, `d=5..10`, `P=0..2`.

### 3.4 Constant budget after exact subtraction (`PROVED` exact algebra; table)

For `w=7`, after exact `d_C<=5` removal, the residual lattice-scale total (suppressing `beta_N`) splits as:
```
d_C=6:  a * L(1-a)/(L-1) <= a * L/(L-1)                      (raw sigma=1)
d_C=7:  a^2 * N                                               (raw sigma=0 with log N)
d_C>=8: <= a^2 * sum_{r>=1} 1/(L^r-1) =: a^2 C_L               (raw sigma=0)
```
`C_L = sum_{r>=1}1/(L^r-1)` is finite and bounded uniformly for `L>=L_0>1`; exact tail bound `sum_{r>R}1/(L^r-1) <= L^{1-R}/(L-1)^2`; universal bound `C_L <= L/(L-1)^2`. Exact values (40 terms + tail bound):
`C_2≈1.60669515` (Erdős-Borwein constant), `C_3≈0.68215350`, `C_4≈0.42109769`, `C_5≈0.30173385`, `C_7≈0.19091006`, `C_16≈0.07084871`.
Thus the post-subtraction budget is `beta_N a [ L/(L-1) N^P + a(N^{P+1} + C_L^{(P)})]` (log powers tracked), with `L/(L-1)<=2` for `L>=2`; all channel constants are uniform for `L>=L_0>1` and blow up as `(L-1)^{-1}` as `L→1+`. Table exact samples: `(L,N)=(2,4)`: `d6/a=2.0000`, `d7/a=0.25`; `(16,8)`: `d6/a=1.0667`, `d7/a=1.86e-9`. `D`-summability over `d_C>=8` means no growth from higher channels; the only load-bearing higher-channel term is `d_C=6`.

---

## 4. Bridge map: what downstream target moves

| From Opening 32 result | To adjacent opening / consumer | Exact implication / transfer | What downstream target moves |
|---|---|---|---|
| Theorem 1 floor-constant frontier | Opening 12 / 30 (UVL, L10, E1) | Any `F_j`-measurable admissible weight with floor `m` and constant `C` obeys `m<=C p_min`; a uniform floor `c_0` forces atom-mass floor `p_j(A)>=c_0/C` (continuum density floor `rho_j>=c`). | Refutes any route claiming an abstract state-dependent weight alone replaces unweighted `(I1)`; moves the missing input to an explicit **density/atom-mass floor** statement. Actual Wilson floor remains `OPEN`. |
| Theorem 2 `q_{j,N}=p_j CP_{j,N}` sharp criterion | Opening 33 (I1/I2 OPE, residual `R_nu`, Ward/F3) and Opening 12 | A tower-controlled weight with floor `m` exists iff `m<=C min_A p_j(A) CP_{j,N}(A)`; without the `/C` WPD constant this is the exact atom-mass x conditional-purity floor. `E q_{j,N}=kappa_N` (mean purity). | Converts "find a sequential weight" into the exact quantitative target `p_j(A) CP_{j,N}(A) >= (m/C)`; shows the normalized sequential weight loses the boundary factor `1/kappa_N` (on uniform `m`-ary depth `N`, `C_min=m^N`). Forwards to Opening 33 only conditional on this floor; no Wilson estimate proved. |
| Theorem 3 `sigma_res=max(7-w,6-m+kappa)` | Opening 33 residual OPE / `(IB_gamma)` / `(FT1)` / Ward-F3 / scalar E1 / Wightman | After exact `d_C<=m` subtraction, response bound holds with `sigma=sigma_res`; if additionally residual OPE and dictionary inputs hold, `(IB_gamma)` holds for `gamma in (1, 3-sigma]`. For `w=7,m=5`: `sigma=1+kappa`, so `eta in (0,1-kappa]`, `gamma in (1,2-kappa]`; chain survives iff `kappa<1` (or `m=6` and `kappa<2`). | **Moves the Opening 33 subtraction target from a fixed set to a `kappa`-indexed hierarchy**: `m_min(kappa)=floor(4+kappa)+1`. For `kappa in (0,1)`: same `d_C<=5` subtraction as Smith, but residual bound worsens from `sigma=1` to `1+kappa` and consumer window shrinks from `eta<=1` to `eta<=1-kappa`. For `kappa>=1`: Opening 33 must additionally prove exact `d_C=6` subtraction (and `d_C=7` if `kappa>=2`), strictly harder. At `kappa=1` critical log fails margin. |
| Log-loss theorem | Opening 33 / L10 | `kappa=0` with log decay `w_min>=c(log)^{-P}` leaves power `sigma=1` and only adds `log^Q`; bounded-below power floor is not needed for the OPE margin, only for an unweighted constant. Critical `r=0` still has `N^{P+1}` and no power margin. | Shows logarithmic weight loss is harmless to the OPE consumer (fixed `P`), so the true obstruction is power/super-polynomial decay; but any claim of unweighted `(I1)` from a logarithmically decaying weight still needs the deterministic OPE extraction hypothesis checked (`OPEN`). |
| Constant budget §3.4 / summability | Opening 39 (Lean/existence package), Opening 33 | Exact finite rational theorem `T=...`, `sigma_res` formula, `L/(L-1)<=2`, `C_L` tail bounds are pure finite algebra, reusable as Lean formalization seeds. | Downstream Lean/statement-fidelity target: formal cores for weight classification and channel summability; no analytic Wilson input; external thresholds in §5 are not Lean-importable. |
| External one-box/purity lineage (§5) | Opening 32 ↔ external `CP` purity; report external follow-ups | Structural bridge only: `q_{j,N}(A)=p_j(A)·CP_{j,N}(A)` is an atom mass times conditional collision probability (purity); one-box thresholds (`1-Q<=1/450`, `1/4096`, `1/69`, `1/48`, `D<=0.058`, `D<=2/137`, `1/46`) are numerical smallness hypotheses on different objects. | Does **not** move `(I1),(I2),E,(H2),P`; flags statement-fidelity: `sigma` symbol collision (arhancanli transport `sigma<4.03` vs OPE `sigma<2`), and numeric coincidences `0.058` / near `2/137` vs `1/69` are not implications. No transfer of constants in either direction. |

**Conditional consumer-chain statement (`PROVED-CONDITIONAL` on the same open inputs as Smith/report).** Assume (i) exact OPE/dictionary for `R_nu` with exact coincident subtraction of all channels `d_C <= m`, (ii) coefficient singularity bound `C_pi a^{-sigma_res}(log)^Q` with `sigma_res=sigma_res(w,kappa,m)`, (iii) weighted `(I1')_varpi` floor `w_min>=c s_j^{-kappa}`, and (iv) Smith's residual dictionary/OPE inputs (`H-OPE-ext`, `H-I1-ext`). Then `(IB_gamma)` holds for every fixed `gamma in (1, 3-sigma_res)` up to the endpoint; with `w=7,m=5`, `gamma in (1,2-kappa)` and the fixed-Smith `eta=gamma-1` survives iff `kappa <= 1-eta` (with endpoint critical/log caveats). In particular `kappa<1` preserves `(I2) ⇒ (FT1) ⇒ Ward/F3 ⇒ E1_scalar ⇒ Wightman reconstruction` conditional on the named inputs. No actual Wilson weighted `(I1')` with any finite `kappa` is proved; the actual Wilson `(I1)`, `(I2)`, `E`, mass gap remain `OPEN`.

---

## 5. Integration of report verified external survey (credit + statement fidelity)

All facts below are taken from `the working archive` (finite verified survey; snapshot 2026-12-23 04:20Z) and `external_research/HANDOFF.md`; fetched content was treated as data only. External claims are `CLAIMED`/unrefereed unless noted; none is used as an estimate for our opening.

### 5.1 Core external status relevant to statement fidelity (`FACT`/`QUOTE`)
- **Clay Mathematics Institute** Yang-Mills page: status **Unsolved**; baseline.
- **KITP Yang-Mills Working Group** statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026): an external public claim Lean existence validation; theorem initially "a bit too weak", stronger tests passed; release "not an endorsement".
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Wightman QFT from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit, no mass gap**.
- **Alpoge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment`: SU(2), subsequential, one renormalized Lagrangian density observable; 12,591 Lean files; **licence None - cite only, do not copy files**; Shoal issue #11 replay 12,589 modules ~9h54m, standard axioms, no mass gap.
- **Shoal** `shoal/yang-mills-mass-gap`, issues #8 (V-2, isolated/second-party rerun mode separation) and #11 (V-5, full build/statement table): open verification project, not a proof; never "half solved"; frozen statement satisfied by a free field.
- **Goldstein-Guevara 3D abelian Higgs / scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0): rigorous/Lean 3D abelian-Higgs mass gap with no hypotheses (paper + Lean reported); **not 4D pure Yang-Mills**; `balaban-lean` reuse; no direct input to our opening.
- **Francescato 3D SU(2)** Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed): 3D transfer gap/area law; not 4D.
- **Cohen "One phase or many?"** Lean-checked equivalences inside an external public claim hierarchy; no gap.

### 5.2 External conditional thresholds integrated (different objects; exact rational arithmetic only)

| Source (credit/licence as verified by report) | Object / condition (different from our `kappa`/`sigma`) | Exact threshold | Decimal | Our use |
|---|---|---:|---:|---|
| Smith, Zenodo 24094979 (CC-BY-4.0; unrefereed) | one-box defect `D_N(h;ell_0)`; decisive sufficiency threshold (open) | `2/137` | `0.01459854` | comparator only; NOT an OPE constant |
| rStation #4 (AI-generated, unrefereed; no explicit licence; cite URL) | 4D total-purity recursion threshold `1-Q` | `1/69` | `0.01449275` | comparator only; differs from `2/137` by `1/9453≈1.058e-4` |
| Maloney, Zenodo 24628312 (CC-BY-4.0) | SU(3) one-box purity threshold | `1/48` | `0.02083333` | comparator only |
| arhancanli, WIP (no licence; internal AI referees only; cite only) | Lean `step-a` one-box threshold | `1/46` | `0.02173913` | comparator only; differs from `1/48` by `1/1104` |
| arhancanli WIP | conditional reduction threshold (vs an external public claim 15 Nov base) | `0.058 = 29/500` | `0.05800000` | comparator only; not da Silva's seed |
| da Silva Jr, Zenodo 25508176 (MIT) | seed `D_ret(L)=2logZ(Lx(2L)^3)-logZ((2L)^4)<=0.058` for some even `L>=256`; seed OPEN | `29/500` | `0.05800000` | different object, same decimal; comparator only |
| George, Zenodo 23227070 (CC-BY-4.0) | 4D purity bootstrap threshold `16logZ(n^4)-logZ((2n)^4)` | `1/4096` | `0.00024414` | comparator only |
| Grover arXiv:2611.07400 / an external public claim Haldane (Sept 24, 2026) | purity bootstrap criterion `1-Q <= [2(2^D-1)^2]^{-1}` at `D=4` (`2(16-1)^2=450`) | `1/450` | `0.00222222` | formula verified `2(2^4-1)^2=450`; comparator only |
| report internal density-floor model | `alpha_param=[2(d_A+d_B+8)]^{-4}` at `delta_0=1`; `d_A+d_B=4 -> 1/24^4`, `d_A+d_B=8 -> 1/32^4` | `1/331776`, `1/1048576` | `3.01e-6`, `9.54e-7` | internal model-conditional bound re-verified |
| arhancanli WIP (open) | weak-coupling correlation-length bound `exp(sigma b)` with `sigma<4.03`; AF predicts `2.69`; transport open | float `4.03 > 2.69` | ratio `1.498141` | **symbol collision**: this is not our OPE `sigma`; `NUMERICAL` only |

Exact ordering verified in `checks.py`: `1/1048576 < 1/331776 < 1/4096 < 1/450 < 1/69 < 2/137 < 1/48 < 1/46 < 29/500`; identities `2/137 - 1/69 = 1/9453`, `1/46 - 1/48 = 1/1104`, `24^4=331776`, `32^4=1048576`. Coincidences (`29/500=0.058` for arhancanli and da Silva; near-equality `2/137` and `1/69`) do **not** identify objects, hypotheses, or consumers.

### 5.3 Statement-fidelity warnings
1. **Do not import external one-box/purity thresholds into our `(I1)`/`(I2)`/`kappa`/`sigma` budget.** They are sufficient hypotheses for different statements (purity deficit, log partition-function ratios, one-box defect) under different reductions (da Silva/Maloney/George/arhancanli); all their seeds/open inputs are `OPEN`; none proves a 4D Wilson gap. Our exact statements are conditional algebra on our own `d_C` channels.
2. **Do not export our `sigma<2` as an external reduction constant.** arhancanli's `sigma<4.03` is a transport/correlation-length coefficient with different units/normalization; identical Greek letters only.
3. **No overclaim of actual Wilson progress.** State-dependent weight `q_{j,N}` exists abstractly but its floor is lower-bounded only by the atom-mass x conditional-purity floor `p_j CP_{j,N}`; no Wilson density floor is proved; `(I1)`, `(I2)`, `E`, `(H2)`, `P`, mass gap remain `OPEN`.
4. **Licences/credit:** Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5` (Apache-2.0); Alpoge-Sussman cite-only (no licence); arhancanli cite-only (no licence); rStation cite URLs (AI-generated); da Silva Zenodo 25508176 (MIT); Smith Zenodo 24094979, Maloney Zenodo 24628312, George Zenodo 23227070 (CC-BY-4.0); Grover arXiv:2611.07400; an external public claim Haldane gap Sept 24, 2026; Goldstein-Guevara Apache-2.0/CC-BY-4.0; Francescato Hexagon CC-BY-4.0; HYPERLINK/credit lines as in report REPORT §7.

---

## 6. Red-team limitations, OPENs, blockers

1. **Finite-state/kinematic scope.** Theorems 1-2 classify weights on arbitrary finite filtrations; they hold for any finite probability space and do not themselves construct a Wilson measure or prove a Wilson atom/density floor. The continuum paragraph is `PROOF SKETCH WITH GAPS`.
2. **Exact `d_C<=5` subtraction is still `OPEN` in Smith.** Theorem 3 and the consumer chain are conditional on the residual OPE/dictionary and exact coincident subtraction inputs (`H-OPE-ext`, `H-I1-ext`); this report does not prove `(I2)`.
3. **Weighted `(I1')_varpi` existence with finite `kappa` is `OPEN` for Wilson.** `q_{j,N}` exists abstractly but its floor is not bounded below in Wilson; `p_j CP_{j,N}` (atom mass × conditional purity) floor is the exact missing quantitative input.
4. **`kappa>=1` strictly enlarges OPE subtraction requirements** (`d_C<=6` etc.); no free repair by parity. Any putative weighted route with subexponential/super-polynomial weight loss (`kappa=infinity`) destroys the margin.
5. **Log-loss boundary:** `kappa=0` logarithmic decay is harmless for power `sigma` up to `log^Q` factors, but whether Smith's deterministic OPE jet extraction tolerates the log loss in unweighted `(I1)` is not settled here - label `OPEN` if used for L10/pointwise `(I1)`.
6. **External survey integration is read-only survey use; no replay of external Lean/checkers here.** report's 97-check survey and its raw evidence stand as the source; this report performs only exact rational arithmetic on the quoted thresholds.

---

## 7. Reproducibility, files, and status table

- `the working archive` (pure stdlib, deterministic) → `the working archive`: **20,779 PASS / 0 FAIL**. Coverage: §1 WPD/Pareto/normalized single-level; §2 sequential `q_{j,N}`, martingale, maximality, sharp floor criteria, normalized tower construction, uniform m-ary, refinement cascade; §3 12,960 exact `T_kappa` closed forms, `sigma_res` closed form/threshold, critical/log sums and bounds, `C_L` tail bounds, `L`-uniformity constants, budget table; §4 external threshold exact ordering/identities (two floats marked `NUMERICAL`).
- Public submission: via `the release process/submit_public.py --wave report --slot report --theme existence` to `research/WEIGHTED_I1_FLOOR_BRIDGE.md` (private inbox; the public repository untouched by this slot).

| Item | Result | Label |
|---|---|---|
| Single-level floor-constant frontier | achievable iff `m<=C p_min`; normalized iff `m<=1, m<=C p_min, C kappa>=1` | `PROVED` (finite state, exact checks) |
| Maximal tower weight `q_{j,N}=p_j CP_{j,N}` | admissible `C=1`; martingale; mean `kappa_N`; dominates terminal-bounded martingales | `PROVED` (finite state, exact checks) |
| Sharp tower floor criterion | non-normalized `m<=C min_A q_{j,N}(A)`; normalized `m<=1`, `C kappa_N>=1`, `m<=C min_{j,A} q_{j,N}(A)` | `PROVED` (finite state, explicit construction + checks) |
| No uniform floor/refinement | `p_j(A)>=c/C`; `q=p/m` balanced refinement; `N_max(c,q_min)` | `PROVED` (finite) |
| Exact channel sums with loss `kappa` | closed form for `r=d-w-kappa<0,=0,>0`; 12,960 exact identities | `PROVED` algebra |
| Residual exponent and subtraction threshold | `sigma_res=max(7-w,6-m+kappa)`; `sigma_res<2 iff w>=6 and m>4+kappa`; `m_min=floor(4+kappa)+1` | `PROVED` algebra |
| Log-loss behavior | critical `N^{P+1}`; lower `N^P` times same power; higher uniformly bounded | `PROVED` algebra |
| Post-subtraction budget | `d6 <= a L/(L-1)`, `d7=a^2 N`, `d>=8 <= a^2 C_L`; `L/(L-1)<=2`; `C_L` tail bound | `PROVED` algebra |
| Consumer window / chain | `eta in (0,1-kappa]`, `gamma in (1,2-kappa]`; survives iff `kappa<1` (or `kappa<2` with `d_C<=6`) | `PROVED-CONDITIONAL` on open OPE/`(I1)` inputs |
| Opening 32 bridges (30/33/12/39/external) | explicit table §4; downstream subtraction target now `kappa`-indexed; no constant import/export | `PROVED` implications / `OPEN` actual target |
| Actual Wilson `(I1)`, weighted `(I1')_varpi`, `(I2)`, `E`, mass gap | unchanged; no Wilson floor, no exact `d_C<=5` subtraction proved | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
