# Principal-box bridge v2: exact margin-rate inversion, certified margin sensitivity, and consumer-DAG interface

## Integrator card

- **Campaign / role:** Principal-box limit campaign · Bridge/Consumer 1 (B1).
- **Exact claims and labels:**
  - Lemma B1-5 (exact margin-rate inversion `x_m = Phi_*^{-1}(e^{-m}/C_*)`, strict monotonicity of `Phi_*`, unique threshold margin for every target dyadic gap rate `m > log(3425/3416)`, certified margin-rate table): `PROVED` (exact algebra + certified Decimal enclosures).
  - Lemma B1-6 (certified margin sensitivity `R(x)-R(c) >= 1857(c^2-x^2)/(ell_0 Phi_*(c))` for `0<x<c`, from `Phi_*'(t) >= 3740(1-54c)t`): `PROVED` (exact derivative estimate + certified enclosures).
  - Corollary B1-7 (strict-margin gap floor `E_(k) >= log(k/(e^x-1))/s` for `X_cont(s) <= x < c`; route dominance `(CTL)_s & X_cont(s)<c => limsup_N X_N(s)<c`): `PROVED` / `PROVED-CONDITIONAL` on `(CTL)_s`.
  - Bridge DAG v2 (71 nodes, 25 hyperedges, acyclicity, no back-edge, mass-gap route/mass-gap routeI/existence separation, exact inclusion-minimal frontiers, new strict-margin nodes): `PROVED` finite graph algebra.
- **Scope:** all new results are exact algebra/order theory or conditional consumer bridges for abstract positive transfer operators and the fixed coarse torus. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, `(H2)_diag`, `BP_loc`, the mass gap and Clay remain `OPEN`.** No 2D, finite-group, abstract-spectrum or conditional result is presented as an actual-Wilson proof.
- **Authoritative constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4`; `a_*=log(1/delta)=9.0108523115021573`; `2/137=0.0145985401459854`; `C_*=1708/25=68.32`; `C_*(2/137)=3416/3425`; `log(3425/3416)=0.00263119578786518`; `Phi_*(c)=2.7942523523224948e-5`; `R(c)=log(1/(C_* Phi_*(c)))=6.261158339362721`; `p_8=(32/63)^8/64=6.923017938763898e-5`, `R(p_8)=7.396678162178028`; `p_15=(32/63)^(15/2)/64=9.713835453504166e-5`, `R(p_15)=6.718645832520724`; `x_*=0.002711571818314235`; `R(c/2)=7.648837960586485`; `R(c/4)=9.035825543381179`; `R(c/8)=10.42246666258728`; `R(c/16)=11.80893443948042`; sensitivity safe factor `1857`.
- **Files:** `REPORT.md` (this note); `checks.py` -> `checks.log` (**41 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files); `bridge_dag_v2.json` (71-node graph/frontiers/route dominance); `margin_rate_table.json` (certified margin and target-rate tables); `missing_hypotheses_v2.json` (minimal frontier register).
- **One-line public summary:** Exact inverse margin-rate tradeoff, certified sensitivity of the dyadic gap rate to single-box strict margin, and an updated machine-checked consumer bridge from principal-box trace limits to Smith E and the mass gap, with all actual-Wilson inputs explicitly open.
- **Opening exploited:** the preceding principal-box bridge DAG (single-time trace trichotomy, explicit gap floor, Hilbert-Schmidt + Schatten-`p` conversion, consumer constants), the consumer-ready theorem-card contract, the exact equality-boundary counterexample, and the accepted principal-box dossier constants/errata. Result: a quantitative consumer interface `margin x <-> gap rate m` and bridge DAG v2. Ledger status change: the principal-box consumer bridge (bridge from principal-box limits to `(B_tun)`, Smith `E`, `(H2)` and the mass gap with constants) is refined from a three-route conditional bridge with fixed constants to a conditional bridge with an exact margin-rate inversion law, certified sensitivity, target-rate table, and verified route dominance; no actual-Wilson analytic input is closed.
- **Ledger item moved:** the principal-box consumer bridge (`(B_tun)`/Smith `E`/`(H2)`/mass-gap constants).

---

## 0. Verdict at a glance

1. **Exact margin-rate inversion (`PROVED`).** For a single-box trace margin `x=X_cont(s) in (0,c]`, the certified dyadic gap rate available from the universal dilation bound is every `m < R(x)/ell_0`, where
   \[
   R(x)=\log\frac{1}{C_*\Phi_*(x)},\qquad
   \Phi_*(x)=2\sum_{i=0}^3 2^{3-i}\log\!\left(1+(e^{3^i x}-1)^2\right).
   \]
   `Phi_*` is strictly increasing on `(0,infty)`, so `R` is strictly decreasing; for every target `m>log(3425/3416)` there is a unique threshold margin
   \[
   x_m=\Phi_*^{-1}\!\left(\frac{e^{-m}}{C_*}\right)\in(0,x_*),\qquad R(x_m)=m.
   \]
   A strict margin `x<x_m` certifies the target rate `m/ell_0`; at `x=x_m` only rates strictly below `m/ell_0` are available. In particular: the cap `x<=c` guarantees every `m<R(c)=6.261158339...`; the strict margin `x<c` guarantees `m=R(c)`; and every `m>R(c)` needs a quantified strict margin below `x_m<c` (e.g. `m=7.396678162...` has `x_m=p_8=6.92301794e-5`, and `m=8,10,12,16` have `x_m=0.41953c, 0.15439c, 0.05681c, 0.00769c`).
2. **Certified margin sensitivity (`PROVED`).** For `0<x<c`,
   \[
   R(x)-R(c)\;=\;\log\frac{\Phi_*(c)}{\Phi_*(x)}
   \;\ge\;\frac{1857\,(c^2-x^2)}{\ell_0\,\Phi_*(c)},
   \]
   proved from the exact derivative lower bound `Phi_*'(t) >= 3740(1-54c)t` on `(0,c]`. Thus cutting the margin from `c` to `c/2` certifies at least `0.7427/ell_0` extra rate (actual gain `1.3877/ell_0`); cutting to `p_8` certifies at least `0.6718/ell_0` (actual `1.1355/ell_0`); cutting to `c/4` certifies at least `0.9284/ell_0` (actual `2.7747/ell_0`). The exact rate `R(x)` from the table is always at least as strong as this simple lower bound.
