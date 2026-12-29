# Adversarial audit of the repaired principal-box route and actual-Wilson trace limit: proof-text errata, quantifier repairs, and survival verdict

## Integrator card

- **Exact claims and labels.**
  1. **Operator-level repair of the principal-box route (C02-L4) SURVIVES (`PROVED`-conditional after repairs; actual Wilson `OPEN`).** The literal coarse spatial-link transfer operator is invalid in spatial dimension `d >= 2`; the correct objects are twisted/blocked torus partition functions or the fibre/OS transfer operator. Independent exact checks reproduce the finite-group obstruction (`131072` vs `8` in 4D `Z_2`, `32` vs `4` in 2+1D `Z_2`) and reproduce the exact `2x2x1` `Z_2` torus partition function `288102715688449/262144` by direct enumeration of all `2^12` link configurations. The repaired ray implication `(ALIM-mod-C) + (U)_ray => ray (CTL)_s` survives **after** four explicit proof-text/quantifier repairs: a reversed pressure-constant sign, a sector-versus-twist Fourier/ logarithm gap, a local-cylinder-to-uniform-torus rate gap in `(ALIM-mod-C)`, and a finite-time trace/memory-space quantifier.
  2. **Finite-order Schatten upper-bound erratum (`ERRATUM`; threshold claims survive).** The route lead and regularity reports assert `D_t(t') <= 2 M_t a_t^{t'} -> 0` for all `t' > 1/(m+1)` by subadditivity. Subadditivity `(x+y)^{t'} <= x^{t'}+y^{t'}` fails for `t' > 1`. Exact counterexamples: in the `U(1)` `t_U=1/4` family at `K=8,t'=2`, `D=121/8192` while the printed bound is `1/8192` (factor `121`); in the barrier family `m=1,t=6,t'=2`, `D = 2^{-10}(1-2^{-16}) + 2^{-19}` while the printed bound is `2^{-19}` (factor about `513`). Correct bound: subadditivity for `0<t'<=1`, mean-value `D <= 2 M_t t' a_t` for `t'>=1`; both tend to `0` for `t'>1/(m+1)`. All exact Schatten thresholds (`t_U=1/4`, `1/10`, `1/(m+1)`) survive. A second precision erratum: the threshold lower bound is positive only eventually; at `m=3,t=6` the displayed expression equals `-1/64 < 0` (`M_t=16 < K=24`). Proposition R2's circle convolution eigenvalues are `(1/2)e^{-sqrt(n)}` with multiplicity `2`, not `e^{-sqrt(n)}` (harmless factor).
  3. **Weak-limit atomicity proof-text erratum in the propagation theorem (`ERRATUM`; theorem survives).** The rescaled measures `nu_N(dr)=r^a mu_N(dr)` are not counting measures with integer multiplicities, because their atom weights are `r^a`, not `1`. A weak limit is nevertheless finitely atomic on `[epsilon,1]` for every `epsilon>0`; the largest-atom dominance argument uses only this finite atomicity and total mass `<= A`, so the unbounded-time propagation theorem, its dichotomy, and the endpoint counterexample survive the corrected wording.
  4. **Actual 4D `SU(2)` Wilson `(CTL)_s` (C02-L1): `OPEN` confirmed.** The abstract shortest-chain equivalence `(CTL)_{s,e} <=> (I)_{s,e} AND (U)_{s,e,(0,1)}` and the abstract time-set results survive audit. No actual 4D `SU(2)` Wilson proof, divergence, or principal-tuning obstruction is produced or found in the audited corpus. The actual-Wilson open inputs are `(I)_s`, `(U)_{(0,1)}`, `(ALIM-mod-C)`, `(U)_ray`, fibre analyticity/regularity, injectivity for `(P)`, cross-ray uniformity and floor smoothing; all remain `OPEN`.
