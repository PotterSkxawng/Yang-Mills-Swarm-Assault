# C10-L2 (P2) - Joint `(X, psi, gap)` terminal envelope and normalization-invariant endpoint budget

## Integrator card

- **Ledger item moved:** C10-L2 - RG map `A_K` and terminal landing `(CB0)/(CB1)` for actual Wilson.
- **Opening exploited -> result -> ledger change:** the sharp two-box terminal envelope `g(X)<=psi<=h_m(X)` and the endpoint-collapse/two-box frontier cover only the `X` datum of the terminal boxes; the alternative clause "gap `>=b`" of `(CB0)` and the interplay of trace and gap data were not quantified, and the fixed-reference endpoint cost `2|Delta_1|+|Delta_2|` ignores free additive normalization of actions even though `psi=2logZ_{Lambda_1}-logZ_{Lambda_2}` is normalization-invariant. Result: (i) the exact two-box gap bracket `q/s <= a_max <= sqrt(q)` from `(X,psi)`, sharp in the positive-transfer class; (ii) the exact joint `(X, gap>=g)` feasible envelope `psi >= L(X;g)=2X-log(1+Q_max(s,U))` with `U=e^{-gT0}`, `Q_max(s,U)=floor(s/U)U^2+(s-floor(s/U)U)^2`, sharp and attained; (iii) the exact critical trace threshold `x_crit(G)` (`G=gT0`) for joint `gap>=G/T0` and `psi<=1/4097`: it equals `x_*` for `G<=G_*`, decreases strictly to `1/8194` as `G->infinity`, stays strictly above `1/8194` for every finite `G`, and kills the rank-2 `x_*` extremizer for any `G>G_*`; (iv) gap data does not improve the `(CB1)` worst-case upper budget (the supremum of `psi_c` at fixed `X_c` is still `2X_c` via many tiny weights), so the sharp `(CB1)` thresholds `eps_c` and `1/16781312` are unchanged; (v) with free additive reference normalization the infimum endpoint cost is `|Delta psi|`, not `2|Delta_1|+|Delta_2|`, and the gauge-invariant multi-step budget is `sum|Delta psi_r|`. This closes the joint `(X,psi,gap)` terminal algebra in the positive-transfer class and records the exact gap-branch frontier for `(CB0)/(CB1)`; actual 4D SU(2) Wilson `(CB0)/(CB1)` remain `OPEN`.
- **Exact claims / labels:** Theorem 1 (two-box gap bracket + box1/box2 gap certification criteria) `PROVED`, sharpness `COUNTEREXAMPLE`/attainment in the abstract positive-transfer class; Theorem 2 (joint `(X,gap)` lower envelope, `Q_max`, exact `x_crit(G)` frontier, limits and witness) `PROVED` with certified `Fraction`/110-digit `Decimal`; Theorem 3 (gap data leaves worst-case upper `(CB1)` budget unchanged) `PROVED`; Theorem 4 (normalization-invariant endpoint cost and multi-step gauge-invariant budget) `PROVED`; inherited constants reproduced exactly. Actual 4D SU(2) Wilson `A_K/(CB0)/(CB1)/(CF)_SN/(UCA*)/E`/mass gap: `OPEN`.
- **Scope:** positive trace-class transfer operator algebra and its terminal two-box/multi-box data only. No actual-Wilson theorem, no actual-Wilson counterexample, no spin-network or finite-group input, and no toy-to-Wilson transfer is claimed. The joint frontier is an obstruction/refinement inside the abstract positive-transfer class used by the terminal-landing route; it does not decide actual Wilson.
- **Constants:** `x=1/8192`; `tau=1/4097`; `x0=1/8194`; `eps_c=2x-g(x)=log(1+(e^x-1)^2)=1.490298020173458820e-8`; `s=2x-tau=1/16781312=5.9590096412008787e-8`; `s/eps_c=3.998535568414`; `x_*=1.2204796621382701104966988676753417300344e-4` (root of `g(x_*)=tau`, `x_*-x0=7.448762033015e-9`, `x-x_*=2.234628617299e-8`); `G_*=-log(e^{x_*}-1)=9.011035400209526`; `G_box1=-log(e^{1/8192}-1)=9.010852311502157`; `G_*-G_box1=1.8308870736857026e-4`; `Q_max` witness at `G=10`: `U=e^{-10}=4.5399929762484854e-5`, `k=2`, `r=3.1250648627604824e-5`, `x_crit(10)=1.2204306690712703074554e-4`; table values in `checks.log`.
- **Verification:** companion `checks.py` (pure Python 3 stdlib, deterministic, reads no files) -> `checks.log`: **89 PASS / 0 FAIL** (`SUMMARY: PASS=89 FAIL=0`).
- **Files:** `REPORT.md` (this note), `checks.py`, `checks.log`.
- **One-line public summary:** for a positive transfer spectrum the two terminal boxes give a sharp gap bracket, adding a gap lower bound forces a sharp joint trace/psi frontier whose admissible trace threshold falls continuously from the rank-2 value `x_*` to the rank-free `1/8194`, and additive action normalization sharpens the exact `(CB1)` endpoint cost from `2|Delta_1|+|Delta_2|` to `|Delta psi|`.

