# C10-L5 red-team 3: corrected same-budget weight thresholds, adapted-reference sharpness, and the SU(2) l2-if-and-only-if criterion

## Integrator card

- **Ledger item moved:** C10-L5 - UCA*/nonabelian character-basis and weight thresholds; exact norm contraction.
- **Opening/seed exploited:** the prior C10-L5 finite-group report (`code/checks.py`, `checks.log`, `REPORT.md`) with its sharp polytope theorem `C(G,w)=max_{class sign vertices} sum_rho w_rho |a_rho|`, its uniform table `C_unw(Q8,D4)=7/4`, `C_unw(S3,Z3)=4/3`, `C_unw(Z4)=3/2`, `C_unw(Z2)=1` and published thresholds `c*=1/C_unw`, its same-budget criterion `Omega C(G,w)<=1` with `Omega=atanh(1/(4e))/(1/(4e))`, its sharpness construction `f_pm=1+-eps h`, and its open question whether l2 is necessary for finite weighted contraction on SU(2).
- **Claims and labels (all finite-group / SU(2) one-site model class; no actual 4D Wilson claim):**
  1. `PROVED` (source audit): the prior check suite currently reruns cleanly (`PASS=107 FAIL=0`, exit 0, empty stderr, byte-identical to its checked-in log). The campaign Dossier entries asserting a Z3 assertion failure `max=8/9 vs 16/9` and `PASS=__` placeholders are stale; the exact Z3 maximum is `16/9` for `(|a1|+|a2|)^2`. `ERRATUM` to the Dossier pending flag.
  2. `PROVED` (finite-group threshold correction): the published table values `c*=1/C_unw` are thresholds for `C<=1`, not for same-budget transfer. Since `Omega>1`, at `c*` one has `Omega C = Omega > 1`, so `(UCA*) => weighted (CF)_SN` at the same KP budget fails at every published `c*`. The exact uniform same-budget threshold is `c*_RT = 1/(Omega C_unw)`.
  3. `COUNTEREXAMPLE` (exact rational, all six table groups): at the published `c*`, with adapted positive normalized reference `g` satisfying `mean(g h)=0` for the extremal sign vertex `h`, `f_pm=g(1+-eta h)`, `eta=919/10000`, `a=1`, `theta*=1/4`, we have `e^a sup|w_pm|=e eta<1/4` and `e^a ||W_+ - W_-||_{CF,c*} = 2 atanh(eta) > 1/(2e)`, contradicting the two same-budget `(CF)_SN` bounds for every `a>0`. This also repairs the normalization gap in the prior sharpness proof, where `f_pm=1+-eps h` is not normalized whenever `mean(h)!=0` (all table groups except Z2).
  4. `PROVED` (boundary equality and sharpness): at `Omega C=1` and `a=1`, the repaired construction with `eps_0=1/(4e)` attains the bound with equality: `e^1 ||W_pm||_{CF,w}=theta_W=1/4`. Thus `Omega C<=1` is necessary and sufficient, including the boundary. Normalized uniform weights have `Omega C<1` for Q8, D4, S3, Z3, Z4, but fail for Z2 (`w=1`, `Omega C=Omega>1`); `sum w^2<=1/Omega^2` is sufficient, sharp in the one-hot direction, and strictly conservative for uniform weights at `c*_RT`.
  5. `PROVED` (SU(2) criterion; answers the prior OPEN question): for weights `w=(w_d)_{d>=2}` on the nontrivial SU(2) class irreps, the sharp contraction constant `C_SU2(w)=sup_{||f||_infty<=1} sum_{d>=2} w_d |a_d(f)|` is finite if and only if `sum_{d>=2} w_d^2 < infinity`. Quantitative sandwich: `||w||_2/pi <= C_SU2(w) <= ||w||_2`, and `C_SU2(w)=sup_{finite sign patterns} ||sum_d eps_d w_d chi_d||_1`. The exact same-budget criterion is `Omega C_SU2(w)<=1`; the simple bound `Omega ||w||_2<=1` is sufficient but not necessary (`w_2=1` has `||w||_2=1` yet `C=8/(3pi)` and `Omega C<1`).
  6. `ERRATUM` (SU(2) irrep sum and profile normalization): the prior SU(2) section sums only odd `d=3,5,...` (integer spins), obtaining `pi^2/8-1`; the full nontrivial SU(2) sum over `d=2,3,...` is `pi^2/6-1=0.644934...`. Both unnormalized profiles `w_d=1/d` are safe (`Omega^2(pi^2/6-1)<1`), but the normalized `sum w^2=1` profile is not certified for same-budget transfer because `Omega||w||_2=Omega>1`; it must be scaled by `1/Omega`, or replaced by the unnormalized `1/d` profile.