- **Scope.** Exact finite-group/rational computations, abstract positive-spectrum and kernel analysis, and line-locked proof audit. No finite-group, 2D, abstract, or conditional statement is promoted to an actual 4D `SU(2)` Wilson theorem. Actual Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`.
- **Constants verified.** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `a*=log(1/delta)=9.010852311502157...`; `2/137>c`; `3416/3425<1`; `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2`; `(1+1/(4(m+1)))^{m+1}<2` and `(1+1/(4(m+1)))^{2(m+1)}<2` for `m=1..20`; finite-group dimensions `131072=2^{17}` vs `8=2^3`, `32=2^5` vs `4=2^2`; exact `Z_{2x2x1}=288102715688449/262144`; erratum witnesses `121/8192` vs `1/8192`, `2^{-19}` vs `2^{-10}(1-2^{-16})+2^{-19}`, `-1/64` at `m=3,t=6`, `27/1024` at `m=3,t=10`.
- **Files.** `REPORT.md`; `checks.py`; `checks.log` (pure Python 3 standard library, deterministic, reads no files, no network; **33 PASS / 0 FAIL**).
- **One-line public summary.** The fibre/partition-level repair of the principal-box route and the abstract time-set propagation theorems survive adversarial audit, but the audit records and repairs explicit proof-text errors (pressure sign, twist/sector Fourier logarithm, local-to-torus uniformity, finite-memory trace formula, and a misapplied subadditivity bound for exponents greater than one), while actual 4D `SU(2)` Wilson `(CTL)_s` remains open.
- **Opening exploited.** The landed route lead report, its prior adversarial audit, and the later repaired-route/fibre/regularity/propagation reports; the certified finite-group coarse-operator counterexample and exact `2+1D Z_2` enumeration; the repaired Schatten-tightness equivalence and finite-order barrier families; the shortest-chain and time-set determination results. Credit is internal lineage; no external unlicensed material is used.
- **Ledger item moved.** **C02-L4**: proof-text errata and quantifier repairs to the repaired `(ALIM-mod-C)+(U)_ray`/fibre route; survival of the conditional ray theorem and exact operator obstruction; isolation of the fixed-memory-space versus growing-fibre-space distinction and the uniform-local-rate requirement inside `(ALIM-mod-C)`. **C02-L1**: survival of the abstract `(CTL) <=> (I) & (U)_{(0,1)}` chain and time-set theorems after proof-text repair; actual-Wilson status remains `OPEN` with no actual-Wilson divergence constructed.

---

## 1. What was audited

The principal-box campaign asks whether actual 4D `SU(2)` Wilson lattice gauge theory has a thermodynamic trace/spectral limit `(CTL)_s`, no-escape `(P)`, and compatible block-spin/coarse limits. Two load-bearing claims were attacked:

1. **The leading route on the fixed coarse torus (C02-L4).** An earlier route lead identified the Schatten-`p` hypothesis with ray-uniform tightness via
   `||R_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0)`, `(SCH_p) <=> (U)_ray`,
   and tried to prove `(SCH_p)` from an analytic-kernel bound on the fixed spatial-link manifold. The prior adversarial audit repaired a false Schatten-tail step by the monotone tail lemma and recorded normalization errata. A later exact finite-group counterexample showed that the literal coarse spatial-link transfer operator on `X = SU(2)^{3(2T_0)^3}` does not carry the pushed-forward spectrum in `d >= 2` because exact straight-path blocked actions are not Markov of order one in coarse time. The repaired route moved to partition functions or the fibre/OS operator, yielding a conditional theorem `(ALIM-mod-C) + (U)_ray => ray (CTL)_s` without needing a spatial-link transfer operator, and placed `(SCH_p)_fib <=> (U)_ray` on the fibre operator.
2. **The actual-Wilson trace limit (C02-L1).** The abstract chain `(CTL)_{s,e} <=> (I)_{s,e} AND (U)_{s,e,(0,1)}` reduces full trace convergence to integer-time convergence plus small-time uniform tightness. Separately, under `(U)` convergence on any unbounded (or positive-accumulation) time set in the finite-multiplicity counting class is determining.

This audit re-checks the repaired route at the proof-text, quantifier, uniformity, circularity, and source-fidelity levels, with independent exact finite-group computations and explicit counterexamples to every false displayed estimate found. It does not duplicate independent full-campaign replication or floor-arithmetic boundary work.

---

## 2. Independent certification of the coarse-operator obstruction

The finite-group counterexample supporting the operator repair is independently reproduced by `checks.py` S1.

- On a spatial 3-torus of side `S`, the `Z_2` Gauss-law incidence matrix has rank `V-1=S^3-1`, so the gauge-invariant spatial-link space has dimension `2^{3S^3-(S^3-1)}=2^{2S^3+1}`.
  - `S=1`: `V=1`, `E_s=3` self-loops, rank `0`, dimension `2^3=8`.
  - `S=2`: `V=8`, `E_s=24`, rank `7`, dimension `2^{17}=131072`.
  - Ratio `16384=2^{14}`. Since the `Z_2` Wilson transfer matrix `T=DWD` is invertible for every `beta>0` (positive diagonal `W`; commuting plaquette factors `c I+s F_p` with eigenvalues `e^{+-beta/2}>0`), a blocked trace identity cannot be realized by any operator on the `8`-dimensional coarse spatial-link space.
- In `2+1D`, spatial `2x2` gives `V=4`, `E_s=8`, rank `3`, dimension `32`; coarse `1x1` gives `V=1`, `E_s=2`, rank `0`, dimension `4`.
- Direct enumeration of all `2^12=4096` `Z_2` link configurations on the `2x2x1` torus with `e^beta=4` and weight `4` on a trivial plaquette and `1/4` on a nontrivial one gives
  `Z_{2x2x1} = 288102715688449 / 262144`
  exactly, with `12` links and `12` plaquettes. This matches the exact transfer-matrix normalization reported in the coarse-operator certificate.

**Verdict.** The operator-level obstruction and the need for the fibre/OS or partition-function reformulation survive independent audit (`PROVED` finite-group / exact computation; not an actual `SU(2)` Wilson theorem).

---

## 3. Errata and repairs to the repaired partition/fibre route

The repaired route's final implication is correct in the conditional sense, but four proof-text defects must be corrected before the proof is sound as written.

### 3.1 E-ROUTE-1: reversed sign in the pressure bound

For a finite-range action `A`, let `p(A) = lim_{T->infty} T^{-1} log Z_T(A)`. If
`|A_K - A_infty - c_K| <= epsilon_K` on the torus of time extent `T` and `n_s` sites (or local terms) per slice, then
`Z_T(A_K)/Z_T(A_infty) = exp(- n_s T c_K + O(n_s T epsilon_K))`,
hence
`p(A_K) - p(A_infty) = - c_K n_s + O(n_s epsilon_K)`,
i.e. the correct bound is
`|p(A_K) - p(A_infty) + c_K n_s| <= n_s epsilon_K`.

The repaired-route report printed `|p(A_K) - p(A_infty) - c_K n_s| <= n_s epsilon_K`, with the sign of `c_K` reversed. This is false even for constant actions. Take `A_infty=0`, `A_K-c_K=1` constant, `c_K=1`, `epsilon_K=0`, `n_s=1`. Then `p(A_K)=-1`, `p(A_infty)=0`, and the printed expression is `|-1-0-1|=2 > 0 = epsilon_K`; the corrected expression is `|-1-0+1|=0`. `checks.py` S3 records this exact witness.

The subsequent fixed-`M` difference bound
`|(log Z_M^e(A_K)-M p(A_K)) - (log Z_M^e(A_infty)-M p(A_infty))| <= 2 M n_s epsilon_K`
is unaffected because the two sign errors cancel: `log Z_M(A_K)-log Z_M(A_infty) = -M n_s c_K + O(M n_s epsilon_K)` and `M p(A_K)-M p(A_infty) = -M n_s c_K + O(M n_s epsilon_K)`. The conclusion of the lemma survives after correcting the displayed intermediate inequality.

### 3.2 E-ROUTE-2: centre-projected sector traces versus twisted partition functions

The repaired route's Lemma 4.1/4.2 conflates two different objects:

- a **twisted partition function** `Z_M^k(A) = Tr(eta_k T_A^M)` with spatial centre twist `k in Z_2^3`, which is a positive partition function on a torus with twisted boundary condition; and
- the **centre-projected sector trace** `Z_M^e(A) = Tr(P_e T_A^M)`, which is the finite Fourier combination
  `Z_M^e(A) = (1/8) sum_{k in Z_2^3} chi_e(k) Z_M^k(A)`.

A centre-projected trace is not itself a twisted partition function. The report's sentence that twisted partition functions are finite linear combinations of untwisted torus partition functions is backwards; rather, sector projections are Fourier combinations of twisted ones.

The printed proof of Lemma 4.1 claims a `log Z_M^e` bound from the individual twisted log bounds. That inference is false in general because the Fourier sum has signs and may cancel. A two-sector `Z_2` centre toy makes the failure explicit. On `H=H_0 oplus H_1` take the positive operator `T_eps = diag(1, eps)` with twist operator `eta=diag(1,-1)`. Then `Z^0_M(eps)=1+eps^M`, `Z^1_M(eps)=1-eps^M`, while the sector traces are `Z^0,M_sector=1` and `Z^1,M_sector=eps^M`. Set `M=1`, `epsilon=2^{-K}`. Both twisted logarithms satisfy `|log Z^k_1(eps)| <= 2 epsilon`, yet `-log Z^1_sector = K log 2 -> infinity`; `checks.py` S4 verifies the exact inequalities at `K=10`. Thus a logarithm bound for the projected sector trace does not follow from bounds on individual twisted logarithms.

**Repair (the conclusion survives).** Apply the uniform ratio/pressure estimate to each of the eight twisted partition functions `Z_M^k`, not to the signed projection. Each normalized twisted ratio converges:
`Z_M^k(A_K)/lambda_1(A_K)^M -> Z_M^k(A_infty)/lambda_1(A_infty)^M`.
Taking the finite Fourier sum gives convergence of the normalized sector trace
`Tr(P_e R_K^M) = Z_M^e(A_K)/lambda_1(A_K)^M -> Tr(P_e R_infty^M)`,
including the case where the sector limit is zero. No logarithm of a projected sector trace is needed. This repair is elementary and removes the cancellation gap completely.

### 3.3 E-ROUTE-3: uniformity of `(ALIM-mod-C)` across torus time extents

The literal statement of `(ALIM-mod-C)` says `A_K-A_infty-c_K -> 0` uniformly on every compact local link cylinder (including twisted boundary conditions), with a range uniformly bounded in `K`. To derive the pressure bound of §3.1, one must compare partition functions on tori of **arbitrarily large time extent `T`** and then take `T -> infinity` before `K -> infinity`. If the local error `epsilon_K(C)` depends on the cylinder `C`, or if only pointwise cylinder convergence without a `K`-uniform rate per local term is assumed, the `T`-dependent sum of errors need not be bounded by `T epsilon_K` with `epsilon_K -> 0` independent of `T`.

**Repair.** Replace the hypothesis by `(ALIM-mod-C)_unif`: there exist finite-range decompositions
`A_infty = sum_x phi_x`, `A_K - c_K = sum_x phi_{K,x}` with the same range `r` uniformly in `K` and a per-site bound
`sup_x ||phi_{K,x} - phi_x||_infty <= eta_K -> 0`.
Then on any spatial torus with `n_s` sites per slice and any time extent `T`, the total action difference is bounded by `C_r n_s T eta_K`, with `C_r` independent of `T,K`. Lemma 4.1 and Lemma 4.2 then follow as stated (after the sign and Fourier repairs above). An equivalent formulation is to require convergence on every torus time extent with a rate uniform in `T`.

This is a genuine quantifier strengthening, not a cosmetic edit. Under the literal local-cylinder wording, the passage to the thermodynamic pressure is not justified. Under `(ALIM-mod-C)_unif` the repaired ray route is valid. For actual blocked Wilson actions, no such uniform finite-range local decomposition is proved; in `d >= 2` exact straight-path blocking is non-Markov of order one in coarse time, so this remains part of the open actual-Wilson input `(ALIM-mod-C)`.

### 3.4 E-ROUTE-4: finite-time trace identity and the fixed-boundary-memory space

The repaired-route proof writes, for every fixed integer `M >= 1`,
`L_{e,N_0}^{(s)}(M;A_K) = Z_M^e(A_K) e^{-M p(A_K)} - delta_{e,0}`,
with `p(A_K)=log lambda_1(A_K)`. Two qualifications are needed.

1. **Exact finite-`M` identity.** For the fine-torus fibre operator `T^{fibre}_{A_K,L^K} = T_{A_W}(L^K Lambda_s)^{L^K}` of the fibre-operator reconstruction, `Tr((T^{fibre})^M) = Z_{L^K M}(A_W)` holds for all `M >= 1`, so the formula is exact for every `M >= 1` (up to the known scalar normalization that cancels in ratios). For an `r`-slice coarse memory operator on the fixed coarse torus, periodic torus partition functions agree with `Tr(T_memory^M)` only for `M` at least the memory order `r` (or `r+1`, depending on overlap convention); for smaller `M` the periodic wrap-around involves self-overlapping terms. Since Muntz-Laplace propagation only needs convergence on an unbounded set of integers, `M >= M_0` suffices: the exponents `{M-t_0 : M >= M_0}` still have divergent harmonic sum and are dense in `C_0([0,1])`. With uniform range `r` or uniform `M_0`, the repaired route remains valid after restricting to `M >= M_0`.
2. **Distinct fibre spaces.** The fibre operator of the operator-lattice reconstruction lives on the **fine** spatial-link Hilbert space `H_{L^K Lambda_s}`, whose dimension grows with `K`; the analytic-kernel hypothesis of the repaired route is stated on a **fixed** boundary-memory space `X^{fib}` of `r` consecutive coarse slices (dimension `D_r = r D_s`, independent of `K`). These two operators have the same nonzero spectrum by equality of all trace powers, but the analytic-kernel Taylor/finite-rank estimate applies only on the fixed boundary-memory space. Passing between them for `(ANL)^{fib}` requires a `K`-uniform finite-range coarse action (the uniform-range clause of `(ALIM-mod-C)_unif`); it is not a consequence of the fibre-operator reconstruction alone. For actual Wilson in `d >= 2`, the existence of such a fixed finite-range blocked action is not proved.

**Repaired Theorem (conditional; `PROVED-CONDITIONAL`).** On a floor-compatible ray `N_K=L^K N_0` (`L>=2`, `N_0 s in Z`), under `(ALIM-mod-C)_unif` (uniform local decomposition with range `r` and rate `eta_K`, including twisted spatial boundary conditions) and `(U)_ray`, the sector traces converge for every sector `e` and every `t>0`:
`L_{e,N_K}^{(s)}(t) -> L_{e,infty}^{(s)}(t) < infinity`,
with a real-analytic limit. No Schatten bound, analytic tube, injectivity, or coarse spatial-link transfer operator is needed for trace convergence. Under an additional injectivity/infinite-atom hypothesis on the limiting fibre operator, ray `(P)` follows. The minimal tail input is still `(U)_ray`; the action-side input is `(ALIM-mod-C)_unif`.

---

## 4. Errata in the finite-order barrier and Schatten estimates

### 4.1 E-SCHATTEN-1: subadditivity misapplied for exponents `t' > 1`