---

## 1. Terminal transfer data and notation

Let `T` be a positive trace-class transfer operator on the spatial torus of side `2T_0` with simple top eigenvalue normalized to `1` and excited eigenvalues `r_i in [0,1]`, `i>=2`. Set the time-`T_0` excited weights

```
a_i := r_i^{T_0} in [0,1],      s := sum_i a_i,      q := sum_i a_i^2,
a_max := max_i a_i,             gamma := -log r_2 = -(1/T_0) log a_max        (a_max>0),
```

with `gamma=+infinity` if there is no excited weight. On the two terminal boxes `Lambda_1=(2T_0)^3 x T_0` and `Lambda_2=(2T_0)^4`, with `|Lambda_2|=2|Lambda_1|` and `Z_n=Tr(T^{nT_0})=1+p_n` (`p_n=sum_i a_i^n`),

```
X := log Z_1 = log(1+s),     psi := 2 log Z_1 - log Z_2 = 2X - log(1+q).
```

`X` is the box-1 trace datum, `psi` the purity/two-box datum (`<=1/4097` is the `(CB1)` target), and `gamma` the thermal transfer gap. The sharp two-box envelope over positive weights is

```
g(X) = 2X - log(1+(e^X-1)^2) <= psi <= h_m(X) = 2X - log(1+(e^X-1)^2/m),
```

with `g` attained at rank 2 (one excited weight) and `h_m` at `m` equal weights (`g=h_1`); `g` is strictly increasing on `[0,log 2]` and `x_*` is the unique root of `g(x_*)=1/4097`. All results below are in this positive-transfer class.

---

## 2. Theorem 1 - exact two-box gap bracket and gap certification (`PROVED`)

> **Theorem 1.** Let `0<a_i<=1` with `s=sum a_i>0`, `q=sum a_i^2`, `a_max=max a_i`.
> (a) `q/s <= a_max <= sqrt(q)`. The lower endpoint is attained exactly when all positive weights are equal (`a_i in {0,a_max}`); the upper endpoint is attained by rank 2 (one positive weight) and in the closure by one weight `sqrt(q)` plus dust.
> (b) Equivalently
> ```
> -(1/(2T_0)) log q  <=  gamma  <=  -(1/T_0) log(q/s),
> ```
> with width `(log(s^2/q))/(2T_0) = (log m_eff)/(2T_0)`, `m_eff=s^2/q in [1,m]`. Both endpoints are sharp at fixed `(s,q)` in the closure of positive spectra.
> (c) Gap certification from box 1 alone (`s` known): `gamma >= g` holds for every compatible spectrum iff `s <= U:=e^{-gT_0}`, i.e. `X <= log(1+e^{-gT_0})`. From box 2 alone or both boxes (`q` known): `gamma >= g` holds for every compatible spectrum iff `q <= U^2`. Since `q<=s^2`, the two-box criterion is strictly weaker whenever `q<s^2` (`m_eff>1`).
> (d) At `X<=x=1/8192`, the largest gap certifiable from box 1 alone is `G_box1= -log(e^{1/8192}-1)=9.010852311502157` in units `G=gT_0`; from actual q it is `-(1/(2T_0))log q`, which can exceed `G_box1/T_0` when q is small (many tiny weights).

