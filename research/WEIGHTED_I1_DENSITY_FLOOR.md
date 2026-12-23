# report - B2 Breach-Independent: Opening 32 (R10 weighted `(I1')_\varpi`)

**Slot:** report · **Role:** B2 Breach-Independent (independent second method) · **Opening 32 / R10:** weighted localized `(I1')_\varpi`, atom-mass density floor, sequential martingales, exact `d_C<=5` subtraction, channel power `sigma`, consumer tolerance window.
**Labels (strict):** `PROVED` = complete elementary proof or exact rational/interval arithmetic checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or algebraic refutation (never a refutation of actual 4D Wilson theory unless stated); `OPEN`.

---

## 0. Bottom line (B2 independent verdict)

1. **Actual 4D SU(2)/SU(N) Wilson status is unchanged and `OPEN`.** No actual-Wilson `(I1)`, weighted `(I1')_\varpi`, density/atom-mass floor, `R_\nu`-frame OPE with coincident subtraction, `(I2)`, `E`, or mass gap is proved or refuted here. All weight/martingale theorems below are finite/abstract probability theorems; the channel power theorem is exact algebra/kinematics conditional on the open extended OPE/dictionary inputs `(H-I1-ext)+(H-OPE-ext)` already isolated in earlier working reports and re-audited in earlier working reports.

2. **Exact atom-mass floor profile and quantile criterion (`PROVED`, abstract finite; new layer-cake formulation).** For `F_{k+1}`-measurable `h` and `F_j`-weights, weighted pointwise domination (WPD) with constant `C` is equivalent to `w(E) <= C nu(E)` on every `F_j`-atom `E`. With the history-weight cap `0<=w<=1`, the maximal admissible value on atom `E` is `min(1,C nu(E))`, and for a prescribed floor `0<c_0<=1`:
   ```
   exists admissible w with w >= c_0 on atom set A  <=>  min_{E in A} nu(E) >= c_0/C.
   ```
   Consequently the maximal `nu`-mass on which floor `c_0` is achievable is exactly `Q(C,c_0)=sum_E nu(E) 1[C nu(E)>=c_0]`; the layer-cake identity `E[w] <= int_0^1 Q(C,t) dt = sum_E nu(E) min(1,C nu(E))` independently reproves report's exact mean bound from the stronger floor profile; and the minimal constant achieving floor `c_0` on some set of mass `>=p` is exactly `C_min(c_0,p)=c_0/t_p` with `t_p=max{t : sum_{E:nu(E)>=t} nu(E) >= p}` (finite partition; on a non-atomic `F_j`, `t_p=0`, `C_min=+infinity`, `Q=0`). Exact rational checks on a fresh depth-3 tree (§2).

3. **Purity-adjusted sequential-martingale floor (`PROVED`, abstract finite; sharpens the floor criterion).** For a nonnegative `nu`-martingale `(W_j)_{j<=N}` with terminal admissibility `W_N(A)<=C nu(A)` on all `F_N`-atoms `A` (equivalently `W_j=E[phi|F_j]`, `0<=phi<=C p_N`), pointwise
   ```
   W_j(A) <= C q_{j,N}(A),   q_{j,N}(A)=E_nu[p_N|F_j](A)=nu(A) CP_{j,N}(A),
   CP_{j,N}(A)=sum_{B subset A, F_N-atom} (nu(B)/nu(A))^2 in [1/m_A,1].
   ```
   The maximal sequential martingale is `W=C q_{j,N}`; a floor `W_j(A)>=c_0` is feasible iff `C nu(A) CP_{j,N}(A) >= c_0`, i.e. the **purity-adjusted atom-mass density floor** `nu(A) CP_{j,N}(A) >= c_0/C`. Since `CP<=1` with equality iff `A` is not split down to level `N`, this is strictly stronger than the atom-mass floor whenever terminal splitting occurs. Exact fresh-tree example: atom `A` with `p_A=3/5`, `CP_{1,3}=1/2`, `q=3/10`: floor `c_0=1/2` needs `C>=5/6` under atom mass but `C>=5/3` under martingale control (ratio `1/CP=2`); atom `B` (`p=2/5`, `CP=45/128`, `q=9/64`) needs `5/16` vs `8/9` (ratio `128/45`). Capped terminal version: maximal is `E[min(1,C p_N)|F_j]`.

4. **CORRECTION to report and B1 report: `E[w_N]=rho(C)^N` is valid for the RELATIVE budget, false for the literal ABSOLUTE budget (`PROVED` abstract; `COUNTEREXAMPLE`).** report §3.2 and report §2 line 96 state that for `0<=w_{k+1}<=w_k<=1` with `w_{k+1}|h_k| <= C M_k` (`M_k=E[|h_k||F_k]`), the sharp minimax law is `E[w_N]=rho(C)^N`, `rho(C)=C` (`C<=1/2`), `1-1/(4C)` (`C>=1/2`). The proof and formula are correct for the **relative** budget `w_{k+1}|h_k|<=C w_k M_k`; for the literal absolute budget the sharp one-step operator is
   ```
   V(w):=inf_{EX<=1} E[min(w,C/X)] = w rho(C/w) = { C, w>=2C;  w - w^2/(4C), w<=2C }.
   ```
   It is concave increasing, and `V(w) > w rho(C)` for `w<1` (where `C/w>C`). At `C=1`, the explicit causal strategy `w_{k+1}=min(w_k,1/X_k)` against the explicit rational adversary `X_0=2` w.p. `1/2` (else 0); then `X_1=4` w.p. `1/4` on the `w_1=1/2` branch and `X_1=2` w.p. `1/2` on the `w_1=1` branch, gives
   ```
   E[w_2] = 19/32 = 0.59375  >  rho(1)^2 = 9/16 = 0.5625.
   ```
   Exact two-step minimax value (convex-envelope reduction to two-point laws): `U_2(1)=inf_{t in (0,1]} [3/4 + t(V(t)-3/4)] = (101-14 sqrt(7))/108 ≈ 0.592217`, attained at `t*=(4-sqrt(7))/3`, with `U_2(1)>9/16` and `U_2(1)<19/32`. Moreover, for any strategy and `C>=1/2`, concavity/Jensen of `V` on `[0,1]` gives `m_{k+1}=E[w_{k+1}] <= V(m_k)`, hence `m_N <= V^N(1)` and `1/V(u)-1/u=1/(4C-u)>=1/(4C)` yields the exact polynomial upper bound
   ```
   E[w_N] <= V^N(1) <= 4C/(N+4C)     (C>=1/2; for C=1: <= 4/(N+4)),
   ```
   e.g. exact `u_1=3/4, u_2=39/64≈0.6094, u_3=8463/16384≈0.5165`, far above the claimed exponential `(3/4)^N`. So the absolute-budget problem is not the `rho(C)^N` exponential law; the two-budget distinction must be kept. If report/B1 intended the relative budget, their proof/formula stand; as literally written they are refuted. This is an abstract weight-game statement, not a Wilson claim.