Both the route lead report (in its `U(1)` proof of the `t>1/4` boundedness step) and the regularity report (in its finite-order barrier proof) claim a bound of the form
`D(t') <= 2 M a^{t'} -> 0` for all `t' > 1/(m+1)`.
The justification is subadditivity `(x+y)^{t'} <= x^{t'}+y^{t'}`, which is valid only for `0 < t' <= 1`. For `t' > 1` it is false.

**Exact counterexample 1 (route lead `U(1)` family).** `q=1/2`, `K=8`, `M=M_K=2^{floor(K/4)}=4`, `a=a_K=2^{-8}=1/256`, `t'=2`.
`D = 2 sum_{m=1}^{M} [(q^m+a)^2 - q^{2m}] = 4 a sum_{m=1}^{M} q^m + 2 M a^2 = 4 a (1-2^{-M}) + 2 M a^2 = 121/8192`.
The printed bound `2 M a^2 = 8/65536 = 1/8192` is too small by the exact factor `121`. `checks.py` S2.1-S2.2.

**Exact counterexample 2 (regularity-report barrier family).** `m=1`, `t=6`, `M=2^{t-2}=16`, `a=2^{-(m+1)t}=2^{-12}`, `t'=2`.
`D = 4 a(1-2^{-M})+2 M a^2 = 2^{-10}(1-2^{-16}) + 2^{-19} ~ 9.7845e-4`, while `2 M a^2 = 2^{-19} ~ 1.9073e-6`; the printed bound is violated by a factor about `513`. `checks.py` S2.3-S2.4.