- **Scope:** every theorem and counterexample is in the finite-group class-function or SU(2) one-site class-function model class. No actual 4D SU(2) Wilson terminal density, connected spin-network cumulant bound, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or mass gap is proved. Actual-Wilson targets remain `OPEN`.
- **Constants:** `Omega in [1.002833881185,1.002833887595]`, `1/Omega in [0.997174120629,0.997174127003]`, `1/Omega^2=0.9943562268...`; `c*_RT(Q8,D4)=0.56981378...`, `c*_RT(S3,Z3)=0.74788059...`, `c*_RT(Z4)=0.66478275...`, `c*_RT(Z2)=0.99717412...`; `eta=919/10000`, `e eta<0.249811<1/4`, `2(eta+eta^3/3)=0.1843174... > 1/(2e)=0.1839397...`; `sum_{d>=2}1/d^2=pi^2/6-1`, `sum_{j>=1}1/(2j+1)^2=pi^2/8-1`; `||chi_2||_1=8/(3pi)=0.848826...`, `Omega*8/(3pi)<0.85124<1`.
- **Artifacts:** `CLAIM.md`, `REPORT.md`, `code/checks.py`, `checks.log` (`SUMMARY: PASS=155 FAIL=0` after the final rerun), `source_audit.log` (line-locked rerun hashes and Dossier audit).
- **One-line public summary:** The published uniform weight thresholds `c*=1/C_unw` are not same-budget thresholds: the log factor `Omega` forces the exact same-budget threshold `c*_RT=1/(Omega C_unw)`, explicit adapted-reference counterexamples fail at every published `c*`, the boundary `Omega C=1` is attained with equality, and on SU(2) the weighted character contraction constant is finite exactly when the weights are in l2 (`||w||_2/pi <= C_SU2(w) <= ||w||_2`).
- **Ledger status change:** C10-L5 finite-model layer is corrected and sharpened: the prior "pending check repair" flag is cleared with a source audit; published `c*` table is replaced by the same-budget table `c*_RT`; the sharpness proof normalization gap is repaired; the SU(2) l2 necessity question moves from `OPEN` to `PROVED` (finite iff l2, exact same-budget criterion `Omega C_SU2(w)<=1`). Actual-Wilson `(CF)_SN`/`(UCA*)`/`E` remain `OPEN`.

---

## 1. Source audit of the prior C10-L5 report and Dossier

The prior C10-L5 source files were rerun read-only and hashed; `source_audit.log` records the exact commands and SHA-256 digests.

- `python3` rerun of the prior `code/checks.py`: exit 0, `SUMMARY: PASS=107 FAIL=0`, stderr 0 bytes, rerun output byte-identical to the checked-in `checks.log`.
- The prior `checks.err` is a 0-byte file; the prior `REPORT.md` contains `SUMMARY: PASS=107 FAIL=0` (lines 15 and 82), not `PASS=__`.
- The Z3 section of the prior checks computes `z3_abs2` on the cyclotomic pair `(a,b)=(sig0-sig1, sig2-sig1)/3` with norm `a^2-a b+b^2`; the maximum of `4*norm=(|a1|+|a2|)^2` over the 8 sign patterns is exactly `16/9` (six maximizers). Our clean-room check reproduces `max=16/9` and separately verifies `max != 8/9`. The Dossier rows claiming a Z3 failure `max=8/9` versus expected `16/9`, and the pending-repair flag in the Dossier errata list, are stale; they should be replaced by "prior check suite verified: `PASS=107 FAIL=0`, rerun identical; Z3 max `16/9`".

This audit does not alter the prior constants `Q8/D4 7/4`, `S3/Z3 4/3`, `Z4 3/2`, `Z2 1`, normalized `Q8 7/8`, `S3/Z3 C^2=8/9`, or the one-hot Q8 boundary counterexample; all are reproduced in `code/checks.py` Section A.

---

## 2. Exact same-budget threshold and normalization repair

### 2.1 Setup and the precise gap