3. **Strict-margin gap floor (`PROVED-CONDITIONAL` on `(CTL)_s`).** If `X_cont(s) <= x < c`, then `theta_inf(s) <= e^x-1 < delta` and every `k`-th finite limiting excited level obeys
   \[
   E_{(k)}\ge \frac{1}{s}\log\frac{k}{e^x-1}=\frac{A(x)+\log k}{s},\qquad A(x)=\log\frac{1}{e^x-1}\in(a_*,\infty).
   \]
   At `x=c`, `A(c)=a_*=9.0108523115`; at `x=p_8`, `A(p_8)=9.5780390568`; at `x=c/2`, `A(c/2)=9.7040300101`; at `x=c/4`, `A(c/4)=10.3971924496`.
4. **Route dominance (`PROVED` order theory).** If `(CTL)_s` holds at a witness box and `X_cont(s)<c`, then `X_N(s)->X_cont(s)<c`, hence `limsup_N X_N(s)<=X_cont(s)<c`. Therefore the convergence-free finite-`N` route `{limsup_N X_N(s)<c}` logically dominates the one-box route `{CTL_s, X_cont(s)<c}`: the latter is a special convergent case of the former. Conversely, `limsup_N X_N(s)<c` does not require convergence (an oscillating sequence bounded below `c` is an exact witness).
5. **Bridge DAG v2 (`PROVED` finite graph algebra).** The updated 71-node, 25-hyperedge graph remains acyclic with no back-edge from any Wall/consumer/existence node to any principal-box open target/input and no principal-box/B1 edge into mass-gap routeI (`(H2)_diag`, `BP_loc`, `(X_avg)+(BL)`, SDPI), `(I1)/(I2)`, `O4c/L10`, `(SI+)` or continuum/OS existence. Exact inclusion-minimal frontiers: `(B_tun)` has `{limsup_N X_N(s)<c}` and `{CTL_s, X_cont(s)<c}`; `(B_tun)_ray` adds `{KERNEL_HS, SCH_p, FLOOR_N0s, XINF_RAY_LT_C}`; Smith `E` adds `{MAC_PINNING, SMITH_WILSON_MATCH}`; mass-gap route gap adds `{SMITH_DECAY, SMITH_EXIST_HALF}`; mass-gap routeI gap is the disjoint `{H1_COR166, H2_DIAG, DEF44_LIMIT, REGULARITY}`; the new strict-margin nodes have frontier `{CTL_s, XCONT_LT_C}` (closed lemmas) or empty (B1-6 standalone).

