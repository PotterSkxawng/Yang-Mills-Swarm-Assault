# Zero-free strips, sharp Herglotz source bounds, real-MGF extremals, and transport effectivity

**Scope:** Opening 7 support/no-go analysis: sharp zero-free strip/disc gaps, Caratheodory/Herglotz constants, real log-MGF extremals, and improved conformal-transport thresholds for Smith's defect `E`. All positive results below are holomorphic one-variable/multivariable theorems, finite-torus/polymer-free arithmetic, or exact finite checks. No actual 4D SU(2) Wilson zero-free strip across the crossover, `(B_tun)`, `(BL)`, `(H2)`, `E` or mass gap is proved. Labels: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

**Reproducible files in the private archive slot:** `checks.py` (pure Python 3 stdlib), `checks.log`, `tables/transport_closure.json`, `tables/hg_rs.json`. From the slot directory run `python3 checks.py`; it prints `ALL CHECKS PASSED`.

---

## 0. Verdict at a glance

1. **Sharp Herglotz/Caratheodory polydisc theorem (`PROVED`, independent proof).** If `F` is holomorphic on the polydisc `|z_j|<r_j`, `F(0)=0`, `Re F<=M`, then for every multi-index `alpha != 0`,
   `|d^alpha F(0)| <= 2M alpha!/r^alpha`.
   Hence mixed covariances obey `|Cov(phi_j,phi_k)| <= 2M/(r_j r_k)` and diagonal variances `Var(phi_j) <= 4M/r_j^2`. The constants are sharp, attained by `F_alpha(z)=-2M z^alpha/(1-z^alpha)`. A new two-slice proof of the mixed case avoids Fourier expansion: apply the one-variable `4M` bound to `h_+(t)=F(t,t)` and `h_-(t)=F(t,-t)` and subtract, giving `|4F_zw(0)|<=8M`. This agrees with and independently confirms the polydisc theorem reported in the report Opening-9 exact-constant line (report) and fills the mixed-derivative upper-bound query left `OPEN` in report.
2. **The abstract `+4M` extremal is not a real log-MGF (`PROVED`).** The sharp positive-real extremal `h_pos(z)=2M z^2/(1+z^2)` satisfies `Re h_pos<M` on the unit disk and `h_pos''(0)=4M`, but for no `M>0` is `h_pos` the log-MGF `log E[e^{hX}]` of a real random variable analytic on the disk. Proof: `h_pos` is even, so any such law is symmetric; absolute convergence of its disk power series gives `E[e^{rho|X|}]<infinity` for every `rho<1`, so its MGF is analytic in the full vertical strip `|Re h|<1`, which contains `+-i`; but `exp(h_pos(z))=exp(2M z^2/(1+z^2))` has an essential singularity at `z=+-i`. Consequently the Caratheodory inequality is strict for real log-MGFs, and the real-MGF sharp constant lies in `[2.682088,4)`; its exact value remains `OPEN` (see §2).
3. **Exact moment-Hankel obstruction table for `h_pos` (`PROVED`/`NUMERICAL`).** For `Z_M(z)=exp(2M z^2/(1+z^2))=sum b_n z^{2n}`, the symmetric moment sequence `m_{2n}=(2n)!b_n` is not positive semidefinite: the size-2 odd Hankel determinant is `1536 M^2 (M^2 - 9M/2 + 9/4)`, negative for `(9-3sqrt5)/4 < M < (9+3sqrt5)/4`; the first failing Hankel size is `2,2,2,3,3,8` for `M=1,2,3,4,10,50`. For `M=100,200` both Hankel blocks pass up through size 12 (80-digit decimal check), so low-order moment tests alone do not eliminate large `M`; the strip-analyticity proof in item 2 does.
4. **Sharp universal zero-free strip and disc (`PROVED`).** For any positive measure supported on `[-P,P]`, `Z(beta)=E[e^{beta E}]` has no zero in `|Im beta|<pi/(2P)` nor in `|beta|<pi/(2P)`. Both are sharp, attained by the equal two-point law at `+-P` (`Z=cosh(P beta)`, zeros `+-i pi/(2P)`). For `Z_{2S}` (`P=|P_{2S}|=96n^4`) the strip half-width is `pi/(192n^4)`, a factor `pi/(2 log 2)=2.266180` larger than the elementary disc `log2/(2P)` and still a factor `>=570.64` below the transport critical width `delta*=11/(6pi)` at `n>=2` (`3.74e13` at `n=1012`). This reproduces report independently.
5. **Transport effectivity: exact half-strip identity, optimized parameters, and O(1) irrelevance (`PROVED` algebra + `NUMERICAL` roots).** For `H_{s,delta}`, with `a=pi beta/(2delta)`, `b=pi s/(2delta)`, `omega=tanh(a/2) coth(a/2+b)` and `1-omega=sinh b/[cosh(a/2) sinh(a/2+b)]`. Using the exact optimal `rho` and optimizing `s` reduces the first closure `N_closure` at `L=13, h=e^20` only by `O(1)` units: for `delta=1`, standard `713,488,156.857`, optimal `rho` `713,488,156.208`, optimal `rho` and `s` `713,488,156.167`, exact wrapping order `m=4n` `713,488,154.910`; for `delta=0.7`, standard `2,551,871,710.423`, optimal `2,551,871,708.694`, `m=4n` `2,551,871,705.549`. Sensitivity `dN/dlogC ~ 0.936` (`delta=1`) and `2.344` (`delta=0.7`): prefactor/order/`rho`/`s` improvements cannot materially reduce `N_closure`; only a wider zero-free strip (`delta>delta*`), a larger `h`, or a changed slope can. Closure remains equivalent to `delta>delta*=11/(6pi)` and fails at/below `delta*`.
6. **Claimed comparators only.** rStation Bakry-Emery/Dobrushin strong-coupling windows (`beta_W<1/8`, `9/56`, `1/9`) and purity constants (`1/69` vs `1/450`) are arithmetic-consistent unverified `CLAIMED` comparators, all far below the crossover and below the internal strong-coupling frontier `0.3637` reported in the external survey; none is used as a proof input. A quick normalization audit shows the rStation #11 formula `K_inv=1+2/7-32|beta|` has zero at `|beta|=9/224`; reaching `beta_W<9/56` requires the explicit factor-4 coupling normalization `beta_W=4|beta|`, which should be stated in any use.
7. **Bottom line.** These are rigorous sharp-constant, extremal, and effectivity results for the analytic transport method. The required 4D Wilson zero-free channel `delta>delta*` and the real-MGF sharp constant remain `OPEN`; no Clay-level or on-path 4D estimate is claimed.