Use the prior single-site finite-group model: a fixed positive normalized reference `g`, positive normalized densities `f_pm`, activity `w_pm=f_pm/g-1`, KP smallness `e^a sup|w_pm|<=theta_W`, connected density `W_pm=-log(f_pm/g)`, and weighted character norm `||W||_{CF,w}=sum_{rho!=1} w_rho |a_rho(W)|`. Same-budget `(CF)_SN` requires `e^a ||W_pm||_{CF,w}<=theta_W` for both parities with `theta_0+theta_W<=theta*<=a/4`.

The prior Theorem 2 upper bound is correct:
`sup_{|w|<=eps} ||-log(1+w)||_{CF,w} <= atanh(eps) C(G,w)`, because the range of `W=-log(1+w)` is `[c-atanh(eps), c+atanh(eps)]` and the convex function `Phi_w(x)=sum w_rho |a_rho(x)|` on a box is maximized at a vertex `c+atanh(eps) h`, `h in {+-1}^c`. Multiplying by `e^a=theta_W/eps` and using `atanh(eps)/eps<=Omega` gives `e^a||W||_{CF,w}<=Omega C(G,w) theta_W`. Thus `Omega C(G,w)<=1` is sufficient for all admissible `(a,theta_0,theta_W,g)`.

The gap is in the prior sharpness sentence: "choose an extremal class sign function `h` attaining `C(G,w)`; with `f_pm=1+-eps h`". This is a valid normalized density only when `mean(h)=0`. For the extremal vertices of the published table, `mean(h)` is nonzero for every group except Z2:

| group | extremal h | p_+ = mu(h=+1) | p_- = mu(h=-1) | mean(h) |
|---|---|---|---|---|
| Q8, D4 | (1,-1,1,1,-1) | 5/8 | 3/8 | 1/4 |
| S3, Z3 | (1,1,-1) | 2/3 | 1/3 | 1/3 |
| Z4 | (1,1,1,-1) | 3/4 | 1/4 | 1/2 |
| Z2 | (1,-1) | 1/2 | 1/2 | 0 |

For `g=1`, `mean(1+-eta h)=1+-eta mean(h) != 1` in the first five rows, so the sharpness witness is not a normalized density. The repair is to choose the reference `g` adapted to `h`: for `h` taking both signs, define the positive class function
`g_j = 1/(2 p_+)` where `h_j=+1`, and `g_j = 1/(2 p_-)` where `h_j=-1`.
Then `mean(g)=1`, `g>0`, and `mean(g h)=1/2-1/2=0`. Consequently `f_pm=g(1+-eps h)` are positive normalized densities, the common activity is `w_pm=f_pm/g-1=+-eps h` with `sup|w_pm|=eps`, and `W_+ - W_- = -2 atanh(eps) h` exactly, independent of `g`. Our checks verify `g>0`, `mean(g)=1`, `mean(g h)=0`, and positivity/normalization of `f_pm` exactly with Fractions for all six table groups.

### 2.2 Counterexample at every published `c*`

Let `c*_pub=1/C_unw`, with uniform weights `w_rho=c*_pub` on all nontrivial irreps, and use the extremal vertex `h` in the table. Then `Phi_{c*_pub}(h)=1`. Take `eta=919/10000`. Certified rational bounds give:

- `E_UB < 2.72` and `e eta < 0.249811 < 1/4`; with `a=1`, `theta*=1/4`, `theta_0=0`, `theta_W=1/4`, the KP clause of `(UCA*)` holds.
- `atanh(eta)>eta+eta^3/3`, and `4 E_LB (eta+eta^3/3)=1.002052... > 1`, hence `2 atanh(eta)>1/(2e)`.

If same-budget `(CF)_SN` held for both parities, subtracting `W_+` and `W_-` would give
`2 atanh(eta) = 2 atanh(eta) Phi_{c*_pub}(h) = ||W_+ - W_-||_{CF,c*_pub} <= ||W_+||_{CF}+||W_-||_{CF} <= 2 e^{-a} theta_W <= 2 e^{-a} theta* <= (a/2)e^{-a} <= 1/(2e)`,
contradicting `2 atanh(eta)>1/(2e)`. The maximum `(a/2)e^{-a}=1/(2e)` is attained at `a=1`, so this fails for every `a>0` and every admissible budget. Therefore `(UCA*)` does not imply weighted `(CF)_SN` at the same KP budget at any published `c*`, for any of the six table groups.