---

## 1. Setting and inherited dictionary

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N=floor(N s)`, `s_N=T_N/N -> s`, spatial lattice torus side `2T_N`, and principal-tuned coupling `beta_N`. Let `R_{N,s}=T_{N,s}/||T_{N,s}||` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions with centre decomposition `e in Z_2^3`, excited levels `E_{e,j}^{(N,s)}=-N log r_{e,j}^{(N,s)}`, and ordered indices `j>=j_e` (`j_0=1` neutral, `j_e=0` for `e!=0`). Define
\[
L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}},\qquad
\theta_N(s)=\sum_e L_{e,N}^{(s)}(s_N)=\operatorname{Tr}R_{N,s}^{T_N}-1,\qquad
X_N(s)=\log(1+\theta_N(s)).
\]
These are exact finite-`N` identities (`PROVED` finite algebra). The mass-gap route threshold is
\[
c=\frac1{8192}=2^{-13},\qquad \delta=e^c-1,\qquad
X_N(s)\le c \iff \theta_N(s)\le\delta.
\]
Targets: `(CTL)_s` (all sector traces converge for every `t>0`), `(P)_s` (ordered finite spectral convergence), `(FV-LIM)_s` (`(CTL)_s` plus infinite atoms), `(RG-LIM)` (fixed-coarse exact coarse actions), `(B_tun)` (`exists s>0,N_0` with `X_N(s)<=c` for all `N>=N_0`), Smith `E` (`exists ell_0 in 2M_B N, K` with `D_N(h;ell_0)<=2/137` for all `N>=K`). All actual-Wilson statements remain `OPEN`; the finite dictionary is `PROVED`.

Inherited universal consumer bound (from the PSTS/MAC consumer chain): for every `S>=3` and `x=X_{(2S)^3}(S)`,
\[
D(2S)\le \Phi_*(x)=2\sum_{i=0}^3 2^{3-i}\log\!\left(1+(e^{3^i x}-1)^2\right).
\]
The quoted consumer inputs (`MAC_PINNING`, `SMITH_WILSON_MATCH`, `SMITH_DECAY`, `SMITH_EXIST_HALF`) and the Smith dyadic gap-rate constant `C_*=1708/25` are inherited unchanged and explicitly named in the DAG; they are not proved here.

---

## 2. Lemma B1-5 - Exact margin-rate inversion (`PROVED`)

**Statement.** On `(0,\infty)`, `Phi_*` is smooth and strictly increasing, with positive exact derivative
\[
\Phi_*'(x)=4\sum_{i=0}^3 2^{3-i}\,\frac{(e^{3^i x}-1)e^{3^i x}\,3^i}{1+(e^{3^i x}-1)^2}>0.
\]
Let `x_*` be the unique root of `Phi_*(x_*)=2/137` (`x_*=0.002711571818314...`). Then `R(x)=log(1/(C_* Phi_*(x)))` is strictly decreasing on `(0,x_*)`, with image `(\log(3425/3416),\infty)`, and for every target rate `m>\log(3425/3416)` there is a unique `x_m in (0,x_*)` solving
\[
R(x_m)=m \iff \Phi_*(x_m)=\frac{e^{-m}}{C_*},\qquad x_m=\Phi_*^{-1}\!\left(\frac{e^{-m}}{C_*}\right).
\]
Consequences:
1. If `X_cont(s)<=x` with `0<x<=c`, every dyadic gap rate `m'<R(x)/ell_0` is available. If `X_cont(s)<=c`, every `m'<R(c)/ell_0=6.261158339.../ell_0` is available; if `X_cont(s)<c`, the target `m=R(c)` is also available.
2. For `m>R(c)`, the target rate `m/ell_0` is certified exactly when the strict margin satisfies `X_cont(s)<x_m`, where `x_m<c`. The threshold is sharp: at `X_cont(s)=x_m`, the bound certifies every rate strictly below `m/ell_0` and not `m/ell_0` itself.
3. The feasibility window under the universal Smith threshold is `m>\log(3425/3416)=0.002631195787...`, because `C_* Phi_*(x_*)=3416/3425`.

**Proof.** Positivity of `Phi_*'` follows termwise from `e^{3^i x}-1>0`, `e^{3^i x}>0`, `3^i>0`. Hence `Phi_*` is a strictly increasing `C^1` bijection from `(0,x_*)` onto `(0,2/137)`; since `C_*>0`, `R(x)=-\log C_*-\log\Phi_*(x)` is strictly decreasing and bijective from `(0,x_*)` onto `(\log(1/(C_* 2/137)),\infty)=(\log(3425/3416),\infty)`. The unique inverse `x_m` is as displayed. Item 1 is the inherited consumer bound `D_inf<=Phi_*(X_cont(s))` and the definition of the available rate `m'<log(1/(C_*D_inf))/ell_0`; item 2 is the strict monotonicity `R(x)>m <=> x<x_m`; item 3 follows from `x_m<x_* <=> Phi_*(x_m)<Phi_*(x_*)=2/137 <=> e^{-m}/C_*<2/137 <=> m>\log(3425/3416)`. ∎

### Certified margin and target-rate table (`margin_rate_table.json`)

Margins (`x` is the single-box trace margin `X_cont(s)`):

| margin name | `x` | rate `R(x)` (units `1/ell_0`) | gap-floor constant `A(x)=log(1/(e^x-1))` |
|---|---|---|---|
| `c` | `1.220703125e-4` | `6.261158339362721` | `9.010852311502157` |
| `3c/4` | `9.1552734375e-5` | `6.837214916609864` | `9.298549643014636` |
| `p_15` | `9.713835453504166e-5` | `6.718645832520724` | `9.239325690727790` |
| `p_8` | `6.923017938763898e-5` | `7.396678162178028` | `9.578039056804726` |
| `c/2` | `6.103515625e-5` | `7.648837960586485` | `9.704030010105889` |
| `c/4` | `3.0517578125e-5` | `9.035825543381179` | `10.39719244957131` |
| `c/8` | `1.52587890625e-5` | `10.42246666258728` | `11.09034725955489` |
| `c/16` | `7.62939453125e-6` | `11.80893443948042` | `11.78349825481938` |

Note the ordering: `p_15=9.7138e-5 > p_8=6.9230e-5 > c/2=6.1035e-5`, hence `R(c)<R(p_15)<R(p_8)<R(c/2)` (a larger margin is weaker and yields a lower guaranteed rate). The `p_15` pinning margin is valid for `(B_tun)` but gives a lower rate than the sharper `p_8` margin.

Target-rate inversion (`m` in units `1/ell_0`; `x_m` is the sharp threshold margin; `x_m/c` is its ratio to the mass-gap route cap):

| target `m` | `x_m` | `x_m/c` | threshold below `c`? | note |
|---|---|---|---|---|
| `6.261158339362721` (`R(c)`) | `1.220703125e-4` | `1.000000` | no (equals `c`) | strict `x<c` still certifies `m=R(c)` |
| `6.5` | `1.083462430130651e-4` | `0.887572` | yes | needs strict margin below `x_m` |
| `7.0` | `8.440306674499548e-5` | `0.691430` | yes | |
| `7.396678162178028` (`R(p_8)`) | `6.923017938763898e-5` | `0.567134` | yes | threshold equals the `p_8` pinning margin |
| `8.0` | `5.121234180981687e-5` | `0.419532` | yes | |
| `10.0` | `1.884689588469019e-5` | `0.154394` | yes | |
| `12.0` | `6.934324248269538e-6` | `0.056806` | yes | |
| `16.0` | `9.385226958359644e-7` | `0.007688` | yes | |

Every bracket is certified by bisection with residual `|C_*Phi_*(x_m)-e^{-m}|/e^{-m}<1e-40`; `x_{R(c)}=c` and `x_{R(p_8)}=p_8` to `<1e-40`.

---

## 3. Lemma B1-6 - Certified margin sensitivity (`PROVED`)

**Statement.** For every `0<x<c`,
\[
R(x)-R(c)=\log\frac{\Phi_*(c)}{\Phi_*(x)}
\;\ge\;\frac{1857\,(c^2-x^2)}{\ell_0\,\Phi_*(c)}.
\tag{B1-6}
\]
Equivalently, writing `x=c-eta` (`0<eta<c`), the certified extra dyadic rate over `R(c)/ell_0` is at least `1857 eta(2c-eta)/(ell_0 Phi_*(c))`.

**Proof.** For `0<t<=c` and `i in {0,1,2,3}`, put `b_i=3^i`, `y=b_i t`, `a=e^y-1`. Then `a>=y`, `e^y>=1`, and `1+a^2=2e^{2y}-2e^y+1<=e^{2y}`, so `1/(1+a^2)>=e^{-2y} >= e^{-54c}` (as `y<=27c`). Hence each term of `\Phi_*'` satisfies
\[
4\cdot 2^{3-i}\frac{a e^y b_i}{1+a^2}
\ge 4\cdot 2^{3-i}\,y\,b_i\,e^{-54c}
=4\cdot 2^{3-i}9^i\,t\,e^{-54c}.
\]
Summing with `\sum_{i=0}^3 2^{3-i}9^i=8+36+162+729=935` gives
\[
\Phi_*'(t)\ge 4\cdot 935\,t\,e^{-54c}\ge 3740(1-54c)t
\]
using `e^{-u}>=1-u` for `u=54c>=0`. Integrating from `x` to `c`,
\[
\Phi_*(c)-\Phi_*(x)\ge 1870(1-54c)(c^2-x^2)\ge 1857(c^2-x^2)
\]
(the last inequality is certified: `1870(1-54c)=1857.67... > 1857`). Finally `\log(b/a)>=(b-a)/b` for `0<a<b`, with `a=\Phi_*(x)`, `b=\Phi_*(c)`, gives (B1-6). ∎