**Corrected bounds.** Since `0 < q^j + a <= 1` for all `j >= 1` and `a <= 1/4`:
- if `0 < t' <= 1`, subadditivity gives `D_t(t') <= 2 M_t a_t^{t'}`;
- if `t' >= 1`, the mean-value theorem gives `(x+a)^{t'} - x^{t'} <= t' a`, hence `D_t(t') <= 2 M_t t' a_t`.

Both tend to zero for every `t' > 1/(m+1)`:
- for `0 < t' <= 1`: `2 M_t a_t^{t'} = 2^{1+t-2} 2^{-(m+1)t t'} = 2^{t-1-(m+1)t t'}`, and `(m+1)t' > 1`;
- for `t' >= 1`: `2 M_t t' a_t = 2 t' 2^{t-2-(m+1)t} = (t'/2) 2^{-mt} -> 0` for every `m >= 1`.

At the special threshold value `t' = 2/(m+1) <= 1` (with equality only at `m=1`), the printed bound `D_t <= 2 M_t a_t^{t'} = 2^{-t-1}` is valid because `t' <= 1`. The surviving thresholds are exact: `sup_t ||R_t||_{S_p} < infinity` iff `p >= 1/(m+1)`; in the route lead, `p >= 1/4` (`U(1)`) and `p >= 1/10` (`SU(2)`). For `p >= 1`, one may alternatively note `r^p <= r` for eigenvalues `r in (0,1]`, so boundedness at `p=1` implies boundedness for all `p >= 1` without any subadditivity claim.