More generally, if `C(G,w)>1/Omega`, choose a class sign function `h` with `Phi_w(h)>1/Omega` (such `h` exists because `C(G,w)` is the supremum over the hypercube vertices), choose the adapted reference `g` with `mean(g h)=0`, and choose `eps<eps_0=1/(4e)` close enough to `eps_0` that `atanh(eps) Phi_w(h)>eps_0`. Then `e^1 sup|w_pm|=e eps<e eps_0=1/4`, while `||W_+-W_-||_{CF,w}=2atanh(eps)Phi_w(h)>2eps_0=1/(2e)`, a contradiction. Hence `Omega C(G,w)<=1` is necessary and sufficient for the same-budget implication in this one-site model.

### 2.3 Boundary `Omega C=1` is attained

Suppose `Omega C(G,w)=1`, let `h` be an extremal vertex, `g` the adapted reference, `a=1`, `theta_W=theta*=1/4`, and `eps_0=1/(4e)`. With `f_pm=g(1+-eps_0 h)` we have `e^1 sup|w_pm|=e eps_0=1/4=theta_W`, and since `W_pm=c_pm +- atanh(eps_0)h` (constant `c_pm` annihilated by nontrivial coefficients),
`e^1 ||W_pm||_{CF,w}=e atanh(eps_0) Phi_w(h)=e (Omega eps_0) C = e eps_0 = 1/4 = theta_W`.
Thus the same-budget bound is attained with equality for both parities at the exact threshold; `Omega C<=1` is sharp including the endpoint.

---

## 3. Corrected finite-group same-budget threshold table

The published `c*` values remain the correct thresholds for the inequality `C(G,w)<=1` (equivalently `e^a||W||<=theta_W` before the KP-budget conversion). For same-budget transfer the uniform threshold is `c*_RT=1/(Omega C_unw)`, with certified rational brackets from `Omega in [1.002833881185,1.002833887595]`:

| group | k | C_unw | c*_pub=1/C_unw | c*_RT bracket | sum w^2 at c*_RT | Omega C at normalized uniform | same-budget verdict |
|---|---:|---:|---:|---|---|---|---|
| Q8, D4 | 4 | 7/4 | 4/7=0.57142857 | [0.56981378, 0.56981379] | [1.29875099, 1.29875101] | 0.87747965 | safe at normalized w=1/2; fails at c*_pub |
| S3, Z3 | 2 | 4/3 | 3/4=0.75000000 | [0.74788059, 0.74788060] | [1.11865076, 1.11865077] | ~0.94548085 | safe at normalized w=1/sqrt2; fails at c*_pub |
| Z4 | 3 | 3/2 | 2/3=0.66666667 | [0.66478275, 0.66478275] | [1.32580830, 1.32580832] | ~0.86847962 | safe at normalized w=1/sqrt3; fails at c*_pub |
| Z2 | 1 | 1 | 1.00000000 | [0.99717412, 0.99717413] | [0.99435623, 0.99435624] | 1.00283388 | fails even at normalized w=1 |

Key consequences:

- **Z2 is the minimal boundary failure of normalized uniform weights.** At `w=1`, `sum w^2=1`, `C=1` and `Omega C=Omega>1`; the explicit `eta` counterexample applies with `h=(1,-1)` and Haar `g=1` (the only table group where `mean(h)=0`). For the other five groups, normalized uniform weights have enough exact-norm slack (`Omega C_norm<1`) to pass same-budget transfer.
- **At `c*_RT` the uniform weights have `sum w^2>1` for Q8/D4/S3/Z3/Z4** (and `=1/Omega^2` for Z2). The simple bound `sum w^2<=1/Omega^2` is sufficient because `C<=||w||_2`, but it is not necessary for uniform weights; the exact polytope norm `C(G,w)` controls the true threshold. In the one-hot direction of a real linear character `chi`, `C(w)=w_chi`, so `Omega C<=1` reads `w_chi^2<=1/Omega^2`; thus `sum w^2<=1/Omega^2` is sharp over all anisotropic weights, and equality is attained at `w_chi=1/Omega`.
- **Use the exact criterion `Omega C(G,w)<=1`, not `sum w^2<=1`, not `C<=1`, and not `sum w^2<=1/Omega^2` as a necessary test.** The published `C<=1` table is not a same-budget table.

---