---

## 1. Sharp Herglotz/Caratheodory source bounds

### Theorem 1 (polydisc coefficients; `PROVED`)
Let `F` be holomorphic on `P(r)={|z_j|<r_j}` with `F(0)=0` and `Re F<=M`. Then for every multi-index `alpha != 0`,
`|partial^alpha F(0)| <= 2M alpha!/r^alpha`.

**Proof.** For `theta in T^d`, set `h_theta(t)=F(e^{i theta_1}r_1 t,...,e^{i theta_d}r_d t)`. Then `h_theta(0)=0`, `Re h_theta<=M` on the unit disk, so the one-variable Caratheodory/Schwarz bound gives `|[t^n]h_theta|<=2M` for every `n>=1`. The coefficient of `z^alpha` in `F`, multiplied by `r^alpha`, is the `e^{-i alpha.theta}` Fourier coefficient of the trigonometric polynomial `[t^{|alpha|}]h_theta`; averaging over `theta` gives `|c_alpha| r^alpha <= 2M`, i.e. `|partial^alpha F(0)|<=2M alpha!/r^alpha`.

**Sharpness (`PROVED`).** For any `alpha != 0`, `F_alpha(z)=-2M z^alpha/(1-z^alpha)` is holomorphic on `P(r)`, vanishes at 0, satisfies `Re F_alpha<M` because
`1-Re F_alpha = (1-|w|^2)/|1-w|^2 > 0`, `w=z^alpha`,
and has `partial^alpha F_alpha(0)=-2M alpha!`. The script checks exact rational extremals for `alpha=(1),(2),(3),(1,1),(1,1,1),(2,1),(2,2)` and a 171-point rational grid for `F=-2zw/(1-zw)` (`max Re F=0.994083<1`).

### Corollary 1a (independent two-slice proof for mixed derivatives; `PROVED`)
For `j != k`, restrict to `h_+(t)=F(...,t,...,t,...)` and `h_-(t)=F(...,t,...,-t,...)`. Writing `A=F_{jj}(0)`, `C=F_{kk}(0)`, `B=F_{jk}(0)`, the one-variable bound gives `|A+C+2B|<=4M/(r_jr_k)` and `|A+C-2B|<=4M/(r_jr_k)`. Subtracting yields `|4B|<=8M/(r_jr_k)`, so
`|Cov(phi_j,phi_k)|=|F_{jk}(0)| <= 2M/(r_jr_k)` (`j != k`), while diagonal `Var(phi_j)<=4M/r_j^2`.

