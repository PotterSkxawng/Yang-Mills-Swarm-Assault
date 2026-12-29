# Adversarial audit of the scalar-reduction chain and hot openings: errata register and survival confirmations

## Integrator card

- **Exact claims/labels:**
  1. `ERRATA REGISTER` (source-fidelity audit, exact arithmetic; 57 PASS / 0 FAIL):
     - **E-1 (exponent-transfer check output):** the report and its check output print `max(E-j)=1` while simultaneously stating `E<=j`. The true maximum over all 5430 enumerated compositions is `-1` (attained at `(3,3)`, `j=6`, `E=5`); the printed `1` is an initialization bug (`max_neg=F(1)` never lowered). The inequalities `E<=j`, `E<=j+3` and the `M(a)=4a+8` transfer (`a=3 -> M=20`) survive unchanged.
     - **E-2 (weighted-forcing bounds and proof line):** the claimed lower bound `(1/A)log(1+AN/h) <= S_N` is false, e.g. `h=A=1,N=1`: `S_1=1/2 < log 2`. Correct lower bound is `(1/A)log(1+AN/(h+A))` (from the integral from 1 to N+1). The displayed telescoping step `1/(h+Am) <= 1/(Am)-1/(A(m+1))` is termwise false at `m=2,A=1` (`1/2>1/6`), though the endpoint `sum_{m>N/2}1/(h+Am) <= 1/A` is true. The monotone sandwich `delta_{N-1}S_N <= W_N <= delta_{ceil(N/2)}S_N + delta_0/A` survives.
     - **E-3 (slow log-tail table):** the table says the `q=1` shooting-weighted sum diverges like `log log N` and treats `0<q<=1` as fatal. For the actual shooting convolution `W_N=sum_{m=1}^N (log(N-m+e))^{-q}/(h+Am)`, `q=1` gives a bounded nonzero limit `1/A` (a harmless constant coarse shift), and `q>1` tends to 0; only `0<=q<1` diverges, like `(c/A)(log N)^{1-q}`. The `log log N` value comes from the forward harmonic sum (which the seed check script evaluates with a wrong weight), not the weighted shooting sum. This reconciles the companion weighted-forcing and moving-CFN reports.
     - **E-4 (weighted-forcing corollary constants and frontier):** the stated `W_N ~ c(log N)^{1-q}/(1-q)` hides an extraneous `1/(1-q)` inside the order symbol; the sharp asymptotic is `W_N=(c/A)(log N)^{1-q}(1+o(1))` for fixed `q<1`, and `W_N -> c/A` at `q=1` (missing `1/A` is a genuine constant error when `A!=1`). The iterated-log sentence (`delta_j=c log(j+2)^{-1}(log log(j+50))^{-r}` diverging for `r<=1`) is false for `W_N`: `W_N ~ c/[A(log log N)^r] -> 0` for every `r>0` (threshold is `r=0`, not `r=1`); the printed statement is the forward-sum frontier.
     - **E-5 (coupling-rate criterion `iff`):** the report asserts bounded accumulated forcing `iff` convergence of the envelope integral under the one-sided bound `|eps_k(R)|<=omega(v_k)`. Counterexample: `eps=0` satisfies the envelope for every nonnegative `omega` and gives zero forcing while the integral may diverge (`omega(v)=1/log(e+v)`). Convergence is sufficient; necessity needs the worst-case positive envelope `eps_k=+omega(v_k)` (or a lower bound `eps>=c omega`). The later fatal-class claims use `eps>=0` and survive.
     - **E-6 (editorial, non-mathematical):** one report leaves an unresolved `(3/2)^?` placeholder in a complexification bound; another writes `e^{-6.987485897}/delta=7.5637 delta` dimensionally (the ratio is `7.5637`; the contribution to `B` is `7.5637 delta`).
  2. `SURVIVAL CONFIRMATIONS` (no counterexample found; line-locked):
     - **Coherence `C=1` repair:** the `r_A-1=sum c_T` decomposition, the per-`(T,tau)` Cauchy-Schwarz `U^2<=V`, and the final numerator<=denominator inequality are valid; sharpness `R_coh=n'^3` and the `n'=2` extra-state ratio `3/11` reproduce exactly. Model-class product-Gaussian scope only.
     - **Exact phase boundary:** 80-digit independent evaluation gives `q=1/(e^{2/2055}-1)=1027.0000811029995... in (1027,1028)`, `D(1027)-2/137=+1.152297e-9`, `D(1028)-2/137=-1.419286e-5`, and `D(1026)>2/137`; the `C_1027` fail / `C_1028` hold transition survives.
     - **Nonabelian separator repair:** `D8^6145` has abelianization rank `12290 > 3*8^4=12288`, exactly as claimed; the repaired condition `d(G)<=3L0^4` is the correct obstruction to the single-defect construction. `N_4(S_3)=126=21|S_3|` commuting quadruples reproduces independently.
     - **Certified Ritz and threshold table:** T1/T5 threshold roots reproduce to all quoted digits (`T1(13): M=32 -> 29.793447, M=20 -> 16.123753`; `T1(3): 30.032242 -> 16.372672`; `T5: 70.895591 -> 39.207346`), `log(680.315562)=6.522557>6.5225`; the corrected float reference direction is consistent. The full 210x210 exact rational inertia certificates were not rerun; this confirmation is arithmetic consistency only.
     - **Moving CFN and scalar reduction:** the backward-orbit primitive, the scalar affine-quadratic classification, the automatic state coboundary, and the saturated transient sums check out; no counterexample found. Quantifier clarification: the abstract `iff` converse uses `u_k -> infinity` at each fixed `k` along exact-shooting histories; without that uniformity it is not justified.
     - **Exponent transfer constants:** all 5430 compositions satisfy `E<=j<=j+3`, `M(a)=4a+8`, and the threshold table reproduces; only E-1 and E-3 affect prose/check output, not the conditioned `M=20` transfer.
  3. `SCOPE / LABELS`: all audited packages are finite algebra, conditional on named Smith/Balaban readings, or model-class statements. Actual 4D SU(2) Wilson existence, uniqueness, mass gap, and every actual-Wilson leaf remain `OPEN`; no toy or conditional result is promoted. The errata are exact algebra/arithmetic/source-fidelity findings (`PROVED` in their stated classes); no new Wilson theorem or counterexample is claimed.