**Proof.** (a) `a_max s - q = sum_i a_i(a_max-a_i) >=0` proves `a_max>=q/s`, with equality iff every positive `a_i=a_max`. Also `q-a_max^2=sum_{i!=max} a_i^2>=0` proves `a_max<=sqrt(q)`, with equality iff one positive weight. Sharpness: `m` equal weights `s/m` give `q=s^2/m`, `a_max=s/m=q/s`; one weight `sqrt(q)` gives `a_max=sqrt(q)` (and `s=sqrt(q)`), while `sqrt(q)` plus `m-1` dust weights of total `s-sqrt(q)` have `a_max=sqrt(q)` and `q->q`'s rank-2 value as `m->infinity` (with the dust mass adjusted so `q` is matched in the closure). (b) Taking `-log/T_0` of (a) reverses inequalities. The width identity is immediate. For fixed rational `(s,q)` with `m_eff=s^2/q`, equal weights `s/m` approach the lower endpoint when `m_eff` is integer, and the rank-2-plus-dust construction approaches the upper endpoint; both are sharp in the closure. (c) Given `s` only, the largest possible `a_max` is `s` (rank 2, one weight `s`), so `a_max<=U` for all compatible spectra iff `s<=U`. Given `q`, `a_max<=sqrt(q)` always, and `sqrt(q)` is approachable with dust preserving `(s,q)`; hence `a_max<=U` for all iff `sqrt(q)<=U`, i.e. `q<=U^2`. (d) Substitute `s=e^X-1` at `X=x`, and use `gamma=-(1/T_0)log a_max`; the q-dependent bound is `-(1/(2T_0))log q`, which is unbounded above as `q->0` via many tiny weights at fixed `s`. QED.

**Exact checks (`checks.py` B1-B12).** Rational sample spectra, exact attainment witnesses (`7` equal weights give `a_max=q/s=0.03`; rank 2 gives `a_max=sqrt(q)`), gap-bracket endpoints and width identity (`gamma_low=1.039720770840`, `gamma_up=1.386294361120`, width `0.346573590280`, `m_eff=2` for weights `(1/4,1/4)`), the box1 bound `9.010852311502157`, and the dust-closure witness for two-box failure (`q_cl-q_ex=8.108e-10 ->0` as dust mass grows) all pass.

---

## 3. Theorem 2 - exact joint `(X, gap)` lower envelope and critical threshold (`PROVED`)

Fix `T_0>=1` and a dimensionless gap bound `G:=g T_0 >=0`, so that `gamma>=g` is `a_max<=U:=e^{-G}` (effective cap `<=1`; in the terminal regime `X<=log 2` we have `s<=1`). Define for `0<s<=1`, `0<U<=1`

```
Q_max(s,U) := max { sum_i a_i^2 : 0<=a_i<=U, sum_i a_i = s },
L(X;G)     := 2X - log(1+Q_max(e^X-1, e^{-G})).
```

> **Theorem 2 (exact joint envelope).**
> (a) If `s=kU+r` with `k=floor(s/U)` and `0<=r<U`, then
> ```
> Q_max(s,U) = k U^2 + r^2          (if s<=U this is Q_max=s^2).
> ```
> The maximum is attained by `k` weights equal to `U` plus one weight `r` (if `r>0`); it is `<=s^2`, equals `s^2` iff `s<=U`, and is strictly less than `Us` whenever `s>U`.
> (b) For every positive transfer spectrum with `X=x` and gap `gamma>=G/T_0`,
> ```
> L(x;G) <= psi <= 2x,
> ```
> where the lower bound is exact and attained by the cap-fill spectrum of (a) (its gap is `G/T_0` if `k>=1`, and `>G/T_0` if `k=0`); the upper bound is the supremum as the excited multiplicity grows with tiny weights, and is not attained at finite rank. Also `g(x)<=L(x;G)`, with equality iff `e^x-1<=e^{-G}`.
> (c) `L(x;G)` is continuous and strictly increasing in `x` on `[0,log 2]` for every fixed `G`. Hence for `tau=1/4097` there is a unique threshold
> ```
> x_crit(G) := sup { x>=0 : L(x;G) <= tau } = max { x : exists a positive spectrum with X<=x, gap>=G/T_0, psi<=tau }.
> ```
> (d) Let `G_* := -log(e^{x_*}-1)=9.011035400209526` (the gap of the rank-2 extremizer at `x_*`). Then:
> - `x_crit(G)=x_*` for `0<=G<=G_*`;
> - `x_crit(G)` is strictly decreasing for `G>G_*`;
> - `1/8194 < x_crit(G) < x_*` for every finite `G>G_*`, and `lim_{G->infinity} x_crit(G)=1/8194`;
> - at `X=x_*`, `psi<=tau` and `gap>=G/T_0` are jointly feasible iff `G<=G_*`; for `G>G_*` no spectrum with `X=x_*` and `gap>=G/T_0` has `psi<=tau`;
> - for any gap bound whatsoever, `X=1/8192` never implies `psi<=1/4097` (indeed `L(x;G)>=g(x)>tau`).