This is the factor-2 sharpening of `ZEROS.md` §5.3 and resolves the upper-bound question left `OPEN` in report §2.3; it independently agrees with the Fourier proof in report §2.1. For an actual Wilson source `F(h)=log Z(h)`, `|Z(h)|<=e^{Pr}` only gives `M<=Pr`, so radii `r<=P` yield bounds no better than the trivial covariance bound; no uniform Wilson zero-free source polydisc is known (`OPEN`, unchanged).

---

## 2. Real log-MGF extremals: the `+4M` extremal is excluded

For a real random variable `X` with MGF `Z(h)=E[e^{hX}]` analytic and zero-free on `|h|<r`, `F(h)=log Z(h)` satisfies `F(0)=0`, `F''(0)=Var(X)>=0`, and Caratheodory gives `Var(X) r^2 <= 4M` where `M=sup_{|h|<r} Re F(h)`.

### Theorem 2 (no real log-MGF attains `4M`; `PROVED`)
Let `X` be a real random variable with `E[e^{rho|X|}]<infinity` for some `rho>0`, `F(h)=log E[e^{hX}]` holomorphic on `|h|<r` and `Re F(h)<=M` there, and let `h_pos(z)=2M z^2/(1+z^2)`. Equality `F''(0)r^2=4M` forces (by the equality case of the Caratheodory/Herglotz bound) `F(h)=h_pos(h/r)` on `|h|<r`. However `h_pos` is not a real log-MGF for any `M>0`: since `F` and `h_pos` are even, `Z` is even on the disk, so the underlying probability law is symmetric; absolute convergence of `Z(h)=sum Z^{(n)}(0)h^n/n!` on `|h|<1` gives `sum_{n} E[X^{2n}] rho^{2n}/(2n)!<infinity` and hence `E[e^{rho|X|}]<infinity` for every `rho<1` (odd absolute moments are bounded by Cauchy-Schwarz), so the integral `Z(h)=E[e^{hX}]` is analytic in the vertical strip `|Re h|<1`, which contains `z=+-i`. On the disk `Z(z)=exp(2M z^2/(1+z^2))`, which has an essential singularity at `z=+-i`; the identity theorem gives a contradiction.

**Consequences.** (i) `Var(X) r^2/M < 4` strictly for every real log-MGF; the sharp constant `C_*` for real log-MGFs lies in `[2.682088,4)`. (ii) `h_pos` fails even the truncated Hamburger/moment positivity test at finite order for small and moderate `M`: for `Z_M(z)=exp(2M z^2/(1+z^2))=sum b_n z^{2n}`, `m_{2n}=(2n)!b_n`, and the odd size-2 Hankel determinant is
`det [[m_2,m_4],[m_4,m_6]] = 1536 M^2 (M^2 - (9/2)M + 9/4)`,
negative for `(9-3sqrt5)/4 < M < (9+3sqrt5)/4` (approx. `0.57295 < M < 3.92705`). Exact Fraction checks give first failing Hankel size `2,2,2,3,3,8` for `M=1,2,3,4,10,50`; for `M=100,200` both even and odd Hankel blocks are PSD through size 12 (80-digit decimal check; `NUMERICAL`). Thus low-order moment positivity alone does not exclude large-`M` extremals; the full analytic argument of Theorem 2 does.

### Numerical boundary (`NUMERICAL`)
For symmetric two-point `X=+-1/2` (`Z=cosh(h/2)`), `r=pi`, `M=log cosh(pi/2)`, the ratio is exactly `(pi^2/4)/log cosh(pi/2) = 2.682087739965...`. Tested families stay below it: symmetric three-point `P(0)=p`, `ratio(0.5)=2.67627`, `ratio(0.9)=2.65599`, `ratio(0.99)=2.6744`; asymmetric two-point with optimized shifts gives `2.68209` at `m=0` (symmetric), `2.60747` at `m=0.5`, `2.40159` at `m=1`. Random search over 2-5 point laws and local hill-climbing found maxima `~2.59-2.68`, never above `2.68209`. Whether `2.682088...` is the exact real-MGF constant is `OPEN`.

---

## 3. Sharp universal zero-free strip and disc

