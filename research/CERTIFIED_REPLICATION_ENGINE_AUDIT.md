# Certified computation engine and independent replication audit

**Scope.** Exact rational/interval/symbolic computation engine with rigorous outward-rounded transcendental enclosures, plus an independent replication audit of report campaign constants, series, spectra, LP classifications, and counterexamples. All `PROVED` items below are finite exact algebra/arithmetic, rigorous interval certificates, or computer-assisted finite enumeration checks. No actual 4D SU(2) Wilson theorem is claimed; all actual-Wilson targets remain `OPEN`.

## 0. Deliverables and headline results

1. **Pure-stdlib certified engine (`certlib.py`).** Exact `Fraction` linear algebra, symmetric pivoted `LDL^T` PSD test, vertex-enumeration rational LP, Sturm chains, formal power series and exact Bessel series, and rational-interval arithmetic with explicit remainder bounds for `pi` (Machin), `ln 2` (`2 atanh(1/3)`), `log` (range reduction + `atanh`), `exp` (halving + Taylor tail), and `sqrt` (`isqrt` brackets).
2. **Independent replication suite (`run_audit.py` -> `audit.log`): 47 PASS / 0 FAIL, ~8 s, pure stdlib, deterministic, reads no files.** Covers campaigns C04 (twist LP), C06 (adaptive truncation volume laws), C09 (exact series through beta^18 and Borel jet), C10 (product-Gaussian full-Gram coherence table), C11 (fibre-margin rational counterexample), C12 (SDPI sharp closure and finite-n optimizer), C13 (row-toy Ising separation and Dobrushin threshold), C14 (Wilson zero-branch rigidity and higher-chaos maxima), plus inherited constants.
3. **New sharper certified computation (C12 finite-n optimizer).** Let `F(K)=sum_{j>=0} K/(2^{j+1}+K)`. `F` is strictly increasing, and for `J=100` terms the exact rational tail satisfies `0 < F(K) - sum_{j<J} K/(2^{j+1}+K) < K 2^{-J}`. Exact sign evaluation at `K_lo=59417379456375190387741920/10^26` and `K_hi=59417379456375190387741926/10^26` gives `F_upper(K_lo)<1/2<F_lower(K_hi)`. Therefore the exact-product boundary optimizer satisfies
   `K_1^{*,fin} in [0.59417379456375190387741920, 0.59417379456375190387741926]` (width `6e-26`), rigorously certifying and refining the reported `0.594<K_1^{*,fin}<0.595` and numerical `0.5941737946`.