**Proof.** (a) The maximum of the convex function `sum a_i^2` over the compact convex polytope `{0<=a_i<=U, sum a_i=s}` is attained at an extreme point; an extreme point has at most one coordinate strictly between `0` and `U`. If `k=floor(s/U)`, it has `k` coordinates `U` and one coordinate `r=s-kU` (and zeros otherwise), giving `kU^2+r^2`; maximality follows by convexity (or by the "filling" inequality: for any feasible vector, number of entries above any level is maximized by the cap fill). If `s<=U`, the extreme point is one weight `s`, giving `s^2`. (b) For any feasible `a`, `sum a_i^2<=Q_max(s,U)`, so `-log(1+q)>=-log(1+Q_max)` and `psi=2x-log(1+q)>=L(x;G)`; equality is attained by the extreme point vector of (a). If `s<=U` (`k=0`) the single weight has gap `-log s/T_0>=G/T_0`, so the constraint is inactive and `L=2x-log(1+s^2)=g(x)`. If `s>U` (`k>=1`), the extreme point has `a_max=U` and `Q_max<Us<s^2`, so `L>g(x)`. The upper supremum `2x`: choose `M>=s/U` weights `s/M<=U`; then `q=s^2/M->0` and `psi=2log(1+s)-log(1+s^2/M)->2log(1+s)=2x`.
(c) On each cap piece `s in [kU,(k+1)U)` with `s>U`, `Q_max=kU^2+r^2`, `r=s-kU`, `Q_max'(s)=2r`; with `s<1`, `dL/ds=2/(1+s)-2r/(1+Q_max)>0` because `1+Q_max >= 1+r^2 > r(1+s)` (using `r<1`, `s<1`: `1+r^2-r(1+s) > 1+r^2-2r=(1-r)^2>=0`). For `s<=U`, `L=g` has `g'(x)=2(2-e^x)/(1+(e^x-1)^2)>0` on `x<log 2`. Continuity at the piece boundaries `s=kU` (where `r=U` from below and `kU` from above gives the same `kU^2`) gives strict increase on `[0,log 2]`. Since `L(0)=0<tau` and `L(log 2)=2log2-log(1+Q_max(1,U))>=log2>tau`, the unique root exists and is the supremum (by monotonicity).
(d) For `G<=G_*`, `U>=e^{-G_*}=s_*=e^{x_*}-1`; at `x=x_*` the cap constraint is inactive (`s_*<=U`), so `L(x_*;G)=g(x_*)=tau`; monotonicity gives `x_crit=x_*`. For `G>G_*`, `U<s_*`; at `x_*` we have `s_*>U`, hence `Q_max(s_*,U)<s_*^2` and `L(x_*;G)>g(x_*)=tau`, so `x_crit(G)<x_*`. As `G` increases `U` decreases; any vector feasible at smaller cap `U_2` is feasible at larger cap `U_1`, so `Q_max(s,U)` is nondecreasing in `U`; hence `L(x;G)` is nondecreasing in `G` (strictly on the cap-active range), so `x_crit(G)` is nonincreasing; it is strictly decreasing for `G>G_*` because at any root `x_crit(G)>x0`, `s>0`, and `Q_max(s,U)` strictly decreases as `U` decreases through `(0,s)` (for `U<s`, `Q_max=kU^2+r^2` and direct check: e.g. differentiating in `U` at fixed `s` gives `-k`? or monotonicity strict because `Q_max<Us` and as `U->s^-`, continuous; for any `U1<U2<s`, vector optimal at `U2` has at least one coordinate `>U1` since sum `s>U1`; splitting that coordinate to respect cap `U1` strictly lowers sum of squares; so `Q_max(s,U1)<Q_max(s,U2)`). At `x=x0=1/8194=tau/2`, `2x0=tau`, and for finite `G` the cap-fill has `Q_max>0`, so `L(x0;G)=tau-log(1+Q_max)<tau`; hence `x_crit(G)>x0`. As `G->infinity`, `U->0` and `0<Q_max(s,U)<=Us->0` for every fixed `s`, so `L(x;G)->2x`; the unique root converges to `tau/2=x0`. Combined with `x_crit<=x_*` gives `1/8194<x_crit(G)<x_*` for all finite `G>G_*`. At `x_*`, `L(x_*;G)>tau` iff `G>G_*`; for `G<=G_*`, rank 2 attains `psi=tau` and gap `G_*>=G`. Finally `Q_max<=s^2` gives `L(x;G)>=g(x)`, and `g(x)>tau` at `x=1/8192` (inherited rank-2 margin `201277441/4504149265747968`). QED.