| margin `x` | actual gain `R(x)-R(c)` | certified lower bound (B1-6) |
|---|---|---|
| `3c/4` | `0.5760565772` | `0.4332558631` |
| `c/2` | `1.3876796212` | `0.7427243368` |
| `c/4` | `2.7746672040` | `0.9284054210` |
| `p_15` | `0.4574874932` | `0.3632121649` |
| `p_8` | `1.1355198228` | `0.6717787598` |
| `c/8` | `4.1613083232` | `0.9748256921` |
| `c/16` | `5.5477761001` | `0.9864307598` |

The simple bound is designed to be checkable and matches the local derivative scale near `c`; the actual `R(x)` is strictly stronger everywhere and is the recommended consumer value.

---

## 4. Corollary B1-7 - Strict-margin gap floor and route dominance

**Gap floor.** Assume `(CTL)_s` and `X_cont(s)<=x<c`. Then `theta_inf(s)<=e^x-1<delta`. For the `k`-th smallest finite limiting excited level across the eight centre sectors (with multiplicity; `+infinity` if fewer than `k` atoms exist),
\[
k\,e^{-sE_{(k)}}\le\theta_\infty(s)\le e^x-1
\;\Longrightarrow\;
E_{(k)}\ge\frac{1}{s}\log\frac{k}{e^x-1}.
\]
This strictly improves the `X_cont<=c` floor `log(k/delta)/s` for every `x<c`; at `x=x_m` it combines with the inverse table of Lemma B1-5. At `X_cont=c`, `A(c)=a_*` and no zero-energy excited atom can survive (`log 2>c`).