4. **Certified finite-product bounds.** Rational-prefix + geometric-tail enclosures independently reproduce the reported C12 bounds: `Gamma_inf <= 2.751996` (reported `2.752001`), `6.084288` (`6.084291`), `14.506347` (`14.50635`), and corresponding lower bounds `varpi >= 0.181686, 0.062779, 0.026331, 0.121124`; exact finite-n optima `m=1.00616` (`K1=0.6`) and `m=1.40006` (`K1=1`) improve `varpi` by `0.4526%` and `0.7433%` over the leading optima.
5. **Adversarial erratum (minor, non-load-bearing).** The C13 P4 ladder report states in its `D_x=0` proof that the set of visible rows inside a fine cube `V'_x` of length `2k` has `k` rows for even `x` and `k-1` for odd `x`. On the `2L`-cycle every block of `2k` consecutive rows contains exactly `k` even rows for both parities (checked exhaustively for `L=3,4,5`, `k=1,2`); the same report's check script correctly defines `T(x)={j: 2j in V'_x}`. The `D_x=0` conclusion is unchanged and in fact applies with exact equality for both parities.
6. **Inherited constant certification.** `delta = e^{1/8192}-1 in [1.220777633837710765e-4, 1.220777633837710766e-4]` and `a_* = log(1/delta) in [9.0108523115021573060, 9.0108523115021573061]`, from exact exp/log enclosures.

## 1. Independent replication ledger (all PASS)

| Area | Independently reproduced exact content |
|---|---|
| Engine | 50-digit `pi` enclosure; `e`, `ln2`, `exp(ln 3)`/`log(exp(1))`, `sqrt2`; exact `LDL^T` PSD/indefinite/zero tests; exact solve/det; Sturm root counts for `x^2-2`. |
| C04 twist LP | `GL(3,2)` size 168; full rank table `(1,1):7,(2,2):21,(3,2):7,(3,3):28,(4,3):35,(5,3):21,(6,3):7,(7,3):1`; 35 blind subsets each with explicit kernel direction; six spanning orbit sizes `28,28,7,21,7,1` and exact LP values `K_S=3/2,5/4,1,1,1,7/8`; four thresholds to 12 digits `0.999918624759, 0.999902349710, 0.999877937138, 0.999860499586`; switching peak `s*=2 ln 80 = 8.764053` and `p_f(0)=0.0186916 < p_f(s*)`. |
| C06 truncation | Product-law norm identity `a^P-(a-eta_N^2)^P=a^P+b^P-2d^P` for orthogonal truncation; sharp two-point TV bound `2(1-r)/(1+r)` and `tanh(P artanh delta)` identity; positivity counterexample `q=19/20+11x/10+x^2/5 >= 1/20`, `q_1(-1)=-1/10`. |
| C09 series/Borel | Exact formal Bessel ratios `rho_{1/2}=beta/2-beta^3/48+beta^5/768-...`, `rho_1=beta^2/8-beta^4/128+...`, `rho_{3/2}=beta^3/48-beta^5/640+...`; all coarse-activity coefficients `beta^4..beta^18` including `-3427667/11415217766400` and `-5694677477/547930452787200`; cost<=16 / area-18 decomposition; area-18 distribution sums to `41081/16384` with 128 negative supports; Borel `C_log=-32035216/pi`, `G_0=923338`, `G_1=-24063276`; all three composition rational pairs. |
| C10 coherence | Full cross-`A` formula reproduces corrected table `He_1He_1: 1/11,4/21,9/34`; `He_2He_2: 55/111,92/189,143/282`; `He_1He_2: 11/35,8/21,43/98`; `He_3He_3: 73/137,100/219,951/2170`, limit values, and `He_2He_2(n'=214)=80380/90201`; direct Gram sum from the stated inner product formula independently gives the same four `n'=4` entries. |
| C11 fibre margin | For all seven rational `rho=1/2,2/3,3/4,4/5,9/10,99/100,999/1000`: covariance positive definite by exact `LDL^T`; staggered vector C-orthogonal to every coarse block sum; direct C-Rayleigh quotient of `T` equals `(1-rho)(1+rho)^2` (`9/8,25/27,49/64,81/125,361/1000,39601/10^6,3996001/10^9`). |
| C12 SDPI | Scalar block `n=10,K0=1,K1=1,alpha=1,u=3` gives `d=10/9,beta0=11/10,kappa=1/10`; sharp closure values `3,77/60,3/2,11/4,65/44`; leading `K1*=1/2` and `varpi` bracket; certified `K1*` bracket and finite-product/Gamma bounds in section 0; finite-n optimizer gains. |
| C13 row toy | Exact cyclic-Ising `L=4` variance `320/41`, table rows for `L=4,5`; `D_k(lambda)` values, leading `lambda^2D_k -> k(k+1)(k+2)/3`; boundary table `k^2/D_k(3)=5,6,153/23,22/3,1625/201,258/29`; `J_D=ln 3/2=0.549306...`. |
| C14 rigidity/chaos | `mu_{c}` at `c=1/25,a=6/25`: density nonnegative with equality only at `x=-1`, `2a^2=3c(1-c)`, `W_n=0` for `1<=n<=120`, non-Haar/non-centre; signed branch identity; `w=1-chi_2/8>=5/8` with reversed moment/variance gaps; complete `L=8,n=2` product-Gaussian per-`m` maxima through `m=6` and cumulative anchors `beta=299/280, delta^2=1/100, epsD=1/16, ell=1/48, kappa=1/71`. |

## 2. Reproducibility

Run `python3 run_audit.py`; output is recorded in `audit.log` (`SUMMARY PASS=47 FAIL=0 runtime=7.97s`). Supporting independent scripts: `certlib.py` (engine), `replicate_c14.py` (C14 enumeration), `lp_c04.py` (C04 LP orbit check). No third-party packages; exact `Fraction` arithmetic in all certificates; interval endpoints are rational with explicit outward rounding.

## 3. Final labels

`PROVED` (finite exact algebra, certified rational/interval computations, exact enumeration checks); `ERRATUM` (minor non-load-bearing parity-count typo in the C13 P4 ladder proof); `OPEN` (all actual 4D SU(2) Wilson existence, coherence, fibre-margin, SDPI, and mass-gap targets).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