**Sharpness witness and certified table (`checks.py` C1-C22).** At `G=10`, `x_crit(10)=1.2204306690712703074554e-4`, `U=e^{-10}=4.5399929762484854e-5`, `k=2`, `r=3.1250648627604824e-5`; the three weights `(U,U,r)` have `X=x_crit(10)`, `a_max=U` (gap `10/T_0` at `T_0=1`), `Q=Q_max`, and `psi=tau` to `<1e-60`. At `X=x_crit(10)+1e-9`, `L>tau` (joint exclusion); at `X=x_*` and gap `>=10`, `L(x_*;10)-tau=9.798307e-9>0`. Certified threshold table (`G` dimensionless; `x_crit` depends only on `G=gT_0`):

```
  G        x_crit(G)               x_crit-1/8194     x_*-x_crit      psi_min(1/8194;G)
 9.05   1.2204741865517516136e-4   6.901203e-9      5.475587e-10    2.440672325611580e-4
 9.1    1.2204680603804792588e-4   6.288586e-9      1.160176e-9     2.440684578617138e-4
 9.5    1.2204443277238620194e-4   3.915321e-9      3.533441e-9     2.440732046320400e-4
10      1.2204306690712703075e-4   2.549455e-9      4.899307e-9     2.440759361522792e-4
12      1.2204089017861464728e-4   3.727268e-10     7.076035e-9     2.440802894539041e-4
15      1.2204053611812229554e-4   1.866633e-11     7.430096e-9     2.440809975709425e-4
20      1.2204051757757327901e-4   1.257793e-13     7.448636e-9     2.440810346520294e-4
30      1.2204051745179970600e-4   5.710394e-18     7.448762e-9     2.440810349035766e-4
```

(`tau=2.440810349035880e-4`; at `G=60`, `x_crit(60)-1/8194=5.343572e-31>0`.) Note `G_box1=9.0108523 < G_*=9.0110354`, so specifying `X<=1/8192` and the box-1-guaranteed gap `gamma>=G_box1/T_0` still leaves this gap constraint inactive at `x_*`; any gap strictly above the rank-2 value `G_*/T_0` activates the joint frontier.

**Consumer reading for `(CB0)/(CB1)`.** The gap branch of `(CB0)` cannot replace the trace/purity target: a gap lower bound makes the *lower* envelope of `psi` larger, not smaller. If both `gap>=g` and `X<=x` are available, the admissible trace threshold for `psi<=1/4097` is exactly `x_crit(gT_0)`, not `x_*`; the full slack `x_*-1/8194=7.45e-9` is only available when the gap bound does not exceed `G_*/T_0`, and the rank-2 extremizer at `x_*` is unique (any other spectrum requires smaller `X`). No gap bound can push the threshold below the rank-free `1/8194`.

---

## 4. Theorem 3 - gap data does not improve the worst-case `(CB1)` upper budget (`PROVED`)

> **Theorem 3.** Fix `X_c` (so `s_c=e^{X_c}-1>0`) and any gap lower bound `gamma>=g` (`U=e^{-gT_0}>0`). Then
> ```
> sup { psi_c : positive spectrum with X=X_c and gamma>=g } = 2 X_c,
> ```
> independent of `g`. Consequently the worst-case upper frontier `psi_f<=2(x-delta)+C` and both sharp thresholds `2delta-C>=eps_c` (`X_f<=x`) and `2delta-C>=1/16781312` (`psi_f<=1/4097`) are unchanged by a terminal gap datum; only the lower envelope of `psi_c` is raised.