### 4.2 E-SCHATTEN-2: threshold lower-bound positivity is only eventual

In the barrier family, at threshold `t' = 1/(m+1)`, the printed lower bound is
`D_t(1/(m+1)) >= 2(M_t-K)c_0 a_t^{1/(m+1)} = 2 c_0 (1/4 - K 2^{-t})`,
with `K=(m+1)t`, `c_0=1/(4(m+1))`. The statement displays this and concludes `-> c_0/2 > 0`, but if read as a positive lower bound for every integer `t >= 6` it is false for `m >= 2` at small `t`. For `m=3`, `t=6`: `M_t=2^4=16`, `K=4*6=24`, and the expression equals `2*(1/16)*(1/4 - 24/64) = -1/64 < 0` (`checks.py` S2.5). At `m=3,t=10`: `M_t=256`, `K=40`, expression `=27/1024>0` (`S2.6`). The exact threshold conclusion survives because for each fixed `m` the quantity `2 c_0 (1/4 - K2^{-t})` tends to `c_0/2 > 0`, so it is positive for all sufficiently large `t` (and the bound is vacuous/negative at finitely many initial `t`, which does not affect divergence or the supremum over `t`). The corrected wording should say: there exists `t_0(m)` such that for all `t >= t_0(m)` the displayed lower bound is positive and tends to `c_0/2`; the upper bound `D_t(1/(m+1)) <= 1/2` holds for every `t >= 6`.

### 4.3 E-SCHATTEN-3: Proposition R2 convolution eigenvalue normalization

For the circle kernel `K(x,y)=sum_{n>=1} e^{-sqrt(n)} cos(n(x-y))` with normalized Haar measure, on the modes `cos(nx)` and `sin(nx)` one has
`∫ cos(n(x-y)) cos(ny) dy/(2pi) = (1/2) cos(nx)`, and similarly for `sin`. Thus the eigenvalues are `(1/2)e^{-sqrt(n)}` with multiplicity `2`, not `e^{-sqrt(n)}` with multiplicity `2`. The correction is a harmless factor `1/2`: `||T_K||_{S_p}^p = 2^{1-p} sum_{n>=1} e^{-p sqrt(n)} < infinity` for every `p>0`, and the non-analyticity conclusion is unchanged. `checks.py` S6.1 verifies the normalized mode norm `1/2` on a 64-point grid; S6.2 confirms convergence.

### 4.4 Scope note on "sharp regularity-Schatten hierarchy"