## 4. SU(2): finite weighted contraction iff l2

### 4.1 Statement and setup

Let `G=SU(2)` with normalized Haar measure `mu`; write class functions as `f(theta)` with `theta in [0,pi]` via `tr g=2 cos theta`, `d mu=(2/pi) sin^2 theta d theta`. Irreducible characters are `chi_d(theta)=sin(d theta)/sin theta` for `d=1,2,3,...` (spin `j=(d-1)/2`); they are orthonormal in `L^2(SU(2),mu)`. For real-valued bounded class functions `f`, put `a_d(f)=int f chi_d d mu`; `d=1` is the trivial character. For weights `w=(w_d)_{d>=2}>=0`, define
`C_SU2(w) := sup { sum_{d>=2} w_d |a_d(f)| : f real class, ||f||_infty <= 1 }`, and `||W||_{CF,w}:=sum_{d>=2}w_d|a_d(W)|`.

**Theorem (SU(2) l2 criterion; PROVED).** `C_SU2(w)<infinity` if and only if `sum_{d>=2} w_d^2 < infinity`. Quantitatively,
`||w||_2 / pi <= C_SU2(w) <= ||w||_2`.
Moreover `C_SU2(w)=sup_{epsilon} ||sum_{d>=2} epsilon_d w_d chi_d||_1`, the supremum over finite sign patterns `epsilon_d in {+-1}`, computed in `L^1(SU(2),mu)`.

The upper bound is Cauchy-Schwarz plus Plancherel: `sum w_d |a_d(f)| <= ||w||_2 (sum |a_d(f)|^2)^{1/2} <= ||w||_2 ||f||_2 <= ||w||_2 ||f||_infty`. The lower bound and the dual identity are proved in the next subsections.

### 4.2 Dual sign-series identity

For any finite set `S` of nontrivial degrees and signs `epsilon_d=+-1`, let `h_S=sum_{d in S} epsilon_d w_d chi_d`. Taking `f=sign(h_S)` (a real class function with `||f||_infty=1`) gives
`sum_{d in S} w_d |a_d(f)| >= sum_{d in S} epsilon_d w_d a_d(f) = int f h_S = ||h_S||_1`,
so `C_SU2(w)>=||h_S||_1`. Conversely, for any bounded real class `f` and finite `S`, choose `epsilon_d=sign(a_d(f))` for `d in S`; then `sum_{d in S} w_d |a_d(f)| = int f h_S <= ||h_S||_1 <= sup_{S,epsilon}||h_S||_1`. Taking the monotone limit over `S` gives `C_SU2(w)=sup_{S,epsilon}||h_S||_1`.

### 4.3 Khintchine lower bound with constant 1/sqrt(3)

For real `x_1,...,x_m` and independent Rademacher signs `epsilon_j`, let `X=sum epsilon_j x_j`, `S_x=sum x_j^2`. Then `E X^2=S_x` and `E X^4=3 S_x^2 - 2 sum x_j^4 <= 3 S_x^2`. For any nonnegative random variable `Y`, interpolation gives `||Y||_2 <= ||Y||_1^{1/3} ||Y||_4^{2/3}` (equivalently `E|Y| >= (E Y^2)^{3/2}/(E Y^4)^{1/2}`). Taking `Y=|X|` yields
`E_epsilon |X| >= (S_x)^{3/2}/(sqrt(3) S_x) = sqrt(S_x/3)`.
`checks.py` also verifies this inequality exactly on a finite sample by enumerating all signs.

### 4.4 Character square-root integral bound

Fix a finite set `S` of integers `d>=1` and real `a_d=w_d` for `d in S`; set `V(theta)=sum_{d in S} a_d^2 chi_d(theta)^2 = (sum a_d^2 sin^2(d theta))/sin^2 theta`. We claim
`int_0^pi sqrt(sum_{d in S} a_d^2 sin^2(d theta)) sin theta d theta >= (sqrt(3)/2) (sum_{d in S} a_d^2)^{1/2}`,
and hence `int sqrt(V) d mu >= (sqrt(3)/pi) ||w_S||_2`.