**Proof.** For `M>=s_c/U` take `M` equal excited weights `s_c/M<=U`; then `X=X_c` and `gamma=-log(s_c/M)/T_0 >= g`, while `q=s_c^2/M->0` and `psi_c=2log(1+s_c)-log(1+s_c^2/M)->2log(1+s_c)=2X_c`. The upper bound `psi_c<=2X_c` is the inherited envelope `psi<=h_m<=2X`. Thus the supremum is `2X_c`; all worst-case upper-budget proofs and sharpness witnesses depend only on this supremum and are unchanged. QED.

**Checks (`checks.py` D1-D3):** at `X=1.220e-4` and `G=10`, the explicit sequences `M=10,10^2,10^4,10^6` have all weights `<=U` and `2X-psi=1.489e-9, 1.489e-10, 1.489e-12, 1.489e-14 ->0`; at `x_*`, `L(x_*;10)>g(x_*)=tau` grows by `9.80e-9`. Dual role: gap data helps exclude low-`psi` spectra (raises the lower envelope), but cannot improve a sufficient upper-bound certificate for `psi_f<=tau` with additive error budget.

---

## 5. Theorem 4 - normalization-invariant endpoint collapse (`PROVED`)

Let actions on the two terminal boxes satisfy `|Lambda_2|=2|Lambda_1|=:2V`, and let `psi(A)=2logZ_{Lambda_1}(A)-logZ_{Lambda_2}(A)`. Adding a constant `c` to `A` shifts `logZ_{Lambda_i}(A)` by `-c|Lambda_i|`, hence `psi(A+c)=psi(A)` exactly. For terminal exact action `A_K`, reference `Ã_K`, and `Delta_i=logZ_{Lambda_i}(A_K)-logZ_{Lambda_i}(Ã_K)`, the invariant discrepancy is `Delta psi=psi(A_K)-psi(Ã_K)=2Delta_1-Delta_2`.

> **Theorem 4.** (a) With fixed reference including its additive normalization, the endpoint box cost is `C_end=2|Delta_1|+|Delta_2|`, and `|Delta psi|<=C_end` (sharp when `Delta_1,Delta_2` have opposite signs).
> (b) If additive normalization of the terminal reference is free (as in action comparisons), the infimum over constant shifts is
> ```
> inf_c [ 2|Delta_1+cV| + |Delta_2+2cV| ] = |2Delta_1-Delta_2| = |Delta psi|,
> ```
> attained at `c=-Delta_1/V`; hence the infimum of the `K`-step endpoint-collapse cost over `K`-step reference sequences with terminal reference fixed up to additive constant equals `|Delta psi|`, not `2|Delta_1|+|Delta_2|`.
> (c) Multi-step: `|psi_f-psi_c| <= sum_r |Delta psi_r| <= sum_r (2eps_{r,1}+eps_{r,2})=C_K`; the gauge-invariant budget `sum|Delta psi_r|` is exact and can be strictly smaller than `C_K` when per-step box errors have the same sign. The sharp `(CB1)` thresholds of Theorem 2 are unchanged because the known sharp witnesses already use `Delta psi_r` at full budget cost.

**Proof.** (a) Immediate triangle inequality for `2Delta_1-Delta_2`, with equality iff `Delta_1` and `-Delta_2` have the same sign (or one zero). (b) Put `t=cV`, `u=Delta_1+t`; then `Delta_2+2t=2u+(Delta_2-2Delta_1)=2u-Delta psi`, so `2|u|+|2u-Delta psi| >= |2u-(2u-Delta psi)|=|Delta psi|`, with equality at `u=0` (so `t=-Delta_1`, `c=-Delta_1/V`). (c) Since `psi` telescopes by `Delta psi_r=2delta_{r,1}-delta_{r,2}` across the exact block-spin scales, write `Delta psi_r` as `2delta_{r,1}-delta_{r,2}`; triangle inequality gives `|sum Delta psi_r|<=sum|Delta psi_r|<=sum(2eps_{r,1}+eps_{r,2})`. Sharpness of the worst-case thresholds is inherited because in the existing witnesses one can take `delta_{r,2}=0`, `2|delta_{r,1}|=|Delta psi_r|`, making `sum|Delta psi_r|=C_K`. QED.