**Route dominance.** Assume `(CTL)_s` and `X_cont(s)<c`. Then `X_N(s)->X_cont(s)<c`, so for `eps=(c-X_cont(s))/2>0` there is `N_0` with `X_N(s)<=c-eps<c` for all `N>=N_0`, and in particular `limsup_N X_N(s)<=X_cont(s)<c`. Thus route R2 `{CTL_s, X_cont(s)<c}` is a special case of route R1 `{limsup_N X_N(s)<c}`. The reverse is false: the sequence `X_N=x_0+1_N(even)/N` with `x_0=c-1/16384` is strictly below `c` for every `N>=20000` with `limsup=x_0<c` but is not convergent. The finite-`N` route therefore needs no limit theorem at all and strictly dominates the one-box convergence route as a consumer certificate; R2 remains useful as a decomposition when convergence is already being proved.

---

## 5. Consumer bridge DAG v2 (`bridge_dag_v2.json`, `checks.py` §C)

The v2 graph contains **71 nodes** (17 closed, 25 open actual-Wilson/named target leaves, 9 named external/restriction leaves, 20 derived consumer nodes) and **25 AND-hyperedges**. New nodes relative to the inherited bridge:

- closed `B1_5_INV` (Lemma B1-5 margin-rate inversion), `B1_6_SENS` (Lemma B1-6 sensitivity), `ROUTE_DOM` (route dominance);
- derived `STRICT_MARGIN_RATE` (quantified strict-margin rate), `GAP_FLOOR_STRICT` (strict-margin gap floor + sensitivity), `SENSITIVITY_BOUND` (standalone certified lower bound);
- edges E22-E25 linking the new closed lemmas to the strict-margin consumer nodes.