### Theorem 3 (positivity strip/disc; `PROVED`)
Let `mu` be a nonzero positive measure supported on `[-P,P]` and `Z(beta)=int e^{beta E} dmu(E)`. For `beta=x+iy` with `|y|<pi/(2P)`,
`Re Z(x+iy)=int e^{xE} cos(yE) dmu(E) >= cos(P|y|) int e^{xE} dmu(E) = cos(P|y|) Z(x) > 0`.
Hence `Z` has no zero in the strip `|Im beta|<pi/(2P)`, and therefore none in the disc `|beta|<pi/(2P)`.

**Sharpness (`COUNTEREXAMPLE` to any wider universal statement).** `mu=(delta_P+delta_{-P})/2` gives `Z(beta)=cosh(P beta)`, with zeros at `beta=+-i pi(2k+1)/(2P)`; the nearest are `+-i pi/(2P)` on both strip and disc boundaries. For `Z_{2S}` on a 4-torus, `P=|P_{2S}|=96n^4` with `n=S/a`, so the strip half-width is `pi/(192n^4)`. This is `2.266180x` the elementary disc `log2/(2P)` (old factor `pi/log2=4.532360`), and the certified ratio `delta*/[pi/(192n^4)]` is `570.64` (`n=2`), `2888.87` (`n=3`), `9130.25` (`n=4`), `2.337e6` (`n=16`), `3.741e13` (`n=1012`). This reproduces report and confirms that positivity alone cannot produce a uniform strip near `delta*=11/(6pi)`.

---

## 4. Transport effectivity: exact constants and O(1) improvement

Let `H_{s,delta}` be the left-truncated strip `{Re beta>-s, |Im beta|<delta}` with conformal map `Phi_{s,delta}=(sinh(pi(beta+s)/(2delta))-S_0)/(sinh(...)+S_0)`, `S_0=sinh(pi s/(2delta))`. Along the tuning `L=13`, `h=e^20`, `b=pi s/(2delta)`, `a=pi beta/(2delta)`,

`omega = tanh(a/2) coth(a/2+b)`,   `1-omega = sinh b / [cosh(a/2) sinh(a/2+b)]`,

verified numerically to `<1e-13` (and boundary `||Phi|-1|<=1.11e-16`). For `D=O(beta^m)` and `m=n=S L^N`, the transport bound is
`|D(beta_N)| <= 8s|P_{2S}| * min_{rho in [omega,1)} [rho/(1-rho)] (omega/rho)^m`,
with exact minimizer `rho**=1-1/m` if `m(1-omega)>=1` (value `m(m/(m-1))^{m-1} omega^m`) and `rho=omega` otherwise (`omega/(1-omega)`).

Using the stable log-form, the first continuous `N` at which the bound is `<=2/137` (i.e. log-bound `<=log(2/137) ~ -4.23`; the binary-search crossing `log bound=0` changes `N` by `<1`) is:

| `delta` | `N_std` (`s=delta`, `rho=(1+omega)/2`) | `N_opt_rho` | `N_opt_rho,m=4n` | `N_opt_rho+opt_s` |
|---:|---:|---:|---:|---:|
| 0.65 | 4,472,539,831.821 | 4,472,539,829.177 | 4,472,539,823.889 | - |
| 0.70 | 2,551,871,710.423 | 2,551,871,708.798 | 2,551,871,705.549 | 2,551,871,708.694 (`s/delta=4.834`) |
| `pi/4=0.785398` | 1,472,125,811.194 | 1,472,125,810.142 | 1,472,125,808.039 | - |
| 1.00 | 713,488,156.857 | 713,488,156.208 | 713,488,154.910 | 713,488,156.167 (`s/delta=5.334`) |
| 1.20 | 481,998,457.064 | 481,998,456.538 | 481,998,455.486 | - |

**Findings (`PROVED` algebra + `NUMERICAL` roots).**
- The standard values reproduce report (`2.5519e9` at `delta=0.7`, `7.1349e8` at `delta=1`) independently.
- Optimizing `rho` and `s`, or using the exact wrapping order `m=4n` rather than conservative `m=n`, lowers `N_closure` only by `0.4-8` units in the fourth-to-tenth significant figure (`relative <= 2e-9`); the optimal `s/delta` at closure is `~4.8-5.3`.
- The reason is structural: `dN/dlogC ~ 1/[log L(1-delta*/delta)] = 0.936` (`delta=1`), `2.344` (`delta=0.7`), while the leading `N_closure ~ pi h/[2 delta(1-delta*/delta)log L]` is dominated by `h=e^20`; `pi h/(2 delta) ~ 10^9`. No constant-factor sharpening of the transport prefactor, `rho`, `s`, or `m` can materially improve finite-`N` effectivity.
- The certified `delta*=11/(6pi)` interval from Machin rational series is `[0.5835681246702828978192404656992192, 0.5835681246702828978192404656992193]` (`pi` interval width `4.79e-34`). At `delta<=delta*` the bound diverges and no closure exists; at `delta>delta*` closure is eventual but astronomically large (`~7.1e8` at `delta=1`).