5. **Exact channel power theorem and subtraction threshold with weight loss `kappa` (`PROVED` algebra/kinematics).** For residual weighted order `w`, channel dimension `d`, scale `s_j=aL^j`, `a=L^{-N}`, and deterministic weight floor `w_j >= c s_j^kappa (log(1/s_j))^{-K}` (unweighted bound degrades by `s_j^{-kappa}(log)^K`), raw pairing after factoring `beta_N a^2/(2D)` is
   ```
   Raw(d,w,kappa) ~ a^{w-7} sum_{j=0}^{N-1} s_j^{d-w-kappa} (log)^P,
   sigma(d,w,kappa) = 7 - min(w, d-kappa)  = max(7-w, 7-d+kappa),
   ```
   with critical logarithm iff `d-kappa=w`. Exact Fraction closed forms verified for `L in {2,3,4,5,7,16}`, `N=1..8`, `w=4..10`, `d=0..12` (4368 sum identities + 4368 prefactor/Q bounds). Classification:
   - `d_C<=5` (including the formal `d_C=0` channel: `sigma=7`; `d_C=1,2,3` vanish by Smith `fiveV_{1,2,3}=0`; report notes `d_C=0` is killed by connected covariance) is the minimal subtraction set for `sigma<2` at `w=7` (for `kappa=0`): leaving `d=5` gives `sigma=2` critical, leaving `d=4` gives `sigma=3`, leaving `d=0` gives `sigma=7`. Unremoved low channels are independent of `w`.
   - After exact `d_C<=5` subtraction, `w=7`: worst `d=6` raw `a^{-1}L(1-a)/(L-1) in [a^{-1},2a^{-1}]`, `sigma=1`; `d=7` raw `N` (similarly `N^{P+1}` with logs); `d>=8` raw `<=1/(L^p-1)<=1`, `sigma=0`. Total raw `O(a^{-1}(log)^Q)`, lattice `O(beta_N a(log)^Q)`, `sigma=1<2`. Full tail over `d>=6` bounded by exact constants (`sum_{p>=1} 1/(L^p-1) <= L/(L-1)^2`; for `L=2`, partial sum p=1..40 = 1.606695152 plus exact tail `2^{-39}` gives certified enclosure `<1.608`).
   - Hypothetical consistent `w=6`: `d=6` gives raw `a^{-1}N` (`sigma=1` with extra log), not `O(1)` (`sigma=2`); confirms earlier working reports/earlier working reports correction of the older `OPE.md` reading; `w>=7` removes only the critical log, not a power. `w>=6` is the power threshold (`w=5` gives `sigma=2` for every finite subtraction).
   - General subtraction cutoff `d_C<=m`: `sigma_max(m,w,kappa)=7-min(w,m+1-kappa)`, so `sigma_max<2` iff `w>5` and `m+1-kappa>5`, i.e. `w>=6` and `m>4+kappa` (subtract at least `d_C<=5+kappa`, integer `m_min=floor(5+kappa)`). With Smith's fixed `d_C<=5` subtraction (`m=5`), the worst `d=6` channel gives `sigma=1+kappa` for `w=7`, so survival is iff `kappa<1`; `kappa=1` is critical (`a`-lattice factor constant `sum_j L^{-2j}=1/(1-L^{-2})`), `kappa>1` fails for this subtraction. For larger finite `kappa`, subtracting higher channels restores a power margin only if `m>4+kappa`; this does not supply the missing subtraction inputs.