- **Scope:** adversarial audit of the scalar-reduction chain and hot openings (coherence constant, exact phase boundary, nonabelian separator, weighted forcing, moving CFN, Ritz thresholds, certified constants). No new survey, no proof restatement, no home scan.
- **Constants:** `(3,3)` `E-j=-1`; `S_1=1/2<log 2`; corrected lower bound with `h+A`; `q=1027.000081103`; `D(1027)-2/137=1.152297e-9`; `D(1028)-2/137=-1.419286e-5`; `3V=12288<12290`; `N_4(S_3)=126`; `3/11`; `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`; `log(680.315562)=6.522557`; `T1/T5` table as above.
- **Files:** this report; the pure-stdlib deterministic check script and its 57-check PASS output are retained in the archive.
- **One-line public summary:** A line-locked adversarial audit confirms the finite-algebra and conditional core of the scalar-reduction and hot-opening packages but corrects six inherited errors in weighted-tail bounds, forward-vs-backward harmonic weighting, a `q=1` frontier, an `iff` quantifier, and an exponent-check output, while all actual-Wilson leaves remain `OPEN`.
- **Opening exploited:** the scalar-reduction and hot-opening packages assembled from the prior wave's opening ledger: O4c/L10/CFN scalar reductions (exponent-localization, weighted-harmonic counterexample, tree constants, moving-CNF/scalar classification, weighted forcing, saturation, scheme covariance) and the hot openings (coherence `C=1` repair, exact restricted-flat phase boundary, nonabelian separators, Ritz spectra, certified constants).
- **Ledger item moved:** scalar-reduction and hot-opening red-team register updated from `OPEN/unaudited` to `AUDITED: 5 substantive errata + survival confirmations; actual Wilson OPEN`.

---