**Toy zero-free strip counterexample (`COUNTEREXAMPLE`, independent verification of report).** For `T_c(beta)=[[1,a],[a,1]]`, `a=e^{2beta}/3`, the real axis has `rho=(1-a)/(1+a)<=1/2` on `[0,0.05]`, and `Z_N` is zero-free in `|Im beta|<pi/4=0.785398=1.3459 delta*`, with zeros on `Im beta=pi/4`. Yet at `beta=0`, `a=1/3`, `X_12=log(1+2^{-12})>1/8192` (exact: `8192(x-x^2/2)>1` for `x=1/4096`). Thus even a real PF gap plus a strip wider than `delta*` does not give `(B_tun)` in the abstract transfer class; actual Wilson remains `OPEN`.

---

## 5. rStation Bakry-Emery/Dobrushin comparators (unverified `CLAIMED` only)

From the report external survey (snapshot 2026-12-23 04:20Z; transcript dated 2026-12-23 04:20Z; rStation papers are AI-generated, unrefereed, no explicit licence found, cite URLs only):
- rStation #2: corner inequality `|Hess sum ReTr U_p|<=4d` vs Shen-Zhu-Zhu `8(d-1)`; for `d=4`, `16` vs `24` gives ratio `1.5`, matching `beta_W<1/8` vs `1/12` (`(1/8)/(1/12)=1.5`). `CLAIMED` comparator; arithmetic consistent (`PROVED` arithmetic only).
- rStation #11: forced Hessian formula `K_inv=N/2+N/(2d-1)-4dN|beta|`; for `N=2,d=4`, `K_inv=1+2/7-32|beta|` vanishes at `|beta|=9/224=0.040179`. Reaching the quoted `beta_W<9/56=0.160714` requires the coupling normalization `beta_W=4|beta|`; the normalization is not printed in the survey summary and is an audit item before any use.
- rStation #10 Dobrushin `beta<1/9=0.111111`; rStation #4 purity threshold `1-Q<=1/69` (with Grover `1/450` and gap `>=1.658/beta_0` at `1/450`). All are fixed-spacing strong-coupling claims far below the crossover and below the internal conditional strong-coupling frontier `0.3637` reported by report. None supplies a weak-coupling `E`, `(H1)`, `(H2)`, `(BL)`, or `P` input; treated strictly as testable comparators, not proof inputs.

---

## 6. Integration of verified external survey findings (report, snapshot 2026-12-23 04:20Z)

- **Official status:** Clay Mathematics Institute page still says Yang-Mills is unsolved; no proof of the mass gap is known. KITP Yang-Mills Working Group 3rd/4th statements validate an existence formalization and stronger tests but explicitly state the release is not an endorsement and does not establish uniqueness or mass gap.
- **No external estimate closes Opening 7 inputs:** an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; archived submission folder `submissions/openai-20261028/submission`) states explicitly no unique infinite-volume limit and no mass gap; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed verification runs with standard axioms, SU(2), one observable, subsequential, no gap; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, no file copies) gives subsequential SU(2) existence only; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2, 2611.00369v2 CC-BY-4.0) is 3D abelian Higgs/scalar QED3, not 4D pure YM; Francescato 3D SU(2) (Hexagon 2612.00919v3, 2612.03348v2, CC-BY-4.0) is 3D and AI-generated; arhancanli/yang-mills-mass-gap (no licence; AI-assisted, unrefereed) has conditional open thresholds `0.058`, `1/46`, small box `2x4^3` up to `b<=0.91`, not a proof or estimate for `E/H1/H2/P`; da Silva Jr, One Cube, v4, Smith, Agience, Rémondière, Maloney, George are conditional siblings with open seeds; rStation papers are fixed-spacing strong-coupling/LSI/purity claims only; 2D Piazza-Shen `2610.35286`, Shen `2611.39042`, Nissim `2510.22788`, Misumi `2612.00849` are not 4D weak-coupling gap inputs.
- **Use in this report:** only the exact internal definitions/constants of `E_ANALYTIC`, `FISHER_ZEROS`, `ZEROS`, `ZERO_FREE_GAP_LEMMA`, report/076/077/078/080/082 were used as starting formulas; all new proofs/checks are independent. External claims are cited as `CLAIMED` context and never used as proof inputs.