The regularity theorem (`C^m` kernel bounds imply `S_p` for `p > D/m`) is correct as a sufficient condition (its Taylor/finite-rank proof is sound). The phrase "sharp" requires care: for a one-dimensional circle (`D=1`), the barrier families have exact threshold `p = 1/(m+1)`, which is **strictly below** `D/m = 1/m` for `m >= 2` (e.g. `m=3`: `1/4 < 1/3`). Those families are `S_p`-bounded for all `p >= 1/(m+1)`, including the interval `(1/(m+1), 1/m]` not covered by the sufficient theorem; they prove that no fixed finite `m` suffices for all `p` (as `1/(m+1) -> 0`), not that the `D/m` endpoint is optimal. The labels should distinguish "exact threshold within the constructed barrier family" from "sharpness of the `C^m => S_p` exponent `D/m`." No theorem in the audited reports establishes optimality of `D/m`.

---

## 5. Propagation theorem: weak-limit atomicity wording and survival

The unbounded-time propagation theorem (Theorem E1 of the propagation report) says: for finite positive counting measures `mu_N = sum_j delta_{E_{N,j}}` with `L_N(t)=int e^{-tE} dmu_N` and `(U)_a : sup_N L_N(a) <= A`, convergence of `L_N(s)` on any unbounded `S subset (a,infty)` implies convergence for all `t>a`, with a bounded completely monotone limit.

The proof sets `nu_N(dr) = r^a mu_N(dr)` and studies weak limits `nu` of the finite measures `nu_N`, which have total mass `L_N(a) <= A`. It asserts that a weak limit is a "counting measure with integer multiplicities" on `(0,1]`. That wording is false: the atoms of `nu_N` have weights `r_{N,j}^a`, which are not integers. Explicit one-atom witness: `a=1`, `mu_N = delta_{r_N}` with `r_N = 1/2 + 1/N` (`N >= 3`), a unit counting measure; then `nu_N = r_N delta_{r_N} -> (1/2) delta_{1/2}`, whose atom weight `1/2` is not an integer (`checks.py` S5.1-S5.2).

**Repair and survival.** The correct property is: for every `epsilon > 0`, `nu` is finitely atomic on `[epsilon,1]`, with at most `floor(A/epsilon^a)` atoms and positive weights in `[epsilon^a, A]`. Indeed, on `[epsilon,1]`, each `nu_N` is a sum of at most `M = floor(A/epsilon^a)` weighted atoms; extracting a subsequence where the number of atoms stabilizes and atom positions and weights converge gives a finite atomic limit on `[epsilon,1]`; a diagonal argument over `epsilon = 1/k` gives the claim on `(0,1]`, with possible mass at `0` that never contributes to `r^{t-a}` for `t>a`. The largest-differing-atom argument in the proof uses only this finite atomicity, total mass `<= A`, and the fact that a nonzero signed difference of two locally finite atomic measures has a largest atom above any positive lower bound. Its conclusion `H(s) = (r*)^{s-a}(m+o(1))` is unchanged, so the contradiction with unbounded `S` and the theorem remain valid after replacing the erroneous phrase "counting measure with integer multiplicities" by "finitely atomic positive measure with at most `floor(A/epsilon^a)` atoms in `[epsilon,1]`." The dichotomy, floor-correction corollary, and weighted-class counterexample are unaffected.

The endpoint sharpness construction at `t=a` also survives independent exact checks: with `a=3/4`, `M_N = c_N floor(2^{3N/2})`, `c_N=1` (even) or `2` (odd), `L_N(t)=M_N 4^{-tN}`, one has `L_N(3/4)^2 = 1` for even `N`, `L_N(3/4)^2 in (3,4)` for odd `N >= 3` and tends to `4`, so `sup_N L_N(3/4) <= 2`; while for every fixed integer `m>=1`, `L_N(m)^2 <= 4 * 2^{(3-4m)N} = 4*2^{-N}` at `m=1`, hence `L_N(m)->0`. `checks.py` S5.3 verifies these exact rational inequalities for `N=1..60`.

---

## 6. Actual-Wilson `(CTL)_s` status and remaining open leaves

- **Shortest chain.** The equivalence `(CTL)_{s,e} <=> (I)_{s,e} AND (U)_{s,e,(0,1)}` survives audit: `(CTL)` implies both; conversely `(U)` on `(0,1)` plus `(I)` (integer-time convergence) gives bounded holomorphic `F_N` on `Re z > a` for each `a>0`, and Blaschke/Muntz-Laplace uniqueness with integer zeros forces convergence for all `t>a`; the `[1,infty)` tightness follows from log-convexity and integer convergence. No circularity found.
- **Time-set propagation.** The unbounded-time and positive-accumulation time-set theorems survive with the §5 proof-text repair. They remain abstract positive counting-spectrum results; they do not supply actual-Wilson `(U)_a` or convergence at any unbounded set.
- **Actual 4D `SU(2)` Wilson status: `OPEN`.** No actual-Wilson theorem, estimate, divergence, or principal-tuning obstruction is present in the audited corpus. The exact remaining actual-Wilson inputs are:
  1. `(I)_s`: convergence of integer-time sector traces `L_{e,N}^{(s)}(m)` for all `m >= 1`, all `e`, full sequence `N -> infinity`;
  2. `(U)_{(0,1)}`: uniform small-time tightness `sup_N L_{e,N}^{(s)}(t) < infinity` for all `t in (0,1)`, all `e`;
  3. for the repaired block-ray route: `(ALIM-mod-C)_unif` (uniform local-term convergence with `K`-uniform finite range and per-site rate) and `(U)_ray`, with fibre analyticity/regularity as a sufficient substitute for `(U)_ray`;
  4. injectivity/infinitely many positive limit eigenvalues for `(P)`/no-escape;
  5. cross-ray/full-sequence uniformity and floor correction for `N_0 s not in Z` (irrational `s` has no floor-compatible positive `N_0`).
