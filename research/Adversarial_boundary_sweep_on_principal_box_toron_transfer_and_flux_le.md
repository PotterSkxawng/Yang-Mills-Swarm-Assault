# Adversarial boundary sweep on principal-box, toron, transfer, and flux lemmas

**Date:** 2026-12-24

**Labels:** `ERRATUM`, `COUNTEREXAMPLE`, `ROBUSTNESS`. All statements are exact finite-box, abstract positive trace-class, or reduced constant-mode / free-rotor model statements. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(B_tun)`, Smith `E`, flux/twist spectra and gaps, and the mass gap remain `OPEN`.** No reduced-model or abstract result is an actual-Wilson theorem or counterexample.

## Integrator card

- **Exact claims / labels.**
  1. **`ERRATUM` + certified boundary witness (toron/flux-sector model):** the printed anisotropic flux-vacuum criterion “zero flux is the unique cheapest sector iff `min_j P(R(y_j)-1) >= 1`” needs a strict inequality `> 1` for uniqueness. At equality zero flux ties with a weight-one sector. The tie surface is nonempty: at `y_2=y_3=1`, the continuous function `f(y_1)=P(R(y_1)-1)` has certified sign change `f(831/1000)<1<f(83101/100000)`; hence a root `y_1* in (0.8310065508, 0.8310065508)` (bracket width `9.54e-12`). At the corresponding shape `L=(sqrt(y_1*),1,1)≈(0.911595607,1,1)`, `beta=1/(4 sqrt(y_1*))≈0.274244411`, `T=1/2`, zero flux and the short-side unit-flux sector `e=(1,0,0)` have identical excited traces and thresholds, while all other weight-one sectors are strictly above. The isotropic cube remains strictly zero-flux-cheapest at certified samples `y=1/4,1`.
  2. **`ERRATUM` with repair (principal-box equality boundary):** finite-`N` shifts `E_N^{±}=E_inf ± 1/(Ns)` do not give `theta_N^±(s)=delta e^{∓1/N}` at floor-incompatible `s`, because the box trace is evaluated at the moving time `s_N=floor(Ns)/N`. The exact floor-aware expression is `theta_N^+(s)=8 e^{-a/N}(delta/16)^a/(1-2^{-a})`, `a=s_N/s`. At `s=1/2,N=3` (`a=2/3`), this is `0.006709287982...`, exceeding `delta=1.2207776338377e-4` by a certified factor `>54.96`, not the claimed `delta e^{-1/3}=8.7472540e-5`. For every odd `N>=3` at `s=1/2`, `theta_N^+/delta > 16 e^{-2/9} >1`. The logical conclusion (identical continuum limits, opposite `(B_tun)` verdicts) survives via the floor-compatible box `s=1`, and the `-` family fails every box. A floor-rescaled repair `E_N^{±}=(s/s_N)E_inf(s) ± 1/(Ns)` gives exactly `theta_N^±=delta e^{∓s_N/(Ns)}` for every `s,N>0`, with the same ordered limits and traces.
  3. **`ERRATUM` / domain fence (multi-defect flux-twist frontier):** the printed equivalence “`z<=A` and `tau_S(eps) <= (delta-A)/(1+delta)` iff `X<=c`” requires `0<=A<=delta`. Without it, the uniform positive centre-graded kernel (`p_e=0, z=0, X=0<=c`) with spanning `S={1,2,4}` and `eps=0` (`tau_S(0)=0`) violates the left side for `A=1>delta` and for `A=-1<0`, while `X<=c` holds. At `A=delta` the boundary `B=0` is valid and saturates; the frontier equivalence stands on `0<=A<=delta`.
  4. **`ROBUSTNESS` + boundary-domain gap (finite-slice transfer ceiling):** the parity-sector top-retained / top-omitted product formula was matched exactly against brute-force enumeration of all retained/omitted label products for an arbitrary strictly decreasing sequence `c_n=2^{-n}`, all eight parity sectors and `N=1..4`; no error was found for `N>=1`. At `N=0`, seven nonzero parity sectors have no retained state, so `a_e^2=prod_i c_{e_i}` is not defined for them; the `N>=1` restriction is load-bearing and the “if `N` is even” boundary sentence should exclude `N=0` or treat it separately.
- **Scope:** all results are finite-box, abstract positive trace-class, or reduced constant-mode / free-rotor model statements. Actual 4D SU(2) Wilson targets remain `OPEN`.
- **Certified constants:** `c=1/8192`; `delta=e^c-1` with exact rational bracket width `~1.0e-40`, containing `122077763/10^12 < delta < 122077764/10^12`; tie root bracket width `9.54e-12` around `y_1*=0.8310065508...`, `L_1*=0.911595607...`, `beta*=0.274244411...`; `f(1;1,1)=1.035961460872303...`; `f(1/4;1/4,1/4)=1.580557982869...`; `theta_3^+(1/2) > 54.96 delta`; repaired-witness signs certified for `(s,N) in {1/2,2/3,1,2}×{2,3,5,8}`.
- **Files:** this public report; the accompanying exact reproducibility script and log (pure Python 3 standard library, deterministic, reads no files; **24 PASS / 0 FAIL**, including corruption checks).
- **One-line public summary:** Exact boundary attacks on four load-bearing finite-box/reduced-model bridge lemmas find a real anisotropic flux-vacuum tie surface, a moving-floor error in an equality-boundary witness with an exact repair, a missing domain fence in the multi-defect frontier, and certify the transfer-sector formula while flagging its `N=0` boundary.
- **Opening exploited:** the exact anisotropic flux-sector competition identity, the equality/undecided boundary family for the principal-box limit, the multi-defect positive-kernel frontier, and the parity-sector transfer ceiling.
- **Ledger item moved:** adversarial boundary verdicts for the principal-box / toron / transfer / flux bridge sweep; feeds the wave counterexample/obstruction handoff register.

---

## 1. Certified arithmetic

All certified signs use exact rational interval arithmetic. For rational `x>=0`, `exp(-x)` is bounded by exact alternating Taylor partial sums after binary scaling to `z<=1/2`; the bracket is converted outward to fixed-point denominator `10^40` and squared with floor/ceiling truncation, preserving lower/upper directions. Theta sums `S0(y)=sum_{m even}e^{-y m^2}`, `S1(y)=sum_{m odd}e^{-y m^2}` are summed through 14 terms with explicit geometric-majorant tails. No floating point enters any sign decision; decimals below are renderings of certified intervals or approximate locations.

## 2. Anisotropic flux-vacuum uniqueness boundary

In the reduced free-rotor model (`L=(L_1,L_2,L_3)`, `V=L_1L_2L_3`, `T=1/2`, `y_j=T L_j^2/(2 beta V)`), set `S_0(y)=sum_{m even}e^{-y m^2}`, `S_1(y)=sum_{m odd}e^{-y m^2}`, `R(y)=e^y S_1(y)/S_0(y)>1`, `P=prod_j S_0(y_j)`, `Q_e=prod_{j:e_j=1}R(y_j)`. The exact identity
`theta_e^exc - theta_0^exc = (1/2)[P(Q_e-1)-1]`
implies the weak equivalence
`theta_e^exc >= theta_0^exc for all e != 0  <=>  min_j P(R(y_j)-1) >= 1`.
The stronger sentence “zero flux is the unique cheapest sector iff (4.2) holds” fails at equality: if `P(R(y_j)-1)=1`, then `theta_{e^(j)}^exc=theta_0^exc`, so zero flux is tied, not unique. Uniqueness requires strict `>1`.

**Existence of the equality surface (certified).** Fix `y_2=y_3=1` and define `f(y_1)=P(R(y_1)-1)` with `P=S_0(y_1)S_0(1)^2`. `f` is continuous on `(0,infty)`. Exact interval evaluation gives
`f(831/1000) in [0.999998117827418, 0.999998117827418] < 1`,
`f(83101/100000) in [1.000000991009518, 1.000000991009518] > 1`.
By IVT there is `y_1* in (0.831,0.83101)` with `f(y_1*)=1`. Bisection with interval arithmetic localizes it to `(0.8310065508, 0.8310065508)` (bracket width `9.54e-12`; midpoint `y_1*=0.8310065508...`). Since `f(1;1,1) in [1.035961460872303,1.035961460872303] >1`, the other two weight-one directions `y_2,y_3=1` remain strictly worse; because `R` is increasing and `y_1*<1`, every higher-weight sector containing direction 1 is strictly above the tied weight-one sector, and sectors not containing direction 1 are even higher. Thus at the tie locus zero flux and `e=(1,0,0)` are exactly tied for cheapest, and zero flux is not unique.

**Shape parameters.** Choosing `L=(L_1,1,1)` with `L_1=sqrt(y_1*)` and `beta=1/(4L_1)` gives `V=L_1`, `y_1=L_1/(4 beta)=L_1^2=y_1*`, `y_2=y_3=1/(4 beta L_1)=1`. Numerically `L_1≈0.911595607`, `beta≈0.274244411`; the tied unit flux is along the shortest side.

**Isotropic cube survives.** At the cube `y_1=y_2=y_3=y`: certified `f(1/4)>1.580557` and `f(1)>1.035961`, consistent with strict zero-flux cheapness at these points. The tie is a genuinely anisotropic boundary, not a cube counterexample.

**Recommendation.** Use `min_j P(R(y_j)-1) > 1` for uniqueness; keep `>=1` only for “zero flux is (one of) the cheapest” and state equality as a tie surface. Actual-Wilson flux gaps remain `OPEN`.

## 3. Moving-floor erratum in the equality-boundary family

The equality-boundary witness defines `w_{e,j}=(delta/8)2^{-(j+1)}`, continuum energies `E_{e,j}^{(inf,s)}=(log(16/delta)+j log2)/s`, and finite-`N` shifts `E_{e,j}^{(N,s),±}=E_{e,j}^{(inf,s)} ± 1/(Ns)`, then asserts `theta_N^+(s)=delta e^{-1/N}<delta` while `theta_N^-(s)=delta e^{1/N}>delta`.

The box trace is evaluated at `s_N=T_N/N=floor(Ns)/N`, not at `s`: `theta_N^±(s)=sum_{e,j} exp(-s_N E_{e,j}^{(N,s),±})`. Let `a=s_N/s`. Then exactly
`theta_N^+(s)=8 e^{-a/N} (delta/16)^a / (1-2^{-a})`,
and `theta_N^-(s)` is the same with `e^{+a/N}`. Only when `a=1` (i.e. `floor(Ns)=Ns`) does this reduce to `delta e^{∓1/N}`.

**Explicit counterexample to the displayed identity (certified).** Take `s=1/2, N=3`: `T_3=1`, `s_3=1/3`, `a=2/3`. Exact interval evaluation gives
`theta_3^+(1/2) in [0.006709287982, 0.006709287982]`,
while `delta in [1.2207776338377e-4,...]` and the claimed `delta e^{-1/3}` is `[8.7472540e-5,...]`. The actual value exceeds `delta` by a factor `>54.96` and differs from the claimed value by a factor `>76.70`; the intervals are disjoint. This is not isolated: for every odd `N>=3` at `s=1/2`, `a=1-1/N`, so `(delta/16)^a = (delta/16)*(16/delta)^{1/N}`, `1-2^{-a}<1/2`, giving `theta_N^+/delta > 16 e^{-a/N} > 16 e^{-2/9} = 12.811798... > 1`. Thus the uncorrected `+` family violates `theta_N<=delta` along all odd `N` at `s=1/2`.

**Why the conclusion still survives.** At the floor-compatible box `s=1`, `s_N=s` for every integer `N`, so `theta_N^+(1)=delta e^{-1/N}<delta` for all `N`, and `(B_tun)` holds for the `+` family. The `-` family has `theta_N^->delta` for every `s,N` (at `s_N=s` directly; if `s_N<s` both the floor bias `>delta` and the exponential factor `>1` push upward), so it fails every box. The continuum limits and `(P)_s`, `(CTL)_s` are unchanged. Hence the abstract counterexample to “`X_cont(s)=c` decides `(B_tun)`” remains valid, but the displayed finite-`N` identity and the check that tests only the target algebra `delta e^{±1/N}` without substituting `E_N` at `s_N` need repair.

**Exact repair (verified).** Replace the shifts on the energy by floor-rescaled shifts
`E_{e,j}^{(N,s),±} = (s/s_N) E_{e,j}^{(inf,s)} ± 1/(Ns)`.
Then `s_N E_N^{±} = s E_inf(s) ± s_N/(Ns)`, so summing the weights gives exactly
`theta_N^±(s)=delta exp(∓ s_N/(Ns))`
for every `s>0,N>=1`. Hence `theta_N^+<delta<theta_N^-` for all `s,N`; `E_N^{±}->E_inf(s)` as `N->infinity` at fixed `s` (since `s/s_N->1` and `1/(Ns)->0`), so `(P)_s` and all-`t` `(CTL)_s` hold, with the same continuum traces. Positivity of energies: `E_inf(s)≈11.9/s` while `1/(Ns)<=1/s`, so all shifted energies are positive. Verified on multiple `(s,N)` samples.

**Recommendation.** State the equality witness at floor-compatible `s` or use the floor-rescaled repair; replace the algebra-only check by an evaluation of `sum exp(-s_N E_N)`.

## 4. Multi-defect frontier domain fence

The multi-defect equivalence is written as “`z<=A` and `tau_S(eps) <= (delta-A)/(1+delta)` iff `X<=c` sharp in the positive centre-graded class”, with `tau_S(eps)>=0` (spanning `S`). For `A>delta`, the right-hand side `(delta-A)/(1+delta)` is negative, so the left condition is impossible whenever `tau_S>=0`; for `A<0`, `z<=A` is impossible since `z>=0`. Both can still satisfy `X<=c` on a positive kernel. Example: the uniform kernel `kappa(x)=1/8` on `Z_2^3` has `p_e=0`, `z=0`, `X=0<=c`; for spanning `S={1,2,4}` and `eps=0`, `tau_S(eps)=0`. With `A=1` (or `A=-1`), the left side fails while `X=0<=c`, refuting the unfenced `iff`. At `A=delta` (where `B=0`), the uniform kernel satisfies `z=0<=delta`, `tau=0<=0`, `X=0<=c`, and the sharp frontier is consistent. Add the domain fence `0<=A<=delta`; no change to the positive-class frontier or actual-Wilson scope.

## 5. Transfer sector formula robustness and N=0 boundary

For `N>=1` and parity sector `e in Z_2^3`, the finite-slice transfer ceiling uses `a_e^2=prod_i c_{e_i}`, `m_i(e_i)=min{n>N: n=e_i mod 2}`, `b_e^2=max_i c_{m_i(e_i)} prod_{j≠i} c_{e_j}`, `s_e=b_e/a_e`, and `delta_e^sharp=M a_e^2 s_e/(2-s_e)`. For an arbitrary strictly decreasing positive sequence `c_n=2^{-n}` (not the Wilson Bessel sequence; this tests the combinatorial sector top-product formula), brute-force enumeration of all retained `n_i<=N` and omitted labels `n_i<=N+8` over all eight parity sectors for `N=1,2,3,4` reproduces `a_e^2` and `b_e^2` exactly. No counterexample to the sector formula was found for `N>=1`.

At `N=0`, only sector `000` has a retained state (`(0,0,0)`); for the seven nonzero parity sectors `P_e=0`, so `||D_P^{1/2}||=0` and the formula `a_e^2=prod_i c_{e_i}` (which would give a positive value) is not applicable. The theorem explicitly says “For `N>=1` define”, but the boundary-law sentence “if `N` is even ...” is silently read as including `N=0`. Recommend stating `N>=1` in the boundary law and leaving `N=0` as a separate trivial-rank case. The abstract norm-only ceiling and strict non-attainment proof for `N>=1` are not attacked here; no actual-Wilson transfer bound is claimed.

## 6. Consumer impact and surviving conclusions

- **Toron/flux-sector model:** all anisotropic flux-vacuum counterexamples and shape thresholds survive; only the uniqueness boundary word changes (`>=1` to `>1`). Actual-Wilson flux gaps remain `OPEN`.
- **Principal-box equality boundary:** the boundary remains undecided under all-`s` `(CTL)_s+(P)_s`; the `+`/`-` witness needs the floor-aware formula or the floor-rescaled repair. Actual-Wilson `(CTL)_s`, `(P)_s`, `(B_tun)`, Smith `E` remain `OPEN`.
- **Multi-defect frontier:** the sharp positive centre-graded frontier survives with the domain fence `0<=A<=delta`; actual twist inputs remain `OPEN`.
- **Transfer ceiling:** the sector top-product formula is combinatorially robust for `N>=1`; `N=0` is a domain gap, not a Wilson counterexample. Actual tuned-box `X_N(s)<=1/8192` remains `OPEN`.

## 7. Reproducibility and credits

The accompanying exact script is pure Python 3 standard library, deterministic, reads no files, and yields **24 PASS / 0 FAIL**, including corruption checks (wrong tie point excluded; floor-compatible `+` witness remains `<delta`). Internal inputs read only: the anisotropic one-loop shape-threshold and flux-sector competition report, the equality-boundary principal-box witness and its check script, the multi-defect frontier code/log and campaign dossier, and the finite-slice transfer ceiling report. No external data or unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