**Graph checks (C1-C16, all PASS):**
- C1: 71 nodes, 25 hyperedges, acyclic (Kahn topological order covers all nodes).
- C2: every derived node has an incoming edge; new nodes present.
- C3-C4: no path from any Wall/consumer/existence/new-rate node back into any principal-box open target/input; no principal-box/B1/new-rate node reaches `(H2)_diag`, `BP_loc`, `(X_avg)+(BL)`, SDPI, `(I1)`, `(I2)`, `O4c/L10`, `(SI+)`, literal L10, continuum Schwinger, OPE, Ward, FT, UV stability or containment.
- C5-C6: mass-gap route reaches `Smith E`, `E4_coord`, and (with the named existence/OS inputs) scalar Wightman and the Clay node; mass-gap routeI does not reach mass-gap route/`Smith E`/`(B_tun)`; the mass-gap routeI route and the existence branch do not cross; `O4c/L10` does not reach `Smith E`/`(B_tun)`/`(CTL)_s`.
- C7-C16: exact frontiers and antichain property:
  - `(B_tun)`: `{limsup_N X_N(s)<c}` or `{CTL_s, X_cont(s)<c}`.
  - `(B_tun)_ray`: the two above or `{KERNEL_HS, SCH_p, FLOOR_N0s, XINF_RAY_LT_C}` (with `p<s N_0` for a single-box feed).
  - Smith `E`: each `(B_tun)_ray` route plus `{MAC_PINNING, SMITH_WILSON_MATCH}`.
  - mass-gap route gap: each Smith `E` route plus `{SMITH_DECAY, SMITH_EXIST_HALF}`.
  - mass-gap routeI gap: disjoint `{H1_COR166, H2_DIAG, DEF44_LIMIT, REGULARITY}`.
  - Scalar Wightman: Smith `E` routes plus `{I2, BALABAN_B1B3, BETA_B_REMARK47, READINGS_56}`.
  - New strict-margin nodes: `STRICT_MARGIN_RATE` and `GAP_FLOOR_STRICT` have frontier `{CTL_s, XCONT_LT_C}`; `SENSITIVITY_BOUND` has empty frontier (closed analysis).
- Named quoted/restriction leaves in the Smith `E` frontier are exactly `MAC_PINNING`, `SMITH_WILSON_MATCH`, `FLOOR_N0s`. Actual-Wilson open leaves remain exactly `CTL_s, CTL_ALL_S, P_s, RG_LIM_s, FV_LIM_s, U_tight, INT_CONV, LIMSUP_LT_C, XCONT_LT_C, XCONT_LE_C, XINF_RAY_LT_C, ALIM_MOD_C, KERNEL_HS, SCH_p`, plus the disjoint mass-gap routeI/existence leaves.

