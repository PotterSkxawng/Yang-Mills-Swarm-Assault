# Sharp two-box transfer-gap certificates and even-spin correction of the one-step coarse marginal

## Integrator card

- **Ledger item moved:** RG map `A_K` and terminal landing `(CB0)/(CB1)` for actual Wilson (constructive-RG campaign, L2 lane).
- **Opening exploited -> result -> ledger change:** (i) the terminal-landing clause "or has gap `>= b`" was not characterized by the two-box frontier (which covered only `X` and `psi` targets) or by the rank-budget table; only the one-box trace bound `X<=1/8192` gave the thermal-trace gap threshold `9.01085.../T_0`; (ii) the inherited exact one-step coarse-marginal series (`a_1=E_c1`) is refuted beyond `beta^8` by the missing even-spin sector. Result: Theorem 1 gives the **sharp two-sided transfer-gap bracket** from the two terminal box defects `(X,Y)`, with exact endpoint sharpness, exact gap-certification criteria from one box (`s<=e^{-bT_0}`) and from both boxes (`q<=e^{-2bT_0}`), and the exact width `log(m_eff)/(2T_0)`; Theorem 2 records the corrected one-step RG-map series through `beta^16` (`beta^18*` cost<=16), independently verified from the missing monomials, and proves the load-bearing `beta^8` single-Wilson mismatch `19/884736` (`8/27`) is unchanged. Ledger effect: C10-L2 gains an exact sharp gap-certificate theorem and a corrected RG-map series; actual 4D SU(2) Wilson `A_K/(CB0)/(CB1)` remain `OPEN`.
- **Exact claims / labels:** Theorem 1 (gap bracket, sharpness, threshold criteria) `PROVED`; Corollary 1 (one-box gap consequence of the repaired symmetric `(CB1)` threshold) `PROVED`; Theorem 2 (corrected one-step series and surviving `beta^8` obstruction) `PROVED` exact finite arithmetic, using the even-spin missing-sector enumeration of earlier report/earlier report as cited finite input. Actual 4D SU(2) Wilson `A_K`, `(CB0)`, `(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap `OPEN`.
- **Scope:** spectral algebra of any positive trace-class transfer operator with simple top eigenvalue normalized to `1`, and exact formal power series of the one-step SU(2) coarse marginal in the strong-coupling connected sector. Nothing here is an actual-Wilson theorem; the gap statement concerns the transfer gap of the coarse action once its two terminal box defects are known.
- **Constants:** `x=1/8192`; `X=log(1+s)`, `Y=log(1+q)`, `psi=2X-Y`; `m_eff=s^2/q`; box-1 gap certificate `b_1=-(1/T_0)log(e^X-1)`; two-box certificate `b_2=-(1/(2T_0))log(e^Y-1)`; bracket width `(log m_eff)/(2T_0)`; thermal-trace constant `-(log(e^{1/8192}-1))=9.010852311502157...`, i.e. `b_*=9.010852311502157.../T_0` (`0.008904004260377625...` at `T_0=1012`); corrected one-step series `beta^10: 1153/2211840` (old `509/1105920 + 1/16384`), `beta^12: -185797/849346560`, `beta^14: 1692667/11890851840`, `beta^16: 51396613/11415217766400`, cost<=16 `beta^18*: -3455397773/136982613196800`; mismatch `1/32768-1/110592=19/884736`, ratio `8/27`.
- **Verification:** `checks.py` (pure Python 3 stdlib, deterministic, reads no files) -> `checks.log`: **106 PASS / 0 FAIL**.
- **Deliverables:** `REPORT.md` (this note), `checks.py`, `checks.log`.
- **One-line public summary:** the two terminal box defects determine the coarse transfer gap to within an exact sharp two-sided bracket and certify it with a strictly sharper criterion than one-box trace data, while the exact one-step SU(2) coarse marginal is corrected in its higher-order coefficients by the missing even-spin sector.

---

## 1. Setup and exact two-box data

Let a positive trace-class transfer operator on a spatial torus of side `2T_0` have simple top eigenvalue `lambda_1>0`; normalize its eigenvalues to `1=r_1>=r_2>=...>=0`. For integer `T_0>=1` define the time-`T_0` excited weights

```
a_i := r_i^{T_0} in (0,1],   i>=2,   s := sum_{i>=2} a_i,   q := sum_{i>=2} a_i^2 < inf,
X := log(1+s),   Y := log(1+q),   psi := 2X - Y = 2 log(1+s) - log(1+q),   a_max := r_2^{T_0} = max_i a_i.
```

With the two terminal boxes `Lambda_1=(2T_0)^3 x T_0` and `Lambda_2=(2T_0)^4`, the trace identities give `X = log Z_{Lambda_1} - T_0 log lambda_1`, `Y = log Z_{Lambda_2} - 2T_0 log lambda_1`, and `psi = 2 log Z_{Lambda_1} - log Z_{Lambda_2}` (the `lambda_1` term cancels exactly). The transfer gap at unit time is

```
gamma := -log r_2 = -(1/T_0) log a_max.
```

Assume `s>0` (at least one excited mode). We use only positivity and `sum a_i<inf`; no gauge-specific or dynamical input is assumed.

## 2. Theorem 1 - sharp two-sided gap bracket from the two boxes (`PROVED`)

**Theorem 1.** For every positive sequence `(a_i)_{i>=2}` with `s<inf`, `0<q<inf`:

```
q/s <= a_max <= sqrt(q),                                                  (1.1)
-(1/(2T_0)) log q  <=  gamma  <=  -(1/T_0) log(q/s).                      (1.2)
```

Both inequalities in (1.1) are sharp, and the bracket width is exactly

```
gamma_+ - gamma_- = (1/(2T_0)) log(s^2/q) = (log m_eff)/(2T_0),   m_eff := s^2/q in [1,inf).   (1.3)
```

**Proof.** `q = sum a_i^2 <= a_max sum a_i = a_max s`, giving `a_max >= q/s`. Also `q >= a_max^2`, giving `a_max <= sqrt(q)`. Taking `-(1/T_0) log` (strictly decreasing) reverses the inequalities and yields (1.2). The width identity is immediate from `log(s/q)/T_0 + log(q)/(2T_0) = log(s^2/q)/(2T_0)`. QED.

**Sharpness and equality classes.**
- *Lower endpoint `a_max=q/s`*: equality in `q<=a_max s` holds iff every nonzero `a_i` equals `a_max`, i.e. the excited spectrum is `m` equal weights `a_i=s/m` with `m=s^2/q=m_eff` (for finite integer `m_eff`; for non-integer `m_eff` the infimum is approached by equal weights on `floor/ceil` groups). Then `gamma=gamma_+`: equal weights attain the upper gap endpoint.
- *Upper endpoint `a_max=sqrt(q)`*: equality requires all remaining weights to have zero square sum, so it is not attained with `s>sqrt(q)` at finitely many modes; it is the sharp supremum. Fix `b=sqrt(q_0)` and put one atom `b` plus `N` dust atoms `(s-b)/N`; then `a_max=b`, `q_N=b^2+(s-b)^2/N -> q_0`, and `a_max/sqrt(q_N) -> 1`; the gap `gamma=gamma_-+O(1/(N b^2 T_0))` approaches `gamma_-`. If `s=sqrt(q)` (rank-2, one excited mode) the bracket collapses: `q=s^2`, `a_max=s`, `gamma=gamma_-=gamma_+`, and the two boxes determine the gap exactly.
- *Uniqueness of the collapsed case*: `gamma_-=gamma_+` iff `q=s^2` iff at most one excited weight is nonzero. For every `m_eff>1` the width (1.3) is strictly positive, so the same two box values are compatible with a whole interval of gaps.

**Exact gap-certification criteria.** Fix `b>0`.
- From box 1 alone (`X` datum): `gamma>=b` holds for every compatible spectrum iff `s<=e^{-bT_0}`, equivalently `b<=b_1(X):=-(1/T_0)log(e^X-1)`. Sharp: rank-2 attains `a_max=s`.
- From both boxes (`X,Y`): `gamma>=b` holds for every compatible spectrum iff `q<=e^{-2bT_0}`, equivalently `b<=b_2(Y):=-(1/(2T_0))log(e^Y-1)`. Sharp: the dust construction approaches the boundary `q=e^{-2bT_0}` from above, so `b_2+epsilon` fails for every `epsilon>0`.
- Always `b_1(X)<=b_2(Y)<=gamma`; the first inequality is strict iff `q<s^2` (`m_eff>1`). For `m` equal excited weights, `b_2-b_1=(log m)/(2T_0)`. Equivalently, at fixed target gap `b`, box 1 certifies only `s<=e^{-bT_0}`, while both boxes certify `s<=sqrt(m) e^{-bT_0}` for `m` equal modes - a factor `sqrt(m)` gain in the allowed excited trace.

**Consequence at the `(B°)` boundary.** At `X<=x=1/8192`, box 1 yields the sharp one-box lower bound

```
gamma >= b_1(x) = -(1/T_0) log(e^{1/8192}-1) = 9.010852311502157.../T_0        (2.1)
```

(`=0.008904004260377625...` at `T_0=1012`), recovering the elementary thermal-trace threshold `1-r_2 >= 9.01085.../T_0` (the `s E_1>=9.0108523...` bound). The two-box criterion is never weaker: since `q<=s^2`, `b_2>=b_1`, and it is strictly sharper whenever `m_eff>1`. For example, with `T_0=1012` and `m=2` equal modes, knowing `Y` adds `(log 2)/(2*1012)=0.00034246...` to the certified gap (a `3.85%` relative improvement over `b_1(1/8192)`), and for `m=16` the gain is `0.00136986...` (`15.4%`).

**Corollary 1 (gap consequence of the repaired symmetric budget).** Under the displayed symmetric `(CB1)` comparison budget (`X_c<=x-eps_*`, box-error budget `<=eps_*`), if `eps_*>=eps_c:=log(1+(e^x-1)^2)` then `X_f<=x`, so Theorem 1's sharp one-box lower bound `gamma_f>=b_1(x)` holds; below `eps_c` the rank-2 witnesses of the two-box frontier allow `X_f>x`, and both the `X` target and the one-box gap lower bound `b_1(x)` fail. If only the weaker threshold `eps_*>=s:=2x-1/4097=1/16781312` is used, the sharper conclusion `X_f<=x_*` (unique root `g(x_*)=1/4097`) and hence `gamma_f>=b_1(x_*)>b_1(x)` holds. This is an algebraic consequence for the terminal reference's two-box data only; it does not supply terminal class membership for actual 4D Wilson.

**Why this is new relative to the inherited two-box frontier.** The endpoint-collapse/two-box frontier bounds `psi_f` (and hence `X_f`) from the absolute box-error budget. It says nothing about the coarse gap `gamma_f`, which is the alternative terminal datum in `(CB0)/(CB1)`. Theorem 1 isolates exactly what the two terminal box values certify about `gamma`: the one-box threshold uses only `X`, while the sharp bound uses the second-box defect `Y=log(1+q)` (equivalently `psi`). Since `Y` is precisely the datum that the rank-free symmetric `(CB1)` fails to control at the terminal reference (its worst case sends `m_eff->inf`, `Y->0`), the same multiplicity freedom costs both `psi` and sharp gap certification; conversely, whenever `Y` is available, the gap certificate improves exactly by `(log m_eff)/(2T_0)`.

## 3. Theorem 2 - corrected one-step RG-map marginal and surviving `beta^8` obstruction (`PROVED` exact arithmetic)

**Context.** The terminal-landing audit uses the exact one-step `b=2` coarse action `A_1=B A_f` and its fundamental character coefficient `a_1=E_c1` (and `a_2`). The old connected-support expansion summed only over supports `S` with `partial S = B_0` (all-half faces with target boundary). The earlier report / earlier report even-spin audit found connected spin networks with odd faces `O` (`partial O=B_0`) plus an even-spin face `E` with `partial E != 0`; the minimal cost-10 instance has 16 configurations (eight spin-1/2 faces plus one spin-1 face) of amplitude `1/128` each, total coefficient `(1/8) rho_{1/2}^8 rho_1`, contributing `+1/16384` at `beta^10`. Here `rho_{n/2}=(n+1)I_{n+1}(beta)/I_1(beta)`.

**Independent exact re-derivation.** Using exact `Fraction` power series for the Bessel ratios `rho_{n/2}` (degree 20), `checks.py` section C recomputes the nine missing monomials of earlier report/earlier report: `rho_{1/2}^8 rho_1` (`1/8`, cost 10); `rho_{1/2}^{10} rho_1^2` (`1/32`), `rho_{1/2}^{12} rho_1` (`9/32`), `rho_{1/2}^4 rho_1^5` (`2/81`) (cost 14); `rho_{1/2}^{10} rho_1^3` (`1/144`), `rho_{1/2}^{12} rho_1^2` (`7/48`), `rho_{1/2}^{14} rho_1` (`349/256`), `rho_{1/2}^8 rho_1^4` (`1/108`), `rho_{1/2}^3 rho_1^5 rho_{3/2}` (`2/81`) (cost 16). The resulting corrections and corrected `a_1=E_c1` series are:

| power | old coefficient | missing correction | corrected |
|---:|---|---|---|
| `beta^4` | `1/128` | `0` | `1/128` |
| `beta^6` | `-1/768` | `0` | `-1/768` |
| `beta^8` | `1/1536` | `0` | `1/1536` |
| `beta^10` | `509/1105920` | `+1/16384` | `1153/2211840` |
| `beta^12` | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| `beta^14` | `1515833/11890851840` | `+12631/849346560` | `1692667/11890851840` |
| `beta^16` | `-3427667/11415217766400` | `+65267/13589544960` | `+51396613/11415217766400` |
| `beta^18*` | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |

`beta^18*` contains only cost<=16 monomial contributions; full `beta^18` still requires missing cost-18 insertions and remains `OPEN`. The `beta^12` and `beta^10` rows are exhaustive; `beta^14/beta^16` are exhaustive over connected odd supports with the disconnected-component caveat recorded in earlier report.

**Load-bearing `beta^8` obstruction survives unchanged.** The single-Wilson mismatch at order `beta^8` uses only `beta<=8` data, which the even-spin sector does not alter:
- `a_1 = 2 r_1^4 + 32 r_1^8 + ... = beta^4/128 - beta^6/768 + beta^8/1536 + O(beta^10)` with `r_1=I_2/I_1`; `1/1536 = 1/6144 + 1/2048` (planar depth-2 plus 16 bumped surfaces);
- matching `2 r_1(beta_eff)=a_1(beta)` through `beta^8` gives `beta_eff = beta^4/64 - beta^6/384 + beta^8/768 + O(beta^10)` (since `r_1(w)=w/4+O(w^3)` and `w^3` starts at `beta^12`);
- the single-plaquette Wilson prediction `a_2^Wilson = 3 r_2(beta_eff) = beta^8/32768 + O(beta^10)` versus exact `a_2 = beta^8/110592 + O(beta^10)`, ratio `(1/110592)/(1/32768)=8/27`, mismatch `1/32768-1/110592=19/884736 > 0`.

Thus the obstruction "no single-plaquette Wilson reference matches the exact one-step coarse marginal at order `beta^8`" is unchanged. What is superseded is any use of the old `beta^10+` coefficients `509/1105920, -165277/849346560, 1515833/11890851840, -3427667/11415217766400` in quantitative `(CB1)` terminal-reference budgets or in higher-order mismatch series; those must be recomputed from the corrected series (the even-spin correction already makes `beta^16` change sign). The corrected connected sector also sharpens the structural requirement: genuine multi-spin, multi-loop terms with mixed boundary (`partial E != 0`) are needed at `beta^10`, beyond the old all-half `partial S=B_0` surface class.

## 4. Ledger change, scope and reproduction

- **Ledger change (L2):** adds Theorem 1 (sharp two-box gap bracket, endpoint sharpness, exact one-box and two-box gap-certification criteria, exact `b_1(x)=9.010852311502.../T_0` and `m_eff` improvement) and Theorem 2 (corrected one-step RG-map marginal through `beta^16`, `beta^18*`; `beta^8` Wilson mismatch preserved; old higher-order coefficients flagged superseded). The repaired `(CB1)` threshold consequences are recorded in Corollary 1.
- **Open scope:** actual 4D SU(2) Wilson `A_K`, terminal strong-coupling class membership, `(CB0)`, `(CB1)`, `(CF)_SN`, `(UCA*)`, seed `E` and the mass gap remain `OPEN`. Theorem 1 is spectral algebra valid for any positive transfer operator; Theorem 2 is exact formal series. No toy-to-Wilson transfer is made.
- **Reproduce:** `python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, reads no files). Expected: `SUMMARY: PASS=106 FAIL=0`.
- **Credits (read-only inputs):** earlier report terminal-landing envelope/constants; earlier report two-box frontier/endpoint collapse; earlier report rank-aware budgets; earlier report and earlier report missing even-spin sector and corrected series; earlier report thermal-trace/blocking context. No external material copied.

| Claim | Label | Basis |
|---|---|---|
| Theorem 1: `q/s<=a_max<=sqrt(q)`, gap bracket, width `log(m_eff)/(2T_0)`, sharpness | `PROVED` | §2; checks A1-A9, B1-B5 |
| Gap-certification criteria `s<=e^{-bT_0}` (box 1) / `q<=e^{-2bT_0}` (both), `b_1(x)=9.010852311502.../T_0`, `m_eff` gain | `PROVED` | §2; checks B6-B16 |
| Corollary 1: symmetric `(CB1)` `eps_*>=eps_c` gives `X_f<=x` and `gamma_f>=b_1(x)`; below fails via frontier | `PROVED` | §2; inherited frontier |
| Theorem 2: corrected `a_1=E_c1` series through `beta^16`/`beta^18*`; `beta^8` mismatch `19/884736`, ratio `8/27` unchanged | `PROVED` exact arithmetic (uses cited even-spin enumeration) | §3; checks C1-C21, D1-D5 |
| Actual 4D SU(2) Wilson `A_K/(CB0)/(CB1)/(CF)_SN/(UCA*)/E`/mass gap | `OPEN` | scope |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