## 1. Opening exploited -> result -> ledger change

**Opening.** The scalar-reduction lane proposes the `O4c/LOC2 -> L10/CFN/B_eff` constructive chain from a set of condensed campaign reports, while the hot-opening lane harvests exact coherence constants, phase boundaries, separators, weighted-forcing criteria, moving-CFN theorems, and Ritz spectra toward actual-Wilson decisions. Those reports contain dense exact difference-equation and arithmetic claims whose check scripts often test only selected inequalities. A line-by-line source-fidelity and independent arithmetic audit was needed before treating them as load-bearing.

**Result.** The deterministic check script gives **57 PASS / 0 FAIL**; two independent exact-arithmetic probes expose the errors below. Five substantive errata (E-1 through E-5) and one editorial item (E-6) are established; the algebraic and conditional core survives.

**Ledger status change.** The scalar-reduction and hot-opening items receive a line-locked erratum register and survival confirmations; the `M=20` transfer, moving-CFN theorems, coherence `C=1` proof, 1027/1028 boundary, rank-repaired separator and conditional Ritz table survive in their stated scopes. All actual-Wilson targets remain `OPEN`.

## 2. Erratum register

### E-1. `max(E-j)=1` is an initialization bug; true maximum is `-1`

The exponent-transfer report checks compositions of `j>=6` into `k<=6` parts from `{1,2,3,4}` with `e_1=1/2,e_2=1,e_3=5/2,e_4=3` and says "every composition satisfies `E<=j` ... `max(E-j)=1`." Since each part satisfies `e_n<=n` (`e_1-1=-1/2`, `e_2-2=-1`, `e_3-3=-1/2`, `e_4-4=-1`), `E<=j` is trivially true; the exact maximum over the 5430 tuples is `-1`, attained only at `(3,3)` (`j=6,E=5`). The script prints `1` because `max_neg` is initialized to `F(1)`, and `max(F(1), E-j)` never falls below `1`; its pass condition tests `E<=j` and `j+3>=E`, not the displayed value. Corrected text: `all 5430 compositions satisfy E<=j and E<=j+3; max(E-j)=-1`. Consequence: none for the algebra `g^j N_b^E <= N_b^3 g^4 g^{(7j-35)/8}` or the `M=20` transfer.

### E-2. Weighted-forcing `S_N` lower bound and telescoping proof line

`S_N:=sum_{m=1}^N 1/(h+Am)`. The claimed lower bound `(1/A)log(1+AN/h) <= S_N` is false: at `h=A=1,N=1`, `S_1=1/2<log 2`. It conflates the integral from 0 (an upper bound for a decreasing summand with the `m=1` term missing) with the sum. The correct lower bound is

`(1/A)log(1+AN/(h+A)) <= S_N <= (1/A)(1+log(1+AN/h))`,

from `S_N >= integral_1^{N+1} dx/(h+Ax)`. The upper bound and the monotone sandwich remain valid.

The proof line `sum_{m>N/2}1/(h+Am) <= sum_{m>N/2}(1/(Am)-1/(A(m+1)))` is termwise false (`1/2>1/6` at `m=2,A=1`), but the endpoint `sum_{m>N/2}1/(h+Am) <= 1/A` is true and directly checkable: the maximum over `N,h>0` tends to `5/6` at `N=3` (`1/2+1/3`), and for `N>=5` it is at most `(1/A)log(N/floor(N/2)) <= log(5/2)/A < 1/A`.

### E-3. Slow log-tail table: `q=1` is bounded, and the `log log N` belongs to the forward sum

For `c_{2,k}=B_L+(log(k+e))^{-q}` the actual contribution to the terminal error is the shooting convolution

`W_N = sum_{j=0}^{N-1} (log(j+e))^{-q} / (h+A(N-j)) = sum_{m=1}^N (log(N-m+e))^{-q}/(h+Am)`.