- **Abstract floor-local counterexample is not Wilson.** A concurrent abstract parity-gated protected-cell construction (r=2 diagonal trace-class family with rational limit `0` and irrational `liminf=0`, `limsup=e^{-t}`) concerns floor-local rational/irrational discontinuity and does not produce an actual-Wilson counterexample; it leaves actual-Wilson floor smoothing `OPEN`.

---

## 7. Erratum and verification registry

| ID | Source (descriptive) | Defect or audit item | Repair / verified status |
|---|---|---|---|
| E-ROUTE-1 | repaired-route report, pressure lemma | sign of `c_K n_s` reversed in `|p(A_K)-p(A_infty)-c_K n_s| <= n_s epsilon_K`; exact counterexample constant actions gives LHS `2` with `epsilon=0` | correct to `|p(A_K)-p(A_infty)+c_K n_s| <= n_s epsilon_K`; fixed-`M` difference bound and ray theorem survive; checks S3 |
| E-ROUTE-2 | repaired-route report, Lemmas 4.1-4.2 | centre-projected sector trace treated as twisted partition function; log of Fourier sum not controlled by individual logs; two-sector `diag(1,eps)` toy shows `-log(eps^M)=K log2 -> infinity` while twisted logs are `O(eps)` | apply ratio bound to each twisted `Z_M^k`, then finite Fourier sum of normalized ratios; convergence of projected traces follows directly; checks S4 |
| E-ROUTE-3 | repaired-route report, `(ALIM-mod-C)` definition and pressure proof | local-cylinder convergence with cylinder-dependent rate does not give a `K`-uniform bound on tori of time extent `T -> infinity` | strengthen to `(ALIM-mod-C)_unif`: finite-range local decomposition with `K`-uniform range and per-site bound `eta_K -> 0`; Lemma 4.1 proof then sound; actual-Wilson instantiation `OPEN` |
| E-ROUTE-4 | repaired-route report, finite-`M` formula and fixed-memory space | trace formula `Z_M^e/lambda_1^M` holds for all `M>=1` for the fine-torus fibre operator, but for an `r`-slice memory operator only for `M >= M_0`; fixed `X^{fib}` of `r` slices differs from growing fine fibre space `H_{L^K Lambda_s}` | restrict Muntz-Laplace to `M >= M_0` (still unbounded, divergent harmonic sum); state `(ANL)^{fib}` on fixed `X^{fib}` requires `K`-uniform finite-range blocked action; conclusion survives conditionally |
| E-SCHATTEN-1 | route lead and regularity reports | subadditivity used for `t'>1`: claimed `D <= 2 M a^{t'}` false; exact witnesses `121/8192` vs `1/8192` (`K=8,t'=2`) and `2^{-10}(1-2^{-16})+2^{-19}` vs `2^{-19}` (`m=1,t=6,t'=2`) | corrected `D <= 2 M a^{t'}` for `t'<=1`, `D <= 2 M t' a` for `t'>=1`; both tend to `0` for `t'>1/(m+1)`; thresholds survive; checks S2.1-S2.4, S7 |
| E-SCHATTEN-2 | regularity report, barrier proof | threshold lower bound displayed as positive for all `t>=6`; at `m=3,t=6` expression `= -1/64 < 0` (`M=16<K=24`) | state positivity eventual (`t>=t_0(m)`), limit `c_0/2>0`; upper bound `1/2` valid; checks S2.5-S2.7 |
| E-SCHATTEN-3 | regularity report, Proposition R2 | convolution eigenvalues on normalized circle are `(1/2)e^{-sqrt(n)}` multiplicity 2, not `e^{-sqrt(n)}` | harmless factor `1/2`; `S_p` convergence and non-analyticity unchanged; checks S6 |
| E-PROP-1 | propagation report, Theorem E1 proof | weak limits of `nu_N=r^a mu_N` called counting measures with integer multiplicities; weights are `r^a`; witness limit `(1/2)delta_{1/2}` has non-integer weight `1/2` | replace by finitely atomic on `[epsilon,1]` with at most `floor(A/epsilon^a)` positive-weight atoms; dominance proof unchanged; theorem, dichotomy, endpoint survive; checks S5 |
| Scope note | regularity report title/labels | barrier threshold `1/(m+1)` does not saturate sufficient exponent `D/m=1/m` for `D=1,m>=2` | describe as sharp within constructed family / barrier to finite-order sufficiency, not sharpness of `D/m`; no theorem claims optimality of `D/m` |
| Verification | independent audit | finite-group dims `131072` vs `8`, `32` vs `4`; exact `Z_{2x2x1}=288102715688449/262144` | reproduced by independent GF(2) rank and direct enumeration; checks S1.1-S1.6 |