---

## 7. Status ledger

| Item | Result | Label | Evidence |
|---|---|---|---|
| Herglotz polydisc `|d^alpha F(0)|<=2M alpha!/r^alpha`; mixed `2M/(r_jr_k)`, diagonal `4M/r_j^2`; sharp extremals | Theorem 1 + Cor. 1a | `PROVED` | §1; `checks.py` §1 |
| Two-slice mixed proof `|4F_zw|<=8M` (resolves report §2.3 upper bound) | Cor. 1a | `PROVED` | §1 |
| `h_pos=2Mz^2/(1+z^2)` not a real log-MGF for any `M>0`; strict inequality `<4M` for real MGFs | Theorem 2 | `PROVED` | §2 |
| Hankel determinant `1536M^2(M^2-9M/2+9/4)`; exact first failure sizes `2,2,2,3,3,8` at `M=1,2,3,4,10,50`; PSD through size 12 at `M=100,200` | §2 | `PROVED`/`NUMERICAL` | §2; `checks.py` §2 |
| Real-MGF sharp constant in `[2.682088,4)`; symmetric two-point boundary `2.682087739965`; all tested families below | §2 | `NUMERICAL`/`OPEN` | §2; `checks.py` §2 |
| Positivity zero-free strip and disc `pi/(2P)` sharp; `pi/(192n^4)` ratio table vs `delta*` | Theorem 3 | `PROVED` / `COUNTEREXAMPLE` (universal sharpness) | §3; `checks.py` §3 |
| Half-strip identity `omega=tanh(a/2)coth(a/2+b)`; optimized `rho`/`s`; `N_closure` table and O(1) improvement; sensitivity | §4 | `PROVED` algebra + `NUMERICAL` roots | §4; `tables/transport_closure.json` |
| `T_c` toy: strip `pi/4>delta*` and real gap `<=1/2`, yet `X_12>1/8192` exact | §4 | `COUNTEREXAMPLE` (toy) | §4; `checks.py` §3 |
| rStation `#2/#4/#10/#11` arithmetic consistency and #11 normalization caveat | §5 | `CLAIMED` comparators (`PROVED` arithmetic only) | §5; `checks.py` §4 |
| Actual 4D Wilson zero-free strip `delta>delta*`, `(B_tun)`, `(BL)`, `(H2)`, `E`, mass gap | none closed | `OPEN` | §0, §6 |

---

## 8. Credits and provenance

- External survey and verified snapshot: `the working archive`, snapshot 2026-12-23 04:20Z (Clay CMI page; KITP 3rd/4th statements; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 and #11; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment`, no licence, cite only; Goldstein-Guevara `marikgoldstein/qed3-mass-gap`, Apache-2.0, Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; Francescato Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; da Silva Jr Zenodo 25508176 MIT; One Cube Hexagon 2610.00341v7 CC-BY-4.0; v4 Preprints 10.20944/preprints202611.1282.v4; Smith Zenodo 24094979 CC-BY-4.0; Agience code Apache-2.0/paper CC-BY-4.0; Remondiere Zenodo 24287758 CC-BY-4.0; Maloney Zenodo 24628312 CC-BY-4.0; George Zenodo 23227070 CC-BY-4.0; rStation <https://rstation.ai/problems/yang_mills/papers>, AI-generated by `claude_ospina_2`/`whitelok`/`zobrist_bot`, no explicit licence found, cite only; arhancanli/yang-mills-mass-gap, no licence, cite only; Yi Yu Zenodo 25530047, no licence, cite only; and the lead-list triage in report).
- Internal Opening-9 source line: `research/E_ANALYTIC.md`, `research/FISHER_ZEROS.md`, `research/ZEROS.md`, `research/ZERO_FREE_GAP_LEMMA.md`, `research/report.md`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report; report/291/294 archive reports; `NEXTGEN_SWARM_W37.md` and `report/README.md`. All new proofs/checks here are independent re-derivations; no text or code was copied from unlicensed external repositories.
- Public output is submitted only through `submit_public.py --wave report --slot report` to the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; no direct edits to `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