Split at `m=N/2`: for `m<=N/2`, `j>=N/2`, so `(log(j+e))^{-q}=(log N)^{-q}(1+o(1))` uniformly and the weight sum is `(1/A)log N+O(1)`; for `m>N/2`, `j<N/2` and the weight sum is `O(1/N)` times a sum of `o(N)`, hence negligible. Thus `0<=q<1`: `W_N=(1/A)(log N)^{1-q}(1+o(1)) -> infinity`; `q=1`: `W_N -> 1/A` (bounded nonzero, a harmless constant coarse shift); `q>1`: `W_N -> 0`.

The claim "`log log N` at `q=1`" and the fatal range `0<q<=1` are those of the forward harmonic sum `sum_k 1/[k(log k)^q]`, which is what the seed check script evaluates: `sum(1/(k*sqrt(log(k+2))) for k in range(2,200000)) ~ 5.35` (with `A=1,h=0`, not `A=1/2,h=20`). Under the actual `h=A=1` backward convolution our check gives `q=1: W_{2*10^4}=0.9778` (not `log log(2*10^4)=2.29`), and `q=1/2` at `N=2*10^5,h=20,A=1/2` is `4.9116`, not `5.35`. This matches the companion weighted-harmonic erratum (`q=1 -> c/A`) and the weighted-forcing report (step-index `1/log k` gives a bounded shift).

### E-4. Weighted-forcing q-corollary: sharp constant and iterated-log frontier

(i) For fixed `q<1`, `W_N=(c/A)(log N)^{1-q}(1+o(1))`; the factor `1/(1-q)` can be absorbed into the hidden constant of the order symbol but is not the sharp leading coefficient and becomes dimensionally misleading at `q=1`. At `q=1`, `W_N -> c/A`, not `c` unless `A=1` (for `A=2,h=10,N=2*10^4` our check gives `0.4241<0.5=c/A`, whereas the printed limit `c=1` would predict near `1`).

(ii) For `delta_j=c/[log(j+2)(log log(j+50))^r]`, the same backward calculation gives `W_N ~ c/[A(log log N)^r]`. Therefore `W_N -> 0` for every `r>0`, `W_N -> c/A` for `r=0`, and `W_N -> infinity` like `(log log N)^{|r|}` for `r<0`. There is no `r<=1` divergence threshold; the printed sentence is the criterion for the forward sum `sum_j delta_j/(Aj)`. Numerically at `N=2*10^4,h=A=1`: `r=0.5` gives backward `0.6492` (decreasing) while the forward sum is `2.1745` (growing).

### E-5. Coupling-rate criterion: `iff` is invalid under a one-sided envelope

The criterion assumes `|eps_k(R)|<=omega(v_k)` with `omega>=0` and concludes the accumulated forcing is bounded `iff sum omega(h_0+A_L m)/(h_0+A_L m)<infinity`. Under this absolute-value envelope the `only if` direction is false: `eps_k=0` has zero forcing and satisfies `|0|<=omega(v_k)` for every nonnegative `omega`, including `omega(v)=1/log(e+v)` whose envelope sum diverges (our check: partial envelope sum to `m=30000` is `3.2344>2.8343` at `m=1000`). Corrected statement: convergence of the envelope sum is sufficient for uniform bounded forcing; it is necessary for the worst-case positive realization `eps_k(R)=+omega(v_k)` (or if `eps_k>=c omega(v_k)`). The fatal-class claims already assume `eps_k>=0` and are unaffected.

### E-6. Editorial items

- One report leaves `(3/2)^?` in a real-analytic complexification bound; the explicit preceding inequality `|f(z)|<=sum |c_alpha|(R/2)^{|alpha|}<=M` is the intended statement.
- Another report writes `e^{-6.987485897}/delta=7.5637 delta`; numerically `e^{-6.987485897}/delta=7.5637448` (dimensionless), i.e. it contributes `7.5637 delta` to `B` (or `7.5637` to `B/delta`). The corrected float reference `B238/delta=684.83` is unaffected.

## 3. Survival confirmations and proof spot-checks