Proof: let `f(theta)=(sum a_d^2 sin^2(d theta))^{1/2}` and integrate against the positive weight `sin theta d theta` on `[0,pi]`. Put `A=int f^2 sin theta d theta`, `B=int f^4 sin theta d theta`, `I=int f sin theta d theta`. Holder interpolation (`||f||_2 <= ||f||_1^{1/3}||f||_4^{2/3}` with respect to the finite measure `sin theta d theta`) gives `I >= A^{3/2}/B^{1/2}`. Now `A=sum a_d^2 I_d` with
`I_d=int_0^pi sin^2(d theta) sin theta d theta = 4d^2/(4d^2-1) in (1,4/3]`,
so `A>=sum a_d^2`. Also `B=sum_{d,e} a_d^2 a_e^2 J_{d,e}` with `J_{d,e}=int sin^2(d theta) sin^2(e theta) sin theta d theta <= I_d <= 4/3`, because `sin^2(e theta)<=1`; hence `B<=(4/3)(sum a_d^2)^2`. Therefore `I >= (sum a_d^2)^{3/2}/(sqrt(4/3) sum a_d^2) = (sqrt(3)/2)(sum a_d^2)^{1/2}`. Multiplying by `2/pi` from `d mu=(2/pi)sin^2 theta d theta` gives `int sqrt(V) d mu >= (sqrt(3)/pi)||w_S||_2`.

### 4.5 Completion and consequences

For a finite set `S`, average the sign sum `h_S=sum_{d in S} epsilon_d w_d chi_d` over independent Rademacher signs and apply Section 4.3 pointwise in `theta`:
`E_epsilon ||h_S||_1 = int E_epsilon |h_S(theta)| d mu(theta) >= (1/sqrt(3)) int sqrt(V(theta)) d mu(theta) >= (1/pi) ||w_S||_2`.
Hence there exists a sign pattern with `||h_S||_1 >= ||w_S||_2/pi`; by the dual identity, `C_SU2(w)>=||w_S||_2/pi` for every finite `S`. Letting `S` exhaust `{d>=2}`: if `C_SU2(w)<infinity` then `sup_S||w_S||_2 <= pi C_SU2(w)<infinity`, so `w in l2`. Conversely `w in l2` gives `C_SU2(w)<=||w||_2<infinity`. This proves the theorem and the sandwich.

**Same-budget transfer on SU(2) (PROVED, one-site class-function model).** The box convexity argument of Section 2 works verbatim with `C_SU2(w)` in place of `C(G,w)`; hence `Omega C_SU2(w)<=1` implies `(UCA*) => weighted (CF)_SN` at the same budget for every positive reference and every admissible `(a,theta_0,theta_W)`. It is sharp: if `C_SU2(w)>1/Omega`, choose a class sign function `h` (values `+-1`) with `Phi_w(h)=sum w_d|a_d(h)|>1/Omega` (possible because `C_SU2(w)` is a supremum over such sign functions by the dual identity and `f=sign(h_S)`), choose positive normalized class `g` equal to `1/(2 mu(h=+1))` on `{h=+1}` and `1/(2 mu(h=-1))` on `{h=-1}`, so `int g h=0`; then `f_pm=g(1+-eps h)` are normalized and the Section 2.2 contradiction applies. At `Omega C_SU2(w)=1`, equality is attained whenever the supremum is attained by a sign function (in particular for finite sign sums); if not attained, the inequality still holds and the extremal value is approached.

**Relation to the Cauchy-Schwarz l2 threshold.** Since `C_SU2(w)<=||w||_2`, the condition `Omega ||w||_2<=1`, i.e. `sum w_d^2<=1/Omega^2`, is sufficient. It is not necessary on SU(2): take the single weight `w_2=1` (spin-1/2 character only) and all other weights zero. Then `||w||_2=1>1/Omega`, but
`C_SU2(w_2)=sup_{||f||_infty<=1}|int f chi_2 d mu|=||chi_2||_1=(2/pi)int_0^pi |sin(2 theta)| sin theta d theta=8/(3pi)=0.848826...`,
and `Omega C_SU2(w_2)<0.85124<1` (certified rationally with Machin pi bounds), so same-budget transfer holds. The exact criterion `Omega C_SU2(w)<=1` thus strictly improves on the simple Hilbert-Schmidt threshold, which is tight only when the extremal sign function is a character of unit modulus (as in finite-group one-hot directions).

### 4.6 Erratum to the prior SU(2) profile