**Consumer recipe (single box, strict margin):**
1. Obtain any one of the `(B_tun)` entry routes, or directly a single-box trace convergence `X_N(s)->X_cont(s)` (e.g. `(CTL)_s`) with `X_cont(s)<=x<c`.
2. Look up `R(x)` (or invert a desired target `m` to `x_m` in `margin_rate_table.json`). If `m<R(c)`, the cap `x<=c` suffices; if `m=R(c)`, strict `x<c` suffices; if `m>R(c)`, require the quantified strict margin `x<x_m`.
3. Feed `D_inf<=Phi_*(x)`, the rate `m`, and the named `MAC_PINNING`/`SMITH_WILSON_MATCH`/`SMITH_DECAY`/`SMITH_EXIST_HALF` inputs to obtain Smith `E` and the mass-gap route gap rate `m/ell_0`.
4. No principal-box/bridge node may be cited as `(H2)_diag`, `BP_loc`, SDPI or `X_avg` progress; the mass-gap routeI frontier is disjoint.

---

## 6. Exact checks (`checks.py` -> `checks.log`, 41 PASS / 0 FAIL)

Run from this report's directory: `python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files; writes `checks.log`, `bridge_dag_v2.json`, `margin_rate_table.json`, `missing_hypotheses_v2.json`). Sections:
- **A (17 checks):** exact `c`, `delta`, `a_*`, `C_*`, `2/137`, `Phi_*(c)`, root `x_*`, `R(c)`, `p_8`, `p_15`, derivative identity `4*935=3740`, `Phi_*'(t)>=3740(1-54c)t` on a 20-point grid, derivative formula vs central difference, sensitivity bound on 7 strict margins, safe factor `1870(1-54c)>1857`, `R` ordering `R(c)<R(p_15)<R(p_8)<R(c/2)`, unique target inversion for 8 target rates with residual `<1e-40`, feasibility `x_m<x_*`, strict-margin gap-floor improvement.
- **B (2 checks):** exact `X_N=x_0+1/N<c` iff `N>16384`; oscillating divergent sequence with `limsup<c` (route dominance and strictness).
- **C (16 checks):** DAG v2 acyclicity/counts, derived-node completeness, no-back-edge, mass-gap route/mass-gap routeI/existence separation, exact frontiers for `(B_tun)`, `(B_tun)_ray`, Smith `E`, mass-gap route gap, mass-gap routeI gap, Wightman, new strict-margin nodes, antichain checks.
- **D (1 check):** deterministic JSON artifacts written.

All checks verify finite exact algebra, certified Decimal brackets, finite graph properties and order-theoretic witnesses; they do not prove any actual-Wilson analytic estimate.

---

## 7. Scope, labels, credits and reproducibility

- **`PROVED`:** Lemma B1-5 (monotonicity/inversion algebra and certified brackets), Lemma B1-6 (derivative bound and sensitivity), Corollary B1-7 (strict-margin gap floor conditional algebra, route dominance), graph acyclicity/separation/frontier computation, all exact rational/Decimal constant brackets.
- **`PROVED-CONDITIONAL`:** consumer implications from `(CTL)_s`/`X_cont`/named quoted inputs to `(B_tun)`, Smith `E`, gap floor, rate and mass-gap steps; all actual-Wilson entries remain conditional on explicitly named open leaves.
- **`COUNTEREXAMPLE`:** inherited equality-boundary family (`X_cont=c` with opposite `(B_tun)`), abstract escape/sampling/all-ray families (inherited and rechecked in checks C/B), oscillating limsup witness (new, order theory).
- **`NUMERICAL`:** none new; all numbers are certified Decimal enclosures / exact Fractions.
- **`OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, `(H2)_diag`, `BP_loc`, `(H1)` for all tori, `(I1)`, `(I2)`, literal L10, `(SI+)`, `O4c`/`c2`, Def.-44 limit/regularity, mass gap and Clay.

**Lineage / credits.** Inherited internal results are credited by topic: the finite-`N` dictionary, Laplace reconstruction and shifted-time convergence package; the single-time trace trichotomy, gap floor, Hilbert-Schmidt/Schatten-`p` conversion and consumer constants; the consumer-ready theorem-card contract; the equality-boundary and abstract escape counterexamples; the floor/ray/block-spin geometry; and the existence/OS audit. External context remains only as inherited in those consumer syntheses (an external public claim October package Apache-2.0 existence/subsequence only; Shoal verification protocol; Alpöge-Sussman, Cohen and arhancanli cite-only; 3D comparators adjacent-dimension only). No external code or unlicensed material was copied or used as a proof input. No top-tier/a candidate result or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
