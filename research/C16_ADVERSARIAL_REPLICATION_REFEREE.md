# Adversarial replication and referee report: UV-wing fine/fibre covariance barriers, parity spectra, and finite-torus tests

## Integrator card

- **Exact claims / labels.**
  1. **Gaussian all-chaos barrier (`PROVED`, Gaussian model class):** for centered Gaussian `mu=N(0,C)` with `mI ≼ C ≼ MI`, `E_n(f) >= (m/M) Var(f)` for all `f in L^2`. Independent exact replication PASS: two-site covariance `C=[[2,1],[1,2]]` gives linear ratios `3/4` (`X_0`), `1/2` (`X_0+X_1`), `3/2` (`X_0-X_1`) and Wick statistic `:X_0X_1:` ratio `6/5` (`E_1=6`, `Var=5`); sharpness `N/(3N-2) > 1/3` verified for `N=4,8,16,32,1024`. No erratum.
  2. **Bounded-density barrier (`PROVED`, product-reference bounded-density class):** if `0<a <= d mu/d nu <= b` over a product reference `nu`, then `E_n(f) >= (a/b) Var(f)`; the constant is not sharp on the 2-bit parity tilt (`lambda_1=1-eps` versus `a/b=(1-eps)/(1+eps)`, ratio `1+eps>1`). Independent exact PSD replication PASS: 4-bit parity tilt (`eps=1/2`, `a/b=1/3`) for singleton blocks and 4-cycle pair blocks; 3-bit mixed tilt `a/b=1/23`. Model class only.
  3. **Smooth hidden-parity counterexample (`COUNTEREXAMPLE`, abstract probability model):** `X=Y+Z`, `Y` uniform on even-parity `{±1}^3`, `Z~N(0,eps^2 I_3)`, has `Cov(X)=(1+eps^2)I_3` and residual ratio `(3eps^2+eps^4)/(1+eps^2)`; exact values `13/20`, `301/10100`, `30001/100010000`. Independent check: PASS; bounded witness repair (`clip(x_1,-2,2)`, 1-Lipschitz) survives. Not a lattice-gauge or Wilson measure.
  4. **Parity-tilt spectrum adjudication (`PROVED`, finite models):** for `rho_eps=1+eps x_1...x_N` on `{±1}^N` with singleton blocks and `E_1=sum_i E Var(f|x_{-i})`, the exact minimal eigenvalue is `lambda_1=(N - sqrt((N-2)^2+4(N-1)eps^2))/2`. Hence `N=2`: `lambda_1=1-eps`; `N=3`: `lambda_1=(3-sqrt(1+8eps^2))/2` (at `eps=1/2`, `0.6339745962... > 0.5 = 1-eps`). Independent exact block decomposition for `N=2,3,4` PASS. The earlier wave-39 erratum wording that attributed the 3-bit formula to a 2-bit law was mis-scoped: the 3-bit formula is correct for `N=3`, and `1-eps` is correct for `N=2`. Documentation erratum only; no mathematical contradiction remains.
  5. **Referee FAIL / `COUNTEREXAMPLE` to a claimed gauge-invariant separation (finite 2D `Z_2` toy):** the claim that the `L=2`, `beta=0` 2D `Z_2` lattice-gauge model has `lambda_1^{gi}=2 > lambda_1^{all}=1` is refuted. Exact orbit enumeration gives `lambda_1^{gi}=1=lambda_1^{all}`: `Q-C` is PSD with a nonconstant mean-zero null vector of ratio `1`, while `Q-(1001/1000)C` is not PSD. The claimed winding-loop ratio `2` is a valid witness ratio, not the infimum. The originating Chief check log itself ends `240 PASS / 1 FAIL`, with the failed line being `lambda_1^{gi} >= 2 (exact PSD B-2C)`. Scope: finite toy only; no effect on actual Wilson status.
  6. **Flat-cocycle zero-temperature statement (`PROVED`, actual finite-torus SU(2) Wilson, fixed `L`, `beta -> infinity`):** the flat `Z_2` cocycle sign flips `T_eta` preserve the finite-`beta` Wilson measure exactly, map flat connections to sign-flipped flat holonomies, and no flat SU(2) gauge class is fixed by all 16 flips. Hence the flat weak limit `nu` is not supported on one gauge class (`(ND_flat)`), and `lim_{beta->infinity} lambda_n(mu_{L,beta})=0` for every fixed `1<=n<L`. Independent cocycle, Q8 enumeration, nullspace cross-check and general trace proof PASS. Scope: fixed torus, `beta->infinity`, **not** the UV-wing sequence; actual Wilson UV-wing remains `OPEN`. Note: the originating flat-cocycle check log available to this referee was incomplete (ended before a SUMMARY line); the mathematical claim was nevertheless independently verified here.
  7. **Conditional spectral no-go / exponent ceiling (`PROVED-CONDITIONAL` on quoted Theorem 64; arithmetic `PROVED`):** if `lambda_{n_k} >= varpi_0>0` uniformly then the covariance targets fail in the bounded-density/Gaussian classes; if `lambda_{n_k} >= c_* L_k^{-2}` then `(SVG-W)` requires `gamma <= 6`; free Gaussian Maxwell has `m/M = sin^2(pi/L)/4 >= 1/L^2`; `gamma=6` identity `(n_k/L_k)^6=n_0^6/L_k^2` verified. No full rerun of the 72-row all-`k` certificate was attempted here; conditional and model-class scope confirmed.
  8. **Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`:** `OPEN`. No independent check in this report supplies a Wilson witness or Wilson lower bound, and no toy/model result is promoted to a Wilson theorem.
- **Scope:** independent clean-room referee replication of the strongest accepted model-class barriers/counterexamples, exact parity spectra, finite-group gauge tests, and the flat-cocycle fixed-torus theorem. Everything beyond the explicitly named fixed-torus Wilson limit is abstract probability or finite-group/finite-lattice testbed scope; the UV-wing Wilson targets remain `OPEN`.
- **Constants:** Gaussian two-site ratios `3/4, 1/2, 3/2`, Wick `6/5`; sharpness `N/(3N-2)`; parity `lambda_1(N)=(N-sqrt((N-2)^2+4(N-1)eps^2))/2`; smooth ratio `(3eps^2+eps^4)/(1+eps^2)`; 4-bit `a/b=1/3`; 3-bit mixed `a/b=1/23`; 2D `Z_2` `lambda_1^{gi}=lambda_1^{all}=1` (corrected; not `2`); `(ND_flat)` fixed-torus `lambda_n -> 0`; `(SVG-W)` critical exponent `gamma=6`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib plus `math`/`decimal`, deterministic; **193 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** Independent replication confirms the Gaussian/bounded-density barriers and smooth hidden-parity counterexample, resolves the 2-bit versus 3-bit parity spectrum correctly, proves the flat-cocycle fixed-torus limit, and refutes a claimed gauge-invariant/unrestricted Poincare separation in a finite `2D Z_2` testbed; actual 4D SU(2) Wilson remains open.
- **Opening exploited:** accepted wave-39 Gaussian all-chaos barrier, bounded-density barrier, smooth hidden-parity counterexample, finite parity/gauge testbeds, and conditional spectral no-go, plus emerging wave-40 claims on flat-cocycle symmetry and finite gauge-sector separation.
- **Ledger item moved:** `C16-L1..L8` cross-cut referee verdicts; specifically `C16-L3` finite parity spectrum and barrier replication confirmed, `C16-L7` finite gauge-separation toy claim corrected (`lambda_1^{gi}=1`, not `2`), `C16-L1` fixed-torus `(ND_flat)` statement confirmed for finite-torus `beta->infinity` while UV-wing Wilson stays `OPEN`.

---

## 1. Exact parity-tilt spectrum and the 2-bit/3-bit adjudication

Let `nu` be uniform on `{±1}^N`, `rho_eps=1+eps x_1...x_N` with `0<eps<1`, singleton blocks, and `E_1(f)=sum_{i=1}^N E_mu Var_mu(f|x_{-i})`. In the nonconstant character basis `chi_S`, `S != empty`, the conditional projection satisfies

    P_i chi_S = chi_S (i notin S),        P_i chi_S = eps chi_{S^c} (i in S),

where `S^c=[N]\S` is the complement (and `chi_empty=1`). Therefore each two-dimensional complement pair `{chi_S, chi_{S^c}}` is invariant under `C` and `Q`; the matrices are block diagonal. The full-mask character `chi_[N]` has ratio `N`.

For `N=3`, every pair has `|S|=1` or `2`. Direct exact evaluation gives, for a pair with size-1 character first,

    C_pair = [[1, eps], [eps, 1]],
    Q_pair = diag(1-eps^2, 2(1-eps^2)).

Thus `det(Q_pair - lambda C_pair)=(1-eps^2)(lambda^2-3lambda+2(1-eps^2))`, whose smaller root is

    lambda_1 = (3 - sqrt(1+8 eps^2))/2.

At `eps=1/2` this is `(3-sqrt(3))/2 = 0.6339745962...`, strictly greater than `1-eps=0.5`; substituting `lambda=1-eps` into the quadratic gives `eps(1-eps)>0`, not zero. The witness `f=x_1+x_2` on three bits has exact ratio `1-eps^2` (not `1-eps`): leaving out `x_1` or `x_2` contributes `2(1-eps^2)`, leaving out `x_3` contributes `0`, and `Var(x_1+x_2)=2`.

For `N=2` the same block calculation gives `C_pair=[[1,eps],[eps,1]]`, and `Q` yields the unique root `lambda_1=1-eps`; `f=x_1+x_2` attains it, with `Var=2+2eps`, `E_1=2(1-eps^2)`, ratio `1-eps`. Since `a/b=(1-eps)/(1+eps)`, `lambda_1/(a/b)=1+eps>1`.

**Referee verdict.** Both formulas are correct in their own dimensions. The earlier erratum statement that called the `(3-sqrt(1+8eps^2))/2` formula a "2-bit" value was a mis-scoped description (the cited report had already written `{±1}^3`); the 2-bit value `1-eps` is unaffected. Exact block checks pass for `N=2,3,4` at `eps=1/2,3/4,4/5,1/10`; the 3-bit value at `eps=1/2` is not `1-eps`, and the 3-bit witness ratio is `1-eps^2`.

## 2. Referee FAIL: claimed gauge-invariant separation on the 2D `Z_2` `L=2` torus

At `beta=0` the `2x2` periodic `Z_2` lattice-gauge model has 8 links, 256 edge configurations, 8 effective gauge flips (global flip trivial), and 32 gauge orbits of size 8. Using singleton cube blocks `{0,4},{1,5},{2,6},{3,7}`, let `P_x` average over the four values of the two links in block `x`. On the 32-dimensional space of gauge-invariant orbit indicators, exact enumeration gives

    Q = sum_x E[(f-P_x f)^2],        C = Cov(f).

`Q` and `C` are exact rational symmetric matrices. The referee's exact elimination shows:

- `Q - C` is PSD;
- `Q - (1001/1000) C` is not PSD;
- `Q - 2 C` is not PSD;
- `ker(Q-C)` has dimension 2: the constant vector and one nonconstant mode. After centering, an explicit mean-zero gauge-invariant eigenvector has `E_1(v)=1/4`, `Var(v)=1/4`, ratio `1`.

Therefore `lambda_1^{gi}=1`, equal to the unrestricted-link value `1` (single-link witness has ratio `1`). The winding-loop function `f=(-1)^{(c_0 xor c_1)}` (product of links 0 and 1) indeed has ratio `2`, but it is only a non-optimal witness and cannot prove `lambda_1^{gi} >= 2`.

**Referee verdict.** The claimed strict separation `lambda_1^{all}=1 < lambda_1^{gi}=2` is **FAIL/refuted** in this finite testbed. This agrees with the originating Chief check log, which itself records `FAIL 2D Z2 L=2: lambda_1^{gi} (beta=0) >= 2 (exact PSD B-2C)` and ends `240 PASS / 1 FAIL`. The correct finite-model statement is `lambda_1^{gi}=lambda_1^{all}=1`; the claimed toy separation cannot be used as a gauge-compression separator. This does not alter the abstract gauge-compression counterexamples or the actual-Wilson `OPEN` status.

## 3. Flat-cocycle zero-temperature statement: independent PASS, fixed-torus scope only

Let `s^eta_e` be the `Z_2` 1-cocycle equal to `eta_mu` on `mu`-directed seam edges with `x_mu=L-1` and `+1` elsewhere. Exact checks for `L=2,3,4` and all 16 `eta in {±1}^4` verify:

1. every plaquette product of `s^eta` is `+1`, so multiplying each link `U_e -> s^eta_e U_e` leaves every plaquette holonomy exactly fixed;
2. the straight holonomy in direction `mu` is multiplied by `eta_mu`.

Because the multiplier is central in SU(2), `T_eta` commutes with gauge transformations, preserves the Wilson action and Haar measure for every finite `beta`, and therefore preserves any weak limit `nu` as `beta -> infinity`. The limit is supported on flat connections.

**No fixed gauge class (general argument).** Suppose a commuting holonomy 4-tuple `h=(h_0,...,h_3)` in SU(2) were conjugate to all 16 sign-flipped tuples `(eta_0 h_0,...,eta_3 h_3)`. Conjugacy preserves `tr(h_mu)`, while `tr(-h_mu)=-tr(h_mu)`, so each single-coordinate flip forces every `h_mu` to be traceless, i.e. a pure imaginary unit quaternion. Pairwise commuting pure imaginary unit quaternions lie in one common circle `{±u}`. Conjugation can reverse `u` only simultaneously in every component, so flipping only one coordinate cannot be realized by conjugation. Hence no conjugacy class is fixed by all 16 flips. Exhaustive Q8 enumeration (736 commuting 4-tuples, maximum 16 distinct classes in each sign orbit, 0 bad tuples) and exact nullspace cross-checks on 640 samples agree.

**Consequence (`PROVED`, fixed finite torus, actual SU(2) Wilson, `beta->infinity`).** Any limit measure `nu` supported on flat connections and invariant under all `T_eta` is not supported in a single gauge class. By the zero-temperature semicontinuity identity, `lim_{beta->infinity} lambda_n(mu_{L,beta})=0` for every fixed even `L>=2` and `1<=n<L`.

**Scope and referee caution.** This is a fixed-torus `beta->infinity` theorem. It does **not** prove the UV-wing statement `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0`. Also, the available originating check log ended after the Q8 and 2T element-count lines without a SUMMARY or test of the later sections; the claim was accepted here only after independent cocycle, Q8 and analytic verification, and a complete report/log should be supplied by its author before ledger acceptance.

## 4. Replication details for barriers and the smooth counterexample

- **Gaussian barrier:** for `C=[[2,1],[1,2]]`, `C^{-1}=[[2/3,-1/3],[-1/3,2/3]]`, singleton Schur complement `K=3/2` each. Linear ratios are `(3/2)(a^2+b^2)/(2a^2+2ab+2b^2)`: `3/4` at `(1,0)`, `1/2` at `(1,1)`, `3/2` at `(1,-1)`. For `:X_0X_1:=X_0X_1-1`, `Var=5` and `E_1=6`, ratio `6/5`. The rank-one sharpness sequence `N/(3N-2)` is strictly above `1/3` for all tested `N`. Proof audit: the tensor-power inequality and first-chaos reduction have no gap in their Gaussian scope.
- **Bounded-density barrier:** exact rational PSD `Q-(a/b)C ⪰ 0` passes for the 4-bit parity tilt at `eps=1/2` (`a=1/2`, `b=3/2`, `a/b=1/3`) both for singleton blocks and for the four 4-cycle pair blocks (`m=2`); the 3-bit mixed tilt has positive weights with `min=1/12`, `max=23/12`, `a/b=1/23` for `eps=±1/2`. This confirms the barrier within its stated product/bounded-density class and confirms `a/b` is not the exact optimum on parity tilts.
- **Smooth hidden-parity counterexample:** exhaustive enumeration of the four even-parity `Y` states confirms `E[Y_i]=0`, `E[Y_iY_j]=delta_ij`, `Y_1=Y_2Y_3`. With independent Gaussian `Z`, `Cov(X)=(1+eps^2)I` and `E[(X_1-X_2X_3)^2]=3eps^2+eps^4`; exact ratios at `eps=1/2,1/10,1/100` are `13/20`, `301/10100`, `30001/100010000`. The bounded witness `clip(X_1,-2,2)` is 1-Lipschitz, so conditional variances do not increase and its variance tends to `Var(X_1)=1+eps^2`; the counterexample survives the bounded-test objection. It remains an abstract real-valued probability model, not a gauge theory.

## 5. Spectral exponent ceiling arithmetic

For `L_k=2^{3k/2}`, `n_k=2^k n_0`, one has `n_k/L_k = n_0 L_k^{-1/3}` and `n_k/L_k = n_0 2^{-k/2}`. Exact checks at `k=12,20,40,100` confirm the `gamma=6` critical identity `(n_k/L_k)^6=n_0^6/L_k^2` and that `gamma=7` exceeds the `L_k^{-2}` Gaussian lower bound by `L_k^{-1/3}=2^{-k/2}`. For free Gaussian Maxwell on even `L`, `mu_min=4 sin^2(pi/L)`, `mu_max=16`, so `m/M=sin^2(pi/L)/4 >= 1/L^2` (`L=2` exact equality `1/4`; 60-digit `Decimal` checks up to `L=4096` pass). Thus the `gamma<=6` ceiling is a valid necessary scaling condition in the Gaussian/spectrally coercive class, conditional on the quoted covariance estimate for the no-go part; it is not an actual-Wilson theorem.

## 6. What was not independently certified here

No report was yet on disk for the wave-40 bounded-density extremal constant, full-support E4 obstruction, subcritical decay frontier, or Q8/Wilson-mixture certification lanes at the time of this replication; their final numbers are not adjudicated here. The all-`k` 72-row certificate was not re-run bit-for-bit (only structural exponent/Laplace identities were checked). No actual-Wilson UV-wing witness or lower bound was found or refuted.

## 7. Reproducibility

Files: `REPORT.md`, `checks.py`, `checks.log`. Run:

    python3 checks.py > checks.log 2>&1

Expected exit code `0`; final line `SUMMARY: 193 PASS / 0 FAIL`. Sections: S1 parity spectra, S2 Gaussian/smooth counterexample, S3 bounded-density PSD, S4 flat cocycle/(ND_flat), S5 2D `Z_2` gauge-sector referee, S6 exponent ceiling/Maxwell arithmetic plus exact-linear-algebra corruption tests.

## 8. Bottom line

The accepted model-class barriers and smooth counterexample replicate cleanly with their stated scope; the 2-bit and 3-bit parity spectra are both correctly resolved (`1-eps` and `(3-sqrt(1+8eps^2))/2`) with only a documentation erratum about their attribution; the flat-cocycle argument validly proves the fixed-torus `beta->infinity` limit for actual SU(2) Wilson; and a claimed finite `2D Z_2` gauge-invariant separation is refuted (`lambda_1^{gi}=1`, not `2`). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)` and `(SVG-W)` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