---

## 8. Certified computation

`checks.py` is pure Python 3 standard library (`fractions`, `decimal`, `math`, `itertools`, `sys`), deterministic, reads no files, uses no network or randomness. Output: **`SUMMARY PASS=33 FAIL=0`**, `ALL CHECKS PASSED` (`checks.log`).

- **S0:** exact `c=2^{-13}=1/8192`; 70-digit Decimal `delta=e^c-1` matching `1.220777633837710765...e-4`; `a*` match; `2/137>c`, `3416/3425<1`; exact witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2`; `(1+1/(4(m+1)))^{m+1}<2` and squared-exponent variant for `m=1..20`.
- **S1:** GF(2) incidence-rank computations for 4D `Z_2` `1^3` and `2^3` and 2+1D `Z_2` `1^2` and `2^2`; exact dimension ratio `131072/8=16384=2^{14}`; direct enumeration of all `2^{12}` `Z_2` configurations on `2x2x1` yielding `288102715688449/262144`.
- **S2:** exact counterexamples to `D<=2 M a^{t'}` for `t'>1`; corrected mean-value bound; threshold lower-bound sign witness `-1/64` at `m=3,t=6`; positive `27/1024` at `m=3,t=10`; threshold upper `1/2` and positivity bound across `m=1..5,t=6..38`; `2/(m+1)<=1`.
- **S3:** exact constant-action pressure sign counterexample and corrected sign identity.
- **S4:** two-sector center-Fourier toy showing twisted logs `O(eps)` while projected-sector log diverges; exact Fourier identities.
- **S5:** non-integer weak-limit atom `1/2` for rescaled counting measures; exact endpoint-family inequalities `L_N(3/4)^2<=4`, even `=1`, odd `>=3 in (3,4)`, `L_N(1)^2<=4*2^{-N}` for `N=1..60`.
- **S6:** normalized circle mode norm `1/2` grid check; corrected `p`-sum convergence.
- **S7:** repaired above-threshold decay at sample `m=1..5`, `t=10,20,40`: at-threshold bound `1/2`, between threshold and `1` bound `<=1/2`, `t'=3` mean-value bound `<1`, below-threshold lower bound grows `>1`.

No floating-point value is used as a proof step; decimal/grid checks are explicitly labelled verification sanity checks.

---

## 9. Labels, credits, and reproducibility

| Claim | Label | Location |
|---|---|---|
| Finite-group coarse spatial-link obstruction; fibre/partition-function reformulation | `PROVED` (finite-group/exact) / `COUNTEREXAMPLE` (naive operator) | §2; checks S1 |
| Repaired ray route `(ALIM-mod-C)_unif + (U)_ray => ray (CTL)_s`, with `(P)` under injectivity | `PROVED-CONDITIONAL` (repairs E-ROUTE-1..4) | §3; checks S3-S4 |
| Pressure sign erratum; twist/sector Fourier logarithm erratum; local-to-torus uniformity gap; finite-memory trace qualification | `ERRATUM` with explicit repairs | §3.1-3.4 |
| Above-threshold `S_p` bound erratum for `t'>1`; threshold lower-bound positivity timing; R2 normalization factor | `ERRATUM`; threshold conclusions survive | §4; checks S2, S6, S7 |
| Prop theorem E1 proof-text atomicity erratum; unbounded-time propagation and endpoint sharpness survive | `ERRATUM` (proof text) / `PROVED` (theorem) | §5; checks S5 |
| Shortest-chain equivalence `(CTL)_{s,e} <=> (I)_{s,e} AND (U)_{s,e,(0,1)}` | `PROVED` (abstract positive trace-class) | §6 |
| Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap | **`OPEN`** | §6 and throughout |

**Internal credits (descriptive; no external unlicensed material used).** The route lead (Schatten-tightness equivalence, analytic-kernel lemma, 2D threshold families), the prior adversarial audit (Lemma S tail, normalization, floor compatibility, strict-positive non-injectivity), the certified coarse-operator counterexample and fibre/OS reconstruction, the regularity-Schatten hierarchy and finite-order barrier report, the repaired-route report, the propagation/time-set reports, and exact finite-group `2+1D Z_2` enumeration. All checks are original pure-stdlib code written for this audit; no source code or unlicensed text was copied. External comparators are not used as mathematical inputs.

**Reproduce.** Run `python3 checks.py` in the report directory; expected final lines `SUMMARY PASS=33 FAIL=0` and `ALL CHECKS PASSED` (recorded in `checks.log`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