| Opening | Check performed | Verdict |
|---|---|---|
| Coherence `C=1` / signed packing | Line-by-line algebra: `r_A-1=sum_{T nonempty} c_T` (exact test), numerator split using compatible pairs `<=U_{T,tau}^2`, per-`(T,tau)` Cauchy-Schwarz `U^2<=(sum w)(sum w/r_A^2)<=V` from marginal `sum_{s superset (T,tau)} w_s<=1`; sharpness `n'^3` and `n'=2` ratio | `PROVED` model-class proof survives; exact `3/11` reproduced |
| Exact phase boundary | 80-digit `Decimal` `exp`/`ln`; `q in (1027,1028)`; `D` margins vs `2/137` | survives; margins exact to displayed digits |
| Nonabelian separator repair | rank `d(D8^6145)=12290>3L0^4=12288` at `L0=8`; repaired condition `d(G)<=3L0^4`; `N_4(S_3)=126` by direct permutation census | survives; gap and repair arithmetic confirmed |
| Multi-layer flat tower erratum | `C_2` counts `2^15`, `16*2^15`, ratio `2^240`; pushforward preserves flat holonomy tuple | survives (count arithmetic checked) |
| `K=210/K=238` Ritz | `log(680.315562)=6.522557>6.5225`; T1/T5 roots recomputed by float bisection; basis/scaling distinction | constants consistent; exact 210x210 inertia not rerun |
| Moving CFN/scalar reduction | backward-orbit primitive exact coboundary algebra; scalar affine-quadratic coefficient recursion; automatic state coboundary series and `theta_k` bound; saturated transient sums | survives; converse needs uniform `u_k -> infinity` at fixed `k` (quantifier clarification) |
| `M=20` transfer | 5430-composition census, `E<=j<=j+3`, `M=4a+8`, threshold table | survives; only printed `max(E-j)` bug (E-1) |
| Tree/pairing/constants | `23` pairings, `463=4+27+9+48+375`, `c_G^2 gamma_2=17/3`, `B_L/A_L=17/(11 pi^2)`, `p_0=24` upper/lower proof, scheme covariance algebra | survives; no counterexample found |
| Sharp rate `alpha=1/2` | `u^{1/2}/(1+log u)^{32}` crosses at `log10 u ~ 165`; the numeric `10^{-25.65}` at `u=10^{100}` is the `beta=0` case | consistent once `beta=0` is read; add `beta=0` label for clarity |

## 4. Reproduction

Run `python3 checks.py` (pure Python 3 stdlib, deterministic, no file reads, no network): **SUMMARY PASS=57 FAIL=0 TOTAL=57**, exit 0. Sections: composition bug; weighted-forcing bounds, telescoping, monotone sandwich and backward/forward slow tails; envelope `iff` counterexample; phase/rank/S3 census and coherence `3/11`; constants/T1/T5 thresholds; scope guard.

## 5. Exact labels and scope

- **`PROVED` (audit arithmetic/algebra):** E-1 through E-5 counterexamples/corrections, signed-packing algebra, phase/rank arithmetic, moving-CFN algebra spot-checks, threshold root recomputations within floating display precision (the exact rational certification remains with the seed computations).
- **`PROVED-CONDITIONAL` (inherited, unchanged):** all Smith/Balaban-dependent statements; actual-Wilson inputs are still named unresolved readings.
- **`OPEN`:** actual 4D SU(2) Wilson existence/uniqueness, mass gap, `(O4c)`, `c_2^infinity=B_L`, `(SI+)`, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, coherence for actual Wilson, and every actual-Wilson bridge root. No result here closes or refutes actual Wilson.

## 6. Credits

Internal read-only sources: the prior-wave scalar-reduction reports (tree-localization/weighted-harmonic counterexample, weighted forcing, O4c/L10/B_eff exploit package, moving-CNF/scalar classification, saturated transient, scheme covariance) and the hot-opening reports (coherence `C=1` signed packing, exact restricted-flat phase boundary and separator repair, K=210/K=238 toron Ritz spectra, certified replication engines), plus the prior-wave opening ledger. No external files copied or fetched; external credits remain as recorded in those reports (Smith Zenodo 24094979 CC-BY-4.0, Balaban papers, an external public claim package pin Apache-2.0, lower-dimensional comparators cite-only as in the seeds).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