The prior SU(2) section (and its checks Section D) uses `j>=1`, `d_j=2j+1`, and sums `sum_{j>=1}(2j+1)^{-2}=pi^2/8-1=0.23370055...`. That is the sum over odd `d>=3`, i.e. integer spins only; it omits the half-integer spins `j=1/2,3/2,...` (`d=2,4,6,...`). The full nontrivial SU(2) sum is
`sum_{d>=2} d^{-2} = pi^2/6 - 1 = 0.6449340668...`
(both sums are certified by Machin pi bounds and convex midpoint tail bounds; `code/checks.py` Section D verifies both brackets and their strict difference).

Consequences for profiles:
- The unnormalized profile `w_d=1/d` on all `d>=2` has `sum w_d^2=pi^2/6-1`; `Omega^2 (pi^2/6-1)<0.649<1`, so it is a valid same-budget profile. The prior line quoting `pi^2/8-1` should be corrected to `pi^2/6-1` if the profile is meant to be supported on all nontrivial irreps; if only integer spins are intended, this must be stated as a restricted weight profile with zero half-integer weights.
- The normalized profile `w_d=d^{-1}/(pi^2/6-1)^{1/2}` has `sum w_d^2=1`, so Cauchy-Schwarz gives only `C_SU2(w)<=1`; since `Omega>1`, the bound `Omega||w||_2<=1` fails and same-budget transfer is not certified by this profile. The corrected normalized safe profile is `w_d=d^{-1}/(Omega sqrt(pi^2/6-1))`, which has `||w||_2=1/Omega` and `Omega C_SU2(w)<=1`; or simply use the unnormalized `1/d` profile above.

---

## 5. Checks, scope, and ledger change

`code/checks.py` is pure Python 3 stdlib, deterministic, and performs no file reads. It provides:

- Exact rational e bounds (`E_LB,E_UB`), rational `Omega` bracket via the monotone series `atanh(x)/x`, and rational Machin pi bounds.
- Clean-room finite-group enumerations and cyclotomic/Gaussian certificates for Q8, D4, S3, Z3, Z4, Z2, reproducing the prior sharp table and confirming the Z3 maximum `16/9` (not the stale `8/9`).
- Exact adapted-reference checks for all six groups (`g>0`, `mean(g)=1`, `mean(g h)=0`, positive normalized `f_pm`), verification that the naive `f=1+-eta h` fails normalization for all five nonzero-mean extremal vertices, and the exact rational certificates `e eta<1/4` and `4 E_LB(eta+eta^3/3)>1`.
- Exact rational brackets for `c*_RT`, `sum w^2` at `c*_RT`, normalized uniform `Omega C<1` for Q8/D4/S3/Z3/Z4 and `Omega C>1` for Z2, and the `Omega C=1` boundary identity.
- Exact checks of `I_d=4d^2/(4d^2-1)`, the two SU(2) sum brackets, the finite-sample Khintchine inequality, numerical sanity of the character square-root lower bound, profile safety `Omega^2(pi^2/6-1)<1`, and the exact one-weight `d=2` example `C=8/(3pi)` with `Omega C<1`.
- Final rerun: `SUMMARY: PASS=155 FAIL=0`; `checks.err` is empty.

**Scope.** All results are exact finite-group class-function algebra or SU(2) one-site (0-dimensional) class-function model-class theorems. The SU(2) theorem concerns weighted character coefficients of bounded class functions, not the actual 4D Wilson terminal density or connected spin-network cumulants on a lattice torus. No toy/model statement is promoted to actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or mass gap; those remain `OPEN`.

**Opening exploited -> result -> ledger status change.** Exploiting the prior C10-L5 sharp polytope theorem, its published `c*=1/C_unw` table, its `Omega C<=1` log criterion, and its open SU(2) l2 question, we obtained: (i) a source audit clearing the stale Dossier repair flag; (ii) the corrected exact same-budget threshold `c*_RT=1/(Omega C_unw)`, explicit adapted-reference counterexamples at every published `c*`, repair of the sharpness normalization gap, and the attained equality `Omega C=1`; (iii) the SU(2) iff-l2 theorem with quantitative sandwich and sharp `Omega C_SU2(w)<=1` criterion, plus correction of the odd-only irrep sum and normalized profile. C10-L5 moves from "finite-model resolved with a pending check-repair flag and an OPEN SU(2) l2 question" to "finite-model layer audited, threshold table corrected for same-budget use, sharpness proof repaired, SU(2) l2 criterion PROVED; actual-Wilson `(CF)_SN`/`(UCA*)`/`E` OPEN".

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