**Checks (`checks.py` E1-E5):** exact rational minimization over six sign patterns confirms `min_t 2|Delta_1+t|+|Delta_2+2t|=|2Delta_1-Delta_2|` (`Delta_1=1/10,Delta_2=1/10`: fixed `3/10`, min `1/10`; `Delta_1=1/10,Delta_2=1/5`: fixed `2/5`, min `0`); 50 random exact multi-step tables satisfy `|sum Delta psi_r|<=sum|Delta psi_r|`; `psi` is unchanged under overall eigenvalue rescaling (`0.37,1,2.5`) to `<1e-95`. The fixed-reference statement (`2|Delta_1|+|Delta_2|`) remains valid and is recovered when the reference normalization is fixed; no contradiction with the prior endpoint-collapse theorem, which is sharpened only in its free-normalization form.

---

## 6. Relation to the RG map `A_K`, ledger change, and scope

1. **Exact block pushforward context.** For the exact `K`-step coarse action `A_K=B^K A_f`, the terminal two boxes satisfy `Z_{Lambda_i}(A_K)=Z_{L^K Lambda_i}(A_f)`, so `X,psi,gamma` are exactly the transfer data used above (up to `gamma` scaling). Theorems 1-4 are statements about positive transfer data on these boxes; they do not assert that the exact coarse Wilson action falls in any strong-coupling class. The exact one-step non-Wilson residual (multi-plaquette terms starting at order `beta^{10}`, and the `beta^8` two-character mismatch `8/27`) remains the separate, inherited obstruction to single-Wilson references; no theorem here removes it.
2. **Ledger change (C10-L2).** C10-L2's terminal-landing algebra is extended from the one-datum two-box frontier to the exact joint `(X,psi,gap)` feasible region: sharp gap bracket from the two boxes; exact joint lower envelope with cap-fill `Q_max`; exact joint trace threshold `x_crit(G)` with `x_crit=x_*` for `G<=G_*`, strict monotone decrease to `1/8194`, and rank-2 uniqueness at `x_*`; proof that gap data cannot improve the worst-case `(CB1)` upper budget; and the normalization-invariant endpoint cost `|Delta psi|`. The actual-Wilson hypotheses (`A_K` strong-coupling class membership and `X/psi` terminal data) remain `OPEN`.
3. **What does not follow.** No actual 4D SU(2) Wilson `(CB0)/(CB1)` proof or counterexample is produced; no toy/finite/2D result is promoted to actual Wilson; no statement is made about spin-network signs, `(CF)_SN`, `(UCA*)`, `E`, or the mass gap.

---

## 7. Reproduction and label table

Pure Python 3 stdlib, deterministic, no file reads:

```
python3 checks.py > checks.log
```

`checks.log` reports `SUMMARY: PASS=89 FAIL=0` (sections A constants/identities, B two-box gap bracket, C joint envelope/table/witness, D worst-case upper sup, E normalization and multi-step).

| Claim | Label | Basis |
|---|---|---|
| Theorem 1: `q/s<=a_max<=sqrt(q)`; gap bracket; box1/box2 certification criteria and sharpness | `PROVED` (sharp in positive-transfer closure) | §2; checks B1-B12 |
| Theorem 2: exact `Q_max`, joint envelope `L(x;G)`, strict monotonicity, `x_crit(G)`, `G_*`, limits `x_*` and `1/8194`, rank-2 uniqueness, witness | `PROVED` + certified attainment | §3; checks C1-C22 |
| Theorem 3: `sup psi_c=2X_c` under any gap bound; `(CB1)` worst-case thresholds unchanged | `PROVED` | §4; checks D1-D3 |
| Theorem 4: normalization-invariant endpoint infimum `|Delta psi|`; multi-step gauge-invariant budget `sum|Delta psi_r|` | `PROVED` | §5; checks E1-E5 |
| Inherited constants `x_*, eps_c, s=1/16781312, 1/8194, m_psi(0)` | `PROVED` exact rational/Decimal | checks A1-A15 |
| Actual 4D SU(2) Wilson `A_K`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap | `OPEN` | scope; no actual-Wilson input here |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