6. **QUALIFICATION of the closed endpoint `eta in (0,1-kappa]` (`PROVED` algebra; refinement/erratum to report §0(3)/§2.3, report §3.2, B1 report item 5, B3 report item 5).** With residual/weight log power `Q=P+K` and Smith producer bound `q_j>=1`, the per-step `(IB_eta)` ratio is
   ```
   a s_j^{-kappa-eta} (1+log(1/s_j))^Q / q_j  <=  a^{delta} (1+N log L)^Q / q_j,   delta=1-kappa-eta.
   ```
   For `delta>0`, this is uniformly bounded by an explicit `C_{delta,Q,L}` (analytic bound below), so `(IB_eta)` holds for every `eta in (0,1-kappa)` and every `kappa<1` (also `<=` when log-free `Q=0`). At `delta=0`:
   - if `Q=0`, the ratio is `1/q_j <= 1`, so the closed endpoint `eta=1-kappa` is valid;
   - if `Q>0`, the displayed bound is `(1+N log L)^Q/q_j`, which is not uniformly controlled by `q_j>=1`; in the model `q_j=1` it diverges like `(log(1/a))^Q` (exact rational lower bounds `(1+2N)^Q` for `L=16,N=1..8,Q=1..4`). If `q_j` had a compensating lower bound growing like `(log)^Q`, the endpoint could be restored, but that is an extra hypothesis not in the stated `q_j>=1` input.
   Hence the exact certified window is `eta in (0,1-kappa)` when `Q>0`, and `(0,1-kappa]` when `Q=0` (and `eta in (0,1)` from Smith's `(FT1)`). The final survival verdict `kappa<1 ⇔ some eta>0 exists` is **unchanged**, because for every `kappa<1` the open interval is nonempty; only the closed-endpoint sentence needs the log-free qualification. Also the slot prompt's `eta in (0,1-1kappa]` is read as `1-kappa`; the alternative `1-1/kappa` is empty for viable `0<=kappa<1` (agrees with B3 §0(5)).

7. **Agreement with parallel B1/B3 and prior reports.** Independent methods agree with B1 report and B3 report on: exact admissibility constant `C_WPD=ess sup w/p_j`, maximal atom-mass weight `p_j`, maximal sequential martingale `q_{j,N}=E[p_N|F_j]`, floor criteria `b_j<=C p_j` / `b_j<=C q_{j,N}`, `d_C<=5` subtraction load-bearing, `sigma=7-min(d,w)` at `kappa=0`, `kappa<1` for standard subtraction, literal `varpi` density-floor obstruction (report), and external survey conclusions. **Disagreement:** B1 report (item 6 above, §2 line 96, status table) and report repeat `E[w_N]=rho(C)^N` for the literal absolute budget `w_{k+1}|h_k|<=C M_k`; §0(4) gives the exact counterexample and correct N=2 minimax/polynomial bound. **Qualification:** B1/B3/earlier working reports close the window at `eta=1-kappa` without the `Q=0` log-free condition; §0(6).

8. **External survey / statement-fidelity integration (report verified, labels as in its report; leads only).** No verified external result supplies `(I1')_\varpi`, its density/atom-mass floor, the `R_\nu`-frame OPE/coincident subtraction, `(I2)`, or a 4D gap. `arhancanli/yang-mills-mass-gap` (WIP, **no licence → cite only, do not copy**; latest verified push `8e419872`, 2026-12-23T02:16Z; threshold `0.058`, Lean one-box `1/46`, small box `2x4^3` up to `b<=0.91`, "mass gap NOT proved", internal AI referees only) and da Silva Jr Zenodo `25508176` (MIT; Lean reduction to an **open** seed `D_ret(L)<=0.058` for some even `L>=256`) are conditional finite-box/purity reductions in unrelated chains; the shared decimal `0.058` is not a mathematical identification with Smith's `(I1)`/`(I2)` constants. Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) verify an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) as existence-only (no unique infinite-volume limit, no mass gap), and Alpoge-Sussman `ethanwsussman/Yang--Mills--LLM-experiment` (**no licence, cite only, do not copy**) as SU(2), subsequential, one observable, no mass gap. Credit/URLs in §6. None changes Opening 32 status.

---

## 1. Setup, notation, source anchors

Let `(Omega, F, nu)` be a finite probability space with filtration `F_0 ⊂ ... ⊂ F_N` (extensions to standard Borel/non-atomic noted where used), `A_j(omega)` the `F_j`-atom of `omega`, `p_j(omega)=nu(A_j(omega))`, and `T_{j:l}h=E_nu[h|F_j]` for `F_l`-measurable `h`, `l>=j`. Born coefficients `h_k` are `F_{k+1}`-measurable with averaged bound `nu|h_k|<=eps_k` (Smith `s06:thm:averaged-UVL`); `G_j = sum_{k<j-m_0} T_{j:k+1} h_k`.

**Source anchors (`QUOTE`/locators; read from disk, no fetched content executed):**
- Smith `sec06.tex:2851-2876` (`s06:rem:UVL`): averaged estimate + tower property do not imply the history-weighted joining-scale local norm; "the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact."
- Smith `sec06.tex:2573-2606` (`s06:thm:averaged-UVL`): averaged UVL bound; "These are averaged bounds; no joining-scale conditional insertion norm is asserted here." `sec06.tex:255-282`: `varpi(g)=exp(-c_varpi p(g))`, `p(g)=(log g^{-2})^{p_0}`, `p_0>1`, history-weighted class per scale-`k` large-field cell.
- Smith `sec06.tex:2134-2162` (`s06:lem:births-all`(c)): pointwise birth bound on good set needs large-field envelope/budget `M'`, `a'` (`(H4-lf)` per report/234), omitted in earlier working reports.
- Smith `sec07.tex:2241-2261` (`s07:lem:parity-ward`): order-zero Ward source odd, residual starts `w>=7` (`R_nu=a^7 W_7+...`); first-order even starts `w=6` with extra `L^{j+1-N}`; Ward source `(beta_N a^2/(2D)) a^4 sum_x chi(ax) a^{-7} R_nu(x)`.
- Smith `sec07.tex:2430-2469` (`s07:rem:IB`): remaining channel `d_C` contributes `beta_N a^2 s_j^{d_C-7}` up to logs (`s_j^{-1}` for `d_C=6`), summed `O(beta_N a)`; need residual OPE with coincident subtraction of `d_C<=5` channels, equivalently `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2`; not proved; `R_nu` not in dictionary; `s06:thm:ope` takes `(I1)`.
- report `research/I1_I2_FIX.md` (Model B refinement obstruction; weight-6 correction; conditional repair); report `research/I1I2_OPE.md` (`gamma>1`/`sigma<2`); report/228/230/231/232/233/234; report/285 (read for comparison after independent derivation; B1/B3 noted in §0(7)); report `the working archive` + `external_research/HANDOFF.md` (survey snapshot; credits).

**Notation for channel count.** `s_j=a L^j`, `j=0,...,N-1`, `a=L^{-N}`, `L>1` (integer `L>=2` in checks; constants uniform in `L>=L_0` with factors `L_0/(L_0-1)`). `beta_N` is Smith's terminal coupling. Raw pairing = lattice total normalized by the Ward prefactor `beta_N a^2/(2D)`.

---

## 2. Atom-mass density floor: profile, layer cake, and purity adjustment

### 2.1 Exact WPD constant and floor profile (`PROVED`, abstract finite)

**Theorem 2.1 (WPD classification; independently agrees with report Thm 1.1 / report/228).** For `F_{k+1}`-measurable `h` and nonnegative `F_j`-measurable `w` independent of `h`,
```
C_WPD(w) := sup_{h F_{k+1}-meas, nu|h|>0} ess sup_omega w(omega)|E[h|F_j](omega)| / nu|h|
          = max_{E atom of F_j} max_{omega in E} w(omega)/nu(E),
```
with value `+infinity` if `w>0` on a positive-`nu` diffuse part of `F_j`. Hence `w` is `(C,j)`-admissible iff `w(E)<=C nu(E)` on every `F_j`-atom `E`; maximal is `w*(E)=nu(E)` with `C=1`.

*Proof.* On atom `E`, `|E[h|F_j]|<=nu(|h|1_E)/nu(E)<=nu|h|/nu(E)` gives upper bound; test `h=1_B/nu(B)` for `F_{k+1}`-events `B⊂E` (or `h=1_E/nu(E)` when `F_{k+1}=F_j`) gives `nu|h|=1`, `E[h|F_j]=1/nu(E)` on `E`, attaining `w(E)/nu(E)`. Diffuse part: spikes `1_{B_n}/nu(B_n)` on shrinking events around a density point send ratio to infinity (report Theorem 2.5; report Thm 2.1). `q.e.d.`

**Theorem 2.2 (floor profile and quantile criterion; `PROVED`, finite).** Suppose `0<=w<=1` is `F_j`-measurable and `(C,j)`-admissible (so `w(E)<=min(1,C nu(E))` on each atom `E`), and fix `0<c_0<=1`.
1. For an atom set `A`, there exists such a `w` with `w>=c_0` on `A` iff `min_{E in A} C nu(E) >= c_0`. Maximal weight is `w_max(E)=min(1,C nu(E))`.
2. The exact maximal `nu`-mass covered at floor `c_0` is
   ```
   Q(C,c_0) := sum_{E: C nu(E)>=c_0} nu(E).
   ```
3. For any such `w`, `nu(w>=t) <= Q(C,t)` for all `t in (0,1]`; layer cake gives
   ```
   E[w] = int_0^1 nu(w>=t) dt <= int_0^1 Q(C,t) dt = sum_E nu(E) min(1,C nu(E)),
   ```
   with equality at `w_max`; this is report's exact mean bound plus the pointwise profile.
4. (Quantile inversion) For `p in (0,1]`, define `t_p := max{t>=0 : sum_{E:nu(E)>=t} nu(E) >= p}` (max over atom masses in a finite partition; `t_p=0` if none). Then the minimal WPD constant `C` for which a floor `c_0` is attainable on some set of `nu`-mass `>=p` is
   ```
   C_min(c_0,p) = c_0 / t_p,        and no finite C works iff t_p=0.
   ```

*Proof.* (1) Necessity from `w(E)<=C nu(E)` and `w>=c_0`; sufficiency by `w=w_max`. (2) immediate. (3) `1[t<=C nu(E)]` integrates to `min(1,C nu(E))`. (4) Feasibility at constant `C` is `Q(C,c_0)=sum_{nu(E)>=c_0/C} nu(E)>=p`, i.e. `c_0/C <= t_p` (definition of `t_p` as maximal threshold with mass `>=p`). `q.e.d.`

**Consequences.**
- On a non-atomic `F_j`, every atom has `nu(E)=0`, so `Q(C,c_0)=0`, `t_p=0`, `C_min=+infinity` for every `p>0`,`c_0>0`: no positive floor on positive mass is possible. This recovers the non-atomic no-go of report/228/232/233/283 in quantitative floor-mass form.
- Any refinement introducing atoms/subcells of mass `< c_0/C` makes floor `c_0` infeasible on sets containing them (exact refinement threshold).
- With no cap (`0<=w<=C nu(E)`), replace `Q` by `sum_{nu(E)>=c_0/C}nu(E)` (same set when `c_0<=1` and `C>=c_0`) and mean bound by `C sum_E nu(E)^2`.

**Finite-tree exact certificate (fresh depth-3 tree, not the report example).** Atoms:
`F_1`: `A=3/5`, `B=2/5`; `F_2`: `A1=1/5`, `A2=2/5`, `B1=1/10`, `B2=3/10`; `F_3`: `A11=1/10`, `A12=1/10`, `A2=2/5`, `B11=3/40`, `B12=1/40`, `B21=1/10`, `B22=1/5`. Computed exactly (`tables/tree_purity_martingale.csv`):
- `p` vs `q_{j,3}=E[p_3|F_j]`: `A`: `p=3/5`, `q=3/10`, `CP=1/2`; `B`: `p=2/5`, `q=9/64`, `CP=45/128`; `A1`: `1/5, 1/10, 1/2`; `A2`: `2/5, 2/5, 1` (unsplit equality); `B1`: `1/10, 1/16, 5/8`; `B2`: `3/10, 1/6, 5/9`; level 0: `q_{0,3}=kappa_3=189/800`.
- `E[q_{1,3}]=E[q_{2,3}]=kappa_3=189/800`; `p_1,p_2` strict supermartingale under splitting (`E[p_{j+1}|F_j](A)=p_j(A) CP_{j,j+1}(A)`); `q_{j,3}<=p_j`; equality iff unsplit.
- All `3^7=2187` terminal vectors `W_3(B)=c_B p_3(B)`, `c_B in {0,1/2,1}`, averaged backward satisfy tower identities and domination `W_j(A)<=q_{j,3}(A)` (and `<=p_j(A)`); maximal `W_3=p_3` gives `W_j=q_{j,3}`.
- Floor profile example on `F_2` masses `{1/5,2/5,1/10,3/10}`: `Q(2,1/2)=7/10` (`C nu=4/5,2/5,3/5,1/5`; atoms `2/5,3/10` qualify), while the layer-cake mean bound is `sum nu min(1,2nu)=3/5` and Markov's bound `min(1,(3/5)/(1/2))=1` is strictly weaker than `Q=7/10`. For `p=3/5`, floor `c_0=1/2`: `t_{3/5}=3/10`, `C_min=5/3`; exact feasibility checks across `C in {1/2,1,2,3}`, `c_0 in {1/4,1/2,3/4}`, `p in {1/5,1/2,3/5,7/10,9/10}` match `Q(C,c_0)>=p` (`tables/atom_mass_floor_profile.csv`).

### 2.2 Sequential martingale envelope and purity-adjusted floor (`PROVED`, abstract finite)

**Theorem 2.3.** Fix terminal depth `N`. Let `(W_j)_{0<=j<=N}` be nonnegative `F_j`-measurable with `W_j=E_nu[W_N|F_j]` (a `nu`-martingale) and terminal admissibility `W_N(B)<=C p_N(B)=C nu(B)` for all `F_N`-atoms `B`.
1. For every `j` and every `F_j`-atom `A`,
   ```
   W_j(A) = (1/nu(A)) sum_{B subset A, F_N-atom} nu(B) W_N(B) <= C q_{j,N}(A),
   q_{j,N}(A)=E_nu[p_N|F_j](A)=nu(A) CP_{j,N}(A),  CP_{j,N}(A)=sum_{B subset A} (nu(B)/nu(A))^2.
   ```
   `W_j=C q_{j,N}` is a nonnegative `nu`-martingale with terminal `W_N=C p_N` and is pointwise maximal among all such tower-controlled weights. If `W_N` is capped by `min(1,C p_N)`, maximal is `W_j=E_nu[min(1,C p_N)|F_j]`.
2. **Floor criterion:** there exists a tower-controlled nonnegative martingale with terminal bound `C p_N` and `W_j(A)>=c_0` on a given `F_j`-atom `A` iff
   ```
   C nu(A) CP_{j,N}(A) >= c_0      (purity-adjusted atom-mass density floor).
   ```
   More generally, for prescribed `F_j`-measurable floors `b_j`, existence iff `b_j <= C q_{j,N}` pointwise (report/285; equivalent via maximality).
3. **Purity-adjusted mass profile:** `nu(W_j >= t) <= Q_mart(C,t):=sum_{A: C q_{j,N}(A)>=t} nu(A)`, and layer cake gives `E[W_j]=E[W_N] <= int_0^1 Q_mart(C,t)dt = sum_A nu(A) min(1,C q_{j,N}(A)) <= C kappa_N`, where `kappa_N=sum_B nu(B)^2` is the terminal collision probability (and `E[q_{j,N}]=kappa_N`). If capped at `1`, `C q` is replaced by `E[min(1,Cp_N)|F_j]`.
4. **Strictness:** if `A` splits into `m_A>=2` terminal atoms, `CP_{j,N}(A)<=1/m_A<1` (equality for balanced split), so the purity-adjusted floor requires `C >= c_0/(nu(A) CP_{j,N}(A))`, which exceeds the atom-mass requirement `c_0/nu(A)` by factor `CP_{j,N}(A)^{-1}>=m_A`. For an `m`-way equal refinement, a floor `c_0` on `A` requires `m <= C nu(A)/c_0`; uniform refinement kills every fixed `C,c_0`.

*Proof.* (1) tower formula and `W_N(B)<=C nu(B)`; maximality `W_j<=C E[p_N|F_j]`, equality for `Cq`. (2) apply (1) at `A`; converse `Cq`. (3) pointwise bound, layer cake, `E[q_{j,N}]=E[p_N]=kappa_N`. (4) `CP<=1/m_A` by Cauchy-Schwarz `sum_{k=1}^{m} x_k^2 >= (sum x_k)^2/m` for `x_k=nu(B_k)/nu(A)`; or `<=1`. `q.e.d.`

**Exact examples:** §0(3): `A` ratio `2`, `B` ratio `128/45`; `A2` equal (CP=1). Quantitative criteria give the exact minimal constant for each atom, so a "density floor" for sequential martingales is not merely an atom-mass floor but a **mass × conditional purity** floor. This is the sharpened sequential-martingale reading of report/285/report; our derivation is independent (layer-cake/profile + fresh tree + all `3^7` extremal enumeration).

---

## 3. Sequential adaptive weights: relative vs absolute budget (erratum + exact N=2 law)

### 3.1 Relative budget: report formula is correct (`PROVED`)

Let `X_k=|h_k|/M_k` (`M_k=E[|h_k||F_k]`, `E[X_k|F_k]=1`). Suppose `0<=w_{k+1}<=w_k<=1` and the **relative** budget `w_{k+1} X_k <= C w_k` holds pointwise. Then `w_{k+1} <= w_k f_C(X_k)` with `f_C(x)=min(1,C/x)`, `f_C(0)=1`. The sharp one-step infimum over `EX<=1` is the lower convex envelope at mean `1`:
```
rho(C)=inf_{EX<=1} E[f_C(X)] = { C, 0<C<=1/2;  1-1/(4C), C>=1/2 }.
```
Proof via affine minorants: for `C<=1/2`, `f_C(x)>=C(2-x)` with equality at `x=1`; for `C>=1/2`, `f_C(x)>=1-x/(4C)` with equality on `{0,2C}` (`2C` w.p. `1/(2C)`). Thus `E[w_{k+1}|F_k]<=rho(C) w_k`; the causal choice `w_{k+1}=w_k min(1,C/X_k)` gives `>=rho(C) w_k` for every `X_k`, so `E[w_N]=rho(C)^N` minimax and `C_req(N,c)` is the exact piecewise inverse (`c^{1/N}` if `<=1/2`, `1/[4(1-c^{1/N})]` else). Exact binomial/dual/witness checks in `checks.log` §C; `tables/relative_budget_retention.csv`.

### 3.2 Absolute budget: counterexample and exact theory (`PROVED` / `COUNTEREXAMPLE`, abstract)

Now suppose the **literal** budget used in report §3.2 and B1 report §2 line 96: `w_{k+1} X_k <= C` (i.e. `w_{k+1}|h_k| <= C M_k`) with `0<=w_{k+1}<=w_k<=1`. Then pointwise `w_{k+1} <= min(w_k, C/X_k)`. The sharp one-step value is
```
V(w)=inf_{EX<=1} E[min(w,C/X)] = w rho(C/w) = { C, w>=2C;  w - w^2/(4C), w<=2C }.
```
`V` is concave, nondecreasing on `[0,infinity)`, `V(w)<=w`; for `w<1` (with `C>0`) `V(w)=w rho(C/w)>w rho(C)` because `rho` is strictly increasing on `(1/2,infinity)`. Hence the claimed report bound `E[w_{k+1}|F_k] <= rho(C) w_k` fails for `w_k<1`: the correct upper bound is `V(w_k)`.

**Exact rational counterexample at `C=1,N=2`.** Strategy `w_{k+1}=min(w_k, 1/X_k)` (causal, monotone, ≤1, meets `w_{k+1}X_k<=1` pointwise); adversary:
- step 0: `X_0=2` w.p. `1/2`, `X_0=0` w.p. `1/2` (`E X_0=1`). Then `w_1=1/2` on `X_0=2`, `w_1=1` on `X_0=0`;
- step 1: conditional on branch `w_1=1/2`, take `X_1=4` w.p. `1/4`, else `0` (`E X_1=1`), so `w_2=1/4` w.p. `1/4` and `1/2` w.p. `3/4`; on branch `w_1=1`, take `X_1=2` w.p. `1/2`, else `0`, so `w_2=1/2` w.p. `1/2` and `1` w.p. `1/2`.
Then
```
E[w_2] = (1/2)[(1/4)(1/4)+(3/4)(1/2)] + (1/2)[(1/2)(1/2)+(1/2)(1)]
       = 7/32 + 3/8 = 19/32 > 9/16 = rho(1)^2.
```
Every constraint checked exactly (`checks.log` §C); at both steps `w' X <=1` and `w'<=w`. Therefore the literal report/B1 absolute-budget formula `E[w_2]<=rho(1)^2` is false.

**Exact two-step minimax (`PROVED`).** By the Bellman equation `U_0(w)=w`, `U_n(w)=inf_{EX<=1} E[U_{n-1}(min(w,C/X))]` (monotone concave value functions by induction), `U_2(1)=inf_{EX<=1} E[g(X)]` with `g(x)=V(min(1,1/x))` (`C=1`): `g(x)=3/4` for `x<=1`, and `g(x)=1/x-1/(4x^2)=V(1/x)` for `x>=1`. `g` is convex on `[1,infinity)` and constant on `[0,1]`, so extreme 2-point laws suffice. Support `{x_1 in [0,1], x_2>1}` with mean `1`; weight on `x_2` is `(1-x_1)/(x_2-x_1)`, maximized at `x_1=0` (derivative negative) since `V(1/x_2)<3/4`. Put `t=1/x_2 in (0,1]`:
```
U_2(1) = min_{t in [0,1]} f(t),   f(t)=3/4 + t(V(t)-3/4)=3/4 - 3t/4 + t^2 - t^3/4.
```
`f'(t)=-(3t^2-8t+3)/4` has unique root `t*=(4-sqrt(7))/3 in (0,1)` (`f''>0` on `[0,1]`), so
```
U_2(1)=f(t*) = (101 - 14 sqrt(7))/108  ≈ 0.592217423,
9/16 = 0.5625 < U_2(1) < 19/32 = 0.59375.
```
Certified via rational brackets for `sqrt(7)` (`r7_lo,r7_hi`, bits 30), exact derivative sign on rational grids, and exact polynomial evaluation (`checks.log` §C). The adversary attaining `U_2(1)` uses `X_0=x_2=1/t*` w.p. `t*`, else `0`, then conditional extremal laws at step 1; it is irrational but bracketed rationally.

**Polynomial upper bound (`PROVED`).** For any strategy and `C>=1/2`, `E[w_{k+1}|F_k]<=V(w_k)`. On `[0,1]`, `V(w)=w-w^2/(4C)` is increasing concave; with `m_k=E[w_k]`, Jensen gives `m_{k+1}<=E[V(w_k)]<=V(m_k)`. Inductively `m_N<=u_N:=V^N(1)`, and `1/u_{n+1}-1/u_n=1/(4C-u_n)>=1/(4C)` (since `u_n<=1`), so
```
E[w_N] <= u_N <= 4C/(N+4C)      (C>=1/2; for C=1: <= 4/(N+4)).
```
Exact values for `C=1`: `u_1=3/4`, `u_2=39/64=0.609375`, `u_3=8463/16384≈0.51654`, `u_4≈0.44984`, `u_5≈0.39925`; induction step `V(4/(n+4))<=4/(n+5)` checked exactly for `n=1..200` (`tables/absolute_budget_polynomial_bound.csv`). This shows the absolute-budget upper bound is polynomial in `1/N` at this level, not exponential `rho^N`; it does not assert a matching lower bound for all `N` beyond the exact `N=2` value.

**Scope:** abstract bounded weight-game statements; no actual-Wilson counterexample or claim. If the intended report constraint was relative (`C w_k M_k`), then their result stands and our §3.1 confirms it; the literal wording in report and report must be corrected or the budget explicitly made relative.

---

## 4. Exact `d_C<=5` subtraction, channel power `sigma`, logs, tails

### 4.1 General channel sum (`PROVED` algebra/kinematics)

With `R_nu=a^w W_w+...`, Ward prefactor `beta_N a^{w-5}/(2D)`, `W_w`-dim-4-frame singularity `r^{d_C-w-4}`, 4D cell volume `s_j^4`, and weight floor loss `s_j^{-kappa}(log)^K`, per step
```
B_j(d;w,kappa) = C beta_N a^{w-5} s_j^{d-w-kappa} (1+log(1/s_j))^P,   s_j=a L^j, a=L^{-N}.
```
Raw pairing `= a^{w-7} sum_j s_j^{d-w-kappa} (log)^P`. Exact geometric sums (`d-w-kappa = p`):
```
p<0:  sum = a^p (1-a^{-p})/(1-L^p)      raw = a^{w-7+p} Q = a^{d-7-kappa} Q
p=0:  sum = N (critical; logs give N^{P+1})   raw = a^{w-7} N
p>0:  sum = (1-a^p)/(L^p-1)             raw = a^{w-7} Q
```
with `Q in [1, L^{|p|}/(L^{|p|}-1)]` for `p<0` and `Q in (0,1/(L^p-1)]` for `p>0`; hence `sigma(d,w,kappa)=7-min(w,d-kappa)=max(7-w,7-d+kappa)`. Raw exponent checks: 4368 exact Fraction sum identities + 4368 prefactor/Q bounds for `L in {2,3,4,5,7,16}`, `N=1..8`, `w=4..10`, `d=0..12` (`checks.log` §D; sample `tables/channel_exact_L3N4.csv`).

### 4.2 Table for `kappa=0` (Smith residual weight `w=7`, hypothetical `w=6`, formal `d=0`)

| `w` \ `d_C` | `0` | `1,2,3` | `4` | `5` | `6` | `7` | `>=8` |
|---|---|---|---|---|---|---|---|
| `7` raw | `a^{-7}Q` (`σ=7`) | absent (`fiveV=0`; hyp. `σ=6,5,4`) | `a^{-3}Q` (`σ=3`) | `a^{-2}Q` (`σ=2`) | `a^{-1}Q` (`σ=1`) | `N` (`σ=0`+log) | `O(1)` (`σ=0`) |
| `6` raw (hyp.) | `a^{-7}Q` (`σ=7`) | - | `a^{-3}Q` (`σ=3`) | `a^{-2}Q` (`σ=2`) | `a^{-1}N` (`σ=1`+log) | `a^{-1}Q` (`σ=1`) | `a^{-1}Q` (`σ=1`) |

- `d_C=0`: raw `a^{-7}(1-a^w)/(1-L^{-w})`, lattice `a^{-5}(1-a^w)/(1-L^{-w})`, independent of `w`; `sigma=7`. report notes it is killed by connected covariance (`Cov(F,c)=0`), so the unique minimal subtraction for connected pairings is `{4,5}`; if retained formally, the minimal set is `{0,4,5}`. Our table/checks cover the formal channel; conclusion unchanged.
- `d_C<=5` load-bearing: unremoved `d=4` (`σ=3`), `d=5` (`σ=2` no margin) for all `w`; `d_C<=5` minimal for `sigma<2` at `w=7` (`kappa=0`): `m=5` gives `sigma_max=1`, `m=4` gives `2`.
- After exact `d_C<=5` subtraction (`m=5`): `w=7` total raw `O(a^{-1}(log)^Q)`, `sigma=1`; `d=6` dominates with exact `a^{-1}L(1-a)/(L-1) <= 2a^{-1}`; tail sum over all `d>=6` finite with `sum_{p>=1}1/(L^p-1) <= L/(L-1)^2`, `L=2` partial `p=1..40` = `1.606695152...` and exact rational tail `2^{-39}` (certified upper `<1.608`).
- `w=6` consistent count: `d=6` raw `a^{-1}N`; the erroneous `O(beta_N)` (`sigma=2`) reading comes from retaining `w=7` singularity while lowering prefactor; parity `w>=7` removes only critical log (`N^{P+1}->const`), not a power; `w>=6` is power threshold (at `kappa=0`).
- Log-weight: exact rational interval certificates (atanh series for `ln L`, rational enclosures; `tables/log_power_certificates.csv`) verify critical sums `sum_{j=0}^{N-1}(1+(N-j)ln L)^P` and `d=6` geometric log sums `sum_j L^{-j}(1+(N-j)ln L)^P <= (1+N ln L)^P L/(L-1)` for `L in {2,3,5,7,16}`, `N=1..8`, `P=0..4`, using exact Faulhaber/Faulhaber-direct sums vs termwise interval sums.

### 4.3 Weight-loss `kappa` and subtraction (`PROVED` algebra)

With floor `w_j>=c s_j^kappa (log)^{-K}` (unweighted bound degrades by `s_j^{-kappa}(log)^K`):
- `sigma(d,w,kappa)=7-min(w,d-kappa)=max(7-w,7-d+kappa)`.
- After subtracting `d_C<=m`: `sigma_max(m,w,kappa)=7-min(w,m+1-kappa)`, and `sigma_max<2` iff `w>=6` and `m>4+kappa` (integer `m_min=floor(5+kappa)`). Exact grid checks `4<=w<=12`, `0<=m<=8`, `kappa in {0,1/4,...,2}` (`tables/sigma_max_subtraction_threshold.csv`, `tables/kappa_subtraction_thresholds.csv`).
- With standard `d_C<=5` subtraction (`m=5`): `sigma_max=7-min(w,6-kappa)`; for `w=7`, `sigma_max=1+kappa` when `kappa<1`? Check: `min(7,6-kappa)=6-kappa` if `kappa>=0`? For kappa>0, 6-kappa<6<7 ⇒ sigma_max=1+kappa. At kappa=1: `7-min(7,5)=2`; kappa>1: `1+kappa>2` (or min cap 7 when kappa≥? 6-kappa<7 always) so `sigma_max=1+kappa` for all kappa≥0; wait kappa=0: 1; kappa=0.5:1.5; kappa=1:2; yes. So with `m=5`, survival iff `kappa<1`; for `kappa>=1`, no `a`-margin (at kappa=1 lattice factor `a² sum s_j^{-2}=sum L^{-2j}=1/(1-L^{-2})*(1-...)` constant in `N` up to log; exact checks `L=2..16,N=1..8`). `kappa<1` condition is for standard subtraction; larger subtraction can restore margin if `m>4+kappa`, but those extra channel subtractions are not in `(H-OPE-ext)` as stated (which only requires exact identification of `d_C<=5`).
- `L=16` exact rational `kappa=1/2` check: lattice total `a² sum_j s_j^{-3/2}=4^{-N}(1-64^{-N})/(1-1/64) <= (64/63)a^{1/2}`; confirms `a^{1-kappa}=a^{1/2}` scaling and bounded constant.
- Log loss (`kappa=0`, extra `(log(1/s_j))^{-K}` floor): only adds `K` to log exponent `Q`, does not change `sigma`; harmless for power margin if `Q` finite and window chosen with `delta>0`; endpoint handled §5.

---

## 5. Consumer tolerance window and reconstruction chain

### 5.1 Exact per-step `(IB_eta)` condition (`PROVED` algebra)

Smith `(IB)` (`sec07.tex:2099-2108`): `|Cov_{mu_a}(F_pi,D_j)| <= C_{pi,eta}||chi||_{C^3} s_j^{1+eta} ||I_j||_j/||chi||_infty`, `0<=j<N`, some `eta in (0,1)` for `(FT1)`. Producer bound (`s07:thm:producer`): `||I_j||_j <= C q_j beta_N a s_j^{-2}||chi||_infty` with `q_j=(1+a_{-j}/C_0)^{kappa_6}>=1`. Worst post-subtraction `d_C=6`, residual weight `w=7`, weight floor `s_j^kappa (log)^{-K}`:
```
B_j^{kappa,K} <= C beta_N a^2 s_j^{-1-kappa} (1+log(1/s_j))^{P+K} := C beta_N a^2 s_j^{-1-kappa} (log)^{Q}.
```
Ratio to `(IB_eta)` RHS step `j`:
```
R_j <= a s_j^{-kappa-eta} (log(1/s_j))^Q / q_j <= a^{1-kappa-eta} (1+N log L)^Q / q_j = a^{delta} (1+N log L)^Q / q_j,
delta := 1-kappa-eta.
```
**Certified sufficient/necessary window.**
- `delta>0`: `sup_{N>=0} (1+N log L)^Q a^{delta} <= C_{delta,Q,L} < infinity`. Explicit analytic constant: with `x=N log L` and `c=delta/Q` (for `Q>0`), `(1+x)^Q e^{-delta x} = [(1+x)e^{-cx}]^Q <= M(c)^Q`, `M(c)=1` if `c>=1`, else `e^{c-1}/c`; for `Q=0` bound `1`. Hence `R_j <= C_{delta,Q,L}/q_j <= C_{delta,Q,L}`, so per-step `(IB_eta)` holds for every `eta in (0,1-kappa)`. (Exact rational samples at `L=16`, `delta in {1/4,1/2,3/4}`, `Q=0..4`, `N=1..8`: max upper `1525.05`; well below generous constant; table `tables/consumer_endpoint_window.csv`.)
- `delta=0` (`eta=1-kappa`): `R_j <= (1+N log L)^Q/q_j`. If `Q=0`: `R_j<=1/q_j<=1`, endpoint valid. If `Q>0`: with only `q_j>=1` no uniform bound follows; setting `q_j=1` (consistent model) gives `(1+N log L)^Q`, growing like `(log(1/a))^Q`; exact rational lower bound `(1+2N)^Q` for `N=1..8,Q=1..4` (since `ln16>2`). Thus endpoint requires `Q=0` or a compensating lower bound `q_j >= c(log)^Q`, which is not part of Smith's stated producer input.
- `delta<0`: grows like `a^{-|delta|}(log)^Q`, fails.

So the exact condition for the crude per-step bound is `eta < 1-kappa` when `Q>0`, and `eta <= 1-kappa` when `Q=0`; intersect Smith's `eta in (0,1)`. For `kappa<1`, both contain a nonempty interval `(0,min(1,1-kappa))` (or more precisely `(0,1)` and `(0,1-kappa)`), so `(IB_eta)` holds for some `eta in (0,1)` and `(FT1)` follows **iff `kappa<1`** under the standard subtraction. **Qualification/erratum:** report §0(3)/§2.3, report §3.2, report item 5, and report item 5 close the window at `eta=1-kappa` without the `Q=0` condition; at `Q>0` the endpoint is not uniformly bounded by the displayed estimate and in the `q_j=1` model diverges. The `kappa<1` survival verdict is unchanged.

### 5.2 Conditional chain and actual status (`PROVED-CONDITIONAL` / `OPEN`)

```
(H-I1-ext): Smith pointwise joining norm for extended dictionary containing W_7=a^{-7}R_nu and lower-mixing partners
(H-OPE-ext): R_nu-frame OPE identity, coefficient bound |C^C(r)|<=C r^{d_C-11}(log)^P, exact coincident subtraction of d_C<=5 (including d_C=0 or its connectedness vanishing) [or weighted floor κ + extra subtraction m>4+κ]
   => per-step channel count: raw O(a^{-1}(log)^Q), sigma=1<2 (w=7; w=6 same power with extra log) [PROVED-CONDITIONAL algebra]
   => (IB_eta) for any eta in (0,1) (e.g. eta=1/4 with δ=1-κ-eta>0 for κ<1) [PROVED-CONDITIONAL algebra]
   => (FT1) [Prop. s07:prop:FT: (SD),(LF),(IB) => FT1]
   => (FT) => Theorem s07:thm:ward Ward/stress (scalar-sector probes) => F3
   => (with E = Hypothesis 10.16) scalar E1 (Thm s10 thm:euclidean(ii))
   => (with E + existence chain + E0',E2,E3) Wightman reconstruction Thm 11.5 on scalar D_0
```
- `(I1)`, weighted `(I1')_\varpi` density floor, `(H-I1-ext)`, `(H-OPE-ext)`, exact `d_C<=5` coincident subtraction, `(I2)`, `E` = Hyp. 10.16, mass gap: **all `OPEN`** for actual 4D Wilson. Frame/nonscalar E1 additionally needs `(SD two-frame)`, Ward on frame lists, `(AN)`; sharp-time fields and spatial-coincidence contacts `OPEN`.
- `(I1')_good` on `Omega'_{k+1}` is `PROVED-CONDITIONAL` on `(H4-lf)` (large-field envelope/budget omitted in earlier working reports, per report/234); `(I1')_av` scalar global `PROVED`, real localized `PROVED-CONDITIONAL`, complex chart `PROOF SKETCH WITH GAPS`.
- `W_7=a^{-7}R_nu` dictionary/OPE not in Smith (`s07:rem:IB`: dictionary closed under lower mixing does not contain `R_nu`; `s06:thm:ope` assumes `(I1)`). No circular proof here; both hypotheses named open.

---

## 6. External comparators, statement fidelity, credits

All external claims below are taken from the verified finite survey report (`the working archive`, snapshot 2026-12-23 04:20Z, 97 PASS/0 FAIL) and are **leads only**, not inputs to Opening 32 and not 4D Wilson proofs. Raw fetched content was treated as data; nothing executed.

- **arhancanli/yang-mills-mass-gap** (WIP; created 2026-12-22T14:12:53Z; latest verified push `8e419872` 2026-12-23T02:16:47Z; **no LICENSE file → cite only, do not copy**; internal AI referees only): conditional reduction relative to an external public claim 15 Nov "Continuum Yang-Mills theory"; threshold `0.058` (SU(2)); Lean `step-a` one-box threshold `1/46`; small box `2x4^3` SU(2) up to `b<=0.91`; "mass gap NOT proved"; claimed obstructions (coupling non-uniformity `D(n)>=0.35n^2`, Higgs phase `D>=2.30`, `theta=pi` `D>=4log(4/3)`, odd topological charge probability `>=0.34`), transport/length-bound `sigma<4.03` open. Candidate cross-checks only; not comparable to `(I1')_\varpi`/OPE subtraction without independent verification.
- **da Silva Jr**, Zenodo `25508176` (2026-12-21T23:58Z; MIT): Lean 4 reduction to seed `D_ret(L)=2log Z(Lx(2L)^3)-log Z((2L)^4)<=0.058` for some even `L>=256`; **seed OPEN**; 10,172 modules built; standard axioms. The shared `0.058` with arhancanli is a numerical coincidence/lead, not an identification.
- **Shoal** `shoal/yang-mills-mass-gap`, issues **#8 (V-2)** and **#11 (V-5)** (closed): verification project, no mass gap proof; #8 isolated Linux rerun + second party; #11 full Alpoge-Sussman build ~9h54m, standard axioms, SU(2), one observable, subsequential, no gap. URL: <https://shoal.club/shoal/yang-mills-mass-gap>.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; folder `submissions/openai-20261028/submission`; 9,477 Lean files/9,508 blobs): Wightman QFT from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit and no mass gap**; committee statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026) say formal theorem initially too weak, stronger tests passed, release not endorsement. Different construction/dictionary; does not discharge Smith `(I1)/(I2)`.
- **Alpoge-Sussman**, `ethanwsussman/Yang--Mills--LLM-experiment` (**no licence file → cite only, do not copy**): SU(2) only, subsequential, one renormalized Lagrangian density observable, OS axioms, no mass gap; 12,591 Lean files.
- **Adjacent lower-dimensional / infrastructure credits:** `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs/scalar QED3 mass gap, 396 Lean files, with `scottnarmstrong/balaban-lean` Apache-2.0) - not pure 4D YM; Francescato 3D SU(2) Wilson Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, unrefereed, 3D); Aronow-Lopatto Hexagon `2610.00512v1`; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law/clustering Lean); `ColinBundschu/mass-gap` (Apache-2.0; in-progress); `scottnarmstrong/yang-mills-informalization` (Apache-2.0) and `hairer/humanise-yang-mills` (CC-BY-4.0); rStation (unrefereed AI preprints, cite URLs only); Yi Yu Zenodo `25530047` (no licence; certified SU(3) plaquette bounds at `beta=6`, no gap); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Pengbin Feng tensor geometry follow-ups (no YM implication).

**Statement-fidelity assessment:** none of these supplies a density/atom-mass floor for Smith's `F_j` block fields, the `R_nu`-frame OPE/coincident subtraction, `(I1)`/`(I2)`, or a 4D mass gap. an external public claim/Alpoge-Sussman/da Silva/arhancanli statement scopes differ (existence/"one observable"/subsequential/one-box seed); no conflating.

---

## 7. Status / dependency table

| Item | Exact result / certificate | Label |
|---|---|---|
| WPD constant | `C_WPD(w)=max_{E atom F_j} w(E)/nu(E)`; max `w*=p_j`, `C=1`; non-atomic positive `w` fails | `PROVED` abstract; agrees report/285, report/228/232/233 |
| Atom-mass floor profile | `exists w>=c_0 on A iff min_{E in A} nu(E)>=c_0/C`; `Q(C,c_0)=sum_{nu(E)>=c_0/C}nu(E)`; layer cake `E[w]<=sum nu min(1,C nu)`; `C_min(c_0,p)=c_0/t_p` | `PROVED` finite exact (fresh tree, tables) |
| Sequential martingale envelope | max `W_j=C q_{j,N}=C nu(A)CP_{j,N}(A)`; capped max `E[min(1,Cp_N)||F_j]`; `p_j` strict supermartingale | `PROVED` abstract finite; `E[q]=kappa_N`, tree checks |
| Purity-adjusted floor | `W_j(A)>=c_0` feasible iff `C nu(A)CP_{j,N}(A)>=c_0`; strictly stronger than atom-mass when split; `CP^{-1}>=m` factor | `PROVED` finite; fresh tree A ratio `2`, B `128/45` |
| Relative-budget adaptive weight | `E[w_N]=rho(C)^N` minimax; `rho=C` (`C<=1/2`), `1-1/(4C)` (`C>=1/2`); `C_req` piecewise | `PROVED` abstract; confirms report under relative budget |
| Absolute-budget adaptive weight (`w_{k+1}|h_k|<=C M_k`) | `V(w)=w rho(C/w)=w-w^2/(4C)` (`w<=2C`), `C` (`w>=2C`); `E[w_2]=19/32>rho(1)^2=9/16` explicit; `U_2(1)=(101-14sqrt7)/108`; `E[w_N]<=4C/(N+4C)` | `PROVED` / `COUNTEREXAMPLE` abstract; **correction to report & report item/line 96**; relative reading retains formula |
| Channel sum/`sigma` | `sigma(d,w,kappa)=7-min(w,d-kappa)`; exact closed forms 4368 sums + 4368 Q bounds; `d=0` formal `sigma=7`; connected subtraction `{4,5}` | `PROVED` algebra/kinematics; conditional on `(H-OPE-ext)` for actual OPE |
| Minimal subtraction | `d_C<=5` minimal at `w=7,kappa=0`; unremoved `d=5` `sigma=2`, `d=4` `sigma=3`; `w=6` consistent `a^{-1}N`, not `sigma=2`; `w>=7` removes log only | `PROVED` algebra; agrees report/285, report/234 |
| Weight-loss threshold | `sigma_max(m,w,kappa)=7-min(w,m+1-kappa)`; `<2` iff `w>=6` & `m>4+kappa`; standard `m=5` survival iff `kappa<1`; `kappa=1` critical; larger subtraction can compensate | `PROVED` algebra; standard subtraction hypothesis open for Wilson |
| Log/tail certificates | critical log sums and `d=6` log sums certified via rational `ln L` intervals (`P=0..4`); tail bound `sum_{p>=1}1/(L^p-1)<=L/(L-1)^2`; `L=2` partial `1.606695152` + tail | `PROVED` exact intervals; `NUMERICAL` sample prints only |
| Consumer window | `R_j<=a^{delta}(log)^Q/q_j`; `delta>0` uniform bound; `delta=0` valid iff `Q=0` (or compensating lower bound `q_j`); standard survival `kappa<1` | `PROVED` algebra; **qualification/erratum to closed endpoint `(0,1-kappa]` in report/232, report/285** |
| External comparators | arhancanli `0.058` WIP/no licence cite only; da Silva seed `0.058` even `L>=256` OPEN; Shoal #8/#11; an external public claim Oct package existence-only pin `319ecd5...`; Alpoge-Sussman cite only | survey integration from report; `OPEN`/leads only |
| Actual Wilson `(I1),(I1')_\varpi,(I2),E`, Ward/F3/scalar E1/Wightman, mass gap | unchanged; no breakthrough result is claimed; all conditional on named open inputs | `OPEN` |

**Dependency edges (premises labelled):**
```
atom floor profile: w>=c0 on A <=> min_{E in A}nu(E)>=c0/C ; Q(C,c0)=sum_{nu>=c0/C}nu ; Cmin=c0/t_p  [PROVED finite]
martingale floor: exists tower martingale W>=c0 on A with W_N<=C p_N <=> C nu(A)CP_{j,N}(A)>=c0 [PROVED finite]
relative adaptive: E[w_N]=rho(C)^N [PROVED abstract]; absolute adaptive: exact N=2 (101-14sqrt7)/108, <=4C/(N+4C) [PROVED]
(H-I1-ext)+(H-OPE-ext)+(d_C<=5 exact subtraction) + w=7 => sigma=1<2 => (IB_eta) for eta in (0,1) => (FT1) => Ward/F3 => E1_scalar (with E) => Wightman [PROVED-CONDITIONAL; premises OPEN]
weight floor s_j^kappa (kappa<1) + standard d_C<=5 subtraction => sigma=1+kappa<2 => same chain [PROVED-CONDITIONAL algebra; no Wilson floor proved]
kappa>=1 with standard subtraction OR endpoint eta=1-kappa with Q>0 => crude bound fails [PROVED algebra / COUNTEREXAMPLE in q_j=1 model; conclusion kappa<1 unaffected for eta<1-kappa]
```

---

## 8. Reproducibility

From `[redacted]/yang-mills`:
```
python3 the working archive > the working archive 2>&1
tail -8 the working archive    # TOTAL PASS 46680 FAIL 0
```
Pure Python 3 stdlib (`os`, `sys`, `csv`, `fractions`, `itertools`, `math`); all pass/fail arithmetic exact `Fraction` or certified rational intervals (atanh series for `ln L`, bisection for fractional powers/sqrt7); no floating point in any certificate. Generated tables in `the working archive`: `tree_purity_martingale.csv`, `atom_mass_floor_profile.csv`, `relative_budget_retention.csv`, `absolute_budget_polynomial_bound.csv`, `channel_exact_L3N4.csv`, `sigma_max_subtraction_threshold.csv`, `log_power_certificates.csv`, `consumer_endpoint_window.csv`, `kappa_subtraction_thresholds.csv`.

Coverage: A interval utilities (`ln 2,3,5,7,16`, sqrt7, fractional powers); B fresh depth-3 tree (all atom probabilities, `q_{j,N}`, `E[q]=kappa_3=189/800`, all `3^7=2187` terminal martingale vector tower/domination checks, layer-cake/mean bound exact across levels/C, quantile feasibility grid, purity strictness examples); C `rho(C)` minorants/witnesses, relative N-step binomial identities, explicit rational absolute-budget counterexample `19/32>9/16`, exact `U_2(1)=(101-14sqrt7)/108` bracket/derivative/grid certificates, polynomial bound recurrence/induction; D 4368 exact channel sum identities + 4368 prefactor/Q bounds + sigma-max threshold grid, `d_C=0..12`, `w=4..10` (plus `w=4..12` thresholds), critical `kappa=1` lattice constancy, `kappa=1/2,L=16` exact scaling, tail term/closed/enclosure checks, log interval certificates `P=0..4`, Faulhaber vs direct intervals; E endpoint `delta>0` exact rational samples, `delta=0,Q>0` rational lower bounds, `Q=0` endpoint, min-subtraction formulas; F static locator/wording audit of Smith sec06/sec07 anchors, report/228/230/231/232/233, report credit keywords.

**What is not claimed.** Nothing here proves or refutes actual 4D SU(2)/SU(N) Wilson `(I1)`, `(I1')_\varpi`, density floor, `R_nu` OPE with exact `d_C<=5` subtraction, `(I2)`, `E`, Ward/F3, scalar/frame E1, Wightman reconstruction, or mass gap. Theorems 2.1-2.3 and §3 are finite/abstract probability statements (not Wilson); §4-§5 algebra/kinematics conditional on `(H-I1-ext)+(H-OPE-ext)` and Smith's open `(I1)`; §6 leads only. No files outside `the working archive` were edited; public submission only via `the release process/submit_public.py --wave report --slot report` to the private inbox for the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
